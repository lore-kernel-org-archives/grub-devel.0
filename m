Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gjNpx-0004O3-Gc
	for mharc-grub-devel@gnu.org; Tue, 15 Jan 2019 07:28:57 -0500
Received: from eggs.gnu.org ([209.51.188.92]:43885)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gjNpv-0004Ka-H8
	for grub-devel@gnu.org; Tue, 15 Jan 2019 07:28:56 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gjNpu-00022b-OM
	for grub-devel@gnu.org; Tue, 15 Jan 2019 07:28:55 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:35762)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1gjNpu-00021o-Dd
	for grub-devel@gnu.org; Tue, 15 Jan 2019 07:28:54 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:37340 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1271432AbfAOM2w (ORCPT <rfc822;grub-devel@gnu.org>);
	Tue, 15 Jan 2019 13:28:52 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Tue, 15 Jan 2019 13:28:50 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Alexander Graf <agraf@suse.de>
Cc: grub-devel@gnu.org, Jon Masters <jcm@redhat.com>,
	Leif Lindholm <leif.lindholm@linaro.org>,
	Ard Biesheuvel <ard.biesheuvel@linaro.org>
Subject: Re: [PATCH v3 2/4] mkimage: Use EFI32_HEADER_SIZE define in arm-efi
	case
Message-ID: <20190115122850.57e52xjwziw3hxgx@tomti.i.net-space.pl>
References: <20190114152718.60629-1-agraf@suse.de>
	<20190114152718.60629-3-agraf@suse.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20190114152718.60629-3-agraf@suse.de>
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
X-List-Received-Date: Tue, 15 Jan 2019 12:28:56 -0000

On Mon, Jan 14, 2019 at 04:27:16PM +0100, Alexander Graf wrote:
> The efi-arm case was defining its own header size calculation, even though it's
> 100% identical to the common EFI32_HEADER_SIZE definition.
>
> So let's clean it up to use the common define.
>
> Signed-off-by: Alexander Graf <agraf@suse.de>
> ---
>  util/mkimage.c | 7 +------
>  1 file changed, 1 insertion(+), 6 deletions(-)
>
> diff --git a/util/mkimage.c b/util/mkimage.c
> index 88b991764..a670db456 100644
> --- a/util/mkimage.c
> +++ b/util/mkimage.c
> @@ -602,12 +602,7 @@ static const struct grub_install_image_target_desc image_targets[] =
>        .decompressor_uncompressed_size = TARGET_NO_FIELD,
>        .decompressor_uncompressed_addr = TARGET_NO_FIELD,
>        .section_align = GRUB_PE32_SECTION_ALIGNMENT,
> -      .vaddr_offset = ALIGN_UP (GRUB_PE32_MSDOS_STUB_SIZE
> -                                + GRUB_PE32_SIGNATURE_SIZE
> -                                + sizeof (struct grub_pe32_coff_header)
> -                                + sizeof (struct grub_pe32_optional_header)
> -                                + 4 * sizeof (struct grub_pe32_section_table),
> -                                GRUB_PE32_SECTION_ALIGNMENT),
> +      .vaddr_offset = EFI32_HEADER_SIZE,
>        .pe_target = GRUB_PE32_MACHINE_ARMTHUMB_MIXED,
>        .elf_target = EM_ARM,
>      },

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

