Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hQYEn-0002wn-62
	for mharc-grub-devel@gnu.org; Tue, 14 May 2019 10:17:01 -0400
Received: from eggs.gnu.org ([209.51.188.92]:35282)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1hQYEk-0002qF-4D
	for grub-devel@gnu.org; Tue, 14 May 2019 10:16:59 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1hQY4u-0006CV-Ei
	for grub-devel@gnu.org; Tue, 14 May 2019 10:06:49 -0400
Received: from mail-wr1-x442.google.com ([2a00:1450:4864:20::442]:41412)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <leif.lindholm@linaro.org>)
	id 1hQY4u-0006BH-84
	for grub-devel@gnu.org; Tue, 14 May 2019 10:06:48 -0400
Received: by mail-wr1-x442.google.com with SMTP id d12so19351635wrm.8
	for <grub-devel@gnu.org>; Tue, 14 May 2019 07:06:48 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=date:from:to:cc:subject:message-id:references:mime-version
	:content-disposition:content-transfer-encoding:in-reply-to
	:user-agent; bh=cAlKAwvUE/038TpFgmgSWbah1s2jUC0h3YMvaRMefak=;
	b=AQg8XI3QbZ+JiyWA1N5XIEvXKaZVH2WQZhCAXQm3SiKbQXwAv2Rn5zNl0xrUIOmZkk
	IADaatrHlVq2Jo+VMEbE/sbpxKykYO666Deyfl6M9It0rcKRSM7hk8oya8FyLvtyml31
	VrG2jyloSVxLTSHinpfPzYIS6RZMeMnKkoCoHtGZtIdJXI5RDFYJeCTcB+fAfMKzR4fD
	MyJplu371eEvQfi4mVLWIaKnENGVEbFs/kr+eKclgdyUPdUvvFcJU0Gm6eYQUl4cVCyI
	mjJ0NGqUSzpQqTTyeYE8z71jpQNhjl4fGvVkR2H7n4R1D6bv4qyfrnvxS/TeWFx3Y/Q+
	4q7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:date:from:to:cc:subject:message-id:references
	:mime-version:content-disposition:content-transfer-encoding
	:in-reply-to:user-agent;
	bh=cAlKAwvUE/038TpFgmgSWbah1s2jUC0h3YMvaRMefak=;
	b=PpfZvH7UjAZ+hjI5eFaDcLey3cV494+F4KBaKFILR5eVbNHeYWaSi2Z+l8WcYS60UV
	fYpCYUjXkFAwAY6JJy29uHYHINu+JtNVwpBeKsAXtGP9sIE7gqFdiYT7/lo6A331XdWd
	vZu8gZ3hVktGVR3Fwtl6PM+vdUcVw8n9aGSA8fyXbpQr+D50RiHP+hAVwJODddAzbSej
	WCrpq5xLX/zs6I9V7uZtNf/zee1iCo5CL21aFIvSV66n8+33FQxeD2bjcOFSEOwfeGM4
	9ZafYYbKiHdKVDEkCFOCuupyiIvlEZRscH14P7TCmmxJ5RFD9ZZckouowxPfTrYp9n0h
	IWtQ==
X-Gm-Message-State: APjAAAWF2IXVkEe+Vy44//zDmT4b6S8bl3eITHxv8yyZQusvcmH3AtwR
	V66LKyv4TrB1oh96eMIu03rRGw==
X-Google-Smtp-Source: APXvYqxymQrqw9p2abbyrGaxVU8+Hplu2KsMTZUpfNAk2MbTZMz+er4+dy1Jv3ql7MXtfBH8MO0X3A==
X-Received: by 2002:adf:d0c3:: with SMTP id z3mr3084251wrh.277.1557842807120; 
	Tue, 14 May 2019 07:06:47 -0700 (PDT)
Received: from bivouac.eciton.net (bivouac.eciton.net.
	[2a00:1098:0:86:1000:23:0:2]) by smtp.gmail.com with ESMTPSA id
	b12sm4802920wmg.27.2019.05.14.07.06.45
	(version=TLS1_2 cipher=ECDHE-RSA-CHACHA20-POLY1305 bits=256/256);
	Tue, 14 May 2019 07:06:46 -0700 (PDT)
Date: Tue, 14 May 2019 15:06:44 +0100
From: Leif Lindholm <leif.lindholm@linaro.org>
To: Alexander Graf <agraf@csgraf.de>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH v2 7/8] travis: Add ARM thumb target to tests
Message-ID: <20190514140644.iadjsveqw2bfcjqn@bivouac.eciton.net>
References: <20190502065537.25636-1-agraf@csgraf.de>
	<20190502065537.25636-8-agraf@csgraf.de>
	<20190514100504.glgnspe26wkf3vet@bivouac.eciton.net>
	<b3ea0618-ffa4-1f1d-cd71-29c7e68848cf@csgraf.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <b3ea0618-ffa4-1f1d-cd71-29c7e68848cf@csgraf.de>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:4864:20::442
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
X-List-Received-Date: Tue, 14 May 2019 14:16:59 -0000

On Tue, May 14, 2019 at 06:32:06AM -0700, Alexander Graf wrote:
> > But, wait...
> > arm-linux-gnueabi is the softfloat (v5te) toolchain - if we want to
> > test that, fine - but we definitely need to test arm-linux-gnueabihf.
> >
> > First of all, I would expect that this toolchain will not use T32
> > (Thumb-2) instructions by default, so much of the code will end up
> > being compiled as A32 anyway.
> 
> 
> Yeah, that's why we don't need to pass in -marm I guess. But I also
> don't see an explicit hardfloat cross gcc on kernel.org?
> 
>   https://mirrors.kernel.org/pub/tools/crosstool/files/bin/x86_64/8.1.0/

Urgh.
Yeah, so the default output of that toolchain gives
  File Attributes
  Tag_CPU_name: "5T"
  Tag_CPU_arch: v5T
  Tag_ARM_ISA_use: Yes
  Tag_THUMB_ISA_use: Thumb-1

In theory, you should be OK just adding
"-mfloat-abi=hard -march=armv7-a+vfpv3-d16" to CFLAGS, since we're not
using any toolchain-provided libraries:

  Tag_CPU_name: "7-A"
  Tag_CPU_arch: v7
  Tag_CPU_arch_profile: Application
  Tag_ARM_ISA_use: Yes
  Tag_THUMB_ISA_use: Thumb-2
  Tag_FP_arch: VFPv3-D16
  Tag_ABI_PCS_wchar_t: 4
  Tag_ABI_FP_denormal: Needed
  Tag_ABI_FP_exceptions: Needed
  Tag_ABI_FP_number_model: IEEE 754
  Tag_ABI_align_needed: 8-byte
  Tag_ABI_align_preserved: 8-byte, except leaf SP
  Tag_ABI_enum_size: int
  Tag_ABI_VFP_args: VFP registers

/
    Leif

