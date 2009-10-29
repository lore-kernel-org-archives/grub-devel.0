Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N3WSE-0006Kv-3m
	for mharc-grub-devel@gnu.org; Thu, 29 Oct 2009 10:58:22 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N3WSB-0006Jr-8K
	for grub-devel@gnu.org; Thu, 29 Oct 2009 10:58:19 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N3WS6-0006IT-8g
	for grub-devel@gnu.org; Thu, 29 Oct 2009 10:58:18 -0400
Received: from [199.232.76.173] (port=41691 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N3WS6-0006IP-1X
	for grub-devel@gnu.org; Thu, 29 Oct 2009 10:58:14 -0400
Received: from mail-px0-f189.google.com ([209.85.216.189]:49160)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <andrew.p.clausen@gmail.com>) id 1N3WS5-0002Dj-Gz
	for grub-devel@gnu.org; Thu, 29 Oct 2009 10:58:13 -0400
Received: by pxi27 with SMTP id 27so1279946pxi.25
	for <grub-devel@gnu.org>; Thu, 29 Oct 2009 07:58:10 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:date
	:x-google-sender-auth:message-id:subject:from:to:content-type;
	bh=6fm0m2licvU7K1yFdAH0sTi2lSbf7Ohy1HNH4+oA9Ro=;
	b=Xmm1BPiwDf6RnPAD4Vl2uTRbMza/rY4/Bfn923fiLW31C1Nxk7gaGMJ4DZiB4kKqBI
	s02UPxteUCxOR3JsuNYS5KCXL5GNWSPaVSYk13MLUUr4CIlgkA9sXlMa/t9BzZ3www/U
	TKiQ8WqckyithNLK8DsKqryO3A4qdIHHdl5hU=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:date:x-google-sender-auth:message-id:subject
	:from:to:content-type;
	b=S7nIgtd/I1d8qedu2GZJZTZFtszvfawLulkb/vg4X+A1mWG3Llb/sRP33l3+pS+6XU
	NXjT6cPu8luk0ClV4Ep0Be8Oftx4/flwiw61rEhQFMcnOx+trQ41d/BlYkg5yw3denfb
	GTedi+xVGUekqRgN9gucVMENGfXZB6ncH+RaQ=
MIME-Version: 1.0
Sender: andrew.p.clausen@gmail.com
Received: by 10.140.226.14 with SMTP id y14mr7818rvg.8.1256828289841; Thu, 29 
	Oct 2009 07:58:09 -0700 (PDT)
Date: Thu, 29 Oct 2009 14:58:09 +0000
X-Google-Sender-Auth: a84326c6915872df
Message-ID: <57a6d2110910290758i23de79c1y2b87513f674023b@mail.gmail.com>
From: Andrew Clausen <clausen@econ.upenn.edu>
To: grub-devel@gnu.org
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: [patch] grub incorrectly identifies ext3 as fat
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
X-List-Received-Date: Thu, 29 Oct 2009 14:58:19 -0000

Hi all,

grub (both the boot loader, and grub-probe) incorrectly identifies my
ext3 partition as containing a fat file system. This means it can't
boot without manual tweaking.  The problem is caused by stale fat
signatures... this is probably a common problem, as mke2fs often
doesn't wipe old signatures.

I wrote a patch.  In order for a file system to be considered
detected, dir() must not only succeed, it also must find at least one
file or directory. This is pretty effective at ruling out misdetecting
a filesystem based on a stale signature that wasn't wiped by mkfs.
This shouldn't have any collateral damage, because empty file systems
are useless to Grub.

I filed a bug report here:
https://bugs.launchpad.net/ubuntu/+source/grub2/+bug/463015

--- grub-1.97~beta4/kern/fs.c 2009-07-16 18:14:09.000000000 -0400
+++ grub-1.97~beta4-fixed/kern/fs.c 2009-10-28 22:36:49.000000000 -0400
@@ -65,12 +65,14 @@
 grub_fs_probe (grub_device_t device)
 {
   grub_fs_t p;
+ int found_file;
   auto int dummy_func (const char *filename,
          const struct grub_dirhook_info *info);

   int dummy_func (const char *filename __attribute__ ((unused)),
     const struct grub_dirhook_info *info __attribute__ ((unused)))
     {
+ found_file = 1;
       return 1;
     }

@@ -82,8 +84,10 @@
       for (p = grub_fs_list; p; p = p->next)
  {
    grub_dprintf ("fs", "Detecting %s...\n", p->name);
+
+ found_file = 0;
    (p->dir) (device, "/", dummy_func);
- if (grub_errno == GRUB_ERR_NONE)
+ if (grub_errno == GRUB_ERR_NONE && found_file)
      return p;

    grub_error_push ();

Cheers,
Andrew


