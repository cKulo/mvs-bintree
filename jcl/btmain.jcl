//B48835AB JOB ,'KULOVITS',NOTIFY=&SYSUID,
//             CLASS=C,
//             MSGCLASS=T
//*MAIN SYSTEM=SY2
//         EXEC PGM=BTMAIN,REGION=4M,PARM='REPORT'
//STEPLIB  DD DSN=B48835A.LIB.LOAD,DISP=SHR
//PLIDUMP  DD SYSOUT=*
//SYSPRINT DD SYSOUT=*,DCB=B48835A.CMD.DATA
//SYSTERM  DD DUMMY
//SYSIN    DD *
Sortfields.sPosition(1) = 1,
Sortfields.sLength(1) = 8,
Sortfields.cSequence(1) = 'A';
cC='K', cS='A', sL=20;
cC='K', cS='C', sL=20;
cC='K', cS='B', sL=20;
cC='K', cS='D', sL=20;
cC='K', cS='F', sL=20;
cC='K', cS='G', sL=20;
cC='K', cS='E', sL=20;
cC='K', cS='D', sL=20;
cC='T';
cC='G', cS='B', sL=8;
cC='G', cS='F', sL=8;
cC='G', cS='C', sL=8;
cC='N', lP=0;
cC='N', lP=0;
cC='N', lP=1;
cC='N', lP=0;
cC='N', lP=0;
cC='N', lP=0;
cC='S';
/*
//
cC='N', lP=0;
cC='N', lP=0;
cC='N', lP=0;
cC='D', lP=4;
cC='D', lP=3;
cC='D', lP=2;
cC='T';
cC='P';
cC='T';
//
cC='S';
SORTFIELDS.SPOSITION(1) = 1,
SORTFIELDS.SLENGTH(1) = 1,
SORTFIELDS.CSEQUENCE(1) = 'A';
cC='I', cS='A', sL=20, lP=0;
cC='I', cS='B', sL=20, lP=1;
cC='I', cS='C', sL=20, lP=1;
cC='I', cS='D', sL=20, lP=1;
cC='I', cS='E', sL=20, lP=1;
cC='I', cS='F', sL=20, lP=1;
cC='I', cS='G', sL=20, lP=1;
cC='T';
cC='S';
cC='D', lP=4;
cC='D', lP=4;
cC='D', lP=4;
cC='D', lP=4;
cC='D', lP=4;
cC='D', lP=3;
cC='D', lP=2;
cC='D', lP=1;
cC='T';
