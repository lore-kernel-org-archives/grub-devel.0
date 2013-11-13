Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Vgegh-0002I6-6a
	for mharc-grub-devel@gnu.org; Wed, 13 Nov 2013 12:57:11 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:47026)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Vgega-0002Hu-4W
	for grub-devel@gnu.org; Wed, 13 Nov 2013 12:57:09 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VgegV-0001qJ-6R
	for grub-devel@gnu.org; Wed, 13 Nov 2013 12:57:04 -0500
Received: from mail-wg0-x236.google.com ([2a00:1450:400c:c00::236]:62948)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VgegU-0001qC-V8
	for grub-devel@gnu.org; Wed, 13 Nov 2013 12:56:59 -0500
Received: by mail-wg0-f54.google.com with SMTP id y10so766013wgg.21
	for <grub-devel@gnu.org>; Wed, 13 Nov 2013 09:56:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=ldmSPz8TSdzi7thAs7RilgFwlx5abtbjRboNNhAJYHg=;
	b=EC1L+ms45qQIw29wDY6hx1ewujDVv4o8ajBCPIMpvJ67+ceqQbhgGhMdAwvwPUmfWp
	DynLnPnR6Ua79LPyOevivSXpn/nM74SQCtX86jnE6asZOyqXWPiEhgK/I/ytVbTPCr76
	cLggh2ZQSHLugsJrgfC/NztebMpM64ZL3rZYhrUuBVaDPVFvCG562E9UoJA6Ch85m5N1
	66UFVcX8NvErV7EkssVFsnSXkheAPexUqelwnewkCpBUd+wk1S8Th0ALW3+vwrBSpLhd
	JtCY3UHFwonIt646h2sJ5LHr9mYxkFWy6m7UbzwRrYTMBQ1Nrxb3gGFsWIye4YsoDQ6i
	L5xg==
X-Received: by 10.194.78.99 with SMTP id a3mr177070wjx.93.1384365417936;
	Wed, 13 Nov 2013 09:56:57 -0800 (PST)
Received: from [192.168.1.16] (31-249.1-85.cust.bluewin.ch. [85.1.249.31])
	by mx.google.com with ESMTPSA id pi6sm57418295wic.3.2013.11.13.09.56.56
	for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Wed, 13 Nov 2013 09:56:57 -0800 (PST)
Message-ID: <5283BD67.503@gmail.com>
Date: Wed, 13 Nov 2013 18:56:55 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20131005 Icedove/17.0.9
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: .gitignore additions?
References: <20131113174140.GB12459@rocoto.smurfnet.nu>
In-Reply-To: <20131113174140.GB12459@rocoto.smurfnet.nu>
X-Enigmail-Version: 1.5.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="----enig2BQVBEXXQKOTEUQHCILUJ"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c00::236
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
X-List-Received-Date: Wed, 13 Nov 2013 17:57:09 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
------enig2BQVBEXXQKOTEUQHCILUJ
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 13.11.2013 18:41, Leif Lindholm wrote:
> Hi there,
>=20
> Since the migration to git, I end up with a lot of untracked files afte=
r
> a build. The below gets rid of them:
>=20
Do you already have commit rights? If not, please register on savannah.
If you do, go ahead.
> diff --git a/.gitignore b/.gitignore
> index e7251ff..1985a6e 100644
> --- a/.gitignore
> +++ b/.gitignore
> @@ -127,6 +127,7 @@ mod-*.c
>  missing
>  netboot_test
>  *.o
> +*.a
>  ohci_test
>  partmap_test
>  pata_test
> @@ -161,10 +162,10 @@ depcomp
>  mdate-sh
>  texinfo.tex
>  grub-core/lib/libgcrypt-grub
> -**/.deps
> -**/.deps-util
> -**/.deps-core
> -**/.dirstamp
> +.deps
> +.deps-util
> +.deps-core
> +.dirstamp
>  Makefile.util.am
>  contrib
>  grub-core/bootinfo.txt
>=20
> /
>     Leif
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>=20



------enig2BQVBEXXQKOTEUQHCILUJ
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.15 (GNU/Linux)
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlKDvWcACgkQmBXlbbo5nOvkAAEAjhhSdW1bxblQqVuLVYSoZz8D
RYNDsLP49bEtquujiHgA/30To1oLiSut7yASJ6aAoDYmNVeoogHsJ11l6FrPbZqh
=u/9j
-----END PGP SIGNATURE-----

------enig2BQVBEXXQKOTEUQHCILUJ--

