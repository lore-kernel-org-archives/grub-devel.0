Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1h2DBi-0000OE-P1
	for mharc-grub-devel@gnu.org; Fri, 08 Mar 2019 05:57:14 -0500
Received: from eggs.gnu.org ([209.51.188.92]:59850)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1h2DBg-0000Mw-R7
	for grub-devel@gnu.org; Fri, 08 Mar 2019 05:57:13 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1h2DBg-0002vE-1b
	for grub-devel@gnu.org; Fri, 08 Mar 2019 05:57:12 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:53012)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1h2DBf-0002t5-M7
	for grub-devel@gnu.org; Fri, 08 Mar 2019 05:57:11 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:57588 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1000496AbfCHK5I (ORCPT <rfc822;grub-devel@gnu.org>);
	Fri, 8 Mar 2019 11:57:08 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Fri, 8 Mar 2019 11:57:05 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: "Artsimovich, Wladislav" <wladislav.artsimovich@iws.fraunhofer.de>
Cc: "grub-devel@gnu.org" <grub-devel@gnu.org>
Subject: Re: getting KEVS for booting DFly
Message-ID: <20190308105705.ve36b4a6l7uewsmr@tomti.i.net-space.pl>
References: <342edaeecabc440b83768ee95576a515@exchangesvr4.iws.fraunhofer.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <342edaeecabc440b83768ee95576a515@exchangesvr4.iws.fraunhofer.de>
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
X-List-Received-Date: Fri, 08 Mar 2019 10:57:13 -0000

I am not familiar with BSD but...

On Thu, Mar 07, 2019 at 04:42:47PM +0000, Artsimovich, Wladislav wrote:
> Dear GRUB team,
>
> I'm interested in getting DragonFlyBSD to boot without a BIOS environment (e.g. using coreboot / libreboot with the coreboot-grub payload to load the kernel directly) and require some help getting information to relay to the DFly devs to make this possible.
>
> Booting the kernel directly is possible for FreeBSD via the kfreebsd command. DragonFlyBSD, a fork of FreeBSD doesn't work with this command and crashes / gets stuck without producing any error and freezes the screen. Also the DFly boot loader doesn't run without a BIOS environment either.
> It was explained to me in the FreeBSD IRC channel, that kfreebsd passes a bunch of "KEVS" (Kernel environment variables) to the kernel to make it boot. The theory that the channel proposed is that these KEVS are incompatible with DFly's Kernel. The DFly team however has no time to investigate this.
> I would like to compile a list of KEVS, that kfreebsd passes to the FreeBSD kernel to make it boot and give that list to the DFly devs. Then they would compare the list with what the DFLY kernel expects and figure out what is incompatible and whether it is possible to make it compatible within a reasonable time frame.
> I have no experience with such low level stuff however.
>
> Where can I find how many and which KEVS are passed to the kernel by kfreebsd?
> Which source files would I have to go through to compile such a list?

grub-core/loader/i386/bsd.c?

> What am I looking for when parsing said source files?

In general I think that "grep -Iir kfreebsd" in GRUB source directory is
your friend.

Daniel

