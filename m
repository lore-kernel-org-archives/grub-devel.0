Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1j9rdv-0003R2-Ie
	for mharc-grub-devel@gnu.org; Thu, 05 Mar 2020 09:38:31 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:37276)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1j9rds-0003ME-PR
 for grub-devel@gnu.org; Thu, 05 Mar 2020 09:38:30 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dkiper@net-space.pl>) id 1j9rdr-0001DL-Ce
 for grub-devel@gnu.org; Thu, 05 Mar 2020 09:38:28 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:48125)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
 (Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1j9rdr-0001As-1i
 for grub-devel@gnu.org; Thu, 05 Mar 2020 09:38:27 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:57108 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S999554AbgCEOiY (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 5 Mar 2020 15:38:24 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 5 Mar 2020 15:38:20 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Michael Chang <mchang@suse.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] docs: Update for stopping small mbr gap support
Message-ID: <20200305143820.qikcgpl3iabn4h6j@tomti.i.net-space.pl>
References: <20200305104001.GA32361@mercury>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20200305104001.GA32361@mercury>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
 [fuzzy]
X-Received-From: 84.10.22.86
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
X-List-Received-Date: Thu, 05 Mar 2020 14:38:30 -0000

On Thu, Mar 05, 2020 at 06:40:01PM +0800, Michael Chang wrote:
> Further to the discussion about disabling btrfs zstd support for
> i386-pc[1], this paragraph in manual about mbr gap size doesn't seem to
> hold true any longer.
>
> "You must ensure that the first partition starts at least 31 KiB (63
> sectors) from the start of the disk"
>
> As in many occasions we inevitablely have to provide core image size
> that goes beyond 31 KiB, this statement becomes a true liability as
> people would be misguided and think it is still fine to use small MBR
> gap, that has always been a headache in distribution's upgrade path as
> growing new feature would render the size requirement bigger but no way
> for the user to relocate their partitions.

Could you split this paragraph into a few sentences? Now it does not
read very well...

> The patch tries to correct the paragraph with a more practical size that
> works for grub and also for modern computer systems in general.
>
> [1] https://lists.gnu.org/archive/html/grub-devel/2019-11/msg00025.html
>
> Signed-off-by: Michael Chang <mchang@suse.com>
> ---
>  docs/grub.texi | 20 ++++++++++++++------
>  1 file changed, 14 insertions(+), 6 deletions(-)
>
> diff --git a/docs/grub.texi b/docs/grub.texi
> index 83979af38..651468268 100644
> --- a/docs/grub.texi
> +++ b/docs/grub.texi
> @@ -845,12 +845,20 @@ only be used if the @file{/boot} filesystem is on the same disk that the
>  BIOS boots from, so that GRUB does not have to rely on guessing BIOS drive
>  numbers.
>
> -The GRUB development team generally recommends embedding GRUB before the
> -first partition, unless you have special requirements.  You must ensure that
> -the first partition starts at least 31 KiB (63 sectors) from the start of
> -the disk; on modern disks, it is often a performance advantage to align
> -partitions on larger boundaries anyway, so the first partition might start 1
> -MiB from the start of the disk.
> +The GRUB development team generally recommends embedding GRUB before the first
> +partition, unless you have special requirements. You must ensure that the first
> +partition starts at least 1 MiB from the start of the disk; on modern disks, it

s/; on modern disks, it/. Additionally, on modern disks it/

> +is often a performance advantage to align partitions on larger boundaries and 1
> +MiB is the least common multiple of many used alignment sizes. For SSD, it

s/For SSD, it/E.g. SSD, it/

> +became crucial to have the partition correctly aligned to avoid excessive
> +read-modify-write cycles and thus modern tools set to use 1 MiB as a stardard
> +practice.
> +
> +In case legacy systems that cannot boot if first partition not on the cylinder

s/In case legacy/In case of legacy/
s/partition not/partition is not/

> +boundary, the fallback blocklist install method should remain working for them
> +if the core image growing too much someday. Here we just can't advertise that
> +31 KiB (63 sectors) is a sensible size any longer as that would pose great
> +constraint to include new features as time goes by.

Daniel

