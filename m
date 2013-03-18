Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UHhtN-0001Xc-NC
	for mharc-grub-devel@gnu.org; Mon, 18 Mar 2013 17:46:53 -0400
Received: from eggs.gnu.org ([208.118.235.92]:33022)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1UHhtJ-0001X0-Ie
	for grub-devel@gnu.org; Mon, 18 Mar 2013 17:46:51 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1UHhtI-00050o-DD
	for grub-devel@gnu.org; Mon, 18 Mar 2013 17:46:49 -0400
Received: from mail-ea0-x234.google.com ([2a00:1450:4013:c01::234]:63792)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1UHhtI-00050g-6O
	for grub-devel@gnu.org; Mon, 18 Mar 2013 17:46:48 -0400
Received: by mail-ea0-f180.google.com with SMTP id j14so2569434eak.25
	for <grub-devel@gnu.org>; Mon, 18 Mar 2013 14:46:47 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=x-received:message-id:date:from:user-agent:mime-version:to:subject
	:references:in-reply-to:x-enigmail-version:content-type;
	bh=mXgVZuGVFOplrPXf3Peur7gQxMmaZwxQef+oNdH/gC8=;
	b=DC1OBq62lF4McDBtd5tWEpJBQIcIClm8JfTyUuqOm+Ymnc14BLQ4qap19lOwbhUxEB
	q6SGtASoAtyOQRVOk0Wlw4mw4fgdO/V5jzZ3uhTdc2dkzuT5HJJR+JjlwcwpS5m3QWJa
	Kbmvytud6T5BDofayrPFiJAbM0fWJT3BD00m4asRi20be/+BcolaREvojFT6Cx9yLjJ2
	C/dQrNV9yaR46tT17i87vlOCAfgPb7XU2vOaX3xo3XHsuvFxHB8tuG6rlsvMRcpVaQNM
	hgCYY4X8cQUieLhJE6AkhZL9V1oAdT1KJGdwROvSIgqglUslCWlR/t1b1Tpt5QZu/YNR
	VvlQ==
X-Received: by 10.14.182.137 with SMTP id o9mr53040089eem.13.1363643207355;
	Mon, 18 Mar 2013 14:46:47 -0700 (PDT)
Received: from debian.x201.phnet ([217.193.148.98])
	by mx.google.com with ESMTPS id m46sm29610153eeo.16.2013.03.18.14.46.46
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Mon, 18 Mar 2013 14:46:46 -0700 (PDT)
Message-ID: <51478B44.6080208@gmail.com>
Date: Mon, 18 Mar 2013 22:46:44 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0.12) Gecko/20130116 Icedove/10.0.12
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: USB3 3TB HDD boot
References: <20130304191935.GF20462@csclub.uwaterloo.ca>
	<5134F71F.1040300@gmail.com>
	<20130304194307.GJ20462@csclub.uwaterloo.ca>
	<DA9F8AC9-ACE8-4028-A3C6-A699F0402B7E@colorremedies.com>
	<51359D36.1040105@gmail.com>
	<4C3F5BBE-86BD-488F-A5FE-9D834B428189@colorremedies.com>
	<20130315063812.4b84a40f@opensuse.site>
	<F2178D57-BC75-441E-A02C-7CF32A94C0FB@colorremedies.com>
	<20130315145129.GA1271@csclub.uwaterloo.ca>
	<318BCF38-E9A6-4AE3-907B-21F22CC00A4B@colorremedies.com>
	<20130315175343.GB1271@csclub.uwaterloo.ca>
	<2A9C3A6A-24A5-4E5E-B775-7A690447A875@colorremedies.com>
	<CAN+r_444KSB_dZeSd6cRjxqpfeuUWdMaTut=z0obtzBra0rTeQ@mail.gmail.com>
	<7F055B80-FE9D-4094-8415-C033C7D8778B@colorremedies.com>
	<51476E07.5030000@gmail.com>
	<451E244C-31FC-4919-B0C3-F26147DECFF1@colorremedies.com>
In-Reply-To: <451E244C-31FC-4919-B0C3-F26147DECFF1@colorremedies.com>
X-Enigmail-Version: 1.4.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigF0615E281E8421B68BDD853D"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c01::234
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
X-List-Received-Date: Mon, 18 Mar 2013 21:46:52 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigF0615E281E8421B68BDD853D
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 18.03.2013 22:05, Chris Murphy wrote:

>=20
> On Mar 18, 2013, at 1:41 PM, Vladimir '=CF=86-coder/phcoder' Serbinenko=
 <phcoder@gmail.com> wrote:
>=20
>> On 18.03.2013 19:56, Chris Murphy wrote:
>>
>>>
>>> On Mar 18, 2013, at 12:34 PM, Bob Lemar <forega17@gmail.com> wrote:
>>>
>>>> Guys, forget about 4K sectors. The problem is starting USB attached =
drive.
>>>
>>> Other USB drives aren't causing the reported problem, including other=
 USB 3TB drives.
>>>
>>> Maybe the issue is the computer is USB 2.0 and this particular 4Kn dr=
ive is in a USB 3.0 enclosure, even if in theory the USB 3.0 drive should=
 just fallback to 2.0.
>>>
>>
>> It doesn't matter. I also tried with a 160GB 4Kn native disk. It wasn'=
t
>> bootable on any BIOS-based system either
>=20
> What this user is reporting isn't an attempt to boot off the 4Kn disk. =
The EFI CSM seems to be hanging just by virtue of having the 4Kn disk att=
ached (via USB). That disk has a GPT with PMBR, I had him zero first 5 se=
ctors so they don't contain boot loader code or other garbage.
>=20
> Nevertheless what you're reporting, if its a wide spread behavior, obvi=
ates any value of 4Kn drives breathing life into MBR/BIOS such that they =
could support 2.2+TB boot drives. At least, short of flash updates for th=
e BIOS.
>=20

BIOS interfaces support up-to 64-bit LBA adressing so >2T is just issue
of fixing bugs in BIOS. On, the other hand problem with 4Kn is deeper as
it doesn't seem to even be any implicit agreement of how such disks
should be handled for booting. Nor does it seem any impmentation on
either bootloader or BIOS side.

> Chris Murphy
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel




--------------enigF0615E281E8421B68BDD853D
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAlFHi0QACgkQNak7dOguQgl5RgD+Lff7QyZHbcyEwT7n8bPA6jAU
95iLX4IenyEX7p14oEgBAJ/rRDKTcauzz1kPtQtxiWhaozrFvDOTn+lhzDSrcyWs
=UN0S
-----END PGP SIGNATURE-----

--------------enigF0615E281E8421B68BDD853D--

