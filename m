Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MXF1R-0004rT-5x
	for mharc-grub-devel@gnu.org; Sat, 01 Aug 2009 09:53:17 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MXF1P-0004rA-3g
	for grub-devel@gnu.org; Sat, 01 Aug 2009 09:53:15 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MXF1K-0004og-KK
	for grub-devel@gnu.org; Sat, 01 Aug 2009 09:53:14 -0400
Received: from [199.232.76.173] (port=41754 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MXF1K-0004od-IE
	for grub-devel@gnu.org; Sat, 01 Aug 2009 09:53:10 -0400
Received: from moutng.kundenserver.de ([212.227.17.9]:50429)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1MXF1J-0005Me-VF
	for grub-devel@gnu.org; Sat, 01 Aug 2009 09:53:10 -0400
Received: from [85.180.33.46] (e180033046.adsl.alicedsl.de [85.180.33.46])
	by mrelayeu.kundenserver.de (node=mrbap2) with ESMTP (Nemesis)
	id 0MKt72-1MXF1H49K9-000pD3; Sat, 01 Aug 2009 15:53:08 +0200
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <E1MXBTM-0006oH-VA@fencepost.gnu.org>
References: <1244283931.3418.7.camel@fz.local> <1244339587.18630.8.camel@mj>
	<1244667896.8525.17.camel@fz.local> <20090728181920.GM32726@thorin>
	<1248815351.3682.0.camel@fz.local> <20090731153952.GA14675@thorin>
	<1249055101.3635.4.camel@fz.local>
	<E1MXBTM-0006oH-VA@fencepost.gnu.org>
Content-Type: text/plain; charset="UTF-8"
Date: Sat, 01 Aug 2009 15:54:03 +0200
Message-Id: <1249134843.3651.6.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.27.4 
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V01U2FsdGVkX1/5phDLz8vXNyDZmLHGK5vgQb4VdsLMtNVHtPx
	W6tjdjENnUv5qCv2Wy/xNUf+1xSn1H1UIU+z/vpiTGfSRy+QLY
	gzcJRmVQ5QzS7kZH6DQcUYLnwiP9HFm
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: 2273 lines in 170 files consists of only space and tabulators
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
X-List-Received-Date: Sat, 01 Aug 2009 13:53:15 -0000

Am Samstag, den 01.08.2009, 06:05 -0400 schrieb Alfred M. Szmidt:
> Uhm I thought this wasn't needed because the actual code didn't
>    change.  But okay GCS talks about all changes made to source files
>    so you're probable right.
>=20
> Usually, such changes do not need to be mentioned in the ChangeLog,
> since they do not change the behaviour of anything.  The same goes for
> any formating changes, and comment fixes.
>=20

Pavel once told me about 6.8.3 in GCS which says:

When you change just comments or doc strings, it is enough to write an
entry for the file, without mentioning the functions. Just =E2=80=9CDoc fix=
es=E2=80=9D
is enough for the change log

So at least comment changes should be documented.

--=20
Felix Zielcke
Proud Debian Maintainer



