//STEXAM JOB ,'COB+JCL EXAM',MSGCLASS=H,MSGLEVEL=(1,1),                         
//       CLASS=A,NOTIFY=&SYSUID                                                 
//*                                                                             
//CLEAN     EXEC PGM=IDCAMS                                                     
//SYSPRINT  DD SYSOUT=*                                                         
//SYSIN     DD *                                                                
 DELETE &SYSUID..EXAM.MERGED PURGE                                              
 DELETE &SYSUID..EXAM.REJECTS PURGE                                             
 SET MAXCC=0                                                                    
/*                                                                              
//*                                                                             
//ALLOC  EXEC PGM=IMFBR14                                                       
//MERGE  DD DSN=&SYSUID..EXAM.MERGED,DISP=(NEW,CATLG,DELETE),                   
//          SPACE=(TRK,(5,5)),                                                  
//          RECFM=FB,LRECL=80,BLKSIZE=8000                                      
//REJECT DD DSN=&SYSUID..EXAM.REJECTS,DISP=(NEW,CATLG,DELETE),                  
//          SPACE=(TRK,(5,5)),                                                  
//          RECFM=FB,LRECL=60,BLKSIZE=8000                                      
//SORTN  DD DSN=&&SORTEDN,DISP=(MOD,PASS,DELETE),                               
//          SPACE=(TRK,(5,5)),                                                  
//          RECFM=FB,LRECL=80,BLKSIZE=8000                                      
//SORTS  DD DSN=&&SORTEDS,DISP=(MOD,PASS,DELETE),                               
//          SPACE=(TRK,(5,5)),                                                  
//          RECFM=FB,LRECL=80,BLKSIZE=8000                                      
//*                                                                             
//COMP     EXEC PGM=IMCOBOL                                                     
//SYSIN    DD DSN=&SYSUID..EXAM.COBOL(EXAM01),DDISP=SHR                          
//SYSPRINT DD SYSOUT=*                                                          
//SYSLIB   DD DSN=&SYSUID..EXAM.COPYBOOK,DDISP=SHR                               
//SYSLIN   DD DSN=&&OBJMOD,DISP=(NEW,PASS),                                     
//            SPACE=(TRK,(1,1)),DCB=(RECFM=FB,LRECL=80)                         
//*                                                                             
//LINK     EXEC PGM=IMLINK,COND=(4,LT,COMP)                                     
//SYSLIN   DD DSN=&&OBJMOD,DISP=(OLD,DELETE)                                    
//SYSLMOD  DD DSN=&SYSUID..EXAM.LOAD(EXAM01),DDISP=SHR                           
//SYSPRINT DD SYSOUT=*                                                          
//*                                                                             
//RUN      EXEC PGM=EXAM01,COND=(4,LT)                                          
//STEPLIB  DD DSN=&SYSUID..EXAM.LOAD,DISP=SHR                                    
//NORTHIN  DD DSN=&SYSUID..EXAM.SALES.NORTH,DDISP=SHR                            
//SOUTHIN  DD DSN=&SYSUID..EXAM.SALES.SOUTH,DDISP=SHR                            
//PRODMAST DD DSN=&SYSUID..EXAM.PRODUCT.MASTER,DDISP=SHR                         
//SORTEDN  DD DSN=&&SORTEDN,DISP=(OLD,DELETE,DELETE)                            
//SORTEDS  DD DSN=&&SORTEDS,DISP=(OLD,DELETE,DELETE)                            
//MERGED   DD DSN=&SYSUID..EXAM.MERGED,DISP=(MOD,CATLG,CATLG)
//REJECTS  DD DSN=&SYSUID..EXAM.REJECTS,DISP=(MOD,CATLG,CATLG)
//RPTOUT   DD SYSOUT=*                                                          
//SYSOUT   DD SYSOUT=*                                                          
//                                                                              
