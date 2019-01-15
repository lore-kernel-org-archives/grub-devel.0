Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gjOD2-0002NL-5a
	for mharc-grub-devel@gnu.org; Tue, 15 Jan 2019 07:52:48 -0500
Received: from eggs.gnu.org ([209.51.188.92]:47777)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <agraf@suse.de>) id 1gjOCz-0002N8-Q2
	for grub-devel@gnu.org; Tue, 15 Jan 2019 07:52:46 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <agraf@suse.de>) id 1gjOCy-0000Vm-Lx
	for grub-devel@gnu.org; Tue, 15 Jan 2019 07:52:45 -0500
Received: from mx2.suse.de ([195.135.220.15]:59230 helo=mx1.suse.de)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <agraf@suse.de>) id 1gjOCy-0000U7-Ff
	for grub-devel@gnu.org; Tue, 15 Jan 2019 07:52:44 -0500
X-Virus-Scanned: by amavisd-new at test-mx.suse.de
Received: from relay1.suse.de (unknown [195.135.220.254])
	by mx1.suse.de (Postfix) with ESMTP id E5590AF49;
	Tue, 15 Jan 2019 12:52:41 +0000 (UTC)
Subject: Re: [PATCH v3 3/4] mkimage: arm64-efi: Align header to page
	granularity
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org, Jon Masters <jcm@redhat.com>,
	Leif Lindholm <leif.lindholm@linaro.org>,
	Ard Biesheuvel <ard.biesheuvel@linaro.org>
References: <20190114152718.60629-1-agraf@suse.de>
	<20190114152718.60629-4-agraf@suse.de>
	<20190115124549.2krm33edzccno74m@tomti.i.net-space.pl>
From: Alexander Graf <agraf@suse.de>
Message-ID: <cc0b3e48-0f1d-70ee-a6f0-20e33eb28b8b@suse.de>
Date: Tue, 15 Jan 2019 13:52:41 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:52.0) Gecko/20100101
	Thunderbird/52.8.0
MIME-Version: 1.0
In-Reply-To: <20190115124549.2krm33edzccno74m@tomti.i.net-space.pl>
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
X-List-Received-Date: Tue, 15 Jan 2019 12:52:46 -0000

On 01/15/2019 01:45 PM, Daniel Kiper wrote:
> On Mon, Jan 14, 2019 at 04:27:17PM +0100, Alexander Graf wrote:
>> In order to enforce NX semantics on non-code pages, UEFI firmware
>> may require that all code is EFI_PAGE_SIZE (4k) aligned. A similar
>> change has recently been applied to edk2 to accomodate for the same
>> fact:
>>
>>    https://lists.01.org/pipermail/edk2-devel/2018-December/033708.html
>>
>> This patch adapts grub to also implement the same alignment guarantees
>> and thus ensures we can boot even when strict permission checks are in
>> place.
>>
>> Signed-off-by: Alexander Graf <agraf@suse.de>
>>
>> ---
>>
>> v1 -> v2:
>>
>>    - Mention only NX requirement in patch description
>>    - Use GRUB_EFI_PAGE_SIZE
>>
>> v2 -> v3:
>>
>>    - Apply alignment to all architectures
>> ---
>>   util/mkimage.c | 5 +++--
>>   1 file changed, 3 insertions(+), 2 deletions(-)
>>
>> diff --git a/util/mkimage.c b/util/mkimage.c
>> index a670db456..6b372cba5 100644
>> --- a/util/mkimage.c
>> +++ b/util/mkimage.c
>> @@ -39,6 +39,7 @@
>>   #include <string.h>
>>   #include <stdlib.h>
>>   #include <assert.h>
>> +#include <grub/efi/memory.h>
>>   #include <grub/efi/pe32.h>
>>   #include <grub/uboot/image.h>
>>   #include <grub/arm/reloc.h>
>> @@ -66,14 +67,14 @@
>>   				    + sizeof (struct grub_pe32_coff_header) \
>>   				    + sizeof (struct grub_pe32_optional_header) \
>>   				    + 4 * sizeof (struct grub_pe32_section_table), \
>> -				    GRUB_PE32_SECTION_ALIGNMENT)
>> +				    GRUB_EFI_PAGE_SIZE)
>>
>>   #define EFI64_HEADER_SIZE ALIGN_UP (GRUB_PE32_MSDOS_STUB_SIZE		\
>>   				    + GRUB_PE32_SIGNATURE_SIZE		\
>>   				    + sizeof (struct grub_pe32_coff_header) \
>>   				    + sizeof (struct grub_pe64_optional_header) \
>>   				    + 4 * sizeof (struct grub_pe32_section_table), \
>> -				    GRUB_PE32_SECTION_ALIGNMENT)
>> +				    GRUB_EFI_PAGE_SIZE)
> GRUB_PE32_SECTION_ALIGNMENT should be changed to GRUB_PE32_FILE_ALIGNMENT.
> However, earlier GRUB_PE32_FILE_ALIGNMENT should be defined as 0x20. Yeah,
> I know that this is contrary to the PE/COFF spec. Though everybody uses
> that value. Even MS...

I'm not sure I follow. When compiling code with MSVC, every section is 
definitely page aligned?

> Then below in the util/mkimage.c some code should look more or less like that:
>
>          reloc_addr = ALIGN_UP (header_size + core_size,
>                                 GRUB_PE32_FILE_ALIGNMENT);
>
>          pe_size = ALIGN_UP (reloc_addr + layout.reloc_size,
>                              GRUB_PE32_FILE_ALIGNMENT);
>
> ...and...
>
>          o->file_alignment = grub_host_to_target32 (GRUB_PE32_FILE_ALIGNMENT);
>
> Last line should be changed at least in two places.

I again don't think I fully follow your thought process here yet. Can 
you please enlighten me?


Alex


