Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gR3Pc-0005s2-Se
	for mharc-grub-devel@gnu.org; Sun, 25 Nov 2018 18:02:00 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:46107)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <agraf@suse.de>) id 1gR3Pa-0005qi-Ft
	for grub-devel@gnu.org; Sun, 25 Nov 2018 18:01:59 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <agraf@suse.de>) id 1gR3PS-00019w-IC
	for grub-devel@gnu.org; Sun, 25 Nov 2018 18:01:56 -0500
Received: from mx2.suse.de ([195.135.220.15]:46326 helo=mx1.suse.de)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <agraf@suse.de>) id 1gR3PS-00019D-7L
	for grub-devel@gnu.org; Sun, 25 Nov 2018 18:01:50 -0500
X-Virus-Scanned: by amavisd-new at test-mx.suse.de
Received: from relay1.suse.de (unknown [195.135.220.254])
	by mx1.suse.de (Postfix) with ESMTP id A20CFAFC3;
	Sun, 25 Nov 2018 23:01:48 +0000 (UTC)
Subject: Re: [PATCH v3 08/10] RISC-V: Add auxiliary files
To: "Auer, Lukas" <lukas.auer@aisec.fraunhofer.de>,
	"grub-devel@gnu.org" <grub-devel@gnu.org>
Cc: "pjones@redhat.com" <pjones@redhat.com>,
	"paul.walmsley@sifive.com" <paul.walmsley@sifive.com>,
	"Alistair.Francis@wdc.com" <Alistair.Francis@wdc.com>,
	"bmeng.cn@gmail.com" <bmeng.cn@gmail.com>,
	"greentime@andestech.com" <greentime@andestech.com>,
	"schwab@suse.de" <schwab@suse.de>, "mchang@suse.com" <mchang@suse.com>, 
	"leif.lindholm@linaro.org" <leif.lindholm@linaro.org>,
	"david.abdurachmanov@gmail.com" <david.abdurachmanov@gmail.com>,
	"atish.patra@wdc.com" <atish.patra@wdc.com>,
	"rickchen36@gmail.com" <rickchen36@gmail.com>
References: <20181114172739.51640-1-agraf@suse.de>
	<20181114172739.51640-9-agraf@suse.de>
	<77525b96ca47831ed944837a65a8e68cdac6b6b0.camel@aisec.fraunhofer.de>
From: Alexander Graf <agraf@suse.de>
Openpgp: preference=signencrypt
Autocrypt: addr=agraf@suse.de; prefer-encrypt=mutual; keydata=
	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
Message-ID: <b69683ff-926f-50c4-997d-98c75c905d1c@suse.de>
Date: Mon, 26 Nov 2018 00:01:46 +0100
User-Agent: Mozilla/5.0 (Macintosh; Intel Mac OS X 10.14; rv:60.0)
	Gecko/20100101 Thunderbird/60.3.1
MIME-Version: 1.0
In-Reply-To: <77525b96ca47831ed944837a65a8e68cdac6b6b0.camel@aisec.fraunhofer.de>
Content-Type: text/plain; charset=utf-8
Content-Language: en-US
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x (no
	timestamps) [generic] [fuzzy]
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
X-List-Received-Date: Sun, 25 Nov 2018 23:01:59 -0000



On 17.11.18 23:51, Auer, Lukas wrote:
> On Wed, 2018-11-14 at 18:27 +0100, Alexander Graf wrote:
>> To support a new architecture we need to provide a few helper
>> functions
>> for memory, cache, timer, etc support.
>>
>> This patch adds the remainders of those. Some bits are still
>> disabled,
>> as I couldn't guarantee that we're always running on models / in
>> modes
>> where the respective hardware is available.
>>
>> Signed-off-by: Alexander Graf <agraf@suse.de>
>>
>> ---
>>
>> v2 -> v3:
>>
>>   - Fix riscv32 target
>> ---
>>  grub-core/kern/riscv/cache.c       | 64
>> +++++++++++++++++++++++++++++
>>  grub-core/kern/riscv/cache_flush.S | 40 +++++++++++++++++++
>>  grub-core/kern/riscv/efi/init.c    | 82
>> ++++++++++++++++++++++++++++++++++++++
>>  include/grub/riscv32/efi/memory.h  |  6 +++
>>  include/grub/riscv32/time.h        | 28 +++++++++++++
>>  include/grub/riscv32/types.h       | 34 ++++++++++++++++
>>  include/grub/riscv64/efi/memory.h  |  6 +++
>>  include/grub/riscv64/time.h        | 28 +++++++++++++
>>  include/grub/riscv64/types.h       | 34 ++++++++++++++++
>>  9 files changed, 322 insertions(+)
>>  create mode 100644 grub-core/kern/riscv/cache.c
>>  create mode 100644 grub-core/kern/riscv/cache_flush.S
>>  create mode 100644 grub-core/kern/riscv/efi/init.c
>>  create mode 100644 include/grub/riscv32/efi/memory.h
>>  create mode 100644 include/grub/riscv32/time.h
>>  create mode 100644 include/grub/riscv32/types.h
>>  create mode 100644 include/grub/riscv64/efi/memory.h
>>  create mode 100644 include/grub/riscv64/time.h
>>  create mode 100644 include/grub/riscv64/types.h
>>
>> diff --git a/grub-core/kern/riscv/cache.c b/grub-
>> core/kern/riscv/cache.c
>> new file mode 100644
>> index 000000000..15dbe6927
>> --- /dev/null
>> +++ b/grub-core/kern/riscv/cache.c
>> @@ -0,0 +1,64 @@
>> +/*
>> + *  GRUB  --  GRand Unified Bootloader
>> + *  Copyright (C) 2013  Free Software Foundation, Inc.
>> + *
>> + *  GRUB is free software: you can redistribute it and/or modify
>> + *  it under the terms of the GNU General Public License as
>> published by
>> + *  the Free Software Foundation, either version 3 of the License,
>> or
>> + *  (at your option) any later version.
>> + *
>> + *  GRUB is distributed in the hope that it will be useful,
>> + *  but WITHOUT ANY WARRANTY; without even the implied warranty of
>> + *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
>> + *  GNU General Public License for more details.
>> + *
>> + *  You should have received a copy of the GNU General Public
>> License
>> + *  along with GRUB.  If not, see <http://www.gnu.org/licenses/>.
>> + */
>> +
>> +#include <grub/cache.h>
>> +#include <grub/misc.h>
>> +
>> +static grub_int64_t dlinesz;
>> +static grub_int64_t ilinesz;
>> +
>> +/* Prototypes for asm functions. */
>> +void grub_arch_clean_dcache_range (grub_addr_t beg, grub_addr_t end,
>> +				   grub_size_t line_size);
>> +void grub_arch_invalidate_icache_range (grub_addr_t beg, grub_addr_t
>> end,
>> +					grub_size_t line_size);
>> +
>> +static void
>> +probe_caches (void)
>> +{
>> +  /* TODO */
>> +  dlinesz = 32;
>> +  ilinesz = 32;
>> +}
>> +
>> +void
>> +grub_arch_sync_caches (void *address, grub_size_t len)
>> +{
>> +  grub_size_t start, end, max_align;
>> +
>> +  if (dlinesz == 0)
>> +    probe_caches();
>> +  if (dlinesz == 0)
>> +    grub_fatal ("Unknown cache line size!");
>> +
>> +  max_align = dlinesz > ilinesz ? dlinesz : ilinesz;
>> +
>> +  start = ALIGN_DOWN ((grub_size_t) address, max_align);
>> +  end = ALIGN_UP ((grub_size_t) address + len, max_align);
>> +
>> +  grub_arch_clean_dcache_range (start, end, dlinesz);
>> +  grub_arch_invalidate_icache_range (start, end, ilinesz);
>> +}
>> +
>> +void
>> +grub_arch_sync_dma_caches (volatile void *address, grub_size_t len)
>> +{
>> +  /* DMA incoherent devices not supported yet */
>> +  if (address || len || 1)
>> +    return;
>> +}
>> diff --git a/grub-core/kern/riscv/cache_flush.S b/grub-
>> core/kern/riscv/cache_flush.S
>> new file mode 100644
>> index 000000000..033a8aac3
>> --- /dev/null
>> +++ b/grub-core/kern/riscv/cache_flush.S
>> @@ -0,0 +1,40 @@
>> +/*
>> + *  GRUB  --  GRand Unified Bootloader
>> + *  Copyright (C) 2013  Free Software Foundation, Inc.
>> + *
>> + *  GRUB is free software: you can redistribute it and/or modify
>> + *  it under the terms of the GNU General Public License as
>> published by
>> + *  the Free Software Foundation, either version 3 of the License,
>> or
>> + *  (at your option) any later version.
>> + *
>> + *  GRUB is distributed in the hope that it will be useful,
>> + *  but WITHOUT ANY WARRANTY; without even the implied warranty of
>> + *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
>> + *  GNU General Public License for more details.
>> + *
>> + *  You should have received a copy of the GNU General Public
>> License
>> + *  along with GRUB.  If not, see <http://www.gnu.org/licenses/>.
>> + */
>> +
>> +#include <grub/symbol.h>
>> +
>> +	.file	"cache_flush.S"
>> +	.text
>> +
>> +/*
>> + * Simple cache maintenance functions
>> + */
>> +
>> +// a0 - *beg (inclusive)
>> +// a1 - *end (exclusive)
>> +// a2 - line size
>> +FUNCTION(grub_arch_clean_dcache_range)
>> +	// TODO
>> +	ret
>> +
>> +// a0 - *beg (inclusive)
>> +// a1 - *end (exclusive)
>> +// a2 - line size
>> +FUNCTION(grub_arch_invalidate_icache_range)
>> +	// TODO
>> +	ret
> 
> You can use fence.i here to synchronize writes to instruction memory
> with instruction fetches. Essentially a instruction cache flush, but
> different processors may choose different implementations for it.

I suppose that one is implemented by every reasonable core? I'll add it
then :).


Thanks!

Alex

