Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MZk9d-00075L-Mv
	for mharc-grub-devel@gnu.org; Sat, 08 Aug 2009 07:32:06 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MZk9X-00073Y-Si
	for grub-devel@gnu.org; Sat, 08 Aug 2009 07:31:59 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MZk9T-0006uP-Fc
	for grub-devel@gnu.org; Sat, 08 Aug 2009 07:31:59 -0400
Received: from [199.232.76.173] (port=35775 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MZk9T-0006u9-8U
	for grub-devel@gnu.org; Sat, 08 Aug 2009 07:31:55 -0400
Received: from smtp4-g21.free.fr ([212.27.42.4]:45099)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <blusseau@zetam.org>) id 1MZk9S-0004te-GS
	for grub-devel@gnu.org; Sat, 08 Aug 2009 07:31:55 -0400
Received: from smtp4-g21.free.fr (localhost [127.0.0.1])
	by smtp4-g21.free.fr (Postfix) with ESMTP id 660564C80D7
	for <grub-devel@gnu.org>; Sat,  8 Aug 2009 13:31:20 +0200 (CEST)
Received: from [192.168.1.2] (mar06-2-88-175-100-234.fbx.proxad.net
	[88.175.100.234])
	by smtp4-g21.free.fr (Postfix) with ESMTP id 1DCD44C80D3
	for <grub-devel@gnu.org>; Sat,  8 Aug 2009 13:31:17 +0200 (CEST)
Message-Id: <C194B4C7-DF7A-4ED4-8996-9A42473D8F41@zetam.org>
From: Yves Blusseau <blusseau@zetam.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=US-ASCII; format=flowed; delsp=yes
Content-Transfer-Encoding: 7bit
Mime-Version: 1.0 (Apple Message framework v935.3)
Date: Sat, 8 Aug 2009 13:31:17 +0200
X-Mailer: Apple Mail (2.935.3)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Bug report: crash of grub in case of AppleRaid partitions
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
X-List-Received-Date: Sat, 08 Aug 2009 11:32:00 -0000

Hi,

grub crashed when i try to made an ls -l and if one of my disk contain  
an AppleRaid partition.
ls crash when it try to scan the partition.

vladimir said me that there are bugs in hfsplus.c, that doesn"t handle  
errors correctly.

He made me a quick fix:

diff --git a/fs/hfsplus.c b/fs/hfsplus.c
index eae28d7..c4844fa 100644
--- a/fs/hfsplus.c
+++ b/fs/hfsplus.c
@@ -508,7 +508,7 @@ grub_hfsplus_btree_search (struct  
grub_hfsplus_btree *btree,
                                     btree->nodesize, (char *) node))
         {
           grub_free (node);
-         return grub_errno;
+         return grub_error (GRUB_ERR_BAD_FS, "file not found");
         }

but it told me that a lot of other places have the same bug.

Yves Blusseau


