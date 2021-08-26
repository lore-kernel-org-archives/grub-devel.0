Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mJFTM-0008Dc-JF
	for mharc-grub-devel@gnu.org; Thu, 26 Aug 2021 09:31:16 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:53826)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <erwanaliasr1@gmail.com>)
 id 1mJFTL-00088i-1z
 for grub-devel@gnu.org; Thu, 26 Aug 2021 09:31:11 -0400
Received: from mail-vs1-xe36.google.com ([2607:f8b0:4864:20::e36]:39728)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <erwanaliasr1@gmail.com>)
 id 1mJFTI-0005kU-Qq
 for grub-devel@gnu.org; Thu, 26 Aug 2021 09:31:10 -0400
Received: by mail-vs1-xe36.google.com with SMTP id e9so2036533vst.6
 for <grub-devel@gnu.org>; Thu, 26 Aug 2021 06:31:07 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to
 :cc; bh=/XLDqMsDlPNUj4EWYoYNLqrYVI2Uy/EBSFqyqsDIDC4=;
 b=iKDzqD9qo63FS+hICwmRq5LgE6UGtsZnWNs0l88TCAiMgXs4fRRnci7GDENLUvXfAt
 dFauXJ3ieq76KuCbroW7WnE4sGLtJG9OnzxODyXB2KTTgq6cwGo6S6ssOi/exH0tO0p0
 yW92qEUKBQv58FyaxAE98Sf5UdM+M4mIwb2txSIv3JIPBYTByGOaM66Pm2ad3oLO5aqh
 EJ0MCDSmfEGvEl04y3ll4AvjnMmPdh6xq5efmftPj5/t3hk4gIijQZbZoPdF604ED8zF
 5grRktRHMV9I+ivyIk0dPv6H1Yp0minKMXpZW2ggeuomyrScltyD/vzJe6UvjOt1VDjU
 myow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to:cc;
 bh=/XLDqMsDlPNUj4EWYoYNLqrYVI2Uy/EBSFqyqsDIDC4=;
 b=Dvre/Xk8W4V+D/cn3RrtAYiUpztFGMIMNEB0an/eCUZV03A58VZjKBKxFeGeqozPph
 U2NtIJ7akpriF+2Wv3iXDF7LP8dggt2nOthttDe4hQT+35ZWWdbGS14rOms6aAh7fXak
 2P7sBHDdNWnxytF9L2koFXK7v8rFCY/AZaq7xjfV1/WjIbXAbqPGJeKFyxzB8mtajVIR
 50EZw/x/vCqnYsMbErlXWxao73Ab/S5sly1vvXKhqQzbLvT8ob4XtzZN5UpWdPCXUUX4
 nZSkzeTQd0b2HkOQQsMpPrVRTs7DQltRbV0eIE9j81WpRmgRvYC/YQoXh/GRMVxILtbq
 E8/Q==
X-Gm-Message-State: AOAM531rK9MQw/kSTq7SP+BZjXhj75B2jOCLeyhXI4DAveCMdIr2aJUV
 D7edpzUwzmSive3w15k93J2eygqA5U1BydG/KCvv/dF4JmI=
X-Google-Smtp-Source: ABdhPJzzB4lCqqGsPhhV85NjDQThndus+dcuA30MKpOnuTK/7QCZ44ARYBdrNm2GzQEeHJYAJvnCG+mUZwz2SMIqXq4=
X-Received: by 2002:a05:6102:5f4:: with SMTP id
 w20mr2474085vsf.34.1629984666851; 
 Thu, 26 Aug 2021 06:31:06 -0700 (PDT)
MIME-Version: 1.0
References: <20210825133152.1165682-1-e.velu@criteo.com>
 <CAL2JzuxvRL+P3V9XyPk8zgetF9Soy0E7XeMM2x8RPiLpihLtVQ@mail.gmail.com>
 <20210826132616.dhhiwdowapcolrdr@omega.lan>
In-Reply-To: <20210826132616.dhhiwdowapcolrdr@omega.lan>
From: Erwan Velu <erwanaliasr1@gmail.com>
Date: Thu, 26 Aug 2021 15:30:55 +0200
Message-ID: <CAL2JzuzWC+R3cyqe8iDENYrJDni=Fuk5fenN0RbMCSwOhpwGxw@mail.gmail.com>
Subject: Re: [PATCH] fs/xfs: Avoid unreadble filesystem if V4 superblock
To: Carlos Maiolino <cmaiolino@redhat.com>
Cc: grub-devel@gnu.org, a.rougemont@criteo.com, Erwan Velu <e.velu@criteo.com>
Content-Type: multipart/alternative; boundary="0000000000000e9f9e05ca7661e1"
Received-SPF: pass client-ip=2607:f8b0:4864:20::e36;
 envelope-from=erwanaliasr1@gmail.com; helo=mail-vs1-xe36.google.com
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
X-List-Received-Date: Thu, 26 Aug 2021 13:31:11 -0000

--0000000000000e9f9e05ca7661e1
Content-Type: text/plain; charset="UTF-8"

>
> [...]
> Thanks for spotting this!
>

We got hit in production with it, that's why we investigate this issue.
It's deployed on our infra & works fine on the affected servers but works
fine too on the servers running V5 fs.

I don't know what is the policy of this project, but a point release would
make sense to avoid breaking servers that have /boot in an XFS v4.
2.06 is still young and few bumped it + reboot their machines.

Erwan,

--0000000000000e9f9e05ca7661e1
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div class=3D"gmail_quote"><blockquote class=3D"gmail_quot=
e" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204)=
;padding-left:1ex">
[...]<br>
Thanks for spotting this!<br></blockquote><div>=C2=A0</div><div><div dir=3D=
"ltr"><div>We got hit in production with it, that&#39;s why we investigate =
this issue.</div><div>It&#39;s deployed on our infra &amp; works fine on th=
e affected servers but works fine too on the servers running V5 fs.<br></di=
v><div><br></div><div>I don&#39;t know what is the policy of this project, =
but a point release would make sense to avoid breaking servers that have /b=
oot in an XFS v4.</div><div>2.06 is still young and few bumped it + reboot =
their machines.<br></div><div><br></div><div>Erwan,<br></div></div></div><b=
r></div></div>

--0000000000000e9f9e05ca7661e1--

