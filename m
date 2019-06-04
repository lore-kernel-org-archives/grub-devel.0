Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hY84V-0007y3-88
	for mharc-grub-devel@gnu.org; Tue, 04 Jun 2019 07:57:43 -0400
Received: from eggs.gnu.org ([209.51.188.92]:57276)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <agraf@csgraf.de>) id 1hY84S-0007vE-FL
	for grub-devel@gnu.org; Tue, 04 Jun 2019 07:57:41 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <agraf@csgraf.de>) id 1hY80V-0002Kh-O8
	for grub-devel@gnu.org; Tue, 04 Jun 2019 07:53:37 -0400
Received: from mail.csgraf.de ([188.138.100.120]:35882
	helo=zulu616.server4you.de) by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <agraf@csgraf.de>) id 1hY80V-0002Ju-GW
	for grub-devel@gnu.org; Tue, 04 Jun 2019 07:53:35 -0400
Received: from macbook-2.local (x5f732cb8.dyn.telefonica.de [95.115.44.184])
	by csgraf.de (Postfix) with ESMTPSA id 91ADC3900148;
	Tue,  4 Jun 2019 13:53:33 +0200 (CEST)
Subject: Re: [PATCH v3 10/10] travis: Disable IA64 target
To: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
	The development of GNU GRUB <grub-devel@gnu.org>
Cc: Leif Lindholm <leif.lindholm@linaro.org>,
	Daniel Kiper <dkiper@net-space.pl>
References: <20190604102734.1525-1-agraf@csgraf.de>
	<20190604102734.1525-11-agraf@csgraf.de>
	<a73b6a4f-7f67-6551-5bdd-81aacf3b3c7e@physik.fu-berlin.de>
From: Alexander Graf <agraf@csgraf.de>
Message-ID: <d2309cd0-ccbe-bfc7-6f42-cc32bdc008fb@csgraf.de>
Date: Tue, 4 Jun 2019 13:53:32 +0200
User-Agent: Mozilla/5.0 (Macintosh; Intel Mac OS X 10.14; rv:60.0)
	Gecko/20100101 Thunderbird/60.7.0
MIME-Version: 1.0
In-Reply-To: <a73b6a4f-7f67-6551-5bdd-81aacf3b3c7e@physik.fu-berlin.de>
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
X-List-Received-Date: Tue, 04 Jun 2019 11:57:41 -0000


On 04.06.19 13:35, John Paul Adrian Glaubitz wrote:
> On 6/4/19 12:27 PM, Alexander Graf wrote:
>> The IA64 target currently does not compile due to the following error
>> message:
>>
>>   grub-mkimage: error: undefined symbol grub_arch_sync_dma_caches.
>>
>> If anyone cares enough about IA64 to fix it up, be my guest and revert
>> this commit afterwards. For now, we really need to move forward with
>> a fully successful travis run to ensure that we catch regressions early
>> on.
> This can't be. GRUB builds just fine on ia64, I just tested that yesterday.


Actually, the IA64 error is not a build error but a runtime error.
Mkimage fails.

My main motivation with this patch set is to get us into green travis
state. If that means we only cover 80% ground today, so be it. It's
still much better than the 0% we have today.

Going forward, I would *really* like to see a policy put into place that
mandates every upstream merge to succeed in Travis. Any commit that
breaks the CI should simply not land in master. That way we can
guarantee that base functionality is always available.

That also means that once you have time to enable MIPS and IA64, we have
a good regression test in place to ensure that they won't break going
forward from that point on :).


Alex



