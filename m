Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LO7cg-0000NT-3B
	for mharc-grub-devel@gnu.org; Sat, 17 Jan 2009 04:37:46 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LO7ce-0000NK-Ky
	for grub-devel@gnu.org; Sat, 17 Jan 2009 04:37:44 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LO7cd-0000N8-1M
	for grub-devel@gnu.org; Sat, 17 Jan 2009 04:37:44 -0500
Received: from [199.232.76.173] (port=54183 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LO7cc-0000N5-U6
	for grub-devel@gnu.org; Sat, 17 Jan 2009 04:37:42 -0500
Received: from moutng.kundenserver.de ([212.227.126.186]:55831)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1LO7cc-0007Ev-Dr
	for grub-devel@gnu.org; Sat, 17 Jan 2009 04:37:42 -0500
Received: from [85.180.5.45] (e180005045.adsl.alicedsl.de [85.180.5.45])
	by mrelayeu.kundenserver.de (node=mrelayeu8) with ESMTP (Nemesis)
	id 0ML31I-1LO7cQ36V1-00038U; Sat, 17 Jan 2009 10:37:31 +0100
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <4970A895.3030307@nic.fi>
References: <1232097989.3372.0.camel@fz.local>  <4970A895.3030307@nic.fi>
Content-Type: text/plain; charset=utf-8
Date: Sat, 17 Jan 2009 10:37:29 +0100
Message-Id: <1232185049.3367.0.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.3.1 
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V01U2FsdGVkX1/h/LWpRVWkWt1Jaqw2dHH9EYVALNaIZS0sxVA
	RCvHETrq4apxxVMREbSTcwDoQTUL7JNncYM2uKEfp/MEcz636y
	HoLJdGLPv2qWdq03v+f9FmdFB1vtiYh
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] use grub-mkfont to create ascii.pf2 and unicode.pf2 if
	it's avaible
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
X-List-Received-Date: Sat, 17 Jan 2009 09:37:44 -0000

Am Freitag, den 16.01.2009, 17:32 +0200 schrieb Vesa J=C3=A4=C3=A4skel=C3=
=A4inen:
> Felix Zielcke wrote:
> > Here's a little patch for Makefile.in to use the new grub-mkfont to
> > create the font files.
> > Is it okay or is there a better way to do this?
>=20
> Please remove the java code & toolchain with the same change.

Ok commited.

--=20
Felix Zielcke



