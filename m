Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VhI7D-0002CS-O6
	for mharc-grub-devel@gnu.org; Fri, 15 Nov 2013 07:03:11 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:53083)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VhI76-00029q-0E
	for grub-devel@gnu.org; Fri, 15 Nov 2013 07:03:08 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VhI6w-0001yW-JN
	for grub-devel@gnu.org; Fri, 15 Nov 2013 07:03:03 -0500
Received: from mail-ea0-x22a.google.com ([2a00:1450:4013:c01::22a]:48526)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VhI6w-0001yM-Cf
	for grub-devel@gnu.org; Fri, 15 Nov 2013 07:02:54 -0500
Received: by mail-ea0-f170.google.com with SMTP id q10so962849eaj.29
	for <grub-devel@gnu.org>; Fri, 15 Nov 2013 04:02:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=xRIWVbsTDE+Z8FuXyTVoVYbLtgYL7VX0mg1wCov6OCQ=;
	b=iI3cxDTbh0rqX5d8UEus8o9QzJ/++fVSNBmYV+b9ygQmr5umet97EQUiSS4oQKSKZ8
	3fR3ClFfIBeR9T7OJKuvfuDwKIoxGII/0ReZRRLuOFNX2yAM1pWEGiWt1QBA23AVLVpe
	aXenqogiIjIoJch3uElpgtMtzOYskJyXgclz89/M7cWPwW4Ernyr3213v3VPF8pB9zhp
	qP14BcYquR42c0R1DvdgYmRF8gvW/C/nLkBfjty+iyezwC0sB1KHQSL3Wg2J6zR9+u66
	wsH2865HRF+/DaM17sDmMqw6SZMKZ062Q/+XkOnzeFLlkVkknkSyvc9pW2qVjQQfwff8
	49JA==
X-Received: by 10.14.115.133 with SMTP id e5mr6354eeh.91.1384516973438;
	Fri, 15 Nov 2013 04:02:53 -0800 (PST)
Received: from [192.168.1.16] (31-249.1-85.cust.bluewin.ch. [85.1.249.31])
	by mx.google.com with ESMTPSA id 1sm5786477eeg.4.2013.11.15.04.02.52
	for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Fri, 15 Nov 2013 04:02:52 -0800 (PST)
Message-ID: <52860D6B.6070400@gmail.com>
Date: Fri, 15 Nov 2013 13:02:51 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20131005 Icedove/17.0.9
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: [RFC] New port to arm64-efi
References: <1384432539-7696-1-git-send-email-leif.lindholm@linaro.org>
	<5284DA4C.9060003@gmail.com>
	<20131114152532.GG13408@rocoto.smurfnet.nu>
In-Reply-To: <20131114152532.GG13408@rocoto.smurfnet.nu>
X-Enigmail-Version: 1.5.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="----enig2IHMQVUFRGXQEDCHJNHDJ"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c01::22a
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
X-List-Received-Date: Fri, 15 Nov 2013 12:03:09 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
------enig2IHMQVUFRGXQEDCHJNHDJ
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 14.11.2013 16:25, Leif Lindholm wrote:
> On Thu, Nov 14, 2013 at 03:12:28PM +0100, Vladimir '=CF=86-coder/phcode=
r' Serbinenko wrote:
>>> It depends on Vladimir's __ctz[sd]i2 implementation, without which
>>> grub-mkimage will fail with a "missing symbol" error.
>>>
>> I haven't seen ctz? Is it not needed after all or do you use my patch?=

>=20
> Apologies for lack of clarity - yes, I put your patch in my tree.
>=20
I've committed ctz[ds]i2 patch but define adjust will be needed for arm64=
=2E
> Also - I have now moved to a new repo (based on a clean clone of git
> rather than the old one which was checked out using git-bzr):
> 	git://git.linaro.org/arm/uefi/grub.git - topic-arm64-efi
> or
> 	https://git.linaro.org/gitweb?p=3Darm/uefi/grub.git
>=20
> The arm64-efi support lives in there as 4 separate patches, but I
> wasn't sure that was useful for sending to the list.
>=20
> /
>     Leif
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>=20



------enig2IHMQVUFRGXQEDCHJNHDJ
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.15 (GNU/Linux)
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlKGDWsACgkQmBXlbbo5nOuBPgD/fm2IdkBaj9DQa0RrQ7yBCFQi
oQE+l2n9pfH2cfwW3vwA/imko+eH9jTC8D4mozARLCU1eQsLuGvTaYEzrv2/wYtr
=SMq6
-----END PGP SIGNATURE-----

------enig2IHMQVUFRGXQEDCHJNHDJ--

