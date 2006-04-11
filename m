Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1FTHfi-0004a1-TJ
	for mharc-grub-devel@gnu.org; Tue, 11 Apr 2006 08:08:38 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1FTHff-0004Wt-3i
	for grub-devel@gnu.org; Tue, 11 Apr 2006 08:08:35 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1FTHfb-0004Tz-Ry
	for grub-devel@gnu.org; Tue, 11 Apr 2006 08:08:33 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1FTHfb-0004Tm-D0
	for grub-devel@gnu.org; Tue, 11 Apr 2006 08:08:31 -0400
Received: from [147.175.55.175] (helo=meta.morph.sk)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1FTHkS-00086A-HG
	for grub-devel@gnu.org; Tue, 11 Apr 2006 08:13:32 -0400
Received: by meta.morph.sk (Postfix, from userid 1018)
	id CA7AC445; Tue, 11 Apr 2006 14:08:22 +0200 (CEST)
Date: Tue, 11 Apr 2006 14:08:22 +0200
From: Lubomir Kundrak <lkundrak@skosi.org>
To: grub-devel@gnu.org
Message-ID: <20060411120822.GF48945@meta.morph.sk>
Mail-Followup-To: Lubomir Kundrak <lkundrak@skosi.org>, grub-devel@gnu.org
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/1.4.2.1i
Subject: [patch] strncpy misuse in ufs.c]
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
X-List-Received-Date: Tue, 11 Apr 2006 12:08:37 -0000

Now again, to correct list.
Below is the little fix for fs/ufs.c

--- ufs.c.orig  2006-04-10 12:17:10.000000000 +0200
+++ ufs.c       2006-04-10 12:17:32.000000000 +0200
@@ -400,7 +400,7 @@
   unsigned int pos = 0;
   int dirino;

-  grub_strncpy (fpath, path, grub_strlen (path));
+  grub_strncpy (fpath, path, grub_strlen (path)+1);

   /* Skip the first slash.  */
   if (name[0] == '/')

regards,
lubo

-- 
  o	Lubomir Kundrak
 *O*	<lkundrak@skosi.org>, http://skosi.org/~lkundrak/
 (_)	SKOSI -- Slovak OpenSource Initiative



