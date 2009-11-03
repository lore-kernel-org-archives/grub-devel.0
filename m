Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N5KKT-000896-Vb
	for mharc-grub-devel@gnu.org; Tue, 03 Nov 2009 09:25:50 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N5KKT-00088I-6D
	for grub-devel@gnu.org; Tue, 03 Nov 2009 09:25:49 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N5KKO-000839-H4
	for grub-devel@gnu.org; Tue, 03 Nov 2009 09:25:48 -0500
Received: from [199.232.76.173] (port=48557 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N5KKO-00082x-8z
	for grub-devel@gnu.org; Tue, 03 Nov 2009 09:25:44 -0500
Received: from moutng.kundenserver.de ([212.227.17.8]:59794)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1N5KKN-00087y-LT
	for grub-devel@gnu.org; Tue, 03 Nov 2009 09:25:44 -0500
Received: from [85.180.23.194] (e180023194.adsl.alicedsl.de [85.180.23.194])
	by mrelayeu.kundenserver.de (node=mrbap0) with ESMTP (Nemesis)
	id 0M835V-1MAasZ2Yt7-00wAs6; Tue, 03 Nov 2009 15:25:42 +0100
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <20091103140117.GN4721@const.bordeaux.inria.fr>
References: <20091102193605.GN4515@const.famille.thibault.fr>
	<20091102210200.GA12763@thorin> <4AF031C9.3030700@zetam.org>
	<20091103140117.GN4721@const.bordeaux.inria.fr>
Content-Type: text/plain; charset="UTF-8"
Date: Tue, 03 Nov 2009 15:25:41 +0100
Message-ID: <1257258341.3366.4.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.28.1 
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V01U2FsdGVkX1+b/quYZYF5qZIj2R2xrKaktJmvV6s2uwxywKr
	9j/WNb7qYcBSZGvT6pXucaacQxCqtzyiM9xu0daplhDwmSNUof
	YtpFbv+hzTCBJHSUUAI22Sqq+7vkKxn
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH,HURD] Fix GNU/Hurd menu entry generation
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
X-List-Received-Date: Tue, 03 Nov 2009 14:25:49 -0000

Am Dienstag, den 03.11.2009, 15:01 +0100 schrieb Samuel Thibault:
> Yves Blusseau, le Tue 03 Nov 2009 14:36:09 +0100, a =C3=A9crit :
> > is it normal that hurd entry match ANY OS because you left the wildcard=
=20
> > in the hurd case:
>=20
> Ugh, no, I was misguided by the hurd tag indeed, here is a patch.
>=20
> Samuel

Commited.

--=20
Felix Zielcke
Proud Debian Maintainer and GNU GRUB developer



