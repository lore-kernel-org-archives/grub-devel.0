Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gj2jb-0005Nn-OR
	for mharc-grub-devel@gnu.org; Mon, 14 Jan 2019 08:56:59 -0500
Received: from eggs.gnu.org ([209.51.188.92]:46161)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <agraf@suse.de>) id 1gj2jV-0005Ay-PC
	for grub-devel@gnu.org; Mon, 14 Jan 2019 08:56:54 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <agraf@suse.de>) id 1gj2Ue-0006Yx-R2
	for grub-devel@gnu.org; Mon, 14 Jan 2019 08:41:33 -0500
Received: from mx2.suse.de ([195.135.220.15]:42760 helo=mx1.suse.de)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <agraf@suse.de>) id 1gj2Ue-0006YU-Et
	for grub-devel@gnu.org; Mon, 14 Jan 2019 08:41:32 -0500
X-Virus-Scanned: by amavisd-new at test-mx.suse.de
Received: from relay2.suse.de (unknown [195.135.220.254])
	by mx1.suse.de (Postfix) with ESMTP id 76267AD8A;
	Mon, 14 Jan 2019 13:41:31 +0000 (UTC)
Subject: Re: [PATCH v2 2/2] mkimage: arm64-efi: Align first section to page
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org, Jon Masters <jcm@redhat.com>,
	Leif Lindholm <leif.lindholm@linaro.org>,
	Ard Biesheuvel <ard.biesheuvel@linaro.org>
References: <20181223025207.40755-1-agraf@suse.de>
	<20181223025207.40755-3-agraf@suse.de>
	<20190114133742.qevv52titdjzve2y@tomti.i.net-space.pl>
From: Alexander Graf <agraf@suse.de>
Message-ID: <c8e7a425-ea1f-f51c-2c91-cc17f4e31083@suse.de>
Date: Mon, 14 Jan 2019 14:41:30 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:52.0) Gecko/20100101
	Thunderbird/52.8.0
MIME-Version: 1.0
In-Reply-To: <20190114133742.qevv52titdjzve2y@tomti.i.net-space.pl>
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
X-List-Received-Date: Mon, 14 Jan 2019 13:56:54 -0000

On 01/14/2019 02:37 PM, Daniel Kiper wrote:
> On Sun, Dec 23, 2018 at 03:52:07AM +0100, Alexander Graf wrote:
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
>> ---
>>   util/mkimage.c | 3 ++-
>>   1 file changed, 2 insertions(+), 1 deletion(-)
>>
>> diff --git a/util/mkimage.c b/util/mkimage.c
>> index 88b991764..de93c5a13 100644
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
>> @@ -623,7 +624,7 @@ static const struct grub_install_image_target_desc image_targets[] =
>>         .decompressor_uncompressed_size = TARGET_NO_FIELD,
>>         .decompressor_uncompressed_addr = TARGET_NO_FIELD,
>>         .section_align = GRUB_PE32_SECTION_ALIGNMENT,
>> -      .vaddr_offset = EFI64_HEADER_SIZE,
>> +      .vaddr_offset = GRUB_EFI_PAGE_SIZE,
> Nack.
>
> I think that we will soon have the same problem on other targtes.
> So, I would try this:
>
> #define EFI32_HEADER_SIZE ALIGN_UP (GRUB_PE32_MSDOS_STUB_SIZE           \
>                                      + GRUB_PE32_SIGNATURE_SIZE          \
>                                      + sizeof (struct grub_pe32_coff_header) \
>                                      + sizeof (struct grub_pe32_optional_header) \
>                                      + 4 * sizeof (struct grub_pe32_section_table), \
>                                      ALIGN_UP (GRUB_PE32_SECTION_ALIGNMENT, GRUB_EFI_PAGE_SIZE))
>
> #define EFI64_HEADER_SIZE ALIGN_UP (GRUB_PE32_MSDOS_STUB_SIZE           \
>                                      + GRUB_PE32_SIGNATURE_SIZE          \
>                                      + sizeof (struct grub_pe32_coff_header) \
>                                      + sizeof (struct grub_pe64_optional_header) \
>                                      + 4 * sizeof (struct grub_pe32_section_table), \
>                                      ALIGN_UP (GRUB_PE32_SECTION_ALIGNMENT, GRUB_EFI_PAGE_SIZE))
>
> And there is another problem with your proposal. What will happen
> if EFI64_HEADER_SIZE > GRUB_EFI_PAGE_SIZE?

I don't think it ever can be, can it? The header size is pretty constant.

> Additionally, why arm-efi is different?

Mostly because in the wild I have not seen anyone on non-aarch64 pull in 
page alignment requirements :).

But yes, I'll be happy to redo the patch and make EFI binaries always 4k 
aligned. I also learned in an off-list mailing list thread, that newer 
versions of that Qcom firmware require 4k section alignments, so I will 
push for that across all targets too. That way we should be aligned with 
the MS compiler suite.


Alex


