Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1W5WUe-0000F9-2A
	for mharc-grub-devel@gnu.org; Tue, 21 Jan 2014 03:15:32 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:35693)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1W5WUW-000092-Km
	for grub-devel@gnu.org; Tue, 21 Jan 2014 03:15:30 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1W5WUQ-0006zY-Rx
	for grub-devel@gnu.org; Tue, 21 Jan 2014 03:15:24 -0500
Received: from mail-ea0-x235.google.com ([2a00:1450:4013:c01::235]:49794)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1W5WUQ-0006zS-L7
	for grub-devel@gnu.org; Tue, 21 Jan 2014 03:15:18 -0500
Received: by mail-ea0-f181.google.com with SMTP id m10so3594306eaj.12
	for <grub-devel@gnu.org>; Tue, 21 Jan 2014 00:15:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=Wabh8SVlY8ahQMpfvnT6xpePbDD0jV7rJVigwSiL6Dk=;
	b=CeLTZh+xigiyUWSFkUlLq7GXJJvtJFBh/EZ5tDiWaGxat17JnccQw3N/T5DS2JwoD/
	GWlVIc6sTCoqZsi+kaS9Ffa6py4EW9EVmLeG5fxzD+tapM84tp9RAmj4pnozDbvWszIt
	Ti3hPqo1VV30ksbDCSKtCjz4yQL9RUuoNZgeD9ZmpdZeNCn6063dNHAJ1MT/pm29Ilg1
	AsV382PQBees2ygf6vLxEUVEGP9KbpgVQlKGTeF7baujxqJWJnBfivnwMwH9ODcy+TCs
	xRVsbGK0zNa/hqN310kigpZEnvobg3muRzXZVD/Ijy1HoeSmDXwJOYoWytmyK8uM9YzG
	ePOw==
X-Received: by 10.15.55.193 with SMTP id v41mr73269eew.80.1390292117982;
	Tue, 21 Jan 2014 00:15:17 -0800 (PST)
Received: from [192.168.42.236] (83-224.197-178.cust.bluewin.ch.
	[178.197.224.83]) by mx.google.com with ESMTPSA id
	o13sm11928433eex.19.2014.01.21.00.15.14 for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Tue, 21 Jan 2014 00:15:17 -0800 (PST)
Message-ID: <52DE210C.1080407@gmail.com>
Date: Tue, 21 Jan 2014 08:26:04 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:24.0) Gecko/20100101 Icedove/24.2.0
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] add GRUB_WINDOWS_DLLS to make windowsdir to allow shipping
	runtime files
References: <1390062368-17349-1-git-send-email-arvidjaar@gmail.com>	<52DB291D.5050800@gmail.com>
	<20140119081509.1db69b7c@opensuse.site>
In-Reply-To: <20140119081509.1db69b7c@opensuse.site>
X-Enigmail-Version: 1.6
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="VGnx0fKAlGaD4ibAx9mVEf2HNe8h743nV"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c01::235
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
X-List-Received-Date: Tue, 21 Jan 2014 08:15:30 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--VGnx0fKAlGaD4ibAx9mVEf2HNe8h743nV
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 19.01.2014 05:15, Andrey Borzenkov wrote:
> =D0=92 Sun, 19 Jan 2014 02:23:41 +0100
> Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com> =D0=BF=D0=
=B8=D1=88=D0=B5=D1=82:
>=20
>> On 18.01.2014 17:26, Andrey Borzenkov wrote:
>>> export GRUB_EXTRA_DLLS=3D"/path/to/liblzma.dll /path/to/libintl.dll"
>>> make
>>> make windowszip
>> Perhaps a better name to indicate that you could use it to add any ext=
ra
>> files to zip. Perhaps GRUB_WINDOWS_EXTRA_DIST ?
>>
>=20
> I thought about it, but was not sure - *DIST would imply arbitrary
> file location inside archive and that becomes far too complicated.
I don't think that just fixing target would be of any issue.
> But I
> do not have strong preference.
>=20
>=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>=20



--VGnx0fKAlGaD4ibAx9mVEf2HNe8h743nV
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlLeIQwACgkQmBXlbbo5nOs3+gD8C00Nxd/LWLn/NzjvjXGcvyKQ
nc04fBDOqwn9/LyvGpkA/2ZTO4GvZ8kFmxH8WQXWlUUUvHUqPbA3zg9iIm4jw7E6
=THRq
-----END PGP SIGNATURE-----

--VGnx0fKAlGaD4ibAx9mVEf2HNe8h743nV--

