Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lKrA1-0008UA-RW
	for mharc-grub-devel@gnu.org; Fri, 12 Mar 2021 18:25:37 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:35740)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lKr9z-0008Tl-AU
 for grub-devel@gnu.org; Fri, 12 Mar 2021 18:25:35 -0500
Received: from mail-oi1-x230.google.com ([2607:f8b0:4864:20::230]:33870)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lKr9x-0007Fd-4P
 for grub-devel@gnu.org; Fri, 12 Mar 2021 18:25:35 -0500
Received: by mail-oi1-x230.google.com with SMTP id x78so28568721oix.1
 for <grub-devel@gnu.org>; Fri, 12 Mar 2021 15:25:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=Xlk5QZAD3wlD2YxuOK6zN9wnPqXzH2dz5b2SuhKb/Qo=;
 b=dotsjbSFccQM/vPrDeTcHJVahShqy9V2nzxRMg0AO+icEuadzwwVzCAf6e4BQzUcuE
 SDhmpDuk1JTmRrhs15lknK4X4YI1d+/f6t99W/BmSjleKnbV9dSAe1kvWFvB0uaeWqSe
 fd/TErUxid73EjG7UsB8oV+JnrF8GuDJguz8Q8N2Wk9gyQPeiHu+sA76n/ptz2ocPcne
 836QlWVB/fWrMitgooP/ZA445QTwgB5Yd3GcKpi99pajJ9KYCLYJtst4RSHB2IdO0h4F
 ia3T8YUeyNp8cX89QRVuSFs4xdLgUtnwE6xRfafRJYKdhCn+mKOYuQAPYU7XwtPbZ2Yv
 NAfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=Xlk5QZAD3wlD2YxuOK6zN9wnPqXzH2dz5b2SuhKb/Qo=;
 b=rgqlqIb304vy562sb9NXOoJxLpSj7r6xcDvsN6IKw05+vvNOgGMFiLiOocLIHnz9Ty
 QWyRhoANzSKb+vGCSBO4KmVJpQf016G0UKMouBSYIOiPzh6W0W7RTWH7ox96uO7ei4kW
 v3yqq2MK4Gktx+cP74nhZ/NeGJNn3KmsVIY2rq8wJjGoITVTZby++wZKoRq4K92SGpfs
 oLHxthcuO7w5/f76KBc9aiJW1xY8oSAX0fqRKPFF0oexUy1NnKqFNZOl+rOm44zdpYwE
 QgJjzdYMZcKvW1MvLQauEilagu9fbuujV6xXMkbC2AO8e8S81cu9TD3r/6FdvI11hc9S
 2RTg==
X-Gm-Message-State: AOAM531502qYlICYmtArS6Wza3+irYiLMxvRJl3STMNsJHElOv2MP+vT
 491mSnh8qGFFt8B1yjjCIHiVPw==
X-Google-Smtp-Source: ABdhPJzK7656mrPLwWBWXo7/dC5I/jmeyuSrR3mVxNryvcmIKCF5l6GWh0B2XOgbPkwVFAO9WRM2oA==
X-Received: by 2002:a05:6808:f0c:: with SMTP id
 m12mr11614680oiw.95.1615591530176; 
 Fri, 12 Mar 2021 15:25:30 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([2605:a601:aac5:3700:ac77:eab6:47bb:6b66])
 by smtp.gmail.com with ESMTPSA id 67sm2146662otv.5.2021.03.12.15.25.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 12 Mar 2021 15:25:29 -0800 (PST)
Date: Fri, 12 Mar 2021 17:25:22 -0600
From: Glenn Washburn <development@efficientek.com>
To: Bruce Dubbs <bruce.dubbs@gmail.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: GRUB 2.06~rc1 released
Message-ID: <20210312171530.405df327@crass-HP-ZBook-15-G2>
In-Reply-To: <7784ab76-673e-23b4-80d7-6a8a9456bf8d@gmail.com>
References: <20210312195745.42xh57cmbk5lxspd@tomti.i.net-space.pl>
 <7784ab76-673e-23b4-80d7-6a8a9456bf8d@gmail.com>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.17.4 (GTK+ 2.24.32; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::230;
 envelope-from=development@efficientek.com; helo=mail-oi1-x230.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Fri, 12 Mar 2021 23:25:35 -0000

Hi Bruce,

On Fri, 12 Mar 2021 15:30:01 -0600
Bruce Dubbs <bruce.dubbs@gmail.com> wrote:

> On 3/12/21 1:57 PM, Daniel Kiper wrote:
> > Hi all,
> >=20
> > The GRUB maintainers are proud to announce the GRUB 2.06~rc1 that
> > has been just released.
>=20
> Congratulations.
>=20
> For LFS, we do a very simple build in a sparse environment.  Here are
> a few observations.
>=20
> We use:
>=20
> ./configure --prefix=3D/usr          \
>              --sbindir=3D/sbin        \
>              --sysconfdir=3D/etc      \
>              --disable-efiemu       \
>              --disable-werror
>=20
> That works cleanly.  However there are two files that generate
> warnings:
>=20
> ./grub-core/script/parser.y:92.1-12: warning: deprecated directive:=20
> =E2=80=98%pure-parser=E2=80=99, use =E2=80=98%define api.pure=E2=80=99 [-=
Wdeprecated]
>     92 | %pure-parser
>        | ^~~~~~~~~~~~
>        | %define api.pure
>=20
> ./grub-core/script/parser.y: warning: fix-its can be applied.  Rerun=20
> with option '--update'. [-Wother]
>=20
> grub-core/lib/libgcrypt-grub/cipher/rijndael.c: In function
> =E2=80=98do_setkey=E2=80=99: grub-core/lib/libgcrypt-grub/cipher/rijndael=
.c:229:9:
> warning: suggest braces around empty body in an =E2=80=98if=E2=80=99 stat=
ement
> [-Wempty-body] 229 |         ;
>        |         ^
>=20
> grub-core/lib/libgcrypt-grub/cipher/rijndael.c:352:21: warning:=20
> comparison of integer expressions of different signedness: =E2=80=98int=
=E2=80=99 and=20
> =E2=80=98unsigned int=E2=80=99 [-Wsign-compare]
>    352 |       for (i =3D 0; i < keylen; i++)
>        |                     ^
>=20
> It seems that the above is run twice by make, but the fixes are
> trivial.

I'm curious, what compiler and version are you using?

> For make check, I get 43 failures.  Many appear to be due to our
> sparse environment.  In most cases I think these tests should be SKIP
> instead of FAIL, but I'll follow up with a more detailed report later.

I'm looking forward to the report. I think ideally the tests should use
a very minimal common set of utilities (with some obvious exceptions
like qemu and mkfs.*). The tests should only SKIP if its not an
appropriate test for the configured target. More likely, they should
ERROR to indicated that there was a failure to run the test, not a
failure of what the test was testing. This lets the tester know that
there's likely an environmental issue that needs to be fixed to get
tests working as they should.

Glenn

>    -- Bruce
>       linuxfromscratch.org
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

