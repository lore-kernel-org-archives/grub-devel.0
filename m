Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Qljwi-0005bh-Mc
	for mharc-grub-devel@gnu.org; Tue, 26 Jul 2011 11:53:24 -0400
Received: from eggs.gnu.org ([140.186.70.92]:42800)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dvdkhlng@gmx.de>) id 1Qljwb-0005Y3-JE
	for grub-devel@gnu.org; Tue, 26 Jul 2011 11:53:21 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dvdkhlng@gmx.de>) id 1QljwW-0004X9-J5
	for grub-devel@gnu.org; Tue, 26 Jul 2011 11:53:17 -0400
Received: from mailout-de.gmx.net ([213.165.64.23]:37831)
	by eggs.gnu.org with smtp (Exim 4.71)
	(envelope-from <dvdkhlng@gmx.de>) id 1QljwW-0004X5-3R
	for grub-devel@gnu.org; Tue, 26 Jul 2011 11:53:12 -0400
Received: (qmail invoked by alias); 26 Jul 2011 15:53:10 -0000
Received: from g225040052.adsl.alicedsl.de (EHLO snail.gmx.de) [92.225.40.52]
	by mail.gmx.net (mp047) with SMTP; 26 Jul 2011 17:53:10 +0200
X-Authenticated: #4121607
X-Provags-ID: V01U2FsdGVkX18Zh8xvfXwZJ7kfRYGcqq/h/jJRgISwuCxBpn2hBh
	Z62MzE7yLgxrXG
From: David Kuehling <dvdkhlng@gmx.de>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Loongson 2E boot failure
References: <20110726131229.GA30427@riva.dynamic.greenend.org.uk>
	<20110726152502.GA3028@riva.dynamic.greenend.org.uk>
Date: Tue, 26 Jul 2011 17:53:04 +0200
In-Reply-To: <20110726152502.GA3028@riva.dynamic.greenend.org.uk> (Colin
	Watson's message of "Tue, 26 Jul 2011 16:25:16 +0100")
Message-ID: <87ei1davj3.fsf@snail.Pool>
User-Agent: Gnus/5.13 (Gnus v5.13) Emacs/23.2 (gnu/linux)
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="=-=-=";
	micalg=pgp-sha1; protocol="application/pgp-signature"
X-Y-GMX-Trusted: 0
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 213.165.64.23
Cc: Andreas Barth <aba@debian.org>
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 26 Jul 2011 15:53:21 -0000

--=-=-=
Content-Transfer-Encoding: quoted-printable

>>>>> "Colin" =3D=3D Colin Watson <cjwatson@ubuntu.com> writes:

> On Tue, Jul 26, 2011 at 02:12:30PM +0100, Colin Watson wrote:
[..]
> Given the lack of output, we've been narrowing down the problem by
> inserting infinite loops at strategic points and testing whether we
> get back to a PMON prompt or not.  So far it looks as though the
> failure is somewhere in grub_font_init.

I'm not too knowledgeable about grub, but have been messing around with
font configuration myself yesterday.  Just an idea: AFAICS
'grub-mkconfig' (i.e. 'update-grub') will set grub.cfg to load fonts
From=20/usr/{local/,}/share, not /boot, which failed in my case, and may
be causing trouble for you.  What happens if you put your fonts to /boot
and update grub.cfg accordingly?

I.e. add to (/usr/local)/etc/default/grub the line

GRUB_FONT=3D/boot/grub/fonts/euro.pf2

and run update-grub,=20

David
=2D-=20
GnuPG public key: http://dvdkhlng.users.sourceforge.net/dk.gpg
Fingerprint: B17A DC95 D293 657B 4205 D016 7DEF 5323 C174 7D40

--=-=-=
Content-Type: application/pgp-signature

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)

iD8DBQFOLuLhfe9TI8F0fUARAsgYAJ414x0cv0IzBKMrFjg4GMVfQPqQLACgmPzq
d2xJz3lGycwnfD67NZI4+ps=
=V/L9
-----END PGP SIGNATURE-----
--=-=-=--

