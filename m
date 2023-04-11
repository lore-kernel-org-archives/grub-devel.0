Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pm4Hy-0001OR-0D
	for mharc-grub-devel@gnu.org; Mon, 10 Apr 2023 23:03:22 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <wuxiaotian@loongson.cn>)
 id 1pm4Hu-0001O8-69
 for grub-devel@gnu.org; Mon, 10 Apr 2023 23:03:18 -0400
Received: from mail.loongson.cn ([114.242.206.163] helo=loongson.cn)
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <wuxiaotian@loongson.cn>) id 1pm4Hp-0002AI-K9
 for grub-devel@gnu.org; Mon, 10 Apr 2023 23:03:17 -0400
Received: from loongson.cn (unknown [192.168.200.1])
 by gateway (Coremail) with SMTP id _____8BxfdrozTRktvEZAA--.28680S3;
 Tue, 11 Apr 2023 11:03:04 +0800 (CST)
Received: from [10.40.24.23] (unknown [192.168.200.1])
 by localhost.localdomain (Coremail) with SMTP id AQAAf8BxnrfnzTRkTeQdAA--.74S2;
 Tue, 11 Apr 2023 11:03:03 +0800 (CST)
Message-ID: <f9d67a2b7e6d34999684b6c89e943356091f934b.camel@loongson.cn>
Subject: Re: [PATCH v14 10/10] tests: Add LoongArch to various test cases
From: Xiaotian Wu <wuxiaotian@loongson.cn>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: git@xen0n.name, daniel.kiper@oracle.com, ardb@kernel.org, 
 chenhuacai@kernel.org, atishp@rivosinc.com
Date: Tue, 11 Apr 2023 11:02:57 +0800
In-Reply-To: <4d5a336ea84357fd60952c93b22df0b64e40dedf.camel@loongson.cn>
References: <20230408015024.5552-1-wuxiaotian@loongson.cn>
 <20230408020518.6392-1-wuxiaotian@loongson.cn>
 <65b51ce8-41e0-6e6b-fb00-2d9fa61273e6@efficientek.com>
 <5f1066666355c352e5f3c9a0b1f8f24c3913c039.camel@loongson.cn>
 <4d5a336ea84357fd60952c93b22df0b64e40dedf.camel@loongson.cn>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.46.4 
MIME-Version: 1.0
X-CM-TRANSID: AQAAf8BxnrfnzTRkTeQdAA--.74S2
X-CM-SenderInfo: 5zx0xtprwlt0o6or00hjvr0hdfq/1tbiAQASCGQz-HkJ8wAAsz
X-Coremail-Antispam: 1Uk129KBjvAXoW3urykur1rJr1kWF13ur1rWFg_yoW8JryUuo
 WrK343ua1fWF45Kr4DC3yDJr1rW3WUJrnrJr1UGrnxGr1SyF4DX3y8Ja4jga9rGrs5WFyU
 GF1DWr48CFyvvF1kn29KB7ZKAUJUUUU8529EdanIXcx71UUUUU7KY7ZEXasCq-sGcSsGvf
 J3Ic02F40EFcxC0VAKzVAqx4xG6I80ebIjqfuFe4nvWSU5nxnvy29KBjDU0xBIdaVrnRJU
 UUqY1xkIjI8I6I8E6xAIw20EY4v20xvaj40_Wr0E3s1l8cAvFVAK0II2c7xJM28CjxkF64
 kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVWUJVWUCwA2z4x0Y4vE2Ix0cI8IcVCY
 1x0267AKxVWUJVW8JwA2z4x0Y4vEx4A2jsIE14v26F4UJVW0owA2z4x0Y4vEx4A2jsIEc7
 CjxVAFwI0_GcCE3s1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqjxCEc2xF0cIa020Ex4CE
 44I27wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E74AGY7Cv6cx26rWlOx8S6xCaFVCjc4
 AY6r1j6r4UM4x0Y48IcVAKI48JMxAIw28IcxkI7VAKI48JMxAIw28IcVCjz48v1sIEY20_
 WwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4
 vE14v26r106r1rMI8E67AF67kF1VAFwI0_JF0_Jw1lIxkGc2Ij64vIr41lIxAIcVC0I7IY
 x2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Jr0_Gr1lIxAIcVCF04k26c
 xKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAF
 wI0_Jr0_GrUvcSsGvfC2KfnxnUUI43ZEXa7xRE6wZ7UUUUU==
Received-SPF: pass client-ip=114.242.206.163;
 envelope-from=wuxiaotian@loongson.cn; helo=loongson.cn
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_PASS=-0.001,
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
X-List-Received-Date: Tue, 11 Apr 2023 03:03:18 -0000

=E5=9C=A8 2023-04-10=E6=98=9F=E6=9C=9F=E4=B8=80=E7=9A=84 15:58 +0800=EF=BC=
=8CXiaotian Wu=E5=86=99=E9=81=93=EF=BC=9A
> =E5=9C=A8 2023-04-10=E6=98=9F=E6=9C=9F=E4=B8=80=E7=9A=84 15:36 +0800=EF=
=BC=8CXiaotian Wu=E5=86=99=E9=81=93=EF=BC=9A
> > =E5=9C=A8 2023-04-10=E6=98=9F=E6=9C=9F=E4=B8=80=E7=9A=84 03:20 -0300=EF=
=BC=8CGlenn Washburn=E5=86=99=E9=81=93=EF=BC=9A
> > > On 4/8/23 02:05, Xiaotian Wu wrote:
> > > > The test results of running "make check" with qemu 7.2 are as
> > > > follows:
> > > > =C2=A0=C2=A0
> > > > =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> > > > =3D=3D
> > > > =3D=3D
> > > > =3D=3D=3D=3D=3D=3D=3D=3D=3D
> > > > =C2=A0=C2=A0 Testsuite summary for GRUB 2.11
> > > > =C2=A0=C2=A0
> > > > =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> > > > =3D=3D
> > > > =3D=3D
> > > > =3D=3D=3D=3D=3D=3D=3D=3D=3D
> > > > =C2=A0=C2=A0 # TOTAL: 85
> > > > =C2=A0=C2=A0 # PASS:=C2=A0 57
> > > > =C2=A0=C2=A0 # SKIP:=C2=A0 8
> > > > =C2=A0=C2=A0 # XFAIL: 0
> > > > =C2=A0=C2=A0 # FAIL:=C2=A0 1
> > > > =C2=A0=C2=A0 # XPASS: 0
> > > > =C2=A0=C2=A0 # ERROR: 19
> > > > =C2=A0=C2=A0
> > > > =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> > > > =3D=3D
> > > > =3D=3D
> > > > =3D=3D=3D=3D=3D=3D=3D=3D=3D
> > > >=20
> > > > These ERROR cases need to be run as root user:
> > > > =C2=A0=C2=A0 ERROR: ext234_test
> > > > =C2=A0=C2=A0 ERROR: hfsplus_test
> > > > =C2=A0=C2=A0 ERROR: ntfs_test
> > > > =C2=A0=C2=A0 ERROR: reiserfs_test
> > > > =C2=A0=C2=A0 ERROR: fat_test
> > > > =C2=A0=C2=A0 ERROR: minixfs_test
> > > > =C2=A0=C2=A0 ERROR: xfs_test
> > > > =C2=A0=C2=A0 ERROR: f2fs_test
> > > > =C2=A0=C2=A0 ERROR: nilfs2_test
> > > > =C2=A0=C2=A0 ERROR: romfs_test
> > > > =C2=A0=C2=A0 ERROR: exfat_test
> > > > =C2=A0=C2=A0 ERROR: udf_test
> > > > =C2=A0=C2=A0 ERROR: hfs_test
> > > > =C2=A0=C2=A0 ERROR: jfs_test
> > > > =C2=A0=C2=A0 ERROR: btrfs_test
> > > > =C2=A0=C2=A0 ERROR: zfs_test
> > > > =C2=A0=C2=A0 ERROR: luks1_test
> > > > =C2=A0=C2=A0 ERROR: luks2_test
> > > > =C2=A0=C2=A0 ERROR: grub_cmd_cryptomount
> > >=20
> > > It would be great if you would follow the instructions in the
> > > INSTALL
> > > file to install the appropriate dependencies and to run the tests
> > > as=20
> > > root. Are you suggesting that you do not have access to the root
> > > user?
> > I can try to retest with root, but maybe the test case will fail.

I re-run the test program with sudo, the results of these 19 test cases
are: 10 passed, 5 errors, 4 failed.

The 10 passed use cases are:
PASS: ext234_test
PASS: ntfs_test
PASS: reiserfs_test
PASS: xfs_test
PASS: nilfs2_test
PASS: udf_test
PASS: jfs_test
PASS: btrfs_test
PASS: luks1_test
PASS: luks2_test

The 5 error cases are:
ERROR: minixfs_test
ERROR: f2fs_test
ERROR: romfs_test
ERROR: hfs_test
ERROR: zfs_test

minixfs_test: The kernel is not configured with minix file system
support.      =20
f2fs_test: The kernel is not configured with f2fs file system support.
romfs_test: No package provides "genromfs" on Archlinux.             =20
hfs_test:  No package provides "mkfs.hfs" on Archlinux.              =20
zfs_test: zfs has not been ported to the LoongArch architecture yet. =20

The 4 failed cases are:
FAIL: hfsplus_test
FAIL: fat_test
FAIL: exfat_test
FAIL: grub_cmd_cryptomount

hfsplus_test:
I use hfsprogs-540.1.linux3-4, the log is:
mkfs.hfsplus: invalid option -- 'w'

fat_test:
The log is:
cp: error writing '/tmp/grub-fs-
tester.20230410181941249964440.vfat12a.1g8/vfat12a_rw//american-
english': No space left on device

exfat_test:
The log give me the usage of "mkfs.exfat", it seems the "mkfs.exfat"
command does not support "-s" "-n" arguments.

grub_cmd_cryptomount:
The log is:
Error[1]: WARNING: Image format was not specified for '/tmp/grub-
shell.2fRnxAhNbU/grub.iso' and probing guessed raw.
         Automatically detecting the format is dangerous for raw
images, write operations on block 0 will be restricted.
         Specify the 'raw' format explicitly to remove the
restrictions.
error: test not verified [cryptomount failed: 2]
LUKS1 test cryptsetup defaults: FAIL
FAIL grub_cmd_cryptomount (exit status: 1)



> >=20
> > > >=20
> > > > These test cases are skipped:
> > > > =C2=A0=C2=A0 SKIP: pata_test
> > > > =C2=A0=C2=A0 SKIP: ahci_test
> > > > =C2=A0=C2=A0 SKIP: uhci_test
> > > > =C2=A0=C2=A0 SKIP: ohci_test
> > > > =C2=A0=C2=A0 SKIP: ehci_test
> > > > =C2=A0=C2=A0 SKIP: fddboot_test
> > > > =C2=A0=C2=A0 SKIP: netboot_test
> > > > =C2=A0=C2=A0 SKIP: pseries_test
> > > >=20
> > > > This test case fails because of: qemu-system-loongarch64:
> > > > ram_size
> > > > must be greater than 1G.
> > > > =C2=A0=C2=A0 FAIL: grub_func_test
> > >=20
> > > This sounds strange to me because you give QEMU 4G of memory in=20
> > > grub-shell (see below). Are you saying that you ran the tests on
> > > a=20
> > > system with 1G or less of memory?
> > >=20
> > Yes, I set the memory to 4G, but on line 16 of the
> > "tests/grub_func_test.in" file, it is reset to 512M.
> After modifying "test/grub_func_test.in", I made a test, but it
> failed,
> the log is below, I'm not sure if it's related to grub, please check,
> thanks.
>=20
> https://gist.github.com/yetist/7abfb78b84f06dc198148ce6e344d7bb
>=20
> >=20
> > > >=20
> > > > Signed-off-by: Xiaotian Wu <wuxiaotian@loongson.cn>
> > > > ---
> > > > =C2=A0 tests/ahci_test.in=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 |=C2=
=A0 2 +-
> > > > =C2=A0 tests/ehci_test.in=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 |=C2=
=A0 2 +-
> > > > =C2=A0 tests/ohci_test.in=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 |=C2=
=A0 2 +-
> > > > =C2=A0 tests/pata_test.in=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 |=C2=
=A0 2 +-
> > > > =C2=A0 tests/uhci_test.in=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 |=C2=
=A0 2 +-
> > > > =C2=A0 tests/util/grub-shell.in | 14 ++++++++++++++
> > > > =C2=A0 6 files changed, 19 insertions(+), 5 deletions(-)
> > > >=20
> > > > diff --git a/tests/ahci_test.in b/tests/ahci_test.in
> > > > index 6d2e61d4e..70646a24e 100644
> > > > --- a/tests/ahci_test.in
> > > > +++ b/tests/ahci_test.in
> > > > @@ -30,7 +30,7 @@ case "${grub_modinfo_target_cpu}-
> > > > ${grub_modinfo_platform}" in
> > > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 mips*-arc | mips*-qemu_mips)
> > > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0exit 77;;
> > > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 # FIXME: No native drivers are avail=
able for those
> > > > -=C2=A0=C2=A0=C2=A0 powerpc-ieee1275 | sparc64-ieee1275 | arm*-efi)
> > > > +=C2=A0=C2=A0=C2=A0 powerpc-ieee1275 | sparc64-ieee1275 | arm*-efi =
|
> > > > loongarch64-
> > > > efi)
> > > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0exit 77;;
> > > > =C2=A0 esac
> > > > =C2=A0=20
> > > > diff --git a/tests/ehci_test.in b/tests/ehci_test.in
> > > > index df671b4b6..bf823a5de 100644
> > > > --- a/tests/ehci_test.in
> > > > +++ b/tests/ehci_test.in
> > > > @@ -30,7 +30,7 @@ case "${grub_modinfo_target_cpu}-
> > > > ${grub_modinfo_platform}" in
> > > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 mips*-arc | mips*-qemu_mips)
> > > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0exit 77;;
> > > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 # FIXME: No native drivers are avail=
able for those
> > > > -=C2=A0=C2=A0=C2=A0 powerpc-ieee1275 | sparc64-ieee1275 | arm*-efi)
> > > > +=C2=A0=C2=A0=C2=A0 powerpc-ieee1275 | sparc64-ieee1275 | arm*-efi =
|
> > > > loongarch64-
> > > > efi)
> > > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0exit 77;;
> > > > =C2=A0 esac
> > > > =C2=A0=20
> > > > diff --git a/tests/ohci_test.in b/tests/ohci_test.in
> > > > index 741ad881f..a40d3bc0a 100644
> > > > --- a/tests/ohci_test.in
> > > > +++ b/tests/ohci_test.in
> > > > @@ -30,7 +30,7 @@ case "${grub_modinfo_target_cpu}-
> > > > ${grub_modinfo_platform}" in
> > > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 mips*-arc | mips*-qemu_mips)
> > > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0exit 77;;
> > > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 # FIXME: No native drivers are avail=
able for those
> > > > -=C2=A0=C2=A0=C2=A0 powerpc-ieee1275 | sparc64-ieee1275 | arm*-efi)
> > > > +=C2=A0=C2=A0=C2=A0 powerpc-ieee1275 | sparc64-ieee1275 | arm*-efi =
|
> > > > loongarch64-
> > > > efi)
> > > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0exit 77;;
> > > > =C2=A0 esac
> > > > =C2=A0=20
> > > > diff --git a/tests/pata_test.in b/tests/pata_test.in
> > > > index 31144a8fd..4d0e7d573 100644
> > > > --- a/tests/pata_test.in
> > > > +++ b/tests/pata_test.in
> > > > @@ -33,7 +33,7 @@ case "${grub_modinfo_target_cpu}-
> > > > ${grub_modinfo_platform}" in
> > > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 i386-efi)
> > > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0exit 77;;
> > > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 # FIXME: No native drivers are avail=
able for those
> > > > -=C2=A0=C2=A0=C2=A0 powerpc-ieee1275 | sparc64-ieee1275 | arm*-efi)
> > > > +=C2=A0=C2=A0=C2=A0 powerpc-ieee1275 | sparc64-ieee1275 | arm*-efi =
|
> > > > loongarch64-
> > > > efi)
> > > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0exit 77;;
> > > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 i386-ieee1275)
> > > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0disk=3Dhdb
> > > > diff --git a/tests/uhci_test.in b/tests/uhci_test.in
> > > > index 5aa5eb726..de199a281 100644
> > > > --- a/tests/uhci_test.in
> > > > +++ b/tests/uhci_test.in
> > > > @@ -30,7 +30,7 @@ case "${grub_modinfo_target_cpu}-
> > > > ${grub_modinfo_platform}" in
> > > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 mips*-arc | mips*-qemu_mips)
> > > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0exit 77;;
> > > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 # FIXME: No native drivers are avail=
able for those
> > > > -=C2=A0=C2=A0=C2=A0 powerpc-ieee1275 | sparc64-ieee1275 | arm*-efi)
> > > > +=C2=A0=C2=A0=C2=A0 powerpc-ieee1275 | sparc64-ieee1275 | arm*-efi =
|
> > > > loongarch64-
> > > > efi)
> > > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0exit 77;;
> > > > =C2=A0 esac
> > > > =C2=A0=20
> > > > diff --git a/tests/util/grub-shell.in b/tests/util/grub-
> > > > shell.in
> > > > index 75f71dc1a..bbeb63ef4 100644
> > > > --- a/tests/util/grub-shell.in
> > > > +++ b/tests/util/grub-shell.in
> > > > @@ -208,6 +208,16 @@ case "${grub_modinfo_target_cpu}-
> > > > ${grub_modinfo_platform}" in
> > > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0disk=3D"device virt=
io-blk-device,drive=3Dhd1 -drive
> > > > if=3Dnone,id=3Dhd1,file=3D"
> > > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0serial_port=3Defi0
> > > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0;;
> > > > +=C2=A0=C2=A0=C2=A0 loongarch64-efi)
> > > > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0qemu=3Dqemu-system-loong=
arch64
> > > > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0boot=3Dhd
> > > > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0console=3Dconsole
> > > > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0trim=3D1
> > > > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0qemuopts=3D"-machine vir=
t -cpu la464-loongarch-cpu -smp 4
> > > > -
> > > > nographic -m 4G \
> > > > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 -bios
> > > > /usr/share/edk2/loongarch64/QEMU_CODE.fd
> > > > $qemuopts"
> > >=20
> > > The tests are only officially supported on Debian. So is this
> > > firmware=20
> > > file installed from a Debian package? If so what is the package
> > > name
> > > and=20
> > > what apt repository is it located?
> >=20
> > I did a local test on archlinux, the package is "edk2-loongarch64",
> > the
> > installation directory refers to the packaging rules of fedora and
> > archlinux, it will be installed in the "/usr/share/edk2/<arch>/"
> > directory.
> >=20
> > edk2-aarch64 on fedora:
> > https://koji.fedoraproject.org/koji/rpminfo?rpmID=3D33833091
> > edk2-riscv64 on fedora:
> > https://koji.fedoraproject.org/koji/rpminfo?rpmID=3D33833092
> >=20
> > edk2-aarch64 on archlinux:
> > https://archlinux.org/packages/extra/any/edk2-aarch64/
> > edk2-arm on archlinux:
> > https://archlinux.org/packages/extra/any/edk2-arm/
> > edk2-loongarch64 on archlinux:
> > https://mirrors.wsyu.edu.cn/loongarch/archlinux/extra/os/loong64/edk2-l=
oongarch64-202211-4-any.pkg.tar.zst
> >=20
>=20
> debian doesn't support LoongArch yet, maybe I should use "-L" to load
> "QEMU_CODE.fd" from the current directory as in previous versions?
> > >=20
> > > Glenn
> > >=20
> > > > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0disk=3D"device virtio-bl=
k-pci,drive=3Dhd1 -drive
> > > > if=3Dnone,id=3Dhd1,file=3D"
> > > > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0serial_port=3D
> > > > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0;;
> > > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 *)
> > > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0boot=3Dhd
> > > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0qemu=3Dqemu-system-=
i386
> > > > @@ -423,6 +433,8 @@ fi
> > > > =C2=A0 if [ x$boot =3D xhd ]; then
> > > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 if [ "${grub_modinfo_target_cpu}-
> > > > ${grub_modinfo_platform}"
> > > > =3D
> > > > arm64-efi ] || [ "${grub_modinfo_target_cpu}-
> > > > ${grub_modinfo_platform}" =3D arm-efi ]; then
> > > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0device=3D"device vi=
rtio-blk-device,drive=3Dhd0 -drive
> > > > if=3Dnone,id=3Dhd0,file=3D"
> > > > +=C2=A0=C2=A0=C2=A0 elif [ "${grub_modinfo_target_cpu}-
> > > > ${grub_modinfo_platform}"
> > > > =3D
> > > > loongarch64-efi ]; then
> > > > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0device=3D"device virtio-=
blk-pci,drive=3Dgrubdisk -drive
> > > > if=3Dnone,id=3Dgrubdisk,file=3D"
> > > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 elif [ "${grub_modinfo_target_cpu}-
> > > > ${grub_modinfo_platform}"
> > > > =3D mips-arc ]; then
> > > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0device=3D"hdb "
> > > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 else
> > > > @@ -433,6 +445,8 @@ fi
> > > > =C2=A0 if [ x$boot =3D xcd ]; then
> > > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 if [ "${grub_modinfo_target_cpu}-
> > > > ${grub_modinfo_platform}"
> > > > =3D
> > > > arm64-efi ] || [ "${grub_modinfo_target_cpu}-
> > > > ${grub_modinfo_platform}" =3D arm-efi ]; then
> > > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0device=3D"device vi=
rtio-blk-device,drive=3Dcd0 -drive
> > > > if=3Dnone,id=3Dcd0,media=3Dcdrom,file=3D"
> > > > +=C2=A0=C2=A0=C2=A0 elif [ "${grub_modinfo_target_cpu}-
> > > > ${grub_modinfo_platform}"
> > > > =3D
> > > > loongarch64-efi ]; then
> > > > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0device=3D"device virtio-=
blk-pci,drive=3Dgrubcd -drive
> > > > if=3Dnone,id=3Dgrubcd,media=3Dcdrom,file=3D"
> > > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 elif [ "${grub_modinfo_target_cpu}-
> > > > ${grub_modinfo_platform}"
> > > > =3D powerpc-ieee1275 ] && [ x$pseries !=3D xy ] ; then
> > > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0device=3D"-drive if=
=3Dide,media=3Dcdrom,file=3D"
> > > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 else
> > >=20
> > >=20
> > > _______________________________________________
> > > Grub-devel mailing list
> > > Grub-devel@gnu.org
> > > https://lists.gnu.org/mailman/listinfo/grub-devel
> >=20
>=20

--=20
Best Regards
Xiaotian Wu


