Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UZNlU-0005kC-CA
	for mharc-grub-devel@gnu.org; Mon, 06 May 2013 11:55:48 -0400
Received: from eggs.gnu.org ([208.118.235.92]:44112)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <pfsmorigo@br.ibm.com>) id 1UZNlL-0005ir-7M
	for grub-devel@gnu.org; Mon, 06 May 2013 11:55:44 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <pfsmorigo@br.ibm.com>) id 1UZNlG-0003pH-8w
	for grub-devel@gnu.org; Mon, 06 May 2013 11:55:39 -0400
Received: from e9.ny.us.ibm.com ([32.97.182.139]:56460)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <pfsmorigo@br.ibm.com>) id 1UZNlG-0003oa-1w
	for grub-devel@gnu.org; Mon, 06 May 2013 11:55:34 -0400
Received: from /spool/local
	by e9.ny.us.ibm.com with IBM ESMTP SMTP Gateway: Authorized Use Only!
	Violators will be prosecuted
	for <grub-devel@gnu.org> from <pfsmorigo@br.ibm.com>;
	Mon, 6 May 2013 11:55:30 -0400
Received: from d01dlp01.pok.ibm.com (9.56.250.166)
	by e9.ny.us.ibm.com (192.168.1.109) with IBM ESMTP SMTP Gateway:
	Authorized Use Only! Violators will be prosecuted; 
	Mon, 6 May 2013 11:55:28 -0400
Received: from d01relay02.pok.ibm.com (d01relay02.pok.ibm.com [9.56.227.234])
	by d01dlp01.pok.ibm.com (Postfix) with ESMTP id 6A73738C804F
	for <grub-devel@gnu.org>; Mon,  6 May 2013 11:55:27 -0400 (EDT)
Received: from d01av05.pok.ibm.com (d01av05.pok.ibm.com [9.56.224.195])
	by d01relay02.pok.ibm.com (8.13.8/8.13.8/NCO v10.0) with ESMTP id
	r46FtRJ2307190
	for <grub-devel@gnu.org>; Mon, 6 May 2013 11:55:27 -0400
Received: from d01av05.pok.ibm.com (loopback [127.0.0.1])
	by d01av05.pok.ibm.com (8.14.4/8.13.1/NCO v10.0 AVout) with ESMTP id
	r46FtR9T023032
	for <grub-devel@gnu.org>; Mon, 6 May 2013 11:55:27 -0400
Received: from imap.linux.ibm.com (maier.raleigh.ibm.com [9.37.253.158])
	by d01av05.pok.ibm.com (8.14.4/8.13.1/NCO v10.0 AVin) with ESMTP id
	r46FtRWC023019
	for <grub-devel@gnu.org>; Mon, 6 May 2013 11:55:27 -0400
Received: by imap.linux.ibm.com (Postfix, from userid 48)
	id 231F41600031; Mon,  6 May 2013 11:55:27 -0400 (EDT)
Received: from beren.br.ibm.com (beren.br.ibm.com [9.18.227.100]) by
	imap.linux.ibm.com (Horde Framework) with HTTP;
	Mon, 06 May 2013 11:55:27 -0400
Date: Mon, 06 May 2013 11:55:27 -0400
Message-ID: <20130506115527.Horde.dJN5hZir309Rh9JvESQBSjA@imap.linux.ibm.com>
From: Paulo Flabiano Smorigo/Brazil/IBM <pfsmorigo@br.ibm.com>
To: grub-devel@gnu.org
Subject: [PATCH] Add a check for network cards in bootp command
User-Agent: Internet Messaging Program (IMP) H4 (5.0.22)
Content-Type: multipart/mixed; boundary="=_Kfqbzpir309Rh9JvDlwxSjA"
MIME-Version: 1.0
X-TM-AS-MML: No
X-Content-Scanned: Fidelis XPS MAILER
x-cbid: 13050615-7182-0000-0000-0000068EAD46
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4.x-2.6.x [generic]
X-Received-From: 32.97.182.139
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
X-List-Received-Date: Mon, 06 May 2013 15:55:45 -0000

This message is in MIME format.

--=_Kfqbzpir309Rh9JvDlwxSjA
Content-Type: text/plain; charset=ISO-8859-1; format=flowed; DelSp=Yes
Content-Disposition: inline

Hi all,

This fix add a check for a network card before continue the bootp  
command execution.

Thanks,
-- 
Paulo Flabiano Smorigo
Software Engineer
Linux Technology Center - IBM Systems & Technology Group


--=_Kfqbzpir309Rh9JvDlwxSjA
Content-Type: text/x-patch; charset=us-ascii;
 name=grub_bootpcmd_crash_final.patch
Content-Disposition: attachment; filename=grub_bootpcmd_crash_final.patch;
 size=1204

=== modified file 'ChangeLog'
--- ChangeLog	2013-05-05 16:16:48 +0000
+++ ChangeLog	2013-05-06 15:49:29 +0000
@@ -1,3 +1,9 @@
+2013-05-06 Paulo Flabiano Smorigo <pfsmorigo@br.ibm.com>
+
+	* grub-core/net/bootp.c (grub_cmd_bootp): Check if there is any card
+	present.
+	* include/grub/err.h (grub_err_t): New enum value GRUB_ERR_NET_NO_CARD.
+
 2013-05-05  Bean  <bean123ch@gmail.com>
 
 	* grub-core/commands/testspeed.c: New command testspeed.

=== modified file 'grub-core/net/bootp.c'
--- grub-core/net/bootp.c	2013-01-20 13:24:47 +0000
+++ grub-core/net/bootp.c	2013-05-06 15:21:48 +0000
@@ -444,6 +444,12 @@
     ncards++;
   }
 
+  if (ncards == 0)
+    {
+      err = grub_error (GRUB_ERR_NET_NO_CARD, N_("no network card found"));
+      return err;
+    }
+
   ifaces = grub_zalloc (ncards * sizeof (ifaces[0]));
   if (!ifaces)
     return grub_errno;

=== modified file 'include/grub/err.h'
--- include/grub/err.h	2013-01-11 20:32:42 +0000
+++ include/grub/err.h	2013-05-06 15:21:48 +0000
@@ -62,6 +62,7 @@
     GRUB_ERR_NET_ROUTE_LOOP,
     GRUB_ERR_NET_NO_ROUTE,
     GRUB_ERR_NET_NO_ANSWER,
+    GRUB_ERR_NET_NO_CARD,
     GRUB_ERR_WAIT,
     GRUB_ERR_BUG,
     GRUB_ERR_NET_PORT_CLOSED,


--=_Kfqbzpir309Rh9JvDlwxSjA--


