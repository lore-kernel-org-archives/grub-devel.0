Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KSwn9-0002UZ-61
	for mharc-grub-devel@gnu.org; Tue, 12 Aug 2008 12:32:15 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KSwn7-0002QI-8s
	for grub-devel@gnu.org; Tue, 12 Aug 2008 12:32:13 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KSwn5-0002MP-Jc
	for grub-devel@gnu.org; Tue, 12 Aug 2008 12:32:12 -0400
Received: from [199.232.76.173] (port=54992 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KSwn5-0002Ls-DK
	for grub-devel@gnu.org; Tue, 12 Aug 2008 12:32:11 -0400
Received: from moutng.kundenserver.de ([212.227.126.188]:64720)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1KSwn4-00039N-PQ
	for grub-devel@gnu.org; Tue, 12 Aug 2008 12:32:11 -0400
Received: from [85.180.52.249] (e180052249.adsl.alicedsl.de [85.180.52.249])
	by mrelayeu.kundenserver.de (node=mrelayeu4) with ESMTP (Nemesis)
	id 0ML21M-1KSwn33DiT-0008Lc; Tue, 12 Aug 2008 18:32:09 +0200
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <1218558487.19045.8.camel@fz.local>
References: <1218558487.19045.8.camel@fz.local>
Content-Type: multipart/mixed; boundary="=-UTR4Ri6taxlpi4j9GRnG"
Date: Tue, 12 Aug 2008 18:32:14 +0200
Message-Id: <1218558734.19045.10.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.3.1 
X-Provags-ID: V01U2FsdGVkX19IH1mfYHMDUAFeIh6WhyvLTovo1UJVM8v3zpj
	+kQbH3LANc8CvPkKEuOfP7Ski0EdJAKKfEu+jUJ2m8iJtWZwif
	hBf9KsydPBNe+I61hzn/4rKLetsUHXB
X-detected-kernel: by monty-python.gnu.org: Linux 2.6? (barebone, rare!)
Subject: Re: [PATCH] kern/err.c + disk/raid.c error handling fixes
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
X-List-Received-Date: Tue, 12 Aug 2008 16:32:13 -0000


--=-UTR4Ri6taxlpi4j9GRnG
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Am Dienstag, den 12.08.2008, 18:28 +0200 schrieb Felix Zielcke:

Ok naming the old patch kern_err.diff and the new one raid_err.diff
isn't a good idea :(


2008-08-12  Felix Zielcke <fzielcke@z-51.de>
  
        * kern/err.c [GRUB_UTIL]: Include <stdio.h>.
          [GRUB_UTIL] (grub_print_error): Use fprintf (stderr, ...) instead of   
          grub_printf.
        * disk/raid.c (GRUB_MOD_INIT): Use grub_print_error() to show RAID 
        errors and reset grub_errno. Do not give errors to the upper layer.


--=-UTR4Ri6taxlpi4j9GRnG
Content-Disposition: attachment; filename=raid_err.diff
Content-Type: text/x-patch; name=raid_err.diff; charset=UTF-8
Content-Transfer-Encoding: 7bit

Index: disk/raid.c
===================================================================
--- disk/raid.c	(revision 1800)
+++ disk/raid.c	(working copy)
@@ -581,6 +581,8 @@
 {
   grub_device_iterate (&grub_raid_scan_device);
   grub_disk_dev_register (&grub_raid_dev);
+  grub_print_error ();
+  grub_errno = GRUB_ERR_NONE;
 }
 
 GRUB_MOD_FINI(raid)
Index: kern/err.c
===================================================================
--- kern/err.c	(revision 1800)
+++ kern/err.c	(working copy)
@@ -21,6 +21,9 @@
 #include <grub/misc.h>
 #include <stdarg.h>
 
+#ifdef GRUB_UTIL
+#include <stdio.h>
+#endif
 #define GRUB_MAX_ERRMSG		256
 #define GRUB_ERROR_STACK_SIZE	10
 
@@ -121,7 +124,11 @@
   do
     {
       if (grub_errno != GRUB_ERR_NONE)
+#ifdef GRUB_UTIL
+	fprintf (stderr, "error: %s\n", grub_errmsg);
+#else
         grub_printf ("error: %s\n", grub_errmsg);
+#endif
     } 
   while (grub_error_pop ());

--=-UTR4Ri6taxlpi4j9GRnG--



