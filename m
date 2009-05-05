Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1M1PnG-00061f-Hb
	for mharc-grub-devel@gnu.org; Tue, 05 May 2009 14:55:06 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1M1PnE-00060J-C2
	for grub-devel@gnu.org; Tue, 05 May 2009 14:55:04 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1M1PnD-0005zr-Pm
	for grub-devel@gnu.org; Tue, 05 May 2009 14:55:03 -0400
Received: from [199.232.76.173] (port=38044 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1M1PnC-0005zc-9b
	for grub-devel@gnu.org; Tue, 05 May 2009 14:55:02 -0400
Received: from 74-93-104-97-washington.hfc.comcastbusiness.net
	([74.93.104.97]:34560 helo=sunset.davemloft.net)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <davem@davemloft.net>) id 1M1PnB-0000GZ-SG
	for grub-devel@gnu.org; Tue, 05 May 2009 14:55:02 -0400
Received: from localhost (localhost [127.0.0.1])
	by sunset.davemloft.net (Postfix) with ESMTP id B2BE7C8D92C
	for <grub-devel@gnu.org>; Tue,  5 May 2009 11:54:55 -0700 (PDT)
Date: Tue, 05 May 2009 11:54:55 -0700 (PDT)
Message-Id: <20090505.115455.160758097.davem@davemloft.net>
To: grub-devel@gnu.org
From: David Miller <davem@davemloft.net>
X-Mailer: Mew version 6.2.51 on Emacs 22.1 / Mule 5.0 (SAKAKI)
Mime-Version: 1.0
Content-Type: Text/Plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: [PATCH]: Fix sed quoting in sparc64 install script.
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 05 May 2009 18:55:04 -0000


Committed.

Index: ChangeLog
===================================================================
--- ChangeLog	(revision 2191)
+++ ChangeLog	(working copy)
@@ -1,3 +1,7 @@
+2009-05-05  David S. Miller  <davem@davemloft.net>
+
+	* util/sparc64/ieee1275/grub-install.in: Fix sed arg quoting.
+
 2009-05-05  Pavel Roskin  <proski@gnu.org>
 
 	* include/grub/dl.h [GRUB_UTIL]: Provide inline implementations
Index: util/sparc64/ieee1275/grub-install.in
===================================================================
--- util/sparc64/ieee1275/grub-install.in	(revision 2191)
+++ util/sparc64/ieee1275/grub-install.in	(working copy)
@@ -237,8 +237,8 @@
     grub_drive="`$grub_probe --target=drive --device ${grub_device}`"
 
     # Strip partition number
-    install_drive="`echo ${install_drive} | sed -e s/\([^\]\),[0-9]*/\1/g`"
-    grub_drive="`echo ${grub_drive} | sed -e s/\([^\]\),[0-9]*/\1/g`"
+    install_drive="`echo ${install_drive} | sed -e 's/\([^\]\),[0-9]*/\1/g'`"
+    grub_drive="`echo ${grub_drive} | sed -e 's/\([^\]\),[0-9]*/\1/g'`"
     if [ "x${grub_drive}" != "x${install_drive}" ] ; then
         uuid="`$grub_probe --target=fs_uuid --device ${grub_device}`"
         if [ "x${uuid}" = "x" ] ; then


