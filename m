Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NpjHE-0002js-OP
	for mharc-grub-devel@gnu.org; Thu, 11 Mar 2010 09:22:16 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NpjHC-0002iX-NX
	for grub-devel@gnu.org; Thu, 11 Mar 2010 09:22:14 -0500
Received: from [140.186.70.92] (port=52963 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NpjH9-0002hK-WC
	for grub-devel@gnu.org; Thu, 11 Mar 2010 09:22:14 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <skodabenz@gmail.com>) id 1NpjH7-0000fB-Re
	for grub-devel@gnu.org; Thu, 11 Mar 2010 09:22:11 -0500
Received: from mail-bw0-f219.google.com ([209.85.218.219]:57290)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <skodabenz@gmail.com>) id 1NpjH7-0000ez-Mk
	for grub-devel@gnu.org; Thu, 11 Mar 2010 09:22:09 -0500
Received: by bwz19 with SMTP id 19so67796bwz.26
	for <grub-devel@gnu.org>; Thu, 11 Mar 2010 06:22:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type;
	bh=g26k3xcWEW2I3JP/mI3A7yz3CVBcFUF8WszzVvX86Yc=;
	b=RLcHlyvfSyPv4cNaZpOoaqWhSr31X8U1IjVJkf+zYu0DN+PID6JzUrAcSfXl+1Upuy
	gWyJ8xNcIfxi7aDkxc9r4/YLT+0k9VkZLCo9hpFodpItm2VVGtcSUgQMMmeburBgpwT4
	KdSD2DAbBbBanNd26/oWnhPjeOwJ4rg0gxelA=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=OnihndAE0l2BiU2SatbCXdUDTRDxNC97kC+D9XPJna237oXeOGEgANvHjzXjTNDkV7
	M3Vn3c2ZPmr1cJ1X+Bf9ksiIJN3PuYnLlkV4RjClgYqFsZ30i4w3Ku7MqLPHgxzUrdKn
	DkcqXUzXU+ZHPE+oBkqmI2PAJqUop4Q2x49J8=
MIME-Version: 1.0
Received: by 10.204.134.6 with SMTP id h6mr3710104bkt.160.1268317259005; Thu, 
	11 Mar 2010 06:20:59 -0800 (PST)
Date: Thu, 11 Mar 2010 19:50:58 +0530
Message-ID: <3c6a49541003110620q186fca42ka92b66380598194f@mail.gmail.com>
From: "KESHAV P.R." <skodabenz@gmail.com>
To: grub-devel <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: GIT mirror of BZR repo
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
X-List-Received-Date: Thu, 11 Mar 2010 14:22:15 -0000

Is it possible to update the GIT repo git://repo.or.cz/grub2.git to be
in sync with BZR repo. Since grub2 changed from svn to bzr it has not
been updated. BZR is very, very slow to update. It downloads about 3
MB for very few changes.

These are the changes that bzr did, for which it downloaded 3 MB of
data (for what?).

[keshav@keshav-laptop grub2_BZR]$ bzr diff -r2249..2250
=== modified file 'ChangeLog'
--- ChangeLog	2010-03-06 20:49:59 +0000
+++ ChangeLog	2010-03-07 22:02:13 +0000
@@ -1,3 +1,7 @@
+2010-03-07  Vladimir Serbinenko  <phcoder@gmail.com>
+
+	* genmoddep.awk: Output all missing symbols and not only first.
+
 2010-03-06  Vladimir Serbinenko  <phcoder@gmail.com>

 	* NEWS: Put the date of 1.98 release.

=== modified file 'genmoddep.awk'
--- genmoddep.awk	2009-11-21 16:33:52 +0000
+++ genmoddep.awk	2010-03-07 22:02:13 +0000
@@ -32,13 +32,12 @@
   else if ($1 != "__gnu_local_gp") {
     printf "%s in %s is not defined\n", $1, module >"/dev/stderr";
     error++;
-    exit;
   }
 }

 # Output the result.
 END {
-  if (error == 1)
+  if (error >= 1)
     exit 1;

   for (mod in modtab) {

[keshav@keshav-laptop grub2_BZR]$

I connect to net using GPRS and I get only about 3-5 kbps speed. It
took 20 mins to just update from rev 2249 to 2250. What exactly is bzr
downloading for such a small patch? I used "bzr pull" . Git is much
faster, it wouldn't take 30 seconds for git to update download and
update the above patch if grub2 was git repo. I request you guys to
re-enable the above mentioned git repo, or tell me some way to make
bzr faster like git (for GPRS speeds). Thank you.

May be helpful :- http://github.com/kfish/git-bzr


