Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mNDc0-0004kR-PD
	for mharc-grub-devel@gnu.org; Mon, 06 Sep 2021 08:20:33 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:45698)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1mNDby-0004js-7E
 for grub-devel@gnu.org; Mon, 06 Sep 2021 08:20:30 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:41628)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1mNDbv-0005ZG-Fu
 for grub-devel@gnu.org; Mon, 06 Sep 2021 08:20:28 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:57040 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2100249AbhIFMUR (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 6 Sep 2021 14:20:17 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 6 Sep 2021 14:20:15 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Erwan Velu <erwanaliasr1@gmail.com>
Cc: grub-devel@gnu.org, a.rougemont@criteo.com,
 Erwan Velu <e.velu@criteo.com>, cmaiolino@redhat.com
Subject: Re: [PATCH] fs/xfs: Avoid unreadble filesystem if V4 superblock
Message-ID: <20210906122015.4sbzvfxla4c3yqoj@tomti.i.net-space.pl>
References: <20210825133152.1165682-1-e.velu@criteo.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20210825133152.1165682-1-e.velu@criteo.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 06 Sep 2021 12:20:30 -0000

On Wed, Aug 25, 2021 at 03:31:52PM +0200, Erwan Velu wrote:
> Commit 8b1e5d1936fffc490510e85c95f93248453586c1 introduced the support
> of bigtime by adding the some features in inodes V3.
>
> This change extended grub_xfs_inode struct by 76 bytes but also changed the
> computation of XFS_V3_INODE_SIZE & XFS_V2_INODE_SIZE.
>
> Prior this commit, XFS_V2_INODE_SIZE was 100 bytes, after the commit it's 84 bytes.
> XFS_V2_INODE_SIZE becomes 16 bytes too small.
>
> As a result, the data structure aren't properly aligned and generates
> "attempt to read or write outside of partition" errors when trying to
> read the filesystem.
>
>                              GNU GRUB  version 2.11
> 	....
> 	grub> set debug=efi,gpt,xfs
> 	grub> insmod part_gpt
> 	grub> ls (hd0,gpt1)/
> 	partmap/gpt.c:93: Read a valid GPT header
> 	partmap/gpt.c:115: GPT entry 0: start=4096, length=1953125
> 	fs/xfs.c:931: Reading sb
> 	fs/xfs.c:270: Validating superblock
> 	fs/xfs.c:295: XFS v4 superblock detected
> 	fs/xfs.c:962: Reading root ino 128
> 	fs/xfs.c:515: Reading inode (128) - 64, 0
> 	fs/xfs.c:515: Reading inode (739521961424144223) - 344365866970255880, 3840
> 	error: attempt to read or write outside of partition.
>
> This commit change the XFS_V2_INODE_SIZE computation by substracting 76
> instead of 92 from the actual size of grub_xfs_inode.
> This 76 value is coming from the added :
> 	20 uint8   unused5
> 	 1 uint64  flags2
>         48 uint8   unused6
>
> This patch explicit the split between the v2 and v3 parts of structure.
> The unused4 is still ending to the v2 structures and the v3 starts at unused5.
> This will avoid future corruption of v2 or v3.
>
> The XFS_V2_INODE_SIZE is returning to its expected size and the
> filesystem is back to a readable state.
>
>                       GNU GRUB  version 2.11
> 	....
> 	grub> set debug=efi,gpt,xfs
> 	grub> insmod part_gpt
> 	grub> ls (hd0,gpt1)/
> 	partmap/gpt.c:93: Read a valid GPT header
> 	partmap/gpt.c:115: GPT entry 0: start=4096, length=1953125
> 	fs/xfs.c:931: Reading sb
> 	fs/xfs.c:270: Validating superblock
> 	fs/xfs.c:295: XFS v4 superblock detected
> 	fs/xfs.c:962: Reading root ino 128
> 	fs/xfs.c:515: Reading inode (128) - 64, 0
> 	fs/xfs.c:515: Reading inode (128) - 64, 0
> 	fs/xfs.c:931: Reading sb
> 	fs/xfs.c:270: Validating superblock
> 	fs/xfs.c:295: XFS v4 superblock detected
> 	fs/xfs.c:962: Reading root ino 128
> 	fs/xfs.c:515: Reading inode (128) - 64, 0
> 	fs/xfs.c:515: Reading inode (128) - 64, 0
> 	fs/xfs.c:515: Reading inode (128) - 64, 0
> 	fs/xfs.c:515: Reading inode (131) - 64, 768
> 	efi/ fs/xfs.c:515: Reading inode (3145856) - 1464904, 0
> 	grub2/ fs/xfs.c:515: Reading inode (132) - 64, 1024
> 	grub/ fs/xfs.c:515: Reading inode (139) - 64, 2816
> 	grub>
>
> Signed-off-by: Erwan Velu <e.velu@criteo.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

