Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 5BCDEC4332F
	for <grub-devel@archiver.kernel.org>; Mon,  6 Nov 2023 19:44:10 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1r05Vj-0000iR-8M; Mon, 06 Nov 2023 14:43:47 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1r05Vi-0000hk-B3
 for grub-devel@gnu.org; Mon, 06 Nov 2023 14:43:46 -0500
Received: from mail-pj1-x102d.google.com ([2607:f8b0:4864:20::102d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1r05Vg-0003og-SK
 for grub-devel@gnu.org; Mon, 06 Nov 2023 14:43:46 -0500
Received: by mail-pj1-x102d.google.com with SMTP id
 98e67ed59e1d1-28098ebd5aeso4560509a91.0
 for <grub-devel@gnu.org>; Mon, 06 Nov 2023 11:43:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1699299823; x=1699904623; darn=gnu.org;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=DM5rdwb03nJEwTvlWD6+9G1TOEo7pqizt6mU5N5yBwQ=;
 b=XjSD/rK0Tb1gYCzcYC5U/zPsksyoTkx3PpfcS+XTdHptXl3nwmOGnSYPwwYVP+xvKg
 mC1hZJDQDhf3QFX7KclsaVJxP67jLViSGLKGxhW+WvTX+x+87k8OPITqoyb0GQWICWO1
 k5M/JPhmN2uqouwLzHLRe0aNstqWtAki51qameNEnC5tCk8b0szZwCHsWxrO6oS6sroX
 LYba4o9spd72SBJN/NUYE9sQXa4QMryDBzt6iuWGdWgHdyu8jU2QdjObM6O34RzBT4n+
 VSkpYAgsJYuJPtW8cKb9XYVyhE1mH1WAw5VAnG6kiq81bVR7C5m04OUHYK+yr0G5oFwW
 oMFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1699299823; x=1699904623;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=DM5rdwb03nJEwTvlWD6+9G1TOEo7pqizt6mU5N5yBwQ=;
 b=htP7cJLSnUDCKdESeguh5qmp1Z8Q09UcBFaMnDz2QX8jBKczG0M7CMF192jtcMkH93
 tjcCYI0vmRCaQTqI47cyOa1XY8dSTEujU66X7d3a/p2KHdPZh70bgUu73zdxjUesbVl6
 /Mfv2Bcn4lotn9RT//CV6pVYBVvlOdTqOysKQACAObVipITqY4Fw0uthqK88fijLycTe
 KqD0XXWSMvWA4IpnhgmpLjHh8VwoZMv4HCnWN8Hr7lqme2Tk+ewTlB3xs+OiWlDKxBMU
 9eb3rZVojhiipP2ddP8JG6SVDaoO4yodMo7Ow/+LvV00Xd2crpMRdX3Sc4BvkSpPF3J1
 V+zA==
X-Gm-Message-State: AOJu0YwmITxuTg8IidFV3/wOFwcJX2i0JUmOzWEcqpAGrVFTTZDwfdyT
 QBOy3G8tTy23WIV5PUdDYCEdliaa50SJDbbHDYT1h2dAm1FTGA==
X-Google-Smtp-Source: AGHT+IGlGE8hhqYcfx8j/BC0WBqeigx9uQlFIzjQTPIi3bO1czNoahgf6/ubbEeQffvZvZcuuJVPmkEZQMDXDS5vq5E=
X-Received: by 2002:a17:90b:3d1:b0:27f:df1e:199e with SMTP id
 go17-20020a17090b03d100b0027fdf1e199emr31137793pjb.28.1699299822782; Mon, 06
 Nov 2023 11:43:42 -0800 (PST)
MIME-Version: 1.0
References: <CAEaD8JMLsYauLmh46t8vcVTf8cdMV0LVbfOLD3+GVuAyi4-KrQ@mail.gmail.com>
 <20231106170410.bnm6lb6qz763brzk@tomti.i.net-space.pl>
In-Reply-To: <20231106170410.bnm6lb6qz763brzk@tomti.i.net-space.pl>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Mon, 6 Nov 2023 20:43:29 +0100
Message-ID: <CAEaD8JPMDTMKdAmxEQjP2zfF2y8TxQVBvs6VrvPBQrmOOo6z4A@mail.gmail.com>
Subject: Re: [PATCH] acpi: Mark MADT entries as packed.
To: Daniel Kiper <dkiper@net-space.pl>
Cc: The development of GRUB 2 <grub-devel@gnu.org>
Received-SPF: pass client-ip=2607:f8b0:4864:20::102d;
 envelope-from=phcoder@gmail.com; helo=mail-pj1-x102d.google.com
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
Content-Type: multipart/mixed; boundary="===============5661765458801841208=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============5661765458801841208==
Content-Type: multipart/alternative; boundary="0000000000004dccfc060981124e"

--0000000000004dccfc060981124e
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Le lun. 6 nov. 2023, 18:04, Daniel Kiper <dkiper@net-space.pl> a =C3=A9crit=
 :

> On Tue, Oct 31, 2023 at 08:20:14PM +0100, Vladimir 'phcoder' Serbinenko
> wrote:
> > From 9d03ab04df3b723058fb0b7c30576e1330cbad5d Mon Sep 17 00:00:00 2001
> > From: Vladimir Serbinenko <phcoder@gmail.com>
> > Date: Tue, 31 Oct 2023 18:27:19 +0100
> > Subject: [PATCH] acpi: Mark MADT entries as packed.
> >
> > No alignment is guaranteed and in fact on my ia64 sapic is aligned
> > to 4 bytes instead of 8 and causes a trap. It affects only rarely used
> > lsacpi command and so went unnoticed.
>
> At least you missed grub_acpi_madt_entry_header struct. It should have
> packed attribute too.
>
Nope. It has only uint8. So no need for packed

>
> Daniel
>

--0000000000004dccfc060981124e
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><br><br><div class=3D"gmail_quote"><div dir=3D"ltr" =
class=3D"gmail_attr">Le lun. 6 nov. 2023, 18:04, Daniel Kiper &lt;<a href=
=3D"mailto:dkiper@net-space.pl">dkiper@net-space.pl</a>&gt; a =C3=A9crit=C2=
=A0:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;=
border-left:1px #ccc solid;padding-left:1ex">On Tue, Oct 31, 2023 at 08:20:=
14PM +0100, Vladimir &#39;phcoder&#39; Serbinenko wrote:<br>
&gt; From 9d03ab04df3b723058fb0b7c30576e1330cbad5d Mon Sep 17 00:00:00 2001=
<br>
&gt; From: Vladimir Serbinenko &lt;<a href=3D"mailto:phcoder@gmail.com" tar=
get=3D"_blank" rel=3D"noreferrer">phcoder@gmail.com</a>&gt;<br>
&gt; Date: Tue, 31 Oct 2023 18:27:19 +0100<br>
&gt; Subject: [PATCH] acpi: Mark MADT entries as packed.<br>
&gt;<br>
&gt; No alignment is guaranteed and in fact on my ia64 sapic is aligned<br>
&gt; to 4 bytes instead of 8 and causes a trap. It affects only rarely used=
<br>
&gt; lsacpi command and so went unnoticed.<br>
<br>
At least you missed grub_acpi_madt_entry_header struct. It should have<br>
packed attribute too.<br></blockquote></div></div><div dir=3D"auto">Nope. I=
t has only uint8. So no need for packed</div><div dir=3D"auto"><div class=
=3D"gmail_quote"><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8=
ex;border-left:1px #ccc solid;padding-left:1ex">
<br>
Daniel<br>
</blockquote></div></div></div>

--0000000000004dccfc060981124e--


--===============5661765458801841208==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============5661765458801841208==--

