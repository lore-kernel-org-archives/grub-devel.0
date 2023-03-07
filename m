Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pZL6k-00020g-1s
	for mharc-grub-devel@gnu.org; Mon, 06 Mar 2023 19:23:10 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <atishp@atishpatra.org>)
 id 1pZL6i-00020U-VH
 for grub-devel@gnu.org; Mon, 06 Mar 2023 19:23:08 -0500
Received: from mail-pj1-x1032.google.com ([2607:f8b0:4864:20::1032])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <atishp@atishpatra.org>)
 id 1pZL6g-0006Cr-Ux
 for grub-devel@gnu.org; Mon, 06 Mar 2023 19:23:08 -0500
Received: by mail-pj1-x1032.google.com with SMTP id
 m8-20020a17090a4d8800b002377bced051so14980423pjh.0
 for <grub-devel@gnu.org>; Mon, 06 Mar 2023 16:23:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=atishpatra.org; s=google; t=1678148585;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=lcjteIlpRIdbSdtt5UmMkiEIPXro1U9yUspIS55u37M=;
 b=ZBWXx983kYdIaE/AC4Tk7q8HHOfklBEq17JD1gFdFnyGO/mhhdS2eb6T+exWgCjQHW
 Kk93IRIfH9Xid3Ofa1h/WHxvxFqqc1g+Gsv/F2fY63DLcWaOnUpfKYeSRmaaZvk1//1R
 5G7bVm6JpJ/RqCTOfs/LfEyIHjvfj4p++FDjk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112; t=1678148585;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=lcjteIlpRIdbSdtt5UmMkiEIPXro1U9yUspIS55u37M=;
 b=z1RATqArHzdSpHUo0Y7wq2lJSTMCiGhgUaGmP6ioizN1AsckFqmcXq4XHzwxlerzHy
 5lqUfVVJ0RMurE5/5Z8eJsSTR4pasJsL1SoppPl9p6FSK+GymNbrGa8o3qwKUkeW7T7k
 U6MDQPRPEz6PKmgTGEW27wQ4gJTBvCPDuuEZ6USdRHVG0YiXu7a1hmxXQGtK+yM9CRQA
 V+eJbknnGGv9YR544H8sdcq8W+BL/f8U3zUFaL96hLt5ZlzuPQ7x3pWw3kCxfDJ5XyBd
 TRquvLrp2o9VXvnHMnM0XV+o9HniYZeLSBE+XSMoEZS2BW46vrzFcw4ZzNq97P5lzZZf
 1awA==
X-Gm-Message-State: AO0yUKUKvbpa0Cc80VmK5lu5opY95iDJQ4tGYclIPAy5N2wur1YJsci5
 CY+0p/SRT0MBnBwas9pejnOj+318QUvfQQq+qt5yI63BsDfONI/5lw==
X-Google-Smtp-Source: AK7set8lAQtnPV6EfgNQ0lHUNc1epl96R3T9jt78aiIQW56VjMKh6cgeTvBoo+qUzeJ9EMyKVjBlNLRKjd/A9MsG6Hc=
X-Received: by 2002:a17:90a:c257:b0:233:bada:17b5 with SMTP id
 d23-20020a17090ac25700b00233bada17b5mr4756118pjx.4.1678148585121; Mon, 06 Mar
 2023 16:23:05 -0800 (PST)
MIME-Version: 1.0
References: <CAOnJCUL9uM3hkALn5c=0cayTzwP6qZY-ESjW1WX+xZQCPiLnEA@mail.gmail.com>
 <20230306205923.q3tuox3jesh6v6mu@tomti.i.net-space.pl>
 <3222720.44csPzL39Z@fabians-envy>
In-Reply-To: <3222720.44csPzL39Z@fabians-envy>
From: Atish Patra <atishp@atishpatra.org>
Date: Mon, 6 Mar 2023 16:22:53 -0800
Message-ID: <CAOnJCUK1BNapzrL3J-tRXjei_49HfMoedttMQtSM=fOog+ZNhg@mail.gmail.com>
Subject: Re: strange grub error on ARM64
To: Fabian Vogt <fvogt@suse.de>
Cc: grub-devel@gnu.org, glin@suse.com, mchang@suse.com, 
 Daniel Kiper <dkiper@net-space.pl>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::1032;
 envelope-from=atishp@atishpatra.org; helo=mail-pj1-x1032.google.com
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
X-List-Received-Date: Tue, 07 Mar 2023 00:23:09 -0000

On Mon, Mar 6, 2023 at 1:25=E2=80=AFPM Fabian Vogt <fvogt@suse.de> wrote:
>
> Hi,
>
> Am Montag, 6. M=C3=A4rz 2023, 21:59:23 CET schrieb Daniel Kiper:
> > Adding Gary and Michael...
> >
> > Gary, Michael, could you help with this? Or at least forward this email
> > to folks who may help...
> >
> > Daniel
> >
> > On Mon, Mar 06, 2023 at 10:56:52AM -0800, Atish Patra wrote:
> > > Hi,
> > > I am working on a cross-architecture cleanup series that removes the
> > > arch specific headers from RISC-V, ARM, ARM64 and unifies the linux
> > > loader on ARM64 & Linux.
> > >
> > > The v7 version can be found here.
> > > https://lists.gnu.org/archive/html/grub-devel/2023-02/msg00046.html
> > >
> > > It had a few bugs which are fixed and can be found here.
> > >
> > > Here are the patches
> > > https://github.com/atishp04/grub/commits/riscv_uefi_v8
> > >
> > > Anybody with ARM64 and/or test setup: Can you please do a quick test
> > > to see if you see similar or any other failure ?
> > >
> > > I noticed a very strange error during ARM64 testing. I have probably
> > > done something stupid during the grub build
> > > as I can reproduce this with upstream grub as well.
> > >
> > > I was trying to boot an OpenSuse image in qemu virt machine for ARM64=
 as per
> > > the instructions[1]. The stock grub image works fine however my custo=
m
> > > build fails to boot
> > > and drops to the grub command line. It seems the grub detects the dis=
k
> > > but doesn't read the root partition correctly on my cross-compiled im=
age.
> > > It has one additional directory ("@") which I don't see when I mount
> > > the disk. it doesn't list any files as well.
>
> What you see is the expected behaviour with upstream GRUB.
> The btrfs volume contains various subvolumes below @ which are mounted in=
to the
> root file system at various points. The root filesystem itself is at
> @/.snapshots/<number>/snapshot/ and set as the default subvolume. That's =
what
> is mounted in a running system if you pass default flags. To see the same=
 as
> GRUB, you can do mount -o subvolume=3D/ /dev/foo3 /mnt.
>

Thanks!! Thank god I am not crazy as I thought I was ;)

> Downstream there's a patch (and multiple related ones) that makes GRUB mo=
unt
> the default subvolume instead of the root of the filesystem:
> https://build.opensuse.org/package/view_file/openSUSE:Factory/grub2/grub2=
-btrfs-03-follow_default.patch?expand=3D1&rev=3D285
>

Is this the only patch or I need to pull all the patches on that tree
to make it work ?

Is there an easy way to test upstream grub stuff on ARM64 in case I
need to pull more dependent patches to make it work?

> The design of the "Boot into Snapshot" functionality relies on this.
>
> > > =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D Cross compiled grub image =3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> > > grub> ls -l (hd0,gpt3)/
> > > DIR          20230302080325 @/
> > >
> > > grub> ls -l (hd0,gpt3)/@/
> > > DIR          20230302080326 boot/
> > > DIR         srv/
> > > DIR          20230302080326 usr/
> > > DIR         opt/
> > > DIR          20230302080326 home/
> > > DIR         var/
> > > DIR         tmp/
> > > DIR         root/
> > >
> > > grub> ls -l (hd0,gpt3)/@/boot/
> > > DIR          20230302080326 grub2/
> > >
> > > grub>
> > > =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D Stock grub image from the Ope=
nSuse image=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> > > grub> ls (hd0,gpt3)/
> > > dev/ run/ boot/ config.partids lib sbin srv/ usr/ opt/ config.bootopt=
ions lib64
> > > .snapshots/ bin home/ etc/ var/ tmp/ sys/ mnt/ proc/ root/
> > >
> > > The same build steps works fine for RISC-V for OpenSuse image though.
> > > However, I couldn't figure out what it was. Any help is appreciated.
>
> It's possible that it does not use snapshot or not even btrfs.
>
> Cheers,
> Fabian
>
> > > [1] https://en.opensuse.org/openSUSE:AArch64
> > >
> > > --
> > > Regards,
> > > Atish
> >
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > https://lists.gnu.org/mailman/listinfo/grub-devel
>
>


--=20
Regards,
Atish

