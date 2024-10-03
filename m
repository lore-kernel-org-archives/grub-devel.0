Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 4F33BCF34AD
	for <grub-devel@archiver.kernel.org>; Thu,  3 Oct 2024 14:06:23 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1swMT8-0001yf-A9; Thu, 03 Oct 2024 10:06:14 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1swMT2-0001y1-0s
 for grub-devel@gnu.org; Thu, 03 Oct 2024 10:06:09 -0400
Received: from mail-yw1-x112d.google.com ([2607:f8b0:4864:20::112d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1swMT0-0003ox-8w
 for grub-devel@gnu.org; Thu, 03 Oct 2024 10:06:07 -0400
Received: by mail-yw1-x112d.google.com with SMTP id
 00721157ae682-6e2b1b10103so7957187b3.1
 for <grub-devel@gnu.org>; Thu, 03 Oct 2024 07:06:05 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1727964365; x=1728569165; darn=gnu.org;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=NSnH4DaVPFfX7/7/I3LFCBSA6X5DZcBziIOnnsqf7mw=;
 b=mPBGEIDAJouVVZE8xqxMReEZfczQ62In9aBj/ixdH6VB6gOlS00PCNniSuK6SGaZ7c
 dxJzEjXMeRhwylMRphYT+4//U0dV2EWchAf44U8LNyYqHHBY3UFAq588qp78iCY6V1zB
 CRWyYTMXuNof/7enirlN96VAM8APhqNS+Uaee5bcX+ntI8yiSZNjshGLJOClx9c7l/Eo
 jh4FwDDaS+et6vanYlfIfYDrrxqoCUqS6IOrYtvEDfIIeuRoPupYXIXW1OimJKdIRitq
 ACJccI7o5M0lpslpZlMxjyhLcZz3zKEhILCEnzdn1L3qzY17ng6Dhc3Y1u+bO2CqJhC2
 tgBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1727964365; x=1728569165;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=NSnH4DaVPFfX7/7/I3LFCBSA6X5DZcBziIOnnsqf7mw=;
 b=ORcOZrcmfkjKbGwbXmtwNXgZ7FCE3XIUms4V9MZfKS3aGo08TiYakz5nhy9gJpNkaq
 9ytLoM0L+iAUtVKBGdRcn5Cm7wvJqxqEOor5z5bVPB1AYfufC7CCeFxbDHmaR5OczRsO
 xipJBWeLXgJBQ0c80UQc9xVLzmPng2rzpvK8iu9v09DP5CtyvoUxxR281p+G0YRTJxSV
 9rrVUwl6B7//vA/EUoiLNw49NLbp89JmIlnpU9L0ruNWP0eEZkhmkbNOalMb6sYaD/iH
 DgQk4bVZ9jIrfWv0MNJ5qo46mLNZBaF0WN+6yXtjBpuh5bSJvq3VN2LwbQkYgF0VASYg
 f9yw==
X-Gm-Message-State: AOJu0Yx9gtKRqEBLRLfE6Im4j1i6qiyP8zR7u5FrlLJF5gHkmVYBjtTi
 8zxzRGRzKlxdmWQ9d9FEleqVRSKe31qlUlIo4wiOllKiAMLIhnWi5fbH7cOf0LsdmKK3UQgyqzO
 GNSQAjFkGDksCKYw67BnvHebTCnJHUw==
X-Google-Smtp-Source: AGHT+IGp7/LrM3+Wn79clA4tbT+374LimvD7p7mDetT0wkwdhpnDdWId44fIxi6H24gsht9UjjngHFFKVei5Gtdaih0=
X-Received: by 2002:a05:690c:67c2:b0:63b:d055:6a7f with SMTP id
 00721157ae682-6e2a305a2a7mr66741057b3.38.1727964364967; Thu, 03 Oct 2024
 07:06:04 -0700 (PDT)
MIME-Version: 1.0
References: <20240818162045.4318-1-adhamilt@gmail.com>
In-Reply-To: <20240818162045.4318-1-adhamilt@gmail.com>
From: Andrew Hamilton <adhamilt@gmail.com>
Date: Thu, 3 Oct 2024 09:05:46 -0500
Message-ID: <CA+04=DaTN=73V4OpLTcc4vcQjH1tzyNa98MA-9G5S4nTV_kjxQ@mail.gmail.com>
Subject: Re: [PATCH 0/1] docs: Small Fixes for Network, Secure Boot, PXE
To: grub-devel@gnu.org
Received-SPF: pass client-ip=2607:f8b0:4864:20::112d;
 envelope-from=adhamilt@gmail.com; helo=mail-yw1-x112d.google.com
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
Content-Type: multipart/mixed; boundary="===============4236455817593636032=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============4236455817593636032==
Content-Type: multipart/alternative; boundary="0000000000002895500623930e67"

--0000000000002895500623930e67
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Any feedback on this? If needed and can make a new version against current
main branch.

Thanks,
Andrew

On Sun, Aug 18, 2024 at 11:21=E2=80=AFAM Andrew Hamilton <adhamilt@gmail.co=
m> wrote:

> Currently the GRUB Manual has a few small issues captured in bug
> reports (54480, 62004, and 65152). These are related to issues in
> documentation for environment variables "pxe_default_server",
> "pxe_default_gateway"; incorrect statement that "chainloader" does
> not support secure boot; and an issue in network boot documentation
> for the searched grub.cfg name.
>
> These issues have been updated in the grub manual (grub.texi).
>
> From user perspective, this patch improve / correct / clarify
> documentation around PXE, Secure Boot, and Network booting.
>
> Andrew Hamilton (1):
>   Correct documentation for pxe_default_server, pxe_default_gatway, and
>     pxe_blksize. Only pxe_default_server is actually used (alias for
>     net_default_server) so capture this, and remove the other two.
>     Correct documentation for secure boot with UEFI to remove statement
>     that chainloader does not work with secure boot, as this was added
>     by a previous GRUB update. Correct the documentation for the
>     grub.cfg searching via network that will be done based on a given
>     MAC address (was missing the Ethernet Type - 01).
>
>  docs/grub.texi | 35 ++++++++++++-----------------------
>  1 file changed, 12 insertions(+), 23 deletions(-)
>
>
> base-commit: b53ec06a1d6f22ffc1139cbfc0f292e4ca2da9cd
> --
> 2.39.2
>
>

--0000000000002895500623930e67
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">Any feedback on this? If needed and can make a new versio=
n against current main branch.</div><div dir=3D"auto"><br></div><div dir=3D=
"auto">Thanks,</div><div dir=3D"auto">Andrew</div><div><br><div class=3D"gm=
ail_quote"><div dir=3D"ltr" class=3D"gmail_attr">On Sun, Aug 18, 2024 at 11=
:21=E2=80=AFAM Andrew Hamilton &lt;<a href=3D"mailto:adhamilt@gmail.com">ad=
hamilt@gmail.com</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" =
style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">Cur=
rently the GRUB Manual has a few small issues captured in bug <br>
reports (54480, 62004, and 65152). These are related to issues in<br>
documentation for environment variables &quot;pxe_default_server&quot;,<br>
&quot;pxe_default_gateway&quot;; incorrect statement that &quot;chainloader=
&quot; does<br>
not support secure boot; and an issue in network boot documentation<br>
for the searched grub.cfg name.<br>
<br>
These issues have been updated in the grub manual (grub.texi).<br>
<br>
From user perspective, this patch improve / correct / clarify<br>
documentation around PXE, Secure Boot, and Network booting.<br>
<br>
Andrew Hamilton (1):<br>
=C2=A0 Correct documentation for pxe_default_server, pxe_default_gatway, an=
d<br>
=C2=A0 =C2=A0 pxe_blksize. Only pxe_default_server is actually used (alias =
for<br>
=C2=A0 =C2=A0 net_default_server) so capture this, and remove the other two=
.<br>
=C2=A0 =C2=A0 Correct documentation for secure boot with UEFI to remove sta=
tement<br>
=C2=A0 =C2=A0 that chainloader does not work with secure boot, as this was =
added<br>
=C2=A0 =C2=A0 by a previous GRUB update. Correct the documentation for the<=
br>
=C2=A0 =C2=A0 grub.cfg searching via network that will be done based on a g=
iven<br>
=C2=A0 =C2=A0 MAC address (was missing the Ethernet Type - 01).<br>
<br>
=C2=A0docs/grub.texi | 35 ++++++++++++-----------------------<br>
=C2=A01 file changed, 12 insertions(+), 23 deletions(-)<br>
<br>
<br>
base-commit: b53ec06a1d6f22ffc1139cbfc0f292e4ca2da9cd<br>
-- <br>
2.39.2<br>
<br>
</blockquote></div></div>

--0000000000002895500623930e67--


--===============4236455817593636032==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============4236455817593636032==--

