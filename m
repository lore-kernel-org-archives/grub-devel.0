Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id CA97BC3ABC9
	for <grub-devel@archiver.kernel.org>; Sat, 17 May 2025 01:29:31 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uG6MU-00076C-CU; Fri, 16 May 2025 21:29:14 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1uG6MT-00072y-1F
 for grub-devel@gnu.org; Fri, 16 May 2025 21:29:13 -0400
Received: from mail-ej1-x630.google.com ([2a00:1450:4864:20::630])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1uG6MP-0000cG-Vs
 for grub-devel@gnu.org; Fri, 16 May 2025 21:29:12 -0400
Received: by mail-ej1-x630.google.com with SMTP id
 a640c23a62f3a-ad228552355so476424866b.3
 for <grub-devel@gnu.org>; Fri, 16 May 2025 18:29:03 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1747445341; x=1748050141; darn=gnu.org;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=wRQCWYW6Tm/d5Uz940M2r839Ki2czgv0mLwcMmhWNao=;
 b=lstk1Unmgrx8AqffDy/06bvrPUubrLRAwu6xRgYYRXcP8ursyevrB9rwI5VpDWeX95
 0lXd6JW9echZQeDjj37m9Hh9ZmOweHnYnAckXo8BVRlXY44AdjB106PYbimWP7kLUWLA
 Q/PWbbcrG9SqQifwOtdUnMw3gmRiPWrZbfM9EyvWzh/EuOppMuEZf9GIyMHpV5xYbs+8
 X07dDAQ69GjLN0UrVCzFpwXCmKrD+n0mFtPmUF/G48woiyhK07mQ5MGy/10PdgY+3i/q
 H0dbhe6NPBRyPGQUrhVeneT0KrFfVoTOKetwbHDiJyReRUOROBhpj4u39QZIK4eMcMoM
 GoIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1747445341; x=1748050141;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=wRQCWYW6Tm/d5Uz940M2r839Ki2czgv0mLwcMmhWNao=;
 b=dOx69juokr1lWSvTKEQb3pzXcjkWpJZN/dcKAPrfmQMzk++lVhX3o6KYzsIQs1jZlm
 A+533B5BBsbyYl2BxDtVr+znkCFM+W3ukfezxvMbAZUKGDJXC4IXT3VqBmjZBlMjFIMj
 wa8wdTiT/4Wem3rHm/6EUz7ovuRMIL5RwYSsZhtLWWGLVjNdpnjz3auvqpOQy7r0zyPu
 y3L0H4GNnM2Qx5fGFNfVhmYf3C6YxXPhoPubw0Ohl+yXJ5RinTAUn3UiqGHLnnSmhFY1
 CTRUz9KvjbJctEH7j3FJxw4LTlVoRmKQF13CDCcULHdEpqZNor8eoJPn7od1LfHfvxVu
 24Uw==
X-Gm-Message-State: AOJu0YwtY3yfoCo18s+3+dzP3jXIEg/EJKyD078oFkTe8dTgA29hsM1I
 YEGUDmGADS1WVHRRdrkNnTqnDQfcq2diTShk/52Xy/wmCifd8+OkjaKN5gYJwkoyLnY2YKmuz1n
 pv5JK5DRU+R1El0tkNy4nmx2x12KsykqORMbAnWM=
X-Gm-Gg: ASbGncuNuGmyUGEdejRZlrcfFRgN9+cufunlBTEh2HAexDRgXOqZu96QE25S4I39GJ6
 ZClSFd1TGD2skl83+F6X0eA2YskdmyvGa2zwr6klhOG8HF8dknXoTN9Mm3egCQ8FN8xulj2p4YU
 5O1gYYw410fBdz1enticTPq1jaXCZFgMIsDuk=
X-Google-Smtp-Source: AGHT+IFqCiugdUfniKgPapPOcWBsLrEeFxCcbmMgtUzIYOFxDtK7NLJbcH/eUetrk4+GCyczp5COk85FRjF13kAQFEc=
X-Received: by 2002:a17:907:2d8c:b0:ad2:3d34:e2ad with SMTP id
 a640c23a62f3a-ad536bde522mr413137966b.26.1747445341214; Fri, 16 May 2025
 18:29:01 -0700 (PDT)
MIME-Version: 1.0
References: <20250503080217.12785-1-phcoder@gmail.com>
 <20250515162439.iqesd7k3gsv4pbc5@tomti.i.net-space.pl>
In-Reply-To: <20250515162439.iqesd7k3gsv4pbc5@tomti.i.net-space.pl>
From: Andrew Hamilton <adhamilt@gmail.com>
Date: Fri, 16 May 2025 20:28:50 -0500
X-Gm-Features: AX0GCFvSRKquH-DTGGzHZhM-t_ze-KObC4PptOXe91qdmcq3eYI3F4xxpLd4ViU
Message-ID: <CA+04=Dbh4VjszGBGR1YwaZyc1JCo7EwAmtRrw0LcOSoEamFQkQ@mail.gmail.com>
Subject: Re: [PATCH] ntfs: Fix attribute validation check
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Vladimir Serbinenko <phcoder@gmail.com>
Received-SPF: pass client-ip=2a00:1450:4864:20::630;
 envelope-from=adhamilt@gmail.com; helo=mail-ej1-x630.google.com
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
Content-Type: multipart/mixed; boundary="===============5921449321841470890=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============5921449321841470890==
Content-Type: multipart/alternative; boundary="000000000000d3dd0206354ad2ce"

--000000000000d3dd0206354ad2ce
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

I just sent a patch series that happens to attempt to address the same
issue being addressed here, but in a slightly different way. It should have
title:
[PATCH 1/3] fs/ntfs: Correct some NTFS regressions


Thanks,
Andrew

On Thu, May 15, 2025 at 11:25=E2=80=AFAM Daniel Kiper <dkiper@net-space.pl>=
 wrote:

> On Sat, May 03, 2025 at 08:02:07AM +0000, Vladimir Serbinenko wrote:
> > Without this fix GRUB doesn't see most of the files
> > on NTFS partition.
>
> It would be perfect if it is explained why current code is broken and
> why the fix is correct...
>
> Daniel
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--000000000000d3dd0206354ad2ce
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr">I just sent a patch series that happens t=
o attempt to address the same issue being addressed here, but in a slightly=
 different way. It should have title:<div>[PATCH 1/3] fs/ntfs: Correct some=
 NTFS regressions</div><div><br></div><div><br></div><div>Thanks,</div><div=
>Andrew</div></div></div><br><div class=3D"gmail_quote gmail_quote_containe=
r"><div dir=3D"ltr" class=3D"gmail_attr">On Thu, May 15, 2025 at 11:25=E2=
=80=AFAM Daniel Kiper &lt;<a href=3D"mailto:dkiper@net-space.pl">dkiper@net=
-space.pl</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=
=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding=
-left:1ex">On Sat, May 03, 2025 at 08:02:07AM +0000, Vladimir Serbinenko wr=
ote:<br>
&gt; Without this fix GRUB doesn&#39;t see most of the files<br>
&gt; on NTFS partition.<br>
<br>
It would be perfect if it is explained why current code is broken and<br>
why the fix is correct...<br>
<br>
Daniel<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div>

--000000000000d3dd0206354ad2ce--


--===============5921449321841470890==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============5921449321841470890==--

