Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N52EW-0005Tl-HI
	for mharc-grub-devel@gnu.org; Mon, 02 Nov 2009 14:06:28 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N52EU-0005Si-Vn
	for grub-devel@gnu.org; Mon, 02 Nov 2009 14:06:27 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N52EQ-0005P7-7q
	for grub-devel@gnu.org; Mon, 02 Nov 2009 14:06:26 -0500
Received: from [199.232.76.173] (port=57448 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N52EP-0005Oz-Vs
	for grub-devel@gnu.org; Mon, 02 Nov 2009 14:06:22 -0500
Received: from moutng.kundenserver.de ([212.227.17.10]:53576)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1N52EP-0004GE-8w
	for grub-devel@gnu.org; Mon, 02 Nov 2009 14:06:21 -0500
Received: from [85.180.16.139] (e180016139.adsl.alicedsl.de [85.180.16.139])
	by mrelayeu.kundenserver.de (node=mrbap2) with ESMTP (Nemesis)
	id 0MDEgG-1MxIzQ19LA-00GkqO; Mon, 02 Nov 2009 20:06:20 +0100
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <20091102185336.GG4515@const.famille.thibault.fr>
References: <20091102173329.GZ5001@const.bordeaux.inria.fr>
	<20091102185043.GJ28534@riva.ucam.org>
	<20091102185336.GG4515@const.famille.thibault.fr>
Content-Type: text/plain; charset="UTF-8"
Date: Mon, 02 Nov 2009 20:06:19 +0100
Message-ID: <1257188779.3299.2.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.28.1 
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V01U2FsdGVkX1/H/ygKXRP9/lKRr71qU6P5WS7KaHVzeWCGghi
	dqKhIZiOF60jcGtleqyNXzc7rF8rnQQURo8TcR3aHZbOqaorEr
	eT6Kv/6pzakDarOOMq4Fxm9vFuHC1Dg
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH,HURD] Fix root device passing
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 02 Nov 2009 19:06:27 -0000

Am Montag, den 02.11.2009, 19:53 +0100 schrieb Samuel Thibault:
> Colin Watson, le Mon 02 Nov 2009 18:50:43 +0000, a =C3=A9crit :
> > 'multiboot ${kernel} root=3Ddevice:${GRUB_DEVICE#/dev/}' would be simpl=
er
> > and quicker.
>=20
> And will not work on some systems.
>=20
> Samuel

Why ones?
I just looked in POSIX.1-2008 and it defines it.
Both bash and dash supports it.
Note that 10_hurd only gets installed if the host kernel is HURD.
Is there any HURD based distribution avaible besides Debian?


--=20
Felix Zielcke
Proud Debian Maintainer and GNU GRUB developer



