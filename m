Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jLM5e-0001sW-E7
	for mharc-grub-devel@gnu.org; Mon, 06 Apr 2020 03:22:38 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:55764)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <olaf@aepfle.de>) id 1jLM5b-0001qk-5C
 for grub-devel@gnu.org; Mon, 06 Apr 2020 03:22:37 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <olaf@aepfle.de>) id 1jLM5a-0001hW-5R
 for grub-devel@gnu.org; Mon, 06 Apr 2020 03:22:35 -0400
Received: from mo6-p01-ob.smtp.rzone.de ([2a01:238:20a:202:5301::4]:34404)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <olaf@aepfle.de>) id 1jLM5Z-0001dG-Lx
 for grub-devel@gnu.org; Mon, 06 Apr 2020 03:22:34 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1586157751;
 s=strato-dkim-0002; d=aepfle.de;
 h=References:In-Reply-To:Message-ID:Subject:Cc:To:From:Date:
 X-RZG-CLASS-ID:X-RZG-AUTH:From:Subject:Sender;
 bh=VxyNma5WfCww5LaJA+ijMCIl36fhYa6sw9iqVHNuu24=;
 b=elPatMp6O6RCBDJLaRVa2LGXi4Lep45KJA9+kQ3TesBX8OOp9/1ivaL4/A4tv1PB8B
 U8mcmuhcORkpJukJUK0nlOjMfQGbDPsftJWxVV85LJAl+vTMctGBTWkFMm27isIdHc8x
 18kr1jJl4LXv/EJ1sCX/agII8/F4c10B7gmMe8IS0c/1usht7WI9wCcbvE4OcvxWAkMW
 7ahUj0VOWQibBnbIAsmLulCbqDJrOgsNPfRHw7FsGh/41BKhNhoVpclxn5svq3qf/LFR
 +6usTjf7NEw3mRMOnP9czhjUm1g/YDRlnHLoJwqCxqOfd+ntOUVxCa9tLIUDL/6VhgqX
 ec5w==
X-RZG-AUTH: ":P2EQZWCpfu+qG7CngxMFH1J+3q8wa/QED/SSGq+wjGiUC4AUztn93FPS2dyuYMluXQ=="
X-RZG-CLASS-ID: mo00
Received: from sender by smtp.strato.de (RZmta 46.2.1 DYNA|AUTH)
 with ESMTPSA id 204e5fw367MVa05
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
 (Client did not present a certificate);
 Mon, 6 Apr 2020 09:22:31 +0200 (CEST)
Date: Mon, 6 Apr 2020 09:22:29 +0200
From: Olaf Hering <olaf@aepfle.de>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: Thomas Frauendorfer <thomas.frauendorfer@gmail.com>, The development of
 GNU GRUB <grub-devel@gnu.org>
Subject: Re: does grub2 support proxy dhcp?
Message-ID: <20200406092229.10ba86f7.olaf@aepfle.de>
In-Reply-To: <20200403155541.3xxkfuqiroxdmhjg@tomti.i.net-space.pl>
References: <20200330135435.4ef9490d.olaf@aepfle.de>
 <CAChj19PKz8uRcgtB3JgDAZZnUgD3g1wdui4ZRaAsCYuoPQBEgg@mail.gmail.com>
 <20200402173949.wvl3wmznrsxk4db6@tomti.i.net-space.pl>
 <20200402204028.3374598f.olaf@aepfle.de>
 <20200403155541.3xxkfuqiroxdmhjg@tomti.i.net-space.pl>
X-Mailer: Claws Mail 2019.12.31 (GTK+ 2.24.32; x86_64-suse-linux-gnu)
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha256;
 boundary="Sig_/9P+PuXH1D.fLDzLPQRvlh.N"; protocol="application/pgp-signature"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a01:238:20a:202:5301::4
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
X-List-Received-Date: Mon, 06 Apr 2020 07:22:37 -0000

--Sig_/9P+PuXH1D.fLDzLPQRvlh.N
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: quoted-printable

Am Fri, 3 Apr 2020 17:55:41 +0200
schrieb Daniel Kiper <dkiper@net-space.pl>:

> Could you send me your config file with proxy DHCP?

I do not have it anymore, the proxy DHCP host is gone, the main DHCP host d=
oes now also TFTP.

Olaf

--Sig_/9P+PuXH1D.fLDzLPQRvlh.N
Content-Type: application/pgp-signature
Content-Description: Digitale Signatur von OpenPGP

-----BEGIN PGP SIGNATURE-----

iQIzBAEBCAAdFiEE97o7Um30LT3B+5b/86SN7mm1DoAFAl6K2LYACgkQ86SN7mm1
DoD+LA//fpAQyUb0egzY3cSN0Xncj+JnuW0MyqzZpDs2nUYMXtXG+3phDnYgU1aq
ZOflK5vG+XLw5m2QeCq1MkdNvV1jYspTPDZbBOo6omcxOvmIc/TFep2QiAFivOVQ
Fs8nXX+m4qPSe9atwK1noyVTnXHhC6WcBLbMpf+zpwG0MW5G4aUMgmANTHefRnG7
omsZfMqCJcNYysBI95hV4sNDTM8pZCdlMauayNScWOpPrxxGESwO7NylvG4SKzww
YQGdlXw5uqk8/WQ7hVRArTZS6p81EGLD0ZuYZURiZF7LgElVBzTN8Zshb1MRcTml
Fv2Xiw64IWsIY/Jngx+CIkVDXLu5If3QwxpX4xHcBioroHyFB2q9MQZMUvIhEJW6
vG2562Et+XumvBTRSl66CSql2S9Z7I9+GmQJZ8GjJBIT9EnuaGIQVdkKQU+/zlYp
orCLNsYth19okDd0kHhEQm6Rj7XIcJ15OGh7XKPWXJoC0kqDOfdnRvvK26igW+rG
XicRkRGkK7g0jff4zzkIgXDaonP43e0sg+dy5zW0mZPitZ00UCf3+pAIKs18VK7u
AI0e3L6GxOSoIfXhpfZ9B2gjJCrtVYrLHdgdsWo1YLbxvRWHpXv3X0E/K6o9bY8B
v0qaI5y3mjDyeC9Syz1aYl0IrEW7lR8gQ0MGnuGR0IfBa9UYNYk=
=2EEW
-----END PGP SIGNATURE-----

--Sig_/9P+PuXH1D.fLDzLPQRvlh.N--

