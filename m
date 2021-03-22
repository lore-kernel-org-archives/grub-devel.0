Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lONGk-0007vM-0N
	for mharc-grub-devel@gnu.org; Mon, 22 Mar 2021 12:19:06 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:50588)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1lONGi-0007sY-CK
 for grub-devel@gnu.org; Mon, 22 Mar 2021 12:19:04 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:37027)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1lONGc-0000o3-Tv
 for grub-devel@gnu.org; Mon, 22 Mar 2021 12:19:04 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:42316 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2097542AbhCVQSY (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 22 Mar 2021 17:18:24 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 22 Mar 2021 17:18:22 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Derek Foreman <derek@endlessos.org>
Cc: grub-devel@gnu.org, linux@endlessos.org, Daniel Drake <drake@endlessm.com>
Subject: Re: [PATCH] minix: avoid mistakenly probing ext2 filesystems
Message-ID: <20210322161822.v2mug6waudfzl76d@tomti.i.net-space.pl>
References: <20210312180508.641402-1-derek@endlessos.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20210312180508.641402-1-derek@endlessos.org>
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
X-List-Received-Date: Mon, 22 Mar 2021 16:19:04 -0000

On Fri, Mar 12, 2021 at 12:05:08PM -0600, Derek Foreman wrote:
> From: Daniel Drake <drake@endlessm.com>
>
> ext2 (and ext3, ext4) filesystems write the number of free inodes to
> location 0x410.
>
> On a minix filesystem, that same location is used for the minix superblock
> magic number.
>
> If the number of free inodes on an ext2 filesystem is equal to any
> of the four minix superblock magic values plus any multiple of 65536,
> grub's minix filesystem code will probe it as a minix filesystem.
>
> In the case of an OS using ext2 as the root filesystem, since there will
> ordinarily be some amount of file creation and deletion on every bootup,
> it effectively means that this situation has a 1:16384 chance of being hit
> on every reboot.
>
> This will cause grub's filesystem probing code to mistakenly identify an
> ext2 filesystem as minix. This can be seen by e.g. "search --label"
> incorrectly indicating that no such ext2 partition with matching label
> exists, whereas in fact it does.
>
> After spotting the rough cause of the issue I was facing here, I borrowed
> much of the diagnosis/explanation from meierfra who found and investigated
> the same issue in util-linux in 2010:
>
> https://bugs.launchpad.net/ubuntu/+source/util-linux/+bug/518582
>
> This was fixed in util-linux by having the minix code check for the
> ext2 magic. Do the same here.
>
> Signed-off-by: Daniel Drake <drake@endlessm.com>
> Reviewed-by: Derek Foreman <derek@endlessos.org>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

> ---
>
> This bug fix was previously sent to the grub-devel list once before:
>  https://lists.gnu.org/archive/html/grub-devel/2020-05/msg00205.html
> but received no response, so I'm bring it up again.
>
> If my understanding is correct, the bytes in question overlap with the
> "maximum file system size" field in the minix superblock, which will
> never contain the ext2 magic byte pattern, so there shouldn't be any
> unintended side effects.
>
>  grub-core/fs/minix.c | 19 ++++++++++++++++++-
>  1 file changed, 18 insertions(+), 1 deletion(-)
>
> diff --git a/grub-core/fs/minix.c b/grub-core/fs/minix.c
> index d0d08363c..db0a83feb 100644
> --- a/grub-core/fs/minix.c
> +++ b/grub-core/fs/minix.c
> @@ -38,6 +38,8 @@ GRUB_MOD_LICENSE ("GPLv3+");
>  #define GRUB_MINIX_MAGIC_30	0x138F
>  #endif
>
> +#define	EXT2_MAGIC		0xEF53
> +
>  #define GRUB_MINIX_INODE_DIR_BLOCKS	7
>  #define GRUB_MINIX_LOG2_BSIZE	1
>  #define GRUB_MINIX_ROOT_INODE	1
> @@ -466,7 +468,22 @@ grub_minix_find_file (struct grub_minix_data *data, const char *path)
>  static struct grub_minix_data *
>  grub_minix_mount (grub_disk_t disk)
>  {
> -  struct grub_minix_data *data;
> +  struct grub_minix_data *data = NULL;
> +  grub_uint16_t ext2_marker;
> +
> +  grub_disk_read (disk, 1 * 2, 56, sizeof (ext2_marker),
> +                  &ext2_marker);
> +  if (grub_errno)
> +    goto fail;
> +
> +  /* ext2 filesystems can sometimes be mistakenly identified
> +   * as minix, e.g. due to the number of free ext2 inodes being
> +   * written to the same location where the minix superblock
> +   * magic is found.
> +   * Avoid such situations by skipping any filesystems that
> +   * have the ext2 superblock magic. */
> +  if (ext2_marker == grub_cpu_to_le16_compile_time (EXT2_MAGIC))
> +    goto fail;
>
>    data = grub_malloc (sizeof (struct grub_minix_data));
>    if (!data)
> --
> 2.26.2
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

