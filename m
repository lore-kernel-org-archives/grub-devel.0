Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id ABE60C47DDF
	for <grub-devel@archiver.kernel.org>; Thu, 25 Jan 2024 22:36:18 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rT8KG-0003Jf-79; Thu, 25 Jan 2024 17:36:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1rT8K0-0003Iw-0R
 for grub-devel@gnu.org; Thu, 25 Jan 2024 17:35:45 -0500
Received: from mail-lj1-x229.google.com ([2a00:1450:4864:20::229])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1rT8Jy-0003aE-Cb
 for grub-devel@gnu.org; Thu, 25 Jan 2024 17:35:43 -0500
Received: by mail-lj1-x229.google.com with SMTP id
 38308e7fff4ca-2cf33b909e8so11520151fa.0
 for <grub-devel@gnu.org>; Thu, 25 Jan 2024 14:35:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1706222140; x=1706826940; darn=gnu.org;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=QHRYDkv2tAwE0B/0vH9BVd2FEAyPNOMehUftm7CVnS8=;
 b=Yw77OD/W8itsR42Dg5NHC5wfzBX0rKRJbLBdDIKvLmhpGp0sn2sdZKDYBOu8Ln4aK/
 293ztwnX0SjgVG0hqy7Bgc9IQIYoucnCamKWbR6GL9dcehaeq4kBKg+gAsyhjiUNAin3
 pdYnLewlOBSsPKfDuG5eLCI2vf0fZi76D/7cQoDykcHp7XbOLC858o3pq5DWCbbh533G
 bhBhrORT0ZX/6L0E0qnznt6ekd09Y9iwzPp2y24+bq6kHA75QE/aIxI7uaWnTcG8cDoh
 GxqsVHYCl5Exn+AyAqOAAeMzCK4wgna67nLvBRn4xn77YraZwQVbIzN/bDWS1K4/Anpx
 tGnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1706222140; x=1706826940;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=QHRYDkv2tAwE0B/0vH9BVd2FEAyPNOMehUftm7CVnS8=;
 b=KLCv7uQ9ChDX8NCDIj1n03TfvybmAR62fih7nBUWmjQT1hohoo31NcynRkqDlhIJAu
 YEbQLTEPSkJwK+vEvxUjU3lCF0ptTdruPo03o/ONPoMEUb7F6fRuT27FueF/0LWjPrz7
 YbKwves3LXejgxWEovdeS7foo14F9juw4/LXK1mytWqvnQCSL4wQkYM2/XtbkzfxhOni
 hP7PDNn3FBU00tyi/vdELJijUMf/SMS5q6cDucAYAG5YHMhlYz7ijCEu2onWicn4Vi8Z
 BEQY5H1rIlE7+Pd+8GGsznnqvQ2z6CXXLAh/2a/woTAH8mkg0TjRZPNHrC7uPO7HMEQj
 Sxtg==
X-Gm-Message-State: AOJu0Yz8c7H8TSPqoFE6FhCWCQfdD1qPwpCF+y8eFYNtE8AEQBkeDhlN
 Iv8apYyWcdwfhwUE8HfC3vPrcnns+erBotH0hBLmFA5xhdGFirifNCs7UbvxaV1D6hPYUgkIbxu
 VWaM5ThHr0b+lCNsQXZj3jnpD67kVpJV61jC+/4n1
X-Google-Smtp-Source: AGHT+IFSdyuuRWr7TrlRzjriEQ2c/mpOK0jKSMBt8xNG87nKVe+LxCfcqPXZGrhVC1pZog+N+8LSVgjdH9WE6CzKrsU=
X-Received: by 2002:a2e:b178:0:b0:2cf:1764:891d with SMTP id
 a24-20020a2eb178000000b002cf1764891dmr7836ljm.1.1706222140115; Thu, 25 Jan
 2024 14:35:40 -0800 (PST)
MIME-Version: 1.0
References: <20240120025251.967183-1-alec.r.brown@oracle.com>
 <20240120025251.967183-3-alec.r.brown@oracle.com>
 <CAAfJHtr7XAVWkOkYF0DG+EWm1qEHbdhw8UXzjdmA8Z9Dm1REnA@mail.gmail.com>
 <20240123144245.sagyh5gwtmdy6ct7@tomti.i.net-space.pl>
In-Reply-To: <20240123144245.sagyh5gwtmdy6ct7@tomti.i.net-space.pl>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 26 Jan 2024 01:35:30 +0300
Message-ID: <CAEaD8JMYbNbLKxm0zRz0LwMU27BCjjx_kjfRiS7AfmxXMTmc3w@mail.gmail.com>
Subject: Re: [PATCH 2/3] osdep/unix/getroot.c: Clean up redundant code
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::229;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x229.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
Content-Type: multipart/mixed; boundary="===============7692853744902304312=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============7692853744902304312==
Content-Type: multipart/alternative; boundary="00000000000091d08f060fccccad"

--00000000000091d08f060fccccad
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Le mar. 23 janv. 2024, 17:44, Daniel Kiper <dkiper@net-space.pl> a =C3=A9cr=
it :

> Mate,
>
> Next time please respond to all people/addresses in the original
> email...
>
> On Mon, Jan 22, 2024 at 02:09:38PM +0000, Mate Kukri wrote:
> > Dear Alec, and grub-devel,
> >
> > I haven't checked the specific code in question, but do we really want
> > to be removing such null-assignments? (Thinking about multiple patches
> > exactly like this).
> >
> > In correct code, they are of course redundant by definition, however
> > their intended purpose is that if the code happens to be incorrect,
> > they turn use-after-free bugs into zero page accesses.
> >
> > Since static analysis of a language like C is inherently conservative,
> > it is entirely possible that it is detecting the redundant assignment,
> > but not the use after free it would have prevented.
>
> We know the Coverity makes mistakes. So, we carefully check its reports.
> These ones are not exceptions. Here the Coverity is correct and it is
> safe to remove redundant code. I expect somebody was changing the code
> at some point and forgot to drop surplus assignments.
>
Nope. It was to keep an invariant and ensure we don't double-free

--00000000000091d08f060fccccad
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><br><br><div class=3D"gmail_quote"><div dir=3D"ltr" =
class=3D"gmail_attr">Le mar. 23 janv. 2024, 17:44, Daniel Kiper &lt;<a href=
=3D"mailto:dkiper@net-space.pl">dkiper@net-space.pl</a>&gt; a =C3=A9crit=C2=
=A0:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;=
border-left:1px #ccc solid;padding-left:1ex">Mate,<br>
<br>
Next time please respond to all people/addresses in the original<br>
email...<br>
<br>
On Mon, Jan 22, 2024 at 02:09:38PM +0000, Mate Kukri wrote:<br>
&gt; Dear Alec, and grub-devel,<br>
&gt;<br>
&gt; I haven&#39;t checked the specific code in question, but do we really =
want<br>
&gt; to be removing such null-assignments? (Thinking about multiple patches=
<br>
&gt; exactly like this).<br>
&gt;<br>
&gt; In correct code, they are of course redundant by definition, however<b=
r>
&gt; their intended purpose is that if the code happens to be incorrect,<br=
>
&gt; they turn use-after-free bugs into zero page accesses.<br>
&gt;<br>
&gt; Since static analysis of a language like C is inherently conservative,=
<br>
&gt; it is entirely possible that it is detecting the redundant assignment,=
<br>
&gt; but not the use after free it would have prevented.<br>
<br>
We know the Coverity makes mistakes. So, we carefully check its reports.<br=
>
These ones are not exceptions. Here the Coverity is correct and it is<br>
safe to remove redundant code. I expect somebody was changing the code<br>
at some point and forgot to drop surplus assignments.<br></blockquote></div=
></div><div dir=3D"auto">Nope. It was to keep an invariant and ensure we do=
n&#39;t double-free=C2=A0</div></div>

--00000000000091d08f060fccccad--


--===============7692853744902304312==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============7692853744902304312==--

