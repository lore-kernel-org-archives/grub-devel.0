Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lXRZO-0002MF-Qj
	for mharc-grub-devel@gnu.org; Fri, 16 Apr 2021 12:43:50 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:50092)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1lXRZN-0002IS-0d
 for grub-devel@gnu.org; Fri, 16 Apr 2021 12:43:49 -0400
Received: from outpost1.zedat.fu-berlin.de ([130.133.4.66]:56271)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1lXRZK-0007yW-9o
 for grub-devel@gnu.org; Fri, 16 Apr 2021 12:43:48 -0400
Received: from inpost2.zedat.fu-berlin.de ([130.133.4.69])
 by outpost.zedat.fu-berlin.de (Exim 4.94) with esmtps (TLS1.2)
 tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
 (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1lXRYs-0047Xp-Mc; Fri, 16 Apr 2021 18:43:18 +0200
Received: from p5b13a1ac.dip0.t-ipconnect.de ([91.19.161.172]
 helo=[192.168.178.139]) by inpost2.zedat.fu-berlin.de (Exim 4.94)
 with esmtpsa (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256
 (envelope-from <glaubitz@physik.fu-berlin.de>)
 id 1lXRYs-000qFA-Ba; Fri, 16 Apr 2021 18:43:18 +0200
Subject: Re: GRUB error: unknown filesystem on ia64
To: The development of GNU GRUB <grub-devel@gnu.org>,
 Javier Martinez Canillas <fmartine@redhat.com>
Cc: Daniel Kiper <daniel.kiper@oracle.com>, Peter Jones <pjones@redhat.com>
References: <c71dabe0-797f-b9bf-72e9-743099923be8@physik.fu-berlin.de>
 <20210326180133.z5qjvtwt7loxvuqt@tomti.i.net-space.pl>
 <db423fc8-2cfd-4485-eff5-a3b725223294@physik.fu-berlin.de>
 <20210326184315.awfdlparysi3hqii@tomti.i.net-space.pl>
 <c13ee7b5-3c32-67de-593a-219bd5653fb9@physik.fu-berlin.de>
 <d4801d36-7f5e-add9-152d-dcc2b4612860@redhat.com>
 <e504dcd3-ea25-41a2-a859-8b5608bc9ad2@physik.fu-berlin.de>
 <5b041746-09e9-0557-9f2a-ac3b37837728@physik.fu-berlin.de>
 <CABxcv=ne-wPeJXsJsAiWO0ZgYNF69XZ+e0qTPFRiPQuoGqWogQ@mail.gmail.com>
 <b9ea9533-f51b-3be3-5032-1da9d232a103@physik.fu-berlin.de>
 <8affe4f2-5e8d-1bd5-35e2-6ef108086009@redhat.com>
From: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
Message-ID: <d34f511e-1108-8047-c73c-cb231c158b04@physik.fu-berlin.de>
Date: Fri, 16 Apr 2021 18:43:17 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:78.0) Gecko/20100101
 Thunderbird/78.9.0
MIME-Version: 1.0
In-Reply-To: <8affe4f2-5e8d-1bd5-35e2-6ef108086009@redhat.com>
Content-Type: text/plain; charset=utf-8
Content-Language: en-US
Content-Transfer-Encoding: 7bit
X-Original-Sender: glaubitz@physik.fu-berlin.de
X-Originating-IP: 91.19.161.172
Received-SPF: pass client-ip=130.133.4.66;
 envelope-from=glaubitz@zedat.fu-berlin.de; helo=outpost1.zedat.fu-berlin.de
X-Spam_score_int: -41
X-Spam_score: -4.2
X-Spam_bar: ----
X-Spam_report: (-4.2 / 5.0 requ) BAYES_00=-1.9, NICE_REPLY_A=-0.001,
 RCVD_IN_DNSWL_MED=-2.3, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 16 Apr 2021 16:43:49 -0000

Hi Javier!

On 4/16/21 5:21 PM, Javier Martinez Canillas wrote:
> Thanks for the binaries, as you said the ".data" and "mods" sections had
> wrong size and content. Could you please try the following patch [0] ?
> 
> It's an RFC since I'm not really an expert on binary formats, but there
> were a few problems with the patch you mentioned as far as I can tell.
> 
> I Cc'ed Daniel and Peter so they can correct me if I got anything wrong.
> 
> Best regards,
> Javier
> 
> [0]
> From 31c9864ff6543b624d404d8fabc9c517756a470a Mon Sep 17 00:00:00 2001
> From: Javier Martinez Canillas <javierm@redhat.com>
> Date: Fri, 16 Apr 2021 17:01:44 +0200
> Subject: [RFC PATCH] util/mkimage: Some fixes to PE binaries section size
>  calculation
> 
> Commit f60ba9e5945 (util/mkimage: Refactor section setup to use a helper)
> added a helper function to setup PE sections, but it caused regressions
> in some arches where the natural alignment lead to wrong section sizes.
> 
> This patch fixes a few things that were caused the section sizes to be
> calculated wrongly. These fixes are:
> 
>  * Only align the virtual memory addresses but not the raw data offsets.
>  * Use aligned sizes for virtual memory sizes but not for raw data sizes.
>  * Always align the sizes to set the virtual memory sizes.
> 
> These seems to not cause problems for x64 and aa64 EFI platforms but was
> a problem for ia64. Because the size of the ".data" and "mods" sections
> were wrong and didn't have the correct content. Which lead to GRUB not
> being able to load any built-in module.
> 
> Reported-by: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
> Signed-off-by: Javier Martinez Canillas <javierm@redhat.com>
> ---
>  util/mkimage.c | 12 ++++++------
>  1 file changed, 6 insertions(+), 6 deletions(-)
> 
> diff --git a/util/mkimage.c b/util/mkimage.c
> index 8b475a69109..0d33f0e9766 100644
> --- a/util/mkimage.c
> +++ b/util/mkimage.c
> @@ -841,7 +841,7 @@ init_pe_section(const struct grub_install_image_target_desc *image_target,
>  
>    section->raw_data_offset = grub_host_to_target32 (*rda);
>    section->raw_data_size = grub_host_to_target32 (rsz);
> -  (*rda) = ALIGN_UP (*rda + rsz, GRUB_PE32_FILE_ALIGNMENT);
> +  (*rda) = *rda + rsz;
>  
>    section->characteristics = grub_host_to_target32 (characteristics);
>  
> @@ -1389,26 +1389,26 @@ grub_install_generate_image (const char *dir, const char *prefix,
>  
>  	section = init_pe_section (image_target, section, ".data",
>  				   &vma, scn_size, image_target->section_align,
> -				   &raw_data, scn_size,
> +				   &raw_data, layout.kernel_size - layout.exec_size,
>  				   GRUB_PE32_SCN_CNT_INITIALIZED_DATA |
>  				   GRUB_PE32_SCN_MEM_READ |
>  				   GRUB_PE32_SCN_MEM_WRITE);
>  
> -	scn_size = pe_size - layout.reloc_size - raw_data;
> +	scn_size = ALIGN_UP (pe_size - layout.reloc_size - raw_data, GRUB_PE32_FILE_ALIGNMENT);
>  	section = init_pe_section (image_target, section, "mods",
>  				   &vma, scn_size, image_target->section_align,
> -				   &raw_data, scn_size,
> +				   &raw_data, pe_size - layout.reloc_size - raw_data,
>  				   GRUB_PE32_SCN_CNT_INITIALIZED_DATA |
>  				   GRUB_PE32_SCN_MEM_READ |
>  				   GRUB_PE32_SCN_MEM_WRITE);
>  
> -	scn_size = layout.reloc_size;
> +	scn_size = ALIGN_UP (layout.reloc_size, GRUB_PE32_FILE_ALIGNMENT);
>  	PE_OHDR (o32, o64, base_relocation_table.rva) = grub_host_to_target32 (vma);
>  	PE_OHDR (o32, o64, base_relocation_table.size) = grub_host_to_target32 (scn_size);
>  	memcpy (pe_img + raw_data, layout.reloc_section, scn_size);
>  	init_pe_section (image_target, section, ".reloc",
>  			 &vma, scn_size, image_target->section_align,
> -			 &raw_data, scn_size,
> +			 &raw_data, layout.reloc_size,
>  			 GRUB_PE32_SCN_CNT_INITIALIZED_DATA |
>  			 GRUB_PE32_SCN_MEM_DISCARDABLE |
>  			 GRUB_PE32_SCN_MEM_READ);
> 

It seems the patch no longer applies due to the changes introduced by the --sbat
option [1].

Could you rebase your patch? Meanwhile I'm testing it with a manual rebase applied.

Adrian

> [1] http://git.savannah.gnu.org/cgit/grub.git/commit/util?id=b11547137703bbc642114a816233a5b6fed61b06

-- 
 .''`.  John Paul Adrian Glaubitz
: :' :  Debian Developer - glaubitz@debian.org
`. `'   Freie Universitaet Berlin - glaubitz@physik.fu-berlin.de
  `-    GPG: 62FF 8A75 84E0 2956 9546  0006 7426 3B37 F5B5 F913

