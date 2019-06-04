Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hY9g1-0001hE-A9
	for mharc-grub-devel@gnu.org; Tue, 04 Jun 2019 09:40:33 -0400
Received: from eggs.gnu.org ([209.51.188.92]:55780)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <agraf@csgraf.de>) id 1hY9fz-0001ft-AY
	for grub-devel@gnu.org; Tue, 04 Jun 2019 09:40:32 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <agraf@csgraf.de>) id 1hY9fy-0006U9-AN
	for grub-devel@gnu.org; Tue, 04 Jun 2019 09:40:31 -0400
Received: from mail.csgraf.de ([188.138.100.120]:35976
	helo=zulu616.server4you.de) by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <agraf@csgraf.de>) id 1hY9fy-0006Sz-4J
	for grub-devel@gnu.org; Tue, 04 Jun 2019 09:40:30 -0400
Received: from macbook-2.local (x5f732cb8.dyn.telefonica.de [95.115.44.184])
	by csgraf.de (Postfix) with ESMTPSA id C7D36390024B;
	Tue,  4 Jun 2019 15:40:28 +0200 (CEST)
Subject: Re: [PATCH v3 10/10] travis: Disable IA64 target
To: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
	The development of GNU GRUB <grub-devel@gnu.org>,
	Leif Lindholm <leif.lindholm@linaro.org>
Cc: Daniel Kiper <dkiper@net-space.pl>
References: <20190604102734.1525-1-agraf@csgraf.de>
	<20190604102734.1525-11-agraf@csgraf.de>
	<20190604133409.baortrczp2dwmgbw@bivouac.eciton.net>
	<30a09574-6b3b-2a4c-3fbd-e7a24d7ab606@physik.fu-berlin.de>
From: Alexander Graf <agraf@csgraf.de>
Message-ID: <38341b04-9e30-f8ac-07d9-51adf3e28e72@csgraf.de>
Date: Tue, 4 Jun 2019 15:40:28 +0200
User-Agent: Mozilla/5.0 (Macintosh; Intel Mac OS X 10.14; rv:60.0)
	Gecko/20100101 Thunderbird/60.7.0
MIME-Version: 1.0
In-Reply-To: <30a09574-6b3b-2a4c-3fbd-e7a24d7ab606@physik.fu-berlin.de>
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
X-List-Received-Date: Tue, 04 Jun 2019 13:40:32 -0000


On 04.06.19 15:37, John Paul Adrian Glaubitz wrote:
> On 6/4/19 3:34 PM, Leif Lindholm wrote:
>> I am reasonably convinced this was simply neglected when d8901e3ba1
>> ("cache: Fix compilation for ppc, sparc and arm64") was pushed.
>> (And I don't believe ia64 has been buildable since.)
> *cross*-buildable. It's build absolutely fine naively.
>
> Daniel explicitly asked me to test build GRUB on all supported architectures
> and I did that natively on all those targets:
>
>> http://lists.gnu.org/archive/html/grub-devel/2019-06/msg00005.html


Did you run mkimage on all targets as part of these tests?

Alex



