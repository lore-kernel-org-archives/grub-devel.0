Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1osRVG-00089h-NQ
	for mharc-grub-devel@gnu.org; Tue, 08 Nov 2022 11:31:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1osRUn-00080q-9U
 for grub-devel@gnu.org; Tue, 08 Nov 2022 11:30:43 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1osRUT-0003ni-BD
 for grub-devel@gnu.org; Tue, 08 Nov 2022 11:30:28 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:53574 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2157497AbiKHQaI (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 8 Nov 2022 17:30:08 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 8 Nov 2022 17:30:04 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Arsen =?utf-8?Q?Arsenovi=C4=87?= <arsen@aarsen.me>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] grub-core: Pass -P to zpool status
Message-ID: <20221108163004.dgoampntz2vqgedz@tomti.i.net-space.pl>
References: <20221107232236.3693358-1-arsen@aarsen.me>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20221107232236.3693358-1-arsen@aarsen.me>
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
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 08 Nov 2022 16:30:47 -0000

On Tue, Nov 08, 2022 at 12:22:36AM +0100, Arsen Arsenović via Grub-devel wrote:
> zpool status by default prints basenames of VDEVs, which means that GRUB
> would have to go around guessing to see whether a VDEV exists.  Instead,
> it'd be more robust to simply tell zpool to give us full paths to VDEVs
> via -P.

Missing "Signed-off-by: Arsen Arsenović <arsen@aarsen.me>" line.
I can add it on your behalf if you are OK with it.

Otherwise Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>...

I will commit this patch in a week or so if I do not hear any objections
from folks more experienced with ZFS than I.

Daniel

> ---
> Hey there,
>
> While setting up a new GNU+Linux install on a ZFS root, using /dev/disk/by-id/
> aliases for VDEVs rather than just /dev/?d* nodes, grub-mkconfig started
> failing as a result of (for instance) /dev/ata-... not existing.  This was
> caused by a workaround for zfs status not printing full paths to VDEVs by
> default, but this can be solved more directly by just telling zpool status to
> print full paths instead.
>
> Apologies if I missed anything, I'm writing this in a hurry during a very
> hectic week.
>
> Thanks!
>
>  grub-core/osdep/unix/getroot.c | 7 ++++---
>  1 file changed, 4 insertions(+), 3 deletions(-)
>
> diff --git a/grub-core/osdep/unix/getroot.c b/grub-core/osdep/unix/getroot.c
> index 7d2a29f31..cde821eb9 100644
> --- a/grub-core/osdep/unix/getroot.c
> +++ b/grub-core/osdep/unix/getroot.c
> @@ -229,14 +229,15 @@ grub_util_find_root_devices_from_poolname (char *poolname)
>    char name[PATH_MAX + 1], state[257], readlen[257], writelen[257];
>    char cksum[257], notes[257];
>    unsigned int dummy;
> -  const char *argv[4];
> +  const char *argv[5];
>    pid_t pid;
>    int fd;
>
>    argv[0] = "zpool";
>    argv[1] = "status";
> -  argv[2] = poolname;
> -  argv[3] = NULL;
> +  argv[2] = "-P";
> +  argv[3] = poolname;
> +  argv[4] = NULL;
>
>    pid = grub_util_exec_pipe (argv, &fd);
>    if (!pid)

