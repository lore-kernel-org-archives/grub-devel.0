Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UNTso-0002Tj-CH
	for mharc-grub-devel@gnu.org; Wed, 03 Apr 2013 16:02:10 -0400
Received: from eggs.gnu.org ([208.118.235.92]:58154)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1UNTsk-0002K0-4u
	for grub-devel@gnu.org; Wed, 03 Apr 2013 16:02:08 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1UNTsh-0003nJ-6H
	for grub-devel@gnu.org; Wed, 03 Apr 2013 16:02:06 -0400
Received: from mail-ea0-x232.google.com ([2a00:1450:4013:c01::232]:63358)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1UNTsg-0003n1-WC
	for grub-devel@gnu.org; Wed, 03 Apr 2013 16:02:03 -0400
Received: by mail-ea0-f178.google.com with SMTP id o10so803700eaj.23
	for <grub-devel@gnu.org>; Wed, 03 Apr 2013 13:02:02 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=x-received:message-id:date:from:user-agent:mime-version:to:subject
	:references:in-reply-to:x-enigmail-version:content-type;
	bh=J27LeUv8GOw0HPSkIpjOda+73vBelk23BNdi2J5aQa4=;
	b=sBSkF2CoXzpfA0vpbOIs4PRnjGOeCf1SOOMfgKkrWx4Ow+XXsseWPw9knSnO9DhcHb
	S18+zYG4MEuxwSGhHJ18pPkYzFenucF/CL4kIbRQp9jV5zH9RBnPKRqmrcPZkQgzo4vC
	tT1tBYDAXYsDZk4t9Tif0WSLx9EHA0Z9y47IXTIAFeioBoGgoL1bY3wGXsVZP5BXJhbT
	s92E6Gck/8xTsAg+yI23FyNViBE1AGWhOWoW0Q7BnvDbTkYfSJ5FwjToREwotpYZX/k9
	wiBPnydlp8IU3qzyQO8L0SArXpYxoMGOXB/SeNBVRO0xIdYxI3z+375BvrJpxezP3DpX
	6kqA==
X-Received: by 10.14.183.198 with SMTP id q46mr5956365eem.1.1365019322180;
	Wed, 03 Apr 2013 13:02:02 -0700 (PDT)
Received: from debian.x201.phnet (77-88.1-85.cust.bluewin.ch. [85.1.88.77])
	by mx.google.com with ESMTPS id f47sm8961923eep.13.2013.04.03.13.02.00
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Wed, 03 Apr 2013 13:02:01 -0700 (PDT)
Message-ID: <515C8AB7.7000602@gmail.com>
Date: Wed, 03 Apr 2013 22:01:59 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0.12) Gecko/20130116 Icedove/10.0.12
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH 7/7] Add support for ARM UEFI ("EFI") platforms
References: <CAF7UmSwNhDDbgthWQJF-jVJhPp_Fjy8C7sD7UhFoih79PHjS6g@mail.gmail.com>
	<5159B4CB.2040300@gmail.com>
	<20130403180757.GO23069@rocoto.smurfnet.nu>
In-Reply-To: <20130403180757.GO23069@rocoto.smurfnet.nu>
X-Enigmail-Version: 1.4.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig79B23ABDB6666D5E6CDB899A"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c01::232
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
X-List-Received-Date: Wed, 03 Apr 2013 20:02:08 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig79B23ABDB6666D5E6CDB899A
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 03.04.2013 20:07, Leif Lindholm wrote:

> I don't see grub-mkimage currently being fully cross-platform anyway,
> so I would (as mentioned in previous email) prefer to postpone any
> such adjustments until the basic support is in. I have the patches
> for it, if not entirely up to date.

grub-mkimage is fully cross-platform and is intended to be usable this
way. If you see a problem, please tell.


--------------enig79B23ABDB6666D5E6CDB899A
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAlFcirgACgkQNak7dOguQgnhcAEAvt4rfRGWFFaN4yedUCaJSBCl
Nj2oCzHciCK5LLx6+9kA/0W4BaSnf37ytawdr8DMKtX7VhrSigcRNIRXtR6QO8yZ
=xyXJ
-----END PGP SIGNATURE-----

--------------enig79B23ABDB6666D5E6CDB899A--

