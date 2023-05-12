Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pxQDr-00070c-Ex
	for mharc-grub-devel@gnu.org; Fri, 12 May 2023 06:42:03 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1pxQDp-00070O-9G
 for grub-devel@gnu.org; Fri, 12 May 2023 06:42:01 -0400
Received: from outpost1.zedat.fu-berlin.de ([130.133.4.66])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1pxQDn-0001mu-2A
 for grub-devel@gnu.org; Fri, 12 May 2023 06:42:01 -0400
Received: from inpost2.zedat.fu-berlin.de ([130.133.4.69])
 by outpost.zedat.fu-berlin.de (Exim 4.95) with esmtps (TLS1.3)
 tls TLS_AES_256_GCM_SHA384
 (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1pxQDc-001I6A-RC; Fri, 12 May 2023 12:41:48 +0200
Received: from p5b13afa1.dip0.t-ipconnect.de ([91.19.175.161]
 helo=[192.168.178.81]) by inpost2.zedat.fu-berlin.de (Exim 4.95)
 with esmtpsa (TLS1.3) tls TLS_AES_256_GCM_SHA384
 (envelope-from <glaubitz@physik.fu-berlin.de>)
 id 1pxQDc-000ngC-KB; Fri, 12 May 2023 12:41:48 +0200
Message-ID: <5c434d4d76f74a0f2ac2eb6e12d5fe56eb8a05b0.camel@physik.fu-berlin.de>
Subject: Re: [PATCH v2 1/6] ia64: Remove support
From: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
To: Ard Biesheuvel <ardb@kernel.org>
Cc: dkiper@net-space.pl, The development of GNU GRUB <grub-devel@gnu.org>
Date: Fri, 12 May 2023 12:41:47 +0200
In-Reply-To: <CAMj1kXEy7d3WxP9ExR5puaVk0V9b7i9ezFY8QXBJEQnj-1PVEg@mail.gmail.com>
References: <20230511120640.3518732-1-ardb@kernel.org>
 <20230511120640.3518732-2-ardb@kernel.org>
 <8b8ef9b94cb8ce54e24bb2d1954fa35af11636f4.camel@physik.fu-berlin.de>
 <CAMj1kXGTh531PL4sexOC2ERV=rAd=XBHc9fBdA0ZZq_6rVyPdA@mail.gmail.com>
 <d875f33881a025ad967fbbbe97db52c8504a4e52.camel@physik.fu-berlin.de>
 <CAMj1kXEy7d3WxP9ExR5puaVk0V9b7i9ezFY8QXBJEQnj-1PVEg@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.48.1 
MIME-Version: 1.0
X-Original-Sender: glaubitz@physik.fu-berlin.de
X-Originating-IP: 91.19.175.161
X-ZEDAT-Hint: PO
Received-SPF: pass client-ip=130.133.4.66;
 envelope-from=glaubitz@zedat.fu-berlin.de; helo=outpost1.zedat.fu-berlin.de
X-Spam_score_int: -41
X-Spam_score: -4.2
X-Spam_bar: ----
X-Spam_report: (-4.2 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_DNSWL_MED=-2.3,
 RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Fri, 12 May 2023 10:42:01 -0000

Hello Ard!

On Thu, 2023-05-11 at 16:29 +0200, Ard Biesheuvel wrote:
> > > Feel free to keep using it, but please stop demanding that our people
> > > keep wasting their time on it. If you want to support it in Debian,
> > > you can carry it as a downstream patch and shoulder the maintenance
> > > burden.
> >=20
> > Who is "our people"? Do you think that you are part of the community an=
d
> > I am not? I don't think this kind of hostility is justified. Neither yo=
u
> > nor I own this project.
> >=20
>=20
> Apologies - I had meant to type 'other people' not 'our people'. I
> rarely contribute to GRUB myself, so I wouldn't consider myself more a
> part of this community than anyone else.
>=20
> But my point remains: I have inferred from your response (and your
> involvement in similar discussions around the Linux kernel) that you
> would prefer Itanium support to be retained, right?

Not necessarily. I am generally not opposed to removing ia64 support, but i=
t
should happen in a coordinated form where downstreams and users are involve=
d.

Just dropping support from random projects without prior coordination seems
like the wrong approach to me. I would suggest posting your plans to the
distributions mailing list [1], Debian's ia64 mailing list [2], the Gentoo
developer mailing list [3], the Linux ia64 mailing list [4] and maybe the
NetBSD ia64 mailing list [5].

If you don't get any objections there, I am not going to object either. I j=
ust
want this to happen in an ordered manner.

> So could you explain who you think should carry the maintenance
> burden? IA64 will be the only EFI architecture in GRUB that does not
> boot via an EFI stub in Linux, and this deviation means that retaining
> support for it is going to take actual developer and maintainer
> bandwidth. GRUB gets very little of that as it is, which means that
> keeping IA64 support alive comes at the cost of worse support for
> other architectures and platforms. (The series that this patch is part
> of breaks the ia64 build, and i i struggle to see why i should care
> about that)
>=20
> Very few of those people have access to such systems to begin with
> (probably none), and the companies that manufactured them stopped
> supporting them in the open source years ago, so testing these changes
> is not straight-forward, making it unreasonable to demand this from
> contributors. Also, it is unclear to me why the needs of the few
> people that do still run such a system are not served by a build based
> on today's GRUB tree, and why ia64 support needs to be retained going
> forward.

Well, that's why I am suggesting to coordinate this properly and ask potent=
ial
users of the code whether they are okay with the removal.

Thanks,
Adrian

> [1] https://lists.freedesktop.org/mailman/listinfo/distributions
> [2] https://lists.debian.org/debian-ia64/
> [3] https://archives.gentoo.org/gentoo-dev/
> [4] https://marc.info/?l=3Dlinux-ia64&r=3D1&w=3D1
> [5] https://mail-index.netbsd.org/port-ia64/tindex.html

--=20
 .''`.  John Paul Adrian Glaubitz
: :' :  Debian Developer
`. `'   Physicist
  `-    GPG: 62FF 8A75 84E0 2956 9546  0006 7426 3B37 F5B5 F913

