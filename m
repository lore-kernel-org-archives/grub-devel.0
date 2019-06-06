Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hYnyI-0003bD-6y
	for mharc-grub-devel@gnu.org; Thu, 06 Jun 2019 04:42:06 -0400
Received: from eggs.gnu.org ([209.51.188.92]:55443)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1hYnyF-0003Zd-OV
	for grub-devel@gnu.org; Thu, 06 Jun 2019 04:42:04 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1hYnyE-0002vf-IT
	for grub-devel@gnu.org; Thu, 06 Jun 2019 04:42:03 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:43343)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1hYnyD-0002sE-Ve
	for grub-devel@gnu.org; Thu, 06 Jun 2019 04:42:02 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:57292 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1910654AbfFFIl7 (ORCPT <rfc822;grub-devel@gnu.org>);
	Thu, 6 Jun 2019 10:41:59 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Thu, 6 Jun 2019 10:41:57 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Eric Snowberg <eric.snowberg@oracle.com>,
	Sonnie Hook <sonnie.hook@gmail.com>
Subject: Re: Summary: GRUB installed but boot failed on Fujitsu M10-4
Message-ID: <20190606084157.y3o7ac4pyxyy3idp@tomti.i.net-space.pl>
References: <CAKKxTjRbopVHF+EzdLEgAg83gmD6ocAbm8-aLeiOqp6FnmXmMw@mail.gmail.com>
	<046A79BF-2D4C-4310-90D6-8BF6691AA325@oracle.com>
	<8792e895-69b0-9d19-2f0d-f2bb6376713e@physik.fu-berlin.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <8792e895-69b0-9d19-2f0d-f2bb6376713e@physik.fu-berlin.de>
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
X-List-Received-Date: Thu, 06 Jun 2019 08:42:04 -0000

On Thu, Jun 06, 2019 at 08:01:20AM +0200, John Paul Adrian Glaubitz wrote:
> Hi!
>
> On 6/5/19 7:30 PM, Eric Snowberg wrote:
> >> This is an Fujitsu M10-4 machine.
> >
> > It could be we are not enumerating the disk correctly. What kind of HBA is in this system?
>
> FWIW, we don't have all of your SPARC fixes in Debian's current GRUB
> package as we're still waiting for the 2.04 release. The issues
> that Sonnie are seeing might resolve with the 2.04 version.

Sonnie, could you build GRUB upstream and test on this machine somehow?

> I hope we can get 2.04 real(TM) soonish.

Yeah, two patches left to merge. So, I hope that we release something
next week.

Daniel

