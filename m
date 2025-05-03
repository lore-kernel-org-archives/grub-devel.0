Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 97324C369D9
	for <grub-devel@archiver.kernel.org>; Sat,  3 May 2025 13:40:56 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uBD6V-0000lu-RP; Sat, 03 May 2025 09:40:31 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1uBD6U-0000kQ-AS
 for grub-devel@gnu.org; Sat, 03 May 2025 09:40:30 -0400
Received: from mail-lj1-x22a.google.com ([2a00:1450:4864:20::22a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1uBD6S-0002Vr-86
 for grub-devel@gnu.org; Sat, 03 May 2025 09:40:30 -0400
Received: by mail-lj1-x22a.google.com with SMTP id
 38308e7fff4ca-30c44a87b9cso22883681fa.3
 for <grub-devel@gnu.org>; Sat, 03 May 2025 06:40:27 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1746279625; x=1746884425; darn=gnu.org;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=lTJXluhpeLrhYCJ9imFFHGIfwZedFGRVCqvHh9/Kt9M=;
 b=Nz/k8JBEIjisiYxy/JfVHy5FhYMT1Z1Rt923Nkv+3Evv2EEgiVs7dtR1PKmlK2q/8X
 QoEk10kbPLkGmY6n6lYxwo8/mFRDdfQlakGHPXFiyrwOD95XPyqbt7Kywiui85U/0VUH
 +ptUSZhe4AZXu3ymVHsWH9kSXgh4RBxKYhZEgysZWExZ5+LC9v9tZBE3/0dmWemMsG4E
 BAXMlmUif8VU4sObHzPNEhxsxcWJ6u5WGW4ZdWgzlcudv9EDDjY16+ddt3PaHJn9PXyA
 t0YWmhiTZWfcgoesAfDM7yWOOjRRf7WZFlCFI5UX/YqEILlZcz1tuWhgzjaTM0iC//yo
 bcsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1746279625; x=1746884425;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=lTJXluhpeLrhYCJ9imFFHGIfwZedFGRVCqvHh9/Kt9M=;
 b=PrFOE1Aj9OOhTAeHMHFjWuSfCOKAQSXxfqALKScbv4E0poIcjImCqqos3lyD9zwdLn
 7Klx7/M5UhOWNjGK9x6N5KVlXAhuKfoA2jqQ/9CM0d+hduwC6ZugNqCjaIsnAmuVho+Q
 7dqD5DMs5dcHNRWOXrN/xg7NNaQVNEj0ybiz9gXK/6idGcrx/NKPaYIjBB6MPSkMDEfN
 nlNnmqW8vEVU/HRRL61NEKqpj/e+wboGWTMud5UGHvRyXgVIoE4P5sQ+ezs+RdN81ppH
 a0lNN1fMe/dNJcd/GtEwMP2QwdS6+WaOFDRvf5sf3/uePPsrER+3PPnz34IzAbvgVe0j
 +S1w==
X-Gm-Message-State: AOJu0YxWNDpRmYCWBl9+Z35LXWBdk0oPVQjkGWo3BrZklbyfxAMmBJZD
 Kyo+UQI6E/IesWnhk/X8cBRMmoO+ZBBU20ZPUDyeb5D1qi1Pm/+asSvI7sX4CyQseeB+BtoSlee
 u1FN347mCSj0iaXWK79rayhj1j2xMYw==
X-Gm-Gg: ASbGncvPpfirQYbOsH23sNnc6mNEl/4Zmh95NBy3V6XaK3JV/dINPKcji9dIF2PWlxK
 5O/04vld/o7ZHcwPakcAJFrdiS+821KxS0i8UEp1xMSjzb5CajN4cPPRFJNKeacAkaDUZMC1OPM
 KsYJ1mJBprddSLfrkFv6d4A6U=
X-Google-Smtp-Source: AGHT+IFmDfmfe4OPrkSi7yZVSShhXRha3P9ND4/yOdCJQ+Nj91xzt2MgneaEZMqgkWisEO+ryEASK3IEsBPqXhshUxk=
X-Received: by 2002:a05:651c:b29:b0:30b:fd28:a771 with SMTP id
 38308e7fff4ca-3233ebe3d8emr3568861fa.0.1746279625251; Sat, 03 May 2025
 06:40:25 -0700 (PDT)
MIME-Version: 1.0
References: <20250408151425.3302110-2-phcoder@gmail.com>
 <CAAfJHtogjeL4ryamf_eGY8U-TzKZHzPkYMDf+FzMSWPzkXJYDA@mail.gmail.com>
In-Reply-To: <CAAfJHtogjeL4ryamf_eGY8U-TzKZHzPkYMDf+FzMSWPzkXJYDA@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Sat, 3 May 2025 16:40:15 +0300
X-Gm-Features: ATxdqUGnzqm2rHr7QH31iohrECe70ppxR6JAcDXR-bgfyf7hXzJc9h_uB3hcsP0
Message-ID: <CAEaD8JNZyV=L8upwk3xW5ZY8VOaJQUqXEaQdS2ZpXYi6G35tAw@mail.gmail.com>
Subject: Re: [PATCH 0/3] Use -shared compilation instead of -Wl,-r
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
Content-Type: multipart/mixed; boundary="===============6332270990515393300=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============6332270990515393300==
Content-Type: multipart/alternative; boundary="000000000000bde07806343b682a"

--000000000000bde07806343b682a
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Thanks. Fixed in the new version

Regards
Vladimir 'phcoder' Serbinenko

Le jeu. 24 avr. 2025, 18:43, Mate Kukri <mate.kukri@canonical.com> a =C3=A9=
crit :

> ia32-efi build breaks with these patches, grub-mkimage seems to be
> missing relocation type 8
>
> On Tue, Apr 8, 2025 at 4:16=E2=80=AFPM Vladimir Serbinenko <phcoder@gmail=
.com>
> wrote:
> >
> > -Wl,-r is a partial linking and this file is only intended as
> intermediate
> > result for linker, not really intended for any other use. To make them
> > usable we end up doing all the linker job twice over: in mkimage and
> > in runtime. -shared on the other hand is meant to be loaded and relocat=
ed
> > and hence it's simpler to use.
> >
> > Tested on
> > i386-pc, x86_64-efi, powerpc-ieee1275, arm-efi, riscv64-efi,
> > arm64-efi, sparc64-ieee1275, mipsel-loongson, mips-malta and
> > loongarch64-efi using qemu
> >
> > Tested on ia64-efi using ski
> > Tested on emu
> >
> > Couldn't test on riscv32 as I couldn't find riscv32-efi for qemu, or an=
y
> > board for this matter.
> >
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

--000000000000bde07806343b682a
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div>Thanks. Fixed in the new version</div><div><br></div=
><div data-smartmail=3D"gmail_signature">Regards<br>Vladimir &#39;phcoder&#=
39; Serbinenko<br></div></div><br><div class=3D"gmail_quote gmail_quote_con=
tainer"><div dir=3D"ltr" class=3D"gmail_attr">Le jeu. 24 avr. 2025, 18:43, =
Mate Kukri &lt;<a href=3D"mailto:mate.kukri@canonical.com">mate.kukri@canon=
ical.com</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_qu=
ote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex=
">ia32-efi build breaks with these patches, grub-mkimage seems to be<br>
missing relocation type 8<br>
<br>
On Tue, Apr 8, 2025 at 4:16=E2=80=AFPM Vladimir Serbinenko &lt;<a href=3D"m=
ailto:phcoder@gmail.com" target=3D"_blank" rel=3D"noreferrer">phcoder@gmail=
.com</a>&gt; wrote:<br>
&gt;<br>
&gt; -Wl,-r is a partial linking and this file is only intended as intermed=
iate<br>
&gt; result for linker, not really intended for any other use. To make them=
<br>
&gt; usable we end up doing all the linker job twice over: in mkimage and<b=
r>
&gt; in runtime. -shared on the other hand is meant to be loaded and reloca=
ted<br>
&gt; and hence it&#39;s simpler to use.<br>
&gt;<br>
&gt; Tested on<br>
&gt; i386-pc, x86_64-efi, powerpc-ieee1275, arm-efi, riscv64-efi,<br>
&gt; arm64-efi, sparc64-ieee1275, mipsel-loongson, mips-malta and<br>
&gt; loongarch64-efi using qemu<br>
&gt;<br>
&gt; Tested on ia64-efi using ski<br>
&gt; Tested on emu<br>
&gt;<br>
&gt; Couldn&#39;t test on riscv32 as I couldn&#39;t find riscv32-efi for qe=
mu, or any<br>
&gt; board for this matter.<br>
&gt;<br>
&gt;<br>
&gt; _______________________________________________<br>
&gt; Grub-devel mailing list<br>
&gt; <a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"norefer=
rer">Grub-devel@gnu.org</a><br>
&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"n=
oreferrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listi=
nfo/grub-devel</a><br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div>

--000000000000bde07806343b682a--


--===============6332270990515393300==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============6332270990515393300==--

