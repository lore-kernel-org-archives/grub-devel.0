Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jK4lk-0003Ol-Ct
	for mharc-grub-devel@gnu.org; Thu, 02 Apr 2020 14:40:48 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:57655)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <olaf@aepfle.de>) id 1jK4ld-0003Nc-Qk
 for grub-devel@gnu.org; Thu, 02 Apr 2020 14:40:46 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <olaf@aepfle.de>) id 1jK4lc-0007Hm-Ns
 for grub-devel@gnu.org; Thu, 02 Apr 2020 14:40:41 -0400
Received: from mo6-p00-ob.smtp.rzone.de ([2a01:238:20a:202:5300::4]:11768)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <olaf@aepfle.de>) id 1jK4lc-0007EF-2S
 for grub-devel@gnu.org; Thu, 02 Apr 2020 14:40:40 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1585852837;
 s=strato-dkim-0002; d=aepfle.de;
 h=References:In-Reply-To:Message-ID:Subject:Cc:To:From:Date:
 X-RZG-CLASS-ID:X-RZG-AUTH:From:Subject:Sender;
 bh=H+fjmY/OoTKe0TgPWIb4n4/7Wv8p+4XeNTTo+ITpH98=;
 b=MhZoNOiQzgS9cy7vLHGX80HR4e7QeZh/tc/zs7G+F/tigO99tv1wjFy8qfCyqUMlZu
 QdXgU+oGPAJg8s46SY/nRbGwbv/AxTRb9Uuuozbg3fSr+6q3/MKmiLhqB1d8Sc2qrikC
 nX+9l1y5Z4jM/W/H5uB9QOEnWr/lDwAxI/hp/SplCd/1hLnKcJRcZE3YkHsJQ0LOWsdv
 ld0+46ClJH111DlzcMT+8ullAKOnVSDauvJLaMOw2sxxiJIhta0Z2TH5SauHzE3Y1XIS
 +ptPWhTydpp+CbFmdTCpORDuNLGhqdiPOwsTD8RnXvoVIBYzvoAVZ4+u+IhZrDUyQhtN
 piJA==
X-RZG-AUTH: ":P2EQZWCpfu+qG7CngxMFH1J+3q8wa/QED/SSGq+wjGiUC4AUztn93FPS2dyuZssK"
X-RZG-CLASS-ID: mo00
Received: from sender by smtp.strato.de (RZmta 46.2.1 DYNA|AUTH)
 with ESMTPSA id 204e5fw32IeZR3y
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
 (Client did not present a certificate);
 Thu, 2 Apr 2020 20:40:35 +0200 (CEST)
Date: Thu, 2 Apr 2020 20:40:28 +0200
From: Olaf Hering <olaf@aepfle.de>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: Thomas Frauendorfer <thomas.frauendorfer@gmail.com>, The development of
 GNU GRUB <grub-devel@gnu.org>
Subject: Re: does grub2 support proxy dhcp?
Message-ID: <20200402204028.3374598f.olaf@aepfle.de>
In-Reply-To: <20200402173949.wvl3wmznrsxk4db6@tomti.i.net-space.pl>
References: <20200330135435.4ef9490d.olaf@aepfle.de>
 <CAChj19PKz8uRcgtB3JgDAZZnUgD3g1wdui4ZRaAsCYuoPQBEgg@mail.gmail.com>
 <20200402173949.wvl3wmznrsxk4db6@tomti.i.net-space.pl>
X-Mailer: Claws Mail 2019.12.31 (GTK+ 2.24.32; x86_64-suse-linux-gnu)
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha256;
 boundary="Sig_/dzG6z6+2oS+sz4G/9=YIfWE"; protocol="application/pgp-signature"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a01:238:20a:202:5300::4
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 02 Apr 2020 18:40:47 -0000

--Sig_/dzG6z6+2oS+sz4G/9=YIfWE
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: quoted-printable

Am Thu, 2 Apr 2020 19:39:49 +0200
schrieb Daniel Kiper <dkiper@net-space.pl>:

> I use such configuration an UEFI platform and it works without any
> issue. However, pxelinux.0 above suggests that you are playing with
> legacy BIOS PC platform.

This may depend on the firmware.
With two BIOS systems grub does not load from the proxy DHCP.
In Hyper-V Gen2 UEFI VMs not even the bootfile is loaded from proxy DHCP.
I think my Dell laptop with UEFI does also not like proxy DHCP,
here the real DHCP server has to provide the TFTP server address?!

In the end I had to change my setup and removed the proxy DHCP from the net=
work.

Olaf

--Sig_/dzG6z6+2oS+sz4G/9=YIfWE
Content-Type: application/pgp-signature
Content-Description: Digitale Signatur von OpenPGP

-----BEGIN PGP SIGNATURE-----

iQIzBAEBCAAdFiEE97o7Um30LT3B+5b/86SN7mm1DoAFAl6GMZwACgkQ86SN7mm1
DoBB8w//TiSpMjuEHgbQdA82vHSY68rVT2a7YBxXDGXem+KsOXJFmJSYJ69M7N8R
Lwg2oXlz7Xy18VwdSaRcNPUVaDIsGNBDkzaWrRA1bj0u2pjbtxine0/UNcjJYDgi
g+Iq9fb511+8nWBE7TvbogJbLlAoK6xCTjgXTKhpmbEiOAaw7LZ6k45i3vSNngsT
+5vDzQIJ5F+rnlbT1pnS6ormUYmM4AJjmF9u5wnjZvv3+eQk4rEI6mVA8yzsWk2E
Uc0RecLYWksBOOjAwzKjtbGCv+YnqXQMtMLXP+C0rbzGLkwHW72X5+w7LmIP9P1x
5ETMUxLV/7T5Eg+1GhnLKz9bjRenhe9aszWvMo2bR6FmHAyFvtf5VS2fN2cPFpFd
p37FpU1aD5/8c61KffQJprYtjaf/UP4rXjVbO5LrZW5lQzlrrVYs8hhBb9d0Vngn
ixMaxQZAqlwNm8G8VHq4dLJMMss8ffTLWskDawCNBVZOHOHYnkODsiyD5YrMFAzA
JHuXlme4kFooDmsmqEqga0JuIuTOl5saE7u7BuuOS6+kipO9gYOeJEIpmrJlZO8p
7d6km2089Jw+aXVjSoJDNodLK290gGHGRdgAhWbN1TUmORx0B2lc3gnQvwRPQ9rz
VdeIkh8vcBkqOirZ+7Sip8J9QCjUuijNLw3FXO2z0u9FdGXiBE4=
=h/BJ
-----END PGP SIGNATURE-----

--Sig_/dzG6z6+2oS+sz4G/9=YIfWE--

