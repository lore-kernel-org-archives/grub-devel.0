Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gEXzE-00077v-4l
	for mharc-grub-devel@gnu.org; Mon, 22 Oct 2018 07:03:04 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:42130)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gEXz9-00076b-Mk
	for grub-devel@gnu.org; Mon, 22 Oct 2018 07:03:00 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gEXz3-0004cH-Va
	for grub-devel@gnu.org; Mon, 22 Oct 2018 07:02:59 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:45893)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1gEXz1-0004Xc-Vx
	for grub-devel@gnu.org; Mon, 22 Oct 2018 07:02:52 -0400
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@dibed.net-space.pl)) by router-fw-old.i.net-space.pl
	id S1876372AbeJVLCp (ORCPT <rfc822;grub-devel@gnu.org>);
	Mon, 22 Oct 2018 13:02:45 +0200
Date: Mon, 22 Oct 2018 13:02:45 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Goffredo Baroncelli <kreijack@libero.it>
Cc: grub-devel@gnu.org, Daniel Kiper <dkiper@net-space.pl>,
	linux-btrfs@vger.kernel.org
Subject: Re: [PATCH V10] Add support for BTRFS raid5/6 to GRUB
Message-ID: <20181022110245.GB12705@router-fw-old.i.net-space.pl>
References: <20181018175541.9532-1-kreijack@libero.it>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20181018175541.9532-1-kreijack@libero.it>
User-Agent: Mutt/1.3.28i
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
X-List-Received-Date: Mon, 22 Oct 2018 11:03:00 -0000

On Thu, Oct 18, 2018 at 07:55:32PM +0200, Goffredo Baroncelli wrote:
>
> Hi All,
>
> the aim of this patches set is to provide support for a BTRFS raid5/6
> filesystem in GRUB.
>
> The first patch, implements the basic support for raid5/6. I.e this works when
> all the disks are present.
>
> The next 5 patches, are preparatory ones.
>
> The 7th patch implements the raid5 recovery for btrfs (i.e. handling the
> disappearing of 1 disk).
> The 8th patch makes the code for handling the raid6 recovery more generic.
> The last one implements the raid6 recovery for btrfs (i.e. handling the
> disappearing up to two disks).
>
> I tested the code in grub-emu, and it works both with all the disks,
> and with some disks missing. I checked the crc32 calculated from grub and
> from linux and these matched. Finally I checked if the support for md raid6
> still works properly, and it does (with all drives and with up to 2 drives
> missing)
>
> Comments are welcome.

In general whole patch series LGTM. +/- some nit picks including changes
for patch #7. If you are OK with them and there are no objections then
I will apply the patches in a week or so.

Thank you for doing the work.

Daniel

