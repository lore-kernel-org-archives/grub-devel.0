Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E7CE4CAC5B5
	for <grub-devel@archiver.kernel.org>; Mon, 29 Sep 2025 12:06:40 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v3CdA-0005K5-P1; Mon, 29 Sep 2025 08:05:25 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1v3Ccy-0005H8-3t
 for grub-devel@gnu.org; Mon, 29 Sep 2025 08:05:13 -0400
Received: from mail-ej1-x632.google.com ([2a00:1450:4864:20::632])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1v3Cci-0002aT-QO
 for grub-devel@gnu.org; Mon, 29 Sep 2025 08:05:10 -0400
Received: by mail-ej1-x632.google.com with SMTP id
 a640c23a62f3a-b3d5088259eso200568866b.1
 for <grub-devel@gnu.org>; Mon, 29 Sep 2025 05:04:47 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1759147486; x=1759752286; darn=gnu.org;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=DoEn50MwQMd43rxievmHsGeRAavbBbcXhutmtTuCQnQ=;
 b=SPr9uM2bkmnD8LgrjbKTTIpO73Nd5Nq/jcr+5if7nicLgQfB96RaVd9cWJbyk9N6sg
 6gkE75odMB1xxwjR5oKcvwsBGpssteyPMRtEH9SXms7jHjXr8eWF84tY+ULxhVXhU8co
 mG+kqItkGuWpL9PmOkiCs9UCwUT8En9UNn69TTV3tshLkVwyVM4Yx+BIIjMyUIPgvsVV
 mZ9cHZ9Pz5XqiQjYDFdOFWFam2brPEvfiuQcJqsy0CPZnIV7xw+f3v2cLvDSCfQStw7m
 0hiU7kNJLgS/qyRvEGDSKR3odnSMag2/PIMaTDQAqEbR/tVM3MuRQ7rTzsvvDETJ1CUV
 hunw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1759147486; x=1759752286;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=DoEn50MwQMd43rxievmHsGeRAavbBbcXhutmtTuCQnQ=;
 b=HO8eN6GAontASLHdkYv8S9NxDzJs/fheTHhzL+7JrdU2qMBjLrf6c6O0TY0q6Xk9Vw
 5q4qtHb3nIzMuqnJ8qPHOldQjyzby1AMqeQ/oGQh0w3L9wCCqg3n+Te1jji/zlvHwuAr
 HO06tpj5vpnvMAr7UWotgpGDQ11ZwlmNOM3Kz+25VOW0rcwMFbicGj+Qo0i4GsYVx0EX
 I9dDOGYsek1BjBW0I9CGn0naMMrJ/fsctELIxPw6PqW8W52xCQekbpO0GSeAwzlCLljL
 5hJ3yOJY2/XuY6pBFlcd7wWqZjxPvMmSQo5ApV6IeYVAUHqNWCmSdsGoVyX+qWCtt2XF
 +9JQ==
X-Gm-Message-State: AOJu0Yzo7LY3c13SRmd6blowdeb2ysyt0m3CzCzWCZROkyMWB846zC/B
 z4FD/7Lar3ReHnGikUfew3Mev9AS2gcF2JegGmihY4LhsNgCrDwtpPjZ7Pt2BeDfho4XxQ0tzfF
 1ijt2j23KV3THyqY/OKWsWEwlKbekTPE=
X-Gm-Gg: ASbGncsp3Bz+svdcZbMzwFB+IahH/WJLHDyLpM98N2ZHqMjFPE4uh0/zwnggwgndN1j
 tgyWkdUKP3yhlYxzOZIxPMuAPz71yAvYRD+DPKlna0Ryc5rG5xz1XUyp4L8RFvt4xnzTYmx8oBa
 Bdri5BpQ0OBsRj7+BLe6rdV68dSzP7MNYAvsI87zkXLorhWJtJ4eAf46lX5aWXf+Fekn2YS6EoN
 ITCBTLEmpQKEhH1ow==
X-Google-Smtp-Source: AGHT+IF2WzOMewmIL8krZAknO+kGhqKV21TrPUgW+fLKjLoUEOFxAPbQjo0wMV4bBxaz+nnd0aGt1NgSj2hyNHvsH5w=
X-Received: by 2002:a17:907:86a9:b0:b3d:b8c3:768d with SMTP id
 a640c23a62f3a-b3db8c3a7f6mr427588666b.7.1759147485618; Mon, 29 Sep 2025
 05:04:45 -0700 (PDT)
MIME-Version: 1.0
References: <20250928142949.142548-1-adhamilt@gmail.com>
 <19993c7fe3e.11742c1c455552.7689013802903905281@zohomail.com>
In-Reply-To: <19993c7fe3e.11742c1c455552.7689013802903905281@zohomail.com>
From: Andrew Hamilton <adhamilt@gmail.com>
Date: Mon, 29 Sep 2025 07:04:34 -0500
X-Gm-Features: AS18NWBB86Zo2PgNOAE1ApWV9IKsKqyjLG85MvXCkJJn3FxdGjMNMsF7Y0EsJwc
Message-ID: <CA+04=Da9+hUCtjJ+SEbNgoJsEbzcp9EenCpLwqzRJ0GuaaD_+A@mail.gmail.com>
Subject: Re: [PATCH 0/1] Correct Video Corruption for EFI Plus Bochs
To: Askar Safin <safinaskar@zohomail.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
 "daniel.kiper" <daniel.kiper@oracle.com>, benh <benh@debian.org>, 
 bluca <bluca@debian.org>, kibi <kibi@debian.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::632;
 envelope-from=adhamilt@gmail.com; helo=mail-ej1-x632.google.com
X-Spam_score_int: -16
X-Spam_score: -1.7
X-Spam_bar: -
X-Spam_report: (-1.7 / 5.0 requ) BAYES_00=-1.9, DKIM_INVALID=0.1,
 DKIM_SIGNED=0.1, FREEMAIL_FROM=0.001, HTML_MESSAGE=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 T_SPF_TEMPERROR=0.01 autolearn=no autolearn_force=no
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
Content-Type: multipart/mixed; boundary="===============3874650498201935942=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============3874650498201935942==
Content-Type: multipart/alternative; boundary="000000000000fce527063fef7034"

--000000000000fce527063fef7034
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Thanks, I=E2=80=99ll send out a v2 this evening.

Sincerely,
Andrew

On Sun, Sep 28, 2025 at 11:43=E2=80=AFPM Askar Safin <safinaskar@zohomail.c=
om>
wrote:

>  ---- On Sun, 28 Sep 2025 18:29:48 +0400  Andrew Hamilton <
> adhamilt@gmail.com> wrote ---
>  > Disable building video_bochs for EFI x86 platforms. For EFI platforms
>  > efi_gop or efi_uga should provide the video support. Currently,
>
> Thank you! I tested your patch, and it indeed solves the issue.
> But the problem still exists if I pass "-vga cirrus" to Qemu.
> I. e. we need to disable video_cirrus, too.
>
> So, please, disable ALL video drivers, except for efi_gop and efi_uga.
>
> And this should apply to all UEFI architectures, not only to x86.
> --
> Askar Safin
> https://types.pl/@safinaskar
>
>

--000000000000fce527063fef7034
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">Thanks, I=E2=80=99ll send out a v2 this evening.</div><di=
v dir=3D"auto"><br></div><div dir=3D"auto">Sincerely,</div><div dir=3D"auto=
">Andrew</div><div><br><div class=3D"gmail_quote gmail_quote_container"><di=
v dir=3D"ltr" class=3D"gmail_attr">On Sun, Sep 28, 2025 at 11:43=E2=80=AFPM=
 Askar Safin &lt;<a href=3D"mailto:safinaskar@zohomail.com">safinaskar@zoho=
mail.com</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=3D=
"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">=C2=A0---- =
On Sun, 28 Sep 2025 18:29:48 +0400=C2=A0 Andrew Hamilton &lt;<a href=3D"mai=
lto:adhamilt@gmail.com" target=3D"_blank">adhamilt@gmail.com</a>&gt; wrote =
--- <br>
=C2=A0&gt; Disable building video_bochs for EFI x86 platforms. For EFI plat=
forms<br>
=C2=A0&gt; efi_gop or efi_uga should provide the video support. Currently,<=
br>
<br>
Thank you! I tested your patch, and it indeed solves the issue.<br>
But the problem still exists if I pass &quot;-vga cirrus&quot; to Qemu.<br>
I. e. we need to disable video_cirrus, too.<br>
<br>
So, please, disable ALL video drivers, except for efi_gop and efi_uga.<br>
<br>
And this should apply to all UEFI architectures, not only to x86.<br>
-- <br>
Askar Safin<br>
<a href=3D"https://types.pl/@safinaskar" rel=3D"noreferrer" target=3D"_blan=
k">https://types.pl/@safinaskar</a><br>
<br>
</blockquote></div></div>

--000000000000fce527063fef7034--


--===============3874650498201935942==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============3874650498201935942==--

