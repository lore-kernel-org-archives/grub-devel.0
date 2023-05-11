Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1px6RW-00022Z-22
	for mharc-grub-devel@gnu.org; Thu, 11 May 2023 09:34:50 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1px6RS-00020F-Vb
 for grub-devel@gnu.org; Thu, 11 May 2023 09:34:46 -0400
Received: from outpost1.zedat.fu-berlin.de ([130.133.4.66])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1px6RQ-0004si-Ti
 for grub-devel@gnu.org; Thu, 11 May 2023 09:34:46 -0400
Received: from inpost2.zedat.fu-berlin.de ([130.133.4.69])
 by outpost.zedat.fu-berlin.de (Exim 4.95) with esmtps (TLS1.3)
 tls TLS_AES_256_GCM_SHA384
 (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1px6RH-003k27-5d; Thu, 11 May 2023 15:34:35 +0200
Received: from p5b13addc.dip0.t-ipconnect.de ([91.19.173.220]
 helo=[192.168.178.81]) by inpost2.zedat.fu-berlin.de (Exim 4.95)
 with esmtpsa (TLS1.3) tls TLS_AES_256_GCM_SHA384
 (envelope-from <glaubitz@physik.fu-berlin.de>)
 id 1px6RG-000oiL-V0; Thu, 11 May 2023 15:34:35 +0200
Message-ID: <d875f33881a025ad967fbbbe97db52c8504a4e52.camel@physik.fu-berlin.de>
Subject: Re: [PATCH v2 1/6] ia64: Remove support
From: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
To: Ard Biesheuvel <ardb@kernel.org>
Cc: dkiper@net-space.pl, The development of GNU GRUB <grub-devel@gnu.org>
Date: Thu, 11 May 2023 15:34:34 +0200
In-Reply-To: <CAMj1kXGTh531PL4sexOC2ERV=rAd=XBHc9fBdA0ZZq_6rVyPdA@mail.gmail.com>
References: <20230511120640.3518732-1-ardb@kernel.org>
 <20230511120640.3518732-2-ardb@kernel.org>
 <8b8ef9b94cb8ce54e24bb2d1954fa35af11636f4.camel@physik.fu-berlin.de>
 <CAMj1kXGTh531PL4sexOC2ERV=rAd=XBHc9fBdA0ZZq_6rVyPdA@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.48.1 
MIME-Version: 1.0
X-Original-Sender: glaubitz@physik.fu-berlin.de
X-Originating-IP: 91.19.173.220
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
X-List-Received-Date: Thu, 11 May 2023 13:34:47 -0000

On Thu, 2023-05-11 at 14:17 +0200, Ard Biesheuvel wrote:
> On Thu, 11 May 2023 at 14:14, John Paul Adrian Glaubitz
> <glaubitz@physik.fu-berlin.de> wrote:
> >=20
> > On Thu, 2023-05-11 at 14:06 +0200, Ard Biesheuvel wrote:
> > > Itanium IA-64 support is obsolete, and implements its own flavor of E=
FI
> > > boot that deviates from other architectures. Given that IA64 is unuse=
d
> > > and unmaintained, it makes no sense to pretend that the EFI changes w=
e
> > > are making are tested or supported on IA64, so let's just get rid of =
it.
> >=20
> > But I just recently tested GRUB from git on IA64 and it worked without
> > any problems. We're using GRUB to boot Debian on IA64.
> >=20
>=20
> IA-64 is a dead platform, and a waste of electricity.

I was just making a statement regarding the testability of the code. That's=
 all.

> Feel free to keep using it, but please stop demanding that our people
> keep wasting their time on it. If you want to support it in Debian,
> you can carry it as a downstream patch and shoulder the maintenance
> burden.

Who is "our people"? Do you think that you are part of the community and
I am not? I don't think this kind of hostility is justified. Neither you
nor I own this project.

Adrian

--=20
 .''`.  John Paul Adrian Glaubitz
: :' :  Debian Developer
`. `'   Physicist
  `-    GPG: 62FF 8A75 84E0 2956 9546  0006 7426 3B37 F5B5 F913

