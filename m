Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OMRzd-0002Mz-MP
	for mharc-grub-devel@gnu.org; Wed, 09 Jun 2010 16:35:21 -0400
Received: from [140.186.70.92] (port=59684 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OMRzZ-0002LW-Oi
	for grub-devel@gnu.org; Wed, 09 Jun 2010 16:35:18 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1OMRzY-00076m-7B
	for grub-devel@gnu.org; Wed, 09 Jun 2010 16:35:17 -0400
Received: from mail-bw0-f41.google.com ([209.85.214.41]:46478)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1OMRzY-00076b-2a
	for grub-devel@gnu.org; Wed, 09 Jun 2010 16:35:16 -0400
Received: by bwz1 with SMTP id 1so2029025bwz.0
	for <grub-devel@gnu.org>; Wed, 09 Jun 2010 13:35:15 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:cc:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=ycQR3VqZx2S26PivCtwgo1aquZ5QxLFGtUhqaI7VuYc=;
	b=S5JxSuebZvXU/qBu5I+4OFou6IFISNhKc//Y2jfBaM+mnDKrqSRDRSxgy/v/K6ZlK7
	Yl1yYjcNO0LEUHJb24VDGgF6hmlwnosgujwQVaqQiCrBImVeHpeNcA4ztRxzpiHvNUO9
	6gFgC4jKccWfe9vWGKmdLI9d8WDF1ScXLTd1k=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:cc:subject
	:references:in-reply-to:x-enigmail-version:content-type;
	b=pcjqIzZLXlWd01rcQeu6S7eRvG1hRfrk0cOhoabzx7Q9ge5GpNSqv84tfQqFW3bzIl
	EANUl+ECvLoxSRlb9RcTeOYtxV9WegN0qq+0WflEkTLI/DWj5NC+CFSbVDkUnOXZkgcA
	MK0mYrFJbyfFP3O6uTjCvx/olMYmpoSjo530o=
Received: by 10.204.157.24 with SMTP id z24mr1612452bkw.187.1276115714961;
	Wed, 09 Jun 2010 13:35:14 -0700 (PDT)
Received: from debian.bg45.phnet (gprs41.swisscom-mobile.ch [193.247.250.41])
	by mx.google.com with ESMTPS id
	z20sm31089896bkx.9.2010.06.09.13.35.12
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Wed, 09 Jun 2010 13:35:13 -0700 (PDT)
Message-ID: <4C0FFAFE.4010907@gmail.com>
Date: Wed, 09 Jun 2010 22:35:10 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.1.9) Gecko/20100515 Icedove/3.0.4
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <AANLkTim5RckpAPdymRh9PzvIeETpJv_-Xs2JoNAv9KYt@mail.gmail.com>
In-Reply-To: <AANLkTim5RckpAPdymRh9PzvIeETpJv_-Xs2JoNAv9KYt@mail.gmail.com>
X-Enigmail-Version: 1.0.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig44A3A17233E28CE086BFD160"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Cc: Yaron Shahrabani <sh.yaron@gmail.com>
Subject: Re: RTL Languages support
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
X-List-Received-Date: Wed, 09 Jun 2010 20:35:19 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig44A3A17233E28CE086BFD160
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Anynews on this one? I would like to advance bidi to mainline soon
On 05/14/2010 01:59 AM, Yaron Shahrabani wrote:
> Hello everyone
> I would like to ask if anyone has any experience with translation of
> grub to RTL language
>
> The thing is that if the app lacks of RTL capability we should
> consider providing grub in English only for Hebrew users (also Arabic
> and Persian in that case)
>
> If nobody is familiar with that issue I will need some help with
> checking this out myself, what should I do?
>
> Kind regards,
> Yaron Shahrabani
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



--------------enig44A3A17233E28CE086BFD160
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAkwP+v4ACgkQNak7dOguQgnIIgD9GdSFpCCoyA0oqZvlmhI9at4Q
JIscIyJ7qdAQ7pwkMX8A/ivFuxd3Q2vRFb5dOJPtu+NIDiKCu8apwR/knbkGtxND
=tqHp
-----END PGP SIGNATURE-----

--------------enig44A3A17233E28CE086BFD160--

