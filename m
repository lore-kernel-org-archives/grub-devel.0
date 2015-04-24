Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Ylfig-00055p-AS
	for mharc-grub-devel@gnu.org; Fri, 24 Apr 2015 11:40:46 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:43474)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Ylfid-00054u-3f
	for grub-devel@gnu.org; Fri, 24 Apr 2015 11:40:44 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Ylfia-0005MP-Pg
	for grub-devel@gnu.org; Fri, 24 Apr 2015 11:40:43 -0400
Received: from mail-wg0-x231.google.com ([2a00:1450:400c:c00::231]:35181)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YlfiZ-0005Lx-Uv
	for grub-devel@gnu.org; Fri, 24 Apr 2015 11:40:40 -0400
Received: by wgyo15 with SMTP id o15so54857889wgy.2
	for <grub-devel@gnu.org>; Fri, 24 Apr 2015 08:40:38 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=T8XJ/3E0WV9aqSnRqViLrAkznnCX1UkIDPUNOkcOfAc=;
	b=PZCgvuhN0BhHSb/DAy080U7XyYsptCucfIb9SXFMQlz1R6DXq0h0bu4IVh3ILK/6xZ
	vCMVRq8AVcYtYwT/8ZiZTUDIJc5uVWwXq3LkdM0P7FIHL/FDlcTx5fGB39oD/S3i+U1G
	SPyg3O6ENVtzcwWz+FTtPtlg7JflDD9xzzW0iZzo5o+eZSvn29ZScaFO1w+9DGwBI7b1
	G1SdkMlmjwB6FlA/5XXxX/+PGtcpSCZo9+Mz5EcR0AreUAzFZt+XfQtIync5iq7vmpCy
	+RxJyY73F9wOKYajgIIly+w9TkxmbU3710Fr0NQ0CLonSbaupM3aSG0GImREECpQTCJ1
	7fCQ==
X-Received: by 10.194.200.194 with SMTP id ju2mr16577937wjc.61.1429890038320; 
	Fri, 24 Apr 2015 08:40:38 -0700 (PDT)
Received: from ?IPv6:2620:0:105f:fd00:863a:4bff:fe50:abc4?
	([2620:0:105f:fd00:863a:4bff:fe50:abc4])
	by mx.google.com with ESMTPSA id ju2sm3976408wid.12.2015.04.24.08.40.37
	for <grub-devel@gnu.org>
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Fri, 24 Apr 2015 08:40:37 -0700 (PDT)
Message-ID: <553A63ED.7040702@gmail.com>
Date: Fri, 24 Apr 2015 17:40:29 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:31.0) Gecko/20100101 Icedove/31.6.0
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] configure.ac: support -fdiagnostics-color=always
References: <CAN9vWDJZO0jx0aZCB+9RCrMdAq==jbdJeK-HXLgMokO_mJJ90A@mail.gmail.com>
	<20150406212426.6628bcf9@opensuse.site>
In-Reply-To: <20150406212426.6628bcf9@opensuse.site>
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="oOPkdq7gJw6DIRbNxMEurJTbsghF53LuB"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c00::231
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
X-List-Received-Date: Fri, 24 Apr 2015 15:40:44 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--oOPkdq7gJw6DIRbNxMEurJTbsghF53LuB
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On 06.04.2015 20:24, Andrei Borzenkov wrote:
> =D0=92 Mon, 6 Apr 2015 19:33:30 +0200
> Michael Zimmermann <sigmaepsilon92@gmail.com> =D0=BF=D0=B8=D1=88=D0=B5=D1=
=82:
>=20
>> ---
>>  configure.ac | 9 +++++++++
>>  1 file changed, 9 insertions(+)
>>
>> diff --git a/configure.ac b/configure.ac
>> index 891c14f..1f8cb2c 100644
>> --- a/configure.ac
>> +++ b/configure.ac
>> @@ -1046,6 +1046,15 @@ if test "x$grub_cv_target_cc_qn" =3D xyes; then=

>>    TARGET_CFLAGS=3D"$TARGET_CFLAGS -Qn"
>>  fi
>>
>> +AC_CACHE_CHECK([whether option -fdiagnostics-color=3Dalways works],
>> grub_cv_target_cc_fdiagnostics_color, [
>> +  CFLAGS=3D"$TARGET_CFLAGS -fdiagnostics-color=3Dalways -Werror"
>> +  AC_COMPILE_IFELSE([AC_LANG_PROGRAM([[]], [[]])],
>> +                   [grub_cv_target_cc_fdiagnostics_color=3Dyes],
>> +                   [grub_cv_target_cc_fdiagnostics_color=3Dno])])
>> +if test "x$grub_cv_target_cc_fdiagnostics_color" =3D xyes; then
>> +  TARGET_CFLAGS=3D"$TARGET_CFLAGS -fdiagnostics-color=3Dalways"
>> +fi
>> +
>>  #
>>  # Compiler features.
>>  #
>=20
> I think it should be left to distribution/user. You can always run
>=20
> ./configure TARGET_CFLAGS=3D"-Os -fdiagnostic-color=3Dalways"
>=20
Agreed. Especially given that stdout isn't necessarily a terminal.
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>=20



--oOPkdq7gJw6DIRbNxMEurJTbsghF53LuB
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1

iF4EAREKAAYFAlU6Y/QACgkQmBXlbbo5nOu8owD+Mj8dvuA6HwG7JjCR52aPEfVB
LDth88tvyEtBAj5PgJYA/j9N9vNu2DzPOCJj+vLGaDBY4npk7U8yHuh3usHCt6iM
=mOUX
-----END PGP SIGNATURE-----

--oOPkdq7gJw6DIRbNxMEurJTbsghF53LuB--

