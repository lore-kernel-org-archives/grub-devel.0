Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K6CnI-0005Qn-V3
	for mharc-grub-devel@gnu.org; Tue, 10 Jun 2008 18:58:25 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K6CnH-0005QS-I5
	for grub-devel@gnu.org; Tue, 10 Jun 2008 18:58:23 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K6CnG-0005Q2-6W
	for grub-devel@gnu.org; Tue, 10 Jun 2008 18:58:23 -0400
Received: from [199.232.76.173] (port=42187 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K6CnF-0005Px-Tf
	for grub-devel@gnu.org; Tue, 10 Jun 2008 18:58:22 -0400
Received: from c60.cesmail.net ([216.154.195.49]:6047)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1K6CnF-0008MU-Ee
	for grub-devel@gnu.org; Tue, 10 Jun 2008 18:58:21 -0400
Received: from unknown (HELO relay.cesmail.net) ([192.168.1.81])
	by c60.cesmail.net with ESMTP; 10 Jun 2008 18:58:16 -0400
Received: from [192.168.0.21] (static-72-92-88-10.phlapa.fios.verizon.net
	[72.92.88.10])
	by relay.cesmail.net (Postfix) with ESMTP id BEAF3619058
	for <grub-devel@gnu.org>; Tue, 10 Jun 2008 18:58:16 -0400 (EDT)
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <ca0f59980806101151m34dcd9a0pd575051d6f01398e@mail.gmail.com>
References: <20080604233536.GA21711@thorin>
	<ca0f59980806080011w6859c047v54bf72f680893183@mail.gmail.com>
	<1212910148.14564.4.camel@rd>
	<ca0f59980806080449q1982d4f6r7d3f89b9abae9ac@mail.gmail.com>
	<1212950530.8619.7.camel@dv>
	<ca0f59980806081157v1d6fd59ducd9998c52a2196bc@mail.gmail.com>
	<1212975838.3863.35.camel@dv>
	<ca0f59980806091130n679c5d6av7301ccc738d92699@mail.gmail.com>
	<ca0f59980806100016k4f1307a9y16a260aab94a7887@mail.gmail.com>
	<1213122389.2348.21.camel@dv>
	<ca0f59980806101151m34dcd9a0pd575051d6f01398e@mail.gmail.com>
Content-Type: text/plain
Date: Tue, 10 Jun 2008 18:58:15 -0400
Message-Id: <1213138695.2345.4.camel@dv>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.2 (2.22.2-2.fc9) 
Content-Transfer-Encoding: 7bit
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] biosdisk / open_device() messing up offsets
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
X-List-Received-Date: Tue, 10 Jun 2008 22:58:23 -0000

On Wed, 2008-06-11 at 02:51 +0800, Bean wrote: 
> Hi,
> 
> I spot another bug, please try the new patch.

You probably meant to use (LOG2_EXT2_BLOCK_SIZE (data) + 9) in your
patch because the block size is in 512 bytes units, unlike sizeof:

diff --git a/fs/ext2.c b/fs/ext2.c
index e4ce47b..fb13a80 100644
--- a/fs/ext2.c
+++ b/fs/ext2.c
@@ -260,8 +260,8 @@ grub_ext2_blockgroup (struct grub_ext2_data *data, int group,
   int blkno, blkoff;
 
   group *= sizeof (struct grub_ext2_block_group);
-  blkno = group >> LOG2_EXT2_BLOCK_SIZE (data);
-  blkoff = group  - (blkno << LOG2_EXT2_BLOCK_SIZE (data));
+  blkno = group >> (LOG2_EXT2_BLOCK_SIZE (data) + 9);
+  blkoff = group - (blkno << (LOG2_EXT2_BLOCK_SIZE (data) + 9));
 
   return grub_disk_read (data->disk,
 			 (grub_fshelp_map_block (data->journal,

That appears to fix everything!!!  grub-fstest is loading, GRUB is
working in qemu on the live filesystem, and the normal boot is still
working.

I think we should consider having a journaling layer above
grub_disk_read() that would do the substitution and avoid such bugs in
the future.

-- 
Regards,
Pavel Roskin


