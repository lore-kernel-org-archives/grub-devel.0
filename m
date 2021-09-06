Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mN8Vd-0008PX-MM
	for mharc-grub-devel@gnu.org; Mon, 06 Sep 2021 02:53:37 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:56614)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1mN8VY-0008Nc-Af
 for grub-devel@gnu.org; Mon, 06 Sep 2021 02:53:33 -0400
Received: from mail-ed1-x52a.google.com ([2a00:1450:4864:20::52a]:44583)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1mN8VV-0002YY-PN
 for grub-devel@gnu.org; Mon, 06 Sep 2021 02:53:32 -0400
Received: by mail-ed1-x52a.google.com with SMTP id n11so8093043edv.11
 for <grub-devel@gnu.org>; Sun, 05 Sep 2021 23:53:28 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20210112;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to;
 bh=KoIUwI3MNRM1yS1Ae+gAVVTupkghQpthpHjouPrfL2s=;
 b=ZaYfAVowhi8740UFBBfYsyCkUufQqoDITxclVaesP5ACtlurBsvqbhAK9Xd4iFnKG1
 a/P/OiVNy274mqdv8jw0hIWH4fi1ujndhB3WiChF6Qcnn2sDMPvKLVud4kRxFzfbDEtq
 eyWAS5Xn3eRyoztaix1NjWRZb92p4XkGMvXXkBUAEYvlvCns+0ni1jwOcmZ7YdkJEUeN
 HJOjrWE1PIShaOvg4ANsNVz9SqQWo/9Fb0dRqQSIrlMtSW1wm9H/dLw7PIHuXNEI+5nR
 kmVYuQKOLgFv7D30ddN3s/c2jZz8SkLCAKI9LhLeWrlbtY/jemKAOxiCQb6tu3p7X0Li
 ltsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to;
 bh=KoIUwI3MNRM1yS1Ae+gAVVTupkghQpthpHjouPrfL2s=;
 b=mRYP7am9cGM5AK0jZGLoF/YEQ7Bb91zrh4nJFGBGFWtKqO0EJ1t14jRlsyJHAtENo0
 cCvQuNdOuLpXovc+0IDKyEhddu3FEFBGj+cE+oTi6QbFDkpnvRedx7Xn4PAD4rve8zkW
 XqaisD7z63Z0CyJq4IN8DPgWGzUv0s5KOG1EZXJndzgK1u/LXt5tID/FTMCaY2hLlUFm
 PrSAGN0FxOLlB5su/v/Ixbq8MR7gY3E3QTzllUsBOZaCVcxoWrou7nf6vPoo8g5WPCAc
 WNc7snkN7gl8RGMQhKIOn+z/qRDiHrE/3F7oQZnDViU8KFRWtU0YoPoRy93u4iRKFsX0
 nlRg==
X-Gm-Message-State: AOAM5330fQ8enuaBq8EKBeUDmJu4JYfjcd8b6+i9gm1QhLs59zi9Vy8x
 r4PsjJhA3B/IR+jhrpM1NFkDRc57f9509q95B/ofKQcrcj0=
X-Google-Smtp-Source: ABdhPJyp/yvxThjI9dvVb/Ftb5Ct3yJGiMycSiLYhnrBVyRcWnA+HDtzzeJbu/f98HpWXsKjEfwEQQOrw9iY1L0JjOI=
X-Received: by 2002:aa7:d68b:: with SMTP id d11mr12203023edr.243.1630911206977; 
 Sun, 05 Sep 2021 23:53:26 -0700 (PDT)
MIME-Version: 1.0
References: <20210906054615.217738-1-dja@axtens.net>
 <20210906054615.217738-5-dja@axtens.net>
In-Reply-To: <20210906054615.217738-5-dja@axtens.net>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Mon, 6 Sep 2021 08:53:15 +0200
Message-ID: <CAEaD8JPst5vebtBagWG7z2iVr5unO4szp-BRFy01i6cAK+7CDQ@mail.gmail.com>
Subject: Re: [PATCH 5/5] powerpc: remove GRUB_IEEE1275_FLAG_NO_ANSI
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="00000000000026f29d05cb4e1bd9"
Received-SPF: pass client-ip=2a00:1450:4864:20::52a;
 envelope-from=phcoder@gmail.com; helo=mail-ed1-x52a.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Mon, 06 Sep 2021 06:53:33 -0000

--00000000000026f29d05cb4e1bd9
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Any reason to drop OpenHackware?

Le lun. 6 sept. 2021 =C3=A0 07:48, Daniel Axtens <dja@axtens.net> a =C3=A9c=
rit :

> Open Hack'Ware was the only user.
>
> Signed-off-by: Daniel Axtens <dja@axtens.net>
> ---
>  grub-core/term/ieee1275/console.c | 4 +---
>  include/grub/ieee1275/ieee1275.h  | 3 ---
>  2 files changed, 1 insertion(+), 6 deletions(-)
>
> diff --git a/grub-core/term/ieee1275/console.c
> b/grub-core/term/ieee1275/console.c
> index ad2574d65086..0664dfd8a3c3 100644
> --- a/grub-core/term/ieee1275/console.c
> +++ b/grub-core/term/ieee1275/console.c
> @@ -248,9 +248,7 @@ grub_console_init_lately (void)
>  {
>    const char *type;
>
> -  if (grub_ieee1275_test_flag (GRUB_IEEE1275_FLAG_NO_ANSI))
> -    type =3D "dumb";
> -  else if (grub_ieee1275_test_flag
> (GRUB_IEEE1275_FLAG_CURSORONOFF_ANSI_BROKEN))
> +  if (grub_ieee1275_test_flag
> (GRUB_IEEE1275_FLAG_CURSORONOFF_ANSI_BROKEN))
>      type =3D "ieee1275-nocursor";
>    else
>      type =3D "ieee1275";
> diff --git a/include/grub/ieee1275/ieee1275.h
> b/include/grub/ieee1275/ieee1275.h
> index 6ce347e1ce30..b24505295bca 100644
> --- a/include/grub/ieee1275/ieee1275.h
> +++ b/include/grub/ieee1275/ieee1275.h
> @@ -106,9 +106,6 @@ enum grub_ieee1275_flag
>    /* OLPC / XO firmware hangs when accessing USB devices.  */
>    GRUB_IEEE1275_FLAG_OFDISK_SDCARD_ONLY,
>
> -  /* Open Hack'Ware don't support the ANSI sequence.  */
> -  GRUB_IEEE1275_FLAG_NO_ANSI,
> -
>    /* OpenFirmware hangs on qemu if one requests any memory below 1.5
> MiB.  */
>    GRUB_IEEE1275_FLAG_NO_PRE1_5M_CLAIM,
>
> --
> 2.30.2
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--00000000000026f29d05cb4e1bd9
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">Any reason to drop OpenHackware?</div><br><div class=3D"g=
mail_quote"><div dir=3D"ltr" class=3D"gmail_attr">Le lun. 6 sept. 2021 =C3=
=A0 07:48, Daniel Axtens &lt;<a href=3D"mailto:dja@axtens.net">dja@axtens.n=
et</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_quote" s=
tyle=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">Open=
 Hack&#39;Ware was the only user.<br>
<br>
Signed-off-by: Daniel Axtens &lt;<a href=3D"mailto:dja@axtens.net" target=
=3D"_blank" rel=3D"noreferrer">dja@axtens.net</a>&gt;<br>
---<br>
=C2=A0grub-core/term/ieee1275/console.c | 4 +---<br>
=C2=A0include/grub/ieee1275/ieee1275.h=C2=A0 | 3 ---<br>
=C2=A02 files changed, 1 insertion(+), 6 deletions(-)<br>
<br>
diff --git a/grub-core/term/ieee1275/console.c b/grub-core/term/ieee1275/co=
nsole.c<br>
index ad2574d65086..0664dfd8a3c3 100644<br>
--- a/grub-core/term/ieee1275/console.c<br>
+++ b/grub-core/term/ieee1275/console.c<br>
@@ -248,9 +248,7 @@ grub_console_init_lately (void)<br>
=C2=A0{<br>
=C2=A0 =C2=A0const char *type;<br>
<br>
-=C2=A0 if (grub_ieee1275_test_flag (GRUB_IEEE1275_FLAG_NO_ANSI))<br>
-=C2=A0 =C2=A0 type =3D &quot;dumb&quot;;<br>
-=C2=A0 else if (grub_ieee1275_test_flag (GRUB_IEEE1275_FLAG_CURSORONOFF_AN=
SI_BROKEN))<br>
+=C2=A0 if (grub_ieee1275_test_flag (GRUB_IEEE1275_FLAG_CURSORONOFF_ANSI_BR=
OKEN))<br>
=C2=A0 =C2=A0 =C2=A0type =3D &quot;ieee1275-nocursor&quot;;<br>
=C2=A0 =C2=A0else<br>
=C2=A0 =C2=A0 =C2=A0type =3D &quot;ieee1275&quot;;<br>
diff --git a/include/grub/ieee1275/ieee1275.h b/include/grub/ieee1275/ieee1=
275.h<br>
index 6ce347e1ce30..b24505295bca 100644<br>
--- a/include/grub/ieee1275/ieee1275.h<br>
+++ b/include/grub/ieee1275/ieee1275.h<br>
@@ -106,9 +106,6 @@ enum grub_ieee1275_flag<br>
=C2=A0 =C2=A0/* OLPC / XO firmware hangs when accessing USB devices.=C2=A0 =
*/<br>
=C2=A0 =C2=A0GRUB_IEEE1275_FLAG_OFDISK_SDCARD_ONLY,<br>
<br>
-=C2=A0 /* Open Hack&#39;Ware don&#39;t support the ANSI sequence.=C2=A0 */=
<br>
-=C2=A0 GRUB_IEEE1275_FLAG_NO_ANSI,<br>
-<br>
=C2=A0 =C2=A0/* OpenFirmware hangs on qemu if one requests any memory below=
 1.5 MiB.=C2=A0 */<br>
=C2=A0 =C2=A0GRUB_IEEE1275_FLAG_NO_PRE1_5M_CLAIM,<br>
<br>
-- <br>
2.30.2<br>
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

--00000000000026f29d05cb4e1bd9--

