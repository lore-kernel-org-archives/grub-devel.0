Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1p8B6m-0004Mo-HW
	for mharc-grub-devel@gnu.org; Wed, 21 Dec 2022 21:14:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <benh@kernel.crashing.org>)
 id 1p8B6l-0004MD-27
 for grub-devel@gnu.org; Wed, 21 Dec 2022 21:14:55 -0500
Received: from gate.crashing.org ([63.228.1.57])
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <benh@kernel.crashing.org>) id 1p8B6j-0006Df-Jf
 for grub-devel@gnu.org; Wed, 21 Dec 2022 21:14:54 -0500
Received: from [IPv6:::1] (localhost.localdomain [127.0.0.1])
 by gate.crashing.org (8.14.1/8.14.1) with ESMTP id 2BM2Dpnm015334;
 Wed, 21 Dec 2022 20:13:52 -0600
Message-ID: <c18e6dd8585af5b8c3a3b0b70c8149b0874bc999.camel@kernel.crashing.org>
Subject: Re: [PATCH 7/7] serial: Add ability to specify MMIO ports via 'serial'
From: Benjamin Herrenschmidt <benh@kernel.crashing.org>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org
Date: Thu, 22 Dec 2022 13:13:51 +1100
In-Reply-To: <20221221141118.l2jh4i4pd73texdc@tomti.i.net-space.pl>
References: <20221201230526.881378-1-benh@kernel.crashing.org>
 <20221201230526.881378-8-benh@kernel.crashing.org>
 <20221221141118.l2jh4i4pd73texdc@tomti.i.net-space.pl>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.44.4-0ubuntu1 
MIME-Version: 1.0
Received-SPF: pass client-ip=63.228.1.57;
 envelope-from=benh@kernel.crashing.org; helo=gate.crashing.org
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
X-List-Received-Date: Thu, 22 Dec 2022 02:14:55 -0000

On Wed, 2022-12-21 at 15:11 +0100, Daniel Kiper wrote:
> > +=C2=A0 if (!port && grub_memcmp (name, "mmio,", sizeof ("mmio,") - 1) =
=3D=3D 0
>=20
> I think grub_strncmp() in string context would be more appropriate.
> Please replace grub_memcmp() with grub_strncmp() where possible.

Same comment as patch 3, this is a pre-existing construct (look a few
lines above in the original code:

  if (!port && grub_memcmp (name, "port", sizeof ("port") - 1) =3D=3D 0
      && grub_isxdigit (name [sizeof ("port") - 1]))
    {

I'll fix them all in the respun patch.

> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 && grub_isxdigit (name [sizeof ("mmio,"=
) - 1]))
> > +=C2=A0=C2=A0=C2=A0 {
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 const char *p1, *p =3D &name[sizeof ("m=
mio,") - 1];
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 grub_addr_t addr =3D grub_strtoul (p, &=
p1, 16);
>=20
> You blindly assume grub_strtoul() will not fail. It is not true.
> Please take a look at commit ac8a37dda (net/http: Allow use of
> non-standard TCP/IP ports) how properly detect grub_strtoul() failures.

Indeed, that's not great, I'll fix.

> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 unsigned int acc_size =3D 1;
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 unsigned int nlen =3D p1 - p;
>=20
> Please add empty line here.
>=20
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 if (p1[0] =3D=3D '.')
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 switch(p1[1])
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 {
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 case 'w':
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 acc=
_size =3D 2;
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 bre=
ak;
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 case 'l':
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 acc=
_size =3D 3;
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 bre=
ak;
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 case 'q':
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 acc=
_size =3D 4;
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 bre=
ak;
>=20
> Does not compiler complain there is no default here? I think I saw such
> warnings somewhere when it is missing.

I'm pretty sure it didn't but it might depend on a specific gcc=20
version, I'll fix.

Cheers,
Ben.

