Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Py1JM-00059J-1e
	for mharc-grub-devel@gnu.org; Fri, 11 Mar 2011 07:19:16 -0500
Received: from [140.186.70.92] (port=56935 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Py1JJ-00059A-Ig
	for grub-devel@gnu.org; Fri, 11 Mar 2011 07:19:14 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Py1JI-0005yf-FB
	for grub-devel@gnu.org; Fri, 11 Mar 2011 07:19:13 -0500
Received: from mail-ey0-f169.google.com ([209.85.215.169]:46937)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Py1JI-0005yL-Ai
	for grub-devel@gnu.org; Fri, 11 Mar 2011 07:19:12 -0500
Received: by eyh6 with SMTP id 6so929853eyh.0
	for <grub-devel@gnu.org>; Fri, 11 Mar 2011 04:19:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:message-id:date:from:user-agent:mime-version:to
	:subject:references:in-reply-to:x-enigmail-version:content-type;
	bh=fji8MRbyxYaWkglnhsZhCtQQhwzsCaeDzEnVpwZou1c=;
	b=QjZmz8MNXaD2yV6qL5Ij4r7I4AYr5UuEWeSM6q+ImqJXpg1zkAVX2wGhmInyIEr6SN
	Sl7J5Dbj6Ya/S2d5BsuaMy6cZR9CTAgo5nS6WJJSXdd5RXQCd5zw6hCbW8oZIP+c+W3u
	EEg9EdhOKY8vIaD7hAt6vTHp6DIrCuXauTHNc=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=djfDwzth/WBJkqqOrvsXqfedyV6rgoNgmDlJKxDL8wSKhFygQW9d55EEX2q9nxdI6T
	tUtAA0P9trXCEWfrHboHt+M2VfyHZMKdL65+v1nbzi7ul1Df5bpuM1atZO7ahPOKWOKI
	JsYYjXmX9jyzCR4dequ1tvwlHAvo263Li2EQk=
Received: by 10.213.28.69 with SMTP id l5mr1602529ebc.77.1299845948008;
	Fri, 11 Mar 2011 04:19:08 -0800 (PST)
Received: from debian.x201.phnet (gprs37.swisscom-mobile.ch [193.247.250.37])
	by mx.google.com with ESMTPS id
	t50sm3406605eeh.18.2011.03.11.04.19.06
	(version=TLSv1/SSLv3 cipher=OTHER);
	Fri, 11 Mar 2011 04:19:06 -0800 (PST)
Message-ID: <4D7A1329.6060909@gmail.com>
Date: Fri, 11 Mar 2011 13:18:49 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.1.16) Gecko/20110303 Icedove/3.0.11
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <AANLkTi=OW219tTY=Lg++4=4MXfjjtx3=Q_XR9=4=2A6r@mail.gmail.com>
In-Reply-To: <AANLkTi=OW219tTY=Lg++4=4MXfjjtx3=Q_XR9=4=2A6r@mail.gmail.com>
X-Enigmail-Version: 1.0.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigFBBF38625DA417479F65EB69"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.215.169
Subject: Re: Hybrid MBR support in GRUB2!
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
X-List-Received-Date: Fri, 11 Mar 2011 12:19:14 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigFBBF38625DA417479F65EB69
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable


> Is something like this already possible today, in ways I haven't
> discovered?
Have a look at gptsync command in GRUB.

--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enigFBBF38625DA417479F65EB69
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk16EzAACgkQNak7dOguQglsJgEAlNA+l66s4YvWsjMPSOmalgx5
j7uIbc1hxtASmpgsss8A/09n5TIcJzzAlYEzPmT48vtG0SdbqKaNALOC+Oee9Fs6
=icHN
-----END PGP SIGNATURE-----

--------------enigFBBF38625DA417479F65EB69--

