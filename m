Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1W5kZD-0003Ys-8H
	for mharc-grub-devel@gnu.org; Tue, 21 Jan 2014 18:17:11 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:35419)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1W5kZ3-0003YO-83
	for grub-devel@gnu.org; Tue, 21 Jan 2014 18:17:09 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1W5kYu-0005FN-Rm
	for grub-devel@gnu.org; Tue, 21 Jan 2014 18:17:01 -0500
Received: from mail-ee0-x22a.google.com ([2a00:1450:4013:c00::22a]:41902)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1W5kYu-0005FH-KH
	for grub-devel@gnu.org; Tue, 21 Jan 2014 18:16:52 -0500
Received: by mail-ee0-f42.google.com with SMTP id e49so4459030eek.29
	for <grub-devel@gnu.org>; Tue, 21 Jan 2014 15:16:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=AUg8q2vFrd7jC68iYPczvv3fSALysNZs7zFYxj8m9bc=;
	b=oflgvtYg8UY0U29LHQ3YgK2YCHPy7wHWrmr5LiGFigqMFRe/VtZQfwofbbz5vjbpNY
	RfJBCc1MPLad4WcmaoWyQ7iWMx3VQEAy2Ubx7b4goRrvebA6VsDcSOkmCxAJkvoRT8MT
	Jo2WGT+ODYX8I6xnTAqy90QEZjXkkLXahX3Xq7gzpUfkp/EbeCdE+cZ+QthfJF92Gfl8
	QQblzMck4mOIoEnFoURl78thnu10nNurrd7FXk7K5RiCpBSr2EDESQ+GSKu65/7h+QBr
	FZRpUe8KKrBZ7L32BeosnnMsNwrSdKCjUT/khO/luSNXCYLwzsqmAnuud0bbm59eSERx
	pTDA==
X-Received: by 10.14.198.195 with SMTP id v43mr21153335een.62.1390346211775;
	Tue, 21 Jan 2014 15:16:51 -0800 (PST)
Received: from [192.168.1.16] (85-188.196-178.cust.bluewin.ch.
	[178.196.188.85]) by mx.google.com with ESMTPSA id
	z49sm20038737eeo.10.2014.01.21.15.16.50 for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Tue, 21 Jan 2014 15:16:50 -0800 (PST)
Message-ID: <52DEFFDC.40607@gmail.com>
Date: Wed, 22 Jan 2014 00:16:44 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:24.0) Gecko/20100101 Icedove/24.2.0
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] Improve DejaVuSans detection
References: <1389528954-24812-1-git-send-email-arvidjaar@gmail.com>	<1390060691-9862-1-git-send-email-arvidjaar@gmail.com>	<52DE25E1.3030006@gmail.com>
	<20140121201619.0b577a81@opensuse.site>
In-Reply-To: <20140121201619.0b577a81@opensuse.site>
X-Enigmail-Version: 1.6
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="8H9pHa0indhReKIjjEPWODhiM4lpFkA1I"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c00::22a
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
X-List-Received-Date: Tue, 21 Jan 2014 23:17:09 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--8H9pHa0indhReKIjjEPWODhiM4lpFkA1I
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 21.01.2014 17:16, Andrey Borzenkov wrote:
> Yes, I realized that. The problem is, unifont may be missing (user is
> free to override it with GRUB_FONT)
If user overrides our fonts and gets ugly display it's his fault. You
can assume unifont availability.


--8H9pHa0indhReKIjjEPWODhiM4lpFkA1I
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlLe/+IACgkQmBXlbbo5nOv36QD/WWiOnqoqm8eC/trOJmaldv2Z
zN7zs41ss2AwLb7+qxcA/0lYdylg1E3z2mddRAB8R2YIR1ic+5DHz7/tTZSUlpLf
=mNgs
-----END PGP SIGNATURE-----

--8H9pHa0indhReKIjjEPWODhiM4lpFkA1I--

