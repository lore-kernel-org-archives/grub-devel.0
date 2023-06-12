Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1q8XwQ-0008My-CS
	for mharc-grub-devel@gnu.org; Sun, 11 Jun 2023 23:10:02 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <wuxiaotian@loongson.cn>)
 id 1q8XwN-0008MX-Oo
 for grub-devel@gnu.org; Sun, 11 Jun 2023 23:09:59 -0400
Received: from mail.loongson.cn ([114.242.206.163])
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <wuxiaotian@loongson.cn>) id 1q8XwL-00089u-1Y
 for grub-devel@gnu.org; Sun, 11 Jun 2023 23:09:59 -0400
Received: from loongson.cn (unknown [10.40.24.10])
 by gateway (Coremail) with SMTP id _____8Dxh+l7jIZk1mcDAA--.5489S3;
 Mon, 12 Jun 2023 11:09:48 +0800 (CST)
Received: from [10.40.24.10] (unknown [10.40.24.10])
 by localhost.localdomain (Coremail) with SMTP id
 AQAAf8BxOeV6jIZkhNMUAA--.7070S2; 
 Mon, 12 Jun 2023 11:09:46 +0800 (CST)
Message-ID: <9a692f9e93330fa23be636dc2f4bb625367ba91b.camel@loongson.cn>
Subject: Re: [PATCH v2 0/5] loongarch: add relaxation support
From: Xiaotian Wu <wuxiaotian@loongson.cn>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Xi Ruoyao <xry111@xry111.site>, git@xen0n.name, chenhuacai@kernel.org
Date: Mon, 12 Jun 2023 11:09:46 +0800
In-Reply-To: <766b31b261723f18adf89a3ac4aca28237a2020b.camel@xry111.site>
References: <20230607073456.32648-1-wuxiaotian@loongson.cn>
 <766b31b261723f18adf89a3ac4aca28237a2020b.camel@xry111.site>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.46.4 
MIME-Version: 1.0
X-CM-TRANSID: AQAAf8BxOeV6jIZkhNMUAA--.7070S2
X-CM-SenderInfo: 5zx0xtprwlt0o6or00hjvr0hdfq/1tbiAQAACGSFuYEEyAAAsc
X-Coremail-Antispam: 1Uk129KBj93XoW7Kw1fJF1rtr1DKF4kWF1xZwc_yoW5JF4kpa
 48CF43tFWkCr97JrnxXw1UW345A3WIq34UJFyaqF1jkF4DJryjgr42vFyYga4DJw4rKr1j
 qr40ga4UuFn8ArcCm3ZEXasCq-sJn29KB7ZKAUJUUUUr529EdanIXcx71UUUUU7KY7ZEXa
 sCq-sGcSsGvfJ3Ic02F40EFcxC0VAKzVAqx4xG6I80ebIjqfuFe4nvWSU5nxnvy29KBjDU
 0xBIdaVrnRJUUUvEb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I20VC2zVCF04k26cxKx2
 IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48v
 e4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Gr0_Xr1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI
 0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVCY1x0267AK
 xVW8Jr0_Cr1UM2kKe7AKxVWUXVWUAwAS0I0E0xvYzxvE52x082IY62kv0487Mc804VCY07
 AIYIkI8VC2zVCFFI0UMc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWU
 XVWUAwAv7VC2z280aVAFwI0_Jr0_Gr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcVAKI4
 8JMxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r4UMxCIbckI1I0E14v26r1Y
 6r17MI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7
 AF67AKxVWUAVWUtwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE
 2Ix0cI8IcVCY1x0267AKxVWUJVW8JwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcV
 C2z280aVAFwI0_Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxVWUJVW8JbIYCTnIWIevJa73
 UjIFyTuYvjxU74lkDUUUU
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
X-List-Received-Date: Mon, 12 Jun 2023 03:10:00 -0000

=E5=9C=A8 2023-06-12=E6=98=9F=E6=9C=9F=E4=B8=80=E7=9A=84 06:35 +0800=EF=BC=
=8CXi Ruoyao via Grub-devel=E5=86=99=E9=81=93=EF=BC=9A
> On Wed, 2023-06-07 at 15:34 +0800, Xiaotian Wu wrote:
> > Because the binutils of the loongarch architecture adds relaxation
> > support [1], the next version of binutils will not be able to build
> > grub.
> >=20
> > So we added the R_LARCH_B16, R_LARCH_B21 and R_LARCH_RELAX
> > relocations
> > to enhance grub compatibility.
>=20
> Wouldn't it be easier to just pass -mno-relax to the toolchain when
> we
> build GRUB?=C2=A0 I don't think it makes too much sense to perform
> relaxation
> on a boot loader.=C2=A0 The boot loader is generally the coldest code
> paths
> in a system, so relaxing it won't give any real benefit (well, if you
> reboot a system 100 times you may finally save one second), but
> increases the maintenance burden.
>=20

Yes, it's easy to pass -mno-relax, but binutils-2.40 doesn't support
this option.

> Consider a new relaxation pattern is added after we release GRUB
> 2.12.=20
> Then if we simply pass -mno-relax, GRUB 2.12 will continue to work.=C2=A0
> But
> if we try to "support" relaxation this way, every distro will have to
> patch GRUB 2.12 when the toolchain is updated.
>=20

GRUB 2.12 has not been released yet. If this patch can be merged before
the release of grub 2.12, every distribution does not need to be
patched. Moreover, both binutils-2.40 and future binutils 2.41+ will be
able to compile normally.

> > [1]:
> > https://sourceware.org/git/?p=3Dbinutils-gdb.git;a=3Dcommit;h=3D56576f4=
a722b7398d35802ecf7d4185c27d6d69b
> >=20
> > v1->v2:
> > - split patch
> > - drop cast code
> >=20
> > Xiaotian Wu (5):
> > =C2=A0 Use the correct format specifier for formatted output
> > =C2=A0 loongarch: Optimize code using pc variable
> > =C2=A0 loongarch: Rename function names
> > =C2=A0 loongarch: Add ELF relocation types documentation and comments
> > =C2=A0 loongarch: Add relaxation support
> >=20
> > =C2=A0grub-core/kern/arm64/dl_helper.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0 |=C2=A0 4 +-
> > =C2=A0grub-core/kern/loongarch64/dl.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0 | 21 +++++++-
> > =C2=A0grub-core/kern/loongarch64/dl_helper.c | 72
> > ++++++++++++++++++++++++-
> > -
> > =C2=A0include/grub/elf.h=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
 |=C2=A0 3 ++
> > =C2=A0include/grub/loongarch64/reloc.h=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0 |=C2=A0 6 ++-
> > =C2=A0util/grub-mkimagexx.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 | 28 ++++++++-=
-
> > =C2=A0util/grub-module-verifier.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 |=C2=A0 3 ++
> > =C2=A07 files changed, 124 insertions(+), 13 deletions(-)
> >=20
>=20

--=20
Best Regards
Xiaotian Wu


