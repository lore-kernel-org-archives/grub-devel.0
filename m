Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Cvq52-0005Aa-Vl
	for mharc-grub-devel@gnu.org; Mon, 31 Jan 2005 23:56:01 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Cvq3J-0004bM-TD
	for grub-devel@gnu.org; Mon, 31 Jan 2005 23:54:14 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Cvq2z-0004R8-To
	for grub-devel@gnu.org; Mon, 31 Jan 2005 23:53:56 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Cvq2z-0004Pc-I1
	for grub-devel@gnu.org; Mon, 31 Jan 2005 23:53:53 -0500
Received: from [62.57.157.63] (helo=pulsar.hadrons.org)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1Cvpia-0002li-Hk
	for grub-devel@gnu.org; Mon, 31 Jan 2005 23:32:48 -0500
Received: from zulo.hadrons.org ([192.168.1.5])
	by pulsar.hadrons.org with esmtp (Exim 3.36 #1 (Debian))
	id 1CvpkF-0004Vz-00
	for <grub-devel@gnu.org>; Tue, 01 Feb 2005 05:34:31 +0100
Received: from guillem by zulo.hadrons.org with local (Exim 4.44)
	id 1Cvpik-000132-KQ
	for grub-devel@gnu.org; Tue, 01 Feb 2005 05:32:58 +0100
Date: Tue, 1 Feb 2005 05:32:58 +0100
From: Guillem Jover <guillem@hadrons.org>
To: grub-devel@gnu.org
Message-ID: <20050201043258.GA3969@zulo.hadrons.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/1.5.6+20040907i
Sender: Guillem Jover <guillem@hadrons.org>
Subject: multiboot module help fix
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
X-List-Received-Date: Tue, 01 Feb 2005 04:55:58 -0000

Hi,

Just a trivial fix.

2005-02-01  Guillem Jover  <guillem@hadrons.org>

	* loader/i386/pc/multiboot_normal.c (GRUB_MOD_INIT): Fix module help
	info.

diff -Naur -x CVS grub2-cvs/loader/i386/pc/multiboot_normal.c grub2.module/loader/i386/pc/multiboot_normal.c
--- grub2-cvs/loader/i386/pc/multiboot_normal.c	2004-09-17 11:36:52.000000000 +0200
+++ grub2.module/loader/i386/pc/multiboot_normal.c	2005-02-01 05:10:07.000000000 +0100
@@ -50,7 +50,7 @@
   
   grub_register_command ("module", grub_normal_cmd_module,
 			 GRUB_COMMAND_FLAG_BOTH | GRUB_COMMAND_FLAG_NO_ARG_PARSE,
-			 "multiboot FILE [ARGS...]",
+			 "module FILE [ARGS...]",
 			 "Load a multiboot module", 0);
 }
 



