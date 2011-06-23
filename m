Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1QZm4O-0002xF-H0
	for mharc-grub-devel@gnu.org; Thu, 23 Jun 2011 11:43:52 -0400
Received: from eggs.gnu.org ([140.186.70.92]:39423)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1QZm4L-0002w9-Bj
	for grub-devel@gnu.org; Thu, 23 Jun 2011 11:43:50 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1QZm4J-0001Xm-LH
	for grub-devel@gnu.org; Thu, 23 Jun 2011 11:43:49 -0400
Received: from mail-wy0-f169.google.com ([74.125.82.169]:54819)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1QZm4J-0001Xh-3w
	for grub-devel@gnu.org; Thu, 23 Jun 2011 11:43:47 -0400
Received: by wyg36 with SMTP id 36so1690097wyg.0
	for <grub-devel@gnu.org>; Thu, 23 Jun 2011 08:43:46 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:message-id:date:from:user-agent:mime-version:to
	:subject:references:in-reply-to:x-enigmail-version:content-type;
	bh=BdNJVPTVt4IRxaoOZBvJ398qZdnUoQiZbDIe4Ekzdxw=;
	b=PAhOrqNXwewioclQp1kb4N0IVvvuUqPZggw6w/HoaMR0MIasfixADbZQciCu/9XeAX
	8WN+SKQZsNhyK0KEYJLTHPjf3kGHRJwUt/N/d451aJH9UI3LMTZdZXLbvIIxAAskgK+i
	ruNBQpXs62JTavgMWPmJYt6qHb+fR1vDyDmBU=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=I7hc3EG5Wsi0bzf/4/x+gWK5J/C67rPe1wX/vjt3+aCCgoZh2L2f3WQO6uJ726jouM
	VKccRLBzuWgtd40zOfaR7yXKE6eJQzbOmHh0KDWYolJFSvDxs1ycCVvh4D3rdVxU0h17
	1pKquhTM1uEIjTGCzTI+ThyE3eZH7NjVIwZ9U=
Received: by 10.216.134.33 with SMTP id r33mr2058610wei.1.1308843826229;
	Thu, 23 Jun 2011 08:43:46 -0700 (PDT)
Received: from debian.x201.phnet (183-81.62-81.cust.bluewin.ch [81.62.81.183])
	by mx.google.com with ESMTPS id r20sm927725wec.31.2011.06.23.08.43.44
	(version=TLSv1/SSLv3 cipher=OTHER);
	Thu, 23 Jun 2011 08:43:45 -0700 (PDT)
Message-ID: <4E035F2E.1080209@gmail.com>
Date: Thu, 23 Jun 2011 17:43:42 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.2.17) Gecko/20110606 Iceowl/1.0b2 Icedove/3.1.10
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: os-prober does not detect Windows if there is a /boot folder
	in the	Windows partition
References: <BANLkTimYbCUBZJJWF1Vp8+UfLqr4DqaegQ@mail.gmail.com>
In-Reply-To: <BANLkTimYbCUBZJJWF1Vp8+UfLqr4DqaegQ@mail.gmail.com>
X-Enigmail-Version: 1.1.2
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig041467D524D4DFCBB43C550E"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 74.125.82.169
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
X-List-Received-Date: Thu, 23 Jun 2011 15:43:50 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig041467D524D4DFCBB43C550E
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 13.06.2011 12:50, yannubuntu@gmail.com wrote:
> Dear all,
>
> do you know if this bug has been corrected in GRUB 1.99 ?
> https://bugs.launchpad.net/ubuntu/+source/grub2/+bug/796531
>
os-prober isn't part of GRUB but is maintained by debian-boot team
> Regards
> ~Yann
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig041467D524D4DFCBB43C550E
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk4DXy4ACgkQNak7dOguQgniPAD9GfCAT6Zns/S04ilPbY0zEmwf
WaRRr1xhI5itZrjB9NQA/1iqaPc3xWkSdknF2EvaoGsJjhuhl+Op/RvWiPyAor+b
=pTok
-----END PGP SIGNATURE-----

--------------enig041467D524D4DFCBB43C550E--

