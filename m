Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nYs0x-0004FY-8q
	for mharc-grub-devel@gnu.org; Mon, 28 Mar 2022 12:14:43 -0400
Received: from eggs.gnu.org ([209.51.188.92]:42864)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nYs0v-0004CW-31
 for grub-devel@gnu.org; Mon, 28 Mar 2022 12:14:41 -0400
Received: from [2607:f8b0:4864:20::82f] (port=47038
 helo=mail-qt1-x82f.google.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nYs0q-0000g5-ME
 for grub-devel@gnu.org; Mon, 28 Mar 2022 12:14:40 -0400
Received: by mail-qt1-x82f.google.com with SMTP id b18so12750699qtk.13
 for <grub-devel@gnu.org>; Mon, 28 Mar 2022 09:14:36 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=98ZPdlQhmX6EkeJ/+oEg4po44LoQ7b/IyST1qJZV7ag=;
 b=z55Rn+BnkOBUOsn33dsS7W51xyNmJGjtN/l4/pZwXEi5vZTR3NXRb8RPbVm5RtacNB
 c2cc+DONN3S3/jfynE8028VnatlvNAUfQuLfV9isLiNeDjbw6Eb7Pn+BmdiOb4KWi6mw
 B14x3rAsjvApa1bRItY3gwgxkXeP4YlYe+n8HVyqEOXQH/6l8tqL97m8AOoar7awH1SN
 82OnhD4H9PRzqdZj+fLKP1w7OfSwWaJXKOpjzb3YEadBg+MbxTlBxbFfS/wxaqTg5BV8
 i8gylMTNulmyP+Z8US4+F5E6G+Ukz5SCsIzTCBriZW5VN82Z2LsqSookGTznOQpj7Z8G
 YDrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=98ZPdlQhmX6EkeJ/+oEg4po44LoQ7b/IyST1qJZV7ag=;
 b=JiEpHUVjBiorHfLkoCRtmG35nmH50Ote3lmSRAbcWxDgjELGV1t9B25V68u1eQx/nm
 o6UerVNiKgWlgWIqDiXfbsriT05wUsrgYrIVs/GbnD7/N9bLeshTHzQ63Elg7t+ThVNd
 j0O0WnuHZkfIMMb9b8FLqhJ/ZCBHZEf6ErzSbWeBQ6x9izqg4YVIaVtG6ABGEV1/xHCL
 iorm7nd/+MdaVF+do5XZGios3YX4fOYdW/HOGUQJ9c2A4uJvVgkgGsa0mvl64MaycCi/
 sqMktmf8vWbYllLza5m7vV0EL9CaqcJBar6N/P31TQRjzWDetD9RzQOvLtE+XiPru0+E
 Acwg==
X-Gm-Message-State: AOAM531MM2dUdKU4A6shs0g7xUyEbK+xpQHEK8DqGlar8T7LCKIDz0Ga
 bEhPF8+VRXLtpl1cbcPAmOG2hKawWSwFQQ==
X-Google-Smtp-Source: ABdhPJyjZ24RphMDzRiCnry0wRDp6+7UPuF/NmiUikBtxUxY8Hi/wWgNkViqguNugbQjpIzmNxhTgw==
X-Received: by 2002:ac8:5a0c:0:b0:2e1:e781:cbf7 with SMTP id
 n12-20020ac85a0c000000b002e1e781cbf7mr22590758qta.503.1648484075431; 
 Mon, 28 Mar 2022 09:14:35 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([199.58.83.10])
 by smtp.gmail.com with ESMTPSA id
 d4-20020a37c404000000b0067d67adea0fsm7874970qki.84.2022.03.28.09.14.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 28 Mar 2022 09:14:35 -0700 (PDT)
Date: Mon, 28 Mar 2022 11:14:26 -0500
From: Glenn Washburn <development@efficientek.com>
To: Paul Menzel <pmenzel@molgen.mpg.de>
Cc: grub-devel@gnu.org, Daniel Kiper <dkiper@net-space.pl>
Subject: Re: [PATCH] configure: Fix default -O2 being added when CFLAGS not set
Message-ID: <20220328111426.33b51596@crass-HP-ZBook-15-G2>
In-Reply-To: <c726a498-b64f-da5c-86d9-68c17c76cf00@molgen.mpg.de>
References: <20220324223116.3222258-1-development@efficientek.com>
 <c726a498-b64f-da5c-86d9-68c17c76cf00@molgen.mpg.de>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.18.0 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Host-Lookup-Failed: Reverse DNS lookup failed for 2607:f8b0:4864:20::82f
 (failed)
Received-SPF: pass client-ip=2607:f8b0:4864:20::82f;
 envelope-from=development@efficientek.com; helo=mail-qt1-x82f.google.com
X-Spam_score_int: -4
X-Spam_score: -0.5
X-Spam_bar: /
X-Spam_report: (-0.5 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, PDS_HP_HELO_NORDNS=0.659, RCVD_IN_DNSWL_NONE=-0.0001,
 RDNS_NONE=0.793, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=no autolearn_force=no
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
X-List-Received-Date: Mon, 28 Mar 2022 16:14:41 -0000

Hi Paul,

On Fri, 25 Mar 2022 07:53:29 +0100
Paul Menzel <pmenzel@molgen.mpg.de> wrote:

> Dear Glenn,
>=20
>=20
> Thank you for your tireless awesome work on GRUB.

Sincerely, thank you. It seems to me that you're also deserving of this
compliment and probably more so.=20

> Am 24.03.22 um 23:31 schrieb Glenn Washburn:
> > Autoconf will set a default CFLAGS of "-g -O2" if CFLAGS is not set. CF=
LAGS
> > was defaulted to "" early in configure to prevent this. Apparently some=
thing
> > changed in autoconf and now AC_USE_SYSTEM_EXTENSIONS, which is before t=
he
> > default setting of CFLAGS, will pull in this check. Move the default
> > setting of CFLAGS to before this so that if will see CFLAGS as set and =
not
> > give it a default.
>=20
> Could you please mention the Autoconf version you use? I guess, it=E2=80=
=99d be=20
> great to know, when this behavior started, so to make sure, that the=20
> last X years all the tests were done like this, and reverting the=20
> behavior would actually break things (though shouldn=E2=80=99t).

I'm generally testing on Debian 11 and have an autoconf version
of 2.69. However, I was wrong in the commit message as Robbie pointed
out. The issue wasn't from a change in autoconf, but in a very recent
change in GRUB's usage of autoconf. So this shouldn't have affected any
previous testing.

> With Debian sid/unstable and GNU Autoconf 2.71 I can reproduce your=20
> behavior:
>=20
>      $ grep '^CFLAGS=3D' config.log
>      CFLAGS=3D'-g -O2'
>=20
> > Signed-off-by: Glenn Washburn <development@efficientek.com>
> > ---
> >   configure.ac | 6 +++---
> >   1 file changed, 3 insertions(+), 3 deletions(-)
> >=20
> > diff --git a/configure.ac b/configure.ac
> > index 3ffbc7c57b..c1e50c9d75 100644
> > --- a/configure.ac
> > +++ b/configure.ac
> > @@ -36,12 +36,12 @@ dnl description of the relationships between them.
> >  =20
> >   AC_INIT([GRUB],[2.11],[bug-grub@gnu.org])
> >  =20
> > -AC_USE_SYSTEM_EXTENSIONS
> > -AC_CONFIG_AUX_DIR([build-aux])
> > -
> >   # We don't want -g -O2 by default in CFLAGS
> >   : ${CFLAGS=3D""}
> >  =20
> > +AC_USE_SYSTEM_EXTENSIONS
> > +AC_CONFIG_AUX_DIR([build-aux])
> > +
> >   # Checks for build, host and target systems.
> >   AC_CANONICAL_BUILD
> >   AC_CANONICAL_HOST
>=20
> Tested-by: Paul Menzel <pmenzel@molgen.mpg.de>

Thank you for testing this.

Glenn

>=20
>      $ git am =E2=80=A6 && ./autogen.sh && ./configure --with-platform=3D=
coreboot
>      $ grep '^CFLAGS=3D' config.log
>      CFLAGS=3D''
>=20
>=20
> Kind regards,
>=20
> Paul

