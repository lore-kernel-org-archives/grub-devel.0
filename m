Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gKQ4j-000584-9Z
	for mharc-grub-devel@gnu.org; Wed, 07 Nov 2018 10:49:01 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:42725)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1gKQ4g-0004yD-Tn
	for grub-devel@gnu.org; Wed, 07 Nov 2018 10:48:59 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1gKQ4g-0002VG-2R
	for grub-devel@gnu.org; Wed, 07 Nov 2018 10:48:58 -0500
Received: from mail-wm1-x344.google.com ([2a00:1450:4864:20::344]:34459)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <leif.lindholm@linaro.org>)
	id 1gKQ4f-0002Tm-Cu
	for grub-devel@gnu.org; Wed, 07 Nov 2018 10:48:57 -0500
Received: by mail-wm1-x344.google.com with SMTP id f1-v6so11616660wmg.1
	for <grub-devel@gnu.org>; Wed, 07 Nov 2018 07:48:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=date:from:to:cc:subject:message-id:references:mime-version
	:content-disposition:in-reply-to:user-agent;
	bh=EYS2MsfwEwSSb2tJ5zBSmz8TWwCCGsRFWUmxxHmP4sE=;
	b=gGHFrA29qj5M309kfQauWy8aavKwrt1Ucp/TD5wVTf6QhDUOrxkHEHynzWc7sekmKq
	USHw1lCftUqDGMvdyPOxnsb1jAE+Bk/Xu0kTVHHxN9agPbgDBriI0C/vET3qS6cTvZkI
	npWH5EhMjq5dwfpjoaTEanmDNPy6/D+LuIkPw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:date:from:to:cc:subject:message-id:references
	:mime-version:content-disposition:in-reply-to:user-agent;
	bh=EYS2MsfwEwSSb2tJ5zBSmz8TWwCCGsRFWUmxxHmP4sE=;
	b=jgVRiwAB1MaCnBsMAueyotuRRcAoI1NgBE7FPXSlI7n0oQyFW1stlykkszlWpGgUVS
	Kjh04IbCADRyvCv0TxVnENaO9ZyxU57S13vnqc5MOXm38Kmc+8VSVu4ZxWA0nBuJsiI3
	BEmVHi87pxas2ApxdUh3Yni1d0VOn66smtcmMnNmIuoSECthoMVh43bS+zViLZ1JD+42
	0P11oAfmS3UMCbQbijRm5pKWATAt664T15GMjS5LdEmvmGh9w+RRUyDvwacQfP/CN5fo
	wDvxuo5iDLTswTJtvZIpAHZSeG2A1kL6RIGOqpBIi2R+wkGw+UHfGx9gfpfnKpFm5XFY
	PiAw==
X-Gm-Message-State: AGRZ1gLxfTAd1QVXjAZgGGgUO4obR84FBAfaaCvOCfeqdZRrGO5aCIY+
	xHSTzblSjbfZ66lAZ4MGEk3kEg==
X-Google-Smtp-Source: AJdET5fy4esivdUz1a+59Id5174nTn+K5WoBUWlMzQnLY4cVYH0qJ654e5hHtsLxoOuXZ4zveDVnNQ==
X-Received: by 2002:a1c:6555:: with SMTP id z82-v6mr665290wmb.66.1541605735883;
	Wed, 07 Nov 2018 07:48:55 -0800 (PST)
Received: from bivouac.eciton.net (bivouac.eciton.net.
	[2a00:1098:0:86:1000:23:0:2]) by smtp.gmail.com with ESMTPSA id
	y195-v6sm1677191wme.22.2018.11.07.07.48.54
	(version=TLS1_2 cipher=ECDHE-RSA-CHACHA20-POLY1305 bits=256/256);
	Wed, 07 Nov 2018 07:48:54 -0800 (PST)
Date: Wed, 7 Nov 2018 15:48:52 +0000
From: Leif Lindholm <leif.lindholm@linaro.org>
To: Alexander Graf <agraf@suse.de>
Cc: grub-devel@gnu.org, Peter Jones <pjones@redhat.com>,
	Paul Walmsley <paul.walmsley@sifive.com>,
	David Abdurachmanov <david.abdurachmanov@gmail.com>,
	atish.patra@wdc.com, schwab@suse.de, Michael Chang <mchang@suse.com>,
	Alistair Francis <Alistair.Francis@wdc.com>,
	Lukas Auer <lukas.auer@aisec.fraunhofer.de>,
	"greentime @ andestech . com" <greentime@andestech.com>,
	"rickchen36 @ gmail . com" <rickchen36@gmail.com>,
	Bin Meng <bmeng.cn@gmail.com>
Subject: Re: [PATCH 2/9] PE: Add RISC-V definitions
Message-ID: <20181107154852.36fxn7pw5mur2k5i@bivouac.eciton.net>
References: <20181106175837.9083-1-agraf@suse.de>
	<20181106175837.9083-3-agraf@suse.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20181106175837.9083-3-agraf@suse.de>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:4864:20::344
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
X-List-Received-Date: Wed, 07 Nov 2018 15:48:59 -0000

On Tue, Nov 06, 2018 at 06:58:30PM +0100, Alexander Graf wrote:
> The PE format defines magic numbers as well as relocation identifiers for
> RISC-V. Add them to our include file, so we can make use of them.
> 
> Signed-off-by: Alexander Graf <agraf@suse.de>

This patch matches my interpretation of
https://docs.microsoft.com/en-gb/windows/desktop/Debug/pe-format

Reviewed-by: Leif Lindholm <leif.lindholm@linaro.org>

> ---
>  include/grub/efi/pe32.h | 5 +++++
>  1 file changed, 5 insertions(+)
> 
> diff --git a/include/grub/efi/pe32.h b/include/grub/efi/pe32.h
> index 7d44732d2..d1359eb66 100644
> --- a/include/grub/efi/pe32.h
> +++ b/include/grub/efi/pe32.h
> @@ -70,6 +70,8 @@ struct grub_pe32_coff_header
>  #define GRUB_PE32_MACHINE_X86_64		0x8664
>  #define GRUB_PE32_MACHINE_ARMTHUMB_MIXED	0x01c2
>  #define GRUB_PE32_MACHINE_ARM64			0xAA64
> +#define GRUB_PE32_MACHINE_RISCV32		0x5032
> +#define GRUB_PE32_MACHINE_RISCV64		0x5064
>  
>  #define GRUB_PE32_RELOCS_STRIPPED		0x0001
>  #define GRUB_PE32_EXECUTABLE_IMAGE		0x0002
> @@ -281,9 +283,12 @@ struct grub_pe32_fixup_block
>  #define GRUB_PE32_REL_BASED_HIGHADJ	4
>  #define GRUB_PE32_REL_BASED_MIPS_JMPADDR 5
>  #define GRUB_PE32_REL_BASED_ARM_MOV32A  5
> +#define GRUB_PE32_REL_BASED_RISCV_HI20	5
>  #define GRUB_PE32_REL_BASED_SECTION	6
>  #define GRUB_PE32_REL_BASED_REL		7
>  #define GRUB_PE32_REL_BASED_ARM_MOV32T  7
> +#define GRUB_PE32_REL_BASED_RISCV_LOW12I 7
> +#define GRUB_PE32_REL_BASED_RISCV_LOW12S 8
>  #define GRUB_PE32_REL_BASED_IA64_IMM64	9
>  #define GRUB_PE32_REL_BASED_DIR64	10
>  #define GRUB_PE32_REL_BASED_HIGH3ADJ	11
> -- 
> 2.12.3
> 

