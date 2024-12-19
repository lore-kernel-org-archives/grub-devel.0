Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 8235CE77184
	for <grub-devel@archiver.kernel.org>; Thu, 19 Dec 2024 21:07:08 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tONjI-0007K3-53; Thu, 19 Dec 2024 16:06:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1tONjF-0007Iy-IG
 for grub-devel@gnu.org; Thu, 19 Dec 2024 16:06:42 -0500
Received: from mail-yb1-xb2b.google.com ([2607:f8b0:4864:20::b2b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1tONjE-0007Az-43
 for grub-devel@gnu.org; Thu, 19 Dec 2024 16:06:41 -0500
Received: by mail-yb1-xb2b.google.com with SMTP id
 3f1490d57ef6-e39779a268bso1121452276.1
 for <grub-devel@gnu.org>; Thu, 19 Dec 2024 13:06:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1734642398; x=1735247198; darn=gnu.org;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=I8yKQjJvFcP5yWU9hKYVLxPckNAufK6wVLcl+HrxhEg=;
 b=m0OWQ3qGPfW5YBxUIvSl/GGUFzytog/O5wzz24/YCgJ64Z6jOj0aWVWqA/rcI4JBKJ
 8QVX4CMZnGVRE/8DX3MY6wNyzuKoXkucFNFo+VYMkyfEdLS1r5qU32+bqS5OX3CvvJAI
 IYnLyAQMoMiiJ8YQT7cx7R1CQearG63PxIgDvVK227b3WoxL1olGcJTZeRQW4blfHPer
 mjiqRa9PDf2+YfQgYJkGwjK7IUyTDx3dK5jCnZa4UlucXCaqBSdSqEFsJBdUaMO8BGGm
 ZYsfdwEF0SM3JrlCueBEnUSrj77AE5kTIEMFuAMJu3Fc3rpzhjz7rpVIgGKiUMHSUgQR
 igSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1734642398; x=1735247198;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=I8yKQjJvFcP5yWU9hKYVLxPckNAufK6wVLcl+HrxhEg=;
 b=P6Bgp638owqejtne6Mh9vK0f9lL8SW+eyCJL7WPRqaYGm81Z2xa6wkCRw2hDYtxdmO
 qvqawUqUZEXgutRJjOEoIQIB/7FfV2mHtPKAAvjQrfYPWf25Tuiy3QZlwNZnHqkZ5ZAX
 uDpgmXOoVCa8q9gpgYmjr7rXWpp42d4xp09fIvkyxm9LloQ1Ygi2nQPrGKv5usKblqSs
 DjftPqH94RQftJpunTqFI1RtNVEvfoGL0P1RpGhGNs1sT4v5EWydSq0gCHT8plPs168p
 pTJR28bfZmmuL95RniWxP0UfKmMPxvgs3lajrGUPpR8ux3z1Y0bbf09YHnbivET+EgMr
 DIXQ==
X-Gm-Message-State: AOJu0YxA3KXf1k9jLhLDGw4XzEKccBbBUnww1F4mTeAv0gt8JsI+sIpJ
 9FH6fFgTHX1cKCAEU2ppL2B7SQvTlaGxX5Jf0P/luU0X+WOQDQC+iQYbwDSHqZMobJdbOCC582T
 9B7fStbSlrSNzGZp9Z13R1eSkBYIwb9GS
X-Gm-Gg: ASbGncuEoqa84yn2a28B5mswOc4hR6lJjlxI/nE17qwrwRFnM961MogITnKF3hIicO/
 z+SXwYLsy3ynCAeBa5lEWz3Elyd5s9ao1wPzr9b57
X-Google-Smtp-Source: AGHT+IEQOH17IP3IH2Y7N07FHKNXOBqaLXGzbPp2A2cpk0L1sXa2IA1wDgel11IINy0hgpv7h89Xg0gi6ZZ9Ib4jb9s=
X-Received: by 2002:a25:94b:0:b0:e38:259e:bddb with SMTP id
 3f1490d57ef6-e53765ae72fmr4195412276.11.1734642398401; Thu, 19 Dec 2024
 13:06:38 -0800 (PST)
MIME-Version: 1.0
References: <20241128184142.270109-1-adhamilt@gmail.com>
 <CA+04=Dbv4Z7D8u99JKr=7d17WfSrovSPTxS8LCXGmKhJCD3kpQ@mail.gmail.com>
 <Z2R7xfshCqZfkcpK@tomti.i.net-space.pl>
In-Reply-To: <Z2R7xfshCqZfkcpK@tomti.i.net-space.pl>
From: Andrew Hamilton <adhamilt@gmail.com>
Date: Thu, 19 Dec 2024 15:06:27 -0600
Message-ID: <CA+04=DbjseFFSnJKXcOKT0iBDCKgU2WCt2Vxj8_RPDTcj2-2NQ@mail.gmail.com>
Subject: Re: [PATCH 0/3] Implement virtio-net Driver Support
To: Daniel Kiper <daniel.kiper@oracle.com>
Cc: grub-devel@gnu.org
Received-SPF: pass client-ip=2607:f8b0:4864:20::b2b;
 envelope-from=adhamilt@gmail.com; helo=mail-yb1-xb2b.google.com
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
Content-Type: multipart/mixed; boundary="===============5735817561341223133=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============5735817561341223133==
Content-Type: multipart/alternative; boundary="000000000000f81fe20629a5e7fc"

--000000000000f81fe20629a5e7fc
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Sounds great, thank you and hope everyone has a happy holiday season.

- Andrew

On Thu, Dec 19, 2024 at 2:02=E2=80=AFPM Daniel Kiper <daniel.kiper@oracle.c=
om>
wrote:

> On Thu, Dec 19, 2024 at 11:32:59AM -0600, Andrew Hamilton wrote:
> > Any interest in this patch set?
>
> Yes, but due to holiday season and other things I will not be able to
> take a look at it for a few weeks. There is a chance I will have more
> time at turn of January and February. Sorry about that...
>
> Daniel
>

--000000000000f81fe20629a5e7fc
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">Sounds great, thank you and hope everyone has a happy hol=
iday season.</div><div dir=3D"auto"><br></div><div dir=3D"auto">- Andrew</d=
iv><div><br><div class=3D"gmail_quote gmail_quote_container"><div dir=3D"lt=
r" class=3D"gmail_attr">On Thu, Dec 19, 2024 at 2:02=E2=80=AFPM Daniel Kipe=
r &lt;<a href=3D"mailto:daniel.kiper@oracle.com">daniel.kiper@oracle.com</a=
>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0 0=
 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">On Thu, Dec 19, 2024 a=
t 11:32:59AM -0600, Andrew Hamilton wrote:<br>
&gt; Any interest in this patch set?<br>
<br>
Yes, but due to holiday season and other things I will not be able to<br>
take a look at it for a few weeks. There is a chance I will have more<br>
time at turn of January and February. Sorry about that...<br>
<br>
Daniel<br>
</blockquote></div></div>

--000000000000f81fe20629a5e7fc--


--===============5735817561341223133==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============5735817561341223133==--

