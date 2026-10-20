Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A83C9606A31B
	for <grub-devel@archiver.kernel.org>; Tue, 20 Oct 2026 18:41:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=RF9U03xy
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1xJElE-0003ty-Q9; Tue, 20 Oct 2026 14:40:32 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1xJEl8-0003su-BL
 for grub-devel@gnu.org; Tue, 20 Oct 2026 14:40:27 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1xJEl6-0002Fu-DE
 for grub-devel@gnu.org; Tue, 20 Oct 2026 14:40:26 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1792521621;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=6EqYtgUslmh/usoxRlwV1uwdZjf16H16vU1aCYpKKI8=;
 b=RF9U03xyEBNfLCzzCl18dOJnHkdqJOAvia0pwBUABXTKrSWAAYvQU3HXbwiRl13hUaIaFa
 QUigdyqH/4A3oWNGAxVhFhoVMKxLXkSOXJYswkg5Ie+xI38eRhQzZoLXk+lB/Bta9SRHYH
 wRL5e5tWOcPKTnCfNOICO7nDzF6csCY=
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com
 [209.85.160.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-311-BXcyR-gYMUSTZbEP_zX3HQ-1; Tue, 20 Oct 2026 18:40:12 +0000
X-MC-Unique: BXcyR-gYMUSTZbEP_zX3HQ-1
X-Mimecast-MFC-AGG-ID: BXcyR-gYMUSTZbEP_zX3HQ_1792521612
Received: by mail-qt1-f197.google.com with SMTP id
 d75a77b69052e-535252004e9so84698581cf.1
 for <grub-devel@gnu.org>; Tue, 20 Oct 2026 11:40:12 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1792521612; x=1793126412;
 h=content-type:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=6EqYtgUslmh/usoxRlwV1uwdZjf16H16vU1aCYpKKI8=;
 b=S7gAH5iaQHItS0D9hR37978XQKZFn3z5EqLMFfSud1IYYOyp3y9tsvfO3Z3CYtxcbY
 TbiMyrYS+686W0m5CuiUdrXUT8PSpGymdE+/upaeu/xVnJ0RgPKUOhoxZXkIBdREf50p
 k0wcvMIcezrsNvChIPD9CbVIxpuNjK2Rxfsc1d9zyKYqh1DvbhbPKLKR3xU7NGlnGUAZ
 u+5+9eeIFSzFC6GZ9CCAjvbkQfIyVO9qFCdZY88GypTgY2cyji1Evs5C+dKFS4Kf3TW/
 nD4De+OQ3MIHwbMbRLV3suA066eMoBKl+pngmfr9sEwEqoA6xCOG+r0SGADTnwiyzbG9
 YyLg==
X-Gm-Message-State: AFq9FYLoFBc/098HAd0FHEJ2XzR60C0mjvhnGA+QJAQ8zF0670QKUhj5
 5U6VcKJmgFukni3wB11W2tptrUJNL4OGNRiIjNGS5azEK3oVP/r4xTNHrT1YBSmDkWa4j2WGp8n
 4TwfsUOpWAh74amrX6jz5SzX3UIDRKLZ9skPHap/EFJcq8hDi7N2YVfM/p0dN58yx3zOhHuYHaM
 LhOG9ezH8LZoYnvINyIThjkZzEAiF/SsP++V8Rlw==
X-Gm-Gg: AYBFou22oFhcNi+h4QeG21zc5q7nh3Oh0eu2Px6fCaqrhuuYv5tO4YScCQeKwAM/dd5
 x/LlhKSPUYVTQ9ewa3Woyeu9tsGOK13D3VjEo5H/gXiVeI0inLZOdeV+klHS5x5ONw/OK7qQkLn
 qhpMjoRk9XcaFZYm3jLWDQsncJQCgHsJcTWl4qlU7uarNn/UVjo5s5p/+xCjFYcPIGSyl9MZZVq
 c2q5Pg2Am6uHdKIOpXvtmc6LoZhNK/b5RqNMouSHwMY9RrGljM1FF2wDzpoPQ==
X-Received: by 2002:a05:622a:550a:b0:536:6ff4:6529 with SMTP id
 d75a77b69052e-5366ff47282mr108370091cf.64.1792521611885; 
 Tue, 20 Oct 2026 11:40:11 -0700 (PDT)
X-Received: by 2002:a05:622a:550a:b0:536:6ff4:6529 with SMTP id
 d75a77b69052e-5366ff47282mr108369801cf.64.1792521611367; Tue, 20 Oct 2026
 11:40:11 -0700 (PDT)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <cover.1792500545.git.sean@starlabs.systems>
In-Reply-To: <cover.1792500545.git.sean@starlabs.systems>
Date: Tue, 20 Oct 2026 12:40:00 -0600
X-Gm-Features: AclHuK85GkdMtRGMUWFSCHhNkF0O9EupB2VxNKX37wVsMfBL0YwOYSJFVJOVOnM
Message-ID: <CACF7NTjUeF4JzAUDh4gNY8_LpDem=9cRpqmtnps1ieXfrDo4qQ@mail.gmail.com>
Subject: Re: [PATCH 0/2] term: Defer configfile clear on inactive output
 terminals
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 78gYBvbym3eIrRFhq3gVz3HHet-RNtAzyNmX0K55ywc_1792521612
X-Mimecast-Originator: redhat.com
Received-SPF: pass client-ip=170.10.129.124; envelope-from=lsandova@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -23
X-Spam_score: -2.4
X-Spam_bar: --
X-Spam_report: (-2.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.329,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001,
 TVD_PH_BODY_ACCOUNTS_PRE=0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
From: Leo Sandoval via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Leo Sandoval <lsandova@redhat.com>
Content-Type: multipart/mixed; boundary="===============4589110797652958938=="
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HTML_MESSAGE,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,TVD_PH_BODY_ACCOUNTS_PRE autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============4589110797652958938==
Content-Type: multipart/alternative; boundary="000000000000e5ebaf065e49f5c9"

--000000000000e5ebaf065e49f5c9
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Sean,

Contributions are now handled via Merge Requests (MR):

https://gitlab.freedesktop.org/gnu-grub/grub/-/blob/master/CONTRIBUTING

Which is : open an account and ask for verification, fork the main repo,
create a branch then open a MR based on it.

Leo



On Tue, Oct 20, 2026 at 7:34=E2=80=AFAM Sean Rhodes <sean@starlabs.systems>=
 wrote:

> A configfile can run before its target has selected visible output. On EF=
I,
> clearing immediately activates text mode and erases the firmware splash
> even
> when the target proceeds with a hidden-menu autoboot.
>
> Defer the clear on inactive output terminals until they prepare for visib=
le
> output. Active terminals retain the existing immediate-clear behaviour. T=
he
> second patch adds functional coverage for silent and nested configfiles,
> subsequent output, multiple terminals, explicit clears, empty output, and
> verbose sleep cursor ordering.
>
> Sean Rhodes (2):
>   term: Defer configfile clear per output terminal
>   tests: Exercise deferred configfile clear
>
> Sean Rhodes (2):
>   term: Defer configfile clear per output terminal
>   tests: Exercise deferred configfile clear
>
>  grub-core/Makefile.core.def           |   5 +
>  grub-core/commands/configfile.c       |   3 +-
>  grub-core/commands/sleep.c            |   4 +
>  grub-core/normal/term.c               |  35 +++
>  grub-core/term/efi/console.c          |  19 ++
>  grub-core/tests/deferred_clear_test.c | 317 ++++++++++++++++++++++++++
>  grub-core/tests/lib/functional_test.c |   1 +
>  include/grub/term.h                   |  11 +
>  8 files changed, 394 insertions(+), 1 deletion(-)
>  create mode 100644 grub-core/tests/deferred_clear_test.c
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>
>

--000000000000e5ebaf065e49f5c9
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Hi Sean,<div><br></div><div>Contributions are now handled =
via Merge Requests (MR):</div><div><br></div><div><a href=3D"https://gitlab=
.freedesktop.org/gnu-grub/grub/-/blob/master/CONTRIBUTING">https://gitlab.f=
reedesktop.org/gnu-grub/grub/-/blob/master/CONTRIBUTING</a></div><div><br><=
/div><div>Which is : open an account and ask for verification, fork the mai=
n repo, create a branch then open a MR based on it.</div><div><br></div><di=
v>Leo</div><div><br></div><div><br></div></div><br><div class=3D"gmail_quot=
e gmail_quote_container"><div dir=3D"ltr" class=3D"gmail_attr">On Tue, Oct =
20, 2026 at 7:34=E2=80=AFAM Sean Rhodes &lt;sean@starlabs.systems&gt; wrote=
:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.=
8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex">A configfile c=
an run before its target has selected visible output. On EFI,<br>
clearing immediately activates text mode and erases the firmware splash eve=
n<br>
when the target proceeds with a hidden-menu autoboot.<br>
<br>
Defer the clear on inactive output terminals until they prepare for visible=
<br>
output. Active terminals retain the existing immediate-clear behaviour. The=
<br>
second patch adds functional coverage for silent and nested configfiles,<br=
>
subsequent output, multiple terminals, explicit clears, empty output, and<b=
r>
verbose sleep cursor ordering.<br>
<br>
Sean Rhodes (2):<br>
=C2=A0 term: Defer configfile clear per output terminal<br>
=C2=A0 tests: Exercise deferred configfile clear<br>
<br>
Sean Rhodes (2):<br>
=C2=A0 term: Defer configfile clear per output terminal<br>
=C2=A0 tests: Exercise deferred configfile clear<br>
<br>
=C2=A0grub-core/Makefile.core.def=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0|=
=C2=A0 =C2=A05 +<br>
=C2=A0grub-core/commands/configfile.c=C2=A0 =C2=A0 =C2=A0 =C2=A0|=C2=A0 =C2=
=A03 +-<br>
=C2=A0grub-core/commands/sleep.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 |=
=C2=A0 =C2=A04 +<br>
=C2=A0grub-core/normal/term.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0|=C2=A0 35 +++<br>
=C2=A0grub-core/term/efi/console.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 |=C2=
=A0 19 ++<br>
=C2=A0grub-core/tests/deferred_clear_test.c | 317 +++++++++++++++++++++++++=
+<br>
=C2=A0grub-core/tests/lib/functional_test.c |=C2=A0 =C2=A01 +<br>
=C2=A0include/grub/term.h=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0|=C2=A0 11 +<br>
=C2=A08 files changed, 394 insertions(+), 1 deletion(-)<br>
=C2=A0create mode 100644 grub-core/tests/deferred_clear_test.c<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
<br>
</blockquote></div>

--000000000000e5ebaf065e49f5c9--



--===============4589110797652958938==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============4589110797652958938==--


