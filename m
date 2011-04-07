Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Q7d66-0000fg-9B
	for mharc-grub-devel@gnu.org; Wed, 06 Apr 2011 20:29:18 -0400
Received: from [140.186.70.92] (port=55037 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Q7d63-0000fF-2e
	for grub-devel@gnu.org; Wed, 06 Apr 2011 20:29:16 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Q7d61-0000zq-VH
	for grub-devel@gnu.org; Wed, 06 Apr 2011 20:29:14 -0400
Received: from mail-fx0-f41.google.com ([209.85.161.41]:54921)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Q7d61-0000zJ-NX
	for grub-devel@gnu.org; Wed, 06 Apr 2011 20:29:13 -0400
Received: by fxm18 with SMTP id 18so1667246fxm.0
	for <grub-devel@gnu.org>; Wed, 06 Apr 2011 17:29:12 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:message-id:date:from:user-agent:mime-version:to
	:cc:subject:references:in-reply-to:x-enigmail-version:content-type;
	bh=h+R3Qf/S6Rr7O8LRAv1ecD93GBz6WG8b9tzRCYcOldA=;
	b=s6dGZkIKQ8EDwO+tABRqaMjqvggyEahJuLWKEb+GFGJghlMH6WXiGxGlJr05bQxtgO
	wnWnL5MiEQFutzrlHghf4b3NHZFT4LBwHznFSGWSaUlflHOYWmAkGyYw7Tz2zqKnEimO
	gdeK6xvMF94VtlOZBBjNRq2kwH80j64QOBHlI=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:cc:subject
	:references:in-reply-to:x-enigmail-version:content-type;
	b=eWV9tr9eTxcFNUK76A6UqegEzSV5aKfxMV88gsYGr+wcmFjZkvs4g1/Tn1lAxAJFXZ
	6MWrhxAmtfsiLCE0geNAOf/5biC6AuAivYcGuBoU8HjkL/W1TQxe/1U3+84iZ8ksLFns
	sLI6o1svmrZxPplC6uu7v1PxL35C3wm2XZVOQ=
Received: by 10.223.24.134 with SMTP id v6mr228542fab.146.1302136152538;
	Wed, 06 Apr 2011 17:29:12 -0700 (PDT)
Received: from debian.x201.phnet (gprs47.swisscom-mobile.ch [193.247.250.47])
	by mx.google.com with ESMTPS id k5sm307522faa.39.2011.04.06.17.29.09
	(version=TLSv1/SSLv3 cipher=OTHER);
	Wed, 06 Apr 2011 17:29:10 -0700 (PDT)
Message-ID: <4D9D054C.8060501@gmail.com>
Date: Thu, 07 Apr 2011 02:29:00 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.2.15) Gecko/20110402 Iceowl/1.0b2 Icedove/3.1.9
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <242020.13556.qm@web63505.mail.re1.yahoo.com>
In-Reply-To: <242020.13556.qm@web63505.mail.re1.yahoo.com>
X-Enigmail-Version: 1.1.2
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigC690853A4AFD068C1092E929"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.161.41
Cc: Gus Zernial <gus_zernial@yahoo.com>
Subject: Re: Out of Memory Error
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
X-List-Received-Date: Thu, 07 Apr 2011 00:29:16 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigC690853A4AFD068C1092E929
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 30.03.2011 15:27, Gus Zernial wrote:
> I can believe it's a BIOS problem, but ... 120 GB is a "large drive"?
>
>
Are you able to list your files with
ls (hdX,1)/
(iterate X over digits)

--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enigC690853A4AFD068C1092E929
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk2dBUwACgkQNak7dOguQgllowD+L993I/ECJbFTLesRGz/buVbv
onBRMNExaI25QFCpclkA/3uW37DubjC6BM1PpTIbgm+s44c9UxjnF2C0fpCIMw8R
=BKbq
-----END PGP SIGNATURE-----

--------------enigC690853A4AFD068C1092E929--

