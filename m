Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PCV57-0001rK-Ou
	for mharc-grub-devel@gnu.org; Sun, 31 Oct 2010 06:24:09 -0400
Received: from [140.186.70.92] (port=35274 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PCV51-0001r2-7i
	for grub-devel@gnu.org; Sun, 31 Oct 2010 06:24:08 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1PCV4w-0005n7-0H
	for grub-devel@gnu.org; Sun, 31 Oct 2010 06:24:03 -0400
Received: from mail-ey0-f169.google.com ([209.85.215.169]:53177)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1PCV4v-0005mx-Ry
	for grub-devel@gnu.org; Sun, 31 Oct 2010 06:23:57 -0400
Received: by eydd26 with SMTP id d26so2424459eyd.0
	for <grub-devel@gnu.org>; Sun, 31 Oct 2010 03:23:56 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=MuJGkeXtBir7aUAmDlaSBvcRb1k+GiZNIh7+USZlxF8=;
	b=NDOudRV3bmIJMPmmkgBHk34a5Q9mOn5A6cQatY7sqJa9nbvt2gMRd1k2sBnbGa0jnM
	TghF+jtYu2OTAaFNE2i/zFiMCYvYpLHx+rXOxj7x0xMobxB/DuoAgOuSpYkl+j0TiR5v
	NfK5nyxBXzJEH52yeKBzd4tePw2L161/rMU+M=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=BCj4U0eKUzN2S+AQHhS8Q6RATcc5kpiapGn75j7ma32ulqPb3CiPk6qnDHHbJooSkp
	jGKqAIdIie3s0kgIQyGxkDAGXTN2r4YFMLg629KdPqglwIn0HfinqwcXEjw5OvtSKPOS
	kQ0Eef7Fel6OD+50cemAnGVGTBfJwk1DaaGqw=
Received: by 10.213.20.66 with SMTP id e2mr3855435ebb.97.1288520634947;
	Sun, 31 Oct 2010 03:23:54 -0700 (PDT)
Received: from debian.bg45.phnet (83-163.203-62.cust.bluewin.ch
	[62.203.163.83])
	by mx.google.com with ESMTPS id x54sm3250687eeh.23.2010.10.31.03.23.52
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Sun, 31 Oct 2010 03:23:53 -0700 (PDT)
Message-ID: <4CCD43AD.9010606@gmail.com>
Date: Sun, 31 Oct 2010 11:23:41 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.1.14) Gecko/20101026 Icedove/3.0.9
MIME-Version: 1.0
To: grub-devel@gnu.org
References: <4CCCFD24.80401@sloservers.com>
In-Reply-To: <4CCCFD24.80401@sloservers.com>
X-Enigmail-Version: 1.0.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig49B6676E79CC88BE6351E236"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Support for solaris and freebsd GPT partition types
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
X-List-Received-Date: Sun, 31 Oct 2010 10:24:08 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig49B6676E79CC88BE6351E236
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 10/31/2010 06:22 AM, Rick wrote:
> Hello,
>
> A while back, I tried installing GRUB on a FreeBSD GPT system.  GRUB
> only installs to bios-boot partitions and while I could have changed th=
e
> freebsd-boot partition type on my system, I wanted GRUB to recognize
> freebsd-boot partition types instead.  I made some simple patches to
> allow GRUB to install to freebsd-boot and solaris-boot partition types.=

>
> I've attached the patches if somebody wants to merge them in (or tell m=
e
> why this is a bad idea)  :)
>
>  =20
These types weren't reserved by us and blindly using them without
consulting the ones who reserved it is just squatting and can create any
kind of conflict.
> -Rick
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



--------------enig49B6676E79CC88BE6351E236
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAkzNQ7QACgkQNak7dOguQgm5mgD+NYb5Nn/g94h3sr3JGO28X8+A
GGPjS3SfV9QQFkbZr5gA/3l4orllAhc9B2CPyVEjaCnJAV1LKe+mKEYaX9oRxgxL
=Icuh
-----END PGP SIGNATURE-----

--------------enig49B6676E79CC88BE6351E236--

