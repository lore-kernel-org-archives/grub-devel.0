Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1ParBb-0004ye-8V
	for mharc-grub-devel@gnu.org; Thu, 06 Jan 2011 09:51:31 -0500
Received: from [140.186.70.92] (port=57246 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1ParBN-0004Yf-Ii
	for grub-devel@gnu.org; Thu, 06 Jan 2011 09:51:30 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Par5l-0005x5-4U
	for grub-devel@gnu.org; Thu, 06 Jan 2011 09:45:29 -0500
Received: from mail-bw0-f41.google.com ([209.85.214.41]:59635)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Par5k-0005ww-Rf
	for grub-devel@gnu.org; Thu, 06 Jan 2011 09:45:29 -0500
Received: by bwz16 with SMTP id 16so19046516bwz.0
	for <grub-devel@gnu.org>; Thu, 06 Jan 2011 06:45:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:cc:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=HlxYQQwJXaW39jXjWUg/M0vAE727qLj6jrU+FdAEsCY=;
	b=jfpQD/HiMBiCD7F5t+UhK8Tt085R7tmHV6GgC2C2ygZxcSIWJqwqYr3BLqshf+SOcB
	Ak6+XX4LzVZz1gwRe0hXrrF0PqAE6cKrTEJflKmIRlhRYKHO13ro8XBgrVMNQOhjSmB/
	yXBznRFiskMpBjBN7sykgQE3gEdrZ0bDx024I=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:cc:subject
	:references:in-reply-to:x-enigmail-version:content-type;
	b=PwoKY28GZ6H3ryYsxRDj4aeIZ8gi9ykZOk+WpL6kktNhJvYI949VVsvWkEwN4I3F2u
	oiFuVgshw5D6BcUmx5HuT9RKGAK0XDdRdV7ro7h3v9Qnoe2GABgJiyxmP+6RCLMLE/W0
	kA3qjDpuI4zSI4ot7Wzj8RATNs51SZiikw9dY=
Received: by 10.204.113.75 with SMTP id z11mr1654274bkp.90.1294325127848;
	Thu, 06 Jan 2011 06:45:27 -0800 (PST)
Received: from debian.bg45.phnet (gprs21.swisscom-mobile.ch [193.247.250.21])
	by mx.google.com with ESMTPS id 12sm13476461bki.7.2011.01.06.06.45.25
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Thu, 06 Jan 2011 06:45:26 -0800 (PST)
Message-ID: <4D25D571.2050407@gmail.com>
Date: Thu, 06 Jan 2011 15:45:05 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.1.16) Gecko/20101226 Icedove/3.0.11
MIME-Version: 1.0
To: Mario Limonciello <Mario_Limonciello@Dell.com>
References: <4D24A00C.1010100@Dell.com>
In-Reply-To: <4D24A00C.1010100@Dell.com>
X-Enigmail-Version: 1.0.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigDADC99CE0FB2C6A47141DA4E"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Cc: "grub-devel@gnu.org" <grub-devel@gnu.org>
Subject: Re: [PATCH] Explicitly build msdos partition support into EFI
	executables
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
X-List-Received-Date: Thu, 06 Jan 2011 14:51:30 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigDADC99CE0FB2C6A47141DA4E
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 01/05/2011 05:45 PM, Mario Limonciello wrote:
> Hi:
>
> Currently EFI executables don't include part_msdos or vfat support by
> default.  This means that EFI executables can only be launched
> directly from ISO9660 filesystems.  The attached patch explicitly adds
> part_msdos and vfat so that the rest of the GRUB files can be found on
> other devices, such as USB keys.
>
grub-mkrescue is only for creating ISOs. If you need to install to HDD
please use grub-install. For custom EFI executables use grub-mkimage
> Thanks,
>
> --=20
> *Mario Limonciello*
> Linux Engineer
> *Dell* | OS Engineering


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enigDADC99CE0FB2C6A47141DA4E
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk0l1XEACgkQNak7dOguQgmlzgEAm/HFcY9BAancxWhG4rfzmnkK
mcaMDSey15R9SpaAdtgBAJ6E5G/Y1bBIcnUj61uKkoPkuLCqIONYykRFXotdNtV8
=jBN5
-----END PGP SIGNATURE-----

--------------enigDADC99CE0FB2C6A47141DA4E--

