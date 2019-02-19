Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gw5P1-0006ax-U6
	for mharc-grub-devel@gnu.org; Tue, 19 Feb 2019 08:25:39 -0500
Received: from eggs.gnu.org ([209.51.188.92]:60992)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <agraf@suse.de>) id 1gw5Oy-0006Zt-VQ
	for grub-devel@gnu.org; Tue, 19 Feb 2019 08:25:38 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <agraf@suse.de>) id 1gw5Oe-0002Ip-L2
	for grub-devel@gnu.org; Tue, 19 Feb 2019 08:25:27 -0500
Received: from mx2.suse.de ([195.135.220.15]:37548 helo=mx1.suse.de)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <agraf@suse.de>) id 1gw5Oe-0002H6-9W
	for grub-devel@gnu.org; Tue, 19 Feb 2019 08:25:16 -0500
X-Virus-Scanned: by amavisd-new at test-mx.suse.de
Received: from relay2.suse.de (unknown [195.135.220.254])
	by mx1.suse.de (Postfix) with ESMTP id AB417ABD2;
	Tue, 19 Feb 2019 13:25:13 +0000 (UTC)
Subject: Re: [PATCH v6 06/11] RISC-V: Add Linux load logic
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org, "rickchen36 @ gmail . com" <rickchen36@gmail.com>,
	David Abdurachmanov <david.abdurachmanov@gmail.com>, schwab@suse.de,
	"greentime @ andestech . com" <greentime@andestech.com>,
	leif.lindholm@linaro.org, atish.patra@wdc.com,
	Michael Chang <mchang@suse.com>, Alistair Francis
	<Alistair.Francis@wdc.com>, Lukas Auer <lukas.auer@aisec.fraunhofer.de>,
	Paul Walmsley <paul.walmsley@sifive.com>, Bin Meng <bmeng.cn@gmail.com>
References: <20190212103108.56963-1-agraf@suse.de>
	<20190212103108.56963-7-agraf@suse.de>
	<20190218192809.et62v4j4t4etitex@tomti.i.net-space.pl>
From: Alexander Graf <agraf@suse.de>
Message-ID: <37816098-dac6-702d-1408-6a22e9200489@suse.de>
Date: Tue, 19 Feb 2019 14:25:11 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:52.0) Gecko/20100101
	Thunderbird/52.8.0
MIME-Version: 1.0
In-Reply-To: <20190218192809.et62v4j4t4etitex@tomti.i.net-space.pl>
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
X-List-Received-Date: Tue, 19 Feb 2019 13:25:38 -0000

On 02/18/2019 08:28 PM, Daniel Kiper wrote:
> On Tue, Feb 12, 2019 at 11:31:03AM +0100, Alexander Graf wrote:
>> We currently only support to run grub on RISC-V as UEFI payload. Ideally,
>> we also only want to support running Linux underneath as UEFI payload.
>>
>> Prepare that with some Linux boot stub code. Once the arm64 target is
>> generalized, we can hook into that one and gain boot functionality.
>>
>> Signed-off-by: Alexander Graf <agraf@suse.de>
> Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
>
> But two nitpicks below...
>
> [...]
>
>> diff --git a/include/grub/riscv32/linux.h b/include/grub/riscv32/linux.h
>> new file mode 100644
>> index 000000000..b8ed39407
>> --- /dev/null
>> +++ b/include/grub/riscv32/linux.h
>> @@ -0,0 +1,41 @@
>> +/*
>> + *  GRUB  --  GRand Unified Bootloader
>> + *  Copyright (C) 2018  Free Software Foundation, Inc.
>> + *
>> + *  GRUB is free software: you can redistribute it and/or modify
>> + *  it under the terms of the GNU General Public License as published by
>> + *  the Free Software Foundation, either version 3 of the License, or
>> + *  (at your option) any later version.
>> + *
>> + *  GRUB is distributed in the hope that it will be useful,
>> + *  but WITHOUT ANY WARRANTY; without even the implied warranty of
>> + *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
>> + *  GNU General Public License for more details.
>> + *
>> + *  You should have received a copy of the GNU General Public License
>> + *  along with GRUB.  If not, see <http://www.gnu.org/licenses/>.
>> + */
>> +
>> +#ifndef GRUB_RISCV32_LINUX_HEADER
>> +#define GRUB_RISCV32_LINUX_HEADER 1
>> +
>> +#define GRUB_LINUX_RISCV_MAGIC_SIGNATURE 0x52534356 /* 'RSCV' */
>> +
>> +/* From linux/Documentation/riscv/booting.txt */
>> +struct linux_riscv_kernel_header
>> +{
>> +  grub_uint32_t code0;		/* Executable code */
>> +  grub_uint32_t code1;		/* Executable code */
>> +  grub_uint64_t text_offset;	/* Image load offset */
>> +  grub_uint64_t res0;		/* reserved */
>> +  grub_uint64_t res1;		/* reserved */
>> +  grub_uint64_t res2;		/* reserved */
>> +  grub_uint64_t res3;		/* reserved */
>> +  grub_uint64_t res4;		/* reserved */
>> +  grub_uint32_t magic;		/* Magic number, little endian, "RSCV" */
>> +  grub_uint32_t hdr_offset;	/* Offset of PE/COFF header */
>> +};
>> +
>> +# define linux_arch_kernel_header linux_riscv_kernel_header
> I do not think that we need a space between "#" and "define".
>
>> +#endif /* ! GRUB_RISCV32_LINUX_HEADER */
>> diff --git a/include/grub/riscv64/linux.h b/include/grub/riscv64/linux.h
>> new file mode 100644
>> index 000000000..29140e45e
>> --- /dev/null
>> +++ b/include/grub/riscv64/linux.h
>> @@ -0,0 +1,43 @@
>> +/*
>> + *  GRUB  --  GRand Unified Bootloader
>> + *  Copyright (C) 2018  Free Software Foundation, Inc.
>> + *
>> + *  GRUB is free software: you can redistribute it and/or modify
>> + *  it under the terms of the GNU General Public License as published by
>> + *  the Free Software Foundation, either version 3 of the License, or
>> + *  (at your option) any later version.
>> + *
>> + *  GRUB is distributed in the hope that it will be useful,
>> + *  but WITHOUT ANY WARRANTY; without even the implied warranty of
>> + *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
>> + *  GNU General Public License for more details.
>> + *
>> + *  You should have received a copy of the GNU General Public License
>> + *  along with GRUB.  If not, see <http://www.gnu.org/licenses/>.
>> + */
>> +
>> +#ifndef GRUB_RISCV64_LINUX_HEADER
>> +#define GRUB_RISCV64_LINUX_HEADER 1
>> +
>> +#define GRUB_LINUX_RISCV_MAGIC_SIGNATURE 0x52534356 /* 'RSCV' */
>> +
>> +#define GRUB_EFI_PE_MAGIC	0x5A4D
>> +
>> +/* From linux/Documentation/riscv/booting.txt */
>> +struct linux_riscv_kernel_header
>> +{
>> +  grub_uint32_t code0;		/* Executable code */
>> +  grub_uint32_t code1;		/* Executable code */
>> +  grub_uint64_t text_offset;	/* Image load offset */
>> +  grub_uint64_t res0;		/* reserved */
>> +  grub_uint64_t res1;		/* reserved */
>> +  grub_uint64_t res2;		/* reserved */
>> +  grub_uint64_t res3;		/* reserved */
>> +  grub_uint64_t res4;		/* reserved */
>> +  grub_uint32_t magic;		/* Magic number, little endian, "RSCV" */
>> +  grub_uint32_t hdr_offset;	/* Offset of PE/COFF header */
>> +};
>> +
>> +# define linux_arch_kernel_header linux_riscv_kernel_header
> Ditto. I can fix it before committing this patch. Are you OK with that?

Both again are 1:1 copies of the arm headers. If you think that this is 
bad coding style, please write a checkpatch script or add a travis check 
job for coding style problems. It will save everyone lots of work ;).


Alex


