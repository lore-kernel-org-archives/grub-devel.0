Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1q8yMc-00019V-L3
	for mharc-grub-devel@gnu.org; Tue, 13 Jun 2023 03:22:50 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <wuxiaotian@loongson.cn>)
 id 1q8yMa-00019J-9Z
 for grub-devel@gnu.org; Tue, 13 Jun 2023 03:22:48 -0400
Received: from mail.loongson.cn ([114.242.206.163])
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <wuxiaotian@loongson.cn>) id 1q8yMW-0006Mf-D2
 for grub-devel@gnu.org; Tue, 13 Jun 2023 03:22:48 -0400
Received: from loongson.cn (unknown [10.40.24.10])
 by gateway (Coremail) with SMTP id _____8DxCeo8GYhkA34EAA--.9623S3;
 Tue, 13 Jun 2023 15:22:36 +0800 (CST)
Received: from [10.40.24.10] (unknown [10.40.24.10])
 by localhost.localdomain (Coremail) with SMTP id
 AQAAf8DxWeU7GYhkTZ8YAA--.8331S2; 
 Tue, 13 Jun 2023 15:22:35 +0800 (CST)
Message-ID: <0d52727d2bca447c3a2fb94e40e8e15f75f6a5e1.camel@loongson.cn>
Subject: Re: [PATCH v2 0/5] loongarch: add relaxation support
From: Xiaotian Wu <wuxiaotian@loongson.cn>
To: mengqinggang <mengqinggang@loongson.cn>, The development of GNU GRUB
 <grub-devel@gnu.org>
Cc: Xi Ruoyao <xry111@xry111.site>, git@xen0n.name, chenhuacai@kernel.org
Date: Tue, 13 Jun 2023 15:22:35 +0800
In-Reply-To: <500a70d398ed34c0f36945232cc6f84eb2260c6d.camel@loongson.cn>
References: <20230607073456.32648-1-wuxiaotian@loongson.cn>
 <766b31b261723f18adf89a3ac4aca28237a2020b.camel@xry111.site>
 <6650c6225566779ddba3478dc9ebcd21876544e8.camel@loongson.cn>
 <859388cf-d741-efbd-2cfe-2b856f075e7d@loongson.cn>
 <82776bbb442ea2bd752f9e9ebaf63cd904b8c1a6.camel@loongson.cn>
 <0e94e3ec-6015-ffcf-fa84-a0e50a6bfb7f@loongson.cn>
 <500a70d398ed34c0f36945232cc6f84eb2260c6d.camel@loongson.cn>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.46.4 
MIME-Version: 1.0
X-CM-TRANSID: AQAAf8DxWeU7GYhkTZ8YAA--.8331S2
X-CM-SenderInfo: 5zx0xtprwlt0o6or00hjvr0hdfq/1tbiAQABCGSHCwEWawAAsc
X-Coremail-Antispam: 1Uk129KBj93XoWxGw1DJw13GFyUJF1kJF4rXrc_yoWrZr4Up3
 48JF13tFWUGw4xAw17tw1UXa45Kry8X34UXr15JF18GrsFyr1YgF4UZrn0gF1DXw4rGr1j
 qr1Uta47urn8ArcCm3ZEXasCq-sJn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7KY7ZEXa
 sCq-sGcSsGvfJ3Ic02F40EFcxC0VAKzVAqx4xG6I80ebIjqfuFe4nvWSU5nxnvy29KBjDU
 0xBIdaVrnRJUUUvFb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I20VC2zVCF04k26cxKx2
 IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48v
 e4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Gr0_Xr1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI
 0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVCY1x0267AK
 xVW8Jr0_Cr1UM2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI12xvs2x26I8E6xACxx
 1l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r106r15McIj6I8E87Iv
 67AKxVW8JVWxJwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41l42xK82IYc2Ij64
 vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1l4IxYO2xFxVAFwI0_Jw0_GFylx2IqxVAqx4xG
 67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r126r1DMI
 IYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E
 14v26r1j6r4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVW8JV
 WxJwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjxUzpBT
 UUUUU
Received-SPF: pass client-ip=114.242.206.163;
 envelope-from=wuxiaotian@loongson.cn; helo=mail.loongson.cn
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Tue, 13 Jun 2023 07:22:48 -0000

Maybe you can tell me how to add compiler options, thank you.

=E5=9C=A8 2023-06-13=E6=98=9F=E6=9C=9F=E4=BA=8C=E7=9A=84 14:54 +0800=EF=BC=
=8CXiaotian Wu=E5=86=99=E9=81=93=EF=BC=9A
> =E5=9C=A8 2023-06-13=E6=98=9F=E6=9C=9F=E4=BA=8C=E7=9A=84 14:33 +0800=EF=
=BC=8Cmengqinggang=E5=86=99=E9=81=93=EF=BC=9A
> > LDFLAGS do not affect relocations generation. If just modify
> > LDFLAGS,
> > grub still needs to process relaxation relocations.
> > =C2=A0
>=20
> According to you, the no-relax test logic of sparc64 is wrong? So we
> still need patch #5 in v2?
>=20
> > =E5=9C=A8 2023/6/13 =E4=B8=8B=E5=8D=882:22, Xiaotian Wu =E5=86=99=E9=81=
=93:
> > =C2=A0
> > > =E5=9C=A8 2023-06-13=E6=98=9F=E6=9C=9F=E4=BA=8C=E7=9A=84 11:25 +0800=
=EF=BC=8Cmengqinggang=E5=86=99=E9=81=93=EF=BC=9A
> > > =C2=A0
> > > > Is this=C2=A0 patch used to check if ld supports --no-relax option?
> > > > It need to pass -mno-relax option to as or gcc to disable
> > > > binutils
> > > > generate relaxation relocations.
> > > >=20
> > > Check "-mno-relax" and "-Wl,--no-relax" in order, if "-mno-relax"
> > > is
> > > valid, then LDFLAGS=3D"$LDFLAGS -mno-relax"; if "-Wl,--no-relax" is
> > > valid, then LDFLAGS=3D"$LDFLAGS -Wl,--no-relax", otherwise report
> > > an
> > > error.
> > >=20
> > > The full code is here:
> > > https://github.com/loongarch64/grub/blob/dev-master/configure.ac#L976=
-L1000
> > >=20
> > > Using binutils 2.40, the LDFLAGS value displayed in the Makefile
> > > is
> > > as
> > > follows, without "-mno-relax" in it:
> > >=20
> > > TARGET_LDFLAGS =3D=C2=A0 "-Wl,--no-relax -no-pie -Wl,--build-id=3Dnon=
e"
> > >=20
> > > =C2=A0
> > > > =E5=9C=A8 2023/6/13 =E4=B8=8A=E5=8D=8810:37, Xiaotian Wu =E5=86=99=
=E9=81=93:
> > > > =C2=A0
> > > > =C2=A0
> > > > > New patch is ready:
> > > > > https://github.com/loongarch64/grub/commits/dev-master
> > > > >=20
> > > > > I need your help to confirm that binutils-2.40 and binutils-
> > > > > dev
> > > > > code
> > > > > have the same behavior when using compile options, thanks.
> > > > >=20
> > > > > =E5=9C=A8 2023-06-12=E6=98=9F=E6=9C=9F=E4=B8=80=E7=9A=84 06:35 +0=
800=EF=BC=8CXi Ruoyao via Grub-devel=E5=86=99=E9=81=93=EF=BC=9A
> > > > > =C2=A0
> > > > > =C2=A0
> > > > > > On Wed, 2023-06-07 at 15:34 +0800, Xiaotian Wu wrote:
> > > > > > =C2=A0
> > > > > > =C2=A0
> > > > > > > Because the binutils of the loongarch architecture adds
> > > > > > > relaxation
> > > > > > > support [1], the next version of binutils will not be
> > > > > > > able
> > > > > > > to
> > > > > > > build
> > > > > > > grub.
> > > > > > >=20
> > > > > > > So we added the R_LARCH_B16, R_LARCH_B21 and
> > > > > > > R_LARCH_RELAX
> > > > > > > relocations
> > > > > > > to enhance grub compatibility.
> > > > > > Wouldn't it be easier to just pass -mno-relax to the
> > > > > > toolchain
> > > > > > when
> > > > > > we
> > > > > > build GRUB?=C2=A0 I don't think it makes too much sense to
> > > > > > perform
> > > > > > relaxation
> > > > > > on a boot loader.=C2=A0 The boot loader is generally the coldes=
t
> > > > > > code
> > > > > > paths
> > > > > > in a system, so relaxing it won't give any real benefit
> > > > > > (well, if
> > > > > > you
> > > > > > reboot a system 100 times you may finally save one second),
> > > > > > but
> > > > > > increases the maintenance burden.
> > > > > >=20
> > > > > > Consider a new relaxation pattern is added after we release
> > > > > > GRUB
> > > > > > 2.12.=20
> > > > > > Then if we simply pass -mno-relax, GRUB 2.12 will continue
> > > > > > to
> > > > > > work.=C2=A0
> > > > > > But
> > > > > > if we try to "support" relaxation this way, every distro
> > > > > > will
> > > > > > have to
> > > > > > patch GRUB 2.12 when the toolchain is updated.
> > > > > >=20
> > > > > > =C2=A0
> > > > > > =C2=A0
> > > > > > > [1]:
> > > > > > > https://sourceware.org/git/?p=3Dbinutils-gdb.git;a=3Dcommit;h=
=3D56576f4a722b7398d35802ecf7d4185c27d6d69b
> > > > > > >=20
> > > > > > > v1->v2:
> > > > > > > - split patch
> > > > > > > - drop cast code
> > > > > > >=20
> > > > > > > Xiaotian Wu (5):
> > > > > > > =C2=A0 Use the correct format specifier for formatted output
> > > > > > > =C2=A0 loongarch: Optimize code using pc variable
> > > > > > > =C2=A0 loongarch: Rename function names
> > > > > > > =C2=A0 loongarch: Add ELF relocation types documentation and
> > > > > > > comments
> > > > > > > =C2=A0 loongarch: Add relaxation support
> > > > > > >=20
> > > > > > > =C2=A0grub-core/kern/arm64/dl_helper.c=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0 |=C2=A0 4 +-
> > > > > > > =C2=A0grub-core/kern/loongarch64/dl.c=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0 | 21 +++++++-
> > > > > > > =C2=A0grub-core/kern/loongarch64/dl_helper.c | 72
> > > > > > > ++++++++++++++++++++++++-
> > > > > > > -
> > > > > > > =C2=A0include/grub/elf.h=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0 |=C2=A0 3 ++
> > > > > > > =C2=A0include/grub/loongarch64/reloc.h=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0 |=C2=A0 6 ++-
> > > > > > > =C2=A0util/grub-mkimagexx.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 | 28 =
++++++++--
> > > > > > > =C2=A0util/grub-module-verifier.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 |=C2=A0 3 ++
> > > > > > > =C2=A07 files changed, 124 insertions(+), 13 deletions(-)
> > > > > > >=20
> > > > =C2=A0
> > =C2=A0
>=20

--=20
Best Regards
Xiaotian Wu


