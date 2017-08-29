Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dmj9W-0006zt-U8
	for mharc-grub-devel@gnu.org; Tue, 29 Aug 2017 12:14:11 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:35028)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1dmj9U-0006xf-9Q
	for grub-devel@gnu.org; Tue, 29 Aug 2017 12:14:09 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1dmj9T-0007LO-08
	for grub-devel@gnu.org; Tue, 29 Aug 2017 12:14:08 -0400
Received: from mail-wm0-x236.google.com ([2a00:1450:400c:c09::236]:33425)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <leif.lindholm@linaro.org>)
	id 1dmj9S-0007Js-Pp
	for grub-devel@gnu.org; Tue, 29 Aug 2017 12:14:06 -0400
Received: by mail-wm0-x236.google.com with SMTP id b14so21173005wme.0
	for <grub-devel@gnu.org>; Tue, 29 Aug 2017 09:14:05 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=date:from:to:cc:subject:message-id:references:mime-version
	:content-disposition:in-reply-to:user-agent;
	bh=gyiOinvoOOWgcpyhJ7zPRTptKB1lspySfxbVAnWHs3U=;
	b=GDU5Q+cbOvGPGzSWS0zmDl4erMSnVdjMJDxaEWus+M+HHXzXKM1Y0eehjhQ1u61RxT
	UJvQUIjpP0egmWxzbrP2k9tNsjk8xPENB7rlwSQjAy/vJwvBfaAF95CP3Zef48uf1+IM
	CXUb9KG0c2hXNGAmUN46zQbBmNfWF7MU/Cqdo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:date:from:to:cc:subject:message-id:references
	:mime-version:content-disposition:in-reply-to:user-agent;
	bh=gyiOinvoOOWgcpyhJ7zPRTptKB1lspySfxbVAnWHs3U=;
	b=DtZml75RvBmioqcyfSBdV6Z0qJGuPm+Q644mWiHkAtW8zFB9OY6tE0/VaPtctgqDFf
	XkbF9ba4xgt+9IFLkPnBDpJi3yjlySfNbH9pGkBRdeScqb6BTPE3Gki2HHS0Kx5WF8g2
	ZYb2OBqhPl5/xDhzEaUogMB3kHzgq84F1lr3fExKNP4G6vR+f70PY+BU58ATvUQN/gt9
	dcM2pffeDq99SURzbDc3OLzLiMuayY1pBKYK1yhm5yJ2c+T7RGBMMCuNDsJhRA90eqi5
	VNkEYQnfBSvrN++soAgOSv/IDseGTpQVTSAERmp6PzInBQy1dz8ioChzGyKeGrOjq8sF
	uKGg==
X-Gm-Message-State: AHYfb5iW6o1SV+qcnOVLNUFCH6km7+ovU4YXohUc9QAprqq/zvKSwvQR
	mnZQYmrU0NMxUFQJnWCk9A==
X-Received: by 10.28.229.206 with SMTP id c197mr9283wmh.193.1504023244038;
	Tue, 29 Aug 2017 09:14:04 -0700 (PDT)
Received: from bivouac.eciton.net (bivouac.eciton.net.
	[2a00:1098:0:86:1000:23:0:2]) by smtp.gmail.com with ESMTPSA id
	p36sm2969006wrc.79.2017.08.29.09.14.02
	(version=TLS1_2 cipher=ECDHE-RSA-CHACHA20-POLY1305 bits=256/256);
	Tue, 29 Aug 2017 09:14:03 -0700 (PDT)
Date: Tue, 29 Aug 2017 17:14:01 +0100
From: Leif Lindholm <leif.lindholm@linaro.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: phcoder@gmail.com, mchang@suse.com, Daniel Kiper <dkiper@net-space.pl>,
	elliott@hpe.com
Subject: Re: [PATCH v3 1/2] efi: Move grub_reboot() into kernel
Message-ID: <20170829161401.vfubemmyipqmhfpr@bivouac.eciton.net>
References: <20170829160035.11987-1-agraf@suse.de>
	<20170829160035.11987-2-agraf@suse.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20170829160035.11987-2-agraf@suse.de>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:400c:c09::236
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
X-List-Received-Date: Tue, 29 Aug 2017 16:14:09 -0000

On Tue, Aug 29, 2017 at 06:00:34PM +0200, Alexander Graf wrote:
> The reboot function calls machine_fini() and then reboots the system.
> Currently it lives in lib/ which means it gets compiled into the
> reboot module which lives on the heap.
> 
> In a following patch, I want to free the heap on machine_fini()
> though, so we would free the memory that the code is running in. That
> obviously breaks with smarter UEFI implementations.
> 
> So this patch moves it into the core. That way we ensure that all
> code running after machine_fini() in the UEFI case is running from
> memory that got allocated (and gets deallocated) by the UEFI core.
> 
> Signed-off-by: Alexander Graf <agraf@suse.de>
> ---
>  grub-core/Makefile.core.def | 9 +++++----
>  include/grub/misc.h         | 3 ++-
>  2 files changed, 7 insertions(+), 5 deletions(-)
> 
> diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def
> index a65c27f7f..d01654b12 100644
> --- a/grub-core/Makefile.core.def
> +++ b/grub-core/Makefile.core.def
> @@ -235,6 +235,11 @@ kernel = {
>    arm64_efi = kern/arm64/efi/init.c;
>    arm64_efi = kern/efi/fdt.c;
>  
> +  ia64_efi = lib/efi/reboot.c;
> +  x86_64_efi = lib/efi/reboot.c;
> +  arm_efi = lib/efi/reboot.c;
> +  arm64_efi = lib/efi/reboot.c;
> +

Actually, if we're moving these (which I am all for), can we squash
this down to a single "efi =" line?

And as I am already in bikeshedding mode: if we move it into the
kernel image, should we also move the source file to
grub-core/kern/efi/?

/
    Leif

>    i386_pc = kern/i386/pc/init.c;
>    i386_pc = kern/i386/pc/mmap.c;
>    i386_pc = term/i386/pc/console.c;
> @@ -872,10 +877,6 @@ module = {
>    name = reboot;
>    i386 = lib/i386/reboot.c;
>    i386 = lib/i386/reboot_trampoline.S;
> -  ia64_efi = lib/efi/reboot.c;
> -  x86_64_efi = lib/efi/reboot.c;
> -  arm_efi = lib/efi/reboot.c;
> -  arm64_efi = lib/efi/reboot.c;
>    powerpc_ieee1275 = lib/ieee1275/reboot.c;
>    sparc64_ieee1275 = lib/ieee1275/reboot.c;
>    mips_arc = lib/mips/arc/reboot.c;
> diff --git a/include/grub/misc.h b/include/grub/misc.h
> index 2a9f87cc2..372f009e8 100644
> --- a/include/grub/misc.h
> +++ b/include/grub/misc.h
> @@ -396,7 +396,8 @@ grub_abs (int x)
>  }
>  
>  /* Reboot the machine.  */
> -#if defined (GRUB_MACHINE_EMU) || defined (GRUB_MACHINE_QEMU_MIPS)
> +#if defined (GRUB_MACHINE_EMU) || defined (GRUB_MACHINE_QEMU_MIPS) || \
> +    defined (GRUB_MACHINE_EFI)
>  void EXPORT_FUNC(grub_reboot) (void) __attribute__ ((noreturn));
>  #else
>  void grub_reboot (void) __attribute__ ((noreturn));
> -- 
> 2.12.3
> 
> 
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

