Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1q8Vlr-0007uN-SI
	for mharc-grub-devel@gnu.org; Sun, 11 Jun 2023 20:50:59 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <xry111@xry111.site>)
 id 1q8Tf5-0007h0-61
 for grub-devel@gnu.org; Sun, 11 Jun 2023 18:35:51 -0400
Received: from tunnel637244-pt.tunnel.tserv5.lon1.ipv6.he.net
 ([2001:470:1f08:5f::2] helo=xry111.site)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <xry111@xry111.site>)
 id 1q8Tf3-00032K-CC
 for grub-devel@gnu.org; Sun, 11 Jun 2023 18:35:50 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=xry111.site;
 s=default; t=1686522943;
 bh=tgIyOM9wlApktkp9Q9Hy5D5pbvFSL0SYkrG5flcg2Oo=;
 h=Subject:From:To:Cc:Date:In-Reply-To:References:From;
 b=NbS2tQaqYpqnLpcxMZV2/pKmpqT+lF9LhNKvIoAytsWROzdCTwUNjQKFl7PVwxuc5
 l/ZGeYryVQ7ktX9WBNfth0lofLbW3lN02kIRDb4UvKL+RLkhhK/IS7dmBairZ8H+ie
 kz8eF9/qBTV8nlpIRoARqI8YppPhk51rWKh4ZyY0=
Received: from localhost.localdomain (xry111.site [IPv6:2001:470:683e::1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange ECDHE (P-256) server-signature ECDSA (P-384) server-digest
 SHA384) (Client did not present a certificate)
 (Authenticated sender: xry111@xry111.site)
 by xry111.site (Postfix) with ESMTPSA id 21FF365CCF;
 Sun, 11 Jun 2023 18:35:42 -0400 (EDT)
Message-ID: <766b31b261723f18adf89a3ac4aca28237a2020b.camel@xry111.site>
Subject: Re: [PATCH v2 0/5] loongarch: add relaxation support
From: Xi Ruoyao <xry111@xry111.site>
To: Xiaotian Wu <wuxiaotian@loongson.cn>, grub-devel@gnu.org
Cc: git@xen0n.name, chenhuacai@kernel.org
Date: Mon, 12 Jun 2023 06:35:41 +0800
In-Reply-To: <20230607073456.32648-1-wuxiaotian@loongson.cn>
References: <20230607073456.32648-1-wuxiaotian@loongson.cn>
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
X-Mailman-Approved-At: Sun, 11 Jun 2023 20:50:58 -0400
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
X-List-Received-Date: Sun, 11 Jun 2023 22:35:51 -0000

On Wed, 2023-06-07 at 15:34 +0800, Xiaotian Wu wrote:
> Because the binutils of the loongarch architecture adds relaxation
> support [1], the next version of binutils will not be able to build
> grub.
>=20
> So we added the R_LARCH_B16, R_LARCH_B21 and R_LARCH_RELAX relocations
> to enhance grub compatibility.

Wouldn't it be easier to just pass -mno-relax to the toolchain when we
build GRUB?  I don't think it makes too much sense to perform relaxation
on a boot loader.  The boot loader is generally the coldest code paths
in a system, so relaxing it won't give any real benefit (well, if you
reboot a system 100 times you may finally save one second), but
increases the maintenance burden.

Consider a new relaxation pattern is added after we release GRUB 2.12.=20
Then if we simply pass -mno-relax, GRUB 2.12 will continue to work.  But
if we try to "support" relaxation this way, every distro will have to
patch GRUB 2.12 when the toolchain is updated.

> [1]:
> https://sourceware.org/git/?p=3Dbinutils-gdb.git;a=3Dcommit;h=3D56576f4a7=
22b7398d35802ecf7d4185c27d6d69b
>=20
> v1->v2:
> - split patch
> - drop cast code
>=20
> Xiaotian Wu (5):
> =C2=A0 Use the correct format specifier for formatted output
> =C2=A0 loongarch: Optimize code using pc variable
> =C2=A0 loongarch: Rename function names
> =C2=A0 loongarch: Add ELF relocation types documentation and comments
> =C2=A0 loongarch: Add relaxation support
>=20
> =C2=A0grub-core/kern/arm64/dl_helper.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0 |=C2=A0 4 +-
> =C2=A0grub-core/kern/loongarch64/dl.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0 | 21 +++++++-
> =C2=A0grub-core/kern/loongarch64/dl_helper.c | 72 +++++++++++++++++++++++=
+-
> -
> =C2=A0include/grub/elf.h=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 |=
=C2=A0 3 ++
> =C2=A0include/grub/loongarch64/reloc.h=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0 |=C2=A0 6 ++-
> =C2=A0util/grub-mkimagexx.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 | 28 ++++++++--
> =C2=A0util/grub-module-verifier.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0 |=C2=A0 3 ++
> =C2=A07 files changed, 124 insertions(+), 13 deletions(-)
>=20

--=20
Xi Ruoyao <xry111@xry111.site>
School of Aerospace Science and Technology, Xidian University

