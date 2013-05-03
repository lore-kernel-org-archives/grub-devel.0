Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UYEUw-0002Ud-2q
	for mharc-grub-devel@gnu.org; Fri, 03 May 2013 07:49:58 -0400
Received: from eggs.gnu.org ([208.118.235.92]:40232)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1UYEUo-0002Sw-Jp
	for grub-devel@gnu.org; Fri, 03 May 2013 07:49:55 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1UYEUk-00007F-0c
	for grub-devel@gnu.org; Fri, 03 May 2013 07:49:50 -0400
Received: from mail-ea0-x232.google.com ([2a00:1450:4013:c01::232]:52202)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1UYEUj-000071-QY
	for grub-devel@gnu.org; Fri, 03 May 2013 07:49:45 -0400
Received: by mail-ea0-f178.google.com with SMTP id m14so732921eaj.9
	for <grub-devel@gnu.org>; Fri, 03 May 2013 04:49:44 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=x-received:message-id:date:from:user-agent:mime-version:to:subject
	:x-enigmail-version:content-type;
	bh=jvZ/txbxVxSbtXhIjISg/WMmQrP2vt8/y3LsdjOouow=;
	b=uBmILuQ2WNMtFV8AOnuTLYOwUkG4/leRc3MeOPXb1B/40OFghxoxFC55lIUiWj1HXl
	uLFZkRwe7EHrwVP1Js+AI6Tt+Qgy9hjhfcMxl/VvIZz09XoSueMKa+/3DQXC6TdWXqT2
	4tXG5fcaFCMxltFVo7+g7eKaAiX1ClkF7wn2pMMRbaimUDeG+mpRveyt22qVKJQ8Wl0e
	zM8s4y7gCZEk9zxrg/cBVBuVrk20Fe4WamhJgxrMjydxhC92ry9V4bnuA0gYEUuC7N8j
	yjvq9tPgWDqS610+0qRD5QJaJqfSFdABllbVc3rtmkyd5exAXZV+3KX5PwEbXvcgu8+6
	17dQ==
X-Received: by 10.15.23.133 with SMTP id h5mr8186674eeu.12.1367581784935;
	Fri, 03 May 2013 04:49:44 -0700 (PDT)
Received: from debian.x201.phnet (245-188.1-85.cust.bluewin.ch. [85.1.188.245])
	by mx.google.com with ESMTPSA id w43sm8898453eeg.14.2013.05.03.04.49.43
	for <multiple recipients>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Fri, 03 May 2013 04:49:44 -0700 (PDT)
Message-ID: <5183A44E.3070102@gmail.com>
Date: Fri, 03 May 2013 13:49:34 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0.12) Gecko/20130116 Icedove/10.0.12
MIME-Version: 1.0
To: Leif Lindholm <leif.lindholm@linaro.org>, 
	The development of GRUB 2 <grub-devel@gnu.org>, tim.lists@majoroak.f2s.com
Subject: RISC OS port
X-Enigmail-Version: 1.4.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigB3561DDE7FFB5794BCE9E61F"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c01::232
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
X-List-Received-Date: Fri, 03 May 2013 11:49:55 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigB3561DDE7FFB5794BCE9E61F
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Hello, all. When writing tests for GRUB I've noticed that 'acorn'
partition table wasn't testes at all, digging deeper I found out that it
was part of RISC OS port proposed by Timothy Baldwin in 2005. I haven't
looked through complete port yet but what is its target machine and
would there be benefits of resurecting those patches on top of current
ARM patches?


--------------enigB3561DDE7FFB5794BCE9E61F
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAlGDpFYACgkQNak7dOguQglqKAD+OB8SGy4+Oss2NmoBw6yiubcm
Pij3Woq46GxgtEM3l2oA+gMmokGPNan1FOC11Q3W+/+qchdyutAsgURB6vXWjvOE
=Cc25
-----END PGP SIGNATURE-----

--------------enigB3561DDE7FFB5794BCE9E61F--

