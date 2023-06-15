Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1q9cLk-0004uP-Ng
	for mharc-grub-devel@gnu.org; Wed, 14 Jun 2023 22:04:36 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <wuxiaotian@loongson.cn>)
 id 1q9cLi-0004u7-Hk
 for grub-devel@gnu.org; Wed, 14 Jun 2023 22:04:34 -0400
Received: from mail.loongson.cn ([114.242.206.163])
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <wuxiaotian@loongson.cn>) id 1q9cLf-0000g7-NL
 for grub-devel@gnu.org; Wed, 14 Jun 2023 22:04:34 -0400
Received: from loongson.cn (unknown [10.40.24.10])
 by gateway (Coremail) with SMTP id _____8AxX+upcYpk5l8FAA--.11479S3;
 Thu, 15 Jun 2023 10:04:26 +0800 (CST)
Received: from [10.40.24.10] (unknown [10.40.24.10])
 by localhost.localdomain (Coremail) with SMTP id
 AQAAf8CxvsqncYpkOkwbAA--.10225S2; 
 Thu, 15 Jun 2023 10:04:23 +0800 (CST)
Message-ID: <570a20a56d7db3dbd81d36ac5a72124cb881fe71.camel@loongson.cn>
Subject: Re: [PATCH v3 5/5] loongarch: Use the -mno-relax cflags for gcc
From: Xiaotian Wu <wuxiaotian@loongson.cn>
To: The development of GNU GRUB <grub-devel@gnu.org>, Daniel Kiper
 <dkiper@net-space.pl>
Cc: Xi Ruoyao <xry111@xry111.site>, git@xen0n.name, chenhuacai@kernel.org, 
 mengqinggang@loongson.cn
Date: Thu, 15 Jun 2023 10:04:23 +0800
In-Reply-To: <bb3582b5120d595d945b96f44c8edd9595f6d673.camel@xry111.site>
References: <20230613090634.21834-1-wuxiaotian@loongson.cn>
 <20230613090634.21834-6-wuxiaotian@loongson.cn>
 <20230613113932.wihsyi35hdsbhpbx@tomti.i.net-space.pl>
 <bb3582b5120d595d945b96f44c8edd9595f6d673.camel@xry111.site>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.46.4 
MIME-Version: 1.0
X-CM-TRANSID: AQAAf8CxvsqncYpkOkwbAA--.10225S2
X-CM-SenderInfo: 5zx0xtprwlt0o6or00hjvr0hdfq/1tbiAQADCGSJrgIL6wACsp
X-Coremail-Antispam: 1Uk129KBj93XoWxCF17JF1DWryxJw4Dur13KFX_yoW5Wrykpa
 97G3W3ta4Uur1rurnIyF1UXayYy3s5Ja4Utr40qr48Xa9rArySgFW09r9Yga4DAan7GrWj
 vFy0g3ZrursxAacCm3ZEXasCq-sJn29KB7ZKAUJUUUU7529EdanIXcx71UUUUU7KY7ZEXa
 sCq-sGcSsGvfJ3Ic02F40EFcxC0VAKzVAqx4xG6I80ebIjqfuFe4nvWSU5nxnvy29KBjDU
 0xBIdaVrnRJUUUvKb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I20VC2zVCF04k26cxKx2
 IYs7xG6rWj6s0DM7CIcVAFz4kK6r106r15M28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48v
 e4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Gr0_Xr1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI
 0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVWxJVW8Jr1l84ACjcxK6I8E87Iv6xkF7I0E14v2
 6r4j6r4UJwAaw2AFwI0_Jrv_JF1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqjxCEc2xF0c
 Ia020Ex4CE44I27wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_JF0_
 Jw1lYx0Ex4A2jsIE14v26r1j6r4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrw
 CF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwCFI7km07C267AKxVWUXVWU
 AwC20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1V
 AFwI0_JF0_Jw1lIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xII
 jxv20xvEc7CjxVAFwI0_Jr0_Gr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4
 A2jsIE14v26r4j6F4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_Gr1UYxBIdaVFxhVjvjDU
 0xZFpf9x07jeQ6JUUUUU=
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
X-List-Received-Date: Thu, 15 Jun 2023 02:04:34 -0000

=E5=9C=A8 2023-06-13=E6=98=9F=E6=9C=9F=E4=BA=8C=E7=9A=84 20:09 +0800=EF=BC=
=8CXi Ruoyao via Grub-devel=E5=86=99=E9=81=93=EF=BC=9A
> On Tue, 2023-06-13 at 13:39 +0200, Daniel Kiper wrote:
> > On Tue, Jun 13, 2023 at 05:06:35PM +0800, Xiaotian Wu wrote:
> > > Because the binutils of the loongarch architecture adds
> > > relaxation
> > > support [1],
> > > the next version of binutils will not be able to build grub.
> > >=20
> > > So we use the -mno-relax cflags to disable gcc to generate
> > > relaxation
> > > relocations to enhance the compatibility of grub.
> > >=20
> > > [1]:
> > > https://sourceware.org/git/?p=3Dbinutils-gdb.git;a=3Dcommit;h=3D56576=
f4a722b7398d35802ecf7d4185c27d6d69b
> > >=20
> > > Signed-off-by: Xiaotian Wu <wuxiaotian@loongson.cn>
> > > ---
> > > =C2=A0configure.ac | 12 ++++++++++++
> > > =C2=A01 file changed, 12 insertions(+)
> > >=20
> > > diff --git a/configure.ac b/configure.ac
> > > index d9f088d12..cd3cc6ba8 100644
> > > --- a/configure.ac
> > > +++ b/configure.ac
> > > @@ -874,6 +874,18 @@ if test "x$target_cpu" =3D xloongarch64; then
> > > =C2=A0=C2=A0=C2=A0=C2=A0 TARGET_CFLAGS=3D"$TARGET_CFLAGS -mno-explici=
t-relocs -fno-plt"
> > > =C2=A0=C2=A0=C2=A0=C2=A0 TARGET_CCASFLAGS=3D"$TARGET_CCASFLAGS -mno-e=
xplicit-relocs -
> > > fno-
> > > plt"
> > > =C2=A0=C2=A0 fi
> > > +
> > > +=C2=A0 AC_CACHE_CHECK([whether _mno_relax works],
> > > [grub_cv_cc_mno_relax], [
> > > +=C2=A0=C2=A0=C2=A0 CFLAGS=3D"$TARGET_CFLAGS -mno-relax -Werror"
> > > +=C2=A0=C2=A0=C2=A0 AC_COMPILE_IFELSE([AC_LANG_PROGRAM([[]], [[]])],
> > > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0[grub_cv_cc_mno_relax=3Dye=
s],
> > > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0[grub_cv_cc_mno_relax=3Dno=
])
> > > +=C2=A0 ])
> > > +=C2=A0 if test "x$grub_cv_cc_mno_relax" =3D xyes; then
> > > +=C2=A0=C2=A0=C2=A0 TARGET_CFLAGS=3D"$TARGET_CFLAGS -mno-relax"
> > > +=C2=A0=C2=A0=C2=A0 TARGET_CCASFLAGS=3D"$TARGET_CCASFLAGS -mno-relax"
> > > +=C2=A0 fi
> >=20
> > Could not you reuse sparc64 code which is ~100 lines below? If not
> > please make loongarch code as similar as possible to the sparc64
> > one.
>=20
> More important reason is we need to try -Wa,-mno-relax along with -
> mno-
> relax, like SPARC64.=C2=A0 GCC 13 and earlier does not accept -mno-relax,
> but
> the assembler itself can still generate R_LARCH_RELAX etc.=C2=A0 So if a
> distro uses GCC 13 alongside Binutils 2.41, we'll need -Wa,-mno-
> relax.
>=20
> Note that Binutils 2.41 will be released in Feb 2024 but GCC 14 will
> be
> released in mid 2024 (Apr to Jun) so it can be expected that some
> distros will really use Binutils 2.41 and GCC 13.

Code for sparc64 cannot be reused.
Because sparc64 sets LDFLAGS, and loongarch needs to set CFLAGS.
If only LDFLAGS is used on loongarch, gcc still generates .o files with
RELAX.

This point was also mentioned in mengqinggang's email:
https://lists.gnu.org/archive/html/grub-devel/2023-06/msg00062.html

>=20
> --=20
> Xi Ruoyao <xry111@xry111.site>
> School of Aerospace Science and Technology, Xidian University
>=20

--=20
Best Regards
Xiaotian Wu


