Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gjO8T-0000xv-5x
	for mharc-grub-devel@gnu.org; Tue, 15 Jan 2019 07:48:05 -0500
Received: from eggs.gnu.org ([209.51.188.92]:47105)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gjO8Q-0000xk-ST
	for grub-devel@gnu.org; Tue, 15 Jan 2019 07:48:03 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gjO8P-0004gz-2U
	for grub-devel@gnu.org; Tue, 15 Jan 2019 07:48:02 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:35805)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1gjO8O-0004gI-Nk
	for grub-devel@gnu.org; Tue, 15 Jan 2019 07:48:01 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:37360 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1271419AbfAOMr7 (ORCPT <rfc822;grub-devel@gnu.org>);
	Tue, 15 Jan 2019 13:47:59 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Tue, 15 Jan 2019 13:47:57 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Alexander Graf <agraf@suse.de>
Cc: grub-devel@gnu.org, Jon Masters <jcm@redhat.com>,
	Leif Lindholm <leif.lindholm@linaro.org>,
	Ard Biesheuvel <ard.biesheuvel@linaro.org>
Subject: Re: [PATCH v3 4/4] mkimage: Align efi sections on 4k boundary
Message-ID: <20190115124757.xzkajod36pbjpr5t@tomti.i.net-space.pl>
References: <20190114152718.60629-1-agraf@suse.de>
	<20190114152718.60629-5-agraf@suse.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20190114152718.60629-5-agraf@suse.de>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 84.10.22.86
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
X-List-Received-Date: Tue, 15 Jan 2019 12:48:03 -0000

On Mon, Jan 14, 2019 at 04:27:18PM +0100, Alexander Graf wrote:
> There is UEFI firmware popping up in the wild now that implements stricter
> permission checks using NX and write protect page table entry bits.
>
> This means that firmware now may fail to load binaries if its individual
> sections are not page aligned, as otherwise it can not ensure permission
> boundaries.
>
> So let's bump all efi section alignments up to 4k (EFI page size). That way
> we will stay compatible going forward. This brings us into sync with what
> the MS C compiler toolchain does.
>
> Signed-off-by: Alexander Graf <agraf@suse.de>
> ---
>  util/mkimage.c | 10 +++++-----
>  1 file changed, 5 insertions(+), 5 deletions(-)
>
> diff --git a/util/mkimage.c b/util/mkimage.c
> index 6b372cba5..a57f277ec 100644
> --- a/util/mkimage.c
> +++ b/util/mkimage.c
> @@ -194,7 +194,7 @@ static const struct grub_install_image_target_desc image_targets[] =
>        .decompressor_compressed_size = TARGET_NO_FIELD,
>        .decompressor_uncompressed_size = TARGET_NO_FIELD,
>        .decompressor_uncompressed_addr = TARGET_NO_FIELD,
> -      .section_align = GRUB_PE32_SECTION_ALIGNMENT,
> +      .section_align = GRUB_EFI_PAGE_SIZE,
>        .vaddr_offset = EFI32_HEADER_SIZE,
>        .pe_target = GRUB_PE32_MACHINE_I386,
>        .elf_target = EM_386,
> @@ -244,7 +244,7 @@ static const struct grub_install_image_target_desc image_targets[] =
>        .decompressor_compressed_size = TARGET_NO_FIELD,
>        .decompressor_uncompressed_size = TARGET_NO_FIELD,
>        .decompressor_uncompressed_addr = TARGET_NO_FIELD,
> -      .section_align = GRUB_PE32_SECTION_ALIGNMENT,
> +      .section_align = GRUB_EFI_PAGE_SIZE,
>        .vaddr_offset = EFI64_HEADER_SIZE,
>        .pe_target = GRUB_PE32_MACHINE_X86_64,
>        .elf_target = EM_X86_64,
> @@ -421,7 +421,7 @@ static const struct grub_install_image_target_desc image_targets[] =
>        .decompressor_compressed_size = TARGET_NO_FIELD,
>        .decompressor_uncompressed_size = TARGET_NO_FIELD,
>        .decompressor_uncompressed_addr = TARGET_NO_FIELD,
> -      .section_align = GRUB_PE32_SECTION_ALIGNMENT,
> +      .section_align = GRUB_EFI_PAGE_SIZE,
>        .vaddr_offset = EFI64_HEADER_SIZE,
>        .pe_target = GRUB_PE32_MACHINE_IA64,
>        .elf_target = EM_IA_64,
> @@ -602,7 +602,7 @@ static const struct grub_install_image_target_desc image_targets[] =
>        .decompressor_compressed_size = TARGET_NO_FIELD,
>        .decompressor_uncompressed_size = TARGET_NO_FIELD,
>        .decompressor_uncompressed_addr = TARGET_NO_FIELD,
> -      .section_align = GRUB_PE32_SECTION_ALIGNMENT,
> +      .section_align = GRUB_EFI_PAGE_SIZE,
>        .vaddr_offset = EFI32_HEADER_SIZE,
>        .pe_target = GRUB_PE32_MACHINE_ARMTHUMB_MIXED,
>        .elf_target = EM_ARM,
> @@ -618,7 +618,7 @@ static const struct grub_install_image_target_desc image_targets[] =
>        .decompressor_compressed_size = TARGET_NO_FIELD,
>        .decompressor_uncompressed_size = TARGET_NO_FIELD,
>        .decompressor_uncompressed_addr = TARGET_NO_FIELD,
> -      .section_align = GRUB_PE32_SECTION_ALIGNMENT,
> +      .section_align = GRUB_EFI_PAGE_SIZE,
>        .vaddr_offset = EFI64_HEADER_SIZE,
>        .pe_target = GRUB_PE32_MACHINE_ARM64,
>        .elf_target = EM_AARCH64,

GRUB_PE32_SECTION_ALIGNMENT should be defined as GRUB_EFI_PAGE_SIZE.
Please explain in the comment before its definition why.

Daniel

