Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1QCazT-0007KS-J1
	for mharc-grub-devel@gnu.org; Wed, 20 Apr 2011 13:14:59 -0400
Received: from eggs.gnu.org ([140.186.70.92]:41681)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1QCazR-0007JZ-MA
	for grub-devel@gnu.org; Wed, 20 Apr 2011 13:14:58 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1QCazQ-0006dS-Ll
	for grub-devel@gnu.org; Wed, 20 Apr 2011 13:14:57 -0400
Received: from mail-ww0-f49.google.com ([74.125.82.49]:48788)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1QCazQ-0006dO-Gr
	for grub-devel@gnu.org; Wed, 20 Apr 2011 13:14:56 -0400
Received: by wwb39 with SMTP id 39so959226wwb.30
	for <grub-devel@gnu.org>; Wed, 20 Apr 2011 10:14:55 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:message-id:date:from:user-agent:mime-version:to
	:subject:references:in-reply-to:x-enigmail-version:content-type;
	bh=o3H3fq+QRkIc1tei01q9wyxMRq4cssJ4qci3Mu/RENQ=;
	b=rKkwwtO1CxKIBTuLjtLlj2cnaEtOISqohDmS7StlXFZCPBYxJUCyMVLfSwHPiUKR3Q
	uoItMIVf2pzk3vN1ShmYALFp8qyg/jB1IRfu4g2MNiykz6vBdxdh6So8c/R7jsaNsmcP
	H1g/Qbmb/Z1dd4vxrTDY+gnPH5dweTCw3Cfnc=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=XqiEO0hSf6Av09u6JwwYEP9LuFeyDdIfNhjoweWlpa7e+pmjEb3kxVA/QjkVqQQSX8
	I6feFSr8Bs+JzYmPFL8KutKjjGgtUXHL92A9YTZ6oGTUdCRwCkUv99iwSBd5CBEUvRcO
	EcdvxRUBcE4EKFOvv11UaPNWCcvlv0ilh/50I=
Received: by 10.216.239.67 with SMTP id b45mr1056045wer.44.1303319695529;
	Wed, 20 Apr 2011 10:14:55 -0700 (PDT)
Received: from debian.x201.phnet (gprs21.swisscom-mobile.ch [193.247.250.21])
	by mx.google.com with ESMTPS id n2sm567248wej.22.2011.04.20.10.14.53
	(version=TLSv1/SSLv3 cipher=OTHER);
	Wed, 20 Apr 2011 10:14:54 -0700 (PDT)
Message-ID: <4DAF148A.7070309@gmail.com>
Date: Wed, 20 Apr 2011 19:14:50 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.2.15) Gecko/20110402 Iceowl/1.0b2 Icedove/3.1.9
MIME-Version: 1.0
To: "KESHAV P.R." <skodabenz@gmail.com>, 
	The development of GRUB 2 <grub-devel@gnu.org>
Subject: Re: [gnu-prog-discuss] GRUB 1.99~rc2 released
References: <4DAE8F8B.40801@gmail.com> <87aaflxlb6.fsf@rho.meyering.net>
	<4DAEF003.2040408@gmail.com>
	<BANLkTin+f-=ya4mRMPMvfUO6gRO_gnfHdw@mail.gmail.com>
	<4DAF02BE.7020409@gmail.com>
	<BANLkTik=ft41-6JTqiR30PbFe6oAe7fSjw@mail.gmail.com>
In-Reply-To: <BANLkTik=ft41-6JTqiR30PbFe6oAe7fSjw@mail.gmail.com>
X-Enigmail-Version: 1.1.2
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigF9937D946D6CABFA7D709A55"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 74.125.82.49
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 20 Apr 2011 17:14:58 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigF9937D946D6CABFA7D709A55
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable


> So, is btrfs natively supported by grub2 now?
Yes
>  And please update bzr
> experimental branch also, with the block_io and non-512 byte sector
> support if possible. Thanks in advance
Take a deep breath and remember that people aren't paid for this. It
will land there when it will. Not sooner.



--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enigF9937D946D6CABFA7D709A55
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk2vFIoACgkQNak7dOguQglHYgD/XnmXI8jLKceyC9BiGiGQBGD8
+5rMqg5flEMmW3yMB1MA/2D+YzXyYw1zJ/yWViLYJjJT4RwXHETzSoaVYB6Qokpm
=c6Dq
-----END PGP SIGNATURE-----

--------------enigF9937D946D6CABFA7D709A55--

