Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1plm5Z-0002Lw-Qn
	for mharc-grub-devel@gnu.org; Mon, 10 Apr 2023 03:37:22 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <wuxiaotian@loongson.cn>)
 id 1plm5R-0002Ld-Si
 for grub-devel@gnu.org; Mon, 10 Apr 2023 03:37:13 -0400
Received: from mail.loongson.cn ([114.242.206.163] helo=loongson.cn)
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <wuxiaotian@loongson.cn>) id 1plm5L-0002wy-Nw
 for grub-devel@gnu.org; Mon, 10 Apr 2023 03:37:12 -0400
Received: from loongson.cn (unknown [192.168.200.1])
 by gateway (Coremail) with SMTP id _____8AxEk6UvDNkQPwYAA--.27082S3;
 Mon, 10 Apr 2023 15:36:52 +0800 (CST)
Received: from [10.40.24.23] (unknown [192.168.200.1])
 by localhost.localdomain (Coremail) with SMTP id AQAAf8CxNLyRvDNk3NYbAA--.64S2;
 Mon, 10 Apr 2023 15:36:49 +0800 (CST)
Message-ID: <5f1066666355c352e5f3c9a0b1f8f24c3913c039.camel@loongson.cn>
Subject: Re: [PATCH v14 10/10] tests: Add LoongArch to various test cases
From: Xiaotian Wu <wuxiaotian@loongson.cn>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: git@xen0n.name, daniel.kiper@oracle.com, ardb@kernel.org, 
 chenhuacai@kernel.org, atishp@rivosinc.com
Date: Mon, 10 Apr 2023 15:36:44 +0800
In-Reply-To: <65b51ce8-41e0-6e6b-fb00-2d9fa61273e6@efficientek.com>
References: <20230408015024.5552-1-wuxiaotian@loongson.cn>
 <20230408020518.6392-1-wuxiaotian@loongson.cn>
 <65b51ce8-41e0-6e6b-fb00-2d9fa61273e6@efficientek.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.46.4 
MIME-Version: 1.0
X-CM-TRANSID: AQAAf8CxNLyRvDNk3NYbAA--.64S2
X-CM-SenderInfo: 5zx0xtprwlt0o6or00hjvr0hdfq/1tbiAQARCGQyqvgIpgAAsy
X-Coremail-Antispam: 1Uk129KBjvJXoW3Ww17ArWUCw4kZrW8uryDZFb_yoWfury7pr
 s2qFySkFyrCrykGw18KF1UJrW8Ar18X3WDJr1rXa4UGFZ8Cw1jqr15XrnY9F1UG3yfZw18
 Ar18Kr4xZFsxZw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUj1kv1TuYvTs0mT0YCTnIWj
 qI5I8CrVACY4xI64kE6c02F40Ex7xfYxn0WfASr-VFAUDa7-sFnT9fnUUIcSsGvfJTRUUU
 b0xFc2x0x2IEx4CE42xK8VAvwI8IcIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4
 AK67xGY2AK021l84ACjcxK6xIIjxv20xvE14v26r4j6ryUM28EF7xvwVC0I7IYx2IY6xkF
 7I0E14v26r4j6F4UM28EF7xvwVC2z280aVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2jsIEc7
 CjxVAFwI0_Gr1j6F4UJwAS0I0E0xvYzxvE52x082IY62kv0487Mc804VCY07AIYIkI8VC2
 zVCFFI0UMc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VCjz48v1sIEY20_WwAm72CE4IkC6x
 0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41l42xK82IYc2Ij64vIr41l42xK82IY6x8ErcxFaVAv
 8VWrMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7
 xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUAVWUtwCIc40Y0x0EwIxGrwCI42IY6xII
 jxv20xvE14v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxVWUJVW8JwCI42IY6xAIw2
 0EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Jr0_Gr1lIxAIcVC2z280aVCY1x02
 67AKxVWUJVW8JbIYCTnIWIevJa73UjIFyTuYvj4RC_MaUUUUU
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
X-List-Received-Date: Mon, 10 Apr 2023 07:37:14 -0000

=E5=9C=A8 2023-04-10=E6=98=9F=E6=9C=9F=E4=B8=80=E7=9A=84 03:20 -0300=EF=BC=
=8CGlenn Washburn=E5=86=99=E9=81=93=EF=BC=9A
> On 4/8/23 02:05, Xiaotian Wu wrote:
> > The test results of running "make check" with qemu 7.2 are as
> > follows:
> > =C2=A0=C2=A0
> > =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> > =3D=3D=3D=3D=3D=3D=3D=3D=3D
> > =C2=A0=C2=A0 Testsuite summary for GRUB 2.11
> > =C2=A0=C2=A0
> > =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> > =3D=3D=3D=3D=3D=3D=3D=3D=3D
> > =C2=A0=C2=A0 # TOTAL: 85
> > =C2=A0=C2=A0 # PASS:=C2=A0 57
> > =C2=A0=C2=A0 # SKIP:=C2=A0 8
> > =C2=A0=C2=A0 # XFAIL: 0
> > =C2=A0=C2=A0 # FAIL:=C2=A0 1
> > =C2=A0=C2=A0 # XPASS: 0
> > =C2=A0=C2=A0 # ERROR: 19
> > =C2=A0=C2=A0
> > =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> > =3D=3D=3D=3D=3D=3D=3D=3D=3D
> >=20
> > These ERROR cases need to be run as root user:
> > =C2=A0=C2=A0 ERROR: ext234_test
> > =C2=A0=C2=A0 ERROR: hfsplus_test
> > =C2=A0=C2=A0 ERROR: ntfs_test
> > =C2=A0=C2=A0 ERROR: reiserfs_test
> > =C2=A0=C2=A0 ERROR: fat_test
> > =C2=A0=C2=A0 ERROR: minixfs_test
> > =C2=A0=C2=A0 ERROR: xfs_test
> > =C2=A0=C2=A0 ERROR: f2fs_test
> > =C2=A0=C2=A0 ERROR: nilfs2_test
> > =C2=A0=C2=A0 ERROR: romfs_test
> > =C2=A0=C2=A0 ERROR: exfat_test
> > =C2=A0=C2=A0 ERROR: udf_test
> > =C2=A0=C2=A0 ERROR: hfs_test
> > =C2=A0=C2=A0 ERROR: jfs_test
> > =C2=A0=C2=A0 ERROR: btrfs_test
> > =C2=A0=C2=A0 ERROR: zfs_test
> > =C2=A0=C2=A0 ERROR: luks1_test
> > =C2=A0=C2=A0 ERROR: luks2_test
> > =C2=A0=C2=A0 ERROR: grub_cmd_cryptomount
>=20
> It would be great if you would follow the instructions in the INSTALL
> file to install the appropriate dependencies and to run the tests as=20
> root. Are you suggesting that you do not have access to the root
> user?
I can try to retest with root, but maybe the test case will fail.

> >=20
> > These test cases are skipped:
> > =C2=A0=C2=A0 SKIP: pata_test
> > =C2=A0=C2=A0 SKIP: ahci_test
> > =C2=A0=C2=A0 SKIP: uhci_test
> > =C2=A0=C2=A0 SKIP: ohci_test
> > =C2=A0=C2=A0 SKIP: ehci_test
> > =C2=A0=C2=A0 SKIP: fddboot_test
> > =C2=A0=C2=A0 SKIP: netboot_test
> > =C2=A0=C2=A0 SKIP: pseries_test
> >=20
> > This test case fails because of: qemu-system-loongarch64: ram_size
> > must be greater than 1G.
> > =C2=A0=C2=A0 FAIL: grub_func_test
>=20
> This sounds strange to me because you give QEMU 4G of memory in=20
> grub-shell (see below). Are you saying that you ran the tests on a=20
> system with 1G or less of memory?
>=20
Yes, I set the memory to 4G, but on line 16 of the
"tests/grub_func_test.in" file, it is reset to 512M.

> >=20
> > Signed-off-by: Xiaotian Wu <wuxiaotian@loongson.cn>
> > ---
> > =C2=A0 tests/ahci_test.in=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 |=C2=A0 2=
 +-
> > =C2=A0 tests/ehci_test.in=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 |=C2=A0 2=
 +-
> > =C2=A0 tests/ohci_test.in=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 |=C2=A0 2=
 +-
> > =C2=A0 tests/pata_test.in=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 |=C2=A0 2=
 +-
> > =C2=A0 tests/uhci_test.in=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 |=C2=A0 2=
 +-
> > =C2=A0 tests/util/grub-shell.in | 14 ++++++++++++++
> > =C2=A0 6 files changed, 19 insertions(+), 5 deletions(-)
> >=20
> > diff --git a/tests/ahci_test.in b/tests/ahci_test.in
> > index 6d2e61d4e..70646a24e 100644
> > --- a/tests/ahci_test.in
> > +++ b/tests/ahci_test.in
> > @@ -30,7 +30,7 @@ case "${grub_modinfo_target_cpu}-
> > ${grub_modinfo_platform}" in
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 mips*-arc | mips*-qemu_mips)
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0exit 77;;
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 # FIXME: No native drivers are available=
 for those
> > -=C2=A0=C2=A0=C2=A0 powerpc-ieee1275 | sparc64-ieee1275 | arm*-efi)
> > +=C2=A0=C2=A0=C2=A0 powerpc-ieee1275 | sparc64-ieee1275 | arm*-efi | lo=
ongarch64-
> > efi)
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0exit 77;;
> > =C2=A0 esac
> > =C2=A0=20
> > diff --git a/tests/ehci_test.in b/tests/ehci_test.in
> > index df671b4b6..bf823a5de 100644
> > --- a/tests/ehci_test.in
> > +++ b/tests/ehci_test.in
> > @@ -30,7 +30,7 @@ case "${grub_modinfo_target_cpu}-
> > ${grub_modinfo_platform}" in
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 mips*-arc | mips*-qemu_mips)
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0exit 77;;
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 # FIXME: No native drivers are available=
 for those
> > -=C2=A0=C2=A0=C2=A0 powerpc-ieee1275 | sparc64-ieee1275 | arm*-efi)
> > +=C2=A0=C2=A0=C2=A0 powerpc-ieee1275 | sparc64-ieee1275 | arm*-efi | lo=
ongarch64-
> > efi)
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0exit 77;;
> > =C2=A0 esac
> > =C2=A0=20
> > diff --git a/tests/ohci_test.in b/tests/ohci_test.in
> > index 741ad881f..a40d3bc0a 100644
> > --- a/tests/ohci_test.in
> > +++ b/tests/ohci_test.in
> > @@ -30,7 +30,7 @@ case "${grub_modinfo_target_cpu}-
> > ${grub_modinfo_platform}" in
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 mips*-arc | mips*-qemu_mips)
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0exit 77;;
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 # FIXME: No native drivers are available=
 for those
> > -=C2=A0=C2=A0=C2=A0 powerpc-ieee1275 | sparc64-ieee1275 | arm*-efi)
> > +=C2=A0=C2=A0=C2=A0 powerpc-ieee1275 | sparc64-ieee1275 | arm*-efi | lo=
ongarch64-
> > efi)
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0exit 77;;
> > =C2=A0 esac
> > =C2=A0=20
> > diff --git a/tests/pata_test.in b/tests/pata_test.in
> > index 31144a8fd..4d0e7d573 100644
> > --- a/tests/pata_test.in
> > +++ b/tests/pata_test.in
> > @@ -33,7 +33,7 @@ case "${grub_modinfo_target_cpu}-
> > ${grub_modinfo_platform}" in
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 i386-efi)
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0exit 77;;
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 # FIXME: No native drivers are available=
 for those
> > -=C2=A0=C2=A0=C2=A0 powerpc-ieee1275 | sparc64-ieee1275 | arm*-efi)
> > +=C2=A0=C2=A0=C2=A0 powerpc-ieee1275 | sparc64-ieee1275 | arm*-efi | lo=
ongarch64-
> > efi)
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0exit 77;;
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 i386-ieee1275)
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0disk=3Dhdb
> > diff --git a/tests/uhci_test.in b/tests/uhci_test.in
> > index 5aa5eb726..de199a281 100644
> > --- a/tests/uhci_test.in
> > +++ b/tests/uhci_test.in
> > @@ -30,7 +30,7 @@ case "${grub_modinfo_target_cpu}-
> > ${grub_modinfo_platform}" in
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 mips*-arc | mips*-qemu_mips)
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0exit 77;;
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 # FIXME: No native drivers are available=
 for those
> > -=C2=A0=C2=A0=C2=A0 powerpc-ieee1275 | sparc64-ieee1275 | arm*-efi)
> > +=C2=A0=C2=A0=C2=A0 powerpc-ieee1275 | sparc64-ieee1275 | arm*-efi | lo=
ongarch64-
> > efi)
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0exit 77;;
> > =C2=A0 esac
> > =C2=A0=20
> > diff --git a/tests/util/grub-shell.in b/tests/util/grub-shell.in
> > index 75f71dc1a..bbeb63ef4 100644
> > --- a/tests/util/grub-shell.in
> > +++ b/tests/util/grub-shell.in
> > @@ -208,6 +208,16 @@ case "${grub_modinfo_target_cpu}-
> > ${grub_modinfo_platform}" in
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0disk=3D"device virtio-b=
lk-device,drive=3Dhd1 -drive
> > if=3Dnone,id=3Dhd1,file=3D"
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0serial_port=3Defi0
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0;;
> > +=C2=A0=C2=A0=C2=A0 loongarch64-efi)
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0qemu=3Dqemu-system-loongarch=
64
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0boot=3Dhd
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0console=3Dconsole
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0trim=3D1
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0qemuopts=3D"-machine virt -c=
pu la464-loongarch-cpu -smp 4 -
> > nographic -m 4G \
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0 -bios /usr/share/edk2/loongarch64/QEMU_CODE.fd
> > $qemuopts"
>=20
> The tests are only officially supported on Debian. So is this
> firmware=20
> file installed from a Debian package? If so what is the package name
> and=20
> what apt repository is it located?

I did a local test on archlinux, the package is "edk2-loongarch64", the
installation directory refers to the packaging rules of fedora and
archlinux, it will be installed in the "/usr/share/edk2/<arch>/"
directory.

edk2-aarch64 on fedora:
https://koji.fedoraproject.org/koji/rpminfo?rpmID=3D33833091
edk2-riscv64 on fedora:
https://koji.fedoraproject.org/koji/rpminfo?rpmID=3D33833092

edk2-aarch64 on archlinux:
https://archlinux.org/packages/extra/any/edk2-aarch64/
edk2-arm on archlinux:
https://archlinux.org/packages/extra/any/edk2-arm/
edk2-loongarch64 on archlinux:
https://mirrors.wsyu.edu.cn/loongarch/archlinux/extra/os/loong64/edk2-loong=
arch64-202211-4-any.pkg.tar.zst


>=20
> Glenn
>=20
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0disk=3D"device virtio-blk-pc=
i,drive=3Dhd1 -drive
> > if=3Dnone,id=3Dhd1,file=3D"
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0serial_port=3D
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0;;
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 *)
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0boot=3Dhd
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0qemu=3Dqemu-system-i386
> > @@ -423,6 +433,8 @@ fi
> > =C2=A0 if [ x$boot =3D xhd ]; then
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 if [ "${grub_modinfo_target_cpu}-${grub_=
modinfo_platform}" =3D
> > arm64-efi ] || [ "${grub_modinfo_target_cpu}-
> > ${grub_modinfo_platform}" =3D arm-efi ]; then
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0device=3D"device virtio=
-blk-device,drive=3Dhd0 -drive
> > if=3Dnone,id=3Dhd0,file=3D"
> > +=C2=A0=C2=A0=C2=A0 elif [ "${grub_modinfo_target_cpu}-${grub_modinfo_p=
latform}" =3D
> > loongarch64-efi ]; then
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0device=3D"device virtio-blk-=
pci,drive=3Dgrubdisk -drive
> > if=3Dnone,id=3Dgrubdisk,file=3D"
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 elif [ "${grub_modinfo_target_cpu}-${gru=
b_modinfo_platform}"
> > =3D mips-arc ]; then
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0device=3D"hdb "
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 else
> > @@ -433,6 +445,8 @@ fi
> > =C2=A0 if [ x$boot =3D xcd ]; then
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 if [ "${grub_modinfo_target_cpu}-${grub_=
modinfo_platform}" =3D
> > arm64-efi ] || [ "${grub_modinfo_target_cpu}-
> > ${grub_modinfo_platform}" =3D arm-efi ]; then
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0device=3D"device virtio=
-blk-device,drive=3Dcd0 -drive
> > if=3Dnone,id=3Dcd0,media=3Dcdrom,file=3D"
> > +=C2=A0=C2=A0=C2=A0 elif [ "${grub_modinfo_target_cpu}-${grub_modinfo_p=
latform}" =3D
> > loongarch64-efi ]; then
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0device=3D"device virtio-blk-=
pci,drive=3Dgrubcd -drive
> > if=3Dnone,id=3Dgrubcd,media=3Dcdrom,file=3D"
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 elif [ "${grub_modinfo_target_cpu}-${gru=
b_modinfo_platform}"
> > =3D powerpc-ieee1275 ] && [ x$pseries !=3D xy ] ; then
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0device=3D"-drive if=3Di=
de,media=3Dcdrom,file=3D"
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 else
>=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

--=20
Best Regards
Xiaotian Wu


