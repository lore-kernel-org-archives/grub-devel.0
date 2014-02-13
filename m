Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1WDsRB-0006nf-Vw
	for mharc-grub-devel@gnu.org; Thu, 13 Feb 2014 04:18:30 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:36303)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1WDsR1-0006Ui-Nf
	for grub-devel@gnu.org; Thu, 13 Feb 2014 04:18:28 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1WDsQq-0005TA-30
	for grub-devel@gnu.org; Thu, 13 Feb 2014 04:18:19 -0500
Received: from mail-ee0-x233.google.com ([2a00:1450:4013:c00::233]:47795)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1WDsQp-0005Sk-PB
	for grub-devel@gnu.org; Thu, 13 Feb 2014 04:18:07 -0500
Received: by mail-ee0-f51.google.com with SMTP id b57so4884697eek.10
	for <grub-devel@gnu.org>; Thu, 13 Feb 2014 01:18:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=UUdmNkcWUxaMMk5m1xlfIvIzSyQldvPEArXU3ocb/X8=;
	b=mUuVFAgSWnCxPubrXdrHR8hTxUFNdR7Fc8SfIlKtr62t5l1JuO9oPzmdadRAIM1vt2
	PJ9Wzw+uWgs+beYzllHhi0f2qAbloIFdzjhX0aamJlmYu3aZzlkIpyD2weGqzyBHxDrl
	hg8qT5O2sm9bn1nWz6bJXF/R27dmbpB5Isg0bSMhi+jA3d9gcPzKjmfl6vLvpJoaM4gD
	4dHVVOZGpg5Nlww+U19Fq3Uyw+kS2P7egmkQmmMtHG29CDb2k+rB3dstFlJbjOqg6Zun
	WTM6OU1ElKfXzUIb+nxuRCa2k+Kao+Ye3zZYaG0630TE9wK8z0Wb3ur8FDP0fWhZA1qO
	K2pg==
X-Received: by 10.15.90.203 with SMTP id q51mr707052eez.6.1392283086874;
	Thu, 13 Feb 2014 01:18:06 -0800 (PST)
Received: from [10.2.38.147] (public-docking-pat-hg-mapped-0021.ethz.ch.
	[195.176.110.86])
	by mx.google.com with ESMTPSA id v6sm4610894eef.2.2014.02.13.01.18.04
	for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Thu, 13 Feb 2014 01:18:05 -0800 (PST)
Message-ID: <52FC8DBD.7080603@gmail.com>
Date: Thu, 13 Feb 2014 10:17:49 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:24.0) Gecko/20100101 Icedove/24.2.0
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Drive not always detected with coreboot and GRUB 2 payload
References: <1392245158.4489.180.camel@mattotaupa>
In-Reply-To: <1392245158.4489.180.camel@mattotaupa>
X-Enigmail-Version: 1.6
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="wK48V7CtfCoihkHnGER3JEuGQ77XXleAT"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c00::233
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
X-List-Received-Date: Thu, 13 Feb 2014 09:18:28 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--wK48V7CtfCoihkHnGER3JEuGQ77XXleAT
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 12.02.2014 23:45, Paul Menzel wrote:
> On the GRUB command line interface, entering `ls` the drive is not
> shown.
Could you try repeated "ls"? Perhaps sth is problematic in hotplug logic
(ATA drives are always handled as hotplugged to avoid waiting fo spinup
of disks that we don't need)


--wK48V7CtfCoihkHnGER3JEuGQ77XXleAT
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlL8jcwACgkQmBXlbbo5nOu/QAD/TOnMELIzr3QtOjyGFU+EIlv+
0lXzB+UNuKEgU+MvYPsA/i8SpJJYKapjpEZjBexksojj/x5oukcguLBVcLrvvgOz
=8ELR
-----END PGP SIGNATURE-----

--wK48V7CtfCoihkHnGER3JEuGQ77XXleAT--

