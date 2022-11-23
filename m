Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oxln1-0004Wn-OQ
	for mharc-grub-devel@gnu.org; Wed, 23 Nov 2022 04:11:31 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <wuxiaotian@loongson.cn>)
 id 1oxlmy-0004WB-1g
 for grub-devel@gnu.org; Wed, 23 Nov 2022 04:11:29 -0500
Received: from mail.loongson.cn ([114.242.206.163] helo=loongson.cn)
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <wuxiaotian@loongson.cn>) id 1oxlmv-00053f-6X
 for grub-devel@gnu.org; Wed, 23 Nov 2022 04:11:27 -0500
Received: from loongson.cn (unknown [192.168.200.1])
 by gateway (Coremail) with SMTP id _____8BxVPCy431jezMAAA--.615S3;
 Wed, 23 Nov 2022 17:11:14 +0800 (CST)
Received: from [10.40.24.8] (unknown [192.168.200.1])
 by localhost.localdomain (Coremail) with SMTP id
 AQAAf8Cx3VSv431j2aQYAA--.228S2; 
 Wed, 23 Nov 2022 17:11:11 +0800 (CST)
Message-ID: <bdc5a92d67cc3d3b8f29c00f6fcc85973996ad52.camel@loongson.cn>
Subject: Re: [v6 PATCH 2/3] RISC-V: Update image header
From: Xiaotian Wu <wuxiaotian@loongson.cn>
To: The development of GNU GRUB <grub-devel@gnu.org>, Daniel Kiper
 <dkiper@net-space.pl>
Cc: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>, Ard Biesheuvel
 <ardb@kernel.org>, Fu Wei <tekkamanninja@gmail.com>, Leif Lindholm
 <quic_llindhol@quicinc.com>, Nikita Ermakov <arei@altlinux.org>, Atish
 Patra <atishp@atishpatra.org>, Julian Andres Klode
 <julian.klode@canonical.com>,  Ilias Apalodimas
 <ilias.apalodimas@linaro.org>
Date: Wed, 23 Nov 2022 17:11:11 +0800
In-Reply-To: <CAHBxVyHP67U0MyyvLgb+EbxtPmUu5XNqygD4+1LoVVMLuS00-w@mail.gmail.com>
References: <20221104232607.1938285-1-atishp@rivosinc.com>
 <20221104232607.1938285-3-atishp@rivosinc.com>
 <20221108155621.m4c3ir5x3wvxfktc@tomti.i.net-space.pl>
 <CAHBxVyHP67U0MyyvLgb+EbxtPmUu5XNqygD4+1LoVVMLuS00-w@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.46.1 
MIME-Version: 1.0
X-CM-TRANSID: AQAAf8Cx3VSv431j2aQYAA--.228S2
X-CM-SenderInfo: 5zx0xtprwlt0o6or00hjvr0hdfq/1tbiAQATCGN8u+YWwgAAsM
X-Coremail-Antispam: 1Uk129KBjvJXoWxtFWftr18Aw47Zr4rZrW7CFg_yoWxArW8pa
 1kJFya9rWrJr1fJw18Jr17ZrWjq3yUX3WUW345WFyvyFW0qrnIgFy8Xrn09F1UW3y8KF45
 Zr43Gr4fuF1DXF7anT9S1TB71UUUUUJqnTZGkaVYY2UrUUUUj1kv1TuYvTs0mT0YCTnIWj
 qI5I8CrVACY4xI64kE6c02F40Ex7xfYxn0WfASr-VFAUDa7-sFnT9fnUUIcSsGvfJTRUUU
 bF8Fc2x0x2IEx4CE42xK8VAvwI8IcIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4
 AK67xGY2AK021l84ACjcxK6xIIjxv20xvE14v26r4j6ryUM28EF7xvwVC0I7IYx2IY6xkF
 7I0E14v26r4j6F4UM28EF7xvwVC2z280aVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2jsIEc7
 CjxVAFwI0_Gr1j6F4UJwAaw2AFwI0_Jrv_JF1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAq
 jxCEc2xF0cIa020Ex4CE44I27wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E74AGY7Cv6c
 x26rWlOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcVAKI48JMxAIw28IcxkI7VAKI48JMxAI
 w28IcVCjz48v1sIEY20_WwCFx2IqxVCFs4IE7xkEbVWUJVW8JwCFI7km07C267AKxVWUXV
 WUAwC20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF
 1VAFwI0_Jw0_GFylIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6x
 IIjxv20xvEc7CjxVAFwI0_Jr0_Gr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvE
 x4A2jsIE14v26r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Jr0_GrUvcSsGvfC2KfnxnU
 UI43ZEXa7xRihFxUUUUUU==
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
X-List-Received-Date: Wed, 23 Nov 2022 09:11:29 -0000

Is there a new patch?

=E5=9C=A8 2022-11-08=E6=98=9F=E6=9C=9F=E4=BA=8C=E7=9A=84 23:59 -0800=EF=BC=
=8CAtish Kumar Patra=E5=86=99=E9=81=93=EF=BC=9A
>=20
>=20
> On Tue, Nov 8, 2022 at 7:56 AM Daniel Kiper <dkiper@net-space.pl>
> wrote:
> > On Fri, Nov 04, 2022 at 04:26:06PM -0700, Atish Patra wrote:
> > > Update the RISC-V Linux kernel image headers as per the current
> > > header.
> > >=20
> > > Reference:
> > > <Linux kernel source>/Documentation/riscv/boot-image-header.rst
> > >=20
> > > 474efecb65dc: ("riscv: modify the Image header to improve
> > > compatibility with the ARM64 header")
> >=20
> > The latest commit which updates Documentation/riscv/boot-image-
> > header.rst is
> > 1d5c17e47028 (RISC-V: Typo fixes in image header and
> > documentation).
> >=20
> >=20
>=20
>=20
> Yes. I was pointing out the commit the image header was actually
> modified.
> I will modify the commit text to reflect the latest commit for the
> documentation as you suggested.
> =C2=A0
> > > Acked-by: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
> > > Signed-off-by: Atish Patra <atishp@rivosinc.com>
> >=20
> > The order of these lines should be reversed...
> >=20
> >=20
>=20
>=20
> Sure. Will do.
> =C2=A0
> > > ---
> > > =C2=A0 include/grub/riscv32/linux.h | 19 ++++++++++---------
> > > =C2=A0 include/grub/riscv64/linux.h | 19 +++++++++++--------
> > > =C2=A0 2 files changed, 21 insertions(+), 17 deletions(-)
> > >=20
> > > diff --git a/include/grub/riscv32/linux.h
> > > b/include/grub/riscv32/linux.h
> > > index 512b777c8a41..a884d4f4760c 100644
> > > --- a/include/grub/riscv32/linux.h
> > > +++ b/include/grub/riscv32/linux.h
> > > @@ -19,21 +19,22 @@
> > > =C2=A0 #ifndef GRUB_RISCV32_LINUX_HEADER
> > > =C2=A0 #define GRUB_RISCV32_LINUX_HEADER 1
> > >=20
> > > -#define GRUB_LINUX_RISCV_MAGIC_SIGNATURE 0x52534356 /* 'RSCV' */
> > > -
> > > -/* From linux/Documentation/riscv/booting.txt */
> > > +/* From linux/Documentation/riscv/boot-image-header.rst */
> > > =C2=A0 struct linux_riscv_kernel_header
> > > =C2=A0 {
> > > =C2=A0 =C2=A0 grub_uint32_t code0;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0/* Executable code */
> > > =C2=A0 =C2=A0 grub_uint32_t code1;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0/* Executable code */
> > > -=C2=A0 grub_uint64_t text_offset; /* Image load offset */
> > > -=C2=A0 grub_uint64_t res0;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 /* reserved */
> > > -=C2=A0 grub_uint64_t res1;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 /* reserved */
> > > +=C2=A0 grub_uint64_t text_offset; /* Image load offset, little endia=
n
> > > */
> > > +=C2=A0 grub_uint64_t image_size;=C2=A0 /* Effective Image size, litt=
le
> > > endian */
> > > +=C2=A0 grub_uint64_t flags;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0/* kernel flags, little
> > > endian */
> > > +=C2=A0 grub_uint32_t version;=C2=A0 =C2=A0 =C2=A0/* Version of this =
header */
> > > +=C2=A0 grub_uint32_t res1;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 /* reserved */
> > > =C2=A0 =C2=A0 grub_uint64_t res2;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 /* reserved */
> > > -=C2=A0 grub_uint64_t res3;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 /* reserved */
> > > -=C2=A0 grub_uint64_t res4;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 /* reserved */
> > > -=C2=A0 grub_uint32_t magic;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0/* Magic number, little
> > > endian, "RSCV" */
> > > +=C2=A0 grub_uint64_t magic;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0/* magic (RISC-V specifc,
> > > deprecated)*/
> > > +=C2=A0 grub_uint32_t magic2;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 /* Magic number 2 (to match
> > > the ARM64 'magic' field pos) */
> > > =C2=A0 =C2=A0 grub_uint32_t hdr_offset;=C2=A0 /* Offset of PE/COFF he=
ader */
> >=20
> > I can agree that hdr_offset makes more sense but
> > Documentation/riscv/boot-image-header.rst names this member as
> > res3.
> > So, I would rename hdr_offset to res3 too. Or fix
> > Documentation/riscv/boot-image-header.rst in the kernel. Or, least
> > preferred, explain in the commit message why you do not rename this
> > member and add to the comment that this member is named res3 in the
> > documentation.
> >=20
> > > +
> > > +=C2=A0 struct grub_pe_image_header pe_image_header;
> >=20
> > This struct should not be part of linux_riscv_kernel_header struct.
> > Please take a look at the commit 6d7bb89ef (efi: Move MS-DOS stub
> > out of
> > generic PE header definition). And right now I can see this comes
> > from
> > ARM headers. I am not sure why we did not spotted and fixed this
> > issue
> > when we worked on LoadFile2 series. Atish, could you fix this too?
> > Of
> > course in separate patch before this one. And if you could align
> > ARM
> > headers structs with current Linux documentation that would be
> > perfect...
> >=20
>=20
> =C2=A0
> > Same comments apply below...
> >=20
> > > =C2=A0 };
> > >=20
> > > =C2=A0 #define linux_arch_kernel_header linux_riscv_kernel_header
> > > diff --git a/include/grub/riscv64/linux.h
> > > b/include/grub/riscv64/linux.h
> > > index 3630c30fbf1a..a69046de34ef 100644
> > > --- a/include/grub/riscv64/linux.h
> > > +++ b/include/grub/riscv64/linux.h
> > > @@ -19,23 +19,26 @@
> > > =C2=A0 #ifndef GRUB_RISCV64_LINUX_HEADER
> > > =C2=A0 #define GRUB_RISCV64_LINUX_HEADER 1
> > >=20
> > > -#define GRUB_LINUX_RISCV_MAGIC_SIGNATURE 0x52534356 /* 'RSCV' */
> > > +#include <grub/efi/pe32.h>
> > >=20
> > > =C2=A0 #define GRUB_EFI_PE_MAGIC=C2=A0 =C2=A0 0x5A4D
> > >=20
> > > -/* From linux/Documentation/riscv/booting.txt */
> > > +/* From linux/Documentation/riscv/boot-image-header.rst */
> > > =C2=A0 struct linux_riscv_kernel_header
> > > =C2=A0 {
> > > =C2=A0 =C2=A0 grub_uint32_t code0;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0/* Executable code */
> > > =C2=A0 =C2=A0 grub_uint32_t code1;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0/* Executable code */
> > > -=C2=A0 grub_uint64_t text_offset; /* Image load offset */
> > > -=C2=A0 grub_uint64_t res0;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 /* reserved */
> > > -=C2=A0 grub_uint64_t res1;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 /* reserved */
> > > +=C2=A0 grub_uint64_t text_offset; /* Image load offset, little endia=
n
> > > */
> > > +=C2=A0 grub_uint64_t image_size;=C2=A0 /* Effective Image size, litt=
le
> > > endian */
> > > +=C2=A0 grub_uint64_t flags;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0/* kernel flags, little
> > > endian */
> > > +=C2=A0 grub_uint32_t version;=C2=A0 =C2=A0 =C2=A0/* Version of this =
header */
> > > +=C2=A0 grub_uint32_t res1;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 /* reserved */
> > > =C2=A0 =C2=A0 grub_uint64_t res2;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 /* reserved */
> > > -=C2=A0 grub_uint64_t res3;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 /* reserved */
> > > -=C2=A0 grub_uint64_t res4;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 /* reserved */
> > > -=C2=A0 grub_uint32_t magic;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0/* Magic number, little
> > > endian, "RSCV" */
> > > +=C2=A0 grub_uint64_t magic;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0/* magic (RISC-V specifc,
> > > deprecated)*/
> > > +=C2=A0 grub_uint32_t magic2;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 /* Magic number 2 (to match
> > > the ARM64 'magic' field pos) */
> > > =C2=A0 =C2=A0 grub_uint32_t hdr_offset;=C2=A0 /* Offset of PE/COFF he=
ader */
> > > +
> > > +=C2=A0 struct grub_pe_image_header pe_image_header;
> > > =C2=A0 };
> >=20
> > Daniel
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

--=20
Best Regards
Xiaotian Wu


