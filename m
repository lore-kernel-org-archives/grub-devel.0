Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lb4t9-0005tK-Cr
	for mharc-grub-devel@gnu.org; Mon, 26 Apr 2021 13:19:15 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:54408)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1lb4t8-0005r4-6e
 for grub-devel@gnu.org; Mon, 26 Apr 2021 13:19:14 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:60545)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1lb4t6-0003WR-Cz
 for grub-devel@gnu.org; Mon, 26 Apr 2021 13:19:13 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:38948 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2097528AbhDZRS6 (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 26 Apr 2021 19:18:58 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 26 Apr 2021 19:18:31 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Javier Martinez Canillas <javierm@redhat.com>
Cc: grub-devel@gnu.org, Daniel Kiper <daniel.kiper@oracle.com>,
 John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
Subject: Re: [RFC PATCH v2] util/mkimage: Fix wrong PE32+ section sizes for
 some arches
Message-ID: <20210426171831.dkct5xzu7jahlgde@tomti.i.net-space.pl>
References: <20210426072102.1531425-1-javierm@redhat.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20210426072102.1531425-1-javierm@redhat.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Mon, 26 Apr 2021 17:19:14 -0000

On Mon, Apr 26, 2021 at 09:21:02AM +0200, Javier Martinez Canillas wrote:
> Commit f60ba9e5945 (util/mkimage: Refactor section setup to use a helper)
> added a helper function to setup PE sections. But it also changed how the
> raw data offsets were calculated since all the section sizes are aligned.
>
> But for some platforms (i.e: ia64 and aa64) the kernel image size wasn't

s/But/However, /
s/(i.e: ia64 and aa64)/, i.e ia64-efi and arm64-efi,/
s/wasn't/is not/

> aligned using the section alignment, which causes the PE section headers

s/, which causes the PE section headers/./

> to not match the actual section sizes in the PE32+ binary file.

s/to not match the actual section sizes in the PE32+ binary file./
 /This leads to the situation in which the mods section offset in its
  PE section header does not match its real placement in the PE file.
  So, finally the GRUB is not able to locate and load built-in modules./

The problem surfaces on ia64-efi and arm64-efi because both platforms
require additional relocation data which is added behind .bss section.
So, we have to add some padding behind this extra data to make the
beginning of mods section properly aligned in the PE file.

> This caused problems on ia64 EFI machines, since the .data section size
> is bigger than the actual section in the PE32+ binary, overlapping with
> part of the mods section. That leads to GRUB not being able to load any
> built-in module.

Please drop this paragraph...

> Fix it by aligning the kernel_size to the section alignment, that makes

s/, t/. T/

> the sizes and offsets in the PE section headers to match the sections

s/the sections/relevant sections/

> in the PE32+ binary file.
>
> Reported-by: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
> Signed-off-by: Javier Martinez Canillas <javierm@redhat.com>
> ---
>
> Changes in v2:
> - Align up for any arch in the is_relocatable (image_target) patch and
>   not only for MKIMAGE_ELF64 or EM_AARCH64 (suggested by Daniel Kiper).
>
>  util/grub-mkimagexx.c | 5 +++++
>  1 file changed, 5 insertions(+)
>
> diff --git a/util/grub-mkimagexx.c b/util/grub-mkimagexx.c
> index 00f49ccaaaf..73646f12f14 100644
> --- a/util/grub-mkimagexx.c
> +++ b/util/grub-mkimagexx.c
> @@ -2388,6 +2388,11 @@ SUFFIX (grub_mkimage_load_image) (const char *kernel_path,
>  	  layout->kernel_size += ALIGN_UP (layout->got_size, 16);
>  	}
>  #endif
> +
> +      if (image_target->id == IMAGE_EFI)
> +        layout->kernel_size = ALIGN_UP (layout->kernel_size + image_target->vaddr_offset,
> +                                        image_target->section_align)
> +          - image_target->vaddr_offset;

I think this should be:
  layout->kernel_size = ALIGN_UP (layout->kernel_size, GRUB_PE32_FILE_ALIGNMENT);

Here we care about alignment in the PE file not in the memory. So,
I think we have to use GRUB_PE32_FILE_ALIGNMENT instead. Though
the result is the same...

Daniel

