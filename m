Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 54F57C5B549
	for <grub-devel@archiver.kernel.org>; Tue, 27 May 2025 19:56:45 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uK0PE-0005IS-Ib; Tue, 27 May 2025 15:56:12 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1uK0PB-0005IE-7B
 for grub-devel@gnu.org; Tue, 27 May 2025 15:56:10 -0400
Received: from mail-lj1-x233.google.com ([2a00:1450:4864:20::233])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1uK0P9-00082Z-6X
 for grub-devel@gnu.org; Tue, 27 May 2025 15:56:08 -0400
Received: by mail-lj1-x233.google.com with SMTP id
 38308e7fff4ca-32a72e61a3fso2227711fa.0
 for <grub-devel@gnu.org>; Tue, 27 May 2025 12:56:06 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1748375764; x=1748980564; darn=gnu.org;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=FBhgZ94QyR8qgP9DjkW+QdjU9Hg8j787nZ1FTwXSFO8=;
 b=I58RZzZKqgo3FUj1fOk59oRZqqTIICu0q4dRpfCYkWT5paoFID7gb3wxDoZfyggpHh
 B8M3uzRjGlLf9XyFf4JSC9A/7STwQtWiJz15M5937aCdjJOraAuo6kpRVbrJzvH1ej9G
 IRLpL3fCBoKgWXsr9oU8QDo7C5FdE+bLQc/SUQYzCd+RHtluEy7s2ggNDKd1n1UEKKjk
 swkeIl64cvQttMwNQKqfUK60YoV7/vC/4Px6iOQuA48OxP6S8IHTXt202er0dfo5L1jk
 Sx+TM0988gA6L2VoE5gntZ4Mk7AWsZgh/XJwKuexa3nNMf549OgW05NrIR5MfdiafN70
 BYpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1748375764; x=1748980564;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=FBhgZ94QyR8qgP9DjkW+QdjU9Hg8j787nZ1FTwXSFO8=;
 b=PEY0PJa3cp4AaOk/xUpVTkdhDJL6/MjPNrRlKMbNc4zqQ2NsXEaSUpzj8r8FPywA6H
 6wPgPwTrIgMU5KJqWF3McXV77cBW93LFxcU687PREmgMufY35Vt2HsSeadbEAEivnKWI
 FaAYLqI74wPW1SkFvs95IRlLp8EU1Xs1oaGXUGKc3/GRhkLVM+lst4Fl+D8EcKsSLV1c
 e2xy2QZOKAhhpgFX5QKdQaMQ6G79K04BlsZB3qRNQz1z6JIwGU7DcdXU19ZWFHqLa+Nf
 eq2Lf3/ZREa2WvqUxO7yT2J70BS72DwQ5Twa84RwQCXWTRL64CcPuNp9BXapnZDIAEAb
 0eBQ==
X-Gm-Message-State: AOJu0Yx1MswpR9utu6wkllvcAnUYLtmdxNo1iqT25jMqv9V4Vjf2BX6Y
 2hhKIKS0H6z3Fe1RR4CF19vSIxJyyuGNa4/TBQZfEYMUiD4xPV4rx8M27WHURlF0VnlPshwxTJP
 FmlQvaTh6mE4IaLAiFBtwCvPi6h3axghV7fdJ
X-Gm-Gg: ASbGncujjFfUc1e+Ab35VlhKDY9B4N/CdaTPxLPp3kG6awh5GnjPhz2+3138+EBHepz
 vbU5kslcsO7kFm0NJlPjO4PXDqb4Pd/sYFVsOqAjmvqVbxB8qhNW1Ptt1Gg79+aBG+XfI47HzE9
 oK9+YYcJSY/s1DUQTQ2p67QTGfAGYcMXe98yqYM1sIOWjC
X-Google-Smtp-Source: AGHT+IHatvuO0UAynRSLrMKRjt8OZ2PkSZYedfO3I+uCDCUZfVYjtmr4SD/hTSZVAUmaKFM772a26NjclaKKl6IVf+8=
X-Received: by 2002:a2e:ae08:0:b0:32a:6c39:8939 with SMTP id
 38308e7fff4ca-32a737cba2bmr5512351fa.19.1748375763967; Tue, 27 May 2025
 12:56:03 -0700 (PDT)
MIME-Version: 1.0
References: <20250527193617.71892-1-khaliidcaliy@gmail.com>
In-Reply-To: <20250527193617.71892-1-khaliidcaliy@gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Tue, 27 May 2025 22:55:53 +0300
X-Gm-Features: AX0GCFtRRz9jHvlY3x5trQmQEkD-lTXiDWwOBU-VvpiWMRCgjxKdPv_HyWRROrk
Message-ID: <CAEaD8JPYzk8Yg3qXUA1NMq8sX5LCpFK-TSCwEVTJM=mgn5WU6g@mail.gmail.com>
Subject: Re: [RFC Discussion] Proposing an Unstable Repository for GRUB
 Development
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Khalid Ali <khaliidcaliy@gmail.com>
Received-SPF: pass client-ip=2a00:1450:4864:20::233;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x233.google.com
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
Content-Type: multipart/mixed; boundary="===============8445743624830956111=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============8445743624830956111==
Content-Type: multipart/alternative; boundary="0000000000005864c406362374fd"

--0000000000005864c406362374fd
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

I appreciate your concern about pace of development and share them. However
maintaining what is effectively 2 versions is twice as much effort and
would only slow down both versions.
We are already discussing among maintainers how we can improve the state of
affairs but don't have anything ready for announcement.

Regards
Vladimir 'phcoder' Serbinenko

Le mar. 27 mai 2025, 22:39, Khalid Ali <khaliidcaliy@gmail.com> a =C3=A9cri=
t :

> Hey GRUB community,
>
> This RFC discussion is about proposing a less stable repository alongside
> the current official one.
>
> The issue I'd like to raise is the slow pace of development. While this
> slow development helps ensure
> stability, it can also become a barrier to introducing new features, limi=
t
> opportunities for improvement,
> and reduce long term project continuity.
>
> One potential solution I'd like to propose is to fork the current mainlin=
e
> stable repository and create a
> "development" or "unstable" repository. This repository could allow
> patches from contributors to be merged more quickly after
> careful review by project reviewers, of course.
>
> This would:
>  * Encourage broader community collaboration
>  * Allow contributors to gain more development experience
>  * Help us detect and fix bugs earlier, even before the RC (Release
> Candidate) phase
>
> The idea is not to compromise on stability, but to separate stable focuse=
d
> environments (like enterprise distributions)
> from bleeding-edge development. Distributions focused on stability could
> continue using the stable branch, while bleeding-edge
> distros could test the development branch and contribute feedback earlier=
.
>
> We could forward new features and experiments to the development
> repository, while routing critical fixes and security updates directly
> to the stable repository. In other words, we need to split GRUB into LTS
> and mainline or stable and unstable just like other modern
> software projects do. Which way we do it doesn't matter; what matters is
> that we open the door for faster, more flexible development.
> If my idea isn't the best fit, I encourage others to share theirs. I woul=
d
> also like to suggest that we adopt a fixed release schedule.
>
> I'm kindly reaching out to project maintainers, contributors, and others
> involved in GRUB to hear your thoughts on this idea.
> My observations come from spending time with the project and reflecting o=
n
> how to keep it moving forward.
>
> Right now, we do an excellent job focusing on stability, bug fixes, and
> security which are all critical. But we also need to think
> about how to grow, how to innovate, and how to ensure GRUB stays strong
> into the future.
>
> Looking forward to your thoughts,
> Khaalid
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--0000000000005864c406362374fd
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div>I appreciate your concern about pace of development =
and share them. However maintaining what is effectively 2 versions is twice=
 as much effort and would only slow down both versions.=C2=A0</div><div dir=
=3D"auto">We are already discussing among maintainers how we can improve th=
e state of affairs but don&#39;t have anything ready for announcement.</div=
><div><br></div><div data-smartmail=3D"gmail_signature">Regards<br>Vladimir=
 &#39;phcoder&#39; Serbinenko<br></div></div><br><div class=3D"gmail_quote =
gmail_quote_container"><div dir=3D"ltr" class=3D"gmail_attr">Le mar. 27 mai=
 2025, 22:39, Khalid Ali &lt;<a href=3D"mailto:khaliidcaliy@gmail.com">khal=
iidcaliy@gmail.com</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=
=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padd=
ing-left:1ex">Hey GRUB community,<br>
<br>
This RFC discussion is about proposing a less stable repository alongside t=
he current official one.<br>
<br>
The issue I&#39;d like to raise is the slow pace of development. While this=
 slow development helps ensure <br>
stability, it can also become a barrier to introducing new features, limit =
opportunities for improvement, <br>
and reduce long term project continuity.<br>
<br>
One potential solution I&#39;d like to propose is to fork the current mainl=
ine stable repository and create a <br>
&quot;development&quot; or &quot;unstable&quot; repository. This repository=
 could allow patches from contributors to be merged more quickly after <br>
careful review by project reviewers, of course.<br>
<br>
This would:<br>
=C2=A0* Encourage broader community collaboration<br>
=C2=A0* Allow contributors to gain more development experience<br>
=C2=A0* Help us detect and fix bugs earlier, even before the RC (Release Ca=
ndidate) phase<br>
<br>
The idea is not to compromise on stability, but to separate stable focused =
environments (like enterprise distributions) <br>
from bleeding-edge development. Distributions focused on stability could co=
ntinue using the stable branch, while bleeding-edge <br>
distros could test the development branch and contribute feedback earlier.<=
br>
<br>
We could forward new features and experiments to the development repository=
, while routing critical fixes and security updates directly <br>
to the stable repository. In other words, we need to split GRUB into LTS an=
d mainline or stable and unstable just like other modern <br>
software projects do. Which way we do it doesn&#39;t matter; what matters i=
s that we open the door for faster, more flexible development. <br>
If my idea isn&#39;t the best fit, I encourage others to share theirs. I wo=
uld also like to suggest that we adopt a fixed release schedule.<br>
<br>
I&#39;m kindly reaching out to project maintainers, contributors, and other=
s involved in GRUB to hear your thoughts on this idea. <br>
My observations come from spending time with the project and reflecting on =
how to keep it moving forward.<br>
<br>
Right now, we do an excellent job focusing on stability, bug fixes, and sec=
urity which are all critical. But we also need to think <br>
about how to grow, how to innovate, and how to ensure GRUB stays strong int=
o the future.<br>
<br>
Looking forward to your thoughts,<br>
Khaalid<br>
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

--0000000000005864c406362374fd--


--===============8445743624830956111==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============8445743624830956111==--

