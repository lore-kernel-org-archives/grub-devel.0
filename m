Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nS6Nv-00056f-Mj
	for mharc-grub-devel@gnu.org; Wed, 09 Mar 2022 19:10:27 -0500
Received: from eggs.gnu.org ([209.51.188.92]:45650)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nS6Nt-00056P-UB
 for grub-devel@gnu.org; Wed, 09 Mar 2022 19:10:25 -0500
Received: from [2607:f8b0:4864:20::732] (port=37746
 helo=mail-qk1-x732.google.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nS6Nr-0008Hw-Jr
 for grub-devel@gnu.org; Wed, 09 Mar 2022 19:10:25 -0500
Received: by mail-qk1-x732.google.com with SMTP id s16so3196880qks.4
 for <grub-devel@gnu.org>; Wed, 09 Mar 2022 16:10:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=BZvWfrSnweL5fyh+tc6EPxVZRHeN4nCO2rJBTyBEr4Q=;
 b=OiXzFBACNNl1Wr2izDpT3cr8JZ+dlrb2xqnzy79jDsge+7yzknPZrlS3774i4gZLfz
 KH7+Z/SkLo508+6O4nzjPaTOrIn/6j53kM0LHR4oa5hEhv082/JhDCbbF0CbRyt2+5VX
 +7lW+ZQAI8VIylfB976r+BSLeZ26W0rvjE3RrG61ro0D/1Jk5oi99zN6qiVY6hrQd3oN
 TIVCNQrGRcnKr+BTcfQD2bcp3M2z+oXNy9DSXR+9iXOrLqfKJQMLj7wruHHYv+K07gx3
 EET3Gor/3WyUouvctQmBULXibhQHpG/WGSWkPRY0b3T8ovGNLvnsamC2BIKVklHr40u3
 5hZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=BZvWfrSnweL5fyh+tc6EPxVZRHeN4nCO2rJBTyBEr4Q=;
 b=1xSjpb+eE4eIA0vk/Q+uyxvNzU7Ur9Z48Unih1RsLt11AMNayfRj5B0hMKafR63lu4
 PyNWtEO5eCuZZlLOyynyMwh6IPAwx6z6YaMkz8u2co23uwdoCQkWebjeQJDY8CMdF7tV
 82zKamQxMQUva2I6ydGVQxVyjjdu6tHUQbMlvZ1c/lFOjIjEgvprmZdq4CJ3LVTwsEVt
 c50nPyoOUN+BHKu7PM20uxE/Zg8V66OsvGsu30ttDyJ7UUZnx44Tp9noMa//h18ERV2o
 sT9zZWWFidJoO+9Ki6wRTwFd+HM9jKmOPVdXNAFPz8GlW8q1Y4XHVETUnHbvCxo4tVMS
 0+Sg==
X-Gm-Message-State: AOAM530EKlkp6sYQmJ/3u92+0H4rXPyBSFzL/Ulqmmz7zU8qNWbL9EZV
 ebJAOU9dcvO9nWLCIfAMGGmesDvrSmwcAw==
X-Google-Smtp-Source: ABdhPJw2QZ5MvgOEse7RhbBaGQVjngS7muYljs1kPDlLfB1O4VozJ9TiYdtwUk0KUT6DDLK2GCCIfg==
X-Received: by 2002:a05:620a:4610:b0:67d:1cd5:1c3a with SMTP id
 br16-20020a05620a461000b0067d1cd51c3amr1522313qkb.131.1646871022190; 
 Wed, 09 Mar 2022 16:10:22 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 (garza.riseup.net. [198.252.153.109])
 by smtp.gmail.com with ESMTPSA id
 b1-20020a05622a020100b002de94100619sm2224087qtx.81.2022.03.09.16.10.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Mar 2022 16:10:21 -0800 (PST)
Date: Wed, 9 Mar 2022 18:10:12 -0600
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] po: Un-transliterate the %zu format code
Message-ID: <20220309181012.4a09d94f@crass-HP-ZBook-15-G2>
In-Reply-To: <20220309161001.rnewvl6z4dvv4bbc@tomti.i.net-space.pl>
References: <20220307181536.3671774-1-development@efficientek.com>
 <20220309161001.rnewvl6z4dvv4bbc@tomti.i.net-space.pl>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.18.0 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Host-Lookup-Failed: Reverse DNS lookup failed for 2607:f8b0:4864:20::732
 (failed)
Received-SPF: pass client-ip=2607:f8b0:4864:20::732;
 envelope-from=development@efficientek.com; helo=mail-qk1-x732.google.com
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
X-List-Received-Date: Thu, 10 Mar 2022 00:10:26 -0000

On Wed, 9 Mar 2022 17:10:01 +0100
Daniel Kiper <dkiper@net-space.pl> wrote:

> On Mon, Mar 07, 2022 at 12:15:36PM -0600, Glenn Washburn wrote:
> > Commit 45bffae13 uses the %zu format specifier which has not been used =
in
>=20
> If you mention a commit please use the following format:
>   commit 45bffae13 (util/resolve: Bail with error if moddep.lst file line=
 is too long)

Ok, I'm not clear if this is just for the future, or you want me to
resend this patch. I have no problem resending.

Glenn

>=20
> > any translated strings yet. So the sed scripts used for tranliterating
> > certain languages need to be updated otherwise creation of the message
> > indexes will fail on an unknown format code. This is essentially the sa=
me
> > issue fixed for the %m format code in commit 2e246b6f.
>=20
> Ditto.
>=20
> > Signed-off-by: Glenn Washburn <development@efficientek.com>
> > ---
> >  po/arabic.sed   | 3 ++-
> >  po/cyrillic.sed | 3 ++-
> >  po/greek.sed    | 3 ++-
> >  po/hebrew.sed   | 3 ++-
> >  4 files changed, 8 insertions(+), 4 deletions(-)
> >
> > diff --git a/po/arabic.sed b/po/arabic.sed
> > index 21dc8b6db2..3fbee72480 100644
> > --- a/po/arabic.sed
> > +++ b/po/arabic.sed
> > @@ -74,9 +74,10 @@ s,%\([0-9]*\)=D9=84=D9=84=D8=AF,%\1lld,g
> >
> >  s,%\([0-9\.\*]*\)=D8=B3,%\1s,g
> >  s,%\([0-9\.\*]*\)=D9=85,%\1m,g
> > -s,%\([0-9]*\)=D9=84=D9=88,%\1lu,g
> >  s,%\([0-9]*\)=D9=88,%\1u,g
> > +s,%\([0-9]*\)=D9=84=D9=88,%\1lu,g
>=20
> I am OK with this move but please mention it in the commit message.
>=20
> >  s,%\([0-9]*\)=D9=84=D9=84=D9=88,%\1llu,g
> > +s,%\([0-9]*\)=D8=B2=D9=88,%\1zu,g
> >  s,%\([0-9]*\)=D9=83=D8=B3,%\1x,g
> >  s,%\([0-9]*\)=D9=84=D9=83=D8=B3,%\1lx,g
> >  s,%\([0-9]*\)=D9=84=D9=84=D9=83=D8=B3,%\1llx,g
> > diff --git a/po/cyrillic.sed b/po/cyrillic.sed
> > index 2e3e6655d6..472f095295 100644
> > --- a/po/cyrillic.sed
> > +++ b/po/cyrillic.sed
> > @@ -97,9 +97,10 @@ s,%\([0-9]*\)=D0=BB=D0=BB=D0=B4,%\1lld,g
> >
> >  s,%\([0-9\.\*]*\)=D1=81,%\1s,g
> >  s,%\([0-9\.\*]*\)=D0=BC,%\1m,g
> > -s,%\([0-9]*\)=D0=BB=D1=83,%\1lu,g
> >  s,%\([0-9]*\)=D1=83,%\1u,g
> > +s,%\([0-9]*\)=D0=BB=D1=83,%\1lu,g
>=20
> Ditto and below...
>=20
> Daniel

