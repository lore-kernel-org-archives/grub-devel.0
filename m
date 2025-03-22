Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 1A938C36002
	for <grub-devel@archiver.kernel.org>; Sat, 22 Mar 2025 18:14:21 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tw3M8-0001rE-RK; Sat, 22 Mar 2025 14:14:01 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1tw3M4-0001qM-NG
 for grub-devel@gnu.org; Sat, 22 Mar 2025 14:13:57 -0400
Received: from mail-lj1-x230.google.com ([2a00:1450:4864:20::230])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1tw3M1-0003Vb-WB
 for grub-devel@gnu.org; Sat, 22 Mar 2025 14:13:56 -0400
Received: by mail-lj1-x230.google.com with SMTP id
 38308e7fff4ca-30bf7d0c15eso31089921fa.0
 for <grub-devel@gnu.org>; Sat, 22 Mar 2025 11:13:53 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1742667231; x=1743272031; darn=gnu.org;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=7ypOK5yfhW9C9A2sTyTqTox43ACUhVHAVemyODmHOcc=;
 b=hUKj24Gemgjaysz1qYrrw2vX+X3TaWeIxLolx6tEzxsHFSwYctEV9mhdKNvge/EK+B
 BUX0CfuCMtv1wMa99jqHjmmBRPs+KaAHnreU+aWZ88s6I1H8gMAaAzB8PgD5NTwWopD9
 ZLJ1HQyKUVnvcZHzNQk9IL75Io0Ytxb7WfCXrc4r7humcE0Aw8AnTauCFyrJLwt3r8Zp
 bvPEjRrVooMaCcJeLpShEel6WiJ9Pi+GJumsa7/ZVUKcgQqI7IKB1PL7YRHM7/8fEyTY
 6Txce3UWYkn3Zxo65og2uEjn5lOAOX4Ul+5Hy968vb7Un6ixFvKrVQk66PDUXpdyaXP6
 29kQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1742667231; x=1743272031;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=7ypOK5yfhW9C9A2sTyTqTox43ACUhVHAVemyODmHOcc=;
 b=AAZAc+v9YgoxWmYBUt1PbuCvJxgQ4jI4qWzVfSqH5EVWBxHeOyqnbq7QG2XFWBuFCF
 oYIotYEhqBEoSnB5RbFFyAkxVi8U+ybOtIBl98Yog5IdolSV/mLjI3XQM5mTkxibnDpH
 Yi1qqhzXjf+qgiRHTg/bIendj+AdIIyN8jJz2PdZO5TwLIynIoyKlIwbOD8EaRVHCDrq
 DWVf4rTtYXkMzrqfspbCKi97GVyEwMIAI8u+AygmDhm+5ndGwu5ZnFX4AELfBnr8rKoD
 OuW4g17YoyTFPlxaHowlRlujU/GyblZ1HfwYBcSiIgEnBLA215KC7bq50/UnBCJVEbnw
 sO+w==
X-Gm-Message-State: AOJu0YwG0fbzYWapdrljAon8MWBMoZmaYUTjBzlI45IxnN4ynNkjNKAw
 //NOaS0FkvEKfvuUy9bUv7qvZeiuq/F0iLYwFVjHP7iG0Bw9aFhC2SvJliJp6dZnePc/kRSaQcK
 8HhEv9Aoo9y9gAVHBdf/KxfxZRyFLTQ==
X-Gm-Gg: ASbGnctPqIyX1awDBYFjdgaMFCQ7flrwIeG2PrbefRqJaUnNr6Si61LNGt9Y1QzLZBH
 PKQ8tMXTuA4qZfBHMA4k84lOVRlXtqcKnPY0MRrgW/JNZFE+OhTXHeml2ZqeVhhyLJ5jufEBzcD
 i+GVUCtLw6zvSQIsLY1UnS3/avyNk=
X-Google-Smtp-Source: AGHT+IHtg87HgOCucYmpuKPcCbYeBy4ATzI8WTuai54iqERh7RKLMUeHXKrJnNya6OJ6ASsxTl9kfFbBBCJQfm1oROA=
X-Received: by 2002:a05:651c:50a:b0:30c:2590:124c with SMTP id
 38308e7fff4ca-30d7e222cbbmr30507871fa.11.1742667230431; Sat, 22 Mar 2025
 11:13:50 -0700 (PDT)
MIME-Version: 1.0
References: <CAEaD8JPf2yn4CHVz6gogKqr7sbS+rgoDT8AHQ2wkq7oLG-RU3A@mail.gmail.com>
 <CA+04=DZ0=uDrB1WjE35FevNGQeRfYJGzFznAb99jixvtGKUD-g@mail.gmail.com>
In-Reply-To: <CA+04=DZ0=uDrB1WjE35FevNGQeRfYJGzFznAb99jixvtGKUD-g@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Sat, 22 Mar 2025 21:13:39 +0300
X-Gm-Features: AQ5f1JouDW9JkXivBKKKtThdxxRhOEOUrVvrPXMd4nZcm3UX3XaTGl5TBeCGzeI
Message-ID: <CAEaD8JNajxURkM43aeZBDR+dkCVia1X6PvD-0uGnfR81ju3Vtg@mail.gmail.com>
Subject: Re: [RFC] Rust in GRUB
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::230;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x230.google.com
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
Content-Type: multipart/mixed; boundary="===============0957020965047369707=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============0957020965047369707==
Content-Type: multipart/alternative; boundary="0000000000003b538e0630f255b2"

--0000000000003b538e0630f255b2
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Le sam. 22 mars 2025, 03:20, Andrew Hamilton <adhamilt@gmail.com> a =C3=A9c=
rit :

> Hello,
>
> Personally, I really like this idea.
>
> I'm not yet a Rust programmer but I am happy to learn... and perhaps
> there are others like me that would take this as an opportunity to
> learn while doing something like porting a Grub module from C to Rust
> if we had that framework in place.
>
This is more complicated than it seems. Mainly for 2 reasons:
1. For i386-pc core with part_msdos+biosdisk+<simple filesystem> has to fit
into 31K (compressed) of an old MBR gap. Simple programs in Rust even
stripped clock in 10-50K. Idk if this can be reduced somehow.
2. ia64 has no rust AFAICT. I'm unsure what to do with it. Whether to drop
ia64 is an interesting question that would need to be discussed separately.
3. Sparc64 allocates only about 1M of heap. Idk if it's enough for Rust.
Sparc64 has more RAM than this even in the most restricted scenario but we
need to figure out MMU if we want more heap

Neither however prevents from creating new code in rust or to port some
modules to C.
New filesystem sounds like a perfect candidate for rust. Rewriting a part
map that isn't msdos (due to i386-pc) or gpt (due to ia64) is also a
possibility

>
> It seems like a nice way to hopefully eliminate or reduce certain
> kinds of bugs as well.
>
> It may also be a nice opportunity to make some common processes with
> the Rust community like perhaps using rustfmt as the coding standard
> to reduce burden on developers and maintainers to deal with formatting
> and focus on functionality.
>
Do you know how to bring them in? Already at current stage their expertise
is valuable in order to get an idiomatic Rust.

>
> I like that you have a small demo module as well in what you did, it
> shows a nice starting point for people wanting to take on a module if
> this gains traction like I hope it will.
>
> Thanks!
> Andrew
>
> On Fri, Mar 21, 2025 at 3:53=E2=80=AFPM Vladimir 'phcoder' Serbinenko
> <phcoder@gmail.com> wrote:
> >
> > Hello, I was playing with adding Rust embedded in GRUB. I=E2=80=99ve pu=
shed
> results to 2 repos:
> > Module goes to https://github.com/phcoder/grub-rust-hello/tree/master
> > Changes in GRUB are found at https://github.com/phcoder/GRUB/tree/rust
> > Notes on implementation:
> > Only i386-pc is implemented right now but it=E2=80=99s not a technical =
limit,
> just others are not implemented yet.
> > I changed GRUB to use ET_DYN (.so) binaries as modules instead of ET_RE=
L
> (.o).
> > I disabled mregparm=3D3. -Z regparm=3D3 in Rust generally works but the
> calls to memcpy() still uses regparm=3D0 calling convention. Perhaps it=
=E2=80=99s a
> bug on Rust side, perhaps we need an adapter on our side.
> > It=E2=80=99s compiled with panic=3Dabort. Unwinding panics require
> rust_eh_personality that isn=E2=80=99t implemented yet.
> > src/lib.rs is an example of hello world and grub_lib.rs is a grub-rust
> adapter. Ideally they should be in separate crates
> > Every module now pulls in rust runtime. Idk how to switch to a shared
> runtime
> > Consider it more an experiment and request for comments than a working
> product. I would be interested to hear any comments. Especially it=E2=80=
=99s
> interesting to hear from Rust folks as to how to make it more idiomatic
> Rust.
> >
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > https://lists.gnu.org/mailman/listinfo/grub-devel
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--0000000000003b538e0630f255b2
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><br><br><div class=3D"gmail_quote"><div dir=3D"ltr" =
class=3D"gmail_attr">Le sam. 22 mars 2025, 03:20, Andrew Hamilton &lt;<a hr=
ef=3D"mailto:adhamilt@gmail.com" target=3D"_blank" rel=3D"noreferrer">adham=
ilt@gmail.com</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gma=
il_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-lef=
t:1ex">Hello,<br>
<br>
Personally, I really like this idea.<br>
<br>
I&#39;m not yet a Rust programmer but I am happy to learn... and perhaps<br=
>
there are others like me that would take this as an opportunity to<br>
learn while doing something like porting a Grub module from C to Rust<br>
if we had that framework in place.<br></blockquote></div></div><div dir=3D"=
auto">This is more complicated than it seems. Mainly for 2 reasons:</div><d=
iv dir=3D"auto">1. For i386-pc core with part_msdos+biosdisk+&lt;simple fil=
esystem&gt; has to fit into 31K (compressed) of an old MBR gap. Simple prog=
rams in Rust even stripped clock in 10-50K. Idk if this can be reduced some=
how.</div><div dir=3D"auto">2. ia64 has no rust AFAICT. I&#39;m unsure what=
 to do with it. Whether to drop ia64 is an interesting question that would =
need to be discussed separately.</div><div dir=3D"auto">3. Sparc64 allocate=
s only about 1M of heap. Idk if it&#39;s enough for Rust. Sparc64 has more =
RAM than this even in the most restricted scenario but we need to figure ou=
t MMU if we want more heap</div><div dir=3D"auto"><br></div><div dir=3D"aut=
o">Neither however prevents from creating new code in rust or to port some =
modules to C.</div><div dir=3D"auto">New filesystem sounds like a perfect c=
andidate for rust. Rewriting a part map that isn&#39;t msdos (due to i386-p=
c) or gpt (due to ia64) is also a possibility</div><div dir=3D"auto"><div c=
lass=3D"gmail_quote"><blockquote class=3D"gmail_quote" style=3D"margin:0 0 =
0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
<br>
It seems like a nice way to hopefully eliminate or reduce certain<br>
kinds of bugs as well.<br>
<br>
It may also be a nice opportunity to make some common processes with<br>
the Rust community like perhaps using rustfmt as the coding standard<br>
to reduce burden on developers and maintainers to deal with formatting<br>
and focus on functionality.<br></blockquote></div></div><div dir=3D"auto">D=
o you know how to bring them in? Already at current stage their expertise i=
s valuable in order to get an idiomatic Rust.</div><div dir=3D"auto"><div c=
lass=3D"gmail_quote"><blockquote class=3D"gmail_quote" style=3D"margin:0 0 =
0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
<br>
I like that you have a small demo module as well in what you did, it<br>
shows a nice starting point for people wanting to take on a module if<br>
this gains traction like I hope it will.<br>
<br>
Thanks!<br>
Andrew<br>
<br>
On Fri, Mar 21, 2025 at 3:53=E2=80=AFPM Vladimir &#39;phcoder&#39; Serbinen=
ko<br>
&lt;<a href=3D"mailto:phcoder@gmail.com" rel=3D"noreferrer noreferrer" targ=
et=3D"_blank">phcoder@gmail.com</a>&gt; wrote:<br>
&gt;<br>
&gt; Hello, I was playing with adding Rust embedded in GRUB. I=E2=80=99ve p=
ushed results to 2 repos:<br>
&gt; Module goes to <a href=3D"https://github.com/phcoder/grub-rust-hello/t=
ree/master" rel=3D"noreferrer noreferrer noreferrer" target=3D"_blank">http=
s://github.com/phcoder/grub-rust-hello/tree/master</a><br>
&gt; Changes in GRUB are found at <a href=3D"https://github.com/phcoder/GRU=
B/tree/rust" rel=3D"noreferrer noreferrer noreferrer" target=3D"_blank">htt=
ps://github.com/phcoder/GRUB/tree/rust</a><br>
&gt; Notes on implementation:<br>
&gt; Only i386-pc is implemented right now but it=E2=80=99s not a technical=
 limit, just others are not implemented yet.<br>
&gt; I changed GRUB to use ET_DYN (.so) binaries as modules instead of ET_R=
EL (.o).<br>
&gt; I disabled mregparm=3D3. -Z regparm=3D3 in Rust generally works but th=
e calls to memcpy() still uses regparm=3D0 calling convention. Perhaps it=
=E2=80=99s a bug on Rust side, perhaps we need an adapter on our side.<br>
&gt; It=E2=80=99s compiled with panic=3Dabort. Unwinding panics require rus=
t_eh_personality that isn=E2=80=99t implemented yet.<br>
&gt; src/<a href=3D"http://lib.rs" rel=3D"noreferrer noreferrer noreferrer"=
 target=3D"_blank">lib.rs</a> is an example of hello world and <a href=3D"h=
ttp://grub_lib.rs" rel=3D"noreferrer noreferrer noreferrer" target=3D"_blan=
k">grub_lib.rs</a> is a grub-rust adapter. Ideally they should be in separa=
te crates<br>
&gt; Every module now pulls in rust runtime. Idk how to switch to a shared =
runtime<br>
&gt; Consider it more an experiment and request for comments than a working=
 product. I would be interested to hear any comments. Especially it=E2=80=
=99s interesting to hear from Rust folks as to how to make it more idiomati=
c Rust.<br>
&gt;<br>
&gt; _______________________________________________<br>
&gt; Grub-devel mailing list<br>
&gt; <a href=3D"mailto:Grub-devel@gnu.org" rel=3D"noreferrer noreferrer" ta=
rget=3D"_blank">Grub-devel@gnu.org</a><br>
&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"n=
oreferrer noreferrer noreferrer" target=3D"_blank">https://lists.gnu.org/ma=
ilman/listinfo/grub-devel</a><br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" rel=3D"noreferrer noreferrer" target=
=3D"_blank">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman=
/listinfo/grub-devel</a><br>
</blockquote></div></div></div>

--0000000000003b538e0630f255b2--


--===============0957020965047369707==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============0957020965047369707==--

