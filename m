Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1paDEv-0002lw-Ve
	for mharc-grub-devel@gnu.org; Thu, 09 Mar 2023 05:11:15 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <atishp@atishpatra.org>)
 id 1paDEt-0002kB-Aa
 for grub-devel@gnu.org; Thu, 09 Mar 2023 05:11:11 -0500
Received: from mail-pf1-x431.google.com ([2607:f8b0:4864:20::431])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <atishp@atishpatra.org>)
 id 1paDEq-0008RJ-TZ
 for grub-devel@gnu.org; Thu, 09 Mar 2023 05:11:10 -0500
Received: by mail-pf1-x431.google.com with SMTP id fa28so1110332pfb.12
 for <grub-devel@gnu.org>; Thu, 09 Mar 2023 02:11:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=atishpatra.org; s=google; t=1678356666;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=kZBgkKXGSDnvzibJyv8w+EUPzrFmWnqf0skCUh/01rw=;
 b=I5P66BLgZ6IhZQh1TkbaOIVmr6PMpSzpuGntO73vErQfHrMr+C1KRGlRbQguN4uhJ2
 OD8qcgOgGbmr2Q4LKruAxRs7QxkOotQtacDu/aTHXtqzKs+82LTbxpqoLI0J0Hi3LtIF
 othZX4FXyyISzajxoimgyfPuWMCXNKjxU//4k=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112; t=1678356666;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=kZBgkKXGSDnvzibJyv8w+EUPzrFmWnqf0skCUh/01rw=;
 b=Hu/zBsYF1cG4Ucu8AMX7HYCcPjLQJgT348SoNY99CgO+ifk0U35BILWKcPP5FuvZAU
 /Ro61jya3hb1NY+USqorrGLrUdmI2LHPwjurKicE3bUtNJMdyuqswBDb1RZ5mB+XRkru
 g4fa6hpRAYdBHcJCXG1Ny9SCl+ba/Nou2nFD3bTO7rfcopd+wDSO+quWhSJUmsqY3teu
 UVeLhfW2/TlWLqlTu4F3UC92Jc4n2SSay+t3A/nOPLa4NkZc26/C3LoHPsYmI7snR7l/
 q9+mlW2yCIcKN+tEomiSsBK231BSwvA6qlW4VY+jjwMB4KRdiAvN6Djc2FQv2glFeKN0
 w5Iw==
X-Gm-Message-State: AO0yUKUpXkwl72EAS0rszlH/Y+sJbzMIZgflDBQlhcNmqlVP9rlb94p2
 nh2trLzyIwGCR1H0rBxSXC6J6aHja/K4QlQbfmY5
X-Google-Smtp-Source: AK7set+4QFMgzmtjJY2BzUCQI2Wmh9UGKGWPPgbFkssfCpaxYjE6KLmHm8nMCp1r/sIwFjBYYmF8nujUQqZ01Tt2hDU=
X-Received: by 2002:a63:7356:0:b0:507:8088:9e0d with SMTP id
 d22-20020a637356000000b0050780889e0dmr1640816pgn.7.1678356666608; Thu, 09 Mar
 2023 02:11:06 -0800 (PST)
MIME-Version: 1.0
References: <CAOnJCUL9uM3hkALn5c=0cayTzwP6qZY-ESjW1WX+xZQCPiLnEA@mail.gmail.com>
 <20230306205923.q3tuox3jesh6v6mu@tomti.i.net-space.pl>
 <3222720.44csPzL39Z@fabians-envy>
 <CAOnJCUK1BNapzrL3J-tRXjei_49HfMoedttMQtSM=fOog+ZNhg@mail.gmail.com>
 <20230307031741.3i5tcmxzeiecxcmj@lore>
In-Reply-To: <20230307031741.3i5tcmxzeiecxcmj@lore>
From: Atish Patra <atishp@atishpatra.org>
Date: Thu, 9 Mar 2023 02:10:54 -0800
Message-ID: <CAOnJCUJyR=X1t5CA69ucitOne4xgrR56vOdVPw8ttpU_jjEK+w@mail.gmail.com>
Subject: Re: strange grub error on ARM64
To: Michael Chang <mchang@suse.com>
Cc: Fabian Vogt <fvogt@suse.de>, grub-devel@gnu.org, glin@suse.com, 
 Daniel Kiper <dkiper@net-space.pl>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::431;
 envelope-from=atishp@atishpatra.org; helo=mail-pf1-x431.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Thu, 09 Mar 2023 10:11:11 -0000

On Mon, Mar 6, 2023 at 7:21=E2=80=AFPM Michael Chang <mchang@suse.com> wrot=
e:
>
> On Mon, Mar 06, 2023 at 04:22:53PM -0800, Atish Patra wrote:
> > On Mon, Mar 6, 2023 at 1:25=E2=80=AFPM Fabian Vogt <fvogt@suse.de> wrot=
e:
> > >
> > > Hi,
> > >
> > > Am Montag, 6. M=C3=A4rz 2023, 21:59:23 CET schrieb Daniel Kiper:
> > > > Adding Gary and Michael...
> > > >
> > > > Gary, Michael, could you help with this? Or at least forward this e=
mail
> > > > to folks who may help...
> > > >
> > > > Daniel
> > > >
> > > > On Mon, Mar 06, 2023 at 10:56:52AM -0800, Atish Patra wrote:
> > > > > Hi,
> > > > > I am working on a cross-architecture cleanup series that removes =
the
> > > > > arch specific headers from RISC-V, ARM, ARM64 and unifies the lin=
ux
> > > > > loader on ARM64 & Linux.
> > > > >
> > > > > The v7 version can be found here.
> > > > > https://lists.gnu.org/archive/html/grub-devel/2023-02/msg00046.ht=
ml
> > > > >
> > > > > It had a few bugs which are fixed and can be found here.
> > > > >
> > > > > Here are the patches
> > > > > https://github.com/atishp04/grub/commits/riscv_uefi_v8
> > > > >
> > > > > Anybody with ARM64 and/or test setup: Can you please do a quick t=
est
> > > > > to see if you see similar or any other failure ?
> > > > >
> > > > > I noticed a very strange error during ARM64 testing. I have proba=
bly
> > > > > done something stupid during the grub build
> > > > > as I can reproduce this with upstream grub as well.
> > > > >
> > > > > I was trying to boot an OpenSuse image in qemu virt machine for A=
RM64 as per
> > > > > the instructions[1]. The stock grub image works fine however my c=
ustom
> > > > > build fails to boot
> > > > > and drops to the grub command line. It seems the grub detects the=
 disk
> > > > > but doesn't read the root partition correctly on my cross-compile=
d image.
> > > > > It has one additional directory ("@") which I don't see when I mo=
unt
> > > > > the disk. it doesn't list any files as well.
> > >
> > > What you see is the expected behaviour with upstream GRUB.
> > > The btrfs volume contains various subvolumes below @ which are mounte=
d into the
> > > root file system at various points. The root filesystem itself is at
> > > @/.snapshots/<number>/snapshot/ and set as the default subvolume. Tha=
t's what
> > > is mounted in a running system if you pass default flags. To see the =
same as
> > > GRUB, you can do mount -o subvolume=3D/ /dev/foo3 /mnt.
> > >
> >
> > Thanks!! Thank god I am not crazy as I thought I was ;)
> >
> > > Downstream there's a patch (and multiple related ones) that makes GRU=
B mount
> > > the default subvolume instead of the root of the filesystem:
> > > https://build.opensuse.org/package/view_file/openSUSE:Factory/grub2/g=
rub2-btrfs-03-follow_default.patch?expand=3D1&rev=3D285
> > >
> >
> > Is this the only patch or I need to pull all the patches on that tree
> > to make it work ?
>
> You'll need other patch so that files not in default subvolume can be
> accessed through mount at grub's runtime, also to enable automatic setup
> via the utility grub-(install|mkconfig).
>
> >
> > Is there an easy way to test upstream grub stuff on ARM64 in case I
> > need to pull more dependent patches to make it work?
>
> You can also use rpm from this Open Build Service (OBS) project:
>
> https://build.opensuse.org/package/show/home:michael-chang:grub:devel/gru=
b2
>
> It is for merging upstream git with SUSE patches rebased regularly per
> month convenient to catch early build failure, find regression, try out
> new feature and so on.
>

Thanks for pointing that out. But it seems all the patches are on top
of some older release of grub.
I am trying to test patches on top of the upstream and some of these
patches may not apply cleanly.

I was looking for alternatives with other distros. But every other
distro probably carries a similar number
of out-of-tree patches.
Here is the fedora one.

https://src.fedoraproject.org/rpms/grub2/blob/rawhide/f/grub.patches

I have a small favor to ask. Is it possible for you to test out the
changes[1] on the ARM64 platform ?
You probably have to rebase suse patches on top of upstream first as
well. But you would probably do it much much much faster than me
given my limited knowledge about grub & suse.

[1] https://github.com/atishp04/grub/commits/riscv_uefi_v8

> Thanks,
> Michael
>
> >
> > > The design of the "Boot into Snapshot" functionality relies on this.
> > >
> > > > > =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D Cross compiled grub image=
 =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> > > > > grub> ls -l (hd0,gpt3)/
> > > > > DIR          20230302080325 @/
> > > > >
> > > > > grub> ls -l (hd0,gpt3)/@/
> > > > > DIR          20230302080326 boot/
> > > > > DIR         srv/
> > > > > DIR          20230302080326 usr/
> > > > > DIR         opt/
> > > > > DIR          20230302080326 home/
> > > > > DIR         var/
> > > > > DIR         tmp/
> > > > > DIR         root/
> > > > >
> > > > > grub> ls -l (hd0,gpt3)/@/boot/
> > > > > DIR          20230302080326 grub2/
> > > > >
> > > > > grub>
> > > > > =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D Stock grub image from the=
 OpenSuse image=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D
> > > > > grub> ls (hd0,gpt3)/
> > > > > dev/ run/ boot/ config.partids lib sbin srv/ usr/ opt/ config.boo=
toptions lib64
> > > > > .snapshots/ bin home/ etc/ var/ tmp/ sys/ mnt/ proc/ root/
> > > > >
> > > > > The same build steps works fine for RISC-V for OpenSuse image tho=
ugh.
> > > > > However, I couldn't figure out what it was. Any help is appreciat=
ed.
> > >
> > > It's possible that it does not use snapshot or not even btrfs.
> > >
> > > Cheers,
> > > Fabian
> > >
> > > > > [1] https://en.opensuse.org/openSUSE:AArch64
> > > > >
> > > > > --
> > > > > Regards,
> > > > > Atish
> > > >
> > > > _______________________________________________
> > > > Grub-devel mailing list
> > > > Grub-devel@gnu.org
> > > > https://lists.gnu.org/mailman/listinfo/grub-devel
> > >
> > >
> >
> >
> > --
> > Regards,
> > Atish



--=20
Regards,
Atish

