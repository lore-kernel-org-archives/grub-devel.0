Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VoauR-0005bg-Fa
	for mharc-grub-devel@gnu.org; Thu, 05 Dec 2013 10:32:11 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:59055)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VoauL-0005Z3-AW
	for grub-devel@gnu.org; Thu, 05 Dec 2013 10:32:10 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VoauG-0001K9-ND
	for grub-devel@gnu.org; Thu, 05 Dec 2013 10:32:05 -0500
Received: from mail-wg0-x22e.google.com ([2a00:1450:400c:c00::22e]:35916)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VoauG-0001Jz-Fo
	for grub-devel@gnu.org; Thu, 05 Dec 2013 10:32:00 -0500
Received: by mail-wg0-f46.google.com with SMTP id m15so16416458wgh.1
	for <grub-devel@gnu.org>; Thu, 05 Dec 2013 07:31:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=O4dsnMJhVarh03dtdkxDN1RjipsRK/LXTSh9ZfUd+yY=;
	b=mXv0WLNIenJKEB1rHy0VWr28t3ndTfc3iQNMMnVDh6T73ner2T/fOuaH/0zpZ54jnA
	M/s1SJPOQ0VPvoLQY3g+g/DwPcu5/9lrI+fTepa386H8d9FEAMFLJXbZQGJuV/4wUj29
	9u7YFwC4LSAQjocGGaLVVv+R+MCaR1h3UyAGckOTxMQBXFFp5Y/flfo+nhBmDUSG7ykC
	Di70zezD0WWrCLjl4kWGv3HUPnBS9tZCsStC+sHi48utW4NBaG8qP62wTWee2v6SObRX
	+c/YKPYocRuLOjRTugo98Q2RuRvOBRj/+WJOYGv+ky/pq9IweQBDtuupFS/GjXLylJ+W
	YHgA==
X-Received: by 10.180.13.142 with SMTP id h14mr12694628wic.3.1386257519635;
	Thu, 05 Dec 2013 07:31:59 -0800 (PST)
Received: from [10.2.56.203] (public-docking-pat-hg-mapped-0039.ethz.ch.
	[195.176.110.104])
	by mx.google.com with ESMTPSA id g16sm7279899wiw.6.2013.12.05.07.31.57
	for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Thu, 05 Dec 2013 07:31:57 -0800 (PST)
Message-ID: <52A09C6B.9020701@gmail.com>
Date: Thu, 05 Dec 2013 16:31:55 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20131005 Icedove/17.0.9
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] Replace print statement with sys.stdout.write for python3
	compatibility
References: <CAJ0EP40i=3V=vLwa8gA0vbCSM+Hsaz-C7jaq7LnQRzqsJJFSNw@mail.gmail.com>
	<20131204101202.GB3709@riva.ucam.org>
	<CAJ0EP43H9p76d4P6UZ02RY87qmJVMLmoeJBALVdj4byEiegBHA@mail.gmail.com>
In-Reply-To: <CAJ0EP43H9p76d4P6UZ02RY87qmJVMLmoeJBALVdj4byEiegBHA@mail.gmail.com>
X-Enigmail-Version: 1.5.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="----enig2IJLEERAAIAXBPOMTVOUV"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c00::22e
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
X-List-Received-Date: Thu, 05 Dec 2013 15:32:10 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
------enig2IJLEERAAIAXBPOMTVOUV
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 04.12.2013 16:28, Mike Gilbert wrote:
> On Wed, Dec 4, 2013 at 5:12 AM, Colin Watson <cjwatson@ubuntu.com> wrot=
e:
>> On Tue, Dec 03, 2013 at 08:14:09PM -0500, Mike Gilbert wrote:
>>> Gmail likes to mangle patches, so I'm attaching it.
>>
>> Could we please use the clearer bilingual form of "from __future__
>> import print_function" at the top followed by print(s, end=3D"")?  Thi=
s
>> does require bumping our minimum required Python version to 2.6; but
>> that was released five years ago, so I would have thought that would b=
e
>> an acceptable requirement by now.
>>
>=20
> That's fine by me. I have attached a patch for that.
>=20
If Colin is ok with this patch then so am I.
>=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>=20



------enig2IJLEERAAIAXBPOMTVOUV
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.15 (GNU/Linux)
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlKgnGwACgkQmBXlbbo5nOvwpQD/U5yTRCL/Hyrz6A0joVmCSqym
r3RoFpgKmzwku2rMtoIA/iFCh26m7aOjbHdaAW82TkKf4hPv0nA9QTJrNsDr2Y7N
=6k2v
-----END PGP SIGNATURE-----

------enig2IJLEERAAIAXBPOMTVOUV--

