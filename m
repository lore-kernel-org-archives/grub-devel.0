Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C6ED4C3ABC3
	for <grub-devel@archiver.kernel.org>; Sun, 11 May 2025 21:45:05 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uEETh-0001KD-CC; Sun, 11 May 2025 17:44:57 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1uEETd-0001Jj-Ma
 for grub-devel@gnu.org; Sun, 11 May 2025 17:44:53 -0400
Received: from mail-lj1-x232.google.com ([2a00:1450:4864:20::232])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1uEETb-0003qr-G8
 for grub-devel@gnu.org; Sun, 11 May 2025 17:44:53 -0400
Received: by mail-lj1-x232.google.com with SMTP id
 38308e7fff4ca-3105ef2a08dso36374801fa.0
 for <grub-devel@gnu.org>; Sun, 11 May 2025 14:44:50 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1746999888; x=1747604688; darn=gnu.org;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=vkKbcvlla7oWur2w4mgKce/CgjcacSj5sYskdvFxNcg=;
 b=m74HOPfOhHKYU6PmBmkCKgKn3PMD9tuo0a3zQ4QgKyRBcGXs1MdJDSko2buSzuzb1E
 l9WEcoQJqF9cpN7thNq6mlR9YIcLbM1XxGcrSg1bphJgWlDG6CO6lB/EC0ezBsnUVN7u
 7Ktw/JamEJW+q+eVDMc85p1cyDAmM8+neL9ayYa8LA3VbafhFnFJbLIOOhtiJ0jc9qeQ
 9v9MVk5lV2OXMjQq723vhOlKNUTqWLUx5G9E8R3vaUQ71beDhgCbvjiS2DeApPxakq8H
 wjZxCJbjsQM+hbMQaIjCSvYjL9xJHZsi0z2fvobqHwLZvpmOIqoDyj8kf6blYq52QYJB
 LaxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1746999888; x=1747604688;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=vkKbcvlla7oWur2w4mgKce/CgjcacSj5sYskdvFxNcg=;
 b=ifvzaWQFwGk36jHjJcycTPl4Tg9TKatbaF3RI7rcpNwDOXWR7v/vtT2QiRuN1sEB8o
 soJHZfTTCmX4HwH8s2EZvbBd/MFoUxn7vlwrqAYP/L7SOUaYFQiRwuBllzrwTRL9fNge
 xAyGq70ANBwgaWxXi7s/vQd2GAsX+Rhp/MrTS6A4Y07KKSNyTFNjcmZ8k4yMCP7tj14l
 i4WM84wlqdMmVRPp1F6nyXUV+hdwMvyFHBJUBp4rvuxqX+u9XpGqKhK72oPJOtho/2Oz
 9CLEBQyulELhJIYaFm8hnUQkLgFeAZ8EQZaDyML7RtGYFKTxgTuDMOKcSi30PGlLPxBu
 7HAw==
X-Gm-Message-State: AOJu0Yy1JfItb8DWo03w3TpyLIGKFfdDGFb4XG6lD3a+AwZuxd6xbOtY
 joSFpQPHmQIV06eKYaBBhFzFrj18koL4U7qnmbCTdE8fMIgOgKzNuiJMjWBTCIZVJkCGBAufl/n
 KNv0ryiPFhr2US0M46Y6OTX5Bu/QBtICd
X-Gm-Gg: ASbGncvah20VSI6y2kdGHg2KSXhwfOnaVMWvJpbgbdMbVToLVeQTWE5UbbX5P8yQqLg
 Ex8Gze87eB9QAPt/LFeS4s46vxFzTRhsuUrDb54GUuBIoSWB3eNaLMadiRC0YoquyXKi3grD4UY
 MaLdmSv60fi6MVFNeaotj86L5ygeLyvGleOw==
X-Google-Smtp-Source: AGHT+IH3VISvSmrEh5wjh0WBcCq0o82nb9qAqIn4iZhgGeUSPmgjzqdnBiS3FFEN3ue6YwbgvGzkcbwJVjIL1RL2JtI=
X-Received: by 2002:a05:651c:1445:b0:30b:f179:1255 with SMTP id
 38308e7fff4ca-326c45c4394mr48572991fa.22.1746999888326; Sun, 11 May 2025
 14:44:48 -0700 (PDT)
MIME-Version: 1.0
References: <20250508124748.574221-1-irush@cs.huji.ac.il>
 <CAEaD8JOW58yY_DbegmCgKmGvGvE5YpAw0pm=OFOfdoyDmrxH-w@mail.gmail.com>
 <CAAHNG4Y8a0r8C+meFcH1jR635rp8erigmitvAbk-qe9_zZOCoA@mail.gmail.com>
In-Reply-To: <CAAHNG4Y8a0r8C+meFcH1jR635rp8erigmitvAbk-qe9_zZOCoA@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Mon, 12 May 2025 00:44:38 +0300
X-Gm-Features: AX0GCFuOmM9vIs1pVdI_Lzy4bITi-UXtMsziao4rWeh8DTTl-Gr9oRvY9nsfVKE
Message-ID: <CAEaD8JP__JebuURoAw6nqO0O3A_Dte+h_uY1tee-XuDsMqaPpg@mail.gmail.com>
Subject: Re: [PATCH] testpci: initial module
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::232;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x232.google.com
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
Content-Type: multipart/mixed; boundary="===============3304503162949594939=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============3304503162949594939==
Content-Type: multipart/alternative; boundary="000000000000c435ff0634e31b2a"

--000000000000c435ff0634e31b2a
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Le dim. 11 mai 2025, 17:11, Yair Yarom <irush@cs.huji.ac.il> a =C3=A9crit :

>
>
> On Thu, 8 May 2025 at 17:30, Vladimir 'phcoder' Serbinenko <
> phcoder@gmail.com> wrote:
>
>> Le jeu. 8 mai 2025, 15:49, Yair Yarom <irush@cs.huji.ac.il> a =C3=A9crit=
 :
>>
>>> +#include <grub/normal.h>
>>>
>> What requires normal.h? Just curious
>>
> grub_file_getline is in normal.h
>
Sounds good.

>
>
>
>> +    grub_file_t listfile =3D grub_file_open(ctxt->state[0].arg,
>>> GRUB_FILE_TYPE_NONE);
>>>
>> File type is wrong
>>
> What should be the file type? Should I create a new one (e.g.
> GRUB_FILE_TYPE_DEVICE_LIST) ? If so, should I add it to
> shim_lock_verifier_init? (we don't use secure boot, and I'm less familiar
> with it)
>
Create a new one. This type should be handled same way as TYPE_HEXDUMP

>
> Thanks,
>     Yair.
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--000000000000c435ff0634e31b2a
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><br><br><div class=3D"gmail_quote gmail_quote_contai=
ner"><div dir=3D"ltr" class=3D"gmail_attr">Le dim. 11 mai 2025, 17:11, Yair=
 Yarom &lt;<a href=3D"mailto:irush@cs.huji.ac.il">irush@cs.huji.ac.il</a>&g=
t; a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_quote" style=3D"=
margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex"><div dir=3D"=
ltr"><div dir=3D"ltr"><br></div><div></div><div><br></div><div><div class=
=3D"gmail_quote"><div dir=3D"ltr" class=3D"gmail_attr">On Thu, 8 May 2025 a=
t 17:30, Vladimir &#39;phcoder&#39; Serbinenko &lt;<a href=3D"mailto:phcode=
r@gmail.com" target=3D"_blank" rel=3D"noreferrer">phcoder@gmail.com</a>&gt;=
 wrote:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px =
0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex"><div dir=
=3D"auto"><div><div class=3D"gmail_quote"><div dir=3D"ltr" class=3D"gmail_a=
ttr">Le jeu. 8 mai 2025, 15:49, Yair Yarom &lt;<a href=3D"mailto:irush@cs.h=
uji.ac.il" rel=3D"noreferrer noreferrer" target=3D"_blank">irush@cs.huji.ac=
.il</a>&gt; a =C3=A9crit=C2=A0:<br></div></div></div><div dir=3D"auto"><div=
 class=3D"gmail_quote"><blockquote class=3D"gmail_quote" style=3D"margin:0p=
x 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex">
+#include &lt;grub/normal.h&gt;<br></blockquote></div></div><div dir=3D"aut=
o">What requires normal.h? Just curious=C2=A0</div></div></blockquote><div>=
grub_file_getline is in normal.h</div></div></div></div></blockquote></div>=
</div><div dir=3D"auto">Sounds good.</div><div dir=3D"auto"><div class=3D"g=
mail_quote gmail_quote_container"><blockquote class=3D"gmail_quote" style=
=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex"><div dir=
=3D"ltr"><div class=3D"gmail_quote" dir=3D"auto"><div>=C2=A0</div><div>=C2=
=A0</div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8e=
x;border-left:1px solid rgb(204,204,204);padding-left:1ex"><div dir=3D"auto=
"><div dir=3D"auto"><div class=3D"gmail_quote"><blockquote class=3D"gmail_q=
uote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,2=
04);padding-left:1ex">+=C2=A0 =C2=A0 grub_file_t listfile =3D grub_file_ope=
n(ctxt-&gt;state[0].arg, GRUB_FILE_TYPE_NONE);<br></blockquote></div></div>=
<div dir=3D"auto">File type is wrong</div></div></blockquote>What should be=
 the file type? Should I create a new one (e.g. GRUB_FILE_TYPE_DEVICE_LIST)=
 ? If so, should I add it to shim_lock_verifier_init? (we don&#39;t use sec=
ure boot, and I&#39;m less familiar with it)<br></div></div></blockquote></=
div></div><div dir=3D"auto">Create a new one. This type should be handled s=
ame way as TYPE_HEXDUMP</div><div dir=3D"auto"><div class=3D"gmail_quote gm=
ail_quote_container"><blockquote class=3D"gmail_quote" style=3D"margin:0 0 =
0 .8ex;border-left:1px #ccc solid;padding-left:1ex"><div dir=3D"ltr"><div c=
lass=3D"gmail_quote" dir=3D"auto"></div><div class=3D"gmail_quote" dir=3D"a=
uto"><br></div><div class=3D"gmail_quote" dir=3D"auto">Thanks,<br></div><di=
v class=3D"gmail_quote" dir=3D"auto">=C2=A0=C2=A0=C2=A0 Yair.<br></div></di=
v>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div></div></div>

--000000000000c435ff0634e31b2a--


--===============3304503162949594939==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============3304503162949594939==--

