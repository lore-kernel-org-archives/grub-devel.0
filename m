Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NmvWk-00030x-V8
	for mharc-grub-devel@gnu.org; Wed, 03 Mar 2010 15:50:43 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NmvWj-00030a-58
	for grub-devel@gnu.org; Wed, 03 Mar 2010 15:50:41 -0500
Received: from [140.186.70.92] (port=38850 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NmvWi-00030N-5T
	for grub-devel@gnu.org; Wed, 03 Mar 2010 15:50:40 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <Christian.Franke@t-online.de>) id 1NmvWg-0003Pj-EG
	for grub-devel@gnu.org; Wed, 03 Mar 2010 15:50:40 -0500
Received: from mailout07.t-online.de ([194.25.134.83]:39263)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <Christian.Franke@t-online.de>) id 1NmvWg-0003PX-0V
	for grub-devel@gnu.org; Wed, 03 Mar 2010 15:50:38 -0500
Received: from fwd03.aul.t-online.de (fwd03.aul.t-online.de )
	by mailout07.t-online.de with smtp 
	id 1NmvWd-0005BD-J6; Wed, 03 Mar 2010 21:50:35 +0100
Received: from [10.3.2.2]
	(GW4OB6ZGQh1fFZ5nxuHJTd9lN6XwD-uCL1Si89LJM+gbsghjZx8I-ftx7-9XIXaQxl@[217.235.230.32])
	by fwd03.aul.t-online.de
	with esmtp id 1NmvWO-1BZgK80; Wed, 3 Mar 2010 21:50:20 +0100
Message-ID: <4B8ECB8D.9040106@t-online.de>
Date: Wed, 03 Mar 2010 21:50:21 +0100
From: Christian Franke <Christian.Franke@t-online.de>
User-Agent: Mozilla/5.0 (Windows; U; Windows NT 5.1; en-US;
	rv:1.9.1.7) Gecko/20100104 SeaMonkey/2.0.2
MIME-Version: 1.0
To: grub-devel@gnu.org
Content-Type: multipart/mixed; boundary="------------080506090904070000020800"
X-ID: GW4OB6ZGQh1fFZ5nxuHJTd9lN6XwD-uCL1Si89LJM+gbsghjZx8I-ftx7-9XIXaQxl
X-TOI-MSGID: 4fe2a122-e651-4b13-b81e-22268bda7dc2
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: [PATCH] Add missing include to fix build on Cygwin
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 03 Mar 2010 20:50:41 -0000

This is a multi-part message in MIME format.
--------------080506090904070000020800
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit

This fixes a regression in grub-pe2elf which breaks build on Cygwin.


2010-03-03  Christian Franke<franke@computer.org>

	* util/grub-pe2elf.c: Add missing include "progname.h".
	This fixes build on Cygwin.


-- 
Regards,
Christian Franke


--------------080506090904070000020800
Content-Type: text/x-diff;
 name="grub-1.98-pe2elf.patch"
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment;
 filename="grub-1.98-pe2elf.patch"

=== modified file 'util/grub-pe2elf.c'
--- util/grub-pe2elf.c	2010-01-16 00:26:52 +0000
+++ util/grub-pe2elf.c	2010-03-03 19:54:44 +0000
@@ -29,6 +29,8 @@
 #include <stdlib.h>
 #include <getopt.h>
 
+#include "progname.h"
+
 static struct option options[] = {
   {"help", no_argument, 0, 'h'},
   {"version", no_argument, 0, 'V'},


--------------080506090904070000020800--


