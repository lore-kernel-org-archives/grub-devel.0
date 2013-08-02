Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1V5HIP-00085X-LA
	for mharc-grub-devel@gnu.org; Fri, 02 Aug 2013 11:29:37 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:56367)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <pfsmorigo@br.ibm.com>) id 1V5HIF-00084u-2O
	for grub-devel@gnu.org; Fri, 02 Aug 2013 11:29:36 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <pfsmorigo@br.ibm.com>) id 1V5HI8-0006gu-8C
	for grub-devel@gnu.org; Fri, 02 Aug 2013 11:29:26 -0400
Received: from e8.ny.us.ibm.com ([32.97.182.138]:41445)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <pfsmorigo@br.ibm.com>) id 1V5HI8-0006gJ-2A
	for grub-devel@gnu.org; Fri, 02 Aug 2013 11:29:20 -0400
Received: from /spool/local
	by e8.ny.us.ibm.com with IBM ESMTP SMTP Gateway: Authorized Use Only!
	Violators will be prosecuted
	for <grub-devel@gnu.org> from <pfsmorigo@br.ibm.com>;
	Fri, 2 Aug 2013 16:29:16 +0100
Received: from d01dlp03.pok.ibm.com (9.56.250.168)
	by e8.ny.us.ibm.com (192.168.1.108) with IBM ESMTP SMTP Gateway:
	Authorized Use Only! Violators will be prosecuted; 
	Fri, 2 Aug 2013 16:29:13 +0100
Received: from d01relay02.pok.ibm.com (d01relay02.pok.ibm.com [9.56.227.234])
	by d01dlp03.pok.ibm.com (Postfix) with ESMTP id 8175FC90045
	for <grub-devel@gnu.org>; Fri,  2 Aug 2013 11:29:11 -0400 (EDT)
Received: from d01av05.pok.ibm.com (d01av05.pok.ibm.com [9.56.224.195])
	by d01relay02.pok.ibm.com (8.13.8/8.13.8/NCO v10.0) with ESMTP id
	r72FTCEd126870
	for <grub-devel@gnu.org>; Fri, 2 Aug 2013 11:29:13 -0400
Received: from d01av05.pok.ibm.com (loopback [127.0.0.1])
	by d01av05.pok.ibm.com (8.14.4/8.13.1/NCO v10.0 AVout) with ESMTP id
	r72FTCB6013638
	for <grub-devel@gnu.org>; Fri, 2 Aug 2013 11:29:12 -0400
Received: from imap.linux.ibm.com (maier.raleigh.ibm.com [9.37.253.158])
	by d01av05.pok.ibm.com (8.14.4/8.13.1/NCO v10.0 AVin) with ESMTP id
	r72FTCZs013635
	for <grub-devel@gnu.org>; Fri, 2 Aug 2013 11:29:12 -0400
Received: by imap.linux.ibm.com (Postfix, from userid 48)
	id 965991600002; Fri,  2 Aug 2013 11:29:12 -0400 (EDT)
Received: from beren.br.ibm.com (beren.br.ibm.com [9.18.174.240]) by
	imap.linux.ibm.com (Horde Framework) with HTTP;
	Fri, 02 Aug 2013 11:29:12 -0400
Date: Fri, 02 Aug 2013 11:29:12 -0400
Message-ID: <20130802112912.Horde.W78kmpir309R_9BIJX7hlmA@imap.linux.ibm.com>
From: Paulo Flabiano Smorigo/Brazil/IBM <pfsmorigo@br.ibm.com>
To: grub-devel@gnu.org
Subject: New files to .bzrignore
User-Agent: Internet Messaging Program (IMP) H4 (5.0.22)
Content-Type: multipart/mixed; boundary="=_HRRj3Jir309R_9BIIgqhlmA"
MIME-Version: 1.0
X-TM-AS-MML: No
X-Content-Scanned: Fidelis XPS MAILER
x-cbid: 13080215-0320-0000-0000-0000008794C8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4.x-2.6.x [generic]
X-Received-From: 32.97.182.138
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
X-List-Received-Date: Fri, 02 Aug 2013 15:29:37 -0000

This message is in MIME format.

--=_HRRj3Jir309R_9BIIgqhlmA
Content-Type: text/plain; charset=ISO-8859-1; format=flowed; DelSp=Yes
Content-Disposition: inline

Add bootinfo.txt, grub.chrp, gnulib/float.h and, remove-potcdate.sed  
to the .bzrignore file.

-- 
Paulo Flabiano Smorigo
Software Engineer
Linux Technology Center - IBM Systems & Technology Group


--=_HRRj3Jir309R_9BIIgqhlmA
Content-Type: text/x-patch; charset=us-ascii; name=grub_ignoredfiles.patch
Content-Disposition: attachment; filename=grub_ignoredfiles.patch; size=1196

=== modified file '.bzrignore'
--- .bzrignore	2013-07-25 16:01:48 +0000
+++ .bzrignore	2013-08-02 15:18:59 +0000
@@ -166,6 +166,7 @@
 **/.dirstamp
 Makefile.util.am
 contrib
+grub-core/bootinfo.txt
 grub-core/Makefile.core.am
 grub-core/Makefile.gcry.def
 grub-core/contrib
@@ -173,6 +174,7 @@
 grub-core/genmod.sh
 grub-core/gensyminfo.sh
 grub-core/gmodule.pl
+grub-core/grub.chrp
 grub-core/modinfo.sh
 grub-core/*.module
 grub-core/*.pp
@@ -182,6 +184,7 @@
 grub-core/gnulib/c++defs.h
 grub-core/gnulib/charset.alias
 grub-core/gnulib/configmake.h
+grub-core/gnulib/float.h
 grub-core/gnulib/getopt.h
 grub-core/gnulib/langinfo.h
 grub-core/gnulib/ref-add.sed
@@ -204,6 +207,7 @@
 po/*.po
 po/*.gmo
 po/LINGUAS
+po/remove-potcdate.sed
 include/grub/gcrypt/gcrypt.h
 include/grub/gcrypt/g10lib.h
 po/POTFILES.in

=== modified file 'ChangeLog'
--- ChangeLog	2013-07-25 16:01:48 +0000
+++ ChangeLog	2013-08-02 15:28:41 +0000
@@ -1,3 +1,8 @@
+2013-08-02  Paulo Flabiano Smorigo  <pfsmorigo@br.ibm.com>
+
+	* .bzrignore: Add bootinfo.txt, grub.chrp, gnulib/float.h, and
+	remove-potcdate.sed.
+
 2013-07-25  Andrey Borzenkov <arvidjaar@gmail.com>
 
 	* .bzrignore: Remove grub-core/lib/dtc-grub,


--=_HRRj3Jir309R_9BIIgqhlmA--


