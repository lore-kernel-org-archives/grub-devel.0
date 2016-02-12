Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aUH3G-0007Rm-A1
	for mharc-grub-devel@gnu.org; Fri, 12 Feb 2016 11:58:38 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:43119)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aUH3E-0007R9-B5
	for grub-devel@gnu.org; Fri, 12 Feb 2016 11:58:37 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aUH3D-0002hi-80
	for grub-devel@gnu.org; Fri, 12 Feb 2016 11:58:36 -0500
Received: from mail-wm0-x232.google.com ([2a00:1450:400c:c09::232]:35869)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aUH3D-0002gq-19
	for grub-devel@gnu.org; Fri, 12 Feb 2016 11:58:35 -0500
Received: by mail-wm0-x232.google.com with SMTP id p63so29440962wmp.1
	for <grub-devel@gnu.org>; Fri, 12 Feb 2016 08:58:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=subject:to:references:from:message-id:date:user-agent:mime-version
	:in-reply-to:content-type;
	bh=batax+5CasYfcJImt05g32o65wCEs9Ktc/+UqlYcX48=;
	b=bKOZLs1zhnh/F7IQ1L28wTs9M+jCFWDmn3bUn5sFjHkhnZkhcvN1pRWnFx/LLVO9SB
	xWq0HTfkhfn9FSe2ZBU/ly421jHqtUuPK7ReHy6aizKyQ0JRKsg8ZAVvNrh16Gi8vd6B
	CYF2Sd79ePiL/Hx61CcQ0qHXAG7tc4zDrCcpVXjiZzmm8Zdoj1NCPW7xqo1rm1o6XNU4
	mL3FlC81as/WLI4CyLCjZURvB+45KO4NXd09yw6C7UQvb7uRdIRK846GCVd6n3Lw0ve+
	0ZgOunLFUXw25a2xShbSmwG0956EDMXFy2XHtjWFHl+2CxoWEfcmqxiiCTlnT3G5IwBc
	/w1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:subject:to:references:from:message-id:date
	:user-agent:mime-version:in-reply-to:content-type;
	bh=batax+5CasYfcJImt05g32o65wCEs9Ktc/+UqlYcX48=;
	b=mCm7QABLUuCnN34eu3kkLLg5MxlygwRQ5XLWn5r3Ytcv1SKCQ5vk8O4zsUGZytmgCf
	jh51WrV4otvOIIS2Nf+JalsRrYzmNLtJmc983OPHUKAowBOqWRgj5uDmcW2LQTJrWmGC
	ybc4kg6PW55zAwZxwA0Y7Fv4tPkEAK0y18kCNd/oddtEmJQrt/mjzZ+iTfE74vcJ0RkY
	Pqlw1OZ9TF7l+0DL4Fo1miJQtvD2WUjrY6CBiuGOlybkKjqHAk9c8xlM3QddAFLlE5Jm
	u4u2mYCMJf0READFiCQrOfLfDP+X0tS12TFKaDVnnuHrPVTYXENOi4eeLR7Bt9XJKXQP
	G9rg==
X-Gm-Message-State: AG10YORGnDxz6Gu/1chn1dTkQoFotqlraYN+lc/qZ9ce6ZJwwP9ylXtAJbAf0FUks3ecsA==
X-Received: by 10.28.11.131 with SMTP id 125mr5736331wml.58.1455296314216;
	Fri, 12 Feb 2016 08:58:34 -0800 (PST)
Received: from ?IPv6:2620:0:105f:fd00:a2a8:cdff:fe64:b3b5?
	([2620:0:105f:fd00:a2a8:cdff:fe64:b3b5])
	by smtp.gmail.com with ESMTPSA id
	w136sm3180530wmw.0.2016.02.12.08.58.32 for <grub-devel@gnu.org>
	(version=TLSv1/SSLv3 cipher=OTHER);
	Fri, 12 Feb 2016 08:58:32 -0800 (PST)
Subject: Re: Dead link in TODO file
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <56BD97BA.2070600@redhat.com>
From: =?UTF-8?Q?Vladimir_'=cf=86-coder/phcoder'_Serbinenko?=
	<phcoder@gmail.com>
Message-ID: <56BE0F33.2010304@gmail.com>
Date: Fri, 12 Feb 2016 17:58:27 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:38.0) Gecko/20100101
	Icedove/38.5.0
MIME-Version: 1.0
In-Reply-To: <56BD97BA.2070600@redhat.com>
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="pIJ2Wn9lr7baUOCvRkhfUmVA6dkBSGLaS"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::232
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
X-List-Received-Date: Fri, 12 Feb 2016 16:58:37 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--pIJ2Wn9lr7baUOCvRkhfUmVA6dkBSGLaS
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On 12.02.2016 09:28, Thomas Huth wrote:
>=20
>  Hi,
>=20
> The TODO file in the grub repository refers to Grub Wiki at
> http://grub.enbug.org/ ... however, that URL seems to be invalid
> nowadays. Is there a new Wiki somewhere else?
>=20
Unfortunately not unless we find a volunteer to host it
>  Thomas
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>=20



--pIJ2Wn9lr7baUOCvRkhfUmVA6dkBSGLaS
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2

iF4EAREKAAYFAla+DzMACgkQmBXlbbo5nOuI7AD6AzwRHQysMWCUl/IPvV54wFSo
kUrEq3Xh5kCwhnAq5cQA/2a1E0UiaXD3+1ackRp7uJr0rBxmx1cfxlNtxqW2EX2o
=NDe6
-----END PGP SIGNATURE-----

--pIJ2Wn9lr7baUOCvRkhfUmVA6dkBSGLaS--

