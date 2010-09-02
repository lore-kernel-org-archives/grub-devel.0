Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OrGc4-0004yT-W4
	for mharc-grub-devel@gnu.org; Thu, 02 Sep 2010 16:42:25 -0400
Received: from [140.186.70.92] (port=32872 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OrGc2-0004x3-60
	for grub-devel@gnu.org; Thu, 02 Sep 2010 16:42:23 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1OrGc0-0002Ai-K0
	for grub-devel@gnu.org; Thu, 02 Sep 2010 16:42:21 -0400
Received: from mail-fx0-f41.google.com ([209.85.161.41]:36570)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1OrGc0-0002AU-EE
	for grub-devel@gnu.org; Thu, 02 Sep 2010 16:42:20 -0400
Received: by fxm3 with SMTP id 3so710082fxm.0
	for <grub-devel@gnu.org>; Thu, 02 Sep 2010 13:42:19 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=kdgFQ3uwocg86l/BAyX4Rc18w4oCNbv6BmuCzb728+0=;
	b=cWyi+h1b53geQ4J7XvP/REEmvzZkX/nEIZDliatCfQuwxjEeYHLi1J/XHCjARZNw5r
	EVkuOMF5gTG+4uIPOVZltfcaZdvfuVBa1IzxPlE0E2C5XB7wLkVfTWG38SbqDZ0CrLWU
	7t1sUeUM4BXViXfOcXl+a08MhrvFFdV2xsm3k=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=xmCAjmzUY8F4I+VSBB7Dz2gGRq+HJ++Y7rm6zsLxag9dnBirO/w0eY/Y4U3bgqOgrJ
	Euf/3XwDN0Y2F4KpHuDlSiczi6bx+HGYWSKWKyGGBOtXUsaPlEuKjXFz7G3pz4F9Tvnz
	tw8D2GbXXS+km62iVs8FHaotPZ41m9it8EtvI=
Received: by 10.223.111.206 with SMTP id t14mr9266189fap.32.1283460139322;
	Thu, 02 Sep 2010 13:42:19 -0700 (PDT)
Received: from debian.bg45.phnet (62-156.62-81.cust.bluewin.ch [81.62.156.62])
	by mx.google.com with ESMTPS id r5sm478833faq.8.2010.09.02.13.42.17
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Thu, 02 Sep 2010 13:42:18 -0700 (PDT)
Message-ID: <4C800C28.5030600@gmail.com>
Date: Thu, 02 Sep 2010 22:42:16 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.1.11) Gecko/20100805 Icedove/3.0.6
MIME-Version: 1.0
To: grub-devel@gnu.org
References: <COL116-W30DAD064355ED8C98F70D1A38B0@phx.gbl>
In-Reply-To: <COL116-W30DAD064355ED8C98F70D1A38B0@phx.gbl>
X-Enigmail-Version: 1.0.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigA4FD70CDABEBE620194896EF"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: status of grub netboot in GRUB2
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
X-List-Received-Date: Thu, 02 Sep 2010 20:42:23 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigA4FD70CDABEBE620194896EF
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable


> Vladimir Serbinenko wrote:
> |  Manoelo Abranches is working on this feature:
> |  http://bzr.savannah.gnu.org/r/grub/people/mrabran/grub_net/
>
> I looked and don't see any content anywhere under that page
> or the neighbouring http://bzr.savannah.gnu.org/r/grub/people/phcoder/n=
et/.bzr/
>
>  =20
It's bzr branch
> Question:   is the current (1.98) netboot/PXE functionality documented =
somewhere?
> I did try reading the 1.98 info but the node for "Network" is empty -
> and it seems nothing there in the .texi.   Sorry if this is all covered=
 back in the archives
> but I don't see it or it's out of date.
>
>  =20
Doesn't look empty to me:
http://www.gnu.org/software/grub/manual/html_node/Network.html#Network
> John
>  		 	   		 =20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>  =20


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enigA4FD70CDABEBE620194896EF
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAkyADCgACgkQNak7dOguQgnMNwD+MKrhqRKpfLfHfwL59ebKdCjp
VzvIhKgCXaQ4qnOM9Z4BALAp7VDFUepiAThcY57x6tZ71vDeqAxxE/i37CIUQMBg
=DZ4j
-----END PGP SIGNATURE-----

--------------enigA4FD70CDABEBE620194896EF--

