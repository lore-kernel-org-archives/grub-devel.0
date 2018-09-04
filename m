Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fxAVJ-00043V-80
	for mharc-grub-devel@gnu.org; Tue, 04 Sep 2018 08:32:21 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:43221)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1fxAVH-00042q-CJ
	for grub-devel@gnu.org; Tue, 04 Sep 2018 08:32:20 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1fxAVE-0002K8-7O
	for grub-devel@gnu.org; Tue, 04 Sep 2018 08:32:19 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:43118)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1fxAVD-0002Jl-Qz
	for grub-devel@gnu.org; Tue, 04 Sep 2018 08:32:16 -0400
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@dibed.net-space.pl)) by router-fw-old.i.net-space.pl
	id S1864883AbeIDMaC (ORCPT <rfc822;grub-devel@gnu.org>);
	Tue, 4 Sep 2018 14:30:02 +0200
Date: Tue, 4 Sep 2018 14:30:02 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Paul Menzel <pmenzel@molgen.mpg.de>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] ahci: Increase time-out from 10 s to 32 s
Message-ID: <20180904123002.GB3761@router-fw-old.i.net-space.pl>
References: <c7fc928b-c17d-108b-c19f-4e90a6485d51@molgen.mpg.de>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <c7fc928b-c17d-108b-c19f-4e90a6485d51@molgen.mpg.de>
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
X-List-Received-Date: Tue, 04 Sep 2018 12:32:20 -0000

On Thu, Aug 09, 2018 at 06:10:51PM +0200, Paul Menzel wrote:
> Date: Thu, 9 Aug 2018 07:27:35 +0200
>
> Currently, the GRUB payload for coreboot does not detect the Western
> Digital hard disk WDC WD20EARS-60M AB51 connected to the ASRock E350M1,
> as that takes over ten seconds to spin up.
>
> ```
> disk/ahci.c:533: port 0, err: 0
> disk/ahci.c:539: port 0, err: 0
> disk/ahci.c:543: port 0, err: 0
> disk/ahci.c:549: port 0, offset: 120, tfd:80, CMD: 6016
> disk/ahci.c:552: port 0, err: 0
> disk/ahci.c:563: port 0, offset: 120, tfd:80, CMD: 6016
> disk/ahci.c:566: port: 0, err: 0
> disk/ahci.c:593: port 0 is busy
> disk/ahci.c:621: cleaning up failed devs
> ```
>
> GRUB detects the drive, when either unloading the module *ahci*, and
> then loading it again, or when doing a warm reset.
>
> As the ten second time-out is too short, increase it to 32 seconds,
> used by SeaBIOS. which detects the drive successfully.
>
> The AHCI driver in libpayload uses 30 seconds, and that time-out was
> added in commit 354066e1 (libpayload: ahci: Increase timeout for
> signature reading) with the description below.
>
> > We can't read the drives signature before it's ready, i.e. spun up.
> > So set the timeout to the standard 30s. Also put a notice on the
> > console, so the user knows why the signature reading failed.
>
> Signed-off-by: Paul Menzel <pmenzel@molgen.mpg.de>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

