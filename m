Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VogTE-00067r-MJ
	for mharc-grub-devel@gnu.org; Thu, 05 Dec 2013 16:28:28 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:32849)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkg@fifthhorseman.net>) id 1VogT7-00065f-9F
	for grub-devel@gnu.org; Thu, 05 Dec 2013 16:28:27 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkg@fifthhorseman.net>) id 1VogT1-0001VE-97
	for grub-devel@gnu.org; Thu, 05 Dec 2013 16:28:21 -0500
Received: from che.mayfirst.org ([209.234.253.108]:34722)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkg@fifthhorseman.net>) id 1VogT1-0001TH-51
	for grub-devel@gnu.org; Thu, 05 Dec 2013 16:28:15 -0500
Received: from [192.168.13.139] (lair.fifthhorseman.net [108.58.6.98])
	by che.mayfirst.org (Postfix) with ESMTPSA id DCA95F984
	for <grub-devel@gnu.org>; Thu,  5 Dec 2013 16:28:11 -0500 (EST)
Message-ID: <52A0EFE9.4010003@fifthhorseman.net>
Date: Thu, 05 Dec 2013 16:28:09 -0500
From: Daniel Kahn Gillmor <dkg@fifthhorseman.net>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:24.0) Gecko/20100101 Icedove/24.0
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Restrictive file permissions
References: <20131205181059.GA22848@riva.ucam.org>
	<CADtfRCVP_CKHVyCxMu8tTW6VyeTLeuP3euDARU+GPuf4i5vyBA@mail.gmail.com>
In-Reply-To: <CADtfRCVP_CKHVyCxMu8tTW6VyeTLeuP3euDARU+GPuf4i5vyBA@mail.gmail.com>
X-Enigmail-Version: 1.6
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="TGM2ahCfqpqB8bjeNPRAjdop3KnVikSl2"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 209.234.253.108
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
X-List-Received-Date: Thu, 05 Dec 2013 21:28:27 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--TGM2ahCfqpqB8bjeNPRAjdop3KnVikSl2
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 12/05/2013 04:20 PM, Jonathan McCune wrote:
> On Thu, Dec 5, 2013 at 10:10 AM, Colin Watson <cjwatson@ubuntu.com> wro=
te:
>
>> I think we should identify the call sites that really need restricted
>> permissions, explicitly lock them down, and open things back up for
>> everything else.
>=20
> I agree that this policy makes more sense.

fwiw, i agree with Jonathan and Colin that the default should be
readable, and that we should only lock down specific files when we know
that there is a need.

i've argued for locking down the initramfs when it contains secret key
material in http://bugs.debian.org/536195 so i'm aware that there are
legitimate read-sensitivity concerns for some bootloader-available data.
 I'm really glad that the issue is taken seriously by the GRUB team.  i
just don't think files should be unreadable by default, because i prefer
the ease of collaborative maintenance (as highlighted by Colin) and the
general principle of system transparency for users where it does not
present a security risk.

	--dkg


--TGM2ahCfqpqB8bjeNPRAjdop3KnVikSl2
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.15 (GNU/Linux)
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iQJ8BAEBCgBmBQJSoO/pXxSAAAAAAC4AKGlzc3Vlci1mcHJAbm90YXRpb25zLm9w
ZW5wZ3AuZmlmdGhob3JzZW1hbi5uZXRFQjk2OTEyODdBN0FEREUzNzU3RDkxMUVB
NTI0MDFCMTFCRkRGQTVDAAoJEKUkAbEb/fpc6uIQAIAHhI/pRSLiYaCGLuB+w/YF
nil3BymzzIABLLQHF+cAO6o7xQcFXh3TtyAz5gWcYCxRoKkIc3vz2KH3BEwCU9mk
md9iYSFSgOKN31zBwpOCzHqsE+Myrk3DT10LcWsx3bWVYwDss7mH330ystzH+xQi
bzwi4429Eq874PCIkKOLH271gqHYRlo6WI/yt1SkAezUxFDFAq+DqhT/aMpVxlYH
TJS40lUpG3UIDTu7oOqN5VePkri6+TET91Eghvc85SSGjEN/aJtOtJgD7UsNC9AI
RY5oWhR2snXfWVpND3dcHpeLkiYNWTdLMyj8VQatokeeH/y3XYjgYvD/NUd4HDRY
cMmoB8x8aURygF4JOm7pUmW1RhvC9AENI9oGnZIMtk9UOKoiMwbGqRUBQcuvYQpC
YzS8rhQiEwtkj749jIWk1XcTVPsW/tKRVw+bqPjrOuuEbEBE1X/ftM4ZpHhEGsRU
gvQ1hABaP76aJcespJrtkSRdg5hFyKTfg1CZkPxXgkzGMdk6UWlEK86s+lktPJfG
5KnlmzJMx2wkUORMVn3Fs95rE2qjeEdQotvGuPLvvTKKSlYJXOEyybgvFfF/W7Ps
hk1vlXFJU6qYLDQNsJKYow42HW4yvewHzAd2bL9HLY7WaJA/WnMesUEfiMjcHC/z
iBW5oH7iIQyuJZH6vxJE
=24oR
-----END PGP SIGNATURE-----

--TGM2ahCfqpqB8bjeNPRAjdop3KnVikSl2--

