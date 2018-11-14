Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gMyZ5-00028D-9t
	for mharc-grub-devel@gnu.org; Wed, 14 Nov 2018 12:02:55 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:55824)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <agraf@suse.de>) id 1gMyZ2-0001zs-05
	for grub-devel@gnu.org; Wed, 14 Nov 2018 12:02:53 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <agraf@suse.de>) id 1gMyYx-0002UI-TC
	for grub-devel@gnu.org; Wed, 14 Nov 2018 12:02:51 -0500
Received: from mx2.suse.de ([195.135.220.15]:43962 helo=mx1.suse.de)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <agraf@suse.de>) id 1gMyYw-0002GC-0Q
	for grub-devel@gnu.org; Wed, 14 Nov 2018 12:02:46 -0500
X-Virus-Scanned: by amavisd-new at test-mx.suse.de
Received: from relay2.suse.de (unknown [195.135.220.254])
	by mx1.suse.de (Postfix) with ESMTP id DE299B11D;
	Wed, 14 Nov 2018 17:02:22 +0000 (UTC)
Subject: Re: [PATCH v2 09/10] RISC-V: Add to build system
To: Bin Meng <bmeng.cn@gmail.com>, schwab@suse.de
Cc: grub-devel@gnu.org, leif.lindholm@linaro.org, pjones@redhat.com,
	paul.walmsley@sifive.com, david.abdurachmanov@gmail.com,
	atish.patra@wdc.com, mchang@suse.com, Alistair.Francis@wdc.com,
	Lukas Auer <lukas.auer@aisec.fraunhofer.de>, greentime@andestech.com,
	rickchen36@gmail.com
References: <20181114131138.43713-1-agraf@suse.de>
	<20181114131138.43713-10-agraf@suse.de>
	<CAEUhbmV6GUGRWthdmC7Cv4V2F0Eo3eODejx82VuSOV0w-dhB6Q@mail.gmail.com>
	<mvm1s7nhe55.fsf@suse.de>
	<CAEUhbmUs84uZDUnEp8yxg8JdX0Bo2Fz7rELSdkxq1CXMrcqCPA@mail.gmail.com>
From: Alexander Graf <agraf@suse.de>
Message-ID: <9b7a7163-83a8-cc2c-4a82-f65619fcc4e3@suse.de>
Date: Wed, 14 Nov 2018 18:02:21 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:52.0) Gecko/20100101
	Thunderbird/52.8.0
MIME-Version: 1.0
In-Reply-To: <CAEUhbmUs84uZDUnEp8yxg8JdX0Bo2Fz7rELSdkxq1CXMrcqCPA@mail.gmail.com>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Transfer-Encoding: 7bit
Content-Language: en-US
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x (no
	timestamps) [generic]
X-Received-From: 195.135.220.15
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
X-List-Received-Date: Wed, 14 Nov 2018 17:02:53 -0000

On 11/14/2018 04:34 PM, Bin Meng wrote:
> On Wed, Nov 14, 2018 at 11:28 PM Andreas Schwab <schwab@suse.de> wrote:
>> On Nov 14 2018, Bin Meng <bmeng.cn@gmail.com> wrote:
>>
>>> - use riscv32-* toolchain to build riscv64 target (-m64 required)
>>> - use riscv64-* toolchain to build riscv32 target (-m32 required)
>> riscv does not use -m64/-m32.
>>
> Ah, yes! I was brain-dead. I actually wanted to say
>
> - use riscv32-* toolchain to build riscv64 target (riscv32 cpu detected)
> - use riscv64-* toolchain to build riscv32 target (riscv64 cpu detected)
>
> and before I hit 'send', I changed it to -m32/-m64. Sorry for the wrong message.

So what would you expect instead?


Alex


