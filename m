Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1f0T6s-0000T3-VX
	for mharc-grub-devel@gnu.org; Mon, 26 Mar 2018 10:28:30 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:43497)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1f0T6r-0000O0-AH
	for grub-devel@gnu.org; Mon, 26 Mar 2018 10:28:30 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1f0T6n-00066P-5s
	for grub-devel@gnu.org; Mon, 26 Mar 2018 10:28:29 -0400
Received: from boksu.net-space.pl ([185.15.1.105]:35657)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1f0T6m-00064B-Qp
	for grub-devel@gnu.org; Mon, 26 Mar 2018 10:28:25 -0400
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1828652AbeCZO2U (ORCPT <rfc822;grub-devel@gnu.org>);
	Mon, 26 Mar 2018 16:28:20 +0200
Date: Mon, 26 Mar 2018 16:28:20 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: mchang@suse.com, paulepanter@users.sourceforge.net,
	Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] Fix packed-not-aligned error on GCC 8
Message-ID: <20180326142820.GA13283@router-fw-old.local.net-space.pl>
References: <1521617508.7171.729.camel@users.sourceforge.net>
	<20180321094447.5tvd3b2rhhaujuza@mazu>
	<20180322140905.GF7226@router-fw-old.local.net-space.pl>
	<20180326085234.c5fzrs7vrpy335dv@mazu>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20180326085234.c5fzrs7vrpy335dv@mazu>
User-Agent: Mutt/1.3.28i
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 185.15.1.105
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
X-List-Received-Date: Mon, 26 Mar 2018 14:28:30 -0000

On Mon, Mar 26, 2018 at 04:52:34PM +0800, Michael Chang wrote:
> When building with GCC 8, there are several errors regarding packed-not-aligned.
>
> ./include/grub/gpt_partition.h:79:1: error: alignment 1 of ???struct grub_gpt_partentry??? is less than 8 [-Werror=packed-not-aligned]
>
> This patch tries to fix the build error by cleaning up the ambiguity of placing

s/tries to fix/fixes/?

> aligned structure in a packed one. In "struct grub_btrfs_time" and "struct
> grub_gpt_part_type", the aligned attribute seems to be superfluous, and also
> has to be packed, to ensure the structure is bit-to-bit mapped to the format
> laid on disk. I think we could blame to copy and paste error here for the
> mistake. In "struct efi_variable", we have to use grub_efi_packed_guid_t, as
> the name suggests. :)
>
> Signed-off-by: Michael Chang <mchang@suse.com>
> Tested-by: Michael Chang <mchang@suse.com>

Otherwise, Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

If there are no objections I will apply this in a week or so.

Daniel

