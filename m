Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jCi5s-0006GX-GN
	for mharc-grub-devel@gnu.org; Fri, 13 Mar 2020 07:03:08 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:50491)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <olaf@aepfle.de>) id 1jCi5p-0006G2-Iz
 for grub-devel@gnu.org; Fri, 13 Mar 2020 07:03:06 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <olaf@aepfle.de>) id 1jCi5o-0002HV-FC
 for grub-devel@gnu.org; Fri, 13 Mar 2020 07:03:05 -0400
Received: from mo6-p00-ob.smtp.rzone.de ([2a01:238:20a:202:5300::12]:30400)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <olaf@aepfle.de>) id 1jCi5n-00028e-Q5
 for grub-devel@gnu.org; Fri, 13 Mar 2020 07:03:04 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1584097380;
 s=strato-dkim-0002; d=aepfle.de;
 h=Message-ID:Subject:To:From:Date:X-RZG-CLASS-ID:X-RZG-AUTH:From:
 Subject:Sender;
 bh=7oxyLn7L8G3piBZkvX1Vu9kn2E282KsjHJYKwKMFqG0=;
 b=Om/J4J5AuOEWDL3pi28nyg3UjctDp/0xbVfKH/rJ7Nivk1J3UkWDyNf0M4zlmQn904
 HqHrL+BA7CzZDGdfATNCDi/FifTjiGpbK9PhARLjVU1S6qjb4dcvduQxnYK38pZOiqh2
 DKMYPV8EQsjbTFjC50ztO+F6TXErtB5fzAFKoE+iX85nNCv4CYnOdArys/5MNEDeNXy4
 6K8pnwEPUjIh3707LvwvDKawia38rEa82UgQLP4/dceRgFWJTx6SlEkDwrSbnQQGxB5g
 LvxUkwEHDz3UZafeDTX9zcGzx6UVRsWuFid98u7yEeryN60bt6k6ACM0jkf4ZkY+J4iJ
 lQZQ==
X-RZG-AUTH: ":P2EQZWCpfu+qG7CngxMFH1J+3q8wa/QED/SSGq+wjGiUC44eztn93Z9OGdNZlwIP8Q=="
X-RZG-CLASS-ID: mo00
Received: from sender by smtp.strato.de (RZmta 46.2.0 SBL|AUTH)
 with ESMTPSA id u021a0w2DB2xxEw
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
 (Client did not present a certificate) for <grub-devel@gnu.org>;
 Fri, 13 Mar 2020 12:02:59 +0100 (CET)
Date: Fri, 13 Mar 2020 12:02:50 +0100
From: Olaf Hering <olaf@aepfle.de>
To: grub-devel@gnu.org
Subject: avoiding quotes in kernel cmdline
Message-ID: <20200313120250.7d0eb886.olaf@aepfle.de>
X-Mailer: Claws Mail 2019.12.31 (GTK+ 2.24.32; x86_64-suse-linux-gnu)
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha256;
 boundary="Sig_/svVCsEU3EIBNa/3FRQiibSh"; protocol="application/pgp-signature"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a01:238:20a:202:5300::12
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
X-List-Received-Date: Fri, 13 Mar 2020 11:03:07 -0000

--Sig_/svVCsEU3EIBNa/3FRQiibSh
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: quoted-printable

With code like this, the resulting kernel cmdline has backslashes before ei=
ther ' or ".
I think var=3D"\"str\"" or var=3D"'str'" has to be used to place either " o=
r ' into the variable.
How can I avoid the backslash in the kernel cmdline?

udev_rule=3D"udev.rule=3D\"mac=3D${net_default_mac},name=3Duplink\""
udev_rule=3D"udev.rule=3D'mac=3D${net_default_mac},name=3Duplink'"
cmdline=3D"${udev_rule} install=3D${install} start_shell linemode=3D1 conso=
le=3DttyS0,115200"
menuentry "boot" {
 linux  (http,${ip})/path/to/linux ${cmdline}
 initrd (http,${ip})/path/to/initrd
}

Olaf

--Sig_/svVCsEU3EIBNa/3FRQiibSh
Content-Type: application/pgp-signature
Content-Description: Digitale Signatur von OpenPGP

-----BEGIN PGP SIGNATURE-----

iQIzBAEBCAAdFiEE97o7Um30LT3B+5b/86SN7mm1DoAFAl5raFoACgkQ86SN7mm1
DoCVqBAAkjhfDta2dzew0ZWNGS4pLaLCTykGe6DDZ3vQFiUj5ECcgB2GpaImga13
gE6o5KikesleP/joBg4GSYSL/kGziXeGC723Mu9zFjsxKkc5gDt0JQ+0jKNUvxu9
E1ePOebPWnRgwjkeNOHz87dH0kK71GfkeMo3TE3hi1TrVFrXRDL9YVEZQ4fcKQZE
9t3qGVny9XkuemwnHhhnipTsaat8FVZtkXZfa2EpkA0eYuxVKxm4ATwv7zq7oIU5
yHqXUISQnGaC2SbSXDntVAnPn+qMXLyQKCc68pCBlLzKaMFv9gUxnPdR5l4Mwzy4
Ps7nI9Ttmpzq+Z/Vvo9UynktVUopBeXqntNdh2jACtxlfLhur6o9gWIIdTAQL9ei
XeubhU+QG94QW4khNk8L2wJMRuA1nrhjRHELRPlPfgreesmIuqN+3r7Dx17NWF8b
7s0lOkcSUM+imbzYqLYo/EBVX7XSCMfeIvC1bqa3j8/dA6nrVCw+Ijc95ARX6Ydi
Nh9OJdTbT1lbFuB73EtwjU+ewZmjxblHbRJaqcszm5zHiTumczKVrw32yHXQ9BjG
Hyh/7XE2zGEtesB3FY4LG7b1usqjWEnY+x9aPB5vbXfVonLuq7BR1jqbpjLJhRGD
YwH+VnfCBvh/9d0CraehEGaclEkG5RBeUvrbaqbIuN0IHRlMEEI=
=zgcR
-----END PGP SIGNATURE-----

--Sig_/svVCsEU3EIBNa/3FRQiibSh--

