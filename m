Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hY8Cz-0005vU-0R
	for mharc-grub-devel@gnu.org; Tue, 04 Jun 2019 08:06:29 -0400
Received: from eggs.gnu.org ([209.51.188.92]:59843)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1hY8Cw-0005r4-As
	for grub-devel@gnu.org; Tue, 04 Jun 2019 08:06:27 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1hY8Cu-0008Nj-AB
	for grub-devel@gnu.org; Tue, 04 Jun 2019 08:06:26 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:39441)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1hY8Cs-0008ER-7H
	for grub-devel@gnu.org; Tue, 04 Jun 2019 08:06:24 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:54388 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1000832AbfFDMGM (ORCPT <rfc822;grub-devel@gnu.org>);
	Tue, 4 Jun 2019 14:06:12 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Tue, 4 Jun 2019 14:06:10 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Alexander Graf <agraf@csgraf.de>
Cc: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
	The development of GNU GRUB <grub-devel@gnu.org>,
	Leif Lindholm <leif.lindholm@linaro.org>
Subject: Re: [PATCH v3 09/10] travis: Disable MIPS target
Message-ID: <20190604120610.uxslkcemtk4uyt5t@tomti.i.net-space.pl>
References: <20190604102734.1525-1-agraf@csgraf.de>
	<20190604102734.1525-10-agraf@csgraf.de>
	<929d3974-b47b-1720-652c-0ec59a70089c@physik.fu-berlin.de>
	<d6892714-6445-a4aa-80a5-246d99cbcfb8@csgraf.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <d6892714-6445-a4aa-80a5-246d99cbcfb8@csgraf.de>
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
X-List-Received-Date: Tue, 04 Jun 2019 12:06:27 -0000

On Tue, Jun 04, 2019 at 01:47:52PM +0200, Alexander Graf wrote:
>
> On 04.06.19 13:36, John Paul Adrian Glaubitz wrote:
> > On 6/4/19 12:27 PM, Alexander Graf wrote:
> >> The MIPS target currently does not compile due to the following error
> >> message:
> >>
> >>   configure: error: could not force big-endian
> >>
> >> If anyone cares enough about MIPS to fix it up, be my guest and revert
> >> this commit afterwards. For now, we really need to move forward with
> >> a fully successful travis run to ensure that we catch regressions early
> >> on.
> > Same here, builds fine on Debian unstable. Just tested yesterday.
> >
> > In fact, all supported targets build fine.
>
>
> Could you please just fix up the travis tests to succeed? I think the
> MIPS problem is definitely toolchain related. Maybe you can somehow
> convince that travis ubuntu container to use official Debian cross
> compilers instead of the kernel.org ones that we use right now?

Could you install gcc-mipsel-linux-gnu package (it is Debian name but
I expect that Ubuntu will have something similar) and use this compiler
for mipsel? This is not the latest and greatest but at least we will
have some test builds for MIPS.

Daniel

