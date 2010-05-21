Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OFWpi-0004Q2-Q3
	for mharc-grub-devel@gnu.org; Fri, 21 May 2010 14:20:30 -0400
Received: from [140.186.70.92] (port=47361 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OFWpf-0004Mp-9t
	for grub-devel@gnu.org; Fri, 21 May 2010 14:20:28 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1OFWpc-0004q5-UM
	for grub-devel@gnu.org; Fri, 21 May 2010 14:20:26 -0400
Received: from mail-ew0-f216.google.com ([209.85.219.216]:58445)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1OFWpb-0004pq-Qh
	for grub-devel@gnu.org; Fri, 21 May 2010 14:20:24 -0400
Received: by ewy8 with SMTP id 8so279817ewy.8
	for <grub-devel@gnu.org>; Fri, 21 May 2010 11:20:23 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=7zl8UOglAr32JwqkfNV75cdF54W7dTXbW/273iI0vc4=;
	b=FgdVwgeCJiP4xFIqjFD6e+B9+BVcG/MgJuzrDXcYdFzsrHtaG5AD5ylYgCWEjj87vN
	u1vJVifyUyS0hnZ7lVZwqHmsRRXQS0pHwQGAUBsH1QRrYpjUWShb3r5rr/kUK8Ibr88q
	Dk3mXfn9oekhqw3jhXQmSi0+Bf4Z6OGVmMeYw=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=uePR/BzzCmLggUXvn3XOYIv7djXkiiRqMcejqUSDA2sFEEAlBUbUACpWoA1ZAk86Mv
	WzeWLhaf8o7dI2MOz2+JNYSVKZQ2s6oOa+YeQ3zskG3V/iYEUhtp8ixFweXABS9SKN/Y
	PQg3GSgqb7RMuy601d9UclEK55RcD8kvPt8bg=
Received: by 10.213.68.193 with SMTP id w1mr719818ebi.92.1274466022858;
	Fri, 21 May 2010 11:20:22 -0700 (PDT)
Received: from debian.bg45.phnet (gprs29.swisscom-mobile.ch [193.247.250.29])
	by mx.google.com with ESMTPS id 14sm615027ewy.10.2010.05.21.11.20.21
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Fri, 21 May 2010 11:20:22 -0700 (PDT)
Message-ID: <4BF6CED4.1060706@gmail.com>
Date: Fri, 21 May 2010 20:20:04 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla-Thunderbird 2.0.0.22 (X11/20091109)
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <4BF65BB0.6010303@gmail.com>
	<20100521105714.GD21862@riva.ucam.org>	<4BF67A58.5070702@gmail.com>
	<20100521131653.GE21862@riva.ucam.org>
In-Reply-To: <20100521131653.GE21862@riva.ucam.org>
X-Enigmail-Version: 0.95.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig4E01C73A52FDE546257EE36B"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Option handling in grub-mkconfig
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
X-List-Received-Date: Fri, 21 May 2010 18:20:28 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig4E01C73A52FDE546257EE36B
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Colin Watson wrote:
> On Fri, May 21, 2010 at 02:19:36PM +0200, Gr=C3=A9goire Sutre wrote:
>  =20
>> Thanks for the patch, it works fine.  I'm just wondering: Is keeping
>> `-o' worth the extra complication?
>>    =20
>
> I think so.  It's probably stuck in a number of people's heads by now.
>
> If we want to simplify things, we should use something like getopt(1) a=
s
> I think I proposed a while back, although that's not entirely without
> its problems.
What are the problems with getopt? Cross-vendor compatibility? Can it be
alleviated the gnulib way?
>   TBH I don't think the complication here is a big deal;
> it's just one option and it doesn't change often.
>
>  =20


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig4E01C73A52FDE546257EE36B
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org

iF4EAREKAAYFAkv2ztQACgkQNak7dOguQglLaAD/WuWBUqgCslHShKejyD2zJ3Rg
i20pWhqfJoTW+TjjqtsA/0b0mN9qyBoYmuXTz55cBYv5Oazzhedz60tXmi5tg4x3
=oPhc
-----END PGP SIGNATURE-----

--------------enig4E01C73A52FDE546257EE36B--

