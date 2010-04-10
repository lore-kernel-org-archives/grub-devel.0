Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1O0YZF-00045T-T0
	for mharc-grub-devel@gnu.org; Sat, 10 Apr 2010 07:09:37 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1O0YZE-00045E-74
	for grub-devel@gnu.org; Sat, 10 Apr 2010 07:09:36 -0400
Received: from [140.186.70.92] (port=39984 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1O0YZB-00044v-5Z
	for grub-devel@gnu.org; Sat, 10 Apr 2010 07:09:34 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1O0YYy-0006Ad-RK
	for grub-devel@gnu.org; Sat, 10 Apr 2010 07:09:22 -0400
Received: from mail-fx0-f212.google.com ([209.85.220.212]:51951)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1O0YYy-0006AY-Mm
	for grub-devel@gnu.org; Sat, 10 Apr 2010 07:09:20 -0400
Received: by fxm4 with SMTP id 4so3478079fxm.26
	for <grub-devel@gnu.org>; Sat, 10 Apr 2010 04:09:19 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=OvJNjV8D4F5Qogo/Wfm6irgFKeg7aYSzvBB/61KbwtM=;
	b=IFwQD6T83Vr9xb6Um96jmultZASzyvObPU9XauvCmSflTEcFzYH4TZwPuEAx6Ny3fK
	85bptm2LBKUpjfK4EsnPG10e6f3IGv8FO8NmohN3JqKmve/ZZmGTBgVznqLVwGy2Pshg
	ESo9XtipSN/A3CDqsQBvCML5gpyGRbX4SjRiE=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=DhpAOQP3GmeXbTi2MV2LEzLwOlUdnNV6PZSOvyzGw7kKGntNwU6+oX8n4D+6nhwBFl
	50TF5N8BKlwE15F7VgNgDmuf/S5iEL4oTMc6YDbiUX0X8vHJa6F0fcCmnvN2h/QjtTyS
	oMIAfZEA0uqMRNPxp8v6XpJ1U34aT81pryDMI=
Received: by 10.223.17.150 with SMTP id s22mr1259142faa.14.1270897759555;
	Sat, 10 Apr 2010 04:09:19 -0700 (PDT)
Received: from debian.bg45.phnet ([81.62.19.134])
	by mx.google.com with ESMTPS id 31sm4779488fkt.19.2010.04.10.04.09.18
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Sat, 10 Apr 2010 04:09:18 -0700 (PDT)
Message-ID: <4BC05C52.6010000@gmail.com>
Date: Sat, 10 Apr 2010 13:09:06 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla-Thunderbird 2.0.0.22 (X11/20091109)
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <alpine.GSO.2.00.1004091552240.164768@oretfbsg.ybpny>
	<106358413511036@192.168.2.69>
In-Reply-To: <106358413511036@192.168.2.69>
X-Enigmail-Version: 0.95.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig7FB95E3F7685B5017DD2B3B9"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: How to prepare an ISO 9660 CD for booting via GRUB ?
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 10 Apr 2010 11:09:36 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig7FB95E3F7685B5017DD2B3B9
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Thomas Schmitt wrote:
> Hi,
>
> me:
>  =20
>>> What about operating systems other than GNU/Linux
>>> and FreeBSD ?
>>>      =20
>
>  =20
I've tested it on FreeBSD and grub-mkrescue worked fine with xorrisofs
except:
1) you need to use gmake instead of make
2) libisofs/util.c: In function 'iso_iconv':
libisofs/util.c:116: warning: passing argument 2 of 'libiconv' from
incompatible pointer type
Changing
#define ICONV_CONST
to
#define ICONV_CONST const
fixed this warning


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig7FB95E3F7685B5017DD2B3B9
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org

iF4EAREKAAYFAkvAXF0ACgkQNak7dOguQgnn8wD/VZNu6+gAr9Z94b6K+zL9ErX4
+vRbHcz7lWTNAb7sAxcBAIZB5MhnOxWEKB6I0fXN7JHwEOtaRB8wv+RfyWJ4uUnQ
=LUbN
-----END PGP SIGNATURE-----

--------------enig7FB95E3F7685B5017DD2B3B9--


