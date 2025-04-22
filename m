Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 9EE75C369CB
	for <grub-devel@archiver.kernel.org>; Tue, 22 Apr 2025 08:00:59 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u78YS-0002qX-1e; Tue, 22 Apr 2025 04:00:32 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1u78YO-0002pT-C2
 for grub-devel@gnu.org; Tue, 22 Apr 2025 04:00:29 -0400
Received: from mail-lj1-x22a.google.com ([2a00:1450:4864:20::22a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1u78YM-0007Tj-5G
 for grub-devel@gnu.org; Tue, 22 Apr 2025 04:00:28 -0400
Received: by mail-lj1-x22a.google.com with SMTP id
 38308e7fff4ca-30dd5a93b49so45516191fa.0
 for <grub-devel@gnu.org>; Tue, 22 Apr 2025 01:00:25 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1745308823; x=1745913623; darn=gnu.org;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=WUMpWDeAm2wDq902tDoAUajfl/s0PsiW/MvSLAKZnmE=;
 b=TFDANe0OiynWwQLZqT4+rNBYbmNZ2X3czAR/JA29L+6FBTxOXCqKW+L/D3O3xgWfvN
 reu8aDy6+2m/5nw1OYaZ0+YQk0fKLyjlXnqXGj6oNg896AU/bp3E05EQNcHbCSdSOG0F
 5uFYfYo8LYYArWewdWrM2Dh0oUZqMvHT7LEf6aaE3eetshk0ifw6MIDuUyeaWCUuyq0l
 Hq5T40ep9JxaPo53XG5mSvy2RFTrSaRZV9ViKhoh/FkFD6LB+RjwWEEZjM+Sy1A9mj/f
 al/haENWeh1eawvXUSxaI3FhDzYVR7FS7j0zmyjmDIdQHKcCmXV1yc4yP/oddQL4QkeP
 E/EA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1745308823; x=1745913623;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=WUMpWDeAm2wDq902tDoAUajfl/s0PsiW/MvSLAKZnmE=;
 b=C5fo6CuIVHTl4Pli9b8zdGLAOXlHOAio38fiALo5abMEmyoaQSUQbg99RcWXfd+Ubc
 CIJ10ZfcvF7YYgNCk0m4j6Kn3iymOEii56M76j06AqbQv042yas2y6HYuEWx/kcq7yT8
 /JNNxl5FA08OcptC4LbsEx3s0Rcf0CosNJ/RivLVTJGBQSkUdOCSqknONdP4ubtE6cnc
 3d0qsagesN0CJRePs/ighMQzfZE+FV/rNb/G5DedIa3JofcAGD8KGFWwEGfavKt1+/oZ
 13GZMEnNXnTPCL4ap8PGwuiZhThfe30T+ouH7SjT3NXsQEk77wN1HetlL3FkT81yXzTG
 ma4A==
X-Gm-Message-State: AOJu0YxcaTAdY1OQA8LazpK65s7rWx9KltJgLFm9ICV4afyUCXuO2RKP
 iG1Hlsi+CnT7EOpggbd7SDj6dZ5/mJ/Kel66T5bHspYb4yvoXnwgGKKfJm5vrtHIGpEZsTb59TT
 mVcTa4u+vrrH3rpKBF+cvxjMBIGb3cOYE
X-Gm-Gg: ASbGncuODbvIgYZqpUnUPlK0E1tGbKViw0vTjMX9La9LZCHUxeSv7cn1Cgq8NzU6+VP
 WsRLr4/VtDh82ALf43hS1o7vOhK/4L6Z5k2dkGBHxn9KlzPN1LgjSXbMe0Bz14gzMxmI/mZJjac
 zYrLRWgKoudHvH6uTIbbBXGeI=
X-Google-Smtp-Source: AGHT+IE0wo1b8EfG5nJsLjyihaCMxAsMQSWYz2nES8bU9lAhoVhqrzddLsDXOX/T0WMfwl/HHHE1jKhQgE/KzlESpWs=
X-Received: by 2002:a2e:a913:0:b0:30c:160b:c75f with SMTP id
 38308e7fff4ca-3109055ad93mr49119701fa.36.1745308822687; Tue, 22 Apr 2025
 01:00:22 -0700 (PDT)
MIME-Version: 1.0
References: <20250421153310.1639775-1-adriano.cordova@canonical.com>
 <CAEaD8JNkJrKzTbbOBrsaPSvPSVgeLd2yzHPemNrx4e+bz=xgoA@mail.gmail.com>
 <CAFQa3MJHQMouyZHS0wYG3X25KKqSKUTO-yV=dhsLkG8McvsEKw@mail.gmail.com>
 <CAEaD8JPK65v+hXCaSOcFKsMEh-xzFf0ApWvK82Enpr+0np++Lg@mail.gmail.com>
 <CAFQa3MJOKvz597FvSmHuAF4bscjB24S8UmDnMXsYOM_VScNmmw@mail.gmail.com>
In-Reply-To: <CAFQa3MJOKvz597FvSmHuAF4bscjB24S8UmDnMXsYOM_VScNmmw@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Tue, 22 Apr 2025 11:00:12 +0300
X-Gm-Features: ATxdqUEZMyFykiFdF1O94SFUZFqiENXaSGsTWFx3Scd8fcNs37dldFU_Zrr3xi0
Message-ID: <CAEaD8JNNxCVMCx3BMfH97ryJ5HXnF4n9w3F0B9ttxxewR4q0Kg@mail.gmail.com>
Subject: Re: [PATCH 0/2] kern/efi/mm.c: add range check on risc-v
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::22a;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x22a.google.com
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
Content-Type: multipart/mixed; boundary="===============8346720882123940425=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============8346720882123940425==
Content-Type: multipart/alternative; boundary="00000000000066568a063359606b"

--00000000000066568a063359606b
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Le mar. 22 avr. 2025, 07:26, Adriano Cordova Fedeli <
adriano.cordova@canonical.com> a =C3=A9crit :

> The series '[PATCH 0/3] Use -shared compilation instead of -Wl,-r' seems
> to fix the relocation error and grub loads fine when mcmodel=3Dlarge. But
> still not sure what happens if mcmodel=3Dmedany and we allocate something
> more than 2GiB away, probably relocation overflow.
>
Is there any problem with making mcmodel large mandatory on riscv?

>
> On Mon, 21 Apr 2025 at 20:03, Vladimir 'phcoder' Serbinenko <
> phcoder@gmail.com> wrote:
>
>>
>>
>> Le mar. 22 avr. 2025, 01:13, Adriano Cordova Fedeli <
>> adriano.cordova@canonical.com> a =C3=A9crit :
>>
>>> Hi Vladimir,
>>>
>>> I just subscribed to the mailing list. Copying your 1/3 patch by hand
>>> says it is corrupted. Do you have a git branch with that series for me =
to
>>> test, or the .patch files?
>>>
>> Pushed as https://github.com/phcoder/GRUB/tree/mshared
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--00000000000066568a063359606b
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><div><br></div><div><br></div><div class=3D"gmail_qu=
ote gmail_quote_container"><div dir=3D"ltr" class=3D"gmail_attr">Le mar. 22=
 avr. 2025, 07:26, Adriano Cordova Fedeli &lt;<a href=3D"mailto:adriano.cor=
dova@canonical.com">adriano.cordova@canonical.com</a>&gt; a =C3=A9crit=C2=
=A0:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;=
border-left:1px #ccc solid;padding-left:1ex"><div dir=3D"ltr">The series &#=
39;[PATCH 0/3] Use -shared compilation instead of -Wl,-r&#39; seems to fix =
the relocation error and grub loads fine when mcmodel=3Dlarge. But still=C2=
=A0not sure what happens if mcmodel=3Dmedany and we allocate something more=
 than 2GiB away, probably relocation overflow.</div></blockquote></div></di=
v><div dir=3D"auto">Is there any problem with making mcmodel large mandator=
y on riscv?</div><div dir=3D"auto"><div class=3D"gmail_quote gmail_quote_co=
ntainer"><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;borde=
r-left:1px #ccc solid;padding-left:1ex"><br><div class=3D"gmail_quote"><div=
 dir=3D"ltr" class=3D"gmail_attr">On Mon, 21 Apr 2025 at 20:03, Vladimir &#=
39;phcoder&#39; Serbinenko &lt;<a href=3D"mailto:phcoder@gmail.com" target=
=3D"_blank" rel=3D"noreferrer">phcoder@gmail.com</a>&gt; wrote:<br></div><b=
lockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-le=
ft:1px solid rgb(204,204,204);padding-left:1ex"><div dir=3D"auto"><div><div=
><br></div><br><div class=3D"gmail_quote"><div dir=3D"ltr" class=3D"gmail_a=
ttr">Le mar. 22 avr. 2025, 01:13, Adriano Cordova Fedeli &lt;<a href=3D"mai=
lto:adriano.cordova@canonical.com" target=3D"_blank" rel=3D"noreferrer">adr=
iano.cordova@canonical.com</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote=
 class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px so=
lid rgb(204,204,204);padding-left:1ex"><div dir=3D"ltr">Hi Vladimir,<div><b=
r><div>I just subscribed to the mailing list. Copying your 1/3 patch by han=
d says it is corrupted. Do you have a git branch with that series for me to=
 test, or the .patch files?</div></div></div></blockquote></div></div><div =
dir=3D"auto">Pushed as=C2=A0<a href=3D"https://github.com/phcoder/GRUB/tree=
/mshared" target=3D"_blank" rel=3D"noreferrer">https://github.com/phcoder/G=
RUB/tree/mshared</a></div></div>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div></div></div>

--00000000000066568a063359606b--


--===============8346720882123940425==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============8346720882123940425==--

