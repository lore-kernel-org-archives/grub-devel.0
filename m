Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1q9oTn-0002AH-Vs
	for mharc-grub-devel@gnu.org; Thu, 15 Jun 2023 11:01:44 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <thomas.frauendorfer@gmail.com>)
 id 1q9oTn-0002A2-6K
 for grub-devel@gnu.org; Thu, 15 Jun 2023 11:01:43 -0400
Received: from mail-wr1-x431.google.com ([2a00:1450:4864:20::431])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <thomas.frauendorfer@gmail.com>)
 id 1q9oTl-0004MW-Ed
 for grub-devel@gnu.org; Thu, 15 Jun 2023 11:01:42 -0400
Received: by mail-wr1-x431.google.com with SMTP id
 ffacd0b85a97d-30aea656e36so5924532f8f.1
 for <grub-devel@gnu.org>; Thu, 15 Jun 2023 08:01:40 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20221208; t=1686841299; x=1689433299;
 h=content-transfer-encoding:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=2qqiF8pc2P3DpOW3pBfQ9KavbSoEq8jbL3tki/fKjys=;
 b=ikeNh5u++DemyoXue6z3Tf5sHBljX0mbR+YPAL2pUS2yCzryfTvqTWv64AdFy4es8k
 j6rQ/nXVr1Orqt71z4BrrVGebaoCJa2hFt4/tB7IxWOq64uQqufZghFLms5EBsNBqlyP
 wEgFymaeoNGv7JLRlU4rVoSdA6V6ikl0CEczU+ZV672Ju0jCJiAQe4hQnKLgO23dfTqp
 7ftijUitR3XqDWa2zVeFTCFg/gBRLc5qW68UkgW0ZNgKdp8vLb+S2isJn7JDNRlc+XqP
 DnagK2v6NbPKPuHmXtZPDNcQuX/AQm4UMAa5jKic+QWEULRUi8XKPy3QXZiK4PUuyfxJ
 uQDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1686841299; x=1689433299;
 h=content-transfer-encoding:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=2qqiF8pc2P3DpOW3pBfQ9KavbSoEq8jbL3tki/fKjys=;
 b=ePWFHoY3SM+/lc35scvwDR3J+Nh2lk5OxkkpcQqF+5ahPUSGaCAJx4VlXGO2KYrcxi
 0365K0WR+skvAxwP5Or9W7EKLhA/4d4wTar1qyjJ+DOo1dRyDpJl7Ji80VKtAeioVAeh
 2b2Ptzt7kCMZH7hLYxKUmagTjEfrg9Y/Lgbkde8GWHRChmFVNkLoPM/2LJ3XB5gwEOIW
 iNaVIklbKfaerbl6KhLLBZ8/XJkKn2HdX+54TjxYWupsoxMNxVgBCtGMATzoztPR1gwb
 BofE6ElTG0mPLzBaGZ33+gGvm2yK1Egi+L26M7/rqHE0yyvZwEdX0QmA/JkEktWQwhaE
 KwhA==
X-Gm-Message-State: AC+VfDyvWYuEmP5KznRG0y3D2yIgp5Bn95NOblEVpdrzvj3xbGPfSvBV
 wCx3lXCUUdtkg489UFnjFUEE9O+0dJaHOkkSFBvl4f6Jy64=
X-Google-Smtp-Source: ACHHUZ7SL0KnYhQQ+89TpFBXc+dcn0PITnWI9+xIzw+2K8g40kOPDHeb2BjiudywrAtXjo/+rrtNVT8o0+JiwnwecBQ=
X-Received: by 2002:adf:ec0f:0:b0:30f:cc8b:de36 with SMTP id
 x15-20020adfec0f000000b0030fcc8bde36mr6011658wrn.38.1686841299377; Thu, 15
 Jun 2023 08:01:39 -0700 (PDT)
MIME-Version: 1.0
References: <20230523153145.822782-1-ardb@kernel.org>
 <20230523153145.822782-4-ardb@kernel.org>
 <20230612191953.740546c8@leda.eworm.net>
 <ZIdslzoT4Ke6N/67@tomti.i.net-space.pl>
 <706ea8ac-16c3-4985-b6dd-f8c3326b712f@archlinux.org>
 <ZInZnxU6+hoIXKzC@tomti.i.net-space.pl>
In-Reply-To: <ZInZnxU6+hoIXKzC@tomti.i.net-space.pl>
From: Thomas Frauendorfer <thomas.frauendorfer@gmail.com>
Date: Thu, 15 Jun 2023 17:01:28 +0200
Message-ID: <CAChj19MKuVTME5RoLWD+Hzi+AvXkD_STTeHZ77rGLNyLtOGUew@mail.gmail.com>
Subject: Re: [PATCH v4 3/5] efi: Drop all uses of efi_call_XX wrappers
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2a00:1450:4864:20::431;
 envelope-from=thomas.frauendorfer@gmail.com; helo=mail-wr1-x431.google.com
X-Spam_score_int: 0
X-Spam_score: -0.1
X-Spam_bar: /
X-Spam_report: (-0.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01, URI_DOTEDU=2 autolearn=no autolearn_force=no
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
X-List-Received-Date: Thu, 15 Jun 2023 15:01:43 -0000

On Wed, Jun 14, 2023 at 5:17=E2=80=AFPM Daniel Kiper <daniel.kiper@oracle.c=
om> wrote:
>
> On Mon, Jun 12, 2023 at 10:53:09PM +0200, Robin Candau wrote:
> > Le 12/06/2023 =C3=A0 21:05, Daniel Kiper a =C3=A9crit :
> > > On Mon, Jun 12, 2023 at 07:19:53PM +0200, Christian Hesse wrote:
> > > > Ard Biesheuvel <ardb@kernel.org> on Tue, 2023/05/23 17:31:
> > > > > Now that GCC can generate function calls using the correct callin=
g
> > > > > convention for us, we can stop using the efi_call_XX () wrappers,=
 and
> > > > > just dereference the function pointers directly.
> > > > >
> > > > > This avoids the untyped variadic wrapper routines, which means be=
tter
> > > > > type checking for the method calls.
> > > > Building an Arch package from current git master makes the system u=
nbootable
> > > > with just a black screen. We did biscect this and found this commit
> > > > (bb4aa6e06ee3877110a1dc0eb0d766ffac978993 in master) to be the firs=
t bad one.
> > > >
> > > > As gcc is mentioned in the commit message... We are building with g=
cc
> > > > 13.1.1-1. Any idea what is going on here?
> > > Could you provide us more details? On which architecture/target do
> > > you run tests? Does GRUB start? If yes which kernel version do you
> > > try to boot? Could you send us a link to the GRUB and kernel packages
> > > and sources? Etc...
> > >
> > > Daniel
> >
> > Hi,
> >
> > Tests have been ran on a x86_64 laptop (but the issue has been reproduc=
ed on
> > several other x86_64 machines). GRUB does not start, we don't even reac=
h the
> > GRUB menu, nothing more than a black screen at boot.
> > The kernel we're trying to boot is `linux 6.3.7-arch1-1` [1] (package [=
2]),
> > but I doubt the kernel itself is in cause as we're able to boot it with=
 a
> > GRUB package built without the bb4aa6e06ee3877110a1dc0eb0d766ffac978993
> > commit. Here's a working GRUB package [3] and a faulty one [4].
> > Sources are taken from https://git.savannah.gnu.org/git/grub.git [5].
> >
> > I remain available if you need specific tests or additional information=
.
> >
> > [1] https://archlinux.org/packages/core/x86_64/linux/
> > [2] http://www.gtlib.gatech.edu/pub/archlinux/core/os/x86_64/linux-6.3.=
7.arch1-1-x86_64.pkg.tar.zst
> > [3] https://pkgbuild.com/~eworm/grub/grub-2:2.06.r535.g6a080b9cd-2-x86_=
64.pkg.tar.zst
> > [4] https://pkgbuild.com/~eworm/grub/grub-2:2.06.r554.gc016a969d-2-x86_=
64.pkg.tar.zst
> > [5] https://gitlab.archlinux.org/archlinux/packaging/packages/grub/-/bl=
ob/main/PKGBUILD#L60
>
> It looks I was able to reproduce this problem. I will be checking what
> is going on in following days...
>
> Daniel

After looking at the patch, I would assume that the __grub_efi_api
calling convention annotiation is missing in the protocol definitions
of

include/grub/efi/console_control.h
include/grub/efi/graphics_output.h
include/grub/efi/uga_draw.h

> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

