Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fqgDh-000497-16
	for mharc-grub-devel@gnu.org; Fri, 17 Aug 2018 10:59:21 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:42918)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <ionic@ionic.de>) id 1fqgDe-00047B-H6
	for grub-devel@gnu.org; Fri, 17 Aug 2018 10:59:19 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <ionic@ionic.de>) id 1fqgDZ-0004UG-Fe
	for grub-devel@gnu.org; Fri, 17 Aug 2018 10:59:18 -0400
Received: from ionic.de ([87.98.244.45]:47039 helo=mail.ionic.de)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <ionic@ionic.de>) id 1fqgDY-0004Sn-QR
	for grub-devel@gnu.org; Fri, 17 Aug 2018 10:59:13 -0400
Received: from [10.20.40.5] (178.162.222.163.adsl.inet-telecom.org
	[178.162.222.163])
	by mail.ionic.de (Postfix) with ESMTPSA id 03F3C4F01033
	for <grub-devel@gnu.org>; Fri, 17 Aug 2018 14:59:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=ionic.de; s=default;
	t=1534517948; bh=vCe0WBYkh2se+Gs5g/QFi31O9DxBgUqfxXSmnZZQODM=;
	h=To:From:Subject:Date:From;
	b=eRQomo66N/cLDwAzJJJBEVuGwDmk4b2p9Erh2uymPb2XJIYCbFTk+m4t5fnwOpxBi
	WNuvkzj+Ur4Br+jG8X9oDbYJckxYcYajPuwGg5vV2yN8lSBj/oLItcRvUG1YcuMcHi
	p/WsgPSPHoEodoVX3tsTVUEgwC+9OMgSpsiZkSIE=
To: grub-devel@gnu.org
From: Mihai Moldovan <ionic@ionic.de>
Openpgp: preference=signencrypt
Autocrypt: addr=ionic@ionic.de; prefer-encrypt=mutual; keydata=
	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
	aN4g9wnF
Subject: Legacy Firmware/INT 13H supporting >512 byte sectors?
Message-ID: <171d135e-4f54-5253-e06c-60d09b64e7aa@ionic.de>
Date: Fri, 17 Aug 2018 16:59:06 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:52.0) Gecko/20100101
	Thunderbird/52.5.2
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="uotOgTkpv41u7vqwrrRh2AkYIWKm59S0G"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 87.98.244.45
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 17 Aug 2018 14:59:19 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--uotOgTkpv41u7vqwrrRh2AkYIWKm59S0G
Content-Type: multipart/mixed; boundary="ZNZJlDwZMCpa0BbTkyEN0FtmlZ9VCtRrL";
 protected-headers="v1"
From: Mihai Moldovan <ionic@ionic.de>
To: grub-devel@gnu.org
Message-ID: <171d135e-4f54-5253-e06c-60d09b64e7aa@ionic.de>
Subject: Legacy Firmware/INT 13H supporting >512 byte sectors?

--ZNZJlDwZMCpa0BbTkyEN0FtmlZ9VCtRrL
Content-Type: text/plain; charset=utf-8
Content-Language: en-US
Content-Transfer-Encoding: quoted-printable

Hi


Just a quick question: did anyone ever come up a BIOS firmware that suppo=
rts
sector sizes higher than 512 bytes (say 4096 bytes)?



Mihai


--ZNZJlDwZMCpa0BbTkyEN0FtmlZ9VCtRrL--

--uotOgTkpv41u7vqwrrRh2AkYIWKm59S0G
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Comment: Using GnuPG with Thunderbird - http://www.enigmail.net/

iQIzBAEBCgAdFiEEbhHQj3UzgcdE8cg8H9Yu2W4lOocFAlt24roACgkQH9Yu2W4l
Oofy6RAAm2y1VkLUnvVBJQn1mvR4BDpO2US8pIKAkRFVM7rRfJC8QOUckS5ddPIo
UAVcRlKlKd9pgBO4WCiH/R5ueJTylqIEacE84cUUEFEduzNUDCldKCQZPTqrXUm3
ve+nVPaOqI8p1NutwUTdhIyK19y5Iak9oT9wwK3LZuhJTz1B6+sI/0/TAsy9WtMs
96RmnwnBVCHunxxJF/KMDi5yl/gkNh9TN6QkXebnb/IOWLrxGbDTVZgzN6W7CxvP
PsPpUyeGTU5lov49D4H2dQISQwKK0E3Hzw7fU8/asboE9gqIgQI5eNOW42TXgXbd
NxNY+6HRWEsrD7AnG6bsKOuPZl1GO9L95Ta9Z4qlJxK7v7FA+DG0HLeRu29YO/TQ
NLkXDek8Gaka7LCu5bPIQ+S4UodPa1ly7dq2gaI8/UTvAXidfECdtGDNvPQOKziG
lSZVMvsAHyRrIUiNUumJgm+ukzaF3XBj2JpGdT+49eF0VHruaXcoaxmm6bJ4Xil7
fl3wynU43Y22pkvcfhWgobHIinhFPYXe2h5tk1qr/SrY1Tm3FQ3MHuV9ry8sEsuB
dHtaiAQuUDmTKWJY7hMYc1PiFJlE57p5j9FsU2oYEXqbPeG1H0jvwnHr+qwnYbMQ
4BegZGetS1uOimGnX04c0zsWQ5WeWwt2WSXtL8wGQP7TxPniE6g=
=kXUS
-----END PGP SIGNATURE-----

--uotOgTkpv41u7vqwrrRh2AkYIWKm59S0G--

