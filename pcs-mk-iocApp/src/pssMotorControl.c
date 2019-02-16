/********************************************************************
 *+
 * Module Name:
 *	pssMotorControl.c
 *
 * Description:
 *	Routines used in controlling and simulating master cylinder
 *	stepper motors.
 *
 *	pssEncSimIni
 *	pssEncSim
 *	pssMovSim
 *	pssAxialSelect
 *	pssMotDmdIni
 *	pssMotorDemand
 *
 *-
 *
 * $Log: pssMotorControl.c,v $
 * Revision 1.9  2004/11/05 00:29:09  gemvx
 * automatically reset encoder errors to support MCB firmware V1.16
 *
 * Revision 1.8  2001/12/07 22:39:23  mbec
 * *** empty log message ***
 *
 * Revision 1.7  2001/09/07 22:10:07  mbec
 * checking in 3.13
 *
 * Revision 1.5  2001/09/04 19:44:33  mbec
 * removing old files
 *
 * Revision 1.4  2001/02/26 19:22:52  mbec
 * added gemlogmsg
 * unpark sequence does an inflate from start
 *
 * Revision 1.3  1999/12/13 21:49:59  jmaclean
 * Modified for ppc architecture. Included string.h
 *
 * Revision 1.2  1999/04/27 20:37:50  jmaclean
 * subroutine added to replace two calc records. Axials won't now hang up on 'can't reach position' error.
 *
 * Revision 1.1  1998/11/28 22:41:28  cjm
 * Moved to this subdirectory from src
 *
 * Revision 1.2  1998/11/23 21:15:11  jmaclean
 * Automatic raise/lower added - jfm
 *
 * Revision 1.1.1.1  1998/07/16 01:24:51  ajf
 * Initial creation of the Gemini PCS Repository
 *
 * Revision 1.1.1.1  1998/07/16 01:10:18  ajf
 * Initial creation of the Gemini PCS Repository
 *
 * Revision 1.1.1.1  1998/07/16 00:46:09  ajf
 * Initial creation of the Gemini PCS Repository
 *
 * Revision 1.1.1.1  1998/07/16 00:36:24  ajf
 * Initial creation of the Gemini PCS Repository
 *
 * Revision 1.6  1997/12/18 14:54:40  jfm
 * Axial select routine prevents processing of coarse motor records if there is no demand.
 *
 * Revision 1.5  1997/11/28 09:14:36  jfm
 * pssAxialSelect now includes 'absolute' demand selecton as well as delta.
 *
 * Revision 1.4  1997/05/29  15:36:07  jfm
 * Includes bi support
 *
 * Revision 1.3  1997/05/28  09:08:02  jfm
 * Modified for correct start up and open loop behaviour
 *
 * Revision 1.2  1997/03/10  15:26:18  jfm
 * PSS demand checks included
 *
 * Revision 1.1  1997/03/03  09:42:19  jfm
 * First implementation of PSS
 *
 *
 ********************************************************************/


#define DEBUG 0

/** Standard include files **/

#include <epicsStdlib.h>
#include <epicsStdioRedirect.h>
#include <epicsExport.h>
#include <registryFunction.h>
#include <string.h>
#include <iocsh.h> 
#include <math.h>
#include <time.h>
#include <epicsAssert.h>

#include <dbDefs.h>
#include <dbCommon.h>
#include <dbEvent.h>
#include <recSup.h>
#include <subRecord.h>
#include <genSubRecord.h>
#include <db_access.h>

#include "gemLogMsg.h"

#include "pssMotorControl.h"

/** internal functions **/

/********************************************************************
 *+
 * Routine name:
 *	pssEncSimIni
 *
 * Function:
 *	Initialises subroutine record 
 *
 *
 * Invocation:
 *	status = pssEncSimIni (psub);
 *
 * Parameters: (">" input, "!" modified, "<" output)  
 *	(>) psub  (struct subRecord *)    pointer to record structure
 *
 * Function value:
 *	status  (long)    0 = ok:
 * 
 *
 *-
 */
long pssEncSimIni(struct subRecord *psub)
{
   psub->f = 1;	/* use spare input to indicate record is initialised */

   return(0);
}

/********************************************************************
 *+
 * Routine name:
 *	pssEncSim
 *
 * Function:
 *	Simulates motor movement with rate equivelent to motors maximum 
 *	velocity
 *
 * Invocation:
 *	status = pssEncSim (psub);
 *
 * Parameters: (">" input, "!" modified, "<" output)  
 *	(>) psub  (struct subRecord *)    pointer to subroutine record structure
 *
 * Function value:
 *	status  (long)    always 0
 * 
 * Deficiencies:
 *	
 *
 *-
 */
long pssEncSim(struct subRecord *psub)
{

   double motRate;		/* motor rate in encoder units/second */
   double eguRate;		/* rate in eng units/second */
   double error;			/* position error in encoder units */
   double newEncoderReading;
   double currentPosition;
   double eslo;

   eslo = psub->e;

   /* rate = (motor rate * encoder/motor steps/rev)/motor steps/rev */
   motRate = (psub->c * psub->d)/400;			   /* ratio */

   eguRate = fabs(eslo) * motRate;	/* fabs for reversed direction cylinders */

   if(psub->f) 		/* the first time the record has been processed? */
   {
#if DEBUG
      printf("\nFirst time");
#endif
      currentPosition = 0;  	/* then zero the current position */
      psub->f = 0;
   }
   else				/* not first time so use normal input */
   {
#if DEBUG
      printf("\nNot first time");
#endif
      currentPosition = psub->a;
   }

   error = currentPosition - psub->b; /*error=present posn - demanded posn*/
#if DEBUG
   printf("\n error = %f eguRate = %f rec %s", error, eguRate, psub->name);
#endif

   if( fabs(error) < eguRate )	/* if we can get there this time */
   {
      newEncoderReading = psub->b;	/* then we are there */
#if DEBUG
      printf("\n error < eguRate %f", eguRate);
#endif
   }
   else
   {
#if DEBUG
      printf("\n error > eguRate %f", eguRate);
#endif
      /* take another 1 seconds worth of steps */
      if( error > 0)		/* if error is +ve */
         newEncoderReading = psub->a - eguRate;	
      else
         newEncoderReading = psub->a + eguRate;
   }

   psub->val = newEncoderReading;

   return(0);
}

/********************************************************************
 *+
 * Routine name:
 *	pssMovSim
 *
 * Function:
 *	Simulates motor movement with rate equivelent to motors maximum 
 *	velocity
 *
 * Invocation:
 *	status = pssEncSim (psub);
 *
 * Parameters: (">" input, "!" modified, "<" output)  
 *	(>) psub  (struct subRecord *)    pointer to subroutine record structure
 *
 * Function value:
 *	status  (long)    always 0
 * 
 * Deficiencies:
 *	
 *
 *-
 */
long pssMovSim(struct subRecord *psub)
{

   if(psub->a == psub->b)
      psub->val = 0;		/* old val = new val so motor is stopped */
   else
      psub->val = 1;		/* old val != new val so motor is moving */

   psub->b = psub->a;		/* store new value in b, use as old value */
				/* next time */
   return(0);
}


/********************************************************************
 *+
 * Routine name:
 *	pssAxialSelect
 *
 * Function:
 *	Selects coarse and/or fine master cylinder depending upon demand
 *
 * Description:
 *	In INCREMENTAL mode, selects coarse and/or fine master cylinder 
 *	depending upon demanded volume displacement. If new demand will  
 *      not exceed the limits of the fine cylinder the fine cylinder only 
 *      is used. If the demand exceeds the volume available on the fine 
 *	cylinder then the fine cylinder is centered and the coarse cylinder  
 *	is used to achieve the demanded volume displacement.
 *	In FULL output mode the absolute demand is output to the coarse
 *	cylinder, the fine cylinder is centered. 
 *
 * Invocation:
 *	status = pssAxialSelect(pgsub);
 *
 * Parameters: (">" input, "!" modified, "<" output)  
 *	(>) psub  (struct genSubRecord *)    pointer to subroutine record structure
 *
 * Function value:
 *	status  (long)    always 0
 * 
 * Deficiencies:
 *	None.
 *
 *-
 */
long pssAxialSelect(struct genSubRecord *pgsub)
{
   long status = 0;
  
   double finePosn, coarsePosn ;
   double coarsePosLimit, coarseNegLimit;	/* limits in eng units */
   double finePosLimit, fineNegLimit;
   double demand;			/* demanded volume, a delta value */
   double fineDemand, coarseDemand = 0;	/* calculated demand output, deltas */
   double fineMidPoint;			/* center point of fine cylinder*/
   double outsideRange = 0;			/* demand exceeds range of cylinders */
   double oif;				/* closed 0, or open 1 loop operation */
   double operational;			/* flag, preparing M1 or operational */
   double procMask;			/* Which motors are to be processed */

   demand 	  = *((double *)pgsub->a);
   coarsePosLimit = *((double *)pgsub->b);
   coarseNegLimit = *((double *)pgsub->c);
   finePosLimit   = *((double *)pgsub->d);
   fineNegLimit   = *((double *)pgsub->e);
   coarsePosn 	  = *((double *)pgsub->f);
   finePosn 	  = *((double *)pgsub->g);
   oif		  = *((double *)pgsub->h);
   operational    = *((double *)pgsub->i);
   fineMidPoint   = (finePosLimit - fineNegLimit ) / 2;
   procMask	  = PROC_NIETHER;

   /* printf("\ndemand = %f", demand); */
   
   /* printf("let's see ... %s\n",pgsub->desc); */
   
   if(oif == INCREMENTAL)
   {
      /* if demand is outside range of fine cylinder we must use coarse cylinder */
      /* too, otherwise use only the fine cylinder                               */
      if(finePosn + demand < fineNegLimit 
         || finePosn + demand > finePosLimit 
         || !operational)
      {     
         /* center fine cylinder */
         fineDemand = fineMidPoint - finePosn;
         procMask   = PROC_FINE;	

         /* move to position with coarse cylinder.                        */
         /* Coarse demand = demanded volume change - volume change from   */
         /* centering fine cylinder                                       */
         /* printf("\nUsing coarse, coarse = %f, fine = %f", coarseDemand, fineDemand); */
         coarseDemand = demand - (fineMidPoint - finePosn);

         if(coarsePosn + coarseDemand < coarseNegLimit || 
            coarsePosn + coarseDemand > coarsePosLimit)
         {
            status = -1;      /* ERROR: demand outside range of both cylinders */
            outsideRange = 1;
            coarseDemand = 0;
            fineDemand   = 0;
            procMask     = PROC_NIETHER;
			/* gemLogMsg(GEMLOG_ERR,"%s - demand outside range\n",pgsub->desc); */
         }
         else
         {
            gemLogMsg(GEMLOG_DEBUG,"%s - moving coarse, fine will be recentered\n",pgsub->desc);
			outsideRange = 0; /* Demand can be attained */
            if(coarseDemand > 0)                /* Make sure we don't overshoot target */
               procMask = PROC_FINE_FIRST;      /* is coarse dmd is +ve back off with  */
            else                                /* fine first and vice versa           */
               procMask = PROC_COARSE_FIRST;
         }
      }
      else   /* Not using coarse, fine only */
      {
         coarseDemand = 0;
         fineDemand   = demand;
         procMask     = PROC_FINE;
         /* printf("\nNot using coarse, coarse = %f, fine = %f", coarseDemand, fineDemand); */
      }
   }
   else   /* oif is FULL. Use coarse cylinder. Center the fine one. Absolute */
          /* mode so pass absolute demand                                    */
   {
      if(coarseDemand < coarseNegLimit || coarseDemand > coarsePosLimit)
      {
         status = -1;      /* ERROR: demand outside range of coarse cylinder */
         outsideRange = 1;
         coarseDemand = coarsePosn;
         fineDemand   = finePosn;
         procMask     = PROC_NIETHER;
		 gemLogMsg(GEMLOG_ERR,"%s - demand outside range\n",pgsub->desc);
      }
      else    /* ok, its within the coarse cylinders range. Do It */
      {
         if( demand != coarsePosn ) /* if the demand has changed */
         {
            coarseDemand = demand;        /* use coarse cylinder */
            fineDemand   = fineMidPoint;  /* Center fine cylinder */
            outsideRange = 0;             /* Demand can be attained */
            if(coarseDemand - coarsePosn > 0)   /* Make sure we don't overshoot target */
               procMask = PROC_FINE_FIRST;      /* is coarse dmd is +ve back off with  */
            else                                /* fine first and vice versa           */
               procMask = PROC_COARSE_FIRST;
         }
         else /* We have already processed this demand so don't process mots */
         {
            coarseDemand = coarsePosn;       
            fineDemand   = finePosn;         
            procMask     = PROC_NIETHER;
         }
      }
   }
      
   *(double *)pgsub->vala = coarseDemand;
   *(double *)pgsub->valb = fineDemand;
      
   *(double *)pgsub->valc = outsideRange;
   *(double *)pgsub->vald = procMask;
   
   db_post_events(pgsub, pgsub->a, 1);
   db_post_events(pgsub, pgsub->f, 1);
   db_post_events(pgsub, pgsub->g, 1);
   db_post_events(pgsub, pgsub->h, 1);
   db_post_events(pgsub, pgsub->vala, 1);
   db_post_events(pgsub, pgsub->valb, 1);
   
  return(status);
}

/********************************************************************
 *+
 * Routine name:
 *	pssMotDmdIni
 *
 * Function:
 *	Initialises genSubroutine record to show that it hasn't been
 *	processed. 
 *
 *
 * Invocation:
 *	status = pssMotDmdIni (pgsub);
 *
 * Parameters: (">" input, "!" modified, "<" output)  
 *	(>) pgsub  (struct genSubRecord *)    pointer to record structure
 *
 * Function value:
 *	status  (long)    0 = ok:
 * 
 *
 *-
 */
long pssMotDmdIni(struct genSubRecord *pgsub)
{
   strcpy((char *)pgsub->vale,"closed_loop"); /* default mode for output rec */
   *(double *)pgsub->f = 1;	/* use spare input to indicate record is initialised */
   *(double *)pgsub->valj = 0;	/* disable motor processing */
   *(double *)pgsub->valf = 0;	/* keep a count of how many encoder errors are bypassed */
   return(0);
}

/********************************************************************
 *+
 * Routine name:
 *	pssMotorDemand
 *
 * Function:
 *	Caculates demand to send to motor output record
 *	the value output depends upon the demand requested, the output mode
 *	and if the output value has been initialised with a reading from the
 *	encoder.
 *	In 'full' output mode the demand is passed straight through, unmodified.
 *	In 'incremental' mode the new demand is added to the previously output
 *	demand.
 *	If the motor is disabled the gollowing output record is disabled
 *	The following output record is also disabled until the motor encoder
 *	has been read.
 *	When the routine is first processed following an encoder read, the  
 *	current position is added to the output demand to ensure that the motors  
 *	do not move after power-up.
 *
 * Invocation:
 *	status = pssMotorDemand (psub);
 *
 * Parameters: (">" input, "!" modified, "<" output)  
 *	(>) pgsub  	(struct genSubRecord *) pointer to subroutine record structure
 *	(>) pgsub->a	(double)		demand in
 *	(>) pgsub->b	(double)		last demand		
 *	(>) pgsub->c	(double)		output mode full/incremental
 *	(>) pgsub->d	(double)		simulate mode
 *	(!) pgsub->f	(double)		first time flag 
 *	(>) pgsub->g	(double)		encoder reading 		
 *	(>) pgsub->h	(double)		encoder UDF flag
 *	(>) pgsub->i	(double)		disable motor input
 *	(>) pgsub->j	(double)		engineering mode input on/off
 *	(<) pgsub->vala	(double)		demand output
 *	(<) pgsub->vale	(string)		OMSL for motor output record
 *	(<) pgsub->valj	(double)		disable output record
 *
 * Function value:
 *	status  (long)   
 *		0  =>  Ok
 *		-1 =>  Can't initialise because encoder not read
 * 
 * Prior requirements:
 *	pssEncSimIni must be called by the record at initialisation time to set
 *	the 'first time' flag.
 *
 * Deficiencies:
 *	.
 *
 *-
 */
long pssMotorDemand(struct genSubRecord *pgsub)
{
   long status = 0;
   
   double dmdIn		= *((double *)pgsub->a);
   double lastDmd	= *((double *)pgsub->b);
   double oif		= *((double *)pgsub->c);
   double engMode	= *((double *)pgsub->j); /* eng mode , 1=on, 0=off */
   double firstTime	= *((double *)pgsub->f); /* indicates when demand has 
   					   	    been initialised */
   double encoder	= *((double *)pgsub->g);
   double encoderUndefined = *((double *)pgsub->h);
   double dmdOut;

   double errorCode       = *((double *)pgsub->e);
   double resetCount      = *((double *)pgsub->valf);
   
   assert(pgsub->ftve == DBF_STRING);

   if (errorCode == 2) { /* done */
     *(double *)pgsub->valf = 0; /* clear resetCounter */     
   }

   if ( (errorCode == 9) && (resetCount > 3) && !engMode) {
      printf("\nEncoder Error not clearing ... must be real. Count=%f", resetCount);
      *(double *)pgsub->valf = resetCount + 1; /* increment counter */
      return(status);
   }  else if ( (errorCode == 9) || (firstTime == 2) ) { /*encoder error ... need to bypass these */
      printf("\nEncoder Error detected (%f) ... resetting ... firstTime=%f ... resetCounter=%f",errorCode, firstTime, resetCount);
      printf("\nEncoder= %f  EncoderUndefined= %f", encoder, encoderUndefined);
      if (firstTime == 0) {
	*(double *)pgsub->j = 1; /* turn engMode on */
	engMode = 1;
	*(double *)pgsub->f = 2; /* set firstTime flag */
	/*errorCode = 0;*/
	printf("\n engMode: %f",engMode);
	/*errorCode = 0;*/
      } else if (firstTime == 2) {
	*(double *)pgsub->valf = resetCount + 1; /* increment counter */
	*(double *)pgsub->f = 0; /* set firstTime flag */
	*(double *)pgsub->j = 0; /* turn engMode off */
	engMode = 0;
	printf("\n engMode: %f",engMode);
      }	
   }

   if( *(double *)pgsub->i == 0)	/* enable motor flag not set */
   {
      *(double *)pgsub->valj = 0;	/* disable output record */
   } 
   else					/* motor is enabled */
   {
      if( engMode)
      {
	 printf("\nengMode");
         strcpy((char *)pgsub->vale,"supervisory");
         /* make sure there is no jump on mode switch */
         *(double *)pgsub->vala = encoder; 	
         *(double *)pgsub->valj = 1;		/* enable output record */ 
      }
      else
      {
         strcpy((char *)pgsub->vale,"closed_loop");
	 *(double *)pgsub->valj = 1; /* enable output record */    
	 if( ! encoderUndefined )
	 {
	    if( firstTime == 1)
	    {
	      /*printf("\nfirstTime");*/
	       lastDmd = encoder;	     
	       *(double *)pgsub->valj = 1;   /* enable output record */   
	       *(double *)pgsub->f = 0;      /* clear firstTime flag */
	    }	   
	    if(oif)			     /* 'full' mode */
	    {				     
	       dmdOut = dmdIn;       
	    }
	    else			     /* incremental mode */
	    {
	       dmdOut = dmdIn + lastDmd;
	    }
	    *(double *)pgsub->vala = dmdOut;
	 }
	 else				     /* encoder has not yet processed */
	 {   
	    *(double *)pgsub->valj =  0;     /* disable output record */ 
	    status  = -1;
	 }
      }
   }
   return(status);
}

/********************************************************************
 *+
 * Routine name:
 *	pssMotsReadyIni
 *
 * Function:
 *	Initialises subroutine record 
 *
 *
 * Invocation:
 *	status = pssMotorsReadyIni (psub);
 *
 * Parameters: (">" input, "!" modified, "<" output)  
 *	(>) psub  (struct subRecord *)    pointer to record structure
 *
 * Function value:
 *	status  (long)    0 = ok:
 * 
 *
 *-
 */
long pssMotsReadyIni(struct subRecord *psub)
{
   return(0);
}
         
/********************************************************************
 *+
 * Routine name:
 *	pssMotorsReady
 *
 * Function:
 *	Checks to see if one axial sectors motors (coarse & fine) are 
 *	ready to accept a new demand
 *
 * Invocation:
 *	status = pssEncSim (psub);
 *
 * Parameters: (">" input, "!" modified, "<" output)  
 *	(>) psub  (struct subRecord *)    pointer to subroutine record structure
 *	(>) psub->a    (double)        motor 1 status
 *	(>) psub->b    (double)        motor 2 status	       
 *	(>) psub->c    (double)        status value for 'stopped'
 *	(>) psub->d    (double)        status value for 'done'pssRaiseLo
 *	(>) psub->e    (double)        status value for 'can't reach position' 
 *	(>) psub->f    (double)        status value for 'engineering stop' 
 *	(>) psub->g    (double)        status value for 'encoder error' 
 *	(>) psub->h    (double)        status value for 'demand > +limit' 
 *	(<) psub->val  (double)        ready(0)/not ready (1) indication
 *
 * Function value:
 *	status  (long)    always 0
 * 
 * Deficiencies:
 *	
 *
 *-
 */
long pssMotorsReady(struct subRecord *psub)
{
   long status = 0;

   long m1, m2;		/* motor status */
   long stopped;	/* flag values for various 'ready' states */
   long done;
   long cantPosition;
   long engStop;
   long encoderError;
   long limitError;
   
   /* read values */
   m1 = psub->a;
   m2 = psub->b;
   stopped = psub->c;
   done = psub->d;
   cantPosition = psub->e;
   engStop = psub->f;
   encoderError = psub->g;
   limitError = psub->h;

   if (m2 == encoderError) printf("\npssMotorsReady: m2 encoderError");
   if((m1 == stopped || m1 == done || m1 == cantPosition || m1 == engStop || m1 == encoderError || m1 == limitError) &&
      (m2 == stopped || m2 == done || m2 == cantPosition || m2 == engStop || m2 == encoderError || m2 == limitError))
      psub->val = 0;	/* ready */
   else
      psub->val = 1;	/* not ready */
      
   return(status);
}

epicsRegisterFunction(pssEncSimIni);
epicsRegisterFunction(pssEncSim);
epicsRegisterFunction(pssMovSim);
epicsRegisterFunction(pssMotorDemand);
epicsRegisterFunction(pssMotorsReady);
epicsRegisterFunction(pssAxialSelect);
epicsRegisterFunction(pssMotsReadyIni);
epicsRegisterFunction(pssMotDmdIni);
