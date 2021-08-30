Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mKdRO-0000no-5d
	for mharc-grub-devel@gnu.org; Mon, 30 Aug 2021 05:18:54 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:45622)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <erwanaliasr1@gmail.com>)
 id 1mKdRF-0000kC-Qk
 for grub-devel@gnu.org; Mon, 30 Aug 2021 05:18:46 -0400
Received: from mail-vs1-xe33.google.com ([2607:f8b0:4864:20::e33]:35610)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <erwanaliasr1@gmail.com>)
 id 1mKdRD-0001JB-IZ
 for grub-devel@gnu.org; Mon, 30 Aug 2021 05:18:45 -0400
Received: by mail-vs1-xe33.google.com with SMTP id b5so9984781vsq.2
 for <grub-devel@gnu.org>; Mon, 30 Aug 2021 02:18:43 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to
 :cc; bh=EYdhgBcorruTuIFzPIl03qV5DXhWszrq8EReZpfafgM=;
 b=hY1LZ3c3Xyfaw+R0bVLolxll6r/+KXxn1ly3UJC7lywXH2xhmCL8/h4JEAaHe+i15T
 vOfCkYgfE7U1nal1O/Wo+y2XLnYW125OCqprtEoxnDEmkU6foUM5mAAomwwcfnxLDs6w
 CrFo8PyOQQRNFpTRI1vFQtqFU1HNzITNVy7dT+K3oq8wDxDPsNvVnC9s4EIROAosvjbE
 h7SgmidnYSPKB56lpsUYlxCTYvtR07PLqw/CltJXDthC9lpnaZci07fTxU2CwpfrSrOn
 sgR+1NiyanJcV4hpDtMdgIZEEh8GyOwgp/aGFtTdJS7mY5RrJkyBcAdH8G1K8qZyjrEJ
 yfKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to:cc;
 bh=EYdhgBcorruTuIFzPIl03qV5DXhWszrq8EReZpfafgM=;
 b=FZfmJ1GNmlDtotVCRhVOElbYdityhKLTnlst+2/sl6jOsbSzuidth5k2Uau2lwWCAe
 aRjTQwpAaAGy4BI2zPXkRfstOiH8E2niQbideJywNFu+uN+rBjc/LMyGUsfusxm3u+3K
 mmtRL82C9Je9PcvGtE5X3ccZmTDbIt3pgbAO4RucKewxaPJmXflVysc+qJIgPyPx+wsT
 xwcr0StCHYY8gEreBT69iAvt8JZHGDYjoj1aWBDAkhZ3yw5dZRoLPu7nWUCE+/sbGYSd
 MeLvATuKnrAxO9MbydU5MHBuQVP2H2SYYQQYB/bgdZrctiHVjqcfKq6uZA3PxRSZmJo2
 VQbA==
X-Gm-Message-State: AOAM532ZBskfOK/DsXu+pyr/XKuyK2wX3Zi9Sn9cHBJBhTUoXUy9B8W6
 +v6IK1/eD7doHiUe7X7Ca2y/Kjb7SvQxRhbJrn3yqEP8ooI=
X-Google-Smtp-Source: ABdhPJzVfcjIG7h5TZhnDkZR14Ux7/gO1cQLmNZSC2GqmOfv02ICSyKiHru/KuLZMxc/9f4OOoGQCVV9DFoaSqn/o44=
X-Received: by 2002:a05:6102:5f4:: with SMTP id
 w20mr13568066vsf.34.1630315122757; 
 Mon, 30 Aug 2021 02:18:42 -0700 (PDT)
MIME-Version: 1.0
References: <20210825133152.1165682-1-e.velu@criteo.com>
 <CAL2JzuxvRL+P3V9XyPk8zgetF9Soy0E7XeMM2x8RPiLpihLtVQ@mail.gmail.com>
 <20210826132616.dhhiwdowapcolrdr@omega.lan>
In-Reply-To: <20210826132616.dhhiwdowapcolrdr@omega.lan>
From: Erwan Velu <erwanaliasr1@gmail.com>
Date: Mon, 30 Aug 2021 11:18:31 +0200
Message-ID: <CAL2JzuzjSN06CmJd_HhF7R5t-CTXo-2XJ0DYEprm=0HiB2hMkA@mail.gmail.com>
Subject: Re: [PATCH] fs/xfs: Avoid unreadble filesystem if V4 superblock
To: grub-devel@gnu.org
Cc: a.rougemont@criteo.com, Carlos Maiolino <cmaiolino@redhat.com>, 
 Erwan Velu <e.velu@criteo.com>, daniel.kiper@oracle.com, dkiper@net-space.pl, 
 alexander.burmashev@oracle.com, phcoder@gmail.com
Content-Type: multipart/alternative; boundary="000000000000c393f005cac351e5"
Received-SPF: pass client-ip=2607:f8b0:4864:20::e33;
 envelope-from=erwanaliasr1@gmail.com; helo=mail-vs1-xe33.google.com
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
X-List-Received-Date: Mon, 30 Aug 2021 09:18:48 -0000

--000000000000c393f005cac351e5
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Good day list,

Le jeu. 26 ao=C3=BBt 2021 =C3=A0 15:26, Carlos Maiolino <cmaiolino@redhat.c=
om> a
=C3=A9crit :

> [..]
>
> Thanks for spotting this!
>
>
I'm adding the maintainers in CC. Carlos who commit the patch I'm fixing,
agreed on the content.
This patch is important as it prevents the 2.06 version to turn XFS v4
system into an unbootable state.

--000000000000c393f005cac351e5
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div>Good day list,</div><div><br></div><div class=3D"gmai=
l_quote"><div dir=3D"ltr" class=3D"gmail_attr">Le=C2=A0jeu. 26 ao=C3=BBt 20=
21 =C3=A0=C2=A015:26, Carlos Maiolino &lt;<a href=3D"mailto:cmaiolino@redha=
t.com">cmaiolino@redhat.com</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquot=
e class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px s=
olid rgb(204,204,204);padding-left:1ex">[..]<br>
<br>
Thanks for spotting this!<br>
<br></blockquote><div><br></div><div>I&#39;m adding the maintainers in CC. =
Carlos who commit the patch I&#39;m fixing, agreed on the content.</div><di=
v>This patch is important as it prevents the 2.06 version to turn XFS v4 sy=
stem into an unbootable state.<br></div></div></div>

--000000000000c393f005cac351e5--

