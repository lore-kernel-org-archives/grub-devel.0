Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pnAnx-000741-16
	for mharc-grub-devel@gnu.org; Fri, 14 Apr 2023 00:12:57 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <wuxiaotian@loongson.cn>)
 id 1pnAnu-00073l-H6
 for grub-devel@gnu.org; Fri, 14 Apr 2023 00:12:54 -0400
Received: from mail.loongson.cn ([114.242.206.163] helo=loongson.cn)
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <wuxiaotian@loongson.cn>) id 1pnAne-0002Z8-IY
 for grub-devel@gnu.org; Fri, 14 Apr 2023 00:12:54 -0400
Received: from loongson.cn (unknown [192.168.200.1])
 by gateway (Coremail) with SMTP id _____8AxJFyp0jhk1EAcAA--.43650S3;
 Fri, 14 Apr 2023 12:12:25 +0800 (CST)
Received: from [10.40.24.23] (unknown [192.168.200.1])
 by localhost.localdomain (Coremail) with SMTP id
 AQAAf8Cx77eo0jhkKPMjAA--.725S2; 
 Fri, 14 Apr 2023 12:12:24 +0800 (CST)
Message-ID: <5d7dd4607a2b662e18cc7c93209fc60758aac28a.camel@loongson.cn>
Subject: Re: [PATCH v14 10/10] tests: Add LoongArch to various test cases
From: Xiaotian Wu <wuxiaotian@loongson.cn>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: git@xen0n.name, daniel.kiper@oracle.com, ardb@kernel.org, 
 chenhuacai@kernel.org, atishp@rivosinc.com
Date: Fri, 14 Apr 2023 12:12:24 +0800
In-Reply-To: <d2e1ab21-56f1-f7b1-20ef-5d48689c4008@efficientek.com>
References: <20230408015024.5552-1-wuxiaotian@loongson.cn>
 <20230408020518.6392-1-wuxiaotian@loongson.cn>
 <65b51ce8-41e0-6e6b-fb00-2d9fa61273e6@efficientek.com>
 <5f1066666355c352e5f3c9a0b1f8f24c3913c039.camel@loongson.cn>
 <4d5a336ea84357fd60952c93b22df0b64e40dedf.camel@loongson.cn>
 <f9d67a2b7e6d34999684b6c89e943356091f934b.camel@loongson.cn>
 <d2e1ab21-56f1-f7b1-20ef-5d48689c4008@efficientek.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.46.4 
MIME-Version: 1.0
X-CM-TRANSID: AQAAf8Cx77eo0jhkKPMjAA--.725S2
X-CM-SenderInfo: 5zx0xtprwlt0o6or00hjvr0hdfq/1tbiAQABCGQ38PkOpAABs5
X-Coremail-Antispam: 1Uk129KBjvAXoW3ZF45Zr1fCw1kGw4Dtw43ZFb_yoW8AF47Go
 WrK343ua1fWr45Gr1DC34UJryrG3WUJrnrJryUGrnxGr1Sya1UJ3y8JFyjqay7Gr4rWFyU
 JF1DXr45CFyjvF18n29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7KY7ZEXasCq-sGcSsGvf
 J3Pc02F40EFcxC0VAKzVAqx4xG6I80ewCIccxYrVCIc48FwI0_Gr0_XrUv73VFW2AGmfu7
 bjvjm3AaLaJ3UjIYCTnIWjp_UUU5P7CY07I20VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM2
 8lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_
 JF4l84ACjcxK6xIIjxv20xvEc7CjxVAFwI0_Jr0_Gr1l84ACjcxK6I8E87Iv67AKxVW8Jr
 0_Cr1UM28EF7xvwVC2z280aVCY1x0267AKxVW8Jr0_Cr1UM2AIxVAIcxkEcVAq07x20xvE
 ncxIr21l57IF6xkI12xvs2x26I8E6xACxx1l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6x
 8ErcxFaVAv8VWrMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwCF04k20xvY0x0E
 wIxGrwCF04k20xvE74AGY7Cv6cx26rWl4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4
 xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r126r1D
 MIIYY7kG6IIYr7AKxVW8JVW5JwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1j6r
 1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxVWUJVW8JwCI42IY6xAIw20EY4v20xvaj40_Jr0_
 JF4lIxAIcVC2z280aVAFwI0_Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxVWUJVW8JbIYCT
 nIWIevJa73UjIFyTuYvj4Ru5l1DUUUU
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
X-List-Received-Date: Fri, 14 Apr 2023 04:12:54 -0000

=E5=9C=A8 2023-04-12=E6=98=9F=E6=9C=9F=E4=B8=89=E7=9A=84 05:54 -0300=EF=BC=
=8CGlenn Washburn=E5=86=99=E9=81=93=EF=BC=9A
> On 4/11/23 03:02, Xiaotian Wu wrote:
> > =E5=9C=A8 2023-04-10=E6=98=9F=E6=9C=9F=E4=B8=80=E7=9A=84 15:58 +0800=EF=
=BC=8CXiaotian Wu=E5=86=99=E9=81=93=EF=BC=9A
> > > =E5=9C=A8 2023-04-10=E6=98=9F=E6=9C=9F=E4=B8=80=E7=9A=84 15:36 +0800=
=EF=BC=8CXiaotian Wu=E5=86=99=E9=81=93=EF=BC=9A
> > > > =E5=9C=A8 2023-04-10=E6=98=9F=E6=9C=9F=E4=B8=80=E7=9A=84 03:20 -030=
0=EF=BC=8CGlenn Washburn=E5=86=99=E9=81=93=EF=BC=9A
> > > > > On 4/8/23 02:05, Xiaotian Wu wrote:
> > > > > > The test results of running "make check" with qemu 7.2 are
> > > > > > as
> > > > > > follows:
> > > > > > =C2=A0=C2=A0=20
> > > > > > =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> > > > > > =3D=3D=3D=3D
> > > > > > =3D=3D
> > > > > > =3D=3D
> > > > > > =3D=3D=3D=3D=3D=3D=3D=3D=3D
> > > > > > =C2=A0=C2=A0=C2=A0 Testsuite summary for GRUB 2.11
> > > > > > =C2=A0=C2=A0=20
> > > > > > =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> > > > > > =3D=3D=3D=3D
> > > > > > =3D=3D
> > > > > > =3D=3D
> > > > > > =3D=3D=3D=3D=3D=3D=3D=3D=3D
> > > > > > =C2=A0=C2=A0=C2=A0 # TOTAL: 85
> > > > > > =C2=A0=C2=A0=C2=A0 # PASS:=C2=A0 57
> > > > > > =C2=A0=C2=A0=C2=A0 # SKIP:=C2=A0 8
> > > > > > =C2=A0=C2=A0=C2=A0 # XFAIL: 0
> > > > > > =C2=A0=C2=A0=C2=A0 # FAIL:=C2=A0 1
> > > > > > =C2=A0=C2=A0=C2=A0 # XPASS: 0
> > > > > > =C2=A0=C2=A0=C2=A0 # ERROR: 19
> > > > > > =C2=A0=C2=A0=20
> > > > > > =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> > > > > > =3D=3D=3D=3D
> > > > > > =3D=3D
> > > > > > =3D=3D
> > > > > > =3D=3D=3D=3D=3D=3D=3D=3D=3D
> > > > > >=20
> > > > > > These ERROR cases need to be run as root user:
> > > > > > =C2=A0=C2=A0=C2=A0 ERROR: ext234_test
> > > > > > =C2=A0=C2=A0=C2=A0 ERROR: hfsplus_test
> > > > > > =C2=A0=C2=A0=C2=A0 ERROR: ntfs_test
> > > > > > =C2=A0=C2=A0=C2=A0 ERROR: reiserfs_test
> > > > > > =C2=A0=C2=A0=C2=A0 ERROR: fat_test
> > > > > > =C2=A0=C2=A0=C2=A0 ERROR: minixfs_test
> > > > > > =C2=A0=C2=A0=C2=A0 ERROR: xfs_test
> > > > > > =C2=A0=C2=A0=C2=A0 ERROR: f2fs_test
> > > > > > =C2=A0=C2=A0=C2=A0 ERROR: nilfs2_test
> > > > > > =C2=A0=C2=A0=C2=A0 ERROR: romfs_test
> > > > > > =C2=A0=C2=A0=C2=A0 ERROR: exfat_test
> > > > > > =C2=A0=C2=A0=C2=A0 ERROR: udf_test
> > > > > > =C2=A0=C2=A0=C2=A0 ERROR: hfs_test
> > > > > > =C2=A0=C2=A0=C2=A0 ERROR: jfs_test
> > > > > > =C2=A0=C2=A0=C2=A0 ERROR: btrfs_test
> > > > > > =C2=A0=C2=A0=C2=A0 ERROR: zfs_test
> > > > > > =C2=A0=C2=A0=C2=A0 ERROR: luks1_test
> > > > > > =C2=A0=C2=A0=C2=A0 ERROR: luks2_test
> > > > > > =C2=A0=C2=A0=C2=A0 ERROR: grub_cmd_cryptomount
> > > > >=20
> > > > > It would be great if you would follow the instructions in the
> > > > > INSTALL
> > > > > file to install the appropriate dependencies and to run the
> > > > > tests
> > > > > as
> > > > > root. Are you suggesting that you do not have access to the
> > > > > root
> > > > > user?
> > > > I can try to retest with root, but maybe the test case will
> > > > fail.
> >=20
> > I re-run the test program with sudo, the results of these 19 test
> > cases
> > are: 10 passed, 5 errors, 4 failed.
> >=20
> > The 10 passed use cases are:
> > PASS: ext234_test
> > PASS: ntfs_test
> > PASS: reiserfs_test
> > PASS: xfs_test
> > PASS: nilfs2_test
> > PASS: udf_test
> > PASS: jfs_test
> > PASS: btrfs_test
> > PASS: luks1_test
> > PASS: luks2_test
> >=20
> > The 5 error cases are:
> > ERROR: minixfs_test
> > ERROR: f2fs_test
> > ERROR: romfs_test
> > ERROR: hfs_test
> > ERROR: zfs_test
> >=20
> > minixfs_test: The kernel is not configured with minix file system
> > support.
> > f2fs_test: The kernel is not configured with f2fs file system
> > support.
> > romfs_test: No package provides "genromfs" on Archlinux.
> > hfs_test:=C2=A0 No package provides "mkfs.hfs" on Archlinux.
>=20
> This is one reason why the tests officially only support being run on
> Debian systems. I leave it up to you or whoever maintains LoongArch=20
> support to decide if you care about these tests, as these aren't=20
> commonly used filesystems.
>=20
I think the testing of these filesystems can be ignored for now so that
we can merge the patches first. After LoongArch for debian is ready,
let's test these filesystems again.

> > zfs_test: zfs has not been ported to the LoongArch architecture
> > yet.
> >=20
> > The 4 failed cases are:
> > FAIL: hfsplus_test
> > FAIL: fat_test
> > FAIL: exfat_test
> > FAIL: grub_cmd_cryptomount
> >=20
> > hfsplus_test:
> > I use hfsprogs-540.1.linux3-4, the log is:
> > mkfs.hfsplus: invalid option -- 'w'
>=20
> This is strange. That version number is the same as the package
> version=20
> on the Debian test machine I'm using and it does allow the -w option=20
> (which has this as the help string "add a HFS wrapper (i.e. Native
> Mac=20
> OS 9 bootable)"). I don't if that's a compile-time option that Arch=20
> doesn't enable or maybe the Debian package has extra patches adding
> that=20
> option.

Yes, the debian distribution has a patch[1] to adds the "-w" option.
https://salsa.debian.org/debian/hfsprogs/-/blob/debian/540.1.linux3-5/debia=
n/patches/0005-Re-add-support-for-creating-legacy-HFS-filesystems.patch#L10=
69

>=20
> >=20
> > fat_test:
> > The log is:
> > cp: error writing '/tmp/grub-fs-
> > tester.20230410181941249964440.vfat12a.1g8/vfat12a_rw//american-
> > english': No space left on device
>=20
> You ran out of disk space on /tmp. Can you allocate more space for
> the=20
> tests?

The reason is not that "/tmp" is not big enough, I allocate 10g space
to it and still get error.
The reason for the failure is that the "/usr/share/dict/american-
english" file is too large to be saved in the fat12 partition. The
total size of this partition is 1.5M, and 330K has been used, and the
available space is 1.2M, while "american -english" file size is also
1.2M.

This test passes if I remove some lines from the
"/usr/share/dict/american-english" file.

The details are as follows:

+ df -lhT                                                            =20
Filesystem     Type      Size  Used Avail Use% Mounted on            =20
 /dev/loop0     vfat      1.5M  330K  1.2M  23% /tmp/grub-fs-
tester.20230414113447214459379.vfat12a.yx9/vfat12a_rw
+ ls -lh /tmp/grub-fs-
tester.20230414113447214459379.vfat12a.yx9/vfat12a_rw//   =20
total 129K                                                           =20
drwxr-xr-x 3 root root 512 Apr 14 11:34 0                            =20
-rwxr-xr-x 1 root root 32K Apr 14 11:34 1.img                        =20
-rwxr-xr-x 1 root root 32K Apr 14 11:34 CaSe                         =20
-rwxr-xr-x 1 root root 32K Apr 14 11:34
qwertzuiopasdfghjklyxcvbnm1234567890qwertzuiopasdfghjklyxcvbnm123456789
0oiewqfiewioqoiqoiurqruewqoiuwoieoiiuewqroreqiufieiuwrnureweriuvceoiroi
ewqoiricdsalkcndsakfirefoiwqeoircorejwoijfreoijojoiewjfwnfcoirenfoirefn
reoifenoiwfnoi
drwxr-xr-x 2 root root 512 Apr 14 11:34 sdir                         =20
-rwxr-xr-x 1 root root 32K Apr 14 11:34 =C3=A9=C3=A0=C3=A8=C3=BC=C3=B6=C3=
=A4=C3=AB=C3=B1=D0=BA=D0=B8=D1=80=D0=B8=D0=BB=D0=B8=D1=86=D0=B0=E4=8F=8C=E4=
=90=93=E4=8F=95=CE=95=CE=BB=CE=BB=CE=B7=CE=BD=CE=B9=CE=BA=CE=AC=E4=8F=8C=E4=
=90=93=E4=8F=95
+ ls -lh /usr/share/dict/american-english                            =20
-rw-r--r-- 1 root root 1.2M Apr 14 11:30 /usr/share/dict/american-
english       =20
+ cp /usr/share/dict/american-english /tmp/grub-fs-
tester.20230414113447214459379.vfat12a.yx9/vfat12a_rw//american-english
cp: error writing '/tmp/grub-fs-
tester.20230414113447214459379.vfat12a.yx9/vfat12a_rw//american-
english': No space left on device


>=20
> > exfat_test:
> > The log give me the usage of "mkfs.exfat", it seems the
> > "mkfs.exfat"
> > command does not support "-s" "-n" arguments.
>=20
> I'm noticing now that the INSTALL is incorrect. You should be using
> the=20
> exfat-utils package not exfatprogs. Could this explain why you're=20
> getting this error?

Thanks, this test passes when I use "exfat-utils" .

> > grub_cmd_cryptomount:
> > The log is:
> > Error[1]: WARNING: Image format was not specified for '/tmp/grub-
> > shell.2fRnxAhNbU/grub.iso' and probing guessed raw.
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 Automatically de=
tecting the format is dangerous for raw
> > images, write operations on block 0 will be restricted.
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 Specify the 'raw=
' format explicitly to remove the
> > restrictions.
> > error: test not verified [cryptomount failed: 2]
> > LUKS1 test cryptsetup defaults: FAIL
> > FAIL grub_cmd_cryptomount (exit status: 1)
>=20
> For this it would be useful to have a shell trace of the test run.
> One=20
> way to get that is to add the line "set -x" to the second line of=20
> tests/grub_cmd_cryptomount.in.
>=20

If I modify the "grub-shell-luks-tester.in" file to let disk=3D"hd1" or
use the following patch, this test can pass. But I don't understand why
it works.

--- a/tests/util/grub-shell-luks-tester.in
+++ b/tests/util/grub-shell-luks-tester.in
@@ -72,6 +73,9 @@ case "${grub_modinfo_target_cpu}-
${grub_modinfo_platform}" in
     i386-qemu)
        disk=3D"ata0"
        ;;
+    loongarch64-efi)
+       disk=3D"hd1"
+       ;;
 esac
=20
 # Check the arguments.


> Glenn
>=20
> >=20
> >=20
> >=20
> > > >=20
> > > > > >=20
> > > > > > These test cases are skipped:
> > > > > > =C2=A0=C2=A0=C2=A0 SKIP: pata_test
> > > > > > =C2=A0=C2=A0=C2=A0 SKIP: ahci_test
> > > > > > =C2=A0=C2=A0=C2=A0 SKIP: uhci_test
> > > > > > =C2=A0=C2=A0=C2=A0 SKIP: ohci_test
> > > > > > =C2=A0=C2=A0=C2=A0 SKIP: ehci_test
> > > > > > =C2=A0=C2=A0=C2=A0 SKIP: fddboot_test
> > > > > > =C2=A0=C2=A0=C2=A0 SKIP: netboot_test
> > > > > > =C2=A0=C2=A0=C2=A0 SKIP: pseries_test
> > > > > >=20
> > > > > > This test case fails because of: qemu-system-loongarch64:
> > > > > > ram_size
> > > > > > must be greater than 1G.
> > > > > > =C2=A0=C2=A0=C2=A0 FAIL: grub_func_test
> > > > >=20
> > > > > This sounds strange to me because you give QEMU 4G of memory
> > > > > in
> > > > > grub-shell (see below). Are you saying that you ran the tests
> > > > > on
> > > > > a
> > > > > system with 1G or less of memory?
> > > > >=20
> > > > Yes, I set the memory to 4G, but on line 16 of the
> > > > "tests/grub_func_test.in" file, it is reset to 512M.
> > > After modifying "test/grub_func_test.in", I made a test, but it
> > > failed,
> > > the log is below, I'm not sure if it's related to grub, please
> > > check,
> > > thanks.
> > >=20
> > > https://gist.github.com/yetist/7abfb78b84f06dc198148ce6e344d7bb
> > >=20
> > > >=20
> > > > > >=20
> > > > > > Signed-off-by: Xiaotian Wu <wuxiaotian@loongson.cn>
> > > > > > ---
> > > > > > =C2=A0=C2=A0 tests/ahci_test.in=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0 |=C2=A0 2 +-
> > > > > > =C2=A0=C2=A0 tests/ehci_test.in=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0 |=C2=A0 2 +-
> > > > > > =C2=A0=C2=A0 tests/ohci_test.in=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0 |=C2=A0 2 +-
> > > > > > =C2=A0=C2=A0 tests/pata_test.in=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0 |=C2=A0 2 +-
> > > > > > =C2=A0=C2=A0 tests/uhci_test.in=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0 |=C2=A0 2 +-
> > > > > > =C2=A0=C2=A0 tests/util/grub-shell.in | 14 ++++++++++++++
> > > > > > =C2=A0=C2=A0 6 files changed, 19 insertions(+), 5 deletions(-)
> > > > > >=20
> > > > > > diff --git a/tests/ahci_test.in b/tests/ahci_test.in
> > > > > > index 6d2e61d4e..70646a24e 100644
> > > > > > --- a/tests/ahci_test.in
> > > > > > +++ b/tests/ahci_test.in
> > > > > > @@ -30,7 +30,7 @@ case "${grub_modinfo_target_cpu}-
> > > > > > ${grub_modinfo_platform}" in
> > > > > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 mips*-arc | mips*-qemu_mip=
s)
> > > > > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0exit 77;;
> > > > > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 # FIXME: No native drivers=
 are available for those
> > > > > > -=C2=A0=C2=A0=C2=A0 powerpc-ieee1275 | sparc64-ieee1275 | arm*-=
efi)
> > > > > > +=C2=A0=C2=A0=C2=A0 powerpc-ieee1275 | sparc64-ieee1275 | arm*-=
efi |
> > > > > > loongarch64-
> > > > > > efi)
> > > > > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0exit 77;;
> > > > > > =C2=A0=C2=A0 esac
> > > > > > =C2=A0=C2=A0=20
> > > > > > diff --git a/tests/ehci_test.in b/tests/ehci_test.in
> > > > > > index df671b4b6..bf823a5de 100644
> > > > > > --- a/tests/ehci_test.in
> > > > > > +++ b/tests/ehci_test.in
> > > > > > @@ -30,7 +30,7 @@ case "${grub_modinfo_target_cpu}-
> > > > > > ${grub_modinfo_platform}" in
> > > > > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 mips*-arc | mips*-qemu_mip=
s)
> > > > > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0exit 77;;
> > > > > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 # FIXME: No native drivers=
 are available for those
> > > > > > -=C2=A0=C2=A0=C2=A0 powerpc-ieee1275 | sparc64-ieee1275 | arm*-=
efi)
> > > > > > +=C2=A0=C2=A0=C2=A0 powerpc-ieee1275 | sparc64-ieee1275 | arm*-=
efi |
> > > > > > loongarch64-
> > > > > > efi)
> > > > > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0exit 77;;
> > > > > > =C2=A0=C2=A0 esac
> > > > > > =C2=A0=C2=A0=20
> > > > > > diff --git a/tests/ohci_test.in b/tests/ohci_test.in
> > > > > > index 741ad881f..a40d3bc0a 100644
> > > > > > --- a/tests/ohci_test.in
> > > > > > +++ b/tests/ohci_test.in
> > > > > > @@ -30,7 +30,7 @@ case "${grub_modinfo_target_cpu}-
> > > > > > ${grub_modinfo_platform}" in
> > > > > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 mips*-arc | mips*-qemu_mip=
s)
> > > > > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0exit 77;;
> > > > > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 # FIXME: No native drivers=
 are available for those
> > > > > > -=C2=A0=C2=A0=C2=A0 powerpc-ieee1275 | sparc64-ieee1275 | arm*-=
efi)
> > > > > > +=C2=A0=C2=A0=C2=A0 powerpc-ieee1275 | sparc64-ieee1275 | arm*-=
efi |
> > > > > > loongarch64-
> > > > > > efi)
> > > > > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0exit 77;;
> > > > > > =C2=A0=C2=A0 esac
> > > > > > =C2=A0=C2=A0=20
> > > > > > diff --git a/tests/pata_test.in b/tests/pata_test.in
> > > > > > index 31144a8fd..4d0e7d573 100644
> > > > > > --- a/tests/pata_test.in
> > > > > > +++ b/tests/pata_test.in
> > > > > > @@ -33,7 +33,7 @@ case "${grub_modinfo_target_cpu}-
> > > > > > ${grub_modinfo_platform}" in
> > > > > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 i386-efi)
> > > > > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0exit 77;;
> > > > > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 # FIXME: No native drivers=
 are available for those
> > > > > > -=C2=A0=C2=A0=C2=A0 powerpc-ieee1275 | sparc64-ieee1275 | arm*-=
efi)
> > > > > > +=C2=A0=C2=A0=C2=A0 powerpc-ieee1275 | sparc64-ieee1275 | arm*-=
efi |
> > > > > > loongarch64-
> > > > > > efi)
> > > > > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0exit 77;;
> > > > > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 i386-ieee1275)
> > > > > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0disk=3Dhd=
b
> > > > > > diff --git a/tests/uhci_test.in b/tests/uhci_test.in
> > > > > > index 5aa5eb726..de199a281 100644
> > > > > > --- a/tests/uhci_test.in
> > > > > > +++ b/tests/uhci_test.in
> > > > > > @@ -30,7 +30,7 @@ case "${grub_modinfo_target_cpu}-
> > > > > > ${grub_modinfo_platform}" in
> > > > > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 mips*-arc | mips*-qemu_mip=
s)
> > > > > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0exit 77;;
> > > > > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 # FIXME: No native drivers=
 are available for those
> > > > > > -=C2=A0=C2=A0=C2=A0 powerpc-ieee1275 | sparc64-ieee1275 | arm*-=
efi)
> > > > > > +=C2=A0=C2=A0=C2=A0 powerpc-ieee1275 | sparc64-ieee1275 | arm*-=
efi |
> > > > > > loongarch64-
> > > > > > efi)
> > > > > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0exit 77;;
> > > > > > =C2=A0=C2=A0 esac
> > > > > > =C2=A0=C2=A0=20
> > > > > > diff --git a/tests/util/grub-shell.in b/tests/util/grub-
> > > > > > shell.in
> > > > > > index 75f71dc1a..bbeb63ef4 100644
> > > > > > --- a/tests/util/grub-shell.in
> > > > > > +++ b/tests/util/grub-shell.in
> > > > > > @@ -208,6 +208,16 @@ case "${grub_modinfo_target_cpu}-
> > > > > > ${grub_modinfo_platform}" in
> > > > > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0disk=3D"d=
evice virtio-blk-device,drive=3Dhd1 -drive
> > > > > > if=3Dnone,id=3Dhd1,file=3D"
> > > > > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0serial_po=
rt=3Defi0
> > > > > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0;;
> > > > > > +=C2=A0=C2=A0=C2=A0 loongarch64-efi)
> > > > > > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0qemu=3Dqemu-system-l=
oongarch64
> > > > > > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0boot=3Dhd
> > > > > > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0console=3Dconsole
> > > > > > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0trim=3D1
> > > > > > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0qemuopts=3D"-machine=
 virt -cpu la464-loongarch-cpu -
> > > > > > smp 4
> > > > > > -
> > > > > > nographic -m 4G \
> > > > > > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 -bios
> > > > > > /usr/share/edk2/loongarch64/QEMU_CODE.fd
> > > > > > $qemuopts"
> > > > >=20
> > > > > The tests are only officially supported on Debian. So is this
> > > > > firmware
> > > > > file installed from a Debian package? If so what is the
> > > > > package
> > > > > name
> > > > > and
> > > > > what apt repository is it located?
> > > >=20
> > > > I did a local test on archlinux, the package is "edk2-
> > > > loongarch64",
> > > > the
> > > > installation directory refers to the packaging rules of fedora
> > > > and
> > > > archlinux, it will be installed in the
> > > > "/usr/share/edk2/<arch>/"
> > > > directory.
> > > >=20
> > > > edk2-aarch64 on fedora:
> > > > https://koji.fedoraproject.org/koji/rpminfo?rpmID=3D33833091
> > > > edk2-riscv64 on fedora:
> > > > https://koji.fedoraproject.org/koji/rpminfo?rpmID=3D33833092
> > > >=20
> > > > edk2-aarch64 on archlinux:
> > > > https://archlinux.org/packages/extra/any/edk2-aarch64/
> > > > edk2-arm on archlinux:
> > > > https://archlinux.org/packages/extra/any/edk2-arm/
> > > > edk2-loongarch64 on archlinux:
> > > > https://mirrors.wsyu.edu.cn/loongarch/archlinux/extra/os/loong64/ed=
k2-loongarch64-202211-4-any.pkg.tar.zst
> > > >=20
> > >=20
> > > debian doesn't support LoongArch yet, maybe I should use "-L" to
> > > load
> > > "QEMU_CODE.fd" from the current directory as in previous
> > > versions?
> > > > >=20
> > > > > Glenn
> > > > >=20
> > > > > > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0disk=3D"device virti=
o-blk-pci,drive=3Dhd1 -drive
> > > > > > if=3Dnone,id=3Dhd1,file=3D"
> > > > > > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0serial_port=3D
> > > > > > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0;;
> > > > > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 *)
> > > > > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0boot=3Dhd
> > > > > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0qemu=3Dqe=
mu-system-i386
> > > > > > @@ -423,6 +433,8 @@ fi
> > > > > > =C2=A0=C2=A0 if [ x$boot =3D xhd ]; then
> > > > > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 if [ "${grub_modinfo_targe=
t_cpu}-
> > > > > > ${grub_modinfo_platform}"
> > > > > > =3D
> > > > > > arm64-efi ] || [ "${grub_modinfo_target_cpu}-
> > > > > > ${grub_modinfo_platform}" =3D arm-efi ]; then
> > > > > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0device=3D=
"device virtio-blk-device,drive=3Dhd0 -drive
> > > > > > if=3Dnone,id=3Dhd0,file=3D"
> > > > > > +=C2=A0=C2=A0=C2=A0 elif [ "${grub_modinfo_target_cpu}-
> > > > > > ${grub_modinfo_platform}"
> > > > > > =3D
> > > > > > loongarch64-efi ]; then
> > > > > > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0device=3D"device vir=
tio-blk-pci,drive=3Dgrubdisk -drive
> > > > > > if=3Dnone,id=3Dgrubdisk,file=3D"
> > > > > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 elif [ "${grub_modinfo_tar=
get_cpu}-
> > > > > > ${grub_modinfo_platform}"
> > > > > > =3D mips-arc ]; then
> > > > > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0device=3D=
"hdb "
> > > > > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 else
> > > > > > @@ -433,6 +445,8 @@ fi
> > > > > > =C2=A0=C2=A0 if [ x$boot =3D xcd ]; then
> > > > > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 if [ "${grub_modinfo_targe=
t_cpu}-
> > > > > > ${grub_modinfo_platform}"
> > > > > > =3D
> > > > > > arm64-efi ] || [ "${grub_modinfo_target_cpu}-
> > > > > > ${grub_modinfo_platform}" =3D arm-efi ]; then
> > > > > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0device=3D=
"device virtio-blk-device,drive=3Dcd0 -drive
> > > > > > if=3Dnone,id=3Dcd0,media=3Dcdrom,file=3D"
> > > > > > +=C2=A0=C2=A0=C2=A0 elif [ "${grub_modinfo_target_cpu}-
> > > > > > ${grub_modinfo_platform}"
> > > > > > =3D
> > > > > > loongarch64-efi ]; then
> > > > > > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0device=3D"device vir=
tio-blk-pci,drive=3Dgrubcd -drive
> > > > > > if=3Dnone,id=3Dgrubcd,media=3Dcdrom,file=3D"
> > > > > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 elif [ "${grub_modinfo_tar=
get_cpu}-
> > > > > > ${grub_modinfo_platform}"
> > > > > > =3D powerpc-ieee1275 ] && [ x$pseries !=3D xy ] ; then
> > > > > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0device=3D=
"-drive if=3Dide,media=3Dcdrom,file=3D"
> > > > > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 else
> > > > >=20
> > > > >=20
> > > > > _______________________________________________
> > > > > Grub-devel mailing list
> > > > > Grub-devel@gnu.org
> > > > > https://lists.gnu.org/mailman/listinfo/grub-devel
> > > >=20
> > >=20
> >=20
>=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

--=20
Best Regards
Xiaotian Wu


