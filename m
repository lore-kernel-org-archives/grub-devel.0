Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OTHgK-0000Ln-Sc
	for mharc-grub-devel@gnu.org; Mon, 28 Jun 2010 12:59:41 -0400
Received: from [140.186.70.92] (port=38168 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OTHgC-0000JS-7f
	for grub-devel@gnu.org; Mon, 28 Jun 2010 12:59:39 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1OTHfy-00087c-7K
	for grub-devel@gnu.org; Mon, 28 Jun 2010 12:59:19 -0400
Received: from mail-bw0-f41.google.com ([209.85.214.41]:40501)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1OTHfy-00087X-2r
	for grub-devel@gnu.org; Mon, 28 Jun 2010 12:59:18 -0400
Received: by bwz9 with SMTP id 9so899074bwz.0
	for <grub-devel@gnu.org>; Mon, 28 Jun 2010 09:59:16 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=ZOWUCpWGscXNix6qcCAoed0MDWM811CmFJ0jrc4iHQ8=;
	b=F0Uzwh5IHPKjIUMKfD4rHf6orX2IgpjkiMDeActkH90Phvm8Un6gU2BWJj5SBrWgfH
	WmfGl3vbFqyGc/h4p8a4UiojkJsjtDYOwOJpME+HqAeBPDUjjbPkMefFnkTSNU5YDoVD
	13RtxUutlNv+Cj3J2QWuSq37J8kHxzBcWj1bw=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=w6JipRxlb0F8M2mgxYYJJRZpCFC/tBJ4broHNbmmwDIoAii2U9+qgVDRc8qeaBBZbF
	j1Wu02x5fL3pz4snqD5hNUuwPsKRV+XA9u+86ZiIiDmhyefJEu4Og6NdFXT95DfRf9yr
	hj6jTz4oWaNHHjtbKrJoFE1ZxkIy0Oj2v9QDw=
Received: by 10.204.79.212 with SMTP id q20mr3639396bkk.98.1277744306794;
	Mon, 28 Jun 2010 09:58:26 -0700 (PDT)
Received: from debian.bg45.phnet ([81.62.191.77])
	by mx.google.com with ESMTPS id u9sm17703230bkf.5.2010.06.28.09.58.25
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Mon, 28 Jun 2010 09:58:25 -0700 (PDT)
Message-ID: <4C28D4AA.2080107@gmail.com>
Date: Mon, 28 Jun 2010 18:58:18 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.1.9) Gecko/20100515 Icedove/3.0.4
MIME-Version: 1.0
To: grub-devel@gnu.org
References: <AANLkTikXgdJg17Nse3rujLtBTUkhm_THLKzinpPFsCSP@mail.gmail.com>
In-Reply-To: <AANLkTikXgdJg17Nse3rujLtBTUkhm_THLKzinpPFsCSP@mail.gmail.com>
X-Enigmail-Version: 1.0.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig6D4E6C9C666D366CE83EDA46"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Multiline double and single quote strings in GRUB script
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 28 Jun 2010 16:59:40 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig6D4E6C9C666D366CE83EDA46
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 06/12/2010 09:02 AM, BVK Chaitanya wrote:
> Hi,
>
>
> Attached patch adds support for logical linebreaks (ie, backslash
> followed by newline) and multi-line double quoted and single quoted
> strings in GRUB script.  Its also available in people/bvk/nl-fix
> branch.
>
>
>  =20
go ahead for experimental due to possible destabilisation of script parse=
r
>  =20
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>  =20


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig6D4E6C9C666D366CE83EDA46
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAkwo1KoACgkQNak7dOguQgmEkgEAseD8YGBqAH0nknD0llF6xvLa
jNC2fcu1PB5+aXl4lVABAL9yXIq/5qlllXzd+8ptK9GLEPyGPxnfnkWTJtUkElEx
=fvug
-----END PGP SIGNATURE-----

--------------enig6D4E6C9C666D366CE83EDA46--

