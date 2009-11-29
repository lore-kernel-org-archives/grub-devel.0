Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NEaaO-0006jC-Jg
	for mharc-grub-devel@gnu.org; Sat, 28 Nov 2009 22:36:32 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NEaaM-0006il-G2
	for grub-devel@gnu.org; Sat, 28 Nov 2009 22:36:30 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NEaaH-0006h5-2Q
	for grub-devel@gnu.org; Sat, 28 Nov 2009 22:36:29 -0500
Received: from [199.232.76.173] (port=36380 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NEaaG-0006gy-SB
	for grub-devel@gnu.org; Sat, 28 Nov 2009 22:36:24 -0500
Received: from solo.fdn.fr ([80.67.169.19]:36643)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <samuel.thibault@labri.fr>) id 1NEaaG-00038U-HH
	for grub-devel@gnu.org; Sat, 28 Nov 2009 22:36:24 -0500
Received: from const.ipv6 (youpi.is-a-geek.org [80.67.176.89])
	(using TLSv1 with cipher AES256-SHA (256/256 bits))
	(Client did not present a certificate)
	by solo.fdn.fr (Postfix) with ESMTP id 5B41A44336
	for <grub-devel@gnu.org>; Sun, 29 Nov 2009 04:36:23 +0100 (CET)
Received: from samy by const.ipv6 with local (Exim 4.69)
	(envelope-from <samuel.thibault@labri.fr>) id 1NEaaE-0003nw-AP
	for grub-devel@gnu.org; Sun, 29 Nov 2009 04:36:22 +0100
Date: Sun, 29 Nov 2009 04:36:22 +0100
From: Samuel Thibault <samuel.thibault@ens-lyon.org>
To: grub-devel@gnu.org
Message-ID: <20091129033622.GY4679@const.famille.thibault.fr>
References: <20091129010043.GK4679@const.famille.thibault.fr>
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="4ZLFUWh1odzi/v6L"
Content-Disposition: inline
In-Reply-To: <20091129010043.GK4679@const.famille.thibault.fr>
User-Agent: Mutt/1.5.12-2006-07-14
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: grub-install crash on GNU/Hurd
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
X-List-Received-Date: Sun, 29 Nov 2009 03:36:30 -0000


--4ZLFUWh1odzi/v6L
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Here is the patch agains, with -w

Samuel

--4ZLFUWh1odzi/v6L
Content-Type: text/plain; charset=us-ascii
Content-Disposition: attachment; filename=patch

=== modified file 'util/grub-probe.c'
--- util/grub-probe.c	2009-11-25 23:10:02 +0000
+++ util/grub-probe.c	2009-11-29 03:30:50 +0000
@@ -238,6 +238,8 @@
 
   if (print == PRINT_FS)
     {
+      if (path)
+        {
       struct stat st;
 
       stat (path, &st);
@@ -266,6 +268,7 @@
 	  if (memcmp (filebuf_via_grub, filebuf_via_sys, file->size))
 	    grub_util_error ("files differ");
 	}
+	}
 
       printf ("%s\n", fs->name);
     }


--4ZLFUWh1odzi/v6L--


