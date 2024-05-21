Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 01D64C25B74
	for <grub-devel@archiver.kernel.org>; Tue, 21 May 2024 10:37:18 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1s9MrI-0006Fd-HC; Tue, 21 May 2024 06:36:40 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1s9MrG-0006FD-PB
 for grub-devel@gnu.org; Tue, 21 May 2024 06:36:38 -0400
Received: from mail-lj1-x235.google.com ([2a00:1450:4864:20::235])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1s9MrF-0004MO-5O
 for grub-devel@gnu.org; Tue, 21 May 2024 06:36:38 -0400
Received: by mail-lj1-x235.google.com with SMTP id
 38308e7fff4ca-2e2b468ea12so46174871fa.1
 for <grub-devel@gnu.org>; Tue, 21 May 2024 03:36:36 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1716287795; x=1716892595; darn=gnu.org;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=6PU5kR/ZbAeVBdpdhbjrFFyp9F71pFrNnGTZt184Lf0=;
 b=AD4BgdJXYhdWxoljavpcDC9zIlq4QFdH9fxpFFndp3kdQUbJt/Ls1+nfpjM0L0KbW7
 7dcJrApSkYP1raDJwn/BkA0VQaegkAItL9H1BcXavXyhMmqbqhelnDDI1sDS1j1wP1zE
 u2h3v3zYqsmsJBOutQvCodGmI6g0QhgB6O2jFEc1iym6E8txNeuSLMLvr5unLEeYgeEg
 w6auL1aaarUTuTsPXe3BMfDxtXqRFf59sGZr5W3mzJbD6NNnwBl4HgowbzgjhG47Mf8/
 i6IFRMMed2+SdJQ0xUbUHjFKsDX87CuF82VsiycZql/7fSm1U4hgirgJYOYy/v1nC2qB
 CsvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1716287795; x=1716892595;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=6PU5kR/ZbAeVBdpdhbjrFFyp9F71pFrNnGTZt184Lf0=;
 b=rThMWNEUrBNTV/9gozd+1AO8KrKBcew+Efv6mx0DvE8LclIYYEcMHvSxWqh9t/L3KU
 kJbYekOZcL6ZltSow3ApIMvEN7MRhsYQa0eJ15GPcTKbfH9X/9Cz2/mLme/4KBjMZ/WD
 Rs7ec3weP6vZcn2oKqweqVEtPdiDZElD4RAHop7m2JvgWnG37hPBnGqWLx6+jWBPOvXk
 IAqxeKtHHQT2B6stHdn/OauMRnGzUay27mhqNasQiwdLwyM0AvlqzfbqRLx7fap02Wia
 Z9DYYcbcQdAc2y2iSZwzeQUVucHUoe+0lgZYj7g8K6eFStkkI9+AHkvvVmNzgt+t4VRC
 k3hg==
X-Gm-Message-State: AOJu0YyQa0gOFzAYyNYi9/ucsec+buh1FwmGKbd4Hdess9IGNFx8VIxN
 ML4wSn9O5JDtPyiYexpIT4WSFAgyXmWRqMpM3dVf0XU36RCyzHmvKk0YM4sAjl0wzr2zlKwqM/y
 pFkdkL5/DpNyrq2Tu9X2x3M78CSwuM0q4hfS7sA==
X-Google-Smtp-Source: AGHT+IFKrxNaYw6s5u9gOAOOzJqq6njuORdsasQ7ZrUAvmssxos2TSlELykRyUxgmiUDRnFvEwS8WndbBGwS7wWV7QA=
X-Received: by 2002:a05:651c:2211:b0:2e6:a1c4:4328 with SMTP id
 38308e7fff4ca-2e717193df8mr28439331fa.22.1716287794826; Tue, 21 May 2024
 03:36:34 -0700 (PDT)
MIME-Version: 1.0
References: <20240516182743.2350-1-phcoder@gmail.com>
 <20240521073230.gcfdsya6uyitbmdx@GaryLaptop>
In-Reply-To: <20240521073230.gcfdsya6uyitbmdx@GaryLaptop>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Tue, 21 May 2024 13:36:18 +0300
Message-ID: <CAEaD8JP=jHsZ7NrFHBmcuuWQAoHypbzr9wKfq1tVpFSkadjDkw@mail.gmail.com>
Subject: Re: [PATCH 1/3] Import libgcrypt 1.10.3
To: Gary Lin <glin@suse.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::235;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x235.google.com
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
Content-Type: multipart/mixed; boundary="===============7114163557879019969=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============7114163557879019969==
Content-Type: multipart/alternative; boundary="00000000000057d4e10618f464d1"

--00000000000057d4e10618f464d1
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

I think at least AUTHORS and COPYING should be included. Rest is for the
ease of update in the future.

Le mar. 21 mai 2024, 10:32, Gary Lin <glin@suse.com> a =C3=A9crit :

> Hi Vladimir,
>
> Originally, there are only cipher, mpi, and src in the libgcrypt
> directory, but the unnecessary stuff, e.g. AUTHORS, COPYING, build-aux,
> tests, etc., was added and bloated the size of the patch. Could you
> remove them and only keep the necessary files?
>
> Thanks,
>
> Gary Lin
>

--00000000000057d4e10618f464d1
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">I think at least AUTHORS and COPYING should be included. =
Rest is for the ease of update in the future.</div><br><div class=3D"gmail_=
quote"><div dir=3D"ltr" class=3D"gmail_attr">Le mar. 21 mai 2024, 10:32, Ga=
ry Lin &lt;<a href=3D"mailto:glin@suse.com">glin@suse.com</a>&gt; a =C3=A9c=
rit=C2=A0:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0=
 .8ex;border-left:1px #ccc solid;padding-left:1ex">Hi Vladimir,<br>
<br>
Originally, there are only cipher, mpi, and src in the libgcrypt<br>
directory, but the unnecessary stuff, e.g. AUTHORS, COPYING, build-aux,<br>
tests, etc., was added and bloated the size of the patch. Could you<br>
remove them and only keep the necessary files?<br>
<br>
Thanks,<br>
<br>
Gary Lin<br>
</blockquote></div>

--00000000000057d4e10618f464d1--


--===============7114163557879019969==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============7114163557879019969==--

