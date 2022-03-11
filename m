Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nSUxS-0001qX-4Y
	for mharc-grub-devel@gnu.org; Thu, 10 Mar 2022 21:24:46 -0500
Received: from eggs.gnu.org ([209.51.188.92]:42214)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1nSUxF-0001ok-US
 for grub-devel@gnu.org; Thu, 10 Mar 2022 21:24:34 -0500
Received: from [2a00:1450:4864:20::633] (port=34763
 helo=mail-ej1-x633.google.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1nSUxE-0002qY-AY
 for grub-devel@gnu.org; Thu, 10 Mar 2022 21:24:33 -0500
Received: by mail-ej1-x633.google.com with SMTP id gb39so16138883ejc.1
 for <grub-devel@gnu.org>; Thu, 10 Mar 2022 18:24:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20210112;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to
 :content-transfer-encoding;
 bh=7ZoMK1CnU1i9Jm4vaTQc0+OSi4fFt76ECP0EVfdawGU=;
 b=UpS5K6wpTtU39/UBuEqGCxTmrw8DBkkWHmA/nnCzes+Mi8iE3TSrOk48P3/oX11cLe
 GsrwWCAItGgmuqasgsJOEgM76dHGUFbEAZ8xxolsM6WfufhhbohVXqJALewFoToJHtuX
 C9vj46oYPRjnE22Aa/ARG0RSVsiSCu775CNHMzuR9MZmAX+rWmsKefLt/IdlV9+dcPi6
 17jlCPn3js38pwLKp7FeRHeWYgV6ED6+WaSe7M0XZHeUqOHF8egUE2SnG1ek6mOqtfJ9
 EaaMddaoQs4r9hCh+X2kJ6/KigGzC8ZjA9hga08QfD31tQOxc35rTvOhYtEDEGCrYmkk
 xCBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to:content-transfer-encoding;
 bh=7ZoMK1CnU1i9Jm4vaTQc0+OSi4fFt76ECP0EVfdawGU=;
 b=tRhTDUsvvIKyQsRn3IWDR2BFTBZ2GomPu6n1SFJtWSzUdWAaEn3UsoM27/0zOz/cx1
 KevCJRnm2/2QruqWD0FQCTPLm0W/viWQYlecEpfebUTFG3Aj4E2v7dM5JJnrJ2Rfxcxh
 ap7mneKx6xETEQdT4j5ZOCr9OSxOQF+o11JI64qUmbQs4Gq86PNeSzusF7ia487B1EUT
 /RiIodqbOYLn13/3ugWyUb6FmG/7v43syNvFjMCDfd9off5ZTOnOR5PWUs+fb0mPv/Ox
 qM9sAwaV0dZfL5LsyCJGrs5m6QQV9HH1ub8ylqPgUKsJjOZ/4/6RT3+k6/kL1Ab/f9Hw
 EIig==
X-Gm-Message-State: AOAM533XDeJPVBV+wahvEILXjj++vHRT7k7C9oGGMwOp+CIqFMuDPGdd
 BySz/lRl2fh5b9ROF/WzeFU4etEaGKKm8WOMUVIjA2g5LhQ=
X-Google-Smtp-Source: ABdhPJyrgR5FKRyZQvD2TpmHNf4PZ5DODQ9GJEosylcvSqm7ZfSNw8svin8UFTnUW8InsXDwHmBIwSZ3OebTjV3e8Gw=
X-Received: by 2002:a17:907:168f:b0:6da:b548:4f9f with SMTP id
 hc15-20020a170907168f00b006dab5484f9fmr6600240ejc.666.1646965468598; Thu, 10
 Mar 2022 18:24:28 -0800 (PST)
MIME-Version: 1.0
References: <20220310233600.25910-1-daniel.kiper@oracle.com>
 <20220310233600.25910-2-daniel.kiper@oracle.com>
In-Reply-To: <20220310233600.25910-2-daniel.kiper@oracle.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 11 Mar 2022 03:24:17 +0100
Message-ID: <CAEaD8JPtWdhu7n5gyhs1Rhakit-XX42r5y0Yvbu5u4=iqZ4mAA@mail.gmail.com>
Subject: Re: [PATCH 1/6] osdep/windows/platform: Disable gcc9
 -Waddress-of-packed-member
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Host-Lookup-Failed: Reverse DNS lookup failed for 2a00:1450:4864:20::633
 (failed)
Received-SPF: pass client-ip=2a00:1450:4864:20::633;
 envelope-from=phcoder@gmail.com; helo=mail-ej1-x633.google.com
X-Spam_score_int: -6
X-Spam_score: -0.7
X-Spam_bar: /
X-Spam_report: (-0.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 PDS_HP_HELO_NORDNS=0.659, RCVD_IN_DNSWL_NONE=-0.0001, RDNS_NONE=0.793,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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
X-List-Received-Date: Fri, 11 Mar 2022 02:24:36 -0000

LGTM

On Fri, Mar 11, 2022 at 12:38 AM Daniel Kiper <daniel.kiper@oracle.com> wro=
te:
>
> $ ./configure --target=3Dx86_64-w64-mingw32 --with-platform=3Defi --host=
=3Dx86_64-w64-mingw32
> $ make
>
> [...]
>
> In file included from grub-core/osdep/platform.c:4:
> grub-core/osdep/windows/platform.c: In function =E2=80=98grub_install_reg=
ister_efi=E2=80=99:
> grub-core/osdep/windows/platform.c:382:41: error: taking address of packe=
d member of =E2=80=98struct grub_efi_file_path_device_path=E2=80=99 may res=
ult in an unaligned pointer value [-Werror=3Daddress-of-packed-member]
>   382 |   path16_len =3D grub_utf8_to_utf16 (filep->path_name,
>       |                                    ~~~~~^~~~~~~~~~~
>
> Disable the -Wadress-of-packaed-member diagnostic for grub_utf8_to_utf16(=
)
> call which contains filep->path_name reference. It seems safe because the
> structure is defined according to the UEFI spec and we hope authors did n=
ot
> make any mistake... :-)
>
> This fix is similar to the fix in the commit 8e8723a6b
> (f2fs: Disable gcc9 -Waddress-of-packed-member).
>
> Signed-off-by: Daniel Kiper <daniel.kiper@oracle.com>
> ---
>  grub-core/osdep/windows/platform.c | 10 ++++++++++
>  1 file changed, 10 insertions(+)
>
> diff --git a/grub-core/osdep/windows/platform.c b/grub-core/osdep/windows=
/platform.c
> index 253f8d101..075776d50 100644
> --- a/grub-core/osdep/windows/platform.c
> +++ b/grub-core/osdep/windows/platform.c
> @@ -379,10 +379,20 @@ grub_install_register_efi (grub_device_t efidir_gru=
b_dev,
>    filep->header.type =3D GRUB_EFI_MEDIA_DEVICE_PATH_TYPE;
>    filep->header.subtype =3D GRUB_EFI_FILE_PATH_DEVICE_PATH_SUBTYPE;
>
> +#if __GNUC__ >=3D 9
> +#pragma GCC diagnostic push
> +#pragma GCC diagnostic ignored "-Waddress-of-packed-member"
> +#endif
> +
>    path16_len =3D grub_utf8_to_utf16 (filep->path_name,
>                                    path8_len * GRUB_MAX_UTF16_PER_UTF8,
>                                    (const grub_uint8_t *) efifile_path,
>                                    path8_len, 0);
> +
> +#if __GNUC__ >=3D 9
> +#pragma GCC diagnostic pop
> +#endif
> +
>    filep->path_name[path16_len] =3D 0;
>    filep->header.length =3D sizeof (*filep) + (path16_len + 1) * sizeof (=
grub_uint16_t);
>    pathptr =3D &filep->path_name[path16_len + 1];
> --
> 2.11.0
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel



--=20
Regards
Vladimir 'phcoder' Serbinenko

