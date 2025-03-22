Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E71B8C35FFC
	for <grub-devel@archiver.kernel.org>; Sat, 22 Mar 2025 14:14:16 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tvzbh-0007iF-3s; Sat, 22 Mar 2025 10:13:49 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1tvzbf-0007hz-7K
 for grub-devel@gnu.org; Sat, 22 Mar 2025 10:13:47 -0400
Received: from mail-lj1-x22c.google.com ([2a00:1450:4864:20::22c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1tvzbd-0004DM-1O
 for grub-devel@gnu.org; Sat, 22 Mar 2025 10:13:46 -0400
Received: by mail-lj1-x22c.google.com with SMTP id
 38308e7fff4ca-30c0517142bso30841971fa.1
 for <grub-devel@gnu.org>; Sat, 22 Mar 2025 07:13:44 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1742652822; x=1743257622; darn=gnu.org;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=ct3AnWMXO6u+fR/Fu6q+MiEem4WzqvLJR0reMRyWR2U=;
 b=JDj38iWEC5e4WBkV6iE+2uMdlEaeIo7PBpmUmmXbHFKcmBqGJmCgbe1Bsa42aMLUwK
 gRD5lZsZvOEMbK0Zq3yNCKTAflJ+YoUWTE9VIlzapTw4WygPwX173O4qn16RDqA2t5PN
 TibYNI/kw21SQFLHSHbk0d/oEg7KzuUxGHJpNfL7iIh5pyaAKnuHsEY/UOMmcuQ7iGWg
 IZgmC4qfNhwDxiqB1O3R+gX1PHQB088k9dZn9FYXkCkFBxV4/+36A4MnTx0kJ0tNncuw
 DcrfSjxAKbesOMFwY0OwYarOY8ErOYD8P8DxxicjfleAaFBrias9kjGwS0ZcePDZ59YA
 HFNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1742652822; x=1743257622;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=ct3AnWMXO6u+fR/Fu6q+MiEem4WzqvLJR0reMRyWR2U=;
 b=Xkc+vzJGSapWQSUo11mm/EdxDTnpYeMBLemANVqNCT4HQGM4ue1fFL1L1CQvjJS3Gn
 LjRPRtLqCVc6LUxn4NXosT6EgzcUzp8wmclk58yqMCtAeHERu3xpX3OVzfzjF0HI2+nN
 wa78e3/3/YyneaFT4rzA+KSwbUr8bvxCH1baBplwJ4f0QR1jdjb2wONRDoj8SitiQ6s6
 S1FysrcwcLatiSJRW+FvzirfK1QtIu+7vyaePLvyQba+AbOYHu/K4kORBbYQB2mz30c1
 +YcOR+lmH8eNMrwXPzEh26lF5Sv2cnwMk6DBl7/1DFhhpQmUZLNI3TrKzMnEVGof+bKI
 g25w==
X-Gm-Message-State: AOJu0Yxxfgdmy09QkiY2pD4g+pEcPm95BVc4yYIkVWJKOYvlpZu61ODR
 6UaM2HF3kMxipzpUNfuNACzwHorrTIgUc6JyYlmOI0tGGTFTzbrfLQ+eW1qDkPRI+XgVy4rrJwl
 /pGZ+zVBCtAiaZBO6On/86ITPdpbDdg==
X-Gm-Gg: ASbGnct26YtV6REwN0UtBVvu/8ZPvyRMPHaz8Nliz5OH0TTqYLOlqjcRX1qR4K6RuJQ
 PO1LoKC1quSkjEvJzwsEJDRQiO2QpBZfNz1EbknL6EbPLAxN3t7m5LGoMaGcbi8S0Axhe5Ttvcs
 7R5lBw7a0Q/sO81C31rUZqbCKr9To=
X-Google-Smtp-Source: AGHT+IHodxF/JTv+kxF4jJj1aoqGNQFoihmZMYGxu3rYfao6cJtFFWeHuJlbUyb4XaykPG1Nscg/DgfnidaHNzQ+YTk=
X-Received: by 2002:a05:651c:541:b0:30b:b78e:c449 with SMTP id
 38308e7fff4ca-30d7e22262fmr26776261fa.11.1742652822068; Sat, 22 Mar 2025
 07:13:42 -0700 (PDT)
MIME-Version: 1.0
References: <CAEaD8JPf2yn4CHVz6gogKqr7sbS+rgoDT8AHQ2wkq7oLG-RU3A@mail.gmail.com>
 <xlaszckjsJ2RaEvB79J23nl3ERNXzLzaOypACV9TPrwVlYAdDK5CCSG0Hmswt-GPQP3Zk5a0uLx-YkSw1qJp5KADS2-G91K6k_5VD08iBrw=@fomin.one>
 <ad37eb6c-4f3c-43f4-9ec7-3023ba424ff4@slint.fr>
In-Reply-To: <ad37eb6c-4f3c-43f4-9ec7-3023ba424ff4@slint.fr>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Sat, 22 Mar 2025 17:13:32 +0300
X-Gm-Features: AQ5f1Jr-lIkJAANUuqhWkepiMWxdvuPhT1pSd7pfQ06tG1YNsj_Ut3tcb7ZSyFw
Message-ID: <CAEaD8JOyaTqfmNMMhF8gvhSDRPU4oei4G_WAr8E55=X3Mx61xg@mail.gmail.com>
Subject: Re: [RFC] Rust in GRUB
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Didier Spaier <didier@slint.fr>
Received-SPF: pass client-ip=2a00:1450:4864:20::22c;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x22c.google.com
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
Content-Type: multipart/mixed; boundary="===============1521078733586508583=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============1521078733586508583==
Content-Type: multipart/alternative; boundary="0000000000006d242e0630eefaa0"

--0000000000006d242e0630eefaa0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

I understand your frustration and I share it and will try to do as much as
reasonable to decrease amount of carried patches. Rust experiments do not
and should not take over release and patch integration work. They are
independent and effort for rust is minimal. Please put discussion about
topics other than Rust in a different thread.

Le sam. 22 mars 2025, 16:43, Didier Spaier via Grub-devel <
grub-devel@gnu.org> a =C3=A9crit :

> On 22/03/2025 09:42, Maxim Fomin wrote:
> > On Friday, March 21st, 2025 at 8:51 PM, Vladimir 'phcoder' Serbinenko <
> phcoder@gmail.com> wrote:
> >
> >> Hello, I was playing with adding Rust embedded in GRUB. I=E2=80=99ve p=
ushed
> results to 2 repos:
> >> Module goes to https://github.com/phcoder/grub-rust-hello/tree/master
> >> Changes in GRUB are found at https://github.com/phcoder/GRUB/tree/rust
> >> Notes on implementation:
> >> Only i386-pc is implemented right now but it=E2=80=99s not a technical=
 limit,
> just others are not implemented yet.
> >> I changed GRUB to use ET_DYN (.so) binaries as modules instead of
> ET_REL (.o).
> >> I disabled mregparm=3D3. -Z regparm=3D3 in Rust generally works but th=
e
> calls to memcpy() still uses regparm=3D0 calling convention. Perhaps it=
=E2=80=99s a
> bug on Rust side, perhaps we need an adapter on our side.
> >> It=E2=80=99s compiled with panic=3Dabort. Unwinding panics require
> rust_eh_personality that isn=E2=80=99t implemented yet.
> >> src/lib.rs is an example of hello world and grub_lib.rs is a grub-rust
> adapter. Ideally they should be in separate crates
> >> Every module now pulls in rust runtime. Idk how to switch to a shared
> runtime
> >> Consider it more an experiment and request for comments than a working
> product. I would be interested to hear any comments. Especially it=E2=80=
=99s
> interesting to hear from Rust folks as to how to make it more idiomatic
> Rust.
> >
> > I found it indicative that the post about introducing Rust into the
> project lacks any technical discussion about the merits of doing so. This
> agrees with the Rust criticism point that bringing Rust into project is
> often caused by programmers wanting to show off ("me/project is cool
> because it has Rust") rather than technical merits.
> >
> > Best regards,
> > Maxim Fomin
>
> Hello,
>
> by lack of knowledge I have no idea about merits of rust compared to any
> other
> programming language.
>
> Generally speaking my wish as an end user and packager is that providing =
a
> new
> stable release takes priority over any enhancement or addition of new
> features.
>
> Maybe not an issue for Debian, but how many distributions have the
> resources
> needed to check and carry hundreds of patches?
>
> Cheers,
> Didier
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--0000000000006d242e0630eefaa0
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">I understand your frustration and I share it and will try=
 to do as much as reasonable to decrease amount of carried patches. Rust ex=
periments do not and should not take over release and patch integration wor=
k. They are independent and effort for rust is minimal. Please put discussi=
on about topics other than Rust in a different thread.</div><br><div class=
=3D"gmail_quote gmail_quote_container"><div dir=3D"ltr" class=3D"gmail_attr=
">Le sam. 22 mars 2025, 16:43, Didier Spaier via Grub-devel &lt;<a href=3D"=
mailto:grub-devel@gnu.org">grub-devel@gnu.org</a>&gt; a =C3=A9crit=C2=A0:<b=
r></div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border=
-left:1px #ccc solid;padding-left:1ex">On 22/03/2025 09:42, Maxim Fomin wro=
te:<br>
&gt; On Friday, March 21st, 2025 at 8:51 PM, Vladimir &#39;phcoder&#39; Ser=
binenko &lt;<a href=3D"mailto:phcoder@gmail.com" target=3D"_blank" rel=3D"n=
oreferrer">phcoder@gmail.com</a>&gt; wrote:<br>
&gt; <br>
&gt;&gt; Hello, I was playing with adding Rust embedded in GRUB. I=E2=80=99=
ve pushed results to 2 repos:<br>
&gt;&gt; Module goes to <a href=3D"https://github.com/phcoder/grub-rust-hel=
lo/tree/master" rel=3D"noreferrer noreferrer" target=3D"_blank">https://git=
hub.com/phcoder/grub-rust-hello/tree/master</a><br>
&gt;&gt; Changes in GRUB are found at <a href=3D"https://github.com/phcoder=
/GRUB/tree/rust" rel=3D"noreferrer noreferrer" target=3D"_blank">https://gi=
thub.com/phcoder/GRUB/tree/rust</a><br>
&gt;&gt; Notes on implementation:<br>
&gt;&gt; Only i386-pc is implemented right now but it=E2=80=99s not a techn=
ical limit, just others are not implemented yet.<br>
&gt;&gt; I changed GRUB to use ET_DYN (.so) binaries as modules instead of =
ET_REL (.o).<br>
&gt;&gt; I disabled mregparm=3D3. -Z regparm=3D3 in Rust generally works bu=
t the calls to memcpy() still uses regparm=3D0 calling convention. Perhaps =
it=E2=80=99s a bug on Rust side, perhaps we need an adapter on our side.<br=
>
&gt;&gt; It=E2=80=99s compiled with panic=3Dabort. Unwinding panics require=
 rust_eh_personality that isn=E2=80=99t implemented yet.<br>
&gt;&gt; src/<a href=3D"http://lib.rs" rel=3D"noreferrer noreferrer" target=
=3D"_blank">lib.rs</a> is an example of hello world and <a href=3D"http://g=
rub_lib.rs" rel=3D"noreferrer noreferrer" target=3D"_blank">grub_lib.rs</a>=
 is a grub-rust adapter. Ideally they should be in separate crates<br>
&gt;&gt; Every module now pulls in rust runtime. Idk how to switch to a sha=
red runtime<br>
&gt;&gt; Consider it more an experiment and request for comments than a wor=
king product. I would be interested to hear any comments. Especially it=E2=
=80=99s interesting to hear from Rust folks as to how to make it more idiom=
atic Rust.<br>
&gt; <br>
&gt; I found it indicative that the post about introducing Rust into the pr=
oject lacks any technical discussion about the merits of doing so. This agr=
ees with the Rust criticism point that bringing Rust into project is often =
caused by programmers wanting to show off (&quot;me/project is cool because=
 it has Rust&quot;) rather than technical merits.<br>
&gt; <br>
&gt; Best regards,<br>
&gt; Maxim Fomin<br>
<br>
Hello,<br>
<br>
by lack of knowledge I have no idea about merits of rust compared to any ot=
her<br>
programming language.<br>
<br>
Generally speaking my wish as an end user and packager is that providing a =
new<br>
stable release takes priority over any enhancement or addition of new featu=
res.<br>
<br>
Maybe not an issue for Debian, but how many distributions have the resource=
s<br>
needed to check and carry hundreds of patches?<br>
<br>
Cheers,<br>
Didier<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div>

--0000000000006d242e0630eefaa0--


--===============1521078733586508583==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============1521078733586508583==--

