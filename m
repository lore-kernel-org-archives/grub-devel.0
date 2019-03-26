Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1h8kfF-0003nh-Ei
	for mharc-grub-devel@gnu.org; Tue, 26 Mar 2019 07:54:45 -0400
Received: from eggs.gnu.org ([209.51.188.92]:52892)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1h8kfD-0003Jv-Hx
	for grub-devel@gnu.org; Tue, 26 Mar 2019 07:54:44 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1h8kSi-0003T5-3s
	for grub-devel@gnu.org; Tue, 26 Mar 2019 07:41:50 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:58326)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1h8kSg-0002cB-Ih
	for grub-devel@gnu.org; Tue, 26 Mar 2019 07:41:47 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:60558 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1900921AbfCZLl3 (ORCPT <rfc822;grub-devel@gnu.org>);
	Tue, 26 Mar 2019 12:41:29 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Tue, 26 Mar 2019 12:41:27 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Build test report on non-x86 targets
Message-ID: <20190326114127.gmk4gsjvvcfqy5jj@tomti.i.net-space.pl>
References: <eb54462f-f46b-d987-e467-64be5583549f@physik.fu-berlin.de>
	<20190326113217.u7fhcojhchhw7pms@tomti.i.net-space.pl>
	<3fd914f1-4036-9627-07ba-4ed2cefea39a@physik.fu-berlin.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <3fd914f1-4036-9627-07ba-4ed2cefea39a@physik.fu-berlin.de>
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
X-List-Received-Date: Tue, 26 Mar 2019 11:54:44 -0000

On Tue, Mar 26, 2019 at 12:37:21PM +0100, John Paul Adrian Glaubitz wrote:
> On 3/26/19 12:32 PM, Daniel Kiper wrote:
> >> I'm happy to report that GRUB builds fine on these targets without any
> >> additional patches or modifications necessary, except for sparc64 which
> >> needs my a.out patch for which I will send an updated revision later
> >> today.
> >
> > Thank you for doing these tests.
>
> You're welcome. And I just realized: I forgot to mention riscv64, I tested
> the build there as well and it builds fine, too :-).

Great! Thanks a lot!

Daniel

