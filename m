Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NN3qb-0005MK-67
	for mharc-grub-devel@gnu.org; Tue, 22 Dec 2009 07:28:17 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NN3qZ-0005Lp-Pj
	for grub-devel@gnu.org; Tue, 22 Dec 2009 07:28:15 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NN3qV-0005I0-13
	for grub-devel@gnu.org; Tue, 22 Dec 2009 07:28:15 -0500
Received: from [199.232.76.173] (port=38578 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NN3qU-0005Hr-UB
	for grub-devel@gnu.org; Tue, 22 Dec 2009 07:28:10 -0500
Received: from moutng.kundenserver.de ([212.227.126.171]:50419)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1NN3qU-00056E-BZ
	for grub-devel@gnu.org; Tue, 22 Dec 2009 07:28:10 -0500
Received: from [85.180.4.14] (e180004014.adsl.alicedsl.de [85.180.4.14])
	by mrelayeu.kundenserver.de (node=mreu2) with ESMTP (Nemesis)
	id 0MCuUJ-1NF36O4AXT-009gOG; Tue, 22 Dec 2009 13:28:04 +0100
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <20091222132535.4430f761@Prem6s>
References: <20091222132535.4430f761@Prem6s>
Content-Type: text/plain; charset="UTF-8"
Date: Tue, 22 Dec 2009 13:28:02 +0100
Message-ID: <1261484882.3131.35.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.29.3.2 
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V01U2FsdGVkX1+nX5VwH18o6Zx9ADf7sKxmOCy2TmBEhZ//vne
	tFY41B1zSi1a2EISDLoFegWNZb/xLaheMsbeRrVRoIuFHSkv0B
	GkH5Q6vjBxDpqNRQtc4SA==
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: how 'default=saved' should work ?
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 22 Dec 2009 12:28:16 -0000

Am Dienstag, den 22.12.2009, 13:25 +0100 schrieb Fr=C3=A9d=C3=A9ric Boiteux=
:
> 	Hello,
>=20
>   I've recently updated my grub-legacy bootloader to Grub2 (using
>   latest grub-pc from Debian Sid), and I can't have the
> 'default=3Dsaved'
>   option working with Grub2 :-(

It's only in the experimental branch avaible, which is in Debian
experimental.
We only do trunk uploads to sid.

>   I've put following definition in /etc/default/grub :
>=20
> GRUB_DEFAULT=3Dsaved
>=20

That change would be enough then to enable it.

--=20
Felix Zielcke
Proud Debian Maintainer and GNU GRUB developer



