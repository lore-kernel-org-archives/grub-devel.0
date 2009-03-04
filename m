Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LegmN-0005yT-IT
	for mharc-grub-devel@gnu.org; Tue, 03 Mar 2009 21:24:15 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LegmK-0005yI-Te
	for grub-devel@gnu.org; Tue, 03 Mar 2009 21:24:12 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LegmK-0005y4-35
	for grub-devel@gnu.org; Tue, 03 Mar 2009 21:24:12 -0500
Received: from [199.232.76.173] (port=44649 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LegmJ-0005y1-W5
	for grub-devel@gnu.org; Tue, 03 Mar 2009 21:24:12 -0500
Received: from barmail1.idig.net ([64.34.111.254]:34525)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <kevin@lacqui.com>) id 1LegmJ-0001HL-M4
	for grub-devel@gnu.org; Tue, 03 Mar 2009 21:24:11 -0500
Received: from nweb1.idig.net (nweb1.idig.net [216.187.70.70])
	by barmail1.idig.net (Spam Firewall) with ESMTP id CCD191F8845B
	for <grub-devel@gnu.org>; Tue,  3 Mar 2009 18:24:05 -0800 (PST)
Received: from nweb1.idig.net (nweb1.idig.net [216.187.70.70]) by
	barmail1.idig.net with ESMTP id 9wcvaPQwsUbDVVMh for
	<grub-devel@gnu.org>; Tue, 03 Mar 2009 18:24:05 -0800 (PST)
Received: from s0106001c109f79db.gv.shawcable.net ([24.108.102.77]
	helo=[192.168.1.101]) by nweb1.idig.net with esmtpa (Exim 4.69)
	(envelope-from <kevin@lacqui.com>) id 1LegmD-0001uX-98
	for grub-devel@gnu.org; Tue, 03 Mar 2009 18:24:05 -0800
Message-ID: <49ADE5FD.30607@lacqui.com>
Date: Tue, 03 Mar 2009 18:22:53 -0800
From: Kevin Lacquement <kevin@lacqui.com>
User-Agent: Thunderbird 2.0.0.19 (Windows/20081209)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <49AC31F1.6020806@lacqui.com> <87eixe4bfn.fsf@xs4all.nl>
In-Reply-To: <87eixe4bfn.fsf@xs4all.nl>
X-Enigmail-Version: 0.95.7
OpenPGP: id=5282A213
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature";
	boundary="------------enig9398F15BA757FE9614FB9685"
X-AntiAbuse: This header was added to track abuse,
	please include it with any abuse report
X-AntiAbuse: Primary Hostname - nweb1.idig.net
X-AntiAbuse: Original Domain - gnu.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - lacqui.com
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.4-2.6
Subject: Re: Menus and Functions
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
X-List-Received-Date: Wed, 04 Mar 2009 02:24:13 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig9398F15BA757FE9614FB9685
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

Marco Gerards wrote:
> Hi,
>=20
> Kevin Lacquement <kevin@lacqui.com> writes:

 [...]

>>
>> It seems to me that a menu entry is nothing more than a function that,=

>> instead of being referred to by a function name, is referred to by a
>> menu title.
>=20
> This was on purpose.  My idea was that menu entries can be generated
> in a macro like fashion.

OK, it just seemed odd to me, but that makes sense.  I was looking at
adding some of the missing shell features (like loops) and came across
that separation.

--=20
Sic non confunctus, non reficiat.


--------------enig9398F15BA757FE9614FB9685
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.9 (Cygwin)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org

iEYEARECAAYFAkmt5gEACgkQASQ0HFKCohN86QCfdnNvb1yIZ126SC8QsDB5PKmK
cdsAnjS/fbupZjMyNsCnQ2kWNPSdyGFC
=Z6m1
-----END PGP SIGNATURE-----

--------------enig9398F15BA757FE9614FB9685--


