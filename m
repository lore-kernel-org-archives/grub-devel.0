Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1c2LfS-00033n-0v
	for mharc-grub-devel@gnu.org; Thu, 03 Nov 2016 13:19:10 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:53976)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1c2LfN-000311-Jb
	for grub-devel@gnu.org; Thu, 03 Nov 2016 13:19:06 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1c2LfJ-0001zc-KK
	for grub-devel@gnu.org; Thu, 03 Nov 2016 13:19:05 -0400
Received: from boksu.net-space.pl ([185.15.1.105]:33326)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1c2LfJ-0001yl-8u
	for grub-devel@gnu.org; Thu, 03 Nov 2016 13:19:01 -0400
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1657102AbcKCRS6 (ORCPT <rfc822;grub-devel@gnu.org>);
	Thu, 3 Nov 2016 18:18:58 +0100
Date: Thu, 3 Nov 2016 18:18:58 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: grub-devel@gnu.org, arvidjaar@gmail.com
Subject: Re: [RFD] match kernel and modules at run time
Message-ID: <20161103171858.GF8022@router-fw-old.local.net-space.pl>
References: <da42e042-7658-b480-4cc6-a9f217cb6e72@gmail.com>
	<20161102143151.GB21819@router-fw-old.local.net-space.pl>
	<CAA91j0W2Vn-6AEO48hus4Ai6yPqfrN8g6LTbJuUwUORgohcTVw@mail.gmail.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAA91j0W2Vn-6AEO48hus4Ai6yPqfrN8g6LTbJuUwUORgohcTVw@mail.gmail.com>
User-Agent: Mutt/1.3.28i
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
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
X-List-Received-Date: Thu, 03 Nov 2016 17:19:06 -0000

On Thu, Nov 03, 2016 at 05:20:41PM +0300, Andrei Borzenkov wrote:
> ???????????????????? ?? iPhone
>
> >> 2 ????????. 2016 ??., ?? 18:31, Daniel Kiper <dkiper@net-space.pl> ??????????????(??):
> >>
> >> On Sat, Oct 29, 2016 at 09:54:24AM +0300, Andrei Borzenkov wrote:
> >> Distributions are usually using some distro-specific means to record
> >> bootloader location for future updates (like debconf,
> >> /etc/default/grub_installdevice or similar). Unfortunately those means
> >> are not widely known; but it is very easy to hit Internet post that
> >> recommends "grub-install /dev/sda" as ultimate grub repair tool.
> >>
> >> The problem is that this will work ... until next grub update. Then -
> >> depending on bootloader location recorded in distro configuration
> >> database - core.img used for booting starts to diverge from modules in
> >> /boot/grub. With unpredictable effects.
> >
> > Hmmm... IIRC, modules are always updated when install happens. If it
> > is true then this should not be a problem. Am I right?
>
> Originally core.img is written to sda1 and modules to /boot/grub. They
> match. Then user runs grub-install /dev/sda - they still match. Now
> grub package is updated and package scripts write new core.img to sda1
> and new modules to /boot/grub. They do not match /dev/sda anymore -
> but for booting core.img from /dev/sda is used. And this is not
> updated.

Ahhh... Right, I have not thought about that.

[...]

> >> Anyone thinks this is a problem (I obviously do)?
> >
> > I agree to some extent.
> >
> >> I see several possible steps to mitigate it.
> >>
> >> 1. Define grub install locations in /etc/default/grub and use them by
> >> grub-install. This way distributions can converge on using it, which
> >> makes grub-install more safe.
> >
> > I think that we should store default install options there too. Then if
> > somebody calls grub-install without arguments it should get all config
> > data from /etc/default/grub. Otherwise it should care about command
> > line arguments.
> >
> >> Cons - users will still hit Internet articles that recommend explicit
> >> device names years from now.
> >
> > IMO, we should not care a lot about that.
> >
> >> 2. Use some form of checksum and verify it during module load. Similar
> >> to what Linux kernel does.
> >>
> >> Pros - guarantees that module built for different kernel will fail to
> >> load, making it obvious instead of crashing in unpredictable way later.
> >
> > We should have two options: fail or warn.
> >
> >> Cons - likely increases core size; and platform most susceptible to this
> >> issue is also one most sensitive to core size.
> >
> > Why? I have a feeling that we have some hashing functions there. Additionally,
>
> This needs extra code to match hashes; this needs storing hashes

Yep, however, in worst case we can use CRC-something.

> somewhere, probably both in modules and in core.img. All of this adds
> up to size, which is already very tight to 32K limit for legacy MBR
> layout even with the most basic requirements (no layered storage, ext2
> as /boot/grub).

Wait, it looks that it could be simpler. During install we calculate
core.img hash and put it into every module and core.img. Then during
load we compare hash stored in core.img and loaded module. In this
situation we do not need a lot of extra code and data in core.img.
Does it make sense?

Daniel

