Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 3773EEF99EC
	for <grub-devel@archiver.kernel.org>; Sat, 14 Feb 2026 07:21:07 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vr9xJ-0001xR-Pw; Sat, 14 Feb 2026 02:20:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1vr9xI-0001xD-AK
 for grub-devel@gnu.org; Sat, 14 Feb 2026 02:20:40 -0500
Received: from mail-lj1-x22b.google.com ([2a00:1450:4864:20::22b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1vr9xG-0007me-Jf
 for grub-devel@gnu.org; Sat, 14 Feb 2026 02:20:40 -0500
Received: by mail-lj1-x22b.google.com with SMTP id
 38308e7fff4ca-38706f96202so9914671fa.3
 for <grub-devel@gnu.org>; Fri, 13 Feb 2026 23:20:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1771053636; cv=none;
 d=google.com; s=arc-20240605;
 b=f+Cdsg8Fl0qAo4cpAJUNl3LmelPd4lLxPvy8VPSzDMgQT59NBnz3V5YaXVbH2ujSLu
 7Hin712ktY/Ony2/cicqwzLNHnf/T8IqeWf7U+HgZIzfjwmL++zNw37ssPQytvZYNX0Y
 wRiWv0jFk+CnKUmcBrD1FhAyO+sY75k07VYUzecvigxDuCvXBPRMdwvVPyfyAym5AtRB
 kHnxDJb2tMc/9QhuYGU6f5m3O8YtxUk+QmaJwUCICC3MekIzKy/kb0RX+j8a57Cdig/8
 NpFLVjoe+lYtn5g5wvsY0ydG6VlLLEDHkLPCgp6jM32wVhSbMNfn+jRGmetRZ6SDZWYH
 VbGA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20240605; 
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :dkim-signature;
 bh=kjBrlIXt3dft1RAYWcU+XBiumeEiztm4j74l0/uknPs=;
 fh=pISVtopjlPdgx9oNLoJWnjmq3Pqm8YVUtkp9igxWJFA=;
 b=L3h4Mx65P+a3pHOFHgfFAoxGAlRJoxegl+lheu4E1LYr0pRlL3rn3wvtN7hP6bi30W
 hnBWBNeBbEUDB8JPVcppU1t5zifGOtAXpkJUVKN86pwpOKKXoJHhWfTKospZQTupsaUg
 OV2iGdoiUOy24nhkeXnMTRkRPO99IeAFix2NbeTu6INXlYPMAoXtVI8yUVHd7mRzplSQ
 uyeWN9mvdkvb6GnX+8fQ3AVwrO5f6I1VDscecxyY3SMh+NcTh/u7LARVTSiZ3jRa86+V
 D4y025KQHE6px+XW1DFRBBfQ/CLM1Pi/992RGd6c6pzkg7PtS7lQgVTgH6HXiPBQYuGX
 v98g==; darn=gnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1771053636; x=1771658436; darn=gnu.org;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=kjBrlIXt3dft1RAYWcU+XBiumeEiztm4j74l0/uknPs=;
 b=aAcin4PQexo3702uzyVu5UTvgSHEjXqLWMM89DlFf14W9DC+6qUxB/8f03Go4jTvJ8
 7wJDcyRECdoq9S23tcyRO3DYFxMUVJJJdIiF/KTgKmgfe18pVFWp8mD2MggAqxClpVnr
 r3nmcwYQHensAymMlJxiKHSWztez2zsQxFzEcGg1yTSYZXa7TmgwTZ+hunTTl7pH2iX8
 yig2uRbJ9OSGlLdrqoBz/sdHTIyVvZob6JsK5lx7aqokaaW5DoIDevIH3VohDoanV1T3
 dhKP/FtCSrKOQJ8pTQ0fwpdoGN+YMPQrobtoTir+EShzQ4/PSXIlc7q/PXYpfGKj0CXZ
 PkDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1771053636; x=1771658436;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=kjBrlIXt3dft1RAYWcU+XBiumeEiztm4j74l0/uknPs=;
 b=d7widu7uzWKuVpQs1I4/JNcdYaybhzp8n1tA/+uhOVDnlmY39i+NL+g3cKO9UYLjPV
 E5Mdqq7oZ9G+7NbFyK+q+Oqctdo1ylaKm83+rlll28wIZVqVPf45PD1cU37qyLWaTM04
 ZXXT0uwlL7IG3Y81G4A5o0SZB93trGnv2fry2zh1GBoSQrzV0IWuBZ+2eiM0UYdSXFux
 7j4IW/ZbXqOb4enwhzxoIz4re3ZjCpiSYn+m4DcVh/gbq991qi5xBfK+VGWmcMTjTD0U
 sIkX+RNszSMZsSf3T/Jdaz9FLafYmaqg3oKeFPRUHu1XPV+TWNFwEuXJhyP+ZSE53r0b
 /x1Q==
X-Gm-Message-State: AOJu0Yyab26ytxV9gXUcgEcm9AfgJCY2/3HQRFRKAPuJrZG1wZpRCs6P
 axksvUAYqGYQLFYbTYIb7TDWB6rPtda+w+bojfqKi56Y4nKMgDbwSR5ywlRk6eEMF0WnEdDzpvS
 Bpo9/ZzQHYN4jetEFKV/soNAw5LSfHnC7BbJv
X-Gm-Gg: AZuq6aLfUejTtyqgCf8fuqFjKzsvnEJhDtj+IqVU84StvZE6yrkY7Be6DaP2n3HHAXn
 FTULThqwiZkr4PSbjtgl58KXDG2Yr2UybWbdiW5nJMzoDcYQ0G7nm2XFYykblW3scKB9r8LTiDJ
 uTUN1r9hFsOaNbhoInbgag7zi8vPBDtMziXJJSrF5bxX4I3QKEw1FX5ntrSCLwciN0yhZmJPUbk
 J/u/tQvyCQJQj3ItMdlFVBT9p0k8rIvDJs0H8+9sY6+0UGeAVmi87qvuyTkdf14jhdwlIPSXJZi
 9O4nsa2u
X-Received: by 2002:a05:651c:110b:b0:388:f92:c8c2 with SMTP id
 38308e7fff4ca-388106c1495mr11941441fa.45.1771053635485; Fri, 13 Feb 2026
 23:20:35 -0800 (PST)
MIME-Version: 1.0
References: <cover.1771028573.git.nvinson234@gmail.com>
 <54819ca3d7dc0f5e76ea2ca5187fa431d2f8fbcf.1771028573.git.nvinson234@gmail.com>
In-Reply-To: <54819ca3d7dc0f5e76ea2ca5187fa431d2f8fbcf.1771028573.git.nvinson234@gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Sat, 14 Feb 2026 10:20:24 +0300
X-Gm-Features: AZwV_QhSpU2-ZbOj4rFmoJhNMb8pwyiPLSU9z_tr-HYbtQfLPdy4VFgJijUa_nU
Message-ID: <CAEaD8JMfj65F11tM4TfjM-RH_ZfrOQYQEBgneLpPqAqzELDNrw@mail.gmail.com>
Subject: Re: [PATCH v3 1/9] i386/pc/int.h: conditionally apply regparm attr.
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::22b;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x22b.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="===============2643844021058580592=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============2643844021058580592==
Content-Type: multipart/alternative; boundary="000000000000d243ce064ac38ed9"

--000000000000d243ce064ac38ed9
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Entire function is undefined on non-i386 and even there should only be
called on i386-pc. Please surround the entire function definition with
right ifdef rather than just the attribute.

Regards
Vladimir 'phcoder' Serbinenko

Le sam. 14 f=C3=A9vr. 2026, 04:07, Nicholas Vinson <nvinson234@gmail.com> a
=C3=A9crit :

> Modern compilers are becoming more strict and are starting to warn when
> certain attributs are ignored. The regparam attribute is such an
> attribute.
>
> Update the code so the regparam attribute is only appled when building
> against i386 targets as that is the only scenario when it is not
> ignored.
>
> Signed-off-by: Nicholas Vinson <nvinson234@gmail.com>
> ---
>  include/grub/i386/pc/int.h | 5 ++++-
>  1 file changed, 4 insertions(+), 1 deletion(-)
>
> diff --git a/include/grub/i386/pc/int.h b/include/grub/i386/pc/int.h
> index a60104001..4b569ca25 100644
> --- a/include/grub/i386/pc/int.h
> +++ b/include/grub/i386/pc/int.h
> @@ -24,7 +24,10 @@
>
>  void EXPORT_FUNC (grub_bios_interrupt) (grub_uint8_t intno,
>                                         struct grub_bios_int_registers
> *regs)
> -     __attribute__ ((regparm(3)));
> +#if defined(__i386__) && !defined(__x86_64__)
> +     __attribute__ ((regparm(3)))
> +#endif
> +;
>
>  #ifdef GRUB_MACHINE_PCBIOS
>  extern struct grub_i386_idt *EXPORT_VAR(grub_realidt);
> --
> 2.53.0
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--000000000000d243ce064ac38ed9
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div>Entire function is undefined on non-i386 and even th=
ere should only be called on i386-pc. Please surround the entire function d=
efinition with right ifdef rather than just the attribute.</div><div><br></=
div><div data-smartmail=3D"gmail_signature">Regards<br>Vladimir &#39;phcode=
r&#39; Serbinenko<br></div></div><br><div class=3D"gmail_quote gmail_quote_=
container"><div dir=3D"ltr" class=3D"gmail_attr">Le sam. 14 f=C3=A9vr. 2026=
, 04:07, Nicholas Vinson &lt;<a href=3D"mailto:nvinson234@gmail.com">nvinso=
n234@gmail.com</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gm=
ail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-le=
ft:1ex">Modern compilers are becoming more strict and are starting to warn =
when<br>
certain attributs are ignored. The regparam attribute is such an<br>
attribute.<br>
<br>
Update the code so the regparam attribute is only appled when building<br>
against i386 targets as that is the only scenario when it is not<br>
ignored.<br>
<br>
Signed-off-by: Nicholas Vinson &lt;<a href=3D"mailto:nvinson234@gmail.com" =
target=3D"_blank" rel=3D"noreferrer">nvinson234@gmail.com</a>&gt;<br>
---<br>
=C2=A0include/grub/i386/pc/int.h | 5 ++++-<br>
=C2=A01 file changed, 4 insertions(+), 1 deletion(-)<br>
<br>
diff --git a/include/grub/i386/pc/int.h b/include/grub/i386/pc/int.h<br>
index a60104001..4b569ca25 100644<br>
--- a/include/grub/i386/pc/int.h<br>
+++ b/include/grub/i386/pc/int.h<br>
@@ -24,7 +24,10 @@<br>
<br>
=C2=A0void EXPORT_FUNC (grub_bios_interrupt) (grub_uint8_t intno,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 struct g=
rub_bios_int_registers *regs)<br>
-=C2=A0 =C2=A0 =C2=A0__attribute__ ((regparm(3)));<br>
+#if defined(__i386__) &amp;&amp; !defined(__x86_64__)<br>
+=C2=A0 =C2=A0 =C2=A0__attribute__ ((regparm(3)))<br>
+#endif<br>
+;<br>
<br>
=C2=A0#ifdef GRUB_MACHINE_PCBIOS<br>
=C2=A0extern struct grub_i386_idt *EXPORT_VAR(grub_realidt);<br>
-- <br>
2.53.0<br>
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

--000000000000d243ce064ac38ed9--


--===============2643844021058580592==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============2643844021058580592==--

