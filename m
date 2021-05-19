Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1ljO6h-0002Xi-Ge
	for mharc-grub-devel@gnu.org; Wed, 19 May 2021 11:27:35 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:44884)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <arei@altlinux.org>) id 1ljO6b-0002Qt-Ac
 for grub-devel@gnu.org; Wed, 19 May 2021 11:27:29 -0400
Received: from air.basealt.ru ([194.107.17.39]:33176)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <arei@altlinux.org>) id 1ljO6Y-0005eu-Iq
 for grub-devel@gnu.org; Wed, 19 May 2021 11:27:28 -0400
Received: by air.basealt.ru (Postfix, from userid 490)
 id EEBB3589883; Wed, 19 May 2021 15:27:21 +0000 (UTC)
Received: from mail-lj1-f178.google.com (mail-lj1-f178.google.com
 [209.85.208.178])
 by air.basealt.ru (Postfix) with ESMTPSA id 06A0A589431
 for <grub-devel@gnu.org>; Wed, 19 May 2021 15:27:19 +0000 (UTC)
Received: by mail-lj1-f178.google.com with SMTP id 131so16128178ljj.3
 for <grub-devel@gnu.org>; Wed, 19 May 2021 08:27:19 -0700 (PDT)
X-Gm-Message-State: AOAM531Uc/ESkUj8PQm9lg7xmhndyVOqcRw3y67KrAXKIhBDwwbkXmsl
 XeeVMQqeuD7XuHcOdX8Q5KxyqLgis2hIq3aXVkU=
X-Google-Smtp-Source: ABdhPJx/yK4AQ6coJr7WAURJ8TrPmYnH6aRAdinD5F240bFWhckVTw1N6VvkMaAUy6JY8A9EPkFVJvsN4NGNsRuIzoM=
X-Received: by 2002:a05:651c:2cd:: with SMTP id
 f13mr9382213ljo.76.1621438038686; 
 Wed, 19 May 2021 08:27:18 -0700 (PDT)
MIME-Version: 1.0
References: <38C8B1A2-FCC0-4472-BE47-2A4AABD355F7@wdc.com>
 <CANA1cB+8yO-T-GMU7naFf2PozZjoyM-0zzAQL+Bz1tZL8VjyWg@mail.gmail.com>
 <20210408152621.vnmteb3v7wzzl5i7@tomti.i.net-space.pl>
 <CANA1cBLs5rSpCYL971=3eBxb5h-wEMwZdPWkt_WA_+EDmc01Lg@mail.gmail.com>
In-Reply-To: <CANA1cBLs5rSpCYL971=3eBxb5h-wEMwZdPWkt_WA_+EDmc01Lg@mail.gmail.com>
From: Nikita Ermakov <arei@altlinux.org>
Date: Wed, 19 May 2021 18:26:42 +0300
X-Gmail-Original-Message-ID: <CANA1cBL7cL2KbyJyfh_D9y+0DX+Y16y7_7totZcJ6kKTcaCZ3A@mail.gmail.com>
Message-ID: <CANA1cBL7cL2KbyJyfh_D9y+0DX+Y16y7_7totZcJ6kKTcaCZ3A@mail.gmail.com>
Subject: Re: GRUB loader support for RISC-V Linux
To: Daniel Kiper <dkiper@net-space.pl>
Cc: Ard Biesheuvel <ard.biesheuvel@arm.com>, Atish Patra <Atish.Patra@wdc.com>,
 Heinrich Schuchardt <xypron.glpk@gmx.de>,
 GRUB development mailing list <grub-devel@gnu.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=194.107.17.39; envelope-from=arei@altlinux.org;
 helo=air.basealt.ru
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Wed, 19 May 2021 15:27:29 -0000

Hi!

I'm sorry for such a long delay.
I rebased Ard's patches to the current master branch and then rebased
Atish's patches on top of the Ard's patches. It almost worked, except
that load_file2 and device_path GUIDs were allocated on a stack and
therefore were overridden outside of the function scope. This [1]
commit fixes that.
The branch with the work could be found here [2].

I prepared a QEMU image with this GRUB for demonstration.
The QEMU image could be found here [3] (SHA1:
911270c583248c656b9a105910344b96e8c6ad02).
The default password for root is:
Login: root
Password: alt

For convenience one could use the OpenSBI+U-Boot payload for QEMU from
this RPM package [4].
$ rpm2cpio opensbi-firmware-generic-0.9-alt1.noarch.rpm | cpio -idv
./usr/share/opensbi/generic/firmware/fw_payload.bin
$ qemu-system-riscv64 -nographic -machine virt -bios
./usr/share/opensbi/generic/firmware/fw_payload.bin -m 2G -smp cpus=3D4
-drive file=3Dregular-jeos-systemd-alpha20210519-riscv64.qcow2c,id=3Dhd0
-device virtio-blk-device,drive=3Dhd0 -netdev
user,id=3Deth0,hostfwd=3Dtcp::6660-:22 -device
virtio-net-device,netdev=3Deth0

A little snippet from the Linux kernel booting:

Loading Linux vmlinuz ...
Loading initial ramdisk ...
EFI stub: Booting Linux Kernel...
EFI stub: Using DTB from configuration table
EFI stub: Loaded initrd from LINUX_EFI_INITRD_MEDIA_GUID device path
EFI stub: Exiting boot services and installing virtual address map...
[    0.000000] Linux version 5.11.8-un-def-alt1.rv64
(builder@localhost.localdomain) (gcc-9 (GCC) 9.2.1 20190827 (ALT
9.2.1-alt3), GNU ld (GNU Binutils) 2.31.1.20181202) #1 SMP Thu Apr 8
12:07:41 UTC 2021
[    0.000000] OF: fdt: Ignoring memory range 0x80000000 - 0x80200000
[    0.000000] efi: EFI v2.80 by Das U-Boot
[    0.000000] efi: RTPROP=3D0xfe72f020 SMBIOS=3D0xfe72b000 MEMRESERVE=3D0x=
dcb31020
[    0.000000] OF: fdt: Ignoring memory block 0x80000000 - 0x80020000
[    0.000000] OF: fdt: Ignoring memory range 0x80020000 - 0x80200000
[    0.000000] Initial ramdisk at: 0x(____ptrval____) (4009984 bytes)


[1] http://git.altlinux.org/people/arei/public/grub.git?p=3Dgrub.git;a=3Dco=
mmit;h=3Dcd03f6d285c91d39b819fe635c592602265ef6ce
[2] http://git.altlinux.org/people/arei/public/grub.git?p=3Dgrub.git;a=3Dsh=
ortlog;h=3Drefs/heads/wip-efi
[3] http://ftp.altlinux.org/pub/people/arei/images/grub-efi/regular-jeos-sy=
stemd-alpha20210519-riscv64.qcow2c
[4] http://ftp.altlinux.org/pub/distributions/ALTLinux/ports/riscv64/Sisyph=
us/noarch/RPMS.classic/opensbi-firmware-generic-0.9-alt1.noarch.rpm

On Sat, 10 Apr 2021 at 11:18, Nikita Ermakov <arei@altlinux.org> wrote:
>
> Hei,
>
> On Thu, 8 Apr 2021 at 18:26, Daniel Kiper <dkiper@net-space.pl> wrote:
> >
> > Hey,
> >
> > On Wed, Apr 07, 2021 at 06:48:54PM +0300, Nikita Ermakov wrote:
> > > Hi Atish,
> > >
> > > Thank you for the answer.
> > >
> > > On Sun, 4 Apr 2021 at 18:42, Atish Patra <Atish.Patra@wdc.com> wrote:
> > > > Hi Nikita,
> > > > Yes. It was discussed earlier that we should consolidate riscv &
> > > > ARM64 implementation as the ARM64 has a very generic implementation=
.
> > > > RISC-V should also use LOAD_FILE2 always.
> >
> > I was going to ask about it at some point. So, I am happy that you
> > brought this up guys.
> >
> > > > However, I couldn=E2=80=99t get time to revise the patches. I am on=
 leave
> > > > until May. Is it possible to revise your patch series based on abov=
e
> > > > suggestions ? You can takeover my patches if you want or just start
> > > > from the scratch.
> > >
> > > Yes, I will try to implement these suggestions.
> >
> > May I ask you to take a look at [1] too? This patch set waits for revie=
w
> > but I think it is good starting point. Or at least reference point...
> >
> Sure!
>
> > Daniel
> >
> > [1] https://lists.gnu.org/archive/html/grub-devel/2020-10/msg00124.html
>

--
Thanks,
Nikita
B8 00 4C CD 21

