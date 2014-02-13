Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1WDqHL-0008Jc-0Y
	for mharc-grub-devel@gnu.org; Thu, 13 Feb 2014 02:00:11 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:43069)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1WDqHD-0008EI-Nk
	for grub-devel@gnu.org; Thu, 13 Feb 2014 02:00:09 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1WDqH8-0007U9-9Y
	for grub-devel@gnu.org; Thu, 13 Feb 2014 02:00:03 -0500
Received: from mail-ea0-x22e.google.com ([2a00:1450:4013:c01::22e]:53280)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1WDqH8-0007U3-2C
	for grub-devel@gnu.org; Thu, 13 Feb 2014 01:59:58 -0500
Received: by mail-ea0-f174.google.com with SMTP id z10so1566299ead.19
	for <grub-devel@gnu.org>; Wed, 12 Feb 2014 22:59:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=J8tfa9RS28YQVUpj9SXk/Ru28Nm143q/b9ALlvCyXLo=;
	b=JoTOYwV6TuxopToxFl332QNC+BZfjffgnEsl71Plp26FO3XWBXITEm/19J1xPDueHe
	rqo4jtwfxpVFfXAzAqB/HCy3ZdzgaI3dg/jTF6CBN/mMSu5qsDOOtdQ3lxdhMy8znSDe
	+rcl5RFZqu3yXZwUJuDgOvGuJDreEtsjq2lLy7tKID5kFR8ueTM77RH7RLQDoBzEu7gw
	2/qnE+YDHXTrYYqF6SnRP9hiVxjzDVj2Blq+2NgbUfWkkIsL8xVm3bVWWGhV7zudpQYR
	reK/nYeVphA2IrPwymTGrYJ2eevx0tJZskIh+pF7Nz+AwmtcVFAho3rsSArBrlSOMI/I
	TlOg==
X-Received: by 10.15.99.201 with SMTP id bl49mr9301619eeb.53.1392274796688;
	Wed, 12 Feb 2014 22:59:56 -0800 (PST)
Received: from [192.168.42.92] (247-236.197-178.cust.bluewin.ch.
	[178.197.236.247])
	by mx.google.com with ESMTPSA id g1sm3336317eet.6.2014.02.12.22.59.52
	for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Wed, 12 Feb 2014 22:59:54 -0800 (PST)
Message-ID: <52FC6D66.7000902@gmail.com>
Date: Thu, 13 Feb 2014 07:59:50 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:24.0) Gecko/20100101 Icedove/24.2.0
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: Drive not always detected with coreboot and GRUB 2 payload
References: <1392245158.4489.180.camel@mattotaupa>
In-Reply-To: <1392245158.4489.180.camel@mattotaupa>
X-Enigmail-Version: 1.6
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="CQkRRGMrlPPO6SOQxBsJkKLxHjBNVcOtF"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c01::22e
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
X-List-Received-Date: Thu, 13 Feb 2014 07:00:09 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--CQkRRGMrlPPO6SOQxBsJkKLxHjBNVcOtF
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 12.02.2014 23:45, Paul Menzel wrote:
> Dear GRUB folks,
>=20
>=20
> using the Asus M2V-MX SE with coreboot and GRUB 2 as payload, sometimes=

> the attached hard drive is not detected. I was not able to figure out
> what the reason is, I just know that I did not experience that problem
> using SeaBIOS as a payload.
>=20
=46rom dmesg it looks like special driver (sata_via) is used for this. No=

idea why it wasn't a problem for SeaBIOS.
> The drive is connecting using the SATA interface but the board does not=

> support AHCI.
>=20
> On the GRUB command line interface, entering `ls` the drive is not
> shown.
>=20
> Please find the coreboot log of a boot where the drive was not detected=

> attached.
>=20
>=20
> Thanks,
>=20
> Paul
>=20
>=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>=20



--CQkRRGMrlPPO6SOQxBsJkKLxHjBNVcOtF
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlL8bWYACgkQmBXlbbo5nOsI5QD+JMn82pDDKEFnUNH13NcKFkFL
NCt7GZ9w5Za32+4DHgQBAKbo3qnLPgmBapQupy+9QOXthSH7za85BwosrDcGSCtA
=kTlI
-----END PGP SIGNATURE-----

--CQkRRGMrlPPO6SOQxBsJkKLxHjBNVcOtF--

