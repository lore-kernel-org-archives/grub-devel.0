Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1ptrsm-0003UF-SM
	for mharc-grub-devel@gnu.org; Tue, 02 May 2023 11:25:36 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <wuxiaotian@loongson.cn>)
 id 1ptrsj-0003Tc-T6
 for grub-devel@gnu.org; Tue, 02 May 2023 11:25:33 -0400
Received: from mail.loongson.cn ([114.242.206.163] helo=loongson.cn)
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <wuxiaotian@loongson.cn>) id 1ptrsf-0007Vr-6q
 for grub-devel@gnu.org; Tue, 02 May 2023 11:25:33 -0400
Received: from loongson.cn (unknown [10.40.24.23])
 by gateway (Coremail) with SMTP id _____8BxLutXK1FkHrMDAA--.6068S3;
 Tue, 02 May 2023 23:25:12 +0800 (CST)
Received: from [10.40.24.23] (unknown [10.40.24.23])
 by localhost.localdomain (Coremail) with SMTP id
 AQAAf8Bx37dSK1FkkolGAA--.2766S2; 
 Tue, 02 May 2023 23:25:06 +0800 (CST)
Message-ID: <120f073442181cffff8338a6c3619cd105e7c085.camel@loongson.cn>
Subject: Re: [PATCH v16 10/10] tests: Add LoongArch to various test cases
From: Xiaotian Wu <wuxiaotian@loongson.cn>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: git@xen0n.name, daniel.kiper@oracle.com, ardb@kernel.org, 
 chenhuacai@kernel.org, atishp@rivosinc.com, Glenn Washburn
 <development@efficientek.com>
Date: Tue, 02 May 2023 23:25:06 +0800
In-Reply-To: <20230428223626.0f5989ac@crass-HP-ZBook-15-G2>
References: <20230427074309.15928-1-wuxiaotian@loongson.cn>
 <20230427074622.16130-4-wuxiaotian@loongson.cn>
 <20230428223626.0f5989ac@crass-HP-ZBook-15-G2>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.46.4 
MIME-Version: 1.0
X-CM-TRANSID: AQAAf8Bx37dSK1FkkolGAA--.2766S2
X-CM-SenderInfo: 5zx0xtprwlt0o6or00hjvr0hdfq/1tbiAQATCGRQ-XwCGQAGsy
X-Coremail-Antispam: 1Uk129KBjvAXoWfGrW5GF1UKryUtw15AFWDJwb_yoW8XFWDto
 WrKry3u3W5Gr45Gr1DGryUJr1rGF1UGr1DJr1UWrnrJr4fXF45J34UJ34jqay7Jr48uFyD
 JF1UJr1UGFy2qFykn29KB7ZKAUJUUUU5529EdanIXcx71UUUUU7KY7ZEXasCq-sGcSsGvf
 J3Ic02F40EFcxC0VAKzVAqx4xG6I80ebIjqfuFe4nvWSU5nxnvy29KBjDU0xBIdaVrnRJU
 UUyCb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I20VC2zVCF04k26cxKx2IYs7xG6rWj6s
 0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48ve4kI8wA2z4x0
 Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xIIjxv20xvEc7CjxVAFwI0_Jr0_Gr1l84
 ACjcxK6I8E87Iv67AKxVW8JVWxJwA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_Gr0_Gr1UM2AI
 xVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI12xvs2x26I8E6xACxx1l5I8CrVACY4xI64
 kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r106r15McIj6I8E87Iv67AKxVWUJVW8JwAm
 72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41l42xK82IYc2Ij64vIr41l4I8I3I0E4I
 kC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWU
 WwC2zVAF1VAY17CE14v26r126r1DMIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr
 0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r1j6r4UMIIF0xvE42xK8VAvwI8IcIk0rVWU
 JVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r1j6r4UYx
 BIdaVFxhVjvjDU0xZFpf9x07UWHqcUUUUU=
Received-SPF: pass client-ip=114.242.206.163;
 envelope-from=wuxiaotian@loongson.cn; helo=loongson.cn
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, PDS_BTC_ID=0.127,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001,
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
X-List-Received-Date: Tue, 02 May 2023 15:25:34 -0000

=E5=9C=A8 2023-04-28=E6=98=9F=E6=9C=9F=E4=BA=94=E7=9A=84 22:36 -0500=EF=BC=
=8CGlenn Washburn=E5=86=99=E9=81=93=EF=BC=9A
> On Thu, 27 Apr 2023 15:46:22 +0800
> Xiaotian Wu <wuxiaotian@loongson.cn> wrote:
>=20
> > I ran the test suite on a 3A5000 desktop, a LoongArch architecture
> > machine, using Archlinux for LoongArch distro, see
> > https://github.com/loongarchlinux.
> >=20
> > Some software versions are:
> > * linux 6.3.0-rc4
> > * gcc 13.0.1 20230312
> > * binutils 2.40
> > * qemu 7.2.0
> >=20
> > The test results of running "make check" with qemu 7.2 are as
> > follows:
> >=20
> > =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> > =C2=A0=C2=A0 GRUB 2.11: ./test-suite.log
> > =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> >=20
> > =C2=A0 # TOTAL: 85
> > =C2=A0 # PASS:=C2=A0 73
> > =C2=A0 # SKIP:=C2=A0 8
> > =C2=A0 # XFAIL: 0
> > =C2=A0 # FAIL:=C2=A0 2
> > =C2=A0 # XPASS: 0
> > =C2=A0 # ERROR: 2
> >=20
> > .. contents:: :depth: 2
> >=20
> > ERROR: f2fs_test
> > =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> >=20
> > mount: /tmp/grub-fs-
> > tester.20230418175640563815408.f2fs.UDs/f2fs_rw:
> > unknown filesystem type 'f2fs'. dmesg(1) may have more information
> > after failed mount system call. MOUNT FAILED.
> > ERROR f2fs_test (exit status: 99)
> >=20
> > FAIL: hfs_test
> > =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> >=20
> > recode: Request `utf8..macroman' is erroneous
> > mkfs.hfs: name required with -v option
> > FAIL hfs_test (exit status: 1)
> >=20
> > ERROR: zfs_test
> > =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> >=20
> > zpool not installed; cannot test zfs.
> > ERROR zfs_test (exit status: 99)
> >=20
> > SKIP: pata_test
> > =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> >=20
> > SKIP pata_test (exit status: 77)
> >=20
> > SKIP: ahci_test
> > =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> >=20
> > SKIP ahci_test (exit status: 77)
> >=20
> > SKIP: uhci_test
> > =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> >=20
> > SKIP uhci_test (exit status: 77)
> >=20
> > SKIP: ohci_test
> > =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> >=20
> > SKIP ohci_test (exit status: 77)
> >=20
> > SKIP: ehci_test
> > =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> >=20
> > SKIP ehci_test (exit status: 77)
> >=20
> > SKIP: fddboot_test
> > =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> >=20
> > SKIP fddboot_test (exit status: 77)
> >=20
> > SKIP: netboot_test
> > =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> >=20
> > SKIP netboot_test (exit status: 77)
> >=20
> > SKIP: pseries_test
> > =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> >=20
> > SKIP pseries_test (exit status: 77)
> >=20
> > FAIL: grub_func_test
> > =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> >=20
> > WARNING: Image format was not specified for
> > '/tmp/grub-shell.HeTAD8Ty3U/grub.iso' and probing guessed raw.
> > Automatically detecting the format is dangerous for raw images,
> > write
> > operations on block 0 will be restricted. Specify the 'raw' format
> > explicitly to remove the restrictions. Functional test failure:
> > shift_test: ... gfxterm_menu_640x480xi16:3 failed: 0xce34981e vs
> > 0xd9f04953 tests/video_checksum.c:checksum:615: assert failed: 0
> > Checksum gfxterm_menu_640x480xi16:2 failed: 0xa8fb749d vs
> > 0xbf3fa5d0
> > =C2=A0tests/video_checksum.c:checksum:615: assert failed: 0 Checksum
> > gfxterm_menu_640x480xi16:1 failed: 0xce34981e vs 0xd9f04953
> > gfxterm_menu: FAIL
> > ...
> > videotest_checksum:
> > videotest_checksum: PASS
> > exfctest:
> > exfctest: PASS
> > TEST FAILURE
> > FAIL grub_func_test (exit status: 1)
> >=20
> > We got 2 errors:
> >=20
> > * f2fs_test
> > The kernel uses 16k pages, causing failures when loading the f2fs
> > kernel module, see
> > https://github.com/torvalds/linux/blob/master/fs/f2fs/super.c#L4670
> > This error can be ignored.
> >=20
> > * zfs_test
> > zfs does not support the LoongArch architecture and is not
> > compatible
> > with the 6.3 kernel.
> > This error can be ignored.
> >=20
> > We got 2 failures:
> >=20
> > * hfs_test
> > I use recode 3.7.14-1 on Archlinux, running `recode -l` gives no
> > output `MacRoman`, so we get this error.
> > On Linux systems that support LoongArch, there is currently no need
> > to use HFS, so this failure can be ignored.
>=20
> This might be because the "mac-roman" kernel module is not loaded.
> Regardless, I think its fine for the HFS tests to not work on this
> architecture.
>=20
> >=20
> > * grub_func_test
> > I don't know the reason for this failure. I guess it may be related
> > to qemu's edk2. In the previous review, I was told that the failure
> > here is the expected behavior. So, we can ignore this failure.
>=20
> The above all seems good to me.
>=20
> > Signed-off-by: Xiaotian Wu <wuxiaotian@loongson.cn>
> > ---
> > =C2=A0tests/ahci_test.in=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 |=C2=A0 2 +=
-
> > =C2=A0tests/ehci_test.in=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 |=C2=A0 2 +=
-
> > =C2=A0tests/grub_func_test.in=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 |=C2=A0 2 ++
> > =C2=A0tests/ohci_test.in=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 |=C2=A0 2 +=
-
> > =C2=A0tests/pata_test.in=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 |=C2=A0 2 +=
-
> > =C2=A0tests/uhci_test.in=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 |=C2=A0 2 +=
-
> > =C2=A0tests/util/grub-shell-luks-tester.in |=C2=A0 3 +++
> > =C2=A0tests/util/grub-shell.in=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 | 15 +++++++++++++++
> > =C2=A08 files changed, 25 insertions(+), 5 deletions(-)
> >=20
> > diff --git a/tests/ahci_test.in b/tests/ahci_test.in
> > index 6d2e61d4e..70646a24e 100644
> > --- a/tests/ahci_test.in
> > +++ b/tests/ahci_test.in
> > @@ -30,7 +30,7 @@ case
> > "${grub_modinfo_target_cpu}-${grub_modinfo_platform}" in mips*-arc
> > >=20
> > mips*-qemu_mips) exit 77;;
> > =C2=A0=C2=A0=C2=A0=C2=A0 # FIXME: No native drivers are available for t=
hose
> > -=C2=A0=C2=A0=C2=A0 powerpc-ieee1275 | sparc64-ieee1275 | arm*-efi)
> > +=C2=A0=C2=A0=C2=A0 powerpc-ieee1275 | sparc64-ieee1275 | arm*-efi | lo=
ongarch64-
> > efi)
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0exit 77;;
> > =C2=A0esac
> > =C2=A0
> > diff --git a/tests/ehci_test.in b/tests/ehci_test.in
> > index df671b4b6..bf823a5de 100644
> > --- a/tests/ehci_test.in
> > +++ b/tests/ehci_test.in
> > @@ -30,7 +30,7 @@ case
> > "${grub_modinfo_target_cpu}-${grub_modinfo_platform}" in mips*-arc
> > >=20
> > mips*-qemu_mips) exit 77;;
> > =C2=A0=C2=A0=C2=A0=C2=A0 # FIXME: No native drivers are available for t=
hose
> > -=C2=A0=C2=A0=C2=A0 powerpc-ieee1275 | sparc64-ieee1275 | arm*-efi)
> > +=C2=A0=C2=A0=C2=A0 powerpc-ieee1275 | sparc64-ieee1275 | arm*-efi | lo=
ongarch64-
> > efi)
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0exit 77;;
> > =C2=A0esac
> > =C2=A0
> > diff --git a/tests/grub_func_test.in b/tests/grub_func_test.in
> > index d43427c56..1fa3c4352 100644
> > --- a/tests/grub_func_test.in
> > +++ b/tests/grub_func_test.in
> > @@ -12,6 +12,8 @@ case
> > "${grub_modinfo_target_cpu}-${grub_modinfo_platform}" in #
> > PLATFORM:
> > Max RAM is 256M mips-qemu_mips | mipsel-qemu_mips)
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0mem=3D256M;;
> > +=C2=A0=C2=A0=C2=A0 loongarch64-efi)
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0mem=3D3G;;
> > =C2=A0=C2=A0=C2=A0=C2=A0 *)
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0mem=3D512M;;
> > =C2=A0esac
> > diff --git a/tests/ohci_test.in b/tests/ohci_test.in
> > index 741ad881f..a40d3bc0a 100644
> > --- a/tests/ohci_test.in
> > +++ b/tests/ohci_test.in
> > @@ -30,7 +30,7 @@ case
> > "${grub_modinfo_target_cpu}-${grub_modinfo_platform}" in mips*-arc
> > >=20
> > mips*-qemu_mips) exit 77;;
> > =C2=A0=C2=A0=C2=A0=C2=A0 # FIXME: No native drivers are available for t=
hose
> > -=C2=A0=C2=A0=C2=A0 powerpc-ieee1275 | sparc64-ieee1275 | arm*-efi)
> > +=C2=A0=C2=A0=C2=A0 powerpc-ieee1275 | sparc64-ieee1275 | arm*-efi | lo=
ongarch64-
> > efi)
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0exit 77;;
> > =C2=A0esac
> > =C2=A0
> > diff --git a/tests/pata_test.in b/tests/pata_test.in
> > index 31144a8fd..4d0e7d573 100644
> > --- a/tests/pata_test.in
> > +++ b/tests/pata_test.in
> > @@ -33,7 +33,7 @@ case
> > "${grub_modinfo_target_cpu}-${grub_modinfo_platform}" in i386-efi)
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0exit 77;;
> > =C2=A0=C2=A0=C2=A0=C2=A0 # FIXME: No native drivers are available for t=
hose
> > -=C2=A0=C2=A0=C2=A0 powerpc-ieee1275 | sparc64-ieee1275 | arm*-efi)
> > +=C2=A0=C2=A0=C2=A0 powerpc-ieee1275 | sparc64-ieee1275 | arm*-efi | lo=
ongarch64-
> > efi)
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0exit 77;;
> > =C2=A0=C2=A0=C2=A0=C2=A0 i386-ieee1275)
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0disk=3Dhdb
> > diff --git a/tests/uhci_test.in b/tests/uhci_test.in
> > index 5aa5eb726..de199a281 100644
> > --- a/tests/uhci_test.in
> > +++ b/tests/uhci_test.in
> > @@ -30,7 +30,7 @@ case
> > "${grub_modinfo_target_cpu}-${grub_modinfo_platform}" in mips*-arc
> > >=20
> > mips*-qemu_mips) exit 77;;
> > =C2=A0=C2=A0=C2=A0=C2=A0 # FIXME: No native drivers are available for t=
hose
> > -=C2=A0=C2=A0=C2=A0 powerpc-ieee1275 | sparc64-ieee1275 | arm*-efi)
> > +=C2=A0=C2=A0=C2=A0 powerpc-ieee1275 | sparc64-ieee1275 | arm*-efi | lo=
ongarch64-
> > efi)
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0exit 77;;
> > =C2=A0esac
> > =C2=A0
> > diff --git a/tests/util/grub-shell-luks-tester.in
> > b/tests/util/grub-shell-luks-tester.in index 258f043a6..18920619a
> > 100644 --- a/tests/util/grub-shell-luks-tester.in
> > +++ b/tests/util/grub-shell-luks-tester.in
> > @@ -72,6 +72,9 @@ case
> > "${grub_modinfo_target_cpu}-${grub_modinfo_platform}" in i386-qemu)
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0disk=3D"ata0"
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0;;
> > +=C2=A0=C2=A0=C2=A0 loongarch64-efi)
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0disk=3D"hd1"
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0;;
> > =C2=A0esac
> > =C2=A0
> > =C2=A0# Check the arguments.
> > diff --git a/tests/util/grub-shell.in b/tests/util/grub-shell.in
> > index 75f71dc1a..a0ca18e41 100644
> > --- a/tests/util/grub-shell.in
> > +++ b/tests/util/grub-shell.in
> > @@ -208,6 +208,17 @@ case
> > "${grub_modinfo_target_cpu}-${grub_modinfo_platform}" in
> > disk=3D"device
> > virtio-blk-device,drive=3Dhd1 -drive if=3Dnone,id=3Dhd1,file=3D"
> > serial_port=3Defi0 ;;
> > +=C2=A0=C2=A0=C2=A0 loongarch64-efi)
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0qemu=3Dqemu-system-loongarch=
64
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0boot=3Dhd
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0console=3Dconsole
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0trim=3D1
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0qemuopts=3D"-machine virt -c=
pu la464-loongarch-cpu -smp 4
> > -nographic -m 3G \
>=20
> Do we still need this to be 3G since you have it set to 3G in the
> functional tests already? The way you're running QEMU here, won't 3G
> of
> memory always be used? So that if you're running the tests in
> parallel,
> they might fail from not being able to allocate the needed memory?

Yes, to be honest, edk2 for qemu-system-loongarch64 has some
performance issues. I don't know the reason, but increasing memory can
solve it. It may be related to the fact that the kernel uses 16k pages
and edk2 uses 4k pages. I have tried to use 4G, 3G, 2G and 1G memory,
but only when the memory is larger than 3G, the test will pass,
otherwise most of the tests will time out and fail.
>=20
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0 -bios QEMU_EFI.fd -L ${srcdir} -L
> > /usr/share/edk2/loongarch64=C2=A0 \
>=20
> As I mentioned before, QEMU_EFI.fd is a bad name (because we want the
> source directory to be able to contain firmwares for many
> architectures). It should have the architecture encoded in it. See
> the
> Debian firmware files for ARM[1] and ARM64[2]. I can see how you just
> modeled the naming for ARM and ARM64 firmwares from grub-shell.in.
> Those are not correct for Debian and I have a patch that changes it,
> so
> they should not be used as a model.
>=20
> [1] https://packages.debian.org/sid/all/qemu-efi-arm/filelist
> [2] https://packages.debian.org/sid/all/qemu-efi-aarch64/filelist
>=20
The name of the FW compiled from EDK2 upstream source code is
QEMU_EFI.fd[1]. When DEBIAN packaged them, they were called
AAVMF_CODE.fd[2] and AAVMF32_CODE.fd[3] on aarch64 and arm, as far as I
know, renamed for compatibility with libvirt --- the paths are
hardcoded.

Because debian does not package qemu-efi-loongarch64 for edk2, I don't
know what it will be called, so it is recommended to keep the name of
the upstream output. If debian has this package, I will modify it here.
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=20
[1]
https://salsa.debian.org/qemu-team/edk2/-/blob/debian/debian/rules#L211
[2]:
https://salsa.debian.org/qemu-team/edk2/-/blob/debian/debian/rules#L216
[3]:
https://salsa.debian.org/qemu-team/edk2/-/blob/debian/debian/rules#L220


> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0 -L /usr/share/qemu-efi-loongarch64 $qemuopts"
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0disk=3D"device virtio-blk-pc=
i,drive=3Dhd1 -drive
> > if=3Dnone,id=3Dhd1,file=3D"
>=20
> I believe if you make this hd0 instead of hd1, then you will not need
> the change in grub-shell-luks-tester.in. Please verify this, and if
> so
> change this.
>=20
> Except for this...

I did this verification, but it didn't work; I modified "grubdisk" to
"hd0", but it didn't work either.

By adding the "--debug" parameter in the test script, I can get the
following information:
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=20
=C2=A0=C2=A0=C2=A0 kern/verifiers.c:212:verify: string: set debug=3D, type:=
 2=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=20
=C2=A0=C2=A0=C2=A0 cmd: cryptomount -p testpass (hd0)=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=20
=C2=A0=C2=A0=C2=A0 devices: (proc) (hd0) (hd0,gpt3) (hd0,gpt2,msdos1) (hd0,=
gpt2)
(hd0,gpt1) (hd1)
=C2=A0=C2=A0=C2=A0 error: no cryptodisk module can handle this device.=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=20
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=20
=C2=A0=C2=A0=C2=A0 1ZcwPhdTc7AV3zVLHshKnvyz4nKDLLKh=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=20
=C2=A0=C2=A0=C2=A0 cryptomount failed: 2=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=20
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=20
I think the encrypted disk is recognized as "(hd1)" in grub. If the
disk is set to "hd1" in "grub-shell-luks-tester", the correct test case
script can be generated.


>=20
> Reviewed-by: Glenn Washburn <development@efficientek.com>
>=20
> Glenn
>=20
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0serial_port=3D
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0;;
> > =C2=A0=C2=A0=C2=A0=C2=A0 *)
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0boot=3Dhd
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0qemu=3Dqemu-system-i386
> > @@ -423,6 +434,8 @@ fi
> > =C2=A0if [ x$boot =3D xhd ]; then
> > =C2=A0=C2=A0=C2=A0=C2=A0 if [ "${grub_modinfo_target_cpu}-${grub_modinf=
o_platform}" =3D
> > arm64-efi ] || [
> > "${grub_modinfo_target_cpu}-${grub_modinfo_platform}" =3D arm-efi ];
> > then device=3D"device virtio-blk-device,drive=3Dhd0 -drive
> > if=3Dnone,id=3Dhd0,file=3D"
> > +=C2=A0=C2=A0=C2=A0 elif [ "${grub_modinfo_target_cpu}-${grub_modinfo_p=
latform}" =3D
> > loongarch64-efi ]; then
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0device=3D"device virtio-blk-=
pci,drive=3Dgrubdisk -drive
> > if=3Dnone,id=3Dgrubdisk,file=3D" elif [
> > "${grub_modinfo_target_cpu}-${grub_modinfo_platform}" =3D mips-arc ];
> > then device=3D"hdb " else
> > @@ -433,6 +446,8 @@ fi
> > =C2=A0if [ x$boot =3D xcd ]; then
> > =C2=A0=C2=A0=C2=A0=C2=A0 if [ "${grub_modinfo_target_cpu}-${grub_modinf=
o_platform}" =3D
> > arm64-efi ] || [
> > "${grub_modinfo_target_cpu}-${grub_modinfo_platform}" =3D arm-efi ];
> > then device=3D"device virtio-blk-device,drive=3Dcd0 -drive
> > if=3Dnone,id=3Dcd0,media=3Dcdrom,file=3D"
> > +=C2=A0=C2=A0=C2=A0 elif [ "${grub_modinfo_target_cpu}-${grub_modinfo_p=
latform}" =3D
> > loongarch64-efi ]; then
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0device=3D"device virtio-blk-=
pci,drive=3Dgrubcd -drive
> > if=3Dnone,id=3Dgrubcd,media=3Dcdrom,file=3D" elif [
> > "${grub_modinfo_target_cpu}-${grub_modinfo_platform}" =3D
> > powerpc-ieee1275 ] && [ x$pseries !=3D xy ] ; then device=3D"-drive
> > if=3Dide,media=3Dcdrom,file=3D" else
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel



--=20
Best Regards
Xiaotian Wu


