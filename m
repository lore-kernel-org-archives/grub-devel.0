Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OfbOT-00021S-16
	for mharc-grub-devel@gnu.org; Sun, 01 Aug 2010 12:28:09 -0400
Received: from [140.186.70.92] (port=48637 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OfbOP-0001XM-37
	for grub-devel@gnu.org; Sun, 01 Aug 2010 12:28:06 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1OfahA-000605-2h
	for grub-devel@gnu.org; Sun, 01 Aug 2010 11:43:26 -0400
Received: from mail-bw0-f41.google.com ([209.85.214.41]:39472)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1Ofah9-0005xq-UB
	for grub-devel@gnu.org; Sun, 01 Aug 2010 11:43:24 -0400
Received: by mail-bw0-f41.google.com with SMTP id 9so1781391bwz.0
	for <grub-devel@gnu.org>; Sun, 01 Aug 2010 08:43:23 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=dOFmiSW37m5Yxc/+Dhl9IyKqHB3ORmUb52rHmp2xNeg=;
	b=srHq0RhC2h/Kj1N/4RiSftLrBashd04pR9oK3WXGBeUt1iZZQp1lx7zodB8KsLOnLO
	2tj6zXSns+3RsIVlfoR1lGmVnR5hSdVp6H35GbEG29ErMLGVEF4D4zcWS6l7nHTrgcjc
	bEnIXixtX1xLQJ2J1qCi0VtegoG/HASGqTY+A=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=e6pwtUmUW0E7M0OP3f938XhM1ehpfdFtbz/4HDPJTPwabJEMic6Koay00q850oN6Ma
	w3h8PKNrP/82Tw3EOn4M1NnLR6/dqGDqXKOYs4rTaQGProRQbcZhG83JRRvmheIuDG0I
	VU7i8EKYmeoazw0XDdLXsaCwB0S82H0EnWZko=
Received: by 10.204.82.130 with SMTP id b2mr3313834bkl.12.1280677397604;
	Sun, 01 Aug 2010 08:43:17 -0700 (PDT)
Received: from debian.bg45.phnet (195-75.203-62.cust.bluewin.ch
	[62.203.75.195])
	by mx.google.com with ESMTPS id s17sm3309219bkx.18.2010.08.01.08.43.15
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Sun, 01 Aug 2010 08:43:16 -0700 (PDT)
Message-ID: <4C558332.4070603@gmail.com>
Date: Sun, 01 Aug 2010 16:22:42 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.1.10) Gecko/20100620 Icedove/3.0.5
MIME-Version: 1.0
To: grub-devel@gnu.org
References: <AANLkTinLC0w1Tvd9fiN2y6QiEiRtPSw032-ZyP6LaP=X@mail.gmail.com>
	<AANLkTinfT96Ce9N+Texb6J=KjH29L04SeU14cDGG6azU@mail.gmail.com>
In-Reply-To: <AANLkTinfT96Ce9N+Texb6J=KjH29L04SeU14cDGG6azU@mail.gmail.com>
X-Enigmail-Version: 1.0.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig270396F8DC082EBE8268EB13"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] ZFS "(dev)/foo@/" pathnames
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
X-List-Received-Date: Sun, 01 Aug 2010 16:28:07 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig270396F8DC082EBE8268EB13
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 07/30/2010 11:18 PM, Robert Millan wrote:
> Same patch with a bit of cleanup, and ChangeLog entry.
>
>  =20
Go ahead
> 2010/7/29, Robert Millan <rmh@gnu.org>:
>  =20
>> This patch is a proof of concept for solving the ZFS "(dev)/foo@/"
>> pathname problem at the lowest possible level: a small change in
>> grub_make_system_path_relative_to_its_root() propagates into
>> all the places in grub-install and grub-mkconfig that are affected
>> by the problem.
>>
>> It factors some of the code in my previous patch, so that it can be
>> reused to extract the zpool filesystem names.
>>
>> (It still needs some polish like adding function prototypes)
>>
>> Comments?
>>
>>    =20
>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> http://lists.gnu.org/mailman/listinfo/grub-devel
>>    =20


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig270396F8DC082EBE8268EB13
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAkxVgzIACgkQNak7dOguQglENgEAjgkXIpnTciwpjKxffJ5wABvX
QFOc6FkBePNvLR5EyOwBAIeaLAOWhYPKZmV57oHYeyFObRvHeMbf88kazV4hB3EF
=bgw/
-----END PGP SIGNATURE-----

--------------enig270396F8DC082EBE8268EB13--

