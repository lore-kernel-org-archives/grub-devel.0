Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 1BBB6D12680
	for <grub-devel@archiver.kernel.org>; Tue,  5 Nov 2024 10:54:14 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t8HC8-0001SU-JJ; Tue, 05 Nov 2024 05:53:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1t8HC6-0001S2-AS
 for grub-devel@gnu.org; Tue, 05 Nov 2024 05:53:54 -0500
Received: from mail-lj1-x234.google.com ([2a00:1450:4864:20::234])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1t8HC4-0004Jr-Fu
 for grub-devel@gnu.org; Tue, 05 Nov 2024 05:53:54 -0500
Received: by mail-lj1-x234.google.com with SMTP id
 38308e7fff4ca-2fc96f9c41fso55820981fa.0
 for <grub-devel@gnu.org>; Tue, 05 Nov 2024 02:53:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1730804030; x=1731408830; darn=gnu.org;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=HuQDQHCemrCyLdlgy/AjaxCNxF3L6+v8dVsFF+1slPY=;
 b=b2MvbBwrZBjAGL82nzGdiHRNQGNVr5L0JRi6POIMqScCiSpL2eq/mJgZuAmYIWEwFT
 jIr747O4Zh8hf3vdMA65O05Lds6zJ826NUcys9XJHSbXz1vB7HHdap90W3f/4APQvFdR
 hxAu6gt/YwCP/Q4Teol1XqbdD88MDx2XG/Gcsh6BdjacBzHjqIi36pCOrjvOH9YChhJj
 0HeSnDRJLe5w/dQ5KM6h3TZUr9nlp/S+iAlvo680PIf6RGT2RRWQIoftVbxNQE+NX0p6
 GjSjJ0udtJaXdp8lXyqsc6nw9ErfKRrDPnYwo2ijtBAsEfdjdyjElsgsyClh/RlkZR/b
 6/4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1730804030; x=1731408830;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=HuQDQHCemrCyLdlgy/AjaxCNxF3L6+v8dVsFF+1slPY=;
 b=Fy1ji/6dqnGTJxRh7cayMSLSngENSpNMuzneJK39a13srbv0ZePliZd7ytZaWJ+PW5
 3E6ANr1u7eurZU9CsHPM6DGzybjbIVbPi4fkVHcrfrd4Ozd+8k4x9OJ0Qq0iU069gsji
 U17rJwx7VhsZqc7q6XlOcz8xs7XHqcvRm33AF+1H9yi5GgDJh+1eD/5n52l42poOceJr
 zINmLNyPhu2i+6xmidY5ha66m8CNRYtkCKNbEulnlJeKJFQTYGwKAbPTMdrDl2fWAbao
 +zm1a4WT/Wa7hNts1cS97ltRlo4I9l6sfMF6mJ8CUtEX5f0Hlaqw05Pc0lE4SPq57pjC
 qtGw==
X-Gm-Message-State: AOJu0Yzdsj6Upcv7Qw8b+NrxVsV8xHnPEzGGQsAPaxTKZkDiJGyHR7Cc
 AKvusjilsgTGV25ige4FWpUf2fKrYzXAuHi8uX4LjxjNO5MWKrq+NDj9WbMG0a7T5yCdivb/x5T
 Pw4xzibbGc/Uxa1E30ywqW8LsNHg/5aZv
X-Google-Smtp-Source: AGHT+IH5Mk8Rxx/46AaNkjabhxbenm3MYCUdu/OTXBC4xQY49fKhHLzBnxMFdtdutoYJ0Osg63DM64ZRWBccIo3BmsY=
X-Received: by 2002:a2e:a989:0:b0:2fb:382e:4105 with SMTP id
 38308e7fff4ca-2fdef271476mr52919151fa.11.1730804030059; Tue, 05 Nov 2024
 02:53:50 -0800 (PST)
MIME-Version: 1.0
References: <Zww3kqWiZpr_nj_d@begin>
In-Reply-To: <Zww3kqWiZpr_nj_d@begin>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Tue, 5 Nov 2024 13:53:37 +0300
Message-ID: <CAEaD8JM3Fm9pWJqq-HRSSJGivkjD=cqHO27U94pRYZ_RhD_AJw@mail.gmail.com>
Subject: Re: default entry different from timeout entry
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::234;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x234.google.com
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
Content-Type: multipart/mixed; boundary="===============6014197638214692356=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============6014197638214692356==
Content-Type: multipart/alternative; boundary="000000000000633df706262837c1"

--000000000000633df706262837c1
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Le lun. 14 oct. 2024, 00:13, Samuel Thibault <samuel.thibault@ens-lyon.org>
a =C3=A9crit :

> Hello,
>
> For the debian installation CD, when using syslinux we can set an
> on-timeout entry which is different from the default entry. This is
> quite important because we want sighted people to be able to just press
> enter to get the sighted installer, and non-sighted people to possibly
> just have to wait before getting a self-speaking installer.
>
> Would it be ok to implement this in grub?
>
How do you inform the user about this arrangement? For sighted people there
is expectation that highlighted entry will be booted automatically and also
that highlighted entry is booted on enter. It's probably just a UI problem
though and it's just a question of correct communication.

>
> Samuel
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--000000000000633df706262837c1
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><br><br><div class=3D"gmail_quote"><div dir=3D"ltr" =
class=3D"gmail_attr">Le lun. 14 oct. 2024, 00:13, Samuel Thibault &lt;<a hr=
ef=3D"mailto:samuel.thibault@ens-lyon.org">samuel.thibault@ens-lyon.org</a>=
&gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_quote" style=
=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">Hello,<b=
r>
<br>
For the debian installation CD, when using syslinux we can set an<br>
on-timeout entry which is different from the default entry. This is<br>
quite important because we want sighted people to be able to just press<br>
enter to get the sighted installer, and non-sighted people to possibly<br>
just have to wait before getting a self-speaking installer.<br>
<br>
Would it be ok to implement this in grub?<br></blockquote></div></div><div =
dir=3D"auto">How do you inform the user about this arrangement? For sighted=
 people there is expectation that highlighted entry will be booted automati=
cally and also that highlighted entry is booted on enter. It&#39;s probably=
 just a UI problem though and it&#39;s just a question of correct communica=
tion.=C2=A0</div><div dir=3D"auto"><div class=3D"gmail_quote"><blockquote c=
lass=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;=
padding-left:1ex">
<br>
Samuel<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div></div></div>

--000000000000633df706262837c1--


--===============6014197638214692356==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============6014197638214692356==--

