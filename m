Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1W2pZ5-0006ND-Dx
	for mharc-grub-devel@gnu.org; Mon, 13 Jan 2014 17:00:59 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:50113)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1W2pYv-0006FE-MK
	for grub-devel@gnu.org; Mon, 13 Jan 2014 17:00:58 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1W2pYn-0006kC-2v
	for grub-devel@gnu.org; Mon, 13 Jan 2014 17:00:49 -0500
Received: from mail-ea0-x230.google.com ([2a00:1450:4013:c01::230]:53052)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1W2pYm-0006k3-RW
	for grub-devel@gnu.org; Mon, 13 Jan 2014 17:00:40 -0500
Received: by mail-ea0-f176.google.com with SMTP id h14so3599237eaj.7
	for <grub-devel@gnu.org>; Mon, 13 Jan 2014 14:00:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=ZBQyjTO+MuefKnXLgaIWbsebNYQWpaCYeZQbP+mI5/E=;
	b=tMFujCQ5KM+Ah0PkxLqsS1xZ22/QR3l3KN0oHy8TIysIVdQ8QMTR5kD22wG32hZr0/
	XtO2MC3BNNXnQ2gyxOhlrvUEwiFeSq2aR8tQRKP35xrnZb1R3ziHXVOBdtmOPxrkz8C5
	m0BQ8gkXsgA8HUm+cAa9IoB1b8gahTEofJ9QRL8wzvz8uxGK0jW9HyiIG5GYGqE+NmUR
	K/xtrCu1dY9hQ5GlV/uAbpTV9oHCXJbfxZcYEsx+22ggaqYeWm5py2DEAbqap9jIQzY3
	ch0+3+hdN3BlmPzvCEAnbuYLKfUc/h/Q+HCE+m3WIHNDggpagzvNdmST2ew3K2d10723
	TCyQ==
X-Received: by 10.14.48.74 with SMTP id u50mr12506eeb.107.1389650439518;
	Mon, 13 Jan 2014 14:00:39 -0800 (PST)
Received: from [192.168.1.16] (85-188.196-178.cust.bluewin.ch.
	[178.196.188.85])
	by mx.google.com with ESMTPSA id a51sm43354693eeh.8.2014.01.13.14.00.37
	for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Mon, 13 Jan 2014 14:00:37 -0800 (PST)
Message-ID: <52D461F6.8000702@gmail.com>
Date: Mon, 13 Jan 2014 23:00:22 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:24.0) Gecko/20100101 Icedove/24.2.0
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: conflicting types for 'grub_list_push' on MinGW (include loop)
References: <20140113221705.4fa58f60@opensuse.site>
	<20140113183341.GA16811@riva.ucam.org>
In-Reply-To: <20140113183341.GA16811@riva.ucam.org>
X-Enigmail-Version: 1.6
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="fwgowUQhbUAHo9tVH5JDS5biLeJnfpGWK"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c01::230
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
X-List-Received-Date: Mon, 13 Jan 2014 22:00:58 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--fwgowUQhbUAHo9tVH5JDS5biLeJnfpGWK
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 13.01.2014 19:33, Colin Watson wrote:
> On Mon, Jan 13, 2014 at 10:17:05PM +0400, Andrey Borzenkov wrote:
>> I'm not sure what to do here. list.h needs misc.h apparently only for
>> definition of ATTRIBUTE_ERROR which in turn does  not appear to be use=
d
>> anywhere else. This is not fatal so may be can be ignored for now, but=

>> still would be nice to clean up.
>=20
> Maybe we could instead move grub_strtol into grub-core/kern/misc.c,
> after which we'd no longer need to include <grub/i18n.h> from
> <grub/misc.h>?
>=20
grub_strtol isn't used in core so shouldn't be in kernel.



--fwgowUQhbUAHo9tVH5JDS5biLeJnfpGWK
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlLUYgQACgkQmBXlbbo5nOsk9wEAqiiaRjAJc11SQSaetAxHXoJN
a55f6oeruoZiePfqg2IA/AiE2ptvo6HqSNgvDho/bWHK4ShF5oVLtn9bJEmTBCvA
=IhPJ
-----END PGP SIGNATURE-----

--fwgowUQhbUAHo9tVH5JDS5biLeJnfpGWK--

