Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Npkev-0002gB-8q
	for mharc-grub-devel@gnu.org; Thu, 11 Mar 2010 10:50:49 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Npket-0002e8-5q
	for grub-devel@gnu.org; Thu, 11 Mar 2010 10:50:47 -0500
Received: from [140.186.70.92] (port=37916 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Npker-0002d6-Vu
	for grub-devel@gnu.org; Thu, 11 Mar 2010 10:50:46 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <skodabenz@gmail.com>) id 1Npkeq-0002jd-AT
	for grub-devel@gnu.org; Thu, 11 Mar 2010 10:50:45 -0500
Received: from mail-bw0-f219.google.com ([209.85.218.219]:40345)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <skodabenz@gmail.com>) id 1Npkeq-0002jV-4z
	for grub-devel@gnu.org; Thu, 11 Mar 2010 10:50:44 -0500
Received: by bwz19 with SMTP id 19so164125bwz.26
	for <grub-devel@gnu.org>; Thu, 11 Mar 2010 07:50:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type;
	bh=NkZgXzqZkfBXK3P7a9ZDg4w8mCuVccw1WPx5FZFLPeY=;
	b=WJlbZ0yoaitEDqB6LadplEGq4CESUXLLrna8UEgFZOKAIXbQECTbH4Gvx+/lfQB+JO
	+vtzJRfMO4pbz/dlP6CH/ujF4rg115kIWL/vYBF7Jb5lMaW/Ewkblp5KL5kVP+XhmOLD
	RMB5zvZ14M4xKiK434ab7475mNOIpjiLOdxLI=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=G21ORzTzlzkGeGq2xGLqtm1/IZpmoS8lzqsr1VN7apY8Aj+K8xZYESjgRJ3SSrbNlV
	mCsYXhKf8pEUGLBASGZUucrRp0FxrNTdQ/xmJcnVJCksW9RytE+Ke43j4btkwADlQn2q
	7xK19cPeeZyjbyB8n15p+hqEGMkioYyvU6WnY=
MIME-Version: 1.0
Received: by 10.204.34.131 with SMTP id l3mr466080bkd.36.1268322642705; Thu, 
	11 Mar 2010 07:50:42 -0800 (PST)
Date: Thu, 11 Mar 2010 21:20:42 +0530
Message-ID: <3c6a49541003110750l149cee72uc06103fa03c67254@mail.gmail.com>
From: "KESHAV P.R." <skodabenz@gmail.com>
To: grub-devel <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: GIT mirror of BZR repo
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
X-List-Received-Date: Thu, 11 Mar 2010 15:50:47 -0000

I changed .bzr/branch/branch.conf

parent_location = http://bzr.savannah.gnu.org/r/grub/trunk/grub/

to

parent_location = https://code.launchpad.net/~vcs-imports/grub/grub2-bzr

Response time is faster but the amount of data downloaded is way too
much for the size of the patch, downloaded 2100 KB for updating from
rev 2250 to 2251. I use bzr only for grub2 repo. If u guys have any
plans for a git repo (or mirror) , I will be glad to change over to
it.

What exactly is bzr downloading in this 2100 KB apart from this patch ?

[keshav@keshav-laptop grub2_BZR]$ bzr diff -r2250..2251
=== modified file 'ChangeLog'
--- ChangeLog	2010-03-07 22:02:13 +0000
+++ ChangeLog	2010-03-08 22:20:02 +0000
@@ -1,3 +1,8 @@
+2010-03-08  Matt Kraai  <kraai@ftbfs.org>
+
+	* util/i386/pc/grub-setup.c (setup): Fix a grammatical error (Debian
+	bug #559005).
+
 2010-03-07  Vladimir Serbinenko  <phcoder@gmail.com>

 	* genmoddep.awk: Output all missing symbols and not only first.

=== modified file 'util/i386/pc/grub-setup.c'
--- util/i386/pc/grub-setup.c	2010-01-16 00:39:14 +0000
+++ util/i386/pc/grub-setup.c	2010-03-08 22:20:02 +0000
@@ -418,7 +418,7 @@

   grub_util_warn (_("Embedding is not possible.  GRUB can only be
installed in this "
 		    "setup by using blocklists.  However, blocklists are UNRELIABLE and "
-		    "its use is discouraged."));
+		    "their use is discouraged."));
   if (! force)
     grub_util_error (_("if you really want blocklists, use --force"));


[keshav@keshav-laptop grub2_BZR]$


