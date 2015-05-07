Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YqNGZ-0002ES-Vx
	for mharc-grub-devel@gnu.org; Thu, 07 May 2015 10:59:12 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:51217)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YqNGX-0002Df-NH
	for grub-devel@gnu.org; Thu, 07 May 2015 10:59:10 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YqNGW-0000y5-JL
	for grub-devel@gnu.org; Thu, 07 May 2015 10:59:09 -0400
Received: from mail-wg0-x234.google.com ([2a00:1450:400c:c00::234]:35848)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YqNGW-0000xm-Da
	for grub-devel@gnu.org; Thu, 07 May 2015 10:59:08 -0400
Received: by wgiu9 with SMTP id u9so46336542wgi.3
	for <grub-devel@gnu.org>; Thu, 07 May 2015 07:59:07 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=RhIWclOZeNoy/DhWo6b0AWIlm+TzasXqnQx+yQK6bE4=;
	b=QpuW8KFytVa4il01b+N9OevFnfCE8UduLrc/FerRrvn/oagTEYq/AiYhnUq5r8sLsK
	+wGm+8ZyHqr9gpH+imOZBluGYkDDtCezh6TXejVXxcU0aRTqC2E5DYt91gUFIwn9xLmQ
	KeXSBpBDBo1bmpZiQVRp+/zlxmLqijiOD2QYk7K/6KAG4WQq5MJYqBKe2MtlAMq8KjiS
	yHLEdLEGM11S3O9DErUrkG3eTSms+dsXxMkm6A8OWy6ogVYbc3M2+vVhu6mDCZTqjAt+
	T2xuw2b53AfxaSEucEDAXS2mAS+awZZpvCxFpt0OeofVFEnhyummmSq320M4wqVj1ikU
	dx4A==
X-Received: by 10.195.13.70 with SMTP id ew6mr8391027wjd.59.1431010747574;
	Thu, 07 May 2015 07:59:07 -0700 (PDT)
Received: from ?IPv6:2620:0:105f:fd00:863a:4bff:fe50:abc4?
	([2620:0:105f:fd00:863a:4bff:fe50:abc4])
	by mx.google.com with ESMTPSA id n8sm4373951wiy.19.2015.05.07.07.59.06
	for <grub-devel@gnu.org>
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Thu, 07 May 2015 07:59:06 -0700 (PDT)
Message-ID: <554B7DBA.8060501@gmail.com>
Date: Thu, 07 May 2015 16:59:06 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:31.0) Gecko/20100101 Icedove/31.6.0
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: passing options to grub in xen,openfirmware and efi
References: <20150429151011.GA5931@aepfle.de>	<CAEaD8JPbMYh38oT0NXkjh+tjJ8PfeeLCL9HrK82W1jzpvVqURg@mail.gmail.com>	<20150429153527.GA12448@aepfle.de>	<CAEaD8JPqbhSLWTPOTxCRJ_k9gYpH61OCK8nbXUhJzrPwuyfY+w@mail.gmail.com>	<20150429154801.GA7715@aepfle.de>	<CAEaD8JNkLUg5_k-VEerK39kyPVAuLBHEL93BryyiCVu7EwzRkg@mail.gmail.com>	<20150429162800.GA32494@aepfle.de>	<CAEaD8JONcdttsSYvNYNLEXedCqnGti8aMY2Hu+W9DQXaZ5h6Xg@mail.gmail.com>	<20150429164921.GA9393@aepfle.de>
	<554B7A74.7010404@gmail.com> <20150507145426.GA26929@aepfle.de>
In-Reply-To: <20150507145426.GA26929@aepfle.de>
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="KbrMIfUo97fxxuxWG9NjUn6RaMd3kOX2S"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c00::234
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
X-List-Received-Date: Thu, 07 May 2015 14:59:10 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--KbrMIfUo97fxxuxWG9NjUn6RaMd3kOX2S
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On 07.05.2015 16:54, Olaf Hering wrote:
> On Thu, May 07, Vladimir '=CF=86-coder/phcoder' Serbinenko wrote:
>=20
>>
>>> Sigh..
>>> There are likely ways to find out where grub was loaded from even on =
a
>>> PC, and use that as initial root=3D. In a PV guest no such thing exis=
ts
>>> because itself grub is the firmware.
>> grub-install already takes this into account.
>=20
> There is no grub-install in that case.
>=20
> We run in circles, and to get out of the loop I have to show code.
>=20
No, you need to show an actual usecase with enough details and
explanation why the solutions that already exist are inadequate.
> Olaf
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>=20



--KbrMIfUo97fxxuxWG9NjUn6RaMd3kOX2S
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1

iF4EAREKAAYFAlVLfboACgkQmBXlbbo5nOs7bwEAoV5WK51smO98avUwdXTuRuQs
XnbI1xQIKcjGd/0W9E4BAIy7ZoJTvEa0i0iaOCS1x3ZC1aRNi7/3m6VPjBQoaMAP
=E1qf
-----END PGP SIGNATURE-----

--KbrMIfUo97fxxuxWG9NjUn6RaMd3kOX2S--

