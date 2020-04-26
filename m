Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jSqHg-0002LI-FN
	for mharc-grub-devel@gnu.org; Sun, 26 Apr 2020 19:02:00 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:43482)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <xypron.glpk@gmx.de>) id 1jSqHe-0002L6-VF
 for grub-devel@gnu.org; Sun, 26 Apr 2020 19:01:59 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.90_1)
 (envelope-from <xypron.glpk@gmx.de>) id 1jSqHd-0002nE-Vw
 for grub-devel@gnu.org; Sun, 26 Apr 2020 19:01:58 -0400
Received: from mout.gmx.net ([212.227.15.18]:36071)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <xypron.glpk@gmx.de>)
 id 1jSqHd-0002mz-9D
 for grub-devel@gnu.org; Sun, 26 Apr 2020 19:01:57 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=gmx.net;
 s=badeba3b8450; t=1587942104;
 bh=MoVe+kQLlvYMDBZuD4taqBDZhM2d1bNy4tpObldP0UA=;
 h=X-UI-Sender-Class:Subject:To:Cc:References:From:Date:In-Reply-To;
 b=WHepWyaDP3lNhFmJfvSuocA3cCIBubV780jFk4DQIlNOSJfgmKGtiNfAjZaenbzK/
 +oROAzxVBGTMT1QPxcY7FweihaHfgOq9PSiPUpvsBtdlsrUsWTMEBXZ0brkWL1vGj0
 oIsTZWBKn9n0kz8AIFZRMsLp+wlcFXuK0fT9FF8w=
X-UI-Sender-Class: 01bb95c1-4bf8-414a-932a-4f6e2808ef9c
Received: from [192.168.123.51] ([84.119.33.226]) by mail.gmx.com (mrgmx004
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MYeQr-1jfqpP0H91-00Vedz; Mon, 27
 Apr 2020 01:01:44 +0200
Subject: Re: [PATCH RFC/RFT 1/3] loader: Move arm64 linux loader to common code
To: Atish Patra <atish.patra@wdc.com>, grub-devel@gnu.org
Cc: Ard Biesheuvel <ardb@kernel.org>,
 David Abdurachmanov <david.abdurachmanov@sifive.com>, leif@nuviainc.com,
 Alexander Graf <agraf@csgraf.de>, Daniel Kiper <dkiper@net-space.pl>,
 Chester Lin <clin@suse.com>
References: <20200426194007.382925-1-atish.patra@wdc.com>
 <20200426194007.382925-2-atish.patra@wdc.com>
From: Heinrich Schuchardt <xypron.glpk@gmx.de>
Autocrypt: addr=xypron.glpk@gmx.de; prefer-encrypt=mutual; keydata=
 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 Eg==
Message-ID: <4ec20579-6113-7264-3dff-6823a0915161@gmx.de>
Date: Mon, 27 Apr 2020 01:01:42 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:68.0) Gecko/20100101
 Thunderbird/68.7.0
MIME-Version: 1.0
In-Reply-To: <20200426194007.382925-2-atish.patra@wdc.com>
Content-Type: text/plain; charset=utf-8
Content-Language: en-US
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:742vOxRP0BwsrzwLlAZPmGCQjFtJm2sJiuI/9IQXZa9F8Pcd9Zb
 snDYy+fwaaKi7/1hqven08XIV4lha/87PGJTdoFq+B5AS0y9PXSySWwfbd1Zpq8gGXQppOl
 jWTT+7trqm1i8P7h7FP8mJXUcW9C6aoki89p6fsjFxphQm+CbPf7JCb9IWHt5E5c0DoXGyh
 7mFOLd5M1Xkp9HOYNBbDg==
X-UI-Out-Filterresults: notjunk:1;V03:K0:CCseqo/nQFc=:lTfpVujY9HNJ/04kkwfvgP
 riHhDYZHJ/+ahfHwkgczFm2BarmhEqxET/3Hfn4XGVo5ymqLDXEaixxWvPiusyZsvPw/1Ere9
 s25cikND9sZsJLg8oW1Y9oamp8zmhnq8mlQsnt5vDousnZ8F1aWWUdvteo5dzTCbBVCJ77d/R
 pg0U+zboOyRWo0qmG0xIZQy7VXyW8z8OdOU5pzZcyanLKrvJ8U0UtwB2LCIuCEZo/nVJC+AKV
 9arvn1YoUeA5DYXD/jxXrPXb8pwnzACVCsvR5Sfg8kRp4MS9bf+SPFSufli1mLk/u/fZLaBqY
 Mi6L0kaOQ6CXyqe60KFSisCrxOlQCRAIHgsVgyrh94+6M2/tGh1sHS09tTQSPIT7sDtpyqtre
 yNHfJXOC2qbz15Afc7HXmI7jbuzVce0CDz88sDciZ8EjAaJuUXopsZ+d1V+Bh/tcaD6f5LNXu
 FNkPkrtnFiaMl7mtOlHp42EwHzccHDusHvegT4CuHF/4bi5lpNrZgMjgCFC1eyxA2m2av+NA9
 rul9YGbCS73t/gLuVIoicrBU7TV0L3HEO1t2F9+QvHp+KGWDj9XCTK/qVgvJILC8m4AGfkT8I
 dVi9CGXNFNolmtAMNO29JEFl/Ukqnj+cV9YN31VxZeA8bUtzN7h2k12ciGmTZLSFF/cj4hoaL
 quBODKKyA9ORRDtnpLx+upeSY1+WC4Obynzp0mnifbRt+nlY/qLkkwGoazEFJbTox6XuF8BQp
 WoaxBJQ+4ePgdSl+XZ9s0YDGYYNHnvRv/7qeY4Rd8Hs6vCBeP2SWihfjgQX3qp/QPtJTKRHJd
 ZXmsYDuZPf1Qcvew/Yf1G2XUAsMOz8FwOvTlR668hWIhBzkkJ+IIdt7au5e4fLqcPf6kcWm7f
 cXxvwHlNXmBYQEDADzHL5/uebShRUXvL9lwdgNRler0ch/WyO/Smg8cHkjFSyI07iN4HnZgH/
 tuxl6J4kSqj54cqTL3bhqiAqH4iJvsE5inEMDXcW2MKghSiehbgyF2trkAsFoOIDVix6jV+zA
 /3WbdyDATP6eqNJ8h3swc9L3krAF2G6U+vHoMhMEYhvPnkFZ8/1BUTxra3zDS/GCXWbP+w/WZ
 EtB6T+KcqFRWnSSz7ITmzJTJ0wHtPnZSRw/XWLEVI320li4tIzNvbuoGhst9mhzsOMEfwj8nv
 GojpkuzAhEXUunst3WwXm5g3p6gkxfL2y4AH1GWuOeGgK4twrAfPUv3mFmIdt1hFlLcDsjgjh
 7yxdE6pBxHB1tkhnz
Received-SPF: pass client-ip=212.227.15.18; envelope-from=xypron.glpk@gmx.de;
 helo=mout.gmx.net
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/04/26 19:01:54
X-ACL-Warn: Detected OS   = Linux 2.2.x-3.x [generic]
X-Received-From: 212.227.15.18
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
X-List-Received-Date: Sun, 26 Apr 2020 23:01:59 -0000

On 4/26/20 9:40 PM, Atish Patra wrote:
> ARM64 linux loader code is written in such a way that it can be reused
> across different architectures without much change. Move it to common
> code so that RISC-V doesn't have to define a separate loader.
>
> Signed-off-by: Atish Patra <atish.patra@wdc.com>

Tested on Odroid-C2 (ARMv8) using GRUB master c543d678105037a plus this
patch series booting from U-Boot via GRUB to Debian Bullseye successfully.

Tested-by: Heinrich Schuchardt <xypron.glpk@gmx.de>

> ---
>  grub-core/Makefile.core.def             | 4 ++--
>  grub-core/loader/{arm64 =3D> efi}/linux.c | 2 +-
>  include/grub/arm/linux.h                | 2 +-
>  include/grub/arm64/linux.h              | 2 +-
>  4 files changed, 5 insertions(+), 5 deletions(-)
>  rename grub-core/loader/{arm64 =3D> efi}/linux.c (99%)
>
> diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def
> index 48b82e76322f..57bb70d73764 100644
> --- a/grub-core/Makefile.core.def
> +++ b/grub-core/Makefile.core.def
> @@ -1813,9 +1813,9 @@ module =3D {
>    sparc64_ieee1275 =3D loader/sparc64/ieee1275/linux.c;
>    ia64_efi =3D loader/ia64/efi/linux.c;
>    arm_coreboot =3D loader/arm/linux.c;
> -  arm_efi =3D loader/arm64/linux.c;
> +  arm_efi =3D loader/efi/linux.c;
>    arm_uboot =3D loader/arm/linux.c;
> -  arm64 =3D loader/arm64/linux.c;
> +  arm64 =3D loader/efi/linux.c;
>    riscv32 =3D loader/riscv/linux.c;
>    riscv64 =3D loader/riscv/linux.c;
>    common =3D loader/linux.c;
> diff --git a/grub-core/loader/arm64/linux.c b/grub-core/loader/efi/linux=
.c
> similarity index 99%
> rename from grub-core/loader/arm64/linux.c
> rename to grub-core/loader/efi/linux.c
> index ef3e9f9444ca..8c7a4963f023 100644
> --- a/grub-core/loader/arm64/linux.c
> +++ b/grub-core/loader/efi/linux.c
> @@ -51,7 +51,7 @@ static grub_addr_t initrd_end;
>  grub_err_t
>  grub_arch_efi_linux_check_image (struct linux_arch_kernel_header * lh)
>  {
> -  if (lh->magic !=3D GRUB_LINUX_ARMXX_MAGIC_SIGNATURE)
> +  if (lh->magic !=3D GRUB_LINUX_ARCH_MAGIC_SIGNATURE)
>      return grub_error(GRUB_ERR_BAD_OS, "invalid magic number");
>
>    if ((lh->code0 & 0xffff) !=3D GRUB_PE32_MAGIC)
> diff --git a/include/grub/arm/linux.h b/include/grub/arm/linux.h
> index 2e98a6689696..c924d15446af 100644
> --- a/include/grub/arm/linux.h
> +++ b/include/grub/arm/linux.h
> @@ -35,7 +35,7 @@ struct linux_arm_kernel_header {
>  };
>
>  #if defined(__arm__)
> -# define GRUB_LINUX_ARMXX_MAGIC_SIGNATURE GRUB_LINUX_ARM_MAGIC_SIGNATUR=
E
> +# define GRUB_LINUX_ARCH_MAGIC_SIGNATURE GRUB_LINUX_ARM_MAGIC_SIGNATURE
>  # define linux_arch_kernel_header linux_arm_kernel_header
>  #endif
>
> diff --git a/include/grub/arm64/linux.h b/include/grub/arm64/linux.h
> index 4269adc6dae5..96aa3bae01ee 100644
> --- a/include/grub/arm64/linux.h
> +++ b/include/grub/arm64/linux.h
> @@ -37,7 +37,7 @@ struct linux_arm64_kernel_header
>  };
>
>  #if defined(__aarch64__)
> -# define GRUB_LINUX_ARMXX_MAGIC_SIGNATURE GRUB_LINUX_ARM64_MAGIC_SIGNAT=
URE
> +# define GRUB_LINUX_ARCH_MAGIC_SIGNATURE GRUB_LINUX_ARM64_MAGIC_SIGNATU=
RE
>  # define linux_arch_kernel_header linux_arm64_kernel_header
>  #endif
>
>


