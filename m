Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1BtT1f-0006QC-84
	for mharc-grub-devel@gnu.org; Sat, 07 Aug 2004 11:22:27 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1BtT1e-0006Q2-BV
	for grub-devel@gnu.org; Sat, 07 Aug 2004 11:22:26 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1BtT1d-0006Pq-Qd
	for grub-devel@gnu.org; Sat, 07 Aug 2004 11:22:26 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1BtT1d-0006Pn-Nl
	for grub-devel@gnu.org; Sat, 07 Aug 2004 11:22:25 -0400
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1BtSxq-0006YC-Ax
	for grub-devel@gnu.org; Sat, 07 Aug 2004 11:18:30 -0400
Received: from localhost (charlie.han.nl [145.74.66.9])
	by mail-cn.han.nl (Postfix) with ESMTP id E4718820F
	for <grub-devel@gnu.org>; Sat,  7 Aug 2004 17:18:29 +0200 (CEST)
Received: from mail-cn.han.nl ([145.74.66.11])
	by localhost (charlie.han.nl [145.74.66.9]) (amavisd-new, port 10024)
	with ESMTP id 15095-06 for <grub-devel@gnu.org>;
	Sat,  7 Aug 2004 17:18:25 +0200 (CEST)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id 1DF1A83F6
	for <grub-devel@gnu.org>; Sat,  7 Aug 2004 17:18:21 +0200 (CEST)
Received: from marco.marco-g.com (a82-92-27-129.adsl.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id A2B93C047
	for <grub-devel@gnu.org>; Sat,  7 Aug 2004 16:18:23 +0200 (CEST)
Mail-Copies-To: metgerards@student.han.nl
To: grub-devel@gnu.org
From: Marco Gerards <metgerards@student.han.nl>
Date: Sat, 07 Aug 2004 17:18:43 +0200
Message-ID: <87smazdlik.fsf@marco.marco-g.com>
User-Agent: Gnus/5.1006 (Gnus v5.10.6) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new@vscan-cn.han.nl
Subject: GRUB webpage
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
X-List-Received-Date: Sat, 07 Aug 2004 15:22:26 -0000

Hi,

Because too many people use this mailing list for questions and patches
that are not related to GRUB 2 I prepared a patch for the webpage.

There are two things that I have changed.

1) I made clear that the GRUB version most people use is GRUB Legacy
   and that when they are in doubt they can assume they use GRUB
   Legacy.  I can imagine people do not know which GRUB version they
   use and assume they use the newest (GRUB 2).

2) I changed the CVS checkout example from GRUB 2 to GRUB Legacy.

If someone has another suggestion to prevent confusion, please tell
me.  As I know very little about webpages (and because of the lack of
interest in webpages) all I will do for the GRUB webpage is updating
the text.

Okuji, can I commit this patch?

Thanks,
Marco


Index: grub.en.html
===================================================================
RCS file: /webcvs/grub/grub/grub.en.html,v
retrieving revision 1.43
diff -u -p -u -p -r1.43 grub.en.html
--- grub.en.html	1 Aug 2004 18:22:52 -0000	1.43
+++ grub.en.html	7 Aug 2004 15:09:20 -0000
@@ -130,10 +130,12 @@ GNU).
 </P>
 
 <P>
-Currently, a new breed GRUB is under development, <A
-HREF="#GRUB2">GRUB 2</A>.
-This means what was known as GRUB (i.e. version 0.9x) has become <A
-HREF="#legacy"> GRUB Legacy</A>.
+Currently, a new breed GRUB is under development (but not yet ready
+for production usage), <A HREF="#GRUB2">GRUB 2</A>.  This means what
+was known as GRUB (i.e. version 0.9x) has become <A HREF="#legacy">
+GRUB Legacy</A>.  At the moment GRUB Legacy is used by most people, so
+if you are not completely sure which GRUB version you use it is most
+likely GRUB Legacy.
 </P>
 
 
@@ -232,13 +234,13 @@ In this CVS repository, these two module
 </DL>
 
 <P>
-So, for example, if you want to get GRUB 2, you can specify <samp>grub2</samp>
-like this:
+So, for example, if you want to get GRUB Legacy, you can specify
+<samp>grub</samp> like this:
 </P>
 
 <PRE>
 $ export CVS_RSH="ssh"
-$ cvs -z3 -d:ext:anoncvs@savannah.gnu.org:/cvsroot/grub co grub2
+$ cvs -z3 -d:ext:anoncvs@savannah.gnu.org:/cvsroot/grub co grub
 </PRE>
 
 </td>



