Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1W6nST-0000E2-M5
	for mharc-grub-devel@gnu.org; Fri, 24 Jan 2014 15:34:33 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:41881)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1W6nSM-0000A2-Kw
	for grub-devel@gnu.org; Fri, 24 Jan 2014 15:34:32 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1W6nSH-0003sm-9e
	for grub-devel@gnu.org; Fri, 24 Jan 2014 15:34:26 -0500
Received: from mail-ee0-x233.google.com ([2a00:1450:4013:c00::233]:53898)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1W6nSH-0003sE-3d
	for grub-devel@gnu.org; Fri, 24 Jan 2014 15:34:21 -0500
Received: by mail-ee0-f51.google.com with SMTP id b57so1189324eek.10
	for <grub-devel@gnu.org>; Fri, 24 Jan 2014 12:34:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=TjDqpcMD9SuarFf4puhJbXIf1GmiHrkGa6YBapfAkUQ=;
	b=HvKlVa+nQ19fEOGcJt3mnE147c2fSetoit78MKb9e33F1lv84uI4TqJhEvTsbmTdQI
	PbQ58W0n+nEBCyHOLhlTkG3auvYH/dDeJfWbBR29S1P8Fy8SK8jbh2SULCMAEToDGk5s
	wozhTh7/s0r7fA1PfdGK7Ceofm09w4KE5RPXYKCgBb/ftDUCXJ4tmr2fr0JBa9Hg2sNy
	2i0sM3i/Xwt/FOmF/8mnYpuaKBg+COBV3vq9E3JYedhcEOhDelOuh/hMyB91oab15HqM
	nA7ND+VvWTvQEG661hcg8I5R6PeaS036Rhvifm9IobtpZQgdvyzAdREk7J9jscF4Qbus
	t6Rg==
X-Received: by 10.15.24.72 with SMTP id i48mr10523596eeu.74.1390595659427;
	Fri, 24 Jan 2014 12:34:19 -0800 (PST)
Received: from [192.168.1.16] (85-188.196-178.cust.bluewin.ch.
	[178.196.188.85])
	by mx.google.com with ESMTPSA id z49sm7610285eeo.10.2014.01.24.12.34.17
	for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Fri, 24 Jan 2014 12:34:18 -0800 (PST)
Message-ID: <52E2CE49.9000105@gmail.com>
Date: Fri, 24 Jan 2014 21:34:17 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:24.0) Gecko/20100101 Icedove/24.2.0
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH v2] fix Mingw W64-32 cross compile failure due to printf
	redefinition in libintl.h
References: <1388253611-16848-1-git-send-email-arvidjaar@gmail.com>	<1390061390-14156-1-git-send-email-arvidjaar@gmail.com>	<52DAAAD5.5000807@gmail.com>	<20140118230208.044b1e22@opensuse.site>	<52DAD0F3.9010101@gmail.com>
	<20140118230950.7d285645@opensuse.site>
In-Reply-To: <20140118230950.7d285645@opensuse.site>
X-Enigmail-Version: 1.6
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="L2jhiwJFqDipnKuJBaQOOJE543xTMOMSM"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c00::233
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
X-List-Received-Date: Fri, 24 Jan 2014 20:34:32 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--L2jhiwJFqDipnKuJBaQOOJE543xTMOMSM
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 18.01.2014 20:09, Andrey Borzenkov wrote:
> =D0=92 Sat, 18 Jan 2014 20:07:31 +0100
> Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com> =D0=BF=D0=
=B8=D1=88=D0=B5=D1=82:
>=20
>> On 18.01.2014 20:02, Andrey Borzenkov wrote:
>>> +        fw.write (f.read ().replace ("(printf,f,a)", "(__printf__,f,=
a)").replace ("(printf,f,a)", "(__printf__,f,a)"))
>> Why replace twice?
>>
>=20
> Somehow I though they had different number of arguments. Do not know
> why. Sorry.
>=20
Can you send fixed patch for me to have a look, and, probably, approve.
>=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>=20



--L2jhiwJFqDipnKuJBaQOOJE543xTMOMSM
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlLizkkACgkQmBXlbbo5nOvsIwD+NYPQr8rbUWDE2LWq7ufO3sa9
am4vCiQnQZWRSdc5HTcA/2S1iVU6gySdezKlHXKKlR5olHQwKVCkmKA4VpEtccsY
=uStw
-----END PGP SIGNATURE-----

--L2jhiwJFqDipnKuJBaQOOJE543xTMOMSM--

