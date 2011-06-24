Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Qa3nH-0001Kb-FN
	for mharc-grub-devel@gnu.org; Fri, 24 Jun 2011 06:39:23 -0400
Received: from eggs.gnu.org ([140.186.70.92]:54690)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Qa3nD-0001Jf-Ny
	for grub-devel@gnu.org; Fri, 24 Jun 2011 06:39:20 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Qa3nB-000504-LS
	for grub-devel@gnu.org; Fri, 24 Jun 2011 06:39:19 -0400
Received: from mail-ww0-f49.google.com ([74.125.82.49]:43655)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Qa3nA-0004za-Th
	for grub-devel@gnu.org; Fri, 24 Jun 2011 06:39:17 -0400
Received: by wwf22 with SMTP id 22so2212877wwf.30
	for <grub-devel@gnu.org>; Fri, 24 Jun 2011 03:39:15 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:message-id:date:from:user-agent:mime-version:to
	:subject:references:in-reply-to:x-enigmail-version:content-type;
	bh=+sZALx5bGDhM1M2vXGpzS/ob0qH8AHAC2c6H6/duttI=;
	b=ldmIGZLNpNHgudFQDgj1FSF1o5YWuJfTlLY1UZFGQx8SZ8sroVQpCnhFgBRJhbDqB/
	o8WqppkZnhdXfjYEGCbihP6BrMgWtuShy4AVWd9CQBP0Vc/QnSABdT8cx2AYu2eoVDYb
	PN5rHfPPDyn9ZtV33kMfaMTTC6tfXUBVJJGew=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=ovw1R0dwBn4NAzOUWRKbOaQJGtY35Sc/n+YQgoKYnIgI+CNdOe8UdL3/CPKrey9hhk
	R8+9zZwG1HfN3Z6EuHninDkxu+xideyOGDxSnovAf+Wj4R5ELePpMseZzsE9yc4uggSG
	88P4HF1At7vUoGmqEZM0APd9biSIzmfZQJFQw=
Received: by 10.216.239.68 with SMTP id b46mr2917354wer.38.1308911953917;
	Fri, 24 Jun 2011 03:39:13 -0700 (PDT)
Received: from debian.x201.phnet (32-1.203-62.cust.bluewin.ch [62.203.1.32])
	by mx.google.com with ESMTPS id t79sm1313015weq.29.2011.06.24.03.39.11
	(version=TLSv1/SSLv3 cipher=OTHER);
	Fri, 24 Jun 2011 03:39:11 -0700 (PDT)
Message-ID: <4E04694D.7060809@gmail.com>
Date: Fri, 24 Jun 2011 12:39:09 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.2.17) Gecko/20110606 Iceowl/1.0b2 Icedove/3.1.10
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: [MERGE] * util/grub-mkconfig_lib.in: Add some more missing quotes.
References: <1306349564.16077.3.camel@localhost>
In-Reply-To: <1306349564.16077.3.camel@localhost>
X-Enigmail-Version: 1.1.2
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig488B77B23D3AD1B6406BA458"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 74.125.82.49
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
X-List-Received-Date: Fri, 24 Jun 2011 10:39:21 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig488B77B23D3AD1B6406BA458
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 25.05.2011 20:52, Alexander Kurtz wrote:
> Dear GRUB developers,
>
> please merge the attached patch adding some more quoting to
> grub-mkconfig_lib. This should really fix Debian bug #612417.
>
> Best regards
>
> Alexander Kurtz
Applied, thanks. Next time please add a Changelog entry
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig488B77B23D3AD1B6406BA458
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk4EaU0ACgkQNak7dOguQgmCLQD9HFaPaQkV7PwkKce4c/sISU5D
xneoKZfHEDCQYocLBCcBAIysj+dSkkEh/XWsdn1BrKos0sCkzHRUT+nf2XjTWG9B
=8oll
-----END PGP SIGNATURE-----

--------------enig488B77B23D3AD1B6406BA458--

