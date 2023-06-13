Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1q8xQV-0008Co-5e
	for mharc-grub-devel@gnu.org; Tue, 13 Jun 2023 02:22:47 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <wuxiaotian@loongson.cn>)
 id 1q8xQT-0008CQ-L1
 for grub-devel@gnu.org; Tue, 13 Jun 2023 02:22:45 -0400
Received: from mail.loongson.cn ([114.242.206.163])
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <wuxiaotian@loongson.cn>) id 1q8xQP-0003yY-Tt
 for grub-devel@gnu.org; Tue, 13 Jun 2023 02:22:44 -0400
Received: from loongson.cn (unknown [10.40.24.10])
 by gateway (Coremail) with SMTP id _____8DxAOkoC4hkG3YEAA--.7740S3;
 Tue, 13 Jun 2023 14:22:32 +0800 (CST)
Received: from [10.40.24.10] (unknown [10.40.24.10])
 by localhost.localdomain (Coremail) with SMTP id
 AQAAf8CxvsonC4hkCIsYAA--.7854S2; 
 Tue, 13 Jun 2023 14:22:31 +0800 (CST)
Message-ID: <82776bbb442ea2bd752f9e9ebaf63cd904b8c1a6.camel@loongson.cn>
Subject: Re: [PATCH v2 0/5] loongarch: add relaxation support
From: Xiaotian Wu <wuxiaotian@loongson.cn>
To: mengqinggang <mengqinggang@loongson.cn>, The development of GNU GRUB
 <grub-devel@gnu.org>
Cc: Xi Ruoyao <xry111@xry111.site>, git@xen0n.name, chenhuacai@kernel.org
Date: Tue, 13 Jun 2023 14:22:31 +0800
In-Reply-To: <859388cf-d741-efbd-2cfe-2b856f075e7d@loongson.cn>
References: <20230607073456.32648-1-wuxiaotian@loongson.cn>
 <766b31b261723f18adf89a3ac4aca28237a2020b.camel@xry111.site>
 <6650c6225566779ddba3478dc9ebcd21876544e8.camel@loongson.cn>
 <859388cf-d741-efbd-2cfe-2b856f075e7d@loongson.cn>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.46.4 
MIME-Version: 1.0
X-CM-TRANSID: AQAAf8CxvsonC4hkCIsYAA--.7854S2
X-CM-SenderInfo: 5zx0xtprwlt0o6or00hjvr0hdfq/1tbiAQABCGSHCwEUogABsW
X-Coremail-Antispam: 1Uk129KBj93XoWxXrWrKr1xZF17XF1fZw13GFX_yoW5uw4Dpa
 48CF13GFW8Cw1xCrnFqw1UWa4Ykw18X34UXF15XF10kFsFyryY9F17Zrn0gFyDXw4fGr1j
 qr18Ka43urn8ArcCm3ZEXasCq-sJn29KB7ZKAUJUUUU8529EdanIXcx71UUUUU7KY7ZEXa
 sCq-sGcSsGvfJ3Ic02F40EFcxC0VAKzVAqx4xG6I80ebIjqfuFe4nvWSU5nxnvy29KBjDU
 0xBIdaVrnRJUUUkjb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I20VC2zVCF04k26cxKx2
 IYs7xG6rWj6s0DM7CIcVAFz4kK6r1Y6r17M28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48v
 e4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Gr0_Xr1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI
 0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVCY1x0267AK
 xVW8Jr0_Cr1UM2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI12xvs2x26I8E6xACxx
 1l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r106r15McIj6I8E87Iv
 67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41l42xK82IYc2Ij64
 vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8G
 jcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r126r1DMIIYrxkI7VAKI48JMIIF0xvE2I
 x0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r1j6r4UMIIF0xvE42xK
 8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I
 0E14v26r1j6r4UYxBIdaVFxhVjvjDU0xZFpf9x07jUsqXUUUUU=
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
X-List-Received-Date: Tue, 13 Jun 2023 06:22:45 -0000

=E5=9C=A8 2023-06-13=E6=98=9F=E6=9C=9F=E4=BA=8C=E7=9A=84 11:25 +0800=EF=BC=
=8Cmengqinggang=E5=86=99=E9=81=93=EF=BC=9A
> Is this=C2=A0 patch used to check if ld supports --no-relax option?
> It need to pass -mno-relax option to as or gcc to disable binutils
> generate relaxation relocations.
>=20

Check "-mno-relax" and "-Wl,--no-relax" in order, if "-mno-relax" is
valid, then LDFLAGS=3D"$LDFLAGS -mno-relax"; if "-Wl,--no-relax" is
valid, then LDFLAGS=3D"$LDFLAGS -Wl,--no-relax", otherwise report an
error.

The full code is here:
https://github.com/loongarch64/grub/blob/dev-master/configure.ac#L976-L1000

Using binutils 2.40, the LDFLAGS value displayed in the Makefile is as
follows, without "-mno-relax" in it:

TARGET_LDFLAGS =3D  "-Wl,--no-relax -no-pie -Wl,--build-id=3Dnone"

> =E5=9C=A8 2023/6/13 =E4=B8=8A=E5=8D=8810:37, Xiaotian Wu =E5=86=99=E9=81=
=93:
> =C2=A0
> > New patch is ready:
> > https://github.com/loongarch64/grub/commits/dev-master
> >=20
> > I need your help to confirm that binutils-2.40 and binutils-dev
> > code
> > have the same behavior when using compile options, thanks.
> >=20
> > =E5=9C=A8 2023-06-12=E6=98=9F=E6=9C=9F=E4=B8=80=E7=9A=84 06:35 +0800=EF=
=BC=8CXi Ruoyao via Grub-devel=E5=86=99=E9=81=93=EF=BC=9A
> > =C2=A0
> > > On Wed, 2023-06-07 at 15:34 +0800, Xiaotian Wu wrote:
> > > =C2=A0
> > > > Because the binutils of the loongarch architecture adds
> > > > relaxation
> > > > support [1], the next version of binutils will not be able to
> > > > build
> > > > grub.
> > > >=20
> > > > So we added the R_LARCH_B16, R_LARCH_B21 and R_LARCH_RELAX
> > > > relocations
> > > > to enhance grub compatibility.
> > > Wouldn't it be easier to just pass -mno-relax to the toolchain
> > > when
> > > we
> > > build GRUB?=C2=A0 I don't think it makes too much sense to perform
> > > relaxation
> > > on a boot loader.=C2=A0 The boot loader is generally the coldest code
> > > paths
> > > in a system, so relaxing it won't give any real benefit (well, if
> > > you
> > > reboot a system 100 times you may finally save one second), but
> > > increases the maintenance burden.
> > >=20
> > > Consider a new relaxation pattern is added after we release GRUB
> > > 2.12.=20
> > > Then if we simply pass -mno-relax, GRUB 2.12 will continue to
> > > work.=C2=A0
> > > But
> > > if we try to "support" relaxation this way, every distro will
> > > have to
> > > patch GRUB 2.12 when the toolchain is updated.
> > >=20
> > > =C2=A0
> > > > [1]:
> > > > https://sourceware.org/git/?p=3Dbinutils-gdb.git;a=3Dcommit;h=3D565=
76f4a722b7398d35802ecf7d4185c27d6d69b
> > > >=20
> > > > v1->v2:
> > > > - split patch
> > > > - drop cast code
> > > >=20
> > > > Xiaotian Wu (5):
> > > > =C2=A0 Use the correct format specifier for formatted output
> > > > =C2=A0 loongarch: Optimize code using pc variable
> > > > =C2=A0 loongarch: Rename function names
> > > > =C2=A0 loongarch: Add ELF relocation types documentation and
> > > > comments
> > > > =C2=A0 loongarch: Add relaxation support
> > > >=20
> > > > =C2=A0grub-core/kern/arm64/dl_helper.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0 |=C2=A0 4 +-
> > > > =C2=A0grub-core/kern/loongarch64/dl.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0 | 21 +++++++-
> > > > =C2=A0grub-core/kern/loongarch64/dl_helper.c | 72
> > > > ++++++++++++++++++++++++-
> > > > -
> > > > =C2=A0include/grub/elf.h=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0 |=C2=A0 3 ++
> > > > =C2=A0include/grub/loongarch64/reloc.h=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0 |=C2=A0 6 ++-
> > > > =C2=A0util/grub-mkimagexx.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 | 28 ++++++=
++--
> > > > =C2=A0util/grub-module-verifier.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 |=C2=A0 3 ++
> > > > =C2=A07 files changed, 124 insertions(+), 13 deletions(-)
> > > >=20
> =C2=A0

--=20
Best Regards
Xiaotian Wu


