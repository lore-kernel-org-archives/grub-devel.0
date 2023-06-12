Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1q8cnB-0004Ke-Ix
	for mharc-grub-devel@gnu.org; Mon, 12 Jun 2023 04:20:49 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <xry111@xry111.site>)
 id 1q8cn9-0004Jt-Vx
 for grub-devel@gnu.org; Mon, 12 Jun 2023 04:20:48 -0400
Received: from xry111.site ([89.208.246.23])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <xry111@xry111.site>)
 id 1q8cn8-00042h-9X
 for grub-devel@gnu.org; Mon, 12 Jun 2023 04:20:47 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=xry111.site;
 s=default; t=1686558043;
 bh=8XSw0Xzn5RN/3vt25mze3VywBREdVXRo3Mdlw5NtiXg=;
 h=Subject:From:To:Cc:Date:In-Reply-To:References:From;
 b=c/W+w6tX4oj/Xu93VTeCPJsGunBbGxEYdIX4S3Y5rpp5UY5bpHgJxpy1r8PdvX27V
 97Z41sCDJJ1Hz9sXEJvVCynov/CMHpbQD5kF41jJRt0i2IOitNZDzJUtcPJdDUrYkQ
 otZBa5Nv1V3eO74EhuQrkPmOYZMx4ptNcGmGQIlk=
Received: from localhost.localdomain (xry111.site [IPv6:2001:470:683e::1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange ECDHE (P-256) server-signature ECDSA (P-384) server-digest
 SHA384) (Client did not present a certificate)
 (Authenticated sender: xry111@xry111.site)
 by xry111.site (Postfix) with ESMTPSA id 9A53266421;
 Mon, 12 Jun 2023 04:20:42 -0400 (EDT)
Message-ID: <df5c78208becda9e7f7153d54d5c1c7ced923610.camel@xry111.site>
Subject: Re: [PATCH v2 0/5] loongarch: add relaxation support
From: Xi Ruoyao <xry111@xry111.site>
To: WANG Xuerui <git@xen0n.name>, Xiaotian Wu <wuxiaotian@loongson.cn>, The
 development of GNU GRUB <grub-devel@gnu.org>
Cc: chenhuacai@kernel.org
Date: Mon, 12 Jun 2023 16:20:41 +0800
In-Reply-To: <757c7640-e39d-112e-526b-0630458587b2@xen0n.name>
References: <20230607073456.32648-1-wuxiaotian@loongson.cn>
 <766b31b261723f18adf89a3ac4aca28237a2020b.camel@xry111.site>
 <9a692f9e93330fa23be636dc2f4bb625367ba91b.camel@loongson.cn>
 <757c7640-e39d-112e-526b-0630458587b2@xen0n.name>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.48.3 
MIME-Version: 1.0
Received-SPF: pass client-ip=89.208.246.23; envelope-from=xry111@xry111.site;
 helo=xry111.site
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
X-List-Received-Date: Mon, 12 Jun 2023 08:20:48 -0000

On Mon, 2023-06-12 at 14:54 +0800, WANG Xuerui wrote:
> On 6/12/23 11:09, Xiaotian Wu wrote:
> > =E5=9C=A8 2023-06-12=E6=98=9F=E6=9C=9F=E4=B8=80=E7=9A=84 06:35 +0800=EF=
=BC=8CXi Ruoyao via Grub-devel=E5=86=99=E9=81=93=EF=BC=9A
> > > On Wed, 2023-06-07 at 15:34 +0800, Xiaotian Wu wrote:
> > > > Because the binutils of the loongarch architecture adds relaxation
> > > > support [1], the next version of binutils will not be able to build
> > > > grub.
> > > >=20
> > > > So we added the R_LARCH_B16, R_LARCH_B21 and R_LARCH_RELAX
> > > > relocations
> > > > to enhance grub compatibility.
> > > Wouldn't it be easier to just pass -mno-relax to the toolchain when
> > > we
> > > build GRUB?=C2=A0 I don't think it makes too much sense to perform
> > > relaxation
> > > on a boot loader.=C2=A0 The boot loader is generally the coldest code
> > > paths
> > > in a system, so relaxing it won't give any real benefit (well, if you
> > > reboot a system 100 times you may finally save one second), but
> > > increases the maintenance burden.
> > >=20
> > Yes, it's easy to pass -mno-relax, but binutils-2.40 doesn't support
> > this option.
> Then maybe probe it in grub's configure and add it to CFLAGS when it's
> supported? IIUC every toolchain with support for relaxation should=20
> provide this toggle, and we already probe several LoongArch-specific=20
> flags right now so the infra is already there.

--no-relax is accepted even with ld-2.38, the man page says:

           On platforms where the feature is not supported, both --relax an=
d
           --no-relax are accepted, but ignored.

And it *should* disable relax for ld-2.41.  If not I'd consider it a bug
and we should fix it for Binutils.

If --no-relax behaves as expected I guess we just need

    LDFLAGS_PLATFORM +=3D -Wl,--no-relax

in "if test "x$target_cpu" =3D xloongarch64" block.

--=20
Xi Ruoyao <xry111@xry111.site>
School of Aerospace Science and Technology, Xidian University

