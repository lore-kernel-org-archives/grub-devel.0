Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RUoTq-0008UB-CQ
	for mharc-grub-devel@gnu.org; Sun, 27 Nov 2011 18:49:54 -0500
Received: from eggs.gnu.org ([140.186.70.92]:37957)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <peter.lustig.7db@gmail.com>) id 1RUoTn-0008I4-5T
	for grub-devel@gnu.org; Sun, 27 Nov 2011 18:49:52 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <peter.lustig.7db@gmail.com>) id 1RUoTl-0007Sv-Dt
	for grub-devel@gnu.org; Sun, 27 Nov 2011 18:49:51 -0500
Received: from mail-vx0-f169.google.com ([209.85.220.169]:59227)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <peter.lustig.7db@gmail.com>) id 1RUoTk-0007SM-W2
	for grub-devel@gnu.org; Sun, 27 Nov 2011 18:49:49 -0500
Received: by mail-vx0-f169.google.com with SMTP id fk26so4949235vcb.0
	for <grub-devel@gnu.org>; Sun, 27 Nov 2011 15:49:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject
	:content-type; bh=nv95FrbFob/bg/vZXrq8xuDF20dC4Qy7KsL3erSSs3s=;
	b=KscigJ60OG9UjP+pK2fF5SRq6rvZ4VhoswUUuITpVYzTcrPfoqpH32DfrYiKaBo+5a
	XPP4bHJ6WnMSg0B+ZO/LyhCk+CEEW4zM714m0RZ8M9ggWaaYPeODLMj9toCGwxNVOV1g
	57zb2XuxfGzvRNDcJHCyXalxHcXdwxzgqXpEU=
Received: by 10.52.29.108 with SMTP id j12mr40971709vdh.40.1322437788409;
	Sun, 27 Nov 2011 15:49:48 -0800 (PST)
Received: from [127.0.0.1] (pool-74-104-23-109.bstnma.east.verizon.net.
	[74.104.23.109])
	by mx.google.com with ESMTPS id a2sm40412888vdj.3.2011.11.27.15.49.46
	(version=SSLv3 cipher=OTHER); Sun, 27 Nov 2011 15:49:47 -0800 (PST)
Message-ID: <4ED2CC99.9030703@gmail.com>
Date: Sun, 27 Nov 2011 18:49:45 -0500
From: Peter Lustig <peter.lustig.7db@gmail.com>
User-Agent: Mozilla/5.0 (Windows NT 6.1; WOW64;
	rv:8.0) Gecko/20111105 Thunderbird/8.0
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: New command to check NT's hibernation state
Content-Type: multipart/mixed; boundary="------------090309030004020401090908"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.220.169
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 27 Nov 2011 23:49:52 -0000

This is a multi-part message in MIME format.
--------------090309030004020401090908
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit

Hello all,

   I would like to contribute a small module I wrote to read the header 
of MS Window's "hiberfil.sys" and determine whether it is in use (i.e. 
Windows has been suspended to disk).  What is the procedure for donating 
code?  Would I need commit rights to the repository, or would someone 
else do it for me?  The source for the module is attached.

Thanks,
Peter Lustig

P.S. I have tested the code and verified it works for Windows 7.  Also, 
from what I understand about "hiberfil.sys" from the SandMan project 
(cf. <http://www.msuiche.net/pres/PacSec07-slides-0.4.pdf>), it should 
work for Windows Vista and XP as well.

--------------090309030004020401090908
Content-Type: text/plain;
 name="nthibr.c"
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment;
 filename="nthibr.c"

/* nthibr.c - tests whether an MS Windows system partition is hibernated */
/*
 *  GRUB  --  GRand Unified Bootloader
 *  Copyright (C) 2007,2008,2009,2011  Free Software Foundation, Inc.
 *
 *  GRUB is free software: you can redistribute it and/or modify
 *  it under the terms of the GNU General Public License as published by
 *  the Free Software Foundation, either version 3 of the License, or
 *  (at your option) any later version.
 *
 *  GRUB is distributed in the hope that it will be useful,
 *  but WITHOUT ANY WARRANTY; without even the implied warranty of
 *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
 *  GNU General Public License for more details.
 *
 *  You should have received a copy of the GNU General Public License
 *  along with GRUB.  If not, see <http://www.gnu.org/licenses/>.
 */

//======== INCLUDES ==========================================================//

//Common Utilities
#include <grub/mm.h>       //NULL
#include <grub/types.h>    //grub_*size_t
#include <grub/disk.h>     //grub_disk_t, grub_disk_*()
#include <grub/file.h>     //grub_file_t, grub_file_*()
#include <grub/misc.h>     //grub_str*(), grub_*puts(), grub_*printf()

//Module Management
#include <grub/dl.h>       //GRUB_MOD_*()
#include <grub/extcmd.h>   //grub_extcmd_*t, grub_*register_extcmd()
#include <grub/lib/arg.h>  //grub_arg_*, ARG_TYPE_*
#include <grub/err.h>      //grub_err_t, GRUB_ERR_*, grub_error()

//Internationalization
#include <grub/i18n.h>     //N_()

//======== PRAGMAS ===========================================================//

//permit use of the zero-initializer '{0}' for structures
#pragma GCC diagnostic ignored "-Wmissing-field-initializers"

//======== TYPE DEFINITIONS ==================================================//

typedef struct grub_arg_option grub_arg_option;

//======== MODULE VARIABLES ==================================================//

GRUB_MOD_LICENSE("GPLv3+");

static grub_extcmd_t cmd;

static const grub_arg_option options[] = {
  {
    .longarg  = "exit-codes", 
    .shortarg = 'x',
    .flags    = 0x0, 
    .doc      = N_("Display return codes used by this command and exit."), 
    .arg      = NULL,
    .type     = ARG_TYPE_NONE
  },
  {0} //end of list
};

//======== FUNCTIONS =========================================================//

static grub_err_t grub_cmd_nthibr (
  grub_extcmd_context_t ctxt, int argc, char* args[]
){
  grub_err_t status = GRUB_ERR_NONE;

  char *szPartName, szFilePath[32], szFileMagic[5] = {'\0'};

  grub_ssize_t length;

  grub_disk_t hPart;
  grub_file_t hFile = NULL;


  #define ABORT(_code, _message) {             \
    status = grub_error((_code), (_message));  \
    goto exit;                                 \
  }


  //If requested, print return codes and exit; else, proceed
  if (ctxt->state[0].set) {
    grub_printf(
      N_(
        "CODE  MEANING\n"
        "----  -------\n"
        "  %2d  system hibernated\n"
        "  %2d  system not hibernated\n"
        "  %2d  hibernation file too small\n"
        "  %2d  hibernation file not found\n"
        "  %2d  partition not found\n"
        "  %2d  invalid partition specifier\n"
        "  %2d  too few/many arguments provided\n"
      ),
      GRUB_ERR_NONE, GRUB_ERR_TEST_FAILURE, GRUB_ERR_BAD_FILE_TYPE,
      GRUB_ERR_FILE_NOT_FOUND, GRUB_ERR_BAD_FILENAME, GRUB_ERR_UNKNOWN_DEVICE, 
      GRUB_ERR_BAD_ARGUMENT
    );
    goto exit;
  }

  //Check argument count
  if (!argc) {
    ABORT( GRUB_ERR_BAD_ARGUMENT, N_("too few arguments specified") );
  } else if (argc > 1) {
    ABORT( GRUB_ERR_BAD_ARGUMENT, N_("too many arguments specified") );
  }

  szPartName = args[0];
  length = (grub_ssize_t) grub_strlen(szPartName);

  //Check if partition specifier 'looks right'
  if (szPartName[0] != '(' || szPartName[length-1] != ')')
    ABORT( GRUB_ERR_BAD_FILENAME, N_("invalid partition specifier") );

  //Check if partition actually exists
  szPartName[length-1] = '\0';
  if (NULL == (hPart = grub_disk_open(szPartName+1))) {
    ABORT( GRUB_ERR_UNKNOWN_DEVICE, N_("partition not found") );
  } else {
    grub_disk_close(hPart);
    szPartName[length-1] = ')';
  }

  //Build path to 'hiberfil.sys'
  grub_strncpy(szFilePath, szPartName, sizeof(szFilePath) - 1);
  grub_strncat ( 
    szFilePath, 
    "/hiberfil.sys", 
    sizeof(szFilePath) - grub_strlen(szFilePath) - 1
  );

  //Try to open 'hiberfil.sys'
  if (NULL == (hFile = grub_file_open(szFilePath))) {
    ABORT( GRUB_ERR_FILE_NOT_FOUND, N_("'hiberfil.sys' not found") );
  }

  //Try to read magic number of 'hiberfil.sys'
  length = (grub_ssize_t) (sizeof(szFileMagic) - 1);
  if (grub_file_read(hFile, szFileMagic, length) < length)
    ABORT( GRUB_ERR_BAD_FILE_TYPE, N_("'hiberfil.sys' too small") );

  //Return SUCCESS if magic indicates file is active; else return FAILURE
  if (0 == grub_strncasecmp("hibr", szFileMagic, length)) {
    grub_puts(N_("The system is hibernated."));
  } else {
    grub_puts(N_("The system is NOT hibernated."));
    status = GRUB_ERR_TEST_FAILURE;
  }

exit: 
  //Ensure 'hiberfil.sys' is closed
  if (hFile)
    grub_file_close(hFile);

  #undef ABORT
  return status;
} //grub_cmd_nthibr()


GRUB_MOD_INIT(nthibr) {
  cmd = grub_register_extcmd (
    "nthibr",                                                  //name
    grub_cmd_nthibr,                                           //function
    0x0,                                                       //flags = NONE
    N_("DEVICE"),                                              //summary = NONE
    N_("Test whether an NT system partition is hibernated."),  //description
    options                                                    //switches
  );
} //GRUB_MOD_INIT()


GRUB_MOD_FINI(nthibr) {
  grub_unregister_extcmd(cmd);
} //GRUB_MOD_FINI()

--------------090309030004020401090908--

