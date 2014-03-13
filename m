Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1WO4kb-00085b-97
	for mharc-grub-devel@gnu.org; Thu, 13 Mar 2014 08:28:41 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:41725)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1WO4kP-00081h-Pl
	for grub-devel@gnu.org; Thu, 13 Mar 2014 08:28:38 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1WO4kH-0004cc-DW
	for grub-devel@gnu.org; Thu, 13 Mar 2014 08:28:29 -0400
Received: from mail-ee0-x22a.google.com ([2a00:1450:4013:c00::22a]:40940)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1WO4kH-0004aL-6J
	for grub-devel@gnu.org; Thu, 13 Mar 2014 08:28:21 -0400
Received: by mail-ee0-f42.google.com with SMTP id d17so381965eek.15
	for <grub-devel@gnu.org>; Thu, 13 Mar 2014 05:28:20 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=KahVc3i8sJQXYFxW6lBLkVuIrI/77P8XTHoQXOLm03c=;
	b=TYOKT1wzxCBRtg41ofVme9MoH0XNw2d9pCE8w22Jh7lepqnXoFind4mskC/vafh8pb
	wDZmUaU3GD34vyBIF27DyHcpHRmqV9trkwOqBf297ANSyclQZjvB06af7QODjSmBwfOS
	pcHVogb4hKTmh8Hw3CSMvcpIFeAzJZadt/7iD5F3pgMihvoeIvtoH4RZKH9GJTxpDmvT
	cORQq93a8jqDwAVT3ZXqe94vUWapOs/aUO2aV65ufWKJyYQQAzhCQ5LVtmaDhezz8QZT
	7e3iPEPK0/2Y6WjtE1b4N2qGGBoJDzDGNgbigNdenAMtLicT0aF2mP+7ddMuz4vqEMFo
	GcGA==
X-Received: by 10.14.103.134 with SMTP id f6mr1914333eeg.41.1394713699952;
	Thu, 13 Mar 2014 05:28:19 -0700 (PDT)
Received: from [129.132.208.42] (vpn-global-dhcp1-42.ethz.ch. [129.132.208.42])
	by mx.google.com with ESMTPSA id 48sm7766997eee.2.2014.03.13.05.28.15
	for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Thu, 13 Mar 2014 05:28:18 -0700 (PDT)
Message-ID: <5321A453.6030702@gmail.com>
Date: Thu, 13 Mar 2014 21:58:03 +0930
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:24.0) Gecko/20100101 Icedove/24.3.0
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: pxe-nfs-loop-iso syntax in grub.cfg
References: <CAPSTsksOYYX2xZkAL1hV=D60wcyHYbjQxL07oRh6zjoZfEqfGg@mail.gmail.com>
	<20140313095706.3ee79700@opensuse.site>
In-Reply-To: <20140313095706.3ee79700@opensuse.site>
X-Enigmail-Version: 1.6
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="o6QlPaeIDW0nGAG4TOa9am9LgovkWDqpa"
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
X-List-Received-Date: Thu, 13 Mar 2014 12:28:38 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--o6QlPaeIDW0nGAG4TOa9am9LgovkWDqpa
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 13.03.2014 15:27, Andrey Borzenkov wrote:
> If I'm not mistaken, ls currently supports only disk devices.
tftp (protocol) simply doesn't provide any way to list files.


--o6QlPaeIDW0nGAG4TOa9am9LgovkWDqpa
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlMhpFoACgkQmBXlbbo5nOsDcwEAjXazVy+k00maoXW7f9KAscrf
80Y2J59gqay0lvaQ4acBAIiYZS6f/9D/LRKm0vpaivcBQPgLZvEQhiV9EziPdQZK
=Hejf
-----END PGP SIGNATURE-----

--o6QlPaeIDW0nGAG4TOa9am9LgovkWDqpa--

