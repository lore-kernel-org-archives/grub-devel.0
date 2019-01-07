Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ggTIQ-0004v7-HU
	for mharc-grub-devel@gnu.org; Mon, 07 Jan 2019 06:42:18 -0500
Received: from eggs.gnu.org ([209.51.188.92]:60485)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@debian.org>) id 1ggTIN-0004ua-U8
	for grub-devel@gnu.org; Mon, 07 Jan 2019 06:42:17 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <cjwatson@debian.org>) id 1ggTIM-0004aI-OT
	for grub-devel@gnu.org; Mon, 07 Jan 2019 06:42:15 -0500
Received: from a-painless.mh.aa.net.uk ([81.187.30.51]:50791)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <cjwatson@debian.org>) id 1ggTIM-0004Yy-I2
	for grub-devel@gnu.org; Mon, 07 Jan 2019 06:42:14 -0500
Received: from
	3.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.4.1.b.e.2.f.f.b.0.b.8.0.1.0.0.2.ip6.arpa
	([2001:8b0:bff2:eb14::3] helo=riva.pelham.vpn.ucam.org)
	by a-painless.mh.aa.net.uk with esmtps
	(TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256) (Exim 4.89)
	(envelope-from <cjwatson@debian.org>)
	id 1ggTIL-0000Ve-HP; Mon, 07 Jan 2019 11:42:13 +0000
Received: from ns1.pelham.vpn.ucam.org ([172.20.153.2] helo=riva.ucam.org)
	by riva.pelham.vpn.ucam.org with esmtp (Exim 4.89)
	(envelope-from <cjwatson@debian.org>)
	id 1ggTI3-0002cm-N5; Mon, 07 Jan 2019 11:41:55 +0000
Date: Mon, 7 Jan 2019 11:41:55 +0000
From: Colin Watson <cjwatson@debian.org>
To: grub-devel@gnu.org, xen-devel@lists.xen.org
Cc: Juergen Gross <jgross@suse.com>
Subject: GRUB Xen PVH chainloading
Message-ID: <20190107114155.wjiw6w4z2ptrsa7p@riva.ucam.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 81.187.30.51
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
X-List-Received-Date: Mon, 07 Jan 2019 11:42:17 -0000

Hi,

I'm working on integrating the recently-merged PVH support for GRUB into
the Debian packages.  As a result I find myself thinking about how to
handle the two-stage boot loader scheme that our packages currently
implement for PV.  I think that it would not be very hard to do this for
PVH in the manner outlined below, but my x86 asm skills aren't quite up
to some of the work needed in GRUB.  Assuming that nobody sees any
obvious holes in this, does anyone fancy giving it a go?

Background
----------

Around the time PV support was implemented in GRUB 2, we put together a
scheme to minimise the coupling between the guest configuration file on
the host and the boot loader configuration in the guest.  The scheme and
its rationale are described here:

  https://wiki.xen.org/wiki/PvGrub2#Chainloading_guest_pvgrub2_from_domain_0_pvgrub2

Essentially the same rationale applies to the PVH case: it should be
possible for the guest to declare its own booting arrangements (though
of course some hosts may wish to just provide a grub.cfg and handle all
that on the host side), and this should be decoupled from the GRUB image
provided by the host as far as possible in order to minimise
compatibility issues.

There seems to be no obstacle to this in principle: just as a PV boot
loader can chainload another one from the guest's disk, so too could a
PVH boot loader chainload another one from the guest's disk.

What needs to be done
---------------------

GRUB needs to support chainloading another PVH boot loader.  I think
this involves observing the existence of the XEN_ELFNOTE_PHYS32_ENTRY
note and following the machine state rules for the domain builder here:

  https://xenbits.xen.org/docs/unstable-staging/misc/pvh.html

(I had a brief go at implementing this, but foundered on my fairly
minimal understanding of GRUB's relocator/boot code.)

We need to define a modification to
https://xenbits.xen.org/docs/unstable-staging/misc/x86-xenpv-bootloader.html
for PVH boot loaders.  I suggest the obvious: a second-stage PVH boot
loader should be installed into the guest filesystem as
/boot/xen/pvhboot-<ARCH>.elf, and otherwise things generally behave the
same way.  I'd be happy to draft a patch to the protocol specification
once a proof-of-concept exists.

The as-yet-unmerged GRUB patch to support the existing PV boot protocol
(https://salsa.debian.org/grub-team/grub/blob/master/debian/patches/grub-install-pvxen-paths.patch)
needs to be extended to support the amended protocol.  This is trivial
given the above.

Thanks,

-- 
Colin Watson                                       [cjwatson@debian.org]

