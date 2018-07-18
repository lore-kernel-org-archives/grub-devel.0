Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ffb9c-0004pd-2b
	for mharc-grub-devel@gnu.org; Tue, 17 Jul 2018 21:21:20 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:46598)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ffb9Z-0004pT-TF
	for grub-devel@gnu.org; Tue, 17 Jul 2018 21:21:19 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ffb9Y-0000cH-Mq
	for grub-devel@gnu.org; Tue, 17 Jul 2018 21:21:17 -0400
Received: from mail-ed1-x534.google.com ([2a00:1450:4864:20::534]:44669)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1ffb9Y-0000ax-Cq
	for grub-devel@gnu.org; Tue, 17 Jul 2018 21:21:16 -0400
Received: by mail-ed1-x534.google.com with SMTP id f23-v6so2799204edr.11
	for <grub-devel@gnu.org>; Tue, 17 Jul 2018 18:21:15 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to; 
	bh=MD6wdZMbZnzf4z6+g4ipePhd53BTyEbC/OaibR6kP3M=;
	b=p2n8CAiWDufFAJ418zd5NeirmgVgL/ZrpvgAuqfe7U+6hFa4pJUoI8CaeWl3yhAH1L
	WH7BPF/8H4wIQP1m1ORaBUNgs91/5dm9uc2WzuAbOaq3tG7dAiJM0wKXoMcKDEnKx/zq
	oOsv5dfN74HyPPqmGn1VGdwEsTs1mpa9AmK3kYt/J4WSQXYSyGDmA1qNA3t+NOdmlkBL
	hJXpn+XlZE9R9wJFiCZRCRXbvA+DAVeUOTcgttO7j6hbEvMyvCfW+z+3x6xoEofuRuXV
	/jIVu1Sgp75JXTBy6UYAi17jfvzvA0yCgnHKHDkwiXp6upqBrIqv+FqyvoIYTgXsN5Kf
	Q86Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to;
	bh=MD6wdZMbZnzf4z6+g4ipePhd53BTyEbC/OaibR6kP3M=;
	b=osSQB3crKRgTBqZCrfzcsRp3lqE2QIUDXZ8/ZKOG/suDBOuC8jnkug4VbafZ8glSY3
	nzBRE8Us37cFXptHWYseXm7rngRia/JhU6hqA1Qn78DPZSetPNBezFUlAd5OvvGu0vQT
	89VXEahif82qxZOtLJ9HQ09EpdhOZa9b7PRJTYafeu/TKTUXcV1HRQdVXkx38bkVeXUB
	wWBekOEqVQRDgdO9WFSQwbHay/V7T9xS/zs/j4YXiGdt40BDiBIJ9VZe3En/E1Os9W7+
	4YtSfwtrMysjhHlv9XOvjJf6jBe9Uvsun376DnIm40e19yogC1ATmpBVn4rUBmr+YllI
	OAxQ==
X-Gm-Message-State: AOUpUlGt3qi4pFLhOzgFhW034oSbkAwFZ/vi4ZqBmmnAXosXXAXoigSs
	fhdbBEziw+jKaQS2A2qEaLcwphrvmlWS4q7RPd5bEg==
X-Google-Smtp-Source: AAOMgpdVGhg4o08TQDUW/j11S9QrIdGCq54ZQH5xD0hdxfewXayB+hdEPvQlN+VyPlER89jXYkO3gRTJzl88tiY4XSA=
X-Received: by 2002:a50:ace2:: with SMTP id
	x89-v6mr4823116edc.152.1531876874717; 
	Tue, 17 Jul 2018 18:21:14 -0700 (PDT)
MIME-Version: 1.0
References: <c959de88-7ead-5099-07e5-1f02b1bdeee8@gmail.com>
In-Reply-To: <c959de88-7ead-5099-07e5-1f02b1bdeee8@gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Wed, 18 Jul 2018 03:21:03 +0200
Message-ID: <CAEaD8JMRig7OaZjYCX6yzCZgYL3+rXOCevtFx0eX4tt4krjxug@mail.gmail.com>
Subject: Re: Add MD5 support
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="000000000000f50dc205713be020"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:4864:20::534
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 18 Jul 2018 01:21:19 -0000

--000000000000f50dc205713be020
Content-Type: text/plain; charset="UTF-8"

On Wed, 18 Jul 2018, 03:13 Samir Aguiar, <samirjaguiar@gmail.com> wrote:

> Hi all,
>
> We need support for MD5 passwords - which were used in grub legacy - so
> we can update to 2.x. Basically we can't migrate existing installations
> since it's one-way hashing and so on.
>
> I will start working on it, but I would like to ask you two things first:
> (1) Is it something that could be merged upstream?
> (2) Would you have any advice to give on this? Maybe someone already
> started working on it or there are some gotchas to be aware of.
>
Look at legacy_password command. It's already there

>
> Thank you in advance.
>
> Kind regards,
> Samir Aguiar
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--000000000000f50dc205713be020
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote"><div dir=3D"ltr">On Wed, 18 Jul 2018, 03=
:13 Samir Aguiar, &lt;<a href=3D"mailto:samirjaguiar@gmail.com">samirjaguia=
r@gmail.com</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=
=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">Hi all,<=
br>
<br>
We need support for MD5 passwords - which were used in grub legacy - so<br>
we can update to 2.x. Basically we can&#39;t migrate existing installations=
<br>
since it&#39;s one-way hashing and so on.<br>
<br>
I will start working on it, but I would like to ask you two things first:<b=
r>
(1) Is it something that could be merged upstream?<br>
(2) Would you have any advice to give on this? Maybe someone already<br>
started working on it or there are some gotchas to be aware of.<br></blockq=
uote></div><div>Look at legacy_password command. It&#39;s already there</di=
v><div class=3D"gmail_quote"><blockquote class=3D"gmail_quote" style=3D"mar=
gin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
<br>
Thank you in advance.<br>
<br>
Kind regards,<br>
Samir Aguiar<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div>

--000000000000f50dc205713be020--

