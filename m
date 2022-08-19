Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oP6N0-0006cZ-8j
	for mharc-grub-devel@gnu.org; Fri, 19 Aug 2022 14:05:22 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:43990)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1oP6My-0006aL-IZ
 for grub-devel@gnu.org; Fri, 19 Aug 2022 14:05:20 -0400
Received: from mail-ed1-x533.google.com ([2a00:1450:4864:20::533]:43967)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1oP6Ms-00033Y-Nc
 for grub-devel@gnu.org; Fri, 19 Aug 2022 14:05:20 -0400
Received: by mail-ed1-x533.google.com with SMTP id o22so6560765edc.10
 for <grub-devel@gnu.org>; Fri, 19 Aug 2022 11:05:14 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20210112;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc; bh=H6u/yp+ekJ+s2ku+OUBTWZrcrBm0kffGoWmXF1QJy/M=;
 b=n0SOkU+ybE0xRBalM5YInmMRc5hkBl7kuKzgBiEyWqKKKNiz001unAMhG4Cmbcu2Qh
 yLYmeSECMmXxhVKZIgCVUluwIrjzf3nGEXVgU49U2FMSy+SQBJmGtVjE8DmcqtbbDGlA
 2hwzxptvOxaejsKmK1rAIu02BFW0So9giqsJLYvXZ6qGUW2FriM7DWa7+Ja9pqUaFxMN
 9Pw6w5qOen8u/YyLV3GAsuJTHLED0OvXqr3iiivRgt8/phaUDxNZXkWJcGokhA9c1dta
 Q8mCUxGfcZEig+c3cWeL3BbAnRYVSHc4cOffCUu3tjIsNJp0oUC1bkxjg47wahYAArw4
 vO4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc;
 bh=H6u/yp+ekJ+s2ku+OUBTWZrcrBm0kffGoWmXF1QJy/M=;
 b=moB8D8NFpJPjkAJN7dBvuUGSLCCkFdDc8oFjA9xe8CnU8xpT4NX3fpuaSt7CZSNZZh
 p402CEBKfVgh9T2zS1Qwg2/fhzVAW/YGjrIwAaSjsR08aj/eeSfsfINusDWaLD6n5b0s
 Lmyf35cRCc++y53S1d7IGPHsTf1yrst+sbKFDn8kMIzUdOdd63bE1yzq8rkTT9XwdgB8
 aLCT8X4CAAkQwwRr1DDF0txK2xz2FY8aAd2VW+rBZBXk/QxsHwXZtp5ZCIzsZ102xsNY
 eOwZ8rF/7aj4nXlUHPElfQOFqEDOLXWE3FjPB/kKqH3qfe+f5Zy+90e1HPLmhmlfT5o6
 0JWg==
X-Gm-Message-State: ACgBeo0E1gEmQz4xBoM8kyb0iZdL0fYX2ccBvCoYfroFstJqlN3/h1wG
 lXNPgHf/5H+rGFrIh9ot4LE8m8FXWDO6b+Ccq79h92rL4VmDqA==
X-Google-Smtp-Source: AA6agR4cYy7pokM/RVKMUx1V3OIluVWb2RWcgw9KPOBHYoIN3offp5oF4DjFss3AAqnpogEiLhY4mk/rXrgCuWYKBac=
X-Received: by 2002:a05:6402:518b:b0:43e:70be:97cd with SMTP id
 q11-20020a056402518b00b0043e70be97cdmr7092859edd.388.1660932312636; Fri, 19
 Aug 2022 11:05:12 -0700 (PDT)
MIME-Version: 1.0
References: <20220818145135.2208251-1-ardb@kernel.org>
 <20220818145135.2208251-3-ardb@kernel.org>
In-Reply-To: <20220818145135.2208251-3-ardb@kernel.org>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 19 Aug 2022 20:05:03 +0200
Message-ID: <CAEaD8JN=aT1ihBbb6cQsgC=ph34Nye-AcE93CK624PqN5PfXAg@mail.gmail.com>
Subject: Re: [PATCH v3 2/8] efi: move MS-DOS stub out of generic PE header
 definition
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="0000000000007da1f205e69bf022"
Received-SPF: pass client-ip=2a00:1450:4864:20::533;
 envelope-from=phcoder@gmail.com; helo=mail-ed1-x533.google.com
X-Spam_score_int: -16
X-Spam_score: -1.7
X-Spam_bar: -
X-Spam_report: (-1.7 / 5.0 requ) BAYES_00=-1.9, DKIM_INVALID=0.1,
 DKIM_SIGNED=0.1, FREEMAIL_FROM=0.001, HTML_MESSAGE=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=no autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 19 Aug 2022 18:05:20 -0000

--0000000000007da1f205e69bf022
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Looks good to me

Le jeu. 18 ao=C3=BBt 2022, 16:54, Ard Biesheuvel <ardb@kernel.org> a =C3=A9=
crit :

> The PE/COFF spec permits the COFF signature and file header to appear
> anywhere in the file, and the actual offset is recorded in 4 byte
> little endian field at offset 0x3c of the image.
>
> When GRUB is emitted as a PE/COFF binary, we reuse the 128 byte MS-DOS
> stub (even for non-x86 architectures), putting the COFF signature and
> file header at offset 0x80. However, other PE/COFF images may use
> different values, and non-x86 Linux kernels use an offset of 0x40
> instead.
>
> So let's get rid of the grub_pe32_header struct from pe32.h, given that
> it does not represent anything defined by the PE/COFF spec. Instead,
> use the GRUB_PE32_MSDOS_STUB_SIZE macro explicitly to reference the
> COFF header in the only place in the code where we rely on this.
>
> The remaining fields are moved into a struct grub_coff_image_header,
> which we will use later to access COFF header fields of arbitrary
> images (and which may therefore appear at different offsets)
>
> Signed-off-by: Ard Biesheuvel <ardb@kernel.org>
> ---
>  grub-core/kern/efi/efi.c | 5 +++--
>  include/grub/efi/pe32.h  | 5 +----
>  2 files changed, 4 insertions(+), 6 deletions(-)
>
> diff --git a/grub-core/kern/efi/efi.c b/grub-core/kern/efi/efi.c
> index e8a976a22f15..8bef81663853 100644
> --- a/grub-core/kern/efi/efi.c
> +++ b/grub-core/kern/efi/efi.c
> @@ -302,7 +302,7 @@ grub_addr_t
>  grub_efi_modules_addr (void)
>  {
>    grub_efi_loaded_image_t *image;
> -  struct grub_pe32_header *header;
> +  struct grub_coff_image_header *header;
>    struct grub_pe32_coff_header *coff_header;
>    struct grub_pe32_section_table *sections;
>    struct grub_pe32_section_table *section;
> @@ -313,7 +313,8 @@ grub_efi_modules_addr (void)
>    if (! image)
>      return 0;
>
> -  header =3D image->image_base;
> +  header =3D (struct grub_coff_image_header *) ((char *) image->image_ba=
se
> +                                             + GRUB_PE32_MSDOS_STUB_SIZE=
);
>    coff_header =3D &(header->coff_header);
>    sections
>      =3D (struct grub_pe32_section_table *) ((char *) coff_header
> diff --git a/include/grub/efi/pe32.h b/include/grub/efi/pe32.h
> index 0ed8781f0376..a2da4b318c85 100644
> --- a/include/grub/efi/pe32.h
> +++ b/include/grub/efi/pe32.h
> @@ -254,11 +254,8 @@ struct grub_pe32_section_table
>
>  #define GRUB_PE32_SIGNATURE_SIZE 4
>
> -struct grub_pe32_header
> +struct grub_coff_image_header
>  {
> -  /* This should be filled in with GRUB_PE32_MSDOS_STUB.  */
> -  grub_uint8_t msdos_stub[GRUB_PE32_MSDOS_STUB_SIZE];
> -
>    /* This is always PE\0\0.  */
>    char signature[GRUB_PE32_SIGNATURE_SIZE];
>
> --
> 2.35.1
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--0000000000007da1f205e69bf022
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">Looks good to me</div><br><div class=3D"gmail_quote"><div=
 dir=3D"ltr" class=3D"gmail_attr">Le jeu. 18 ao=C3=BBt 2022, 16:54, Ard Bie=
sheuvel &lt;<a href=3D"mailto:ardb@kernel.org">ardb@kernel.org</a>&gt; a =
=C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_quote" style=3D"margi=
n:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">The PE/COFF spec =
permits the COFF signature and file header to appear<br>
anywhere in the file, and the actual offset is recorded in 4 byte<br>
little endian field at offset 0x3c of the image.<br>
<br>
When GRUB is emitted as a PE/COFF binary, we reuse the 128 byte MS-DOS<br>
stub (even for non-x86 architectures), putting the COFF signature and<br>
file header at offset 0x80. However, other PE/COFF images may use<br>
different values, and non-x86 Linux kernels use an offset of 0x40<br>
instead.<br>
<br>
So let&#39;s get rid of the grub_pe32_header struct from pe32.h, given that=
<br>
it does not represent anything defined by the PE/COFF spec. Instead,<br>
use the GRUB_PE32_MSDOS_STUB_SIZE macro explicitly to reference the<br>
COFF header in the only place in the code where we rely on this.<br>
<br>
The remaining fields are moved into a struct grub_coff_image_header,<br>
which we will use later to access COFF header fields of arbitrary<br>
images (and which may therefore appear at different offsets)<br>
<br>
Signed-off-by: Ard Biesheuvel &lt;<a href=3D"mailto:ardb@kernel.org" target=
=3D"_blank" rel=3D"noreferrer">ardb@kernel.org</a>&gt;<br>
---<br>
=C2=A0grub-core/kern/efi/efi.c | 5 +++--<br>
=C2=A0include/grub/efi/pe32.h=C2=A0 | 5 +----<br>
=C2=A02 files changed, 4 insertions(+), 6 deletions(-)<br>
<br>
diff --git a/grub-core/kern/efi/efi.c b/grub-core/kern/efi/efi.c<br>
index e8a976a22f15..8bef81663853 100644<br>
--- a/grub-core/kern/efi/efi.c<br>
+++ b/grub-core/kern/efi/efi.c<br>
@@ -302,7 +302,7 @@ grub_addr_t<br>
=C2=A0grub_efi_modules_addr (void)<br>
=C2=A0{<br>
=C2=A0 =C2=A0grub_efi_loaded_image_t *image;<br>
-=C2=A0 struct grub_pe32_header *header;<br>
+=C2=A0 struct grub_coff_image_header *header;<br>
=C2=A0 =C2=A0struct grub_pe32_coff_header *coff_header;<br>
=C2=A0 =C2=A0struct grub_pe32_section_table *sections;<br>
=C2=A0 =C2=A0struct grub_pe32_section_table *section;<br>
@@ -313,7 +313,8 @@ grub_efi_modules_addr (void)<br>
=C2=A0 =C2=A0if (! image)<br>
=C2=A0 =C2=A0 =C2=A0return 0;<br>
<br>
-=C2=A0 header =3D image-&gt;image_base;<br>
+=C2=A0 header =3D (struct grub_coff_image_header *) ((char *) image-&gt;im=
age_base<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0+ GRUB_PE32_MSDOS_STUB_SIZE);<br>
=C2=A0 =C2=A0coff_header =3D &amp;(header-&gt;coff_header);<br>
=C2=A0 =C2=A0sections<br>
=C2=A0 =C2=A0 =C2=A0=3D (struct grub_pe32_section_table *) ((char *) coff_h=
eader<br>
diff --git a/include/grub/efi/pe32.h b/include/grub/efi/pe32.h<br>
index 0ed8781f0376..a2da4b318c85 100644<br>
--- a/include/grub/efi/pe32.h<br>
+++ b/include/grub/efi/pe32.h<br>
@@ -254,11 +254,8 @@ struct grub_pe32_section_table<br>
<br>
=C2=A0#define GRUB_PE32_SIGNATURE_SIZE 4<br>
<br>
-struct grub_pe32_header<br>
+struct grub_coff_image_header<br>
=C2=A0{<br>
-=C2=A0 /* This should be filled in with GRUB_PE32_MSDOS_STUB.=C2=A0 */<br>
-=C2=A0 grub_uint8_t msdos_stub[GRUB_PE32_MSDOS_STUB_SIZE];<br>
-<br>
=C2=A0 =C2=A0/* This is always PE\0\0.=C2=A0 */<br>
=C2=A0 =C2=A0char signature[GRUB_PE32_SIGNATURE_SIZE];<br>
<br>
-- <br>
2.35.1<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div>

--0000000000007da1f205e69bf022--

