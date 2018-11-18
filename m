Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gOLaj-00044v-Kj
	for mharc-grub-devel@gnu.org; Sun, 18 Nov 2018 06:50:19 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:53530)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bmeng.cn@gmail.com>) id 1gOLad-0003rr-PX
	for grub-devel@gnu.org; Sun, 18 Nov 2018 06:50:14 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <bmeng.cn@gmail.com>) id 1gOLS7-0002bN-Mm
	for grub-devel@gnu.org; Sun, 18 Nov 2018 06:41:24 -0500
Received: from mail-ed1-x543.google.com ([2a00:1450:4864:20::543]:45829)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <bmeng.cn@gmail.com>) id 1gOLS7-0002OV-GW
	for grub-devel@gnu.org; Sun, 18 Nov 2018 06:41:23 -0500
Received: by mail-ed1-x543.google.com with SMTP id d39so19789191edb.12
	for <grub-devel@gnu.org>; Sun, 18 Nov 2018 03:41:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc; bh=hRP9DSfWg1zOwLiZ/jibQBIAbC939NLtLUwuKul7YS4=;
	b=D5/7B3ccJRkgAY2hoJD+bbarhjhHPJUo39f34GOuSbtL1RuoW2nV0BLTR59vbbHbGb
	GkFd2/5U++VGBGQyX00yCc7YEn4DQcPouiVO/JRtxhUl/deg+Q2B1R8DrSt2vNBZKIbY
	DSuYkOnkiYqaiUXFm2EynAqNsh7aUhHlx50UZ3mFUW95hV5FO8OKm+wuq8cxNvR8GHMe
	oqRbdrIj15+WZ50gnHImz3d3HMd/J6PYvRfLOxH14FSb7+l3eN+sE2Gh+An4/7X1Jk1v
	qOi8pp4Y5JmXzePo2+ddWRJMTOIAR2/GuNpLh3rFDwYvWimbwoJLHHO9emIu4uA1sLdg
	xz/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc;
	bh=hRP9DSfWg1zOwLiZ/jibQBIAbC939NLtLUwuKul7YS4=;
	b=N7n0byHrVLYKRDcBISumwG2dtnyYnw8f48/765NIpBzvj2JKB0MR9I1L48qa28JdLa
	6BBZORsXDOVgnFhnCCRTl2MGR7YwomkuVC6CDvTU1wXEXzj2rtZaCzh3KIdV2shbI9E9
	UeIO8qrCulBm6ix/vedPRM7l2Oh0SzQyDh+8p8V4aEmnMpT9BMIouRJFAj1MOfqjzkqR
	tdsUi6OgKcbU4PrWVBNYGSinKd/h9SiSSTEbQXqD9w96LlK4Xw4PyEEHj1PyA2PA32Hk
	1z2+no/TTvUU1Cwa5UptpOYJb5+lKnX+V0IsHTCAjuc18A8sq54lWqhG4oD39QVcfesB
	tKyg==
X-Gm-Message-State: AGRZ1gLBSq6K1n6gGm8r0aCGiWKRVN3Hek75cITc6KixX4ITKh19VhZa
	Ej6R2klpTV+M2sA+FoVedLD8rSVuXCQp4Fs+1w0=
X-Google-Smtp-Source: AJdET5f9ohSFsc8i7GMcNFuF/6t7MS+9Zf7bMly/oRv/UMVP9mt2y9L8RYj7ENBiT/BbB/1fhYCePkX/FHgSzKgYc2s=
X-Received: by 2002:a17:906:35d9:: with SMTP id
	p25-v6mr7857197ejb.40.1542541281643; 
	Sun, 18 Nov 2018 03:41:21 -0800 (PST)
MIME-Version: 1.0
References: <20181114172739.51640-1-agraf@suse.de>
	<20181114172739.51640-3-agraf@suse.de>
In-Reply-To: <20181114172739.51640-3-agraf@suse.de>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Sun, 18 Nov 2018 19:41:10 +0800
Message-ID: <CAEUhbmUPYuGs7hMNk+9bwCqEXQ=tQoThJ+2sC3qX9OxR_TCOhA@mail.gmail.com>
Subject: Re: [PATCH v3 02/10] PE: Add RISC-V definitions
To: Alexander Graf <agraf@suse.de>
Cc: grub-devel@gnu.org, Leif Lindholm <leif.lindholm@linaro.org>,
	pjones@redhat.com, paul.walmsley@sifive.com,
	David Abdurachmanov <david.abdurachmanov@gmail.com>, 
	atish.patra@wdc.com, schwab@suse.de, mchang@suse.com, 
	Alistair.Francis@wdc.com, Lukas Auer <lukas.auer@aisec.fraunhofer.de>, 
	greentime@andestech.com, rickchen36@gmail.com
Content-Type: text/plain; charset="UTF-8"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:4864:20::543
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
X-List-Received-Date: Sun, 18 Nov 2018 11:50:14 -0000

On Thu, Nov 15, 2018 at 1:27 AM Alexander Graf <agraf@suse.de> wrote:
>
> The PE format defines magic numbers as well as relocation identifiers for
> RISC-V. Add them to our include file, so we can make use of them.
>
> Signed-off-by: Alexander Graf <agraf@suse.de>
> Reviewed-by: Leif Lindholm <leif.lindholm@linaro.org>
> Reviewed-by: Alistair Francis <alistair.francis@wdc.com>
> ---
>  include/grub/efi/pe32.h | 5 +++++
>  1 file changed, 5 insertions(+)
>

Reviewed-by: Bin Meng <bmeng.cn@gmail.com>
Tested-by: Bin Meng <bmeng.cn@gmail.com>

