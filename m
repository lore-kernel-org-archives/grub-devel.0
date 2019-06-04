Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hY8Dy-0006n2-Cm
	for mharc-grub-devel@gnu.org; Tue, 04 Jun 2019 08:07:30 -0400
Received: from eggs.gnu.org ([209.51.188.92]:60177)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <agraf@csgraf.de>) id 1hY8Dw-0006iZ-36
	for grub-devel@gnu.org; Tue, 04 Jun 2019 08:07:29 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <agraf@csgraf.de>) id 1hY8Dv-0001Vx-6t
	for grub-devel@gnu.org; Tue, 04 Jun 2019 08:07:28 -0400
Received: from mail.csgraf.de ([188.138.100.120]:35898
	helo=zulu616.server4you.de) by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <agraf@csgraf.de>) id 1hY8Dv-0001Su-08
	for grub-devel@gnu.org; Tue, 04 Jun 2019 08:07:27 -0400
Received: from macbook-2.local (x5f732cb8.dyn.telefonica.de [95.115.44.184])
	by csgraf.de (Postfix) with ESMTPSA id 6213D39002BA;
	Tue,  4 Jun 2019 14:07:24 +0200 (CEST)
Subject: Re: [PATCH v3 09/10] travis: Disable MIPS target
To: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
	The development of GNU GRUB <grub-devel@gnu.org>
Cc: Leif Lindholm <leif.lindholm@linaro.org>,
	Daniel Kiper <dkiper@net-space.pl>
References: <20190604102734.1525-1-agraf@csgraf.de>
	<20190604102734.1525-10-agraf@csgraf.de>
	<929d3974-b47b-1720-652c-0ec59a70089c@physik.fu-berlin.de>
	<d6892714-6445-a4aa-80a5-246d99cbcfb8@csgraf.de>
	<443bc855-172a-55e1-3b84-bffa1b9f4556@physik.fu-berlin.de>
From: Alexander Graf <agraf@csgraf.de>
Message-ID: <c99f6739-7aad-9793-6544-55c5cde9b888@csgraf.de>
Date: Tue, 4 Jun 2019 14:07:23 +0200
User-Agent: Mozilla/5.0 (Macintosh; Intel Mac OS X 10.14; rv:60.0)
	Gecko/20100101 Thunderbird/60.7.0
MIME-Version: 1.0
In-Reply-To: <443bc855-172a-55e1-3b84-bffa1b9f4556@physik.fu-berlin.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 7bit
Content-Language: en-US
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 188.138.100.120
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
X-List-Received-Date: Tue, 04 Jun 2019 12:07:29 -0000


On 04.06.19 14:01, John Paul Adrian Glaubitz wrote:
> On 6/4/19 1:47 PM, Alexander Graf wrote:
>> Could you please just fix up the travis tests to succeed? I think the
>> MIPS problem is definitely toolchain related. Maybe you can somehow
>> convince that travis ubuntu container to use official Debian cross
>> compilers instead of the kernel.org ones that we use right now?
> Yes, Travis should use the cross-compiler packages from Debian. We have
> cross-compilers for all targets in Debian except for ia64 as it's a bit
> more complicated to build a cross-compiler there due to the fact that
> gcc needs libunwind there.
>
> I will look into this, at least for all other targets, the cross-compilers
> can easily be installed with "apt install gcc-$GCCVER-$ARCH-linux-gnu",
> so if Travis uses Docker here, it will be trivial to fix.


Yes, it does. I did try back when I first added the cross compiler
support, but for some reason did not manage to make use of the built-in
cross compilers. Maybe the versions in that Ubuntu version were just too
old? I really don't remember.

I'll be more than happy to see you make them work though :).


>
> The cross-compilers from kernel.org are bare-bone and can't be used to build
> anything but the kernel and a few other utilities due to missing std libraries.


They seem to work surprisingly well for grub, given that we're even
doing execution tests against a few of the resulting binaries ;).

Alex



