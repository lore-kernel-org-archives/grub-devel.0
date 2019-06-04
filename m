Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hY84Q-0007tZ-4W
	for mharc-grub-devel@gnu.org; Tue, 04 Jun 2019 07:57:38 -0400
Received: from eggs.gnu.org ([209.51.188.92]:57219)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <agraf@csgraf.de>) id 1hY84N-0007tP-WE
	for grub-devel@gnu.org; Tue, 04 Jun 2019 07:57:36 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <agraf@csgraf.de>) id 1hY7v0-0004MK-8V
	for grub-devel@gnu.org; Tue, 04 Jun 2019 07:47:55 -0400
Received: from mail.csgraf.de ([188.138.100.120]:35860
	helo=zulu616.server4you.de) by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <agraf@csgraf.de>) id 1hY7v0-0004Li-1a
	for grub-devel@gnu.org; Tue, 04 Jun 2019 07:47:54 -0400
Received: from macbook-2.local (x5f732cb8.dyn.telefonica.de [95.115.44.184])
	by csgraf.de (Postfix) with ESMTPSA id 58ECD3900148;
	Tue,  4 Jun 2019 13:47:52 +0200 (CEST)
Subject: Re: [PATCH v3 09/10] travis: Disable MIPS target
To: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
	The development of GNU GRUB <grub-devel@gnu.org>
Cc: Leif Lindholm <leif.lindholm@linaro.org>,
	Daniel Kiper <dkiper@net-space.pl>
References: <20190604102734.1525-1-agraf@csgraf.de>
	<20190604102734.1525-10-agraf@csgraf.de>
	<929d3974-b47b-1720-652c-0ec59a70089c@physik.fu-berlin.de>
From: Alexander Graf <agraf@csgraf.de>
Message-ID: <d6892714-6445-a4aa-80a5-246d99cbcfb8@csgraf.de>
Date: Tue, 4 Jun 2019 13:47:52 +0200
User-Agent: Mozilla/5.0 (Macintosh; Intel Mac OS X 10.14; rv:60.0)
	Gecko/20100101 Thunderbird/60.7.0
MIME-Version: 1.0
In-Reply-To: <929d3974-b47b-1720-652c-0ec59a70089c@physik.fu-berlin.de>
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
X-List-Received-Date: Tue, 04 Jun 2019 11:57:36 -0000


On 04.06.19 13:36, John Paul Adrian Glaubitz wrote:
> On 6/4/19 12:27 PM, Alexander Graf wrote:
>> The MIPS target currently does not compile due to the following error
>> message:
>>
>>   configure: error: could not force big-endian
>>
>> If anyone cares enough about MIPS to fix it up, be my guest and revert
>> this commit afterwards. For now, we really need to move forward with
>> a fully successful travis run to ensure that we catch regressions early
>> on.
> Same here, builds fine on Debian unstable. Just tested yesterday.
>
> In fact, all supported targets build fine.


Could you please just fix up the travis tests to succeed? I think the
MIPS problem is definitely toolchain related. Maybe you can somehow
convince that travis ubuntu container to use official Debian cross
compilers instead of the kernel.org ones that we use right now?


Alex



