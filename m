Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1CUehg-0003wq-0h
	for mharc-grub-devel@gnu.org; Thu, 18 Nov 2004 00:19:32 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1CUehe-0003uw-C0
	for grub-devel@gnu.org; Thu, 18 Nov 2004 00:19:30 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1CUehd-0003ts-EK
	for grub-devel@gnu.org; Thu, 18 Nov 2004 00:19:29 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1CUehd-0003tR-92
	for grub-devel@gnu.org; Thu, 18 Nov 2004 00:19:29 -0500
Received: from [209.86.89.65] (helo=smtpauth05.mail.atl.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1CUeYC-0003Av-3r
	for grub-devel@gnu.org; Thu, 18 Nov 2004 00:09:44 -0500
Received: from [63.246.184.92] (helo=[10.0.0.2])
	by smtpauth05.mail.atl.earthlink.net with asmtp (Exim 4.34)
	id 1CUeYB-0007f1-NS
	for grub-devel@gnu.org; Thu, 18 Nov 2004 00:09:43 -0500
Mime-Version: 1.0 (Apple Message framework v619)
In-Reply-To: <FDD576B7-3914-11D9-99D3-000A95A0560C@penguinppc.org>
References: <87actg8ehq.fsf@marco.marco-g.com>
	<FDD576B7-3914-11D9-99D3-000A95A0560C@penguinppc.org>
Content-Type: text/plain; charset=US-ASCII; format=flowed
Message-Id: <0BEA3051-3920-11D9-99D3-000A95A0560C@penguinppc.org>
Content-Transfer-Encoding: 7bit
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Wed, 17 Nov 2004 23:09:38 -0600
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.619)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec79eb2484ea6ee9a77193849a596156c674350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 63.246.184.92
Subject: Re: Partition modules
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
X-List-Received-Date: Thu, 18 Nov 2004 05:19:30 -0000

On Nov 17, 2004, at 9:50 PM, Hollis Blanchard wrote:
>
> I'm seeing a crash on both briQ and my G3, so I'm sprinkling printfs 
> now...

This incremental patch fixes rescue mode "ls" on both systems. I guess 
the patch you sent works on Amiga... pffft. :)

-Hollis

--- partmap/apple.c.orig        2004-11-17 22:30:14.731262376 -0600
+++ partmap/apple.c     2004-11-17 22:32:41.988875816 -0600
@@ -86,6 +86,8 @@ struct grub_apple_part
    grub_uint16_t pad[187];
  };

+static struct grub_partition_map grub_apple_partition_map;
+
  #ifndef GRUB_UTIL
  static grub_dl_t my_mod;
  #endif
@@ -119,6 +121,7 @@ apple_partition_map_iterate (grub_disk_t
        part.len = apart.blockcnt;
        part.offset = pos;
        part.index = partno;
+      part.partmap = &grub_apple_partition_map;

        if (hook (&part))
         return grub_errno;
--- partmap/pc.c.orig   2004-11-17 22:29:24.891839120 -0600
+++ partmap/pc.c        2004-11-17 22:29:39.966547416 -0600
@@ -25,6 +25,8 @@
  #include <grub/misc.h>
  #include <grub/dl.h>

+static struct grub_partition_map grub_pc_partition_map;
+
  #ifndef GRUB_UTIL
  static grub_dl_t my_mod;
  #endif
@@ -97,6 +97,7 @@ pc_partition_map_iterate (grub_disk_t di
    p.offset = 0;
    p.ext_offset = 0;
    p.dos_part = -1;
+  p.partmap = &grub_pc_partition_map;

    while (1)
      {



