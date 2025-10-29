Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id F199FCCF9E9
	for <grub-devel@archiver.kernel.org>; Wed, 29 Oct 2025 10:08:12 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vE35K-0005sR-KI; Wed, 29 Oct 2025 06:07:18 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <andrea.postiglione@gmail.com>)
 id 1vE35I-0005sI-Sa
 for grub-devel@gnu.org; Wed, 29 Oct 2025 06:07:16 -0400
Received: from mail-qv1-xf33.google.com ([2607:f8b0:4864:20::f33])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <andrea.postiglione@gmail.com>)
 id 1vE35C-0004Y2-70
 for grub-devel@gnu.org; Wed, 29 Oct 2025 06:07:16 -0400
Received: by mail-qv1-xf33.google.com with SMTP id
 6a1803df08f44-87c1f61ba98so101970726d6.0
 for <grub-devel@gnu.org>; Wed, 29 Oct 2025 03:07:09 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1761732427; x=1762337227; darn=gnu.org;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=fUGa+ivoX1K2JthLbxjG6YjSjQZx47c4/jxuQJjeSiA=;
 b=aB2/1hXh7cST7c6A3SsspQBdxBTKlnRM/zT/m7hwIJI7JoYmbxC/aXiWxyghljwMes
 n3CItFw7sNNNBHvhBwBpZzIHlhTWZdZahfBAYdgYr1omXEieThhbskYzvqYJkpL71xU3
 b6dQq77K5p13IkbnYUBO8YsXppBrcIvzbvgtDBjKURYiuDrLztfuteWCn9r6Ffrl2741
 oIRjq4I7r0ZDzrb62gex9QkCFkQtPCNr/kXcr/PrkuRj9p11TedXYG4SKdAOOClV+6f2
 iQw2+NG9RW/OAVQ/kqPftsH0KouZOEhdF/bqfiqw4UE1iBJtkajO1jyT7/PcpqnZUP0u
 U/Hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1761732427; x=1762337227;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=fUGa+ivoX1K2JthLbxjG6YjSjQZx47c4/jxuQJjeSiA=;
 b=ALQhJujrCC+oTMd8uXJ/E0JBZK+RnoDZ/PRhmFT7/T9c2sNWligCxVXbRHqmqTLH10
 HIvZap0XwiC78SyFXp3Mi1LHJeuRU4GvTa8my6+bkrObyYd9l3FuZ9yH2PKZekkdh3gb
 XJNtAMrjyg+OO8GXCsZKlk9PuLPGW1Kc6Ezrj60PzYbByF/Pw7ZvUbkET4x2hDFnvLRt
 75PG0Mu+xEzhA78+r3xq+1dF0x+2F5hI0VbFpsNy0i+4UIpa3XUx5J6vLZus+3DCUPr5
 DtlNBQgTN2OGsJRz1rJbc7OGr/18I953OQUJ92aKyY3K6TnFl2UXFP934iMzWc39PONZ
 LDag==
X-Gm-Message-State: AOJu0Yy3gJVIaWGc6Oj5hd3OkV01DXXfgFr39syM9wkhw4Y5uHckY+es
 oIJS17wSiurI1VSOBYJ6UCUllRysuZhJEHEJQHIQcBOgr9fl7ocYujw2xaQy+gELnlGhDL9peXU
 eCfOdxXx0fke+ooNnBSACBfraxC5563npfFsDoWv1qw==
X-Gm-Gg: ASbGncuOMUYIxSGi59K9YcdEiop3AIAb8bjFKWkIvtfyHiiwcKYMz0kaTiZgRNRdTLk
 cS3PyRS2CpbtA/xTbWplyilxk5phfT/XSPmiPOg/Mz2IhIJqDPZnDbenkMw0pPYwaayyK6Ak/Fe
 pg4aZjxaQ/Kk5kgh/68treCGa8TN1wkC4etRMrqwNBAZm12kZEsOvncHfdqYSmLQq84I0Oqgzqk
 HanYIMoF6wbPwvbpd1bbDzU9swQg128yAfP/Y9epdwpbchxR+CWo/8oFnIq/iNxhL5ohlgLvxtG
 fhzUQOHF3cLC6ff5uPDgHXIOoUXf6w==
X-Google-Smtp-Source: AGHT+IELPqn9y5ZYXJGBw/03T8acqrJOkv2++ISsIbAYAv+0ZIOxKu3kY24Wp5yzWCVUnuv9iCanduw8iMSQKRb4CjM=
X-Received: by 2002:ad4:5f0e:0:b0:87d:f610:afe5 with SMTP id
 6a1803df08f44-88009aef2c2mr26623906d6.3.1761732427180; Wed, 29 Oct 2025
 03:07:07 -0700 (PDT)
MIME-Version: 1.0
References: <CAC276c=G6TS7kOB=3O4Pz8q8M4rFHaw21YKQ+o3_PWsLzzoGWQ@mail.gmail.com>
 <20251014141931.67vjwyxcrtqryz2u@tomti.i.net-space.pl>
In-Reply-To: <20251014141931.67vjwyxcrtqryz2u@tomti.i.net-space.pl>
From: Andrea Postiglione <andrea.postiglione@gmail.com>
Date: Wed, 29 Oct 2025 10:06:53 +0000
X-Gm-Features: AWmQ_bmDv0bN2WlMxK2KtAacRLIhJmN0Uw5otmXPhWMpP3VwrEw2uJzpP_es93U
Message-ID: <CAC276cngwEV5f27EN60ywgMB6Mtp9DOm8-2HWwvvew1LPtJQcg@mail.gmail.com>
Subject: Re: grub argon2 gpl rewrite
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org
Received-SPF: pass client-ip=2607:f8b0:4864:20::f33;
 envelope-from=andrea.postiglione@gmail.com; helo=mail-qv1-xf33.google.com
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
Content-Type: multipart/mixed; boundary="===============0725837623331653340=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============0725837623331653340==
Content-Type: multipart/alternative; boundary="00000000000082ecf60642494bef"

--00000000000082ecf60642494bef
Content-Type: text/plain; charset="UTF-8"

Hi Daniel,
I'm installing Gentoo on a laptop and will try using grub from git
master since I saw you merged. Out of curiosity, does grub-install
also work, or do I have to use grub-mkimage?


Thanks

Andrea Postiglione



Il giorno mar 14 ott 2025 alle ore 16:19 Daniel Kiper <dkiper@net-space.pl>
ha scritto:

> Hi Andrea,
>
> On Mon, Oct 13, 2025 at 06:18:38PM +0200, Andrea Postiglione wrote:
> > Hi,
> > please can you try these patch if it can help you
>
> FYI, I am looking at this patch set:
>   https://lore.kernel.org/grub-devel/20250902071805.2584-1-glin@suse.com/
>
> Please test it if you can.
>
> Daniel
>

--00000000000082ecf60642494bef
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div class=3D"gmail-QmZWSe"><div class=3D"gmail-DHcWmd"></=
div></div><div class=3D"gmail-oSioSc"><div id=3D"gmail-tw-target"><div id=
=3D"gmail-kAz1tf" class=3D"gmail-g9WsWb gmail-PZPZlf"><div class=3D"gmail-t=
w-ta-container gmail-tw-nfl" id=3D"gmail-tw-target-text-container" tabindex=
=3D"0" role=3D"text"><pre class=3D"gmail-tw-data-text gmail-tw-text-large g=
mail-tw-ta" id=3D"gmail-tw-target-text" role=3D"text" style=3D"text-align:l=
eft" tabindex=3D"-1" dir=3D"ltr" aria-label=3D"Testo tradotto: Hi Daniel,
I&#39;m installing Gentoo on a laptop and will try using grub from git mast=
er since I saw you merged. Out of curiosity, does grub-install also work, o=
r do I have to use grub-mkimage?"><span class=3D"gmail-Y2IQFc" lang=3D"en">=
Hi Daniel,
I&#39;m installing Gentoo on a laptop and will try using grub from git mast=
er since I saw you merged. Out of curiosity, does grub-install also work, o=
r do I have to use grub-mkimage?<br><br><br></span></pre><pre class=3D"gmai=
l-tw-data-text gmail-tw-text-large gmail-tw-ta" id=3D"gmail-tw-target-text"=
 role=3D"text" style=3D"text-align:left" tabindex=3D"-1" aria-label=3D"Test=
o tradotto: Hi Daniel,
I&#39;m installing Gentoo on a laptop and will try using grub from git mast=
er since I saw you merged. Out of curiosity, does grub-install also work, o=
r do I have to use grub-mkimage?"><span class=3D"gmail-Y2IQFc" lang=3D"en">=
Thanks<br></span></pre><pre class=3D"gmail-tw-data-text gmail-tw-text-large=
 gmail-tw-ta" id=3D"gmail-tw-target-text" role=3D"text" style=3D"text-align=
:left" tabindex=3D"-1" aria-label=3D"Testo tradotto: Hi Daniel,
I&#39;m installing Gentoo on a laptop and will try using grub from git mast=
er since I saw you merged. Out of curiosity, does grub-install also work, o=
r do I have to use grub-mkimage?"><span class=3D"gmail-Y2IQFc" lang=3D"en">=
Andrea Postiglione</span></pre><pre class=3D"gmail-tw-data-text gmail-tw-te=
xt-large gmail-tw-ta" id=3D"gmail-tw-target-text" role=3D"text" style=3D"te=
xt-align:left" tabindex=3D"-1" aria-label=3D"Testo tradotto: Hi Daniel,
I&#39;m installing Gentoo on a laptop and will try using grub from git mast=
er since I saw you merged. Out of curiosity, does grub-install also work, o=
r do I have to use grub-mkimage?"><span class=3D"gmail-Y2IQFc" lang=3D"en">=
<br></span></pre></div></div></div></div></div><br><div class=3D"gmail_quot=
e"><div dir=3D"ltr" class=3D"gmail_attr">Il giorno mar 14 ott 2025 alle ore=
 16:19 Daniel Kiper &lt;<a href=3D"mailto:dkiper@net-space.pl" target=3D"_b=
lank">dkiper@net-space.pl</a>&gt; ha scritto:<br></div><blockquote class=3D=
"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(2=
04,204,204);padding-left:1ex">Hi Andrea,<br>
<br>
On Mon, Oct 13, 2025 at 06:18:38PM +0200, Andrea Postiglione wrote:<br>
&gt; Hi,<br>
&gt; please can you try these patch if it can help you<br>
<br>
FYI, I am looking at this patch set:<br>
=C2=A0 <a href=3D"https://lore.kernel.org/grub-devel/20250902071805.2584-1-=
glin@suse.com/" rel=3D"noreferrer" target=3D"_blank">https://lore.kernel.or=
g/grub-devel/20250902071805.2584-1-glin@suse.com/</a><br>
<br>
Please test it if you can.<br>
<br>
Daniel<br>
</blockquote></div>

--00000000000082ecf60642494bef--


--===============0725837623331653340==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============0725837623331653340==--

