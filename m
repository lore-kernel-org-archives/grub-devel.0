Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OB74x-0005t0-T1
	for mharc-grub-devel@gnu.org; Sun, 09 May 2010 10:01:59 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1OB74w-0005s4-B8
	for grub-devel@gnu.org; Sun, 09 May 2010 10:01:58 -0400
Received: from [140.186.70.92] (port=36879 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OB74u-0005qo-In
	for grub-devel@gnu.org; Sun, 09 May 2010 10:01:57 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1OB74t-0000ye-1V
	for grub-devel@gnu.org; Sun, 09 May 2010 10:01:56 -0400
Received: from mail-bw0-f212.google.com ([209.85.218.212]:58952)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1OB74s-0000yU-R8
	for grub-devel@gnu.org; Sun, 09 May 2010 10:01:54 -0400
Received: by bwz4 with SMTP id 4so1372542bwz.26
	for <grub-devel@gnu.org>; Sun, 09 May 2010 07:01:53 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=cnyXP1gxbF2AXJh3wTkXkoSpoug0NGJ9bX0cr+ednMU=;
	b=NoSzm4eKJ2N7VcPMCj5dndIaDtk6a6eG4htNj6BKQIJpI7IwgfjVuDLzX9Q7Kbaifz
	au7SEu4zl+PO//2FwV6RoeppTUcho65ympTvvshrfZhn4r4ltBOqaPjwjkb+kXN2bZ3D
	gpuyG+LV1AQ3jFgyzfPOlx4tGwbckwcFkvhgA=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=RoON7s+ikTAjNb+kPqsa2NTJ/0GWrFuhJs1prTa2FzQuQpjRvdfIxvu1+zAp0iFLsA
	AhehWylCG0gqnrYM8lWnpbo+Ixf/MVjiRMVMhzAQhLLw73/FUIcqPgJYzNt3bVOWypNe
	huSZW5u23RacBJBbJPLgBDy/rt0ioWw7R1bB0=
Received: by 10.204.134.78 with SMTP id i14mr1648015bkt.41.1273413713834;
	Sun, 09 May 2010 07:01:53 -0700 (PDT)
Received: from debian.bg45.phnet (4-97.203-62.cust.bluewin.ch [62.203.97.4])
	by mx.google.com with ESMTPS id 13sm1250845bwz.15.2010.05.09.07.01.52
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Sun, 09 May 2010 07:01:53 -0700 (PDT)
Message-ID: <4BE6C049.2000108@gmail.com>
Date: Sun, 09 May 2010 16:01:45 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla-Thunderbird 2.0.0.22 (X11/20091109)
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <AANLkTina5mpGyO4qAFYYbWR6x2hGD8t8pa2PIxOquGOJ@mail.gmail.com>
In-Reply-To: <AANLkTina5mpGyO4qAFYYbWR6x2hGD8t8pa2PIxOquGOJ@mail.gmail.com>
X-Enigmail-Version: 0.95.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigE022846525523B812D95E992"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Adding support for top grub menu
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
X-List-Received-Date: Sun, 09 May 2010 14:01:58 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigE022846525523B812D95E992
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Jarno Suni wrote:
> I have many operating systems in my computer and I use a top grub menu
> in a separate partition to chainload boot loaders of  operating
> systems. I think that practice is not supported well. I have made the
> top menu by editing the grub.cfg of the dedicated partition manually.
> I could avoid manual editing of grub.cfg, if I could give the custom
> locations of what is currently read from /etc/grub.d/ and
> /etc/default/grub to grub-mkconfig as command line arguments. (I think
> I could use "mount --bind" already.)
>
>  =20
I don't understand what you're exactly saying but if you install
os-prober grub will discover other OS in update-grub.

--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enigE022846525523B812D95E992
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org

iF4EAREKAAYFAkvmwE8ACgkQNak7dOguQgm/JQD/Xa/94U/gZTMspyV1T+SKuDz6
D7TyN7CTxclttEGXAysA/1oDx3Cu8BI8yUuRbhVJ9haQlxnotWWJbw3p7uN15mJh
=LCD/
-----END PGP SIGNATURE-----

--------------enigE022846525523B812D95E992--


