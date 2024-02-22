Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 33AEDC54791
	for <grub-devel@archiver.kernel.org>; Thu, 22 Feb 2024 17:33:10 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rdCwM-0005xl-62; Thu, 22 Feb 2024 12:32:58 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1rdCwJ-0005xW-3z
 for grub-devel@gnu.org; Thu, 22 Feb 2024 12:32:55 -0500
Received: from mail-lj1-x234.google.com ([2a00:1450:4864:20::234])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1rdCwH-0004KJ-35
 for grub-devel@gnu.org; Thu, 22 Feb 2024 12:32:54 -0500
Received: by mail-lj1-x234.google.com with SMTP id
 38308e7fff4ca-2d269b2ff48so256881fa.3
 for <grub-devel@gnu.org>; Thu, 22 Feb 2024 09:32:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1708623170; x=1709227970; darn=gnu.org;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=G9IVIhH2VEDIkJiwgF2qeKMYPMcBYZQAcreIEJIgPXc=;
 b=H5t9uVAQQa8WD5OkJePWI2WhQw+Rw/1HZfgGBqcIrTtn03+72uUAvecmNwvgL8kAVp
 X4XdrgKMsROtb0FDvZUzQ+YXhi8AL6j5fO/BKoXkBebEhGLOYzlSMqsvaZcY7tI4jm93
 tuRWGpr55z7JVnVIRwKlqHtvh/gnlk7OyljMseebdUfeSWqOZwyCq33ewzjl9je1m7Rb
 OXf3MAtuQZRZFTBVv7/KpbwSxzsWjEivErV4y8p8HGftFm0NxmkG3+IWvpxQCFHh3U5y
 J9DSW6nHGbRwZOache7llrihd/zwSVlRh56ZaHjprg9/ZVm0oLXjxQAJaXnCMu8Wn0UH
 ZP1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1708623170; x=1709227970;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=G9IVIhH2VEDIkJiwgF2qeKMYPMcBYZQAcreIEJIgPXc=;
 b=uZPVgkddU5pYkWLguaUfnaG+0N0WecU/hd6QF1xCinTQD5e28QLixYJfHpdy5EoBEc
 Uw7XYMQoFXS3ubm7BabwbMjnIsMicIpVwEXeEnC86260ZrGgynMtgY6D3r0OQ9vajTA3
 +XO+RzUoccLYoW6RPyN8xAaXrwWXhjOijUPrL9ShKx210Trk8U5QatIrjh11eATXgPKu
 6Z5rDNHnSnVDiMVrDR6rzwFpNsjMqJD2PCGpmhQl7bRWZrESgnxjr+bzRHGl8OtfWNMp
 Lcp7KzsPayxeFw1d+vPMlIDWlbx1dznqC9FXon84KticEiVjMIfoQre0UItjnBgsVGzd
 E9Tg==
X-Gm-Message-State: AOJu0YzSAKwoY+yyUAQEO+BV8RKECDLrYvu+03ruG2AJL/qZ1a44zmh/
 ZI7CPjXosC6YJNAB7tSQFgn/5yxNao2KcXJgdKre/ZRmL9PYxfJ74c0z+uY2yr5QZomRnsH4LJS
 RZh0/uhBxB6szzY/072RIQEnAr7z6iXIwN+g=
X-Google-Smtp-Source: AGHT+IHRQC7Hw3lzTn6OIoZn46NjxK9ENmm6uA5rpz0Yo9lqeqWvMomz5CIZLmyqePy7+OPiCDtIpefW6BKA1f7hdeQ=
X-Received: by 2002:a2e:8093:0:b0:2d2:2fe9:2896 with SMTP id
 i19-20020a2e8093000000b002d22fe92896mr9177754ljg.42.1708623170066; Thu, 22
 Feb 2024 09:32:50 -0800 (PST)
MIME-Version: 1.0
References: <PH0PR11MB4902E6AB90F0AEDC7EC55BE6D74B2@PH0PR11MB4902.namprd11.prod.outlook.com>
In-Reply-To: <PH0PR11MB4902E6AB90F0AEDC7EC55BE6D74B2@PH0PR11MB4902.namprd11.prod.outlook.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Thu, 22 Feb 2024 20:32:40 +0300
Message-ID: <CAEaD8JP0QM40U32SaHLFdf+5_5uXNqw6n1VhV+tDtDNdOzPthw@mail.gmail.com>
Subject: Re: Failed to build with "-mretpoline"
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::234;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x234.google.com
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="===============8474459686273365130=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============8474459686273365130==
Content-Type: multipart/alternative; boundary="0000000000001b5bea0611fbd560"

--0000000000001b5bea0611fbd560
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hello. Why does it create duplicate global symbols? How does LD handle the
same situation?

Le ven. 9 f=C3=A9vr. 2024, 16:58, Oleksiy Obitotskyi -X (oobitots - GLOBALL=
OGIC
INC at Cisco) via Grub-devel <grub-devel@gnu.org> a =C3=A9crit :

> Hi,
>
> We are bulding grub with clang that use -mretpoline option. This leads to
> symbols __llvm_retpoline_[eax/ecx/edx, etc.] generated into binaries. And
> caused  duplicates error during moddep.lst creation.
> I'm not sure if this fix will be a bit project specific?
>
> diff --git a/grub-core/genmoddep.awk b/grub-core/genmoddep.awk
> index 2474363..f859854 100644
> --- a/grub-core/genmoddep.awk
> +++ b/grub-core/genmoddep.awk
> @@ -18,7 +18,7 @@ BEGIN {
> {
> if ($1 =3D=3D "defined") {
> - if ($3 !~ /^\.refptr\./ && $3 in symtab) {
> + if ($3 !~ /__llvm_retpoline_.*/ && $3 !~ /^\.refptr\./ && $3 in symtab)=
 {
> printf "%s in %s is duplicated in %s\n", $3, $2, symtab[$3] >"/dev/stderr=
";
> error++;
> }
>
> Regards,
> Oleksiy
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--0000000000001b5bea0611fbd560
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">Hello. Why does it create duplicate global symbols? How d=
oes LD handle the same situation?</div><br><div class=3D"gmail_quote"><div =
dir=3D"ltr" class=3D"gmail_attr">Le ven. 9 f=C3=A9vr. 2024, 16:58, Oleksiy =
Obitotskyi -X (oobitots - GLOBALLOGIC INC at Cisco) via Grub-devel &lt;<a h=
ref=3D"mailto:grub-devel@gnu.org">grub-devel@gnu.org</a>&gt; a =C3=A9crit=
=C2=A0:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8=
ex;border-left:1px #ccc solid;padding-left:1ex">




<div dir=3D"ltr">
<div style=3D"font-family:Aptos,Aptos_EmbeddedFont,Aptos_MSFontService,Cali=
bri,Helvetica,sans-serif;font-size:11pt;color:rgb(0,0,0)">
Hi,</div>
<div style=3D"font-family:Aptos,Aptos_EmbeddedFont,Aptos_MSFontService,Cali=
bri,Helvetica,sans-serif;font-size:11pt;color:rgb(0,0,0)">
<br>
</div>
<div><span style=3D"font-family:Aptos,Aptos_EmbeddedFont,Aptos_MSFontServic=
e,Calibri,Helvetica,sans-serif;font-size:11pt;color:rgb(0,0,0)">We are buld=
ing grub with clang that use -mretpoline option. This leads to symbols __ll=
vm_retpoline_[eax/ecx/edx,=C2=A0etc.]
 generated into=C2=A0binaries. And caused=C2=A0 duplicates error during mod=
dep.lst creation.</span></div>
<div><span style=3D"font-family:Aptos,Aptos_EmbeddedFont,Aptos_MSFontServic=
e,Calibri,Helvetica,sans-serif;font-size:11pt;color:rgb(0,0,0)">I&#39;m not=
 sure if this fix will be a bit project specific?</span></div>
<div><span style=3D"font-family:Aptos,Aptos_EmbeddedFont,Aptos_MSFontServic=
e,Calibri,Helvetica,sans-serif;font-size:11pt;color:rgb(0,0,0)"><br>
</span></div>
<table>
<tbody>
<tr>
<td><span style=3D"font-family:Aptos,Aptos_EmbeddedFont,Aptos_MSFontService=
,Calibri,Helvetica,sans-serif;font-size:11pt;color:rgb(0,0,0)">diff --git a=
/grub-core/genmoddep.awk b/grub-core/genmoddep.awk</span></td>
</tr>
</tbody>
</table>
<table>
<tbody>
<tr>
<td><span style=3D"font-family:Aptos,Aptos_EmbeddedFont,Aptos_MSFontService=
,Calibri,Helvetica,sans-serif;font-size:11pt;color:rgb(0,0,0)">index 247436=
3..f859854 100644</span></td>
</tr>
</tbody>
</table>
<table>
<tbody>
<tr>
<td><span style=3D"font-family:Aptos,Aptos_EmbeddedFont,Aptos_MSFontService=
,Calibri,Helvetica,sans-serif;font-size:11pt;color:rgb(0,0,0)">---=C2=A0a/g=
rub-core/genmoddep.awk</span></td>
</tr>
</tbody>
</table>
<table>
<tbody>
<tr>
<td><span style=3D"font-family:Aptos,Aptos_EmbeddedFont,Aptos_MSFontService=
,Calibri,Helvetica,sans-serif;font-size:11pt;color:rgb(0,0,0)">+++=C2=A0b/g=
rub-core/genmoddep.awk</span></td>
</tr>
</tbody>
</table>
<table>
<tbody>
<tr>
<td><span style=3D"font-family:Aptos,Aptos_EmbeddedFont,Aptos_MSFontService=
,Calibri,Helvetica,sans-serif;font-size:11pt;color:rgb(0,0,0)">@@ -18,7 +18=
,7 @@ BEGIN {</span></td>
</tr>
</tbody>
</table>
<table>
<tbody>
<tr>
<td></td>
</tr>
</tbody>
</table>
<table>
<tbody>
<tr>
<td><span style=3D"font-family:Aptos,Aptos_EmbeddedFont,Aptos_MSFontService=
,Calibri,Helvetica,sans-serif;font-size:11pt;color:rgb(0,0,0)">{</span></td=
>
</tr>
</tbody>
</table>
<table>
<tbody>
<tr>
<td><span style=3D"font-family:Aptos,Aptos_EmbeddedFont,Aptos_MSFontService=
,Calibri,Helvetica,sans-serif;font-size:11pt;color:rgb(0,0,0)">if ($1 =3D=
=3D &quot;defined&quot;) {</span></td>
</tr>
</tbody>
</table>
<table>
<tbody>
<tr>
<td><span style=3D"font-family:Aptos,Aptos_EmbeddedFont,Aptos_MSFontService=
,Calibri,Helvetica,sans-serif;font-size:11pt;color:rgb(0,0,0)">- if ($3 !~ =
/^\.refptr\./ &amp;&amp;=C2=A0$3 in=C2=A0symtab) {</span></td>
</tr>
</tbody>
</table>
<table>
<tbody>
<tr>
<td><span style=3D"font-family:Aptos,Aptos_EmbeddedFont,Aptos_MSFontService=
,Calibri,Helvetica,sans-serif;font-size:11pt;color:rgb(0,0,0)">+ if ($3 !~ =
/__llvm_retpoline_.*/ &amp;&amp;=C2=A0$3 !~ /^\.refptr\./ &amp;&amp;=C2=A0$=
3 in=C2=A0symtab) {</span></td>
</tr>
</tbody>
</table>
<table>
<tbody>
<tr>
<td><span style=3D"font-family:Aptos,Aptos_EmbeddedFont,Aptos_MSFontService=
,Calibri,Helvetica,sans-serif;font-size:11pt;color:rgb(0,0,0)">printf &quot=
;%s in %s is duplicated in %s\n&quot;,=C2=A0$3,=C2=A0$2,=C2=A0symtab[$3] &g=
t;&quot;/dev/stderr&quot;;</span></td>
</tr>
</tbody>
</table>
<table>
<tbody>
<tr>
<td><span style=3D"font-family:Aptos,Aptos_EmbeddedFont,Aptos_MSFontService=
,Calibri,Helvetica,sans-serif;font-size:11pt;color:rgb(0,0,0)">error++;</sp=
an></td>
</tr>
</tbody>
</table>
<div><span style=3D"font-family:Aptos,Aptos_EmbeddedFont,Aptos_MSFontServic=
e,Calibri,Helvetica,sans-serif;font-size:11pt;color:rgb(0,0,0)">}</span></d=
iv>
<div><span style=3D"font-family:Aptos,Aptos_EmbeddedFont,Aptos_MSFontServic=
e,Calibri,Helvetica,sans-serif;font-size:11pt;color:rgb(0,0,0)"><br>
</span></div>
<div><span style=3D"font-family:Aptos,Aptos_EmbeddedFont,Aptos_MSFontServic=
e,Calibri,Helvetica,sans-serif;font-size:11pt;color:rgb(0,0,0)">Regards,</s=
pan></div>
<div><span style=3D"font-family:Aptos,Aptos_EmbeddedFont,Aptos_MSFontServic=
e,Calibri,Helvetica,sans-serif;font-size:11pt;color:rgb(0,0,0)">Oleksiy<br>
</span></div>
</div>

_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div>

--0000000000001b5bea0611fbd560--


--===============8474459686273365130==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============8474459686273365130==--

