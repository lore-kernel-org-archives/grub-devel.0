Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B9B10C36010
	for <grub-devel@archiver.kernel.org>; Fri,  4 Apr 2025 13:48:00 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u0hOj-0004pM-CN; Fri, 04 Apr 2025 09:47:53 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1u0hOg-0004oq-0k
 for grub-devel@gnu.org; Fri, 04 Apr 2025 09:47:50 -0400
Received: from mail-lj1-x231.google.com ([2a00:1450:4864:20::231])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1u0hOd-0002UR-Uy
 for grub-devel@gnu.org; Fri, 04 Apr 2025 09:47:49 -0400
Received: by mail-lj1-x231.google.com with SMTP id
 38308e7fff4ca-30bf1d48843so17659301fa.2
 for <grub-devel@gnu.org>; Fri, 04 Apr 2025 06:47:47 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1743774464; x=1744379264; darn=gnu.org;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=DowYN9iFdXjGPNtymlQLwkzWK2gFimyEjBragJLYp94=;
 b=nZYZNgnwSMuVDX8fuxrMeEqiKkIhUI3m30XDWHKn6ceWJQlQp7YefxwIfA5hQLQyJD
 vGeR3dkdc5A1Xu3fGK7xlVytxmh+pp6rN0Ub6YEzmR8Oy6by8zz7O1ezmmVcuZLI23Ek
 mubbBvmbiKRnpqbmFya0RTNugNF/6BE5CZDJpqqRwg2xZhVYSp8AvNWQJAxZ9YCXv5Gl
 H4M1xnc83ulX5LSg81LkzHy2huJYOCFqkJQ83y36Ssj/BsA4GGfh6ds4JPOhGVpRnSt9
 eyw/qu5aCFhQDsu7+Fg72OWpaBjgrCr863zbtzq7JKmy79/UIiYUbeyqDfPK0DQ2TUXK
 zwHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1743774464; x=1744379264;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=DowYN9iFdXjGPNtymlQLwkzWK2gFimyEjBragJLYp94=;
 b=iP6xOpane97NKI7rEGqPXUpbCpkIAWMEDtPwMkOs2dce803XwLJFoUKcX2NBB+bY3i
 oEgHYamk6qJ4WcP9/PeBUijUbLXoWN/z0dCJCclMQ3kpg85+JcM2vZUcIkY0sUJpZJqB
 es+xtZOv/pMh3PWirEyDOD7dtxnpUZuiSc5PAUfke9N36GSkAlSSKPSGCS1QttQVQKA3
 YL+whDXu/HUoW4EMPjWfET1PmH3Y1UznuDAj3CT6y7+JwpclCHuj9kJNl+SQsHmJCvdK
 N42VvQHS7V4Uv6pe8xWXf8iTKQR1NsVxkMhCqj78yhHA/xiTpS3boWRaJ/oTADXsiNAA
 2wug==
X-Gm-Message-State: AOJu0YxMg0kDKIb2IpWBEyW1COeOuZAUk1xsKOn2g+Uos4ghCTdxd7e+
 tQYdzQ2xrly5dJSXeAC6kAaETRXU06iRa7eeYN6g+vLpWV8zGbbNPrq1zqx3WVsfw82EZb2H3g/
 8gERBuWoCJ4JbQz/PCdNF2IRLbybPYw==
X-Gm-Gg: ASbGncscAeL1MtWlTf8QG6pfwtWV/89NAewYlPuKLOI5FKLK+Z7cnl/u/ZVEUXr34bM
 YB4hpErEOKIoY9yVuWg9H6WQSegXEncIiPdr502fo1JhVM7OcExxhdCsSDBHDFHztYxwoReoqo5
 DLN3lF/CzL4wZH7Mlcrt3Gd/wtJAME
X-Google-Smtp-Source: AGHT+IGjCqcPBT3d+DEDLKF4qfqW9231cLSL7+24Emd3qtRYXGUbMBktemAIIo0mEh98FLR+zc4Z03+LJ511AMvt5Q4=
X-Received: by 2002:a05:651c:158b:b0:30b:f775:bae0 with SMTP id
 38308e7fff4ca-30f0c086c20mr9883201fa.36.1743774462989; Fri, 04 Apr 2025
 06:47:42 -0700 (PDT)
MIME-Version: 1.0
References: <CADnyKV-9PHiqssfLDSZwTxHdxt-hL-aGRuCS71=SsR9yTgYT-A@mail.gmail.com>
In-Reply-To: <CADnyKV-9PHiqssfLDSZwTxHdxt-hL-aGRuCS71=SsR9yTgYT-A@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 4 Apr 2025 16:47:34 +0300
X-Gm-Features: ATxdqUEEJbv0g5WGcPalqVT7F8pSq2va89sa7_Dle9LvXOZWP4Ecj1LHbYugxYE
Message-ID: <CAEaD8JNYe-LK=uzQxWhv=6fQU9FtLfZgtGjh9pVborpWwnV78g@mail.gmail.com>
Subject: Re: [PATCH] kern/x86_64/efi/startup: Suggestion in the startup code
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::231;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x231.google.com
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
Content-Type: multipart/mixed; boundary="===============2805492925836738149=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============2805492925836738149==
Content-Type: multipart/alternative; boundary="0000000000006f5dda0631f421c3"

--0000000000006f5dda0631f421c3
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Call results in a nicer stacktrace. And 2 cycles is nothing in the context
of them being executed only once

Le ven. 4 avr. 2025, 16:45, khaliid caliy <khaliidcaliy@gmail.com> a =C3=A9=
crit :

> Just simple suggestion, i still don't know the reason behind it. So
> please if isn't ideal, i apologies
>
> My suggestion is since the `grub_main` doesn't return to the low level
> assembly code, why didn't get used `jmp` instruction instead of
> `call`. I think in this context jmp is slightly better than call,
> about 2 cycles faster. While this isn't match,  but it will at least
> resolve some confusion. Other than that the boot process is fine and
> no issues.
>
> Patch
> diff --git a/grub-core/kern/x86_64/efi/startup.S
> b/grub-core/kern/x86_64/efi/startup.S
> index 9357e5c5d..a51b07427 100644
> --- a/grub-core/kern/x86_64/efi/startup.S
> +++ b/grub-core/kern/x86_64/efi/startup.S
> @@ -31,5 +31,4 @@ _start:
>        movq    %rdx, EXT_C(grub_efi_system_table)(%rip)
>
>        andq    $~0xf, %rsp
> -       call    EXT_C(grub_main)
> -       /* Doesn't return.  */
> +       jmp     EXT_C(grub_main)
>
> If there is a reason other than that i mentioned above, then please let m=
e
> know.
>
> Best Regards
> khaalid cali
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--0000000000006f5dda0631f421c3
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">Call results in a nicer stacktrace. And 2 cycles is nothi=
ng in the context of them being executed only once</div><br><div class=3D"g=
mail_quote gmail_quote_container"><div dir=3D"ltr" class=3D"gmail_attr">Le =
ven. 4 avr. 2025, 16:45, khaliid caliy &lt;<a href=3D"mailto:khaliidcaliy@g=
mail.com">khaliidcaliy@gmail.com</a>&gt; a =C3=A9crit=C2=A0:<br></div><bloc=
kquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #cc=
c solid;padding-left:1ex">Just simple suggestion, i still don&#39;t know th=
e reason behind it. So<br>
please if isn&#39;t ideal, i apologies<br>
<br>
My suggestion is since the `grub_main` doesn&#39;t return to the low level<=
br>
assembly code, why didn&#39;t get used `jmp` instruction instead of<br>
`call`. I think in this context jmp is slightly better than call,<br>
about 2 cycles faster. While this isn&#39;t match,=C2=A0 but it will at lea=
st<br>
resolve some confusion. Other than that the boot process is fine and<br>
no issues.<br>
<br>
Patch<br>
diff --git a/grub-core/kern/x86_64/efi/startup.S<br>
b/grub-core/kern/x86_64/efi/startup.S<br>
index 9357e5c5d..a51b07427 100644<br>
--- a/grub-core/kern/x86_64/efi/startup.S<br>
+++ b/grub-core/kern/x86_64/efi/startup.S<br>
@@ -31,5 +31,4 @@ _start:<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0movq=C2=A0 =C2=A0 %rdx, EXT_C(grub_efi_system_ta=
ble)(%rip)<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0andq=C2=A0 =C2=A0 $~0xf, %rsp<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0call=C2=A0 =C2=A0 EXT_C(grub_main)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0/* Doesn&#39;t return.=C2=A0 */<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0jmp=C2=A0 =C2=A0 =C2=A0EXT_C(grub_main)<br>
<br>
If there is a reason other than that i mentioned above, then please let me =
know.<br>
<br>
Best Regards<br>
khaalid cali<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div>

--0000000000006f5dda0631f421c3--


--===============2805492925836738149==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============2805492925836738149==--

