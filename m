Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1q92qU-0003tv-EC
	for mharc-grub-devel@gnu.org; Tue, 13 Jun 2023 08:09:58 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <xry111@xry111.site>)
 id 1q92qT-0003tn-L2
 for grub-devel@gnu.org; Tue, 13 Jun 2023 08:09:57 -0400
Received: from tunnel637244-pt.tunnel.tserv5.lon1.ipv6.he.net
 ([2001:470:1f08:5f::2] helo=xry111.site)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <xry111@xry111.site>)
 id 1q92qR-0001EX-Mp
 for grub-devel@gnu.org; Tue, 13 Jun 2023 08:09:57 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=xry111.site;
 s=default; t=1686658190;
 bh=kG5aaXeckCvN3+uIiyaJbCE4q4PK0ECPw+x/1KEkz4s=;
 h=Subject:From:To:Cc:Date:In-Reply-To:References:From;
 b=JvZE9RWr6CGBJg0+yeFqHWm1jwt2429JdCmEGO+a1rLL9HYEbev8SC9s5a8yjPbR9
 5MwIrZDM0xbKCQrHekGQl702HXLCkL/t5cC29/PEJIilgb4SXGbUfNNWSmI5s880Zl
 ZXthtyLxnx0mIIEVQXClmo0H5AThb3ArrS6DlMC8=
Received: from [IPv6:240e:358:11bc:7000:dc73:854d:832e:4] (unknown
 [IPv6:240e:358:11bc:7000:dc73:854d:832e:4])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange ECDHE (P-256) server-signature ECDSA (P-384) server-digest
 SHA384) (Client did not present a certificate)
 (Authenticated sender: xry111@xry111.site)
 by xry111.site (Postfix) with ESMTPSA id 5F2E96639A;
 Tue, 13 Jun 2023 08:09:43 -0400 (EDT)
Message-ID: <bb3582b5120d595d945b96f44c8edd9595f6d673.camel@xry111.site>
Subject: Re: [PATCH v3 5/5] loongarch: Use the -mno-relax cflags for gcc
From: Xi Ruoyao <xry111@xry111.site>
To: Daniel Kiper <dkiper@net-space.pl>, Xiaotian Wu <wuxiaotian@loongson.cn>
Cc: grub-devel@gnu.org, git@xen0n.name, chenhuacai@kernel.org, 
 mengqinggang@loongson.cn
Date: Tue, 13 Jun 2023 20:09:38 +0800
In-Reply-To: <20230613113932.wihsyi35hdsbhpbx@tomti.i.net-space.pl>
References: <20230613090634.21834-1-wuxiaotian@loongson.cn>
 <20230613090634.21834-6-wuxiaotian@loongson.cn>
 <20230613113932.wihsyi35hdsbhpbx@tomti.i.net-space.pl>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.48.3 
MIME-Version: 1.0
Received-SPF: pass client-ip=2001:470:1f08:5f::2;
 envelope-from=xry111@xry111.site; helo=xry111.site
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_PASS=-0.001,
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
X-List-Received-Date: Tue, 13 Jun 2023 12:09:57 -0000

On Tue, 2023-06-13 at 13:39 +0200, Daniel Kiper wrote:
> On Tue, Jun 13, 2023 at 05:06:35PM +0800, Xiaotian Wu wrote:
> > Because the binutils of the loongarch architecture adds relaxation
> > support [1],
> > the next version of binutils will not be able to build grub.
> >=20
> > So we use the -mno-relax cflags to disable gcc to generate
> > relaxation
> > relocations to enhance the compatibility of grub.
> >=20
> > [1]:
> > https://sourceware.org/git/?p=3Dbinutils-gdb.git;a=3Dcommit;h=3D56576f4=
a722b7398d35802ecf7d4185c27d6d69b
> >=20
> > Signed-off-by: Xiaotian Wu <wuxiaotian@loongson.cn>
> > ---
> > =C2=A0configure.ac | 12 ++++++++++++
> > =C2=A01 file changed, 12 insertions(+)
> >=20
> > diff --git a/configure.ac b/configure.ac
> > index d9f088d12..cd3cc6ba8 100644
> > --- a/configure.ac
> > +++ b/configure.ac
> > @@ -874,6 +874,18 @@ if test "x$target_cpu" =3D xloongarch64; then
> > =C2=A0=C2=A0=C2=A0=C2=A0 TARGET_CFLAGS=3D"$TARGET_CFLAGS -mno-explicit-=
relocs -fno-plt"
> > =C2=A0=C2=A0=C2=A0=C2=A0 TARGET_CCASFLAGS=3D"$TARGET_CCASFLAGS -mno-exp=
licit-relocs -fno-
> > plt"
> > =C2=A0=C2=A0 fi
> > +
> > +=C2=A0 AC_CACHE_CHECK([whether _mno_relax works],
> > [grub_cv_cc_mno_relax], [
> > +=C2=A0=C2=A0=C2=A0 CFLAGS=3D"$TARGET_CFLAGS -mno-relax -Werror"
> > +=C2=A0=C2=A0=C2=A0 AC_COMPILE_IFELSE([AC_LANG_PROGRAM([[]], [[]])],
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0[grub_cv_cc_mno_relax=3Dyes]=
,
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0[grub_cv_cc_mno_relax=3Dno])
> > +=C2=A0 ])
> > +=C2=A0 if test "x$grub_cv_cc_mno_relax" =3D xyes; then
> > +=C2=A0=C2=A0=C2=A0 TARGET_CFLAGS=3D"$TARGET_CFLAGS -mno-relax"
> > +=C2=A0=C2=A0=C2=A0 TARGET_CCASFLAGS=3D"$TARGET_CCASFLAGS -mno-relax"
> > +=C2=A0 fi
>=20
> Could not you reuse sparc64 code which is ~100 lines below? If not
> please make loongarch code as similar as possible to the sparc64 one.

More important reason is we need to try -Wa,-mno-relax along with -mno-
relax, like SPARC64.=C2=A0 GCC 13 and earlier does not accept -mno-relax, b=
ut
the assembler itself can still generate R_LARCH_RELAX etc.=C2=A0 So if a
distro uses GCC 13 alongside Binutils 2.41, we'll need -Wa,-mno-relax.

Note that Binutils 2.41 will be released in Feb 2024 but GCC 14 will be
released in mid 2024 (Apr to Jun) so it can be expected that some
distros will really use Binutils 2.41 and GCC 13.

--=20
Xi Ruoyao <xry111@xry111.site>
School of Aerospace Science and Technology, Xidian University

--=20
Xi Ruoyao <xry111@xry111.site>
School of Aerospace Science and Technology, Xidian University

