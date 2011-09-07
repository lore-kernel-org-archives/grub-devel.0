Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1R176Z-00033H-6U
	for mharc-grub-devel@gnu.org; Tue, 06 Sep 2011 21:39:07 -0400
Received: from eggs.gnu.org ([140.186.70.92]:51941)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mario_limonciello@dell.com>) id 1R176W-00032h-Or
	for grub-devel@gnu.org; Tue, 06 Sep 2011 21:39:06 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <mario_limonciello@dell.com>) id 1R176U-0007Dd-TO
	for grub-devel@gnu.org; Tue, 06 Sep 2011 21:39:04 -0400
Received: from ausc60pc101.us.dell.com ([143.166.85.206]:14987)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mario_limonciello@dell.com>) id 1R176U-0007D6-L4
	for grub-devel@gnu.org; Tue, 06 Sep 2011 21:39:02 -0400
X-Loopcount0: from 10.9.160.253
Message-ID: <4E66CB26.5050900@dell.com>
Date: Tue, 06 Sep 2011 20:38:46 -0500
From: Mario Limonciello <mario_limonciello@dell.com>
Organization: Dell Inc.
User-Agent: Mozilla/5.0 (X11; Linux i686;
	rv:5.0) Gecko/20110627 Thunderbird/5.0
MIME-Version: 1.0
To: "grub-devel@gnu.org" <grub-devel@gnu.org>
Subject: Merge request: more-mingw32-support
X-Enigmail-Version: 1.2
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature";
	boundary="------------enig7976A1A443996AAD73F5EA39"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 143.166.85.206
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
X-List-Received-Date: Wed, 07 Sep 2011 01:39:06 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig7976A1A443996AAD73F5EA39
Content-Type: multipart/alternative;
 boundary="------------030805060005070405080709"

This is a multi-part message in MIME format.
--------------030805060005070405080709
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

Hello,

I've assembled a small collection of patches that get mingw support a lit=
tle bit futher along, particularly for grub-setup.  With these patches i'=
m able to build a MinGW target by:

# ./autogetn.sh
# CC=3Di586-mingw32msvc-gcc ./configure --host=3Di586-mingw32msvc
# make grub-setup.exe

The collection is at this URL :
https://code.launchpad.net/~superm1/grub/more-mingw32-support <https://co=
de.launchpad.net/%7Esuperm1/grub/more-mingw32-support>
And can be merged from lp:~superm1/grub/more-mingw32-support

Specifically here are links for the individual patches:
http://bazaar.launchpad.net/~superm1/grub/more-mingw32-support/revision/3=
423
http://bazaar.launchpad.net/~superm1/grub/more-mingw32-support/revision/3=
424
http://bazaar.launchpad.net/~superm1/grub/more-mingw32-support/revision/3=
425
http://bazaar.launchpad.net/~superm1/grub/more-mingw32-support/revision/3=
426
http://bazaar.launchpad.net/~superm1/grub/more-mingw32-support/revision/3=
427

If requested, i'll be happy to resend all of these as individual patches =
to the mailing list as well.

Thanks,

--=20
*Mario Limonciello*
Linux Engineer
*Dell*| OS Engineering

--------------030805060005070405080709
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<html>
  <head>

    <meta http-equiv=3D"content-type" content=3D"text/html; charset=3DISO=
-8859-1">
  </head>
  <body text=3D"#000000" bgcolor=3D"#FFFFFF">
    Hello,<br>
    <br>
    I've assembled a small collection of patches that get mingw support
    a little bit futher along, particularly for grub-setup.&nbsp; With th=
ese
    patches i'm able to build a MinGW target by:<br>
    <br>
    # ./autogetn.sh<br>
    # CC=3Di586-mingw32msvc-gcc ./configure --host=3Di586-mingw32msvc<br>=

    # make grub-setup.exe<br>
    <br>
    The collection is at this URL :<br>
    <a
      href=3D"https://code.launchpad.net/%7Esuperm1/grub/more-mingw32-sup=
port">https://code.launchpad.net/~superm1/grub/more-mingw32-support</a><b=
r>
    And can be merged from <span class=3D"Apple-style-span" style=3D"colo=
r:
      rgb(51, 51, 51); font-family: 'UbuntuBeta Regular', Ubuntu,
      'Bitstream Vera Sans', 'DejaVu Sans', Tahoma, sans-serif;
      font-size: 14px; font-style: normal; font-variant: normal;
      font-weight: normal; letter-spacing: normal; line-height: 18px;
      orphans: 2; text-align: left; text-indent: 0px; text-transform:
      none; white-space: normal; widows: 2; word-spacing: 0px;
      -webkit-text-decorations-in-effect: none;
      -webkit-text-size-adjust: auto; -webkit-text-stroke-width: 0px;
      background-color: rgb(255, 255, 255); ">lp:~superm1/grub/more-mingw=
32-support</span><br>
    <br>
    Specifically here are links for the individual patches:<br>
<a class=3D"moz-txt-link-freetext" href=3D"http://bazaar.launchpad.net/~s=
uperm1/grub/more-mingw32-support/revision/3423">http://bazaar.launchpad.n=
et/~superm1/grub/more-mingw32-support/revision/3423</a><br>
<a class=3D"moz-txt-link-freetext" href=3D"http://bazaar.launchpad.net/~s=
uperm1/grub/more-mingw32-support/revision/3424">http://bazaar.launchpad.n=
et/~superm1/grub/more-mingw32-support/revision/3424</a><br>
<a class=3D"moz-txt-link-freetext" href=3D"http://bazaar.launchpad.net/~s=
uperm1/grub/more-mingw32-support/revision/3425">http://bazaar.launchpad.n=
et/~superm1/grub/more-mingw32-support/revision/3425</a><br>
<a class=3D"moz-txt-link-freetext" href=3D"http://bazaar.launchpad.net/~s=
uperm1/grub/more-mingw32-support/revision/3426">http://bazaar.launchpad.n=
et/~superm1/grub/more-mingw32-support/revision/3426</a><br>
<a class=3D"moz-txt-link-freetext" href=3D"http://bazaar.launchpad.net/~s=
uperm1/grub/more-mingw32-support/revision/3427">http://bazaar.launchpad.n=
et/~superm1/grub/more-mingw32-support/revision/3427</a><br>
    <br>
    If requested, i'll be happy to resend all of these as individual
    patches to the mailing list as well.<br>
    <br>
    Thanks,<br>
    <br>
    <div class=3D"moz-signature">-- <br>
      <font face=3D"sans-serif"><b><span style=3D"font-size: 10pt;
            font-family: &quot;Trebuchet
            MS&quot;,&quot;sans-serif&quot;; color: rgb(68, 68, 68);"
            lang=3D"EN-US">Mario Limonciello</span></b><br>
      </font>
      <span style=3D"font-size: 8pt; font-family: &quot;Trebuchet
        MS&quot;,&quot;sans-serif&quot;; color: rgb(68, 68, 68);"
        lang=3D"EN-US">Linux Engineer<br>
      </span><b><span style=3D"font-size: 8pt; font-family:
          &quot;Trebuchet MS&quot;,&quot;sans-serif&quot;; color: rgb(0,
          133, 195);" lang=3D"EN-US">Dell</span></b><span
        style=3D"font-size: 8pt; font-family: &quot;Trebuchet
        MS&quot;,&quot;sans-serif&quot;; color: rgb(68, 68, 68);"
        lang=3D"EN-US"> | OS Engineering</span><br>
    </div>
  </body>
</html>

--------------030805060005070405080709--

--------------enig7976A1A443996AAD73F5EA39
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iEYEARECAAYFAk5myy8ACgkQ2CrZjkA73YuH5wCfVuZ00CBx8EuY5E3kC7/jTZS7
ZDoAoJ71bMaCX8xKbzKJCJ34wAFBGsSh
=/COu
-----END PGP SIGNATURE-----

--------------enig7976A1A443996AAD73F5EA39--

