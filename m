Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mLmPL-0004uf-UJ
	for mharc-grub-devel@gnu.org; Thu, 02 Sep 2021 09:05:31 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:41430)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <erwanaliasr1@gmail.com>)
 id 1mLmPG-0004ok-Um
 for grub-devel@gnu.org; Thu, 02 Sep 2021 09:05:26 -0400
Received: from mail-vk1-xa34.google.com ([2607:f8b0:4864:20::a34]:40692)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <erwanaliasr1@gmail.com>)
 id 1mLmPF-0000uE-6W
 for grub-devel@gnu.org; Thu, 02 Sep 2021 09:05:26 -0400
Received: by mail-vk1-xa34.google.com with SMTP id 3so591673vkg.7
 for <grub-devel@gnu.org>; Thu, 02 Sep 2021 06:05:24 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20210112;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to
 :cc; bh=2yAIf/yVPtiqAAp+znwK1iqN9Rb5SjIX1Pl94xiQq5U=;
 b=iHlYBjLkZIuJ7NoaUKX5HCkj+2rTXzup3GWX5mOslOj8nXcYX0culuKnV0l/eOaVUw
 SeLRiVWEilQpkyC6khQRFogB8ZJAu8mrK+PqDu5OQqNj6ZeFzfxYViCcOJr5ep3oP0xK
 bfZk5PBOO32k/4ssox5ZhX0Thc6TevpvKauBeWeW47Z4mMVJXcqWBeNozJMJkxBw1vDH
 5JfR3cYoibjNgFmy0GqgrATTXMFS2D3zEjrIh2ZZjjrsoxtg0l56MeEde0Y8YzpG24Bg
 5kPKkrDzq3SkoTLb3fL2rgd7yMYa+RVdY85qgSolC2YMRIeIt4vkOtKK6HfbiImDJ0cq
 n4rA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to:cc;
 bh=2yAIf/yVPtiqAAp+znwK1iqN9Rb5SjIX1Pl94xiQq5U=;
 b=HyNizCn+1w5ij9LmtjRPuNJhhRQdxyqmnUVP8jExgJpJtb1hexFmuO1EXix/nqJdCW
 KrlsMvdYHbugQtfOYPBwXbyIuf+xX+ZdFeU9Bvjpt3K7j6pKIq1YK4KzB8Fg/RhJ/NAM
 pjPcSIXBsWvN+L/vfdbF3l5Kpdkd8jkCdUUIIMtD2k0bJyNWjZw3CFDpjslFrnsTx8gA
 gohXhcyBRgJKSzLkTl7QOoNJ5NB7+pgHVMyYmFsM7C/y09rgCLVMLvnzIbCUslaPh39K
 1EC7pYG/Fcm5SItIqfZYYeZnvgXVMdrrQx1eDYOhWa+5dRnNU750PM2oZoJbNU/CvE6X
 Pf1Q==
X-Gm-Message-State: AOAM531eTu9qLKQIiziq4T5+lgr4OGowht/sQstWx6PpiI1MfA2JFFE2
 Ny4T1WXsVtiP89/ZTUHXtSOs9XKDss5q0vn0z0A=
X-Google-Smtp-Source: ABdhPJxGGAlURyWilrq8/hZNrxz96elVUyJeD+aP+uUxsWT95e6LY8yMku/dB+Pd6Mye71OccpzTyUMvY5WVjOQL3XI=
X-Received: by 2002:a1f:aa88:: with SMTP id t130mr1668038vke.18.1630587924131; 
 Thu, 02 Sep 2021 06:05:24 -0700 (PDT)
MIME-Version: 1.0
References: <20210825133152.1165682-1-e.velu@criteo.com>
 <CAL2JzuxvRL+P3V9XyPk8zgetF9Soy0E7XeMM2x8RPiLpihLtVQ@mail.gmail.com>
 <20210826132616.dhhiwdowapcolrdr@omega.lan>
 <CAL2JzuzjSN06CmJd_HhF7R5t-CTXo-2XJ0DYEprm=0HiB2hMkA@mail.gmail.com>
 <20210830114850.kemzuknbe4nwzkip@omega.lan>
 <20210901124057.qqmqkjh7k3dkgnsv@tomti.i.net-space.pl>
 <20210902085649.zucibvxhnez2meys@omega.lan>
 <20210902113358.hk4d52v3dowkgwt3@tomti.i.net-space.pl>
 <CAL2Jzux24bc_sxWyQCmXbf7azEvMXXkq51Kghuim5bUs9Kvmqw@mail.gmail.com>
 <20210902124912.ry56gkykav5yd5tf@tomti.i.net-space.pl>
In-Reply-To: <20210902124912.ry56gkykav5yd5tf@tomti.i.net-space.pl>
From: Erwan Velu <erwanaliasr1@gmail.com>
Date: Thu, 2 Sep 2021 15:05:13 +0200
Message-ID: <CAL2Jzuza18dena0cpwFhAz+OnA-ruwXKOiZZJOMDTV-s52cPAg@mail.gmail.com>
Subject: Re: [PATCH] fs/xfs: Avoid unreadble filesystem if V4 superblock
To: Daniel Kiper <dkiper@net-space.pl>
Cc: Carlos Maiolino <cmaiolino@redhat.com>, grub-devel@gnu.org, 
 Erwan Velu <e.velu@criteo.com>, javierm@redhat.com
Content-Type: multipart/alternative; boundary="000000000000fe33a405cb02d575"
Received-SPF: pass client-ip=2607:f8b0:4864:20::a34;
 envelope-from=erwanaliasr1@gmail.com; helo=mail-vk1-xa34.google.com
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
X-List-Received-Date: Thu, 02 Sep 2021 13:05:27 -0000

--000000000000fe33a405cb02d575
Content-Type: text/plain; charset="UTF-8"

[...]

> Nope...
>
> I'm pretty new at contributing to see project but I really wonder what's
the rational being this.
I mean, 2.06 is very recent, debuting its life cycle and its now known as
totally broken on XFS V4 and we have here a very simple patch.
How can we prevent users from installing this release ?
Can't we get a point release or even maybe a 2.07 and a statement reporting
that 2.06 is not suitable for XFS v4 based system.
I'm very uncomfortable knowing the release is broken on some config
(including mine) and new people will be caught in the same trap.
Sorry to ask maybe a question that got asked zillion times, but that sounds
important to me that we can project users that didn't reboot yet with this
release.

--000000000000fe33a405cb02d575
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">[...]<br><div class=3D"gmail_quote"><blockquote class=3D"g=
mail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204=
,204,204);padding-left:1ex">
Nope...<br>
<br></blockquote><div>I&#39;m pretty new at contributing to see project but=
 I really wonder what&#39;s the rational being this.</div><div>I mean, 2.06=
 is very recent, debuting its life cycle and its now known as totally broke=
n on XFS V4 and we have here a very simple patch.</div><div>How can we prev=
ent users from installing this release ?</div><div>Can&#39;t we get a point=
 release or even maybe a 2.07 and a statement reporting that 2.06 is not su=
itable for XFS v4 based system.</div><div>I&#39;m very uncomfortable knowin=
g the release is broken on some config (including mine) and new people will=
 be caught in the same trap.</div><div>Sorry to ask maybe a question that g=
ot asked zillion times, but that sounds important to me that we can project=
 users that didn&#39;t reboot yet with this release.<br></div></div></div>

--000000000000fe33a405cb02d575--

