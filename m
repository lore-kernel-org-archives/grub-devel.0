Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D5671C282C6
	for <grub-devel@archiver.kernel.org>; Fri, 28 Feb 2025 15:58:32 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1to2kU-00042b-Mq; Fri, 28 Feb 2025 10:58:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1to2kS-00040K-3j
 for grub-devel@gnu.org; Fri, 28 Feb 2025 10:58:00 -0500
Received: from mail-ed1-x536.google.com ([2a00:1450:4864:20::536])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1to2kP-0007Dw-JV
 for grub-devel@gnu.org; Fri, 28 Feb 2025 10:57:59 -0500
Received: by mail-ed1-x536.google.com with SMTP id
 4fb4d7f45d1cf-5ded6c31344so2840741a12.1
 for <grub-devel@gnu.org>; Fri, 28 Feb 2025 07:57:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1740758274; x=1741363074; darn=gnu.org;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=C3rI9ddqGHFkCaIDiEzm8TMYTCWNxIF3Kme5P4vxhJc=;
 b=ZPuuF8aIDox358e9PC/jxN2my542lZmsOikDwIU7QxGXf/0NYZ9Fg4yywt2Mdm6oh7
 k43lghPYtvEbj8wsieVd07c+11w6IpyJ9275SWCEOSZBTph64DvM4KgXyqGJ0mRjJmtk
 6KFeS7qJiZB2GviuYlaw0TUo44XN5LqDS4yHq50NSy4tCXWA+N2o1jIQdxvcPZTw/1VD
 rpMnn4NAD/LJqGZPm8RkqEuq1/+72Ncx9x83+vo+71AERGtHL35BwScjpx2moywjThqn
 W0OHyzRSpPWTIF8ha/LL9JbZ5YHhKpRzuqtPAlr8Our3/qAkPZdHkCPuA+SuhLOkAG4O
 i6gg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1740758274; x=1741363074;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=C3rI9ddqGHFkCaIDiEzm8TMYTCWNxIF3Kme5P4vxhJc=;
 b=pwcoF3Wi+cIrtJq6ENy4xTxnZIb/koCdAqqmKOuCTnXupkr/aexfXjS8yxmzDWIIvC
 roW6EFMujpgO7BZbpcebeguvR0HWL0SboFEYFuxQ0zyE+AIQEHniCClLj4cMmgqhodeI
 /4RgDrjDCkgXPNEMwa7dRYv7fu0QzhOkc2BSCBrxng9WuKMP5r5Qsbg8gwWCQci0nhXr
 afiTjIScQp4a3wgHmwWAm8K+I1EPfEnPjLU0ajyDg4pAFGWU4UYscRM+nynKNwXnEsTY
 olSAG5XktDVxg4doDWdTlgHQg/pImh1WOGmTwlDo5fnRsJ5isQIZeqDjOOpYOlaB4Jrx
 qeQQ==
X-Forwarded-Encrypted: i=1;
 AJvYcCUt+DZn5KWlQt3ApORHlOUgnd9xQRcf2VxAANGt52Z1pK46KfG5g8IdcRCHpcLgGWZYX0f6X8MoWzAR@gnu.org
X-Gm-Message-State: AOJu0YzVfhLwNXh0T3UwqR9y1kp8AdF3Jn1wt+zjNSjVAoKYHyzTLefW
 xjWS2ToTq2dpQfxbkYD9p121oxLPTyQYH/8wjHvVUVC1fQVRfVVofAiYabE3G0P9/ro5eU83Rr2
 +9zfIlxOVQMWbyfZhpOhYO6qRGZnZXiFV
X-Gm-Gg: ASbGncuDQ0/JkSDSsJBff0CNAdRUadR5FBDZnBQB33tjSod+5k1XN4YU+a8BVGe2PjU
 XoCbI2g4CLXyQlJPyM6OiCapH6T7ZAHgrTymUpIqskUQf1ZvmcH73t2AoJX8MPCPdTmfpWFtGe1
 rCK3Fap0WMV/1zqaViwlrUmWvkCaO5GY+ssmOBuUVksg==
X-Google-Smtp-Source: AGHT+IH6mPZuFBDUTCMYBSY5Wim+vQLH4S74UtsDsfbaF3b9ib/7Td7OF3K4yypyz3fF7uihWOQkxgpNeAz9WkolChY=
X-Received: by 2002:a05:6402:849:b0:5e0:8c55:50d with SMTP id
 4fb4d7f45d1cf-5e4d6adc6a1mr7396853a12.14.1740758274090; Fri, 28 Feb 2025
 07:57:54 -0800 (PST)
MIME-Version: 1.0
References: <CA+04=DYOL31h7ymS7ZmJEhH1bep7JykuF3=+Sisqq0cNnTjx_g@mail.gmail.com>
 <Z8G7Hp/FZ+fAqO/l@tomti.i.net-space.pl>
In-Reply-To: <Z8G7Hp/FZ+fAqO/l@tomti.i.net-space.pl>
From: Andrew Hamilton <adhamilt@gmail.com>
Date: Fri, 28 Feb 2025 10:57:42 -0500
X-Gm-Features: AQ5f1JpS3f0pgXEdJ7lRuIdp4ma8xBo-tDmyeIBbC6b_VcKPlV5Lnpg7ODtKqro
Message-ID: <CA+04=Dbvj_u4Z7e57XZPubL=oHLf8FWV7rg6BJZwS1KKdz_REg@mail.gmail.com>
Subject: Re: Feedback Request: Implement Fuzzers and Add to OSS-Fuzz
To: Daniel Kiper <daniel.kiper@oracle.com>
Cc: Daniel Axtens <dja@axtens.net>, Lidong Chen <lidong.chen@oracle.com>, 
 Nils Langius <nils@langius.de>,
 The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::536;
 envelope-from=adhamilt@gmail.com; helo=mail-ed1-x536.google.com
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
Content-Type: multipart/mixed; boundary="===============4521906268373117881=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============4521906268373117881==
Content-Type: multipart/alternative; boundary="00000000000091332f062f35deed"

--00000000000091332f062f35deed
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Yes that sounds great, I am back from vacation just now so will be
generally free any time between 0800 and 2100 Central Standard Time.

Thanks,
Andrew
On Fri, Feb 28, 2025 at 7:33=E2=80=AFAM Daniel Kiper <daniel.kiper@oracle.c=
om>
wrote:

> Adding Daniel Axtens, Lidong and Nils...
>
> On Thu, Feb 27, 2025 at 01:22:15PM -0500, Andrew Hamilton wrote:
> > Hello,
> >
> > I=E2=80=99m looking for feedback on whether there would be project inte=
rest /
> support
> > on me creating an initial fuzz test suite for some core GRUB functions
> and then
> > integrating these fuzzers into the OSS-Fuzz project that would run them
> and
> > automate bug reporting to project owners / maintainers on some predefin=
ed
> > periodic basis.
> > https://github.com/google/oss-fuzz
> >
> > Fuzzing helps find program correctness issues like out of bounds
> accesses, use
> > after free, crashes, etc. that can sometimes be used for malicious
> purposes.
> >
> > To get a sense of what a fuzzer suite looks like you could reference an
> > existing project integrated into oss-fuzz like GNUTLS:
> > https://gitlab.com/gnutls/gnutls/-/tree/master/fuzz?ref_type=3Dheads
> >
> > There is some project setup as well in the oss-fuzz repo similar to:
> > https://github.com/google/oss-fuzz/tree/master/projects/gnutls
> >
> > If there is favorable feedback I would perform the following general
> steps:
> > 1. Identify core GRUB functions to fuzz first (likely those usable in
> lockdown
> > and seen as most likely to be widely used at first, and that are seen a=
s
> a
> > possible source of untrusted input).
> > 2. In a private fork of GRUB (with core GRUB maintainers invited):
> >   a. Get a fuzz target added to the build system.
> >   b. Implement fuzzers for the core features.
> >   c. Fix issues identified by the fuzzers, if any.
> >   d. Create docs around how to build the fuzzers, run them, and locally
> > troubleshoot issues
> >    e. Submit patches to the maintainers and (if not sensitive due to
> uncovered
> > vulnerabilities) to this mailing list for review.
> >    f. With maintainers support, get the fuzzers merged to GRUB mainline=
.
> > 3. Open a new project request in the oss-fuzz repo following their
> > documentation:
> >      a.
> https://github.com/google/oss-fuzz/blob/master/docs/getting-started/accep=
ting_new_projects.md
> >      b.
> https://google.github.io/oss-fuzz/getting-started/new-project-guide/
> > 4. If the project approves I=E2=80=99d be willing to serve as the maint=
ainer of
> the
> > fuzzing and oss-fuzz components to ensure build failures are corrected
> and
> > newly identified issues are worked and triaged.
> > 5. Over time we can work to improve code coverage via the fuzzers.
> >
> >
> > Pros:
> > 1. Increase the code robustness
> > 2. Quickly find robustness issues caused by future changes
> > Cons:
> > 1. Requires up front development to get going- I=E2=80=99m happy to do =
as much
> of this
> > as I can but it will require support from the busy project maintainers
> for
> > reviews and such
> > 2. Requires staying on top of new fuzz failures prior to the oss-fuzz
> > disclosure deadline (I=E2=80=99m happy to support this as much as I can=
) - ref
> >
> https://google.github.io/oss-fuzz/getting-started/bug-disclosure-guidelin=
es/
> >
> > Please let me know your thoughts.
>
> I think this is good idea!
>
> May I ask you to work with Daniel Axtens, Lidong and Nils on this?
> They were or are looking at the GRUB fuzzing. So, it would be good
> join the forces. I think it would be nice to setup a call when all
> of you are OK to work on the project...
>
> Daniel
>

--00000000000091332f062f35deed
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">Yes that sounds great, I am back from vacation just now s=
o will be generally free any time between 0800 and 2100 Central Standard Ti=
me.=C2=A0</div><div dir=3D"auto"><br></div><div dir=3D"auto">Thanks,</div><=
div dir=3D"auto">Andrew<br><div class=3D"gmail_quote gmail_quote_container"=
 dir=3D"auto"><div dir=3D"ltr" class=3D"gmail_attr">On Fri, Feb 28, 2025 at=
 7:33=E2=80=AFAM Daniel Kiper &lt;<a href=3D"mailto:daniel.kiper@oracle.com=
">daniel.kiper@oracle.com</a>&gt; wrote:<br></div><blockquote class=3D"gmai=
l_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left=
:1ex">Adding Daniel Axtens, Lidong and Nils...<br>
<br>
On Thu, Feb 27, 2025 at 01:22:15PM -0500, Andrew Hamilton wrote:<br>
&gt; Hello,<br>
&gt;<br>
&gt; I=E2=80=99m looking for feedback on whether there would be project int=
erest / support<br>
&gt; on me creating an initial fuzz test suite for some core GRUB functions=
 and then<br>
&gt; integrating these fuzzers into the OSS-Fuzz project that would run the=
m and<br>
&gt; automate bug reporting to project owners / maintainers on some predefi=
ned<br>
&gt; periodic basis.<br>
&gt; <a href=3D"https://github.com/google/oss-fuzz" rel=3D"noreferrer" targ=
et=3D"_blank">https://github.com/google/oss-fuzz</a><br>
&gt;<br>
&gt; Fuzzing helps find program correctness issues like out of bounds acces=
ses, use<br>
&gt; after free, crashes, etc. that can sometimes be used for malicious pur=
poses.=C2=A0<br>
&gt;<br>
&gt; To get a sense of what a fuzzer suite looks like you could reference a=
n<br>
&gt; existing project integrated into oss-fuzz like GNUTLS:<br>
&gt; <a href=3D"https://gitlab.com/gnutls/gnutls/-/tree/master/fuzz?ref_typ=
e=3Dheads" rel=3D"noreferrer" target=3D"_blank">https://gitlab.com/gnutls/g=
nutls/-/tree/master/fuzz?ref_type=3Dheads</a><br>
&gt;<br>
&gt; There is some project setup as well in the oss-fuzz repo similar to:<b=
r>
&gt; <a href=3D"https://github.com/google/oss-fuzz/tree/master/projects/gnu=
tls" rel=3D"noreferrer" target=3D"_blank">https://github.com/google/oss-fuz=
z/tree/master/projects/gnutls</a><br>
&gt;<br>
&gt; If there is favorable feedback I would perform the following general s=
teps:<br>
&gt; 1. Identify core GRUB functions to fuzz first (likely those usable in =
lockdown<br>
&gt; and seen as most likely to be widely used at first, and that are seen =
as a<br>
&gt; possible source of untrusted input).<br>
&gt; 2. In a private fork of GRUB (with core GRUB maintainers invited):<br>
&gt; =C2=A0 a. Get a fuzz target added to the build system.<br>
&gt; =C2=A0 b. Implement fuzzers for the core features.<br>
&gt; =C2=A0 c. Fix issues identified by the fuzzers, if any.<br>
&gt; =C2=A0 d.=C2=A0Create docs around how to build the fuzzers, run them, =
and locally<br>
&gt; troubleshoot issues<br>
&gt; =C2=A0 =C2=A0e.=C2=A0Submit patches to the maintainers and (if not sen=
sitive due to uncovered<br>
&gt; vulnerabilities) to this mailing list for review.<br>
&gt; =C2=A0 =C2=A0f. With maintainers support, get the fuzzers merged to GR=
UB mainline.<br>
&gt; 3. Open a new project request in the oss-fuzz repo following their<br>
&gt; documentation:<br>
&gt; =C2=A0 =C2=A0 =C2=A0a.=C2=A0<a href=3D"https://github.com/google/oss-f=
uzz/blob/master/docs/getting-started/accepting_new_projects.md" rel=3D"nore=
ferrer" target=3D"_blank">https://github.com/google/oss-fuzz/blob/master/do=
cs/getting-started/accepting_new_projects.md</a><br>
&gt; =C2=A0 =C2=A0 =C2=A0b.=C2=A0<a href=3D"https://google.github.io/oss-fu=
zz/getting-started/new-project-guide/" rel=3D"noreferrer" target=3D"_blank"=
>https://google.github.io/oss-fuzz/getting-started/new-project-guide/</a><b=
r>
&gt; 4. If the project approves I=E2=80=99d be willing to serve as the main=
tainer of the<br>
&gt; fuzzing and oss-fuzz components to ensure build failures are corrected=
 and<br>
&gt; newly identified issues are worked and triaged.<br>
&gt; 5. Over time we can work to improve code coverage via the fuzzers.<br>
&gt;<br>
&gt;<br>
&gt; Pros:<br>
&gt; 1. Increase the code robustness<br>
&gt; 2. Quickly find robustness issues caused by future changes<br>
&gt; Cons:<br>
&gt; 1. Requires up front development to get going- I=E2=80=99m happy to do=
 as much of this<br>
&gt; as I can but it will require support from the busy project maintainers=
 for<br>
&gt; reviews and such<br>
&gt; 2. Requires staying on top of new fuzz failures prior to the oss-fuzz<=
br>
&gt; disclosure deadline (I=E2=80=99m happy to support this as much as I ca=
n) - ref=C2=A0<br>
&gt; <a href=3D"https://google.github.io/oss-fuzz/getting-started/bug-discl=
osure-guidelines/" rel=3D"noreferrer" target=3D"_blank">https://google.gith=
ub.io/oss-fuzz/getting-started/bug-disclosure-guidelines/</a><br>
&gt;<br>
&gt; Please let me know your thoughts.<br>
<br>
I think this is good idea!<br>
<br>
May I ask you to work with Daniel Axtens, Lidong and Nils on this?<br>
They were or are looking at the GRUB fuzzing. So, it would be good<br>
join the forces. I think it would be nice to setup a call when all<br>
of you are OK to work on the project...<br>
<br>
Daniel<br>
</blockquote></div></div>

--00000000000091332f062f35deed--


--===============4521906268373117881==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============4521906268373117881==--

