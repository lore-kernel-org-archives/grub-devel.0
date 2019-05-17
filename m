Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hRc3Y-0007aq-CS
	for mharc-grub-devel@gnu.org; Fri, 17 May 2019 08:33:48 -0400
Received: from eggs.gnu.org ([209.51.188.92]:47380)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1hRc3U-0007Uq-GC
	for grub-devel@gnu.org; Fri, 17 May 2019 08:33:45 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1hRbwo-0006jJ-T1
	for grub-devel@gnu.org; Fri, 17 May 2019 08:26:52 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:53911)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1hRbwo-0006Tk-AC
	for grub-devel@gnu.org; Fri, 17 May 2019 08:26:50 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:46714 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1870033AbfEQM0f (ORCPT <rfc822;grub-devel@gnu.org>);
	Fri, 17 May 2019 14:26:35 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Fri, 17 May 2019 14:26:32 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Michael Chang <mchang@suse.com>, neil@nmacleod.com
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] f2fs: Fix gcc9 error -Werror=maybe-uninitialized
Message-ID: <20190517122632.7u5ee25qlcycdxoz@tomti.i.net-space.pl>
References: <20190517090019.8357-1-mchang@suse.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20190517090019.8357-1-mchang@suse.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 84.10.22.86
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 17 May 2019 12:33:45 -0000

CC-ing neil@nmacleod.com

Michael, thank you for posting the patch.

Neil, does it solve your problem?

Daniel

On Fri, May 17, 2019 at 05:00:19PM +0800, Michael Chang wrote:
> The function grub_get_node_path could return uninitialized offset with
> level == 0 if the block is greater than direct_index + 2*direct_blks +
> 2*indirect_blks + dindirect_blks. The uninitialized offset is then used
> by function grub_f2fs_get_block because level == 0 is valid and
> meaningful return to be processed.
>
> The fix is to set level = -1 as return value by grub_get_node_path to
> signify an error that the input block cannot be handled. Any caller
> should therefore check level is negative or not before processing the
> output.
>
> Reported-by: Neil MacLeod <neil@nmacleod.com>
> Signed-off-by: Michael Chang <mchang@suse.com>
> ---
>  grub-core/fs/f2fs.c | 7 ++++++-
>  1 file changed, 6 insertions(+), 1 deletion(-)
>
> diff --git a/grub-core/fs/f2fs.c b/grub-core/fs/f2fs.c
> index 644653dbe..bb28b291b 100644
> --- a/grub-core/fs/f2fs.c
> +++ b/grub-core/fs/f2fs.c
> @@ -702,7 +702,7 @@ grub_get_node_path (struct grub_f2fs_inode *inode, grub_uint32_t block,
>    grub_uint32_t dindirect_blks = indirect_blks * NIDS_PER_BLOCK;
>    grub_uint32_t direct_index = DEF_ADDRS_PER_INODE;
>    int n = 0;
> -  int level = 0;
> +  int level = -1;
>
>    if (inode->i_inline & F2FS_INLINE_XATTR)
>      direct_index -= F2FS_INLINE_XATTR_ADDRS;
> @@ -712,6 +712,7 @@ grub_get_node_path (struct grub_f2fs_inode *inode, grub_uint32_t block,
>    if (block < direct_index)
>      {
>        offset[n] = block;
> +      level = 0;
>        goto got;
>      }
>
> @@ -860,6 +861,10 @@ grub_f2fs_get_block (grub_fshelp_node_t node, grub_disk_addr_t block_ofs)
>    int level, i;
>
>    level = grub_get_node_path (inode, block_ofs, offset, noffset);
> +
> +  if (level < 0)
> +    return -1;
> +
>    if (level == 0)
>      return grub_le_to_cpu32 (inode->i_addr[offset[0]]);
>
> --
> 2.16.4

