Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Vl3oG-0004q3-Ve
	for mharc-grub-devel@gnu.org; Mon, 25 Nov 2013 16:35:12 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:42189)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sevenbitstech@gmail.com>) id 1Vl3oA-0004ly-73
	for grub-devel@gnu.org; Mon, 25 Nov 2013 16:35:11 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <sevenbitstech@gmail.com>) id 1Vl3o4-0001qT-2W
	for grub-devel@gnu.org; Mon, 25 Nov 2013 16:35:06 -0500
Received: from mail-yh0-x236.google.com ([2607:f8b0:4002:c01::236]:52347)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sevenbitstech@gmail.com>) id 1Vl3o3-0001qN-TY
	for grub-devel@gnu.org; Mon, 25 Nov 2013 16:35:00 -0500
Received: by mail-yh0-f54.google.com with SMTP id z12so3323271yhz.41
	for <grub-devel@gnu.org>; Mon, 25 Nov 2013 13:34:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject
	:content-type:content-transfer-encoding;
	bh=8twA92ZqBwGtt0YsrVkNsaVvEwYuHV1x6H/iGY/smjM=;
	b=HDkYJ4oRQk5lKG5TyLHWAFD0xWbuVal8WrcJkHqBC+v6BlW83fylnIEiS2YQtSMjek
	hC1gFPeBypHNzW9o6rHo2ajeY5/pA/ZLE/L61NUSceV+J/6Fsz32FZAlrZ3wlsNkUIp7
	Jaf+gCLoDOJ07QaxegXgNPV0g1NXnpWsRCyIIQ0sQilLfSneJ7NCCysbufMObjo0gTli
	lgjV/FaWH0IFCEnfm+E8pu5+GDMWvsQG0M5APD6Q48KlkNsPcVLht2K842rgEXwvTn+8
	9U+WEfYwOv2knB8Iyy5xxRHyWLlaMwXEcfnWt0DGK5hbmfomiedCcnZ44RR+xQxsdq+s
	LFdw==
X-Received: by 10.236.28.162 with SMTP id g22mr9120999yha.52.1385415299059;
	Mon, 25 Nov 2013 13:34:59 -0800 (PST)
Received: from [10.0.0.14] (c-50-169-245-128.hsd1.nh.comcast.net.
	[50.169.245.128])
	by mx.google.com with ESMTPSA id m68sm8057266yhj.22.2013.11.25.13.34.57
	for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Mon, 25 Nov 2013 13:34:58 -0800 (PST)
Message-ID: <5293C281.4080601@gmail.com>
Date: Mon, 25 Nov 2013 16:34:57 -0500
From: SevenBits <sevenbitstech@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:24.0) Gecko/20100101 Thunderbird/24.1.1
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: PATCH: added GRUB command to get and set (U)EFI firmware variables
X-Enigmail-Version: 1.6
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4002:c01::236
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
X-List-Received-Date: Mon, 25 Nov 2013 21:35:11 -0000

Hello everyone,

This patch adds two GRUB two commands to allow the user to get and set
the values of (U)EFI firmware variables. When dealing with (U)EFI
firmware with GRUB I decided this would be a useful tool to have for
both developers and end-users.

The first command, setefivariable, takes two parameters: the name of the
variable to set and its value. The second, getefivariable, also takes
two parameters: the name of the variable to retrieve and the name of the
GRUB environment variable in which you want to store the result. This
can then be checked using GRUB's built in 'if' statement and scripting
capability to allow unique booting capabilities based on whether, for
example, secure boot is enabled or the (U)EFI firmware is in setup mode.

Have a look and let me know what you think! The patch follows.

-- SevenBits

diff --git a/grub/grub-core/Makefile.core.def
b/grub-orig/grub-core/Makefile.core.def
index 177d6d6..5cd84b1 100644
--- a/grub/grub-core/Makefile.core.def
+++ b/grub-orig/grub-core/Makefile.core.def
@@ -1004,13 +1004,6 @@ module = {
 };
 
 module = {
-  name = setvariable;
-  common = commands/efi/setvariable.c;
-  enable = i386_efi;
-  enable = x86_64_efi;
-};
-
-module = {
   name = pcidump;
   common = commands/pcidump.c;
   enable = pci;
diff --git a/grub/grub-core/commands/efi/setvariable.c
b/grub/grub-core/commands/efi/setvariable.c
deleted file mode 100644
index b0d0967..0000000
--- a/grub/grub-core/commands/efi/setvariable.c
+++ /dev/null
@@ -1,96 +0,0 @@
-/* setvariable.c - get and set efi firmware variables */
-/*
- *  GRUB  --  GRand Unified Bootloader
- *  Copyright (C) 2013  Free Software Foundation, Inc.
- *
- *  GRUB is free software: you can redistribute it and/or modify
- *  it under the terms of the GNU General Public License as published by
- *  the Free Software Foundation, either version 3 of the License, or
- *  (at your option) any later version.
- *
- *  GRUB is distributed in the hope that it will be useful,
- *  but WITHOUT ANY WARRANTY; without even the implied warranty of
- *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
- *  GNU General Public License for more details.
- *
- *  You should have received a copy of the GNU General Public License
- *  along with GRUB.  If not, see <http://www.gnu.org/licenses/>.
- */
-
-#include <grub/env.h>
-#include <grub/dl.h>
-#include <grub/misc.h>
-#include <grub/file.h>
-#include <grub/efi/efi.h>
-#include <grub/pci.h>
-#include <grub/command.h>
-#include <grub/i18n.h>
-
-GRUB_MOD_LICENSE ("GPLv3+");
-
-static grub_err_t
-grub_cmd_setefivariable (grub_command_t cmd __attribute__ ((unused)),
-           int argc, char *argv[])
-{
-    grub_efi_guid_t global = GRUB_EFI_GLOBAL_VARIABLE_GUID;
-    if (argc == 0)
-        return grub_error (GRUB_ERR_BAD_ARGUMENT, N_("efi variable name
expected"));
-    else if (argc == 1)
-        return grub_error (GRUB_ERR_BAD_ARGUMENT, N_("efi variable name
value expected"));
-   
-    grub_err_t status;
-    grub_size_t arg_size = (grub_strlen(argv[1]) + 1) * sizeof(char);
-   
-    status = grub_efi_set_variable (argv[0], &global, argv[1], arg_size);
-    if (status != GRUB_ERR_NONE)
-    {
-        grub_printf ("couldn't set efi variable");
-        return status;
-    }
-    return 0;
-}
-
-static grub_err_t
-grub_cmd_getefivariable (grub_command_t cmd __attribute__ ((unused)),
-                 int argc, char *argv[])
-{
-    grub_efi_guid_t global = GRUB_EFI_GLOBAL_VARIABLE_GUID;
-    if (argc == 0)
-        return grub_error (GRUB_ERR_BAD_ARGUMENT, N_("efi variable name
expected"));
-    else if (argc == 1)
-        return grub_error (GRUB_ERR_BAD_ARGUMENT, N_("efi variable name
value expected"));
-
-    grub_size_t var_size;
-    grub_err_t status;
-    char *value = (char*)grub_efi_get_variable (argv[0], &global,
&var_size);
-    status = grub_env_set (argv[1], value);
-    if (status != GRUB_ERR_NONE)
-    {
-        grub_printf ("couldn't set environment variable");
-        return status;
-    }
-    return 0;
-}
-
-static grub_command_t cmd_setefivariable, cmd_getefivariable;
-
-GRUB_MOD_INIT(loadbios)
-{
-  cmd_setefivariable = grub_register_command ("setefivariable",
grub_cmd_setefivariable,
-                    N_("NAME VALUE"),
-                    N_("Set an EFI firmware variable "
-                          "which can be stored and retrieved "
-                          "from between sessions."));
-
-  cmd_getefivariable = grub_register_command ("getefivariable",
grub_cmd_getefivariable,
-                    N_("NAME ENV_VARIABLE"),
-                    N_("Gets an EFI firmware variable "
-                          "and stores it as a GRUB environment "
-                          "variable named ENV_VARIABLE."));
-}
-
-GRUB_MOD_FINI(loadbios)
-{
-  grub_unregister_command (cmd_setefivariable);
-  grub_unregister_command (cmd_getefivariable);
-}

