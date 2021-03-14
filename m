Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lLIYR-000197-Dk
	for mharc-grub-devel@gnu.org; Sat, 13 Mar 2021 23:40:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:59070)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lLIYP-000173-Hu
 for grub-devel@gnu.org; Sat, 13 Mar 2021 23:40:37 -0500
Received: from mail-pg1-x529.google.com ([2607:f8b0:4864:20::529]:35149)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lLIYN-0001OL-4r
 for grub-devel@gnu.org; Sat, 13 Mar 2021 23:40:37 -0500
Received: by mail-pg1-x529.google.com with SMTP id v14so11541346pgq.2
 for <grub-devel@gnu.org>; Sat, 13 Mar 2021 20:40:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=Ohs34O7EaJYFLJLvZfbna3Gnbsm21JO+ek3xKpmAwGY=;
 b=tg86FJ6lAoQRaMeTuUMmQYa2eDx751qBoJGNB6eQo2qOZVwHvcgoFsGBBEjDUhb3j9
 Qc+06nFx3wKm4Bji26q7iuLfOWa5V+YoM3Y4WXi/S4xwKLQ8r8kebpgYnzVXmjNRDxqY
 y4QOh8cXFlgLw8Lr/xFRbRd6Yzd/u+UsUvoBuNZbCbeFAhVXArxKMtq2MnPvP2OBm1In
 m5v/WeuFNraM6LoHBFPG3ea0AtoU0v6WPPMSiQgZnbff7udyWH9px1Fpn4WVDGAjv4Gm
 6YNem1ckJRTWhgOa5PV0T/ThRI0f5Z7+OGZaZUUPHMaLjJBqTsPmEIl4AW59017dLTDv
 U/ug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=Ohs34O7EaJYFLJLvZfbna3Gnbsm21JO+ek3xKpmAwGY=;
 b=S8jIqadDH/MBX2wzCDvEWTQen/qMtZP7xgyTmXgyhPIDG37ZvUB+7YOpDwiDcr4P30
 ESXTMvPybJQuB4e4eLsji9gMtEkXPpzBQKHAZi5MGyGkaz/vPy/G9VGu7KDxflHljiwd
 wrd3LSOWt/HrwsANAcDILm2ZjKNWwRQnkCVB26/XcL8H/ylweFvx0gcso/lrYxphCBMT
 gowtEYNIQcE/I5pK261K2RHx6x5C3kI0/xLLU3YO4H+7TGvWUphUeqx9bmJpfHGCBXat
 9nl//7m5x0eHvtKnMKLi1LM9VLh8ZNZja1qoFefpUlyZQP4LeGEI3HBriTc0R38S1bEG
 Vl2A==
X-Gm-Message-State: AOAM5317xnDADvOEoEwhXmMqNNXknQ8sYMG65Ad4dWTtvuz+BYJSsyK9
 UCLzV5eSwREnOgRa2C1XJWlRfw==
X-Google-Smtp-Source: ABdhPJw4wAkCtkxc9Lwte8IXhNlqnzLMIFm91ytlB1FzSGcmxFP/oICzdJqy8IWCHoGIrGM2H4o5+w==
X-Received: by 2002:aa7:8e43:0:b029:1ed:447c:f1d4 with SMTP id
 d3-20020aa78e430000b02901ed447cf1d4mr5123021pfr.16.1615696832761; 
 Sat, 13 Mar 2021 20:40:32 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([2605:a601:aac5:3700:8954:5837:91e1:1c1b])
 by smtp.gmail.com with ESMTPSA id p20sm9365267pgb.62.2021.03.13.20.40.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 13 Mar 2021 20:40:32 -0800 (PST)
Date: Sat, 13 Mar 2021 22:40:26 -0600
From: Glenn Washburn <development@efficientek.com>
To: Bruce Dubbs <bruce.dubbs@gmail.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: GRUB 2.06~rc1 released
Message-ID: <20210313224026.6f68636a@crass-HP-ZBook-15-G2>
In-Reply-To: <95f2e6a5-1715-389b-73fe-6d3dea97369a@gmail.com>
References: <20210312195745.42xh57cmbk5lxspd@tomti.i.net-space.pl>
 <7784ab76-673e-23b4-80d7-6a8a9456bf8d@gmail.com>
 <20210312171530.405df327@crass-HP-ZBook-15-G2>
 <95f2e6a5-1715-389b-73fe-6d3dea97369a@gmail.com>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.17.4 (GTK+ 2.24.32; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::529;
 envelope-from=development@efficientek.com; helo=mail-pg1-x529.google.com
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
X-List-Received-Date: Sun, 14 Mar 2021 04:40:37 -0000

On Fri, 12 Mar 2021 17:48:27 -0600
Bruce Dubbs <bruce.dubbs@gmail.com> wrote:

> On 3/12/21 5:25 PM, Glenn Washburn wrote:
> > Hi Bruce,
> >=20
> > On Fri, 12 Mar 2021 15:30:01 -0600
> > Bruce Dubbs <bruce.dubbs@gmail.com> wrote:
> >=20
> >> On 3/12/21 1:57 PM, Daniel Kiper wrote:
> >>> Hi all,
> >>>
> >>> The GRUB maintainers are proud to announce the GRUB 2.06~rc1 that
> >>> has been just released.
> >>
> >> Congratulations.
> >>
> >> For LFS, we do a very simple build in a sparse environment.  Here
> >> are a few observations.
> >>
> >> We use:
> >>
> >> ./configure --prefix=3D/usr          \
> >>               --sbindir=3D/sbin        \
> >>               --sysconfdir=3D/etc      \
> >>               --disable-efiemu       \
> >>               --disable-werror
> >>
> >> That works cleanly.  However there are two files that generate
> >> warnings:
> >>
> >> ./grub-core/script/parser.y:92.1-12: warning: deprecated directive:
> >> =E2=80=98%pure-parser=E2=80=99, use =E2=80=98%define api.pure=E2=80=99=
 [-Wdeprecated]
> >>      92 | %pure-parser
> >>         | ^~~~~~~~~~~~
> >>         | %define api.pure
> >>
> >> ./grub-core/script/parser.y: warning: fix-its can be applied.
> >> Rerun with option '--update'. [-Wother]
> >>
> >> grub-core/lib/libgcrypt-grub/cipher/rijndael.c: In function
> >> =E2=80=98do_setkey=E2=80=99: grub-core/lib/libgcrypt-grub/cipher/rijnd=
ael.c:229:9:
> >> warning: suggest braces around empty body in an =E2=80=98if=E2=80=99 s=
tatement
> >> [-Wempty-body] 229 |         ;
> >>         |         ^
> >>
> >> grub-core/lib/libgcrypt-grub/cipher/rijndael.c:352:21: warning:
> >> comparison of integer expressions of different signedness: =E2=80=98in=
t=E2=80=99
> >> and =E2=80=98unsigned int=E2=80=99 [-Wsign-compare]
> >>     352 |       for (i =3D 0; i < keylen; i++)
> >>         |                     ^
> >>
> >> It seems that the above is run twice by make, but the fixes are
> >> trivial.
> >=20
> > I'm curious, what compiler and version are you using?
>=20
> $ gcc --version
> gcc (GCC) 10.2.0
>=20
> $ bison --version
> bison (GNU Bison) 3.7.5
>=20
> >> For make check, I get 43 failures.  Many appear to be due to our
> >> sparse environment.  In most cases I think these tests should be
> >> SKIP instead of FAIL, but I'll follow up with a more detailed
> >> report later.
> >=20
> > I'm looking forward to the report. I think ideally the tests should
> > use a very minimal common set of utilities (with some obvious
> > exceptions like qemu and mkfs.*). The tests should only SKIP if its
> > not an appropriate test for the configured target. More likely,
> > they should ERROR to indicated that there was a failure to run the
> > test, not a failure of what the test was testing. This lets the
> > tester know that there's likely an environmental issue that needs
> > to be fixed to get tests working as they should.
>=20
> That's an interesting perspective.  To my mind the failure of a test
> can be due to a problem with the grub code, the grub test, or the=20
> environment of the test system.

Sure, and in the later two cases the test should return ERROR because
we want to know that there's a problem somewhere, whereas the first
would be a legitimate FAIL. We don't want the issues with the test
environment to mark the test as SKIP because that would occlude them.
We should be able to ignore tests that return SKIP (for instance
pseries tests on x86_64). Currently the filesystem tests will SKIP if
the tool to create the filesystem being tested is not found. This is a
problem because now we have to distinguish between SKIP tests that we
can ignore and ones we need to look at. Whereas if tests not run due to
environmental issues are marked as ERROR, along with tests that ERROR
for some other reason, it doesn't cause more work or confusion because
we should go through all those tests anyway. And failures of course
should be reserved for tests that fail due to an issue in the GRUB
code. These should be serious high priority failures. Unfortunately,
some tests are currently expected to fail, rendering the testing less
useful that it could be. Alarm bells should go off if there are any
failures on any targets, but we can't do that now because there are
expected failures in some tests. This can lead to a desensitization to
tests failures.

This is one reason I setup the GitLab CI[1] the way I did, which is to
mark some known failing tests as expected and to not fail the CI build
on certain known failing tests.

>  In my case I'm sure that most of the=20
> failures, if not all, are due to the test environment.  In my full=20
> environment, I only have qemu-system-x86_64, so I'll need to fix
> that. I should have everything else needed, but need to double check.

Glenn

[1] https://gitlab.com/gnu-grub/grub/-/pipelines/258485608

