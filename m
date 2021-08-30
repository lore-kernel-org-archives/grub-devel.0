Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mKdN5-0005QU-I3
	for mharc-grub-devel@gnu.org; Mon, 30 Aug 2021 05:14:27 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:44776)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <erwanaliasr1@gmail.com>)
 id 1mKdN2-0005QK-WF
 for grub-devel@gnu.org; Mon, 30 Aug 2021 05:14:25 -0400
Received: from mail-vs1-xe2a.google.com ([2607:f8b0:4864:20::e2a]:33681)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <erwanaliasr1@gmail.com>)
 id 1mKdN0-0005zy-DK
 for grub-devel@gnu.org; Mon, 30 Aug 2021 05:14:24 -0400
Received: by mail-vs1-xe2a.google.com with SMTP id bf15so6697017vsb.0
 for <grub-devel@gnu.org>; Mon, 30 Aug 2021 02:14:21 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to
 :cc; bh=gIXcEkjxBvlDUTEClP/eqPQNt4I3LhKkvwX6cMjQhWE=;
 b=h2qprr72RFZPO6cNaost4N5uIXGWz8ZjyNsFgx2in/jb45LUrYh+W8k3EuRQm/UJLf
 OXNFwFFT1y/HrF/ag2gK/RWKqgzvOsLLc4vp+/cAxE+nuput3umoL8D9Fczy+jYag6p6
 8wBSAj7eb6UBL9Wgem5Hk9kfhrIx3a3XfPnRB1pQTSmt5x8bZr30IOLvlEIha0tCBDKn
 RTgf+X8MI+ckc9L41DWEytS3ex0Mwmg9Kt1PGUu//8GH9dthIb2qMJS1lxYQRF3aORqD
 NCVHH/twFtLtS3rpH/HG1HmBVnAgQKYPwC6AGjpZTCbmXZnfeMeEJWK9llsZMnYpGRVI
 vypg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to:cc;
 bh=gIXcEkjxBvlDUTEClP/eqPQNt4I3LhKkvwX6cMjQhWE=;
 b=JKL88oNXIiKdt6Rx72UVISKzk6QQrOPH9onn9Nn2/89oS8HIbhss5wcVoZqX6iuyiz
 mYM8fdGSwrOZuSctc388bWTTGB6P+C6YoTexKH6YWo+cZBrsVFTWROcFnzWeKvzjQC2b
 sk5sjdPrxHywiByYufU5VfJKOwzcyGlyigz/pzZ7RlUkXMqjGXuXSjCPzekUE9kA1HmL
 hRPuvdSmVQBbtKZBSgjOUafIxcgrrYbwo8pNjOJxYAusxj1aS/c3RNT/ILTdu31nuYOY
 xNGDorTnEcgaLnNnMS+psAJLGZ+0xYMVTQ78tad96+l8s9bfNGdbOXuOTTRQJhbebLrP
 O45g==
X-Gm-Message-State: AOAM531TkNc6X9PeMd+/YzujojrX964GE0a/3iormkjDY0q8WlUvD4L8
 LEXoNJS0EvzKACRm9o+KR7HZhpIVpOQBFLbJRdFqvrfQ
X-Google-Smtp-Source: ABdhPJxRIYQOrHBQqBGw2sROOxoyba7FLYZJpat47VJIawraR6+77CRTfK7dJF2gw7TY+kS/uI6TzEsngadobXiLJfw=
X-Received: by 2002:a67:f14d:: with SMTP id t13mr13798696vsm.29.1630314860866; 
 Mon, 30 Aug 2021 02:14:20 -0700 (PDT)
MIME-Version: 1.0
References: <CAL2Jzuz5UBn5CN3F+wBQ6p1LnooY_VUYC-xgULe+4KkNpmt12w@mail.gmail.com>
In-Reply-To: <CAL2Jzuz5UBn5CN3F+wBQ6p1LnooY_VUYC-xgULe+4KkNpmt12w@mail.gmail.com>
From: Erwan Velu <erwanaliasr1@gmail.com>
Date: Mon, 30 Aug 2021 11:14:09 +0200
Message-ID: <CAL2Jzuxp30E3ireXhVsYqehnx_5mR4J-tqYSwiX11RmebE10tg@mail.gmail.com>
Subject: Re: Resurrecting the UEFI Watchdog
To: grub-devel@gnu.org
Cc: dkiper@net-space.pl, daniel.kiper@oracle.com, 
 alexander.burmashev@oracle.com, phcoder@gmail.com
Content-Type: multipart/alternative; boundary="0000000000002771a505cac342cc"
Received-SPF: pass client-ip=2607:f8b0:4864:20::e2a;
 envelope-from=erwanaliasr1@gmail.com; helo=mail-vs1-xe2a.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001, HTML_MESSAGE=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 30 Aug 2021 09:14:25 -0000

--0000000000002771a505cac342cc
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

As per Paul Menzel email, I'm adding the 4 maintainers in CC of this
original email.
I can offer to refresh & resent this patch to the mailing list if this
helps its adoption.

Erwan,

Le ven. 27 ao=C3=BBt 2021 =C3=A0 17:23, Erwan Velu <erwanaliasr1@gmail.com>=
 a =C3=A9crit :

> Hey list,
>
> I'd like to share again a patch that got posted a long while ago here and
> never seen to get attention on it:
> https://lists.gnu.org/archive/html/grub-devel/2015-09/msg00065.html
>
> I found this patch useful as it allows my servers to reboot automatically
> if grub is unable to boots within a defined time. Yes, some of my servers
> don't have the hardware bios watchdog.
>
> I can share here the patch is working fine on the infra I'm working on,
> using it for 8 months in production. 50K servers are using it with succes=
s.
>
> I get the patch downstream but think it would have its place upstream too=
.
>
> If anyone wants to get a look at it, I'd be happy to help.
>
> Erwan,
>

--0000000000002771a505cac342cc
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div>As per Paul Menzel email, I&#39;m adding the 4 mainta=
iners in CC of this original email.</div><div>I can offer to refresh &amp; =
resent this patch to the mailing list if this helps its adoption.</div><div=
><br></div><div>Erwan,<br></div><br><div class=3D"gmail_quote"><div dir=3D"=
ltr" class=3D"gmail_attr">Le=C2=A0ven. 27 ao=C3=BBt 2021 =C3=A0=C2=A017:23,=
 Erwan Velu &lt;<a href=3D"mailto:erwanaliasr1@gmail.com">erwanaliasr1@gmai=
l.com</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_quote=
" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);=
padding-left:1ex"><div dir=3D"ltr"><div>Hey list,</div><div><br></div><div>=
I&#39;d like to share again a patch that got posted a long while ago here a=
nd never seen to get attention on it: <a href=3D"https://lists.gnu.org/arch=
ive/html/grub-devel/2015-09/msg00065.html" target=3D"_blank">https://lists.=
gnu.org/archive/html/grub-devel/2015-09/msg00065.html</a></div><div><br></d=
iv><div>I found this patch useful as it allows my servers to reboot automat=
ically if grub is unable to boots within a defined time. Yes, some of my se=
rvers don&#39;t have the hardware bios watchdog.<br></div><div><br></div><d=
iv>I can share here the patch is working fine on the infra I&#39;m working =
on, using it for 8 months in production. 50K servers are using it with succ=
ess.</div><div><br></div><div>I get the patch downstream but think it would=
 have its place upstream too.</div><div><br></div><div>If anyone wants to g=
et a look at it, I&#39;d be happy to help.</div><div><br></div><div>Erwan,<=
br></div></div>
</blockquote></div></div>

--0000000000002771a505cac342cc--

