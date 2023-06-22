Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qCSm4-0004Vi-HL
	for mharc-grub-devel@gnu.org; Thu, 22 Jun 2023 18:27:32 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qCSm3-0004VI-2b
 for grub-devel@gnu.org; Thu, 22 Jun 2023 18:27:31 -0400
Received: from mail-wr1-x431.google.com ([2a00:1450:4864:20::431])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qCSm1-0005CN-Hi
 for grub-devel@gnu.org; Thu, 22 Jun 2023 18:27:30 -0400
Received: by mail-wr1-x431.google.com with SMTP id
 ffacd0b85a97d-311275efaf8so6217155f8f.3
 for <grub-devel@gnu.org>; Thu, 22 Jun 2023 15:27:29 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20221208; t=1687472847; x=1690064847;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=rVeSNpApsma5c294mpz6xHERkgDwMl7ZbX77O8qFd2c=;
 b=nIGn3n9lGlhSVijZbKeow4FDbfo8muk5i5CLKBlUo8aN+15u66sYErIso4S6GrWiIm
 yeYwVl+HGRXCk813CBlihA0TyCzyMs8kf0jacpSVdEv+TUT8TEkcr/VPJd2Ct5MIn78h
 MDjKKtfC5Oikg9Gq+z0JZ19Q4IxKzxVnltggIy1CX0xurMOiZA8qEnfa34f8BKNxBbR5
 7V9Bl0Lh681jSNorVRiBExETCaN83v3itYgl2eYCW7Kno2ahdW/Ipxc/KoOsTOpx52Xz
 dt2cV+fcVSFURyibgOQGTzChyZ/Dgr8rFrANi8QXoHTtdU9WOLDwRyVIKJXeMY45Z0uz
 fXrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1687472847; x=1690064847;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=rVeSNpApsma5c294mpz6xHERkgDwMl7ZbX77O8qFd2c=;
 b=FCVQA/DM6PcQEWSUHWhEcyZRfpa1nxc60d3N+lPVWEWAMbgwvxgPAYe69yH9Pk374w
 3DCYFhA9yKwr7QFiAyfKYMAt+MubAh1H81OHzQlwa99fkv+xtx6wx/Gd/0v94RYvspXi
 xct7+Bop5kmo4yCQ7NrsT111QVL8JfMcb0tCwcXrYe41uqESEYbEzdMdMeYblwhdhlEy
 IGVdA6xXgFI1oyF4AJGPFXmHpcU1r4yyYHmb+ZKwhDOwGJwu9Ru7ktPMyvt2fx0JrdLv
 BH4TLbGW7UuYH/JtpoVCpdfV70qLfOSpkb++hMPflYUlg9ssxvLTNg/kRyNXz3/NXIB9
 jOCw==
X-Gm-Message-State: AC+VfDxPKlTK7gfm1E27M33YeZXT9hQonjvZDow0WHYvq2PV19IqUnOY
 GSOWolmfXB0q7LnUaXd2fhkXi2vtgBaQmrz4rjPS6O1Uy7Y=
X-Google-Smtp-Source: ACHHUZ5T4xR/xRRd6E5NSHMHsru8if8PIyWj6dAvxteOk2Gam4yY0tA1iirdolpBE7hFAHCKS8WH7C/9KZXHg9/KXEc=
X-Received: by 2002:a5d:50d2:0:b0:311:f8a:1ca4 with SMTP id
 f18-20020a5d50d2000000b003110f8a1ca4mr14591312wrt.31.1687472846941; Thu, 22
 Jun 2023 15:27:26 -0700 (PDT)
MIME-Version: 1.0
References: <20230622220841.31123-1-daniel.kiper@oracle.com>
In-Reply-To: <20230622220841.31123-1-daniel.kiper@oracle.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 23 Jun 2023 00:27:16 +0200
Message-ID: <CAEaD8JMnafqPotn=OO4M3D2SPO4+kiPWVOvhQNySdEN0Wu8auA@mail.gmail.com>
Subject: Re: [PATCH] lib/relocator: Enforce
 GRUB_RELOCATOR_FIRMWARE_REQUESTS_QUANT divisibility by 8
To: Daniel Kiper <daniel.kiper@oracle.com>
Cc: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="0000000000009c33ec05febf6327"
Received-SPF: pass client-ip=2a00:1450:4864:20::431;
 envelope-from=phcoder@gmail.com; helo=mail-wr1-x431.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Thu, 22 Jun 2023 22:27:31 -0000

--0000000000009c33ec05febf6327
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Reviewed-by: Vladimir Serbinenko<phcoder@gmail.com>

Le ven. 23 juin 2023, 00:08, Daniel Kiper <daniel.kiper@oracle.com> a
=C3=A9crit :

> Most of leftover code blindly assumes
> GRUB_RELOCATOR_FIRMWARE_REQUESTS_QUANT
> divisibility by 8. So, enforce this at compile time.
>
> Signed-off-by: Daniel Kiper <daniel.kiper@oracle.com>
> ---
>  grub-core/lib/relocator.c | 2 ++
>  1 file changed, 2 insertions(+)
>
> diff --git a/grub-core/lib/relocator.c b/grub-core/lib/relocator.c
> index 725bca7c3..568fc0b8f 100644
> --- a/grub-core/lib/relocator.c
> +++ b/grub-core/lib/relocator.c
> @@ -478,6 +478,8 @@ malloc_in_range (struct grub_relocator *rel,
>
>  #if GRUB_RELOCATOR_HAVE_LEFTOVERS
>    {
> +    COMPILE_TIME_ASSERT (GRUB_RELOCATOR_FIRMWARE_REQUESTS_QUANT % 8 =3D=
=3D 0);
> +
>      struct grub_relocator_fw_leftover *cur;
>      for (cur =3D leftovers; cur; cur =3D cur->next)
>        {
> --
> 2.11.0
>
>

--0000000000009c33ec05febf6327
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">Reviewed-by: Vladimir Serbinenko&lt;<a href=3D"mailto:phc=
oder@gmail.com">phcoder@gmail.com</a>&gt;</div><br><div class=3D"gmail_quot=
e"><div dir=3D"ltr" class=3D"gmail_attr">Le ven. 23 juin 2023, 00:08, Danie=
l Kiper &lt;<a href=3D"mailto:daniel.kiper@oracle.com">daniel.kiper@oracle.=
com</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_quote" =
style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">Mos=
t of leftover code blindly assumes GRUB_RELOCATOR_FIRMWARE_REQUESTS_QUANT<b=
r>
divisibility by 8. So, enforce this at compile time.<br>
<br>
Signed-off-by: Daniel Kiper &lt;<a href=3D"mailto:daniel.kiper@oracle.com" =
target=3D"_blank" rel=3D"noreferrer">daniel.kiper@oracle.com</a>&gt;<br>
---<br>
=C2=A0grub-core/lib/relocator.c | 2 ++<br>
=C2=A01 file changed, 2 insertions(+)<br>
<br>
diff --git a/grub-core/lib/relocator.c b/grub-core/lib/relocator.c<br>
index 725bca7c3..568fc0b8f 100644<br>
--- a/grub-core/lib/relocator.c<br>
+++ b/grub-core/lib/relocator.c<br>
@@ -478,6 +478,8 @@ malloc_in_range (struct grub_relocator *rel,<br>
<br>
=C2=A0#if GRUB_RELOCATOR_HAVE_LEFTOVERS<br>
=C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 COMPILE_TIME_ASSERT (GRUB_RELOCATOR_FIRMWARE_REQUESTS_QUANT =
% 8 =3D=3D 0);<br>
+<br>
=C2=A0 =C2=A0 =C2=A0struct grub_relocator_fw_leftover *cur;<br>
=C2=A0 =C2=A0 =C2=A0for (cur =3D leftovers; cur; cur =3D cur-&gt;next)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
-- <br>
2.11.0<br>
<br>
</blockquote></div>

--0000000000009c33ec05febf6327--

