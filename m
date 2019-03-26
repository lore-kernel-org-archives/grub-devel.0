Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1h8kJi-0007QF-Qx
	for mharc-grub-devel@gnu.org; Tue, 26 Mar 2019 07:32:30 -0400
Received: from eggs.gnu.org ([209.51.188.92]:49665)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1h8kJg-0007Pw-D1
	for grub-devel@gnu.org; Tue, 26 Mar 2019 07:32:29 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1h8kJe-0001AM-8s
	for grub-devel@gnu.org; Tue, 26 Mar 2019 07:32:28 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:58282)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1h8kJZ-0000Wo-Iv
	for grub-devel@gnu.org; Tue, 26 Mar 2019 07:32:23 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:60538 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1895490AbfCZLcT (ORCPT <rfc822;grub-devel@gnu.org>);
	Tue, 26 Mar 2019 12:32:19 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Tue, 26 Mar 2019 12:32:17 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Build test report on non-x86 targets
Message-ID: <20190326113217.u7fhcojhchhw7pms@tomti.i.net-space.pl>
References: <eb54462f-f46b-d987-e467-64be5583549f@physik.fu-berlin.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <eb54462f-f46b-d987-e467-64be5583549f@physik.fu-berlin.de>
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
X-List-Received-Date: Tue, 26 Mar 2019 11:32:29 -0000

On Tue, Mar 26, 2019 at 08:13:41AM +0100, John Paul Adrian Glaubitz wrote:
> Hi!
>
> For the upcoming release, I have made build tests on all non-x86 targets
> we have in Debian unstable which are supposed to support GRUB.
>
> These are:
>
>  * armel
>  * armhf
>  * ia64
>  * mipsel
>  * mips
>  * mips64el
>  * powerpc
>  * ppc64
>  * ppc64el
>  * s390x
>  * sparc64
>
> I'm happy to report that GRUB builds fine on these targets without any
> additional patches or modifications necessary, except for sparc64 which
> needs my a.out patch for which I will send an updated revision later
> today.

Thank you for doing these tests.

Daniel

