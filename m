Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1o1RMU-0001xn-Kp
	for mharc-grub-devel@gnu.org; Wed, 15 Jun 2022 07:39:03 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:41804)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <erwanaliasr1@gmail.com>)
 id 1o1RMS-0001vt-6j
 for grub-devel@gnu.org; Wed, 15 Jun 2022 07:39:00 -0400
Received: from mail-pj1-x1033.google.com ([2607:f8b0:4864:20::1033]:38569)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <erwanaliasr1@gmail.com>)
 id 1o1RMP-0002un-UR
 for grub-devel@gnu.org; Wed, 15 Jun 2022 07:38:59 -0400
Received: by mail-pj1-x1033.google.com with SMTP id
 v11-20020a17090a4ecb00b001e2c5b837ccso1832756pjl.3
 for <grub-devel@gnu.org>; Wed, 15 Jun 2022 04:38:53 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20210112;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to;
 bh=Hcx/BDi+UjPKyddsyD2tyVXF03LSjYMTQf1DWV1ku/4=;
 b=CPH81Rq4Dz6YxOqj1x1BdZZ162k8XSrAPmiAU1Sw7Tsg1up6j+araenAzq3JwOrq4m
 PAtWOdYSFDtngq+XOHyhYdpkBAz8HzooCC0L1r21Hz++/IJ5FKHqHVDqqPwxoCozTln0
 t8dfeiSw3yv4FxhVATxgwo2f+gvmLxL2IvXyfmYpdgE8Kp5asHQHtk/zDL7NtCqfNgV+
 TORuZPq5EgoxUZ9RRIu9XEB+yilNW4/Fm3avsAJxJTlm5fbmvdsyRmS/6huDeG6ucA8P
 6R0kZTuq12Km7W6NKUzPFs72XczVkaAm3msEkT0Ge9+wK/+8JqBfFv/YZpgiBqElFAna
 DAeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to;
 bh=Hcx/BDi+UjPKyddsyD2tyVXF03LSjYMTQf1DWV1ku/4=;
 b=v6BlGIEJM+Di4Rhm520OyaWFZaX7f6A1Hp1jukBC9n0EhBUlXACOc7NYeIvpm7XT9H
 OqyDeFMWvcB0oF3Jv9/vqFyeg89v0iUPdawA9Kwlbq5QGBG5411ga09LVcs3KcuTceqD
 ildqLtCU6lbovsopPfv2yGMPCfFCMh30j6OF1k1d4HonPWI9W6U22vw7Ce9Lp+cYos+5
 M4GXbm+3Vvn84qseDYTeFoi55G/TY4eat0NdKK0DL04vrOWTGFp5XzDMsfkeyRmfXtiN
 K+4fILMc4D3Quzb+DG4I2qWIg1LLFwXSp6J622DGV3anIayyVo03POtFheCDzKrQZLjY
 w9kw==
X-Gm-Message-State: AJIora8UDDCV9AEL0A0syL5k8pSn8CJegA3d3DpqP0B8gEuN3XU5ID4q
 PUkxRMhw5MDYbg9Uw+oXmnUmUiMuz3V7b/mAxraXCnZ8zYoqrA==
X-Google-Smtp-Source: AGRyM1vsrRaMwmhsLr/nwMcSFERwgWCxSoeRx8t7H+bV2l5PZET7XtKNkR7IQYJXRDX2oKzby1bYcaPyYzX9yAL/v6k=
X-Received: by 2002:a17:902:ea12:b0:168:faa0:509b with SMTP id
 s18-20020a170902ea1200b00168faa0509bmr1180283plg.150.1655293132016; Wed, 15
 Jun 2022 04:38:52 -0700 (PDT)
MIME-Version: 1.0
References: <20220610172058.6qqt4mkgktg5zlan@tomti.i.net-space.pl>
In-Reply-To: <20220610172058.6qqt4mkgktg5zlan@tomti.i.net-space.pl>
From: Erwan Velu <erwanaliasr1@gmail.com>
Date: Wed, 15 Jun 2022 13:38:40 +0200
Message-ID: <CAL2Jzuxc=2vE6sKcbeEBquxxc7erQ6K2OX1P=+DdC3zR59XcXQ@mail.gmail.com>
Subject: Re: GRUB 2.12 release, etc.
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="000000000000220fb805e17af70c"
Received-SPF: pass client-ip=2607:f8b0:4864:20::1033;
 envelope-from=erwanaliasr1@gmail.com; helo=mail-pj1-x1033.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001, HTML_MESSAGE=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Wed, 15 Jun 2022 11:39:00 -0000

--000000000000220fb805e17af70c
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Le ven. 10 juin 2022 =C3=A0 19:21, Daniel Kiper <daniel.kiper@oracle.com> a
=C3=A9crit :

> Hi,
>
> {...}
> I am not going to release any of earlier released versions with recent
> security fixes on top of them. Though if somebody wants to step up and
> prepare them I am happy to create relevant branch in the GRUB git
> repository.
>
> Daniel,
Can you list the tasks and time required to perform such point release for
Grub ?
I have to admit I have no idea, and probably some others too, what are the
current procedures and what it would mean to step up on this.
Thanks,
Erwan,

--000000000000220fb805e17af70c
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr"><br></div><br><div class=3D"gmail_quote">=
<div dir=3D"ltr" class=3D"gmail_attr">Le=C2=A0ven. 10 juin 2022 =C3=A0=C2=
=A019:21, Daniel Kiper &lt;<a href=3D"mailto:daniel.kiper@oracle.com">danie=
l.kiper@oracle.com</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=
=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rg=
b(204,204,204);padding-left:1ex">Hi,<br>
<br>{...}<br>
I am not going to release any of earlier released versions with recent<br>
security fixes on top of them. Though if somebody wants to step up and<br>
prepare them I am happy to create relevant branch in the GRUB git repositor=
y.<br>
<br></blockquote><div>Daniel,</div><div>Can you list the tasks and time req=
uired to perform such point release for Grub ?</div><div>I have to admit I =
have no idea, and probably some others too, what are the current procedures=
 and what it would mean to step up on this.</div><div>Thanks,</div><div>Erw=
an, <br></div></div></div>

--000000000000220fb805e17af70c--

