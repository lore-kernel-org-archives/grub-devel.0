Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kBhpe-0005xf-Ub
	for mharc-grub-devel@gnu.org; Fri, 28 Aug 2020 13:06:30 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:37064)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eschwartz@archlinux.org>)
 id 1kBhpc-0005r3-LZ
 for grub-devel@gnu.org; Fri, 28 Aug 2020 13:06:28 -0400
Received: from orion.archlinux.org ([88.198.91.70]:42462)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eschwartz@archlinux.org>)
 id 1kBhpZ-0003D5-Cv
 for grub-devel@gnu.org; Fri, 28 Aug 2020 13:06:27 -0400
Received: from orion.archlinux.org (localhost [127.0.0.1])
 by orion.archlinux.org (Postfix) with ESMTP id 9A7C01D384C8F4
 for <grub-devel@gnu.org>; Fri, 28 Aug 2020 17:06:17 +0000 (UTC)
X-Spam-BL-Results: 
Subject: Re: Can grub-git be used to decrypt a LUKS2 encrypted partition?
 Testing Results
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=archlinux.org;
 s=orion; t=1598634377;
 bh=eemc0gl1Qr+WR+PA3KKtmHB6lI/E/Kv6xL3whzA8n+k=;
 h=Subject:To:References:From:Date:In-Reply-To;
 b=b6wcSg8/OndUEUrN+U2EEPpiM8M0OqCQ5tpaedEhKVgJhe1Hg/ukDXqG9s/k+wESW
 VaP+O0IxOcsUKIDcSSbUL6/3BGmNQG0bdrB5w/RSOiAHgk4Pe4CnPUX8mOhKjY3WP1
 9xwh5GmKWDMswjSxM1hbKJP/cFQXVAykaz+smM+WooCnpxutViqvd9AaNOnhB99W26
 J7/112+Mwx/rU1/t8z5lhuetNHbY0gYIjeQG1T/qjJBankyQYPYMoPD3JOJDACQtg/
 9L5+7pxYhzM32OnDh+jsTUS6cVtyh3VrbQC18Q3YE/R+TB3w7HiT7/ulo6dvXnz5Kj
 huVt4GAGVPeVmx/rkXUaPOza13k/U/kUTzQo6Q4SmH8VGtC1CR0KQofessxxHgnhm/
 Ii6Cd3Sbt0uovrnLevGJJi6L/Adm0dEPEI0/dSeqCElQkaMi2cO5UjwIlqlspUQ6Sm
 QosCeq2M2MQl1oFP0Vl+kC2OElB/6QIuK1TK7KAuoUc7ntnkPXewz8VFxQsPTRR0Vh
 3wz1p+ZlcN5o3gHcW6VBawvwXuoH69mt+LNsyW9nZBU8ulxrcDveff/kXtGBU527DF
 jrlSEAbk+ZtUqDAT6689lk6UL86D5wbBT0TdANHbX2FyK9mLyhmQ46ZZwSv7ZASwPt
 NS1o/E3Lb4ngfPTovnJVaC4o=
To: grub-devel@gnu.org
References: <zDhDPWg3Xp_EfG4YK6LDAmvP8w3he6hZTafqybfAhPa_l7Wn4HK_EzopkE_dZuk6o0CXLC1-hxtuqO4vZXxGktXWwXiFOm2HgD-YnG2nk-c=@protonmail.com>
 <aebf92a4-97e3-5245-50a4-57107c98ac4b@archlinux.org>
 <UfzIyfWdym-il0wUbf0XZuFttTOtU_3aslcAt5ROdec7lGeWoKa1u-QjK9uvFwdo3xw_uw4UHtlg3ka7G0ZkjcOHnIR5RF2rMVfXrZB5Z7c=@protonmail.com>
From: Eli Schwartz <eschwartz@archlinux.org>
X-Clacks-Overhead: GNU Terry Pratchett
Message-ID: <5d9cb6be-0f76-cd5e-9553-f714d9f72716@archlinux.org>
Date: Fri, 28 Aug 2020 13:06:13 -0400
MIME-Version: 1.0
In-Reply-To: <UfzIyfWdym-il0wUbf0XZuFttTOtU_3aslcAt5ROdec7lGeWoKa1u-QjK9uvFwdo3xw_uw4UHtlg3ka7G0ZkjcOHnIR5RF2rMVfXrZB5Z7c=@protonmail.com>
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature";
 boundary="CzQocIie76Pvp3ucOTs06NADQnn2ATPWg"
Received-SPF: pass client-ip=88.198.91.70;
 envelope-from=eschwartz@archlinux.org; helo=orion.archlinux.org
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/08/28 11:37:32
X-ACL-Warn: Detected OS   = Linux 2.2.x-3.x [generic] [fuzzy]
X-Spam_score_int: -53
X-Spam_score: -5.4
X-Spam_bar: -----
X-Spam_report: (-5.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.959,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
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
X-List-Received-Date: Fri, 28 Aug 2020 17:06:29 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--CzQocIie76Pvp3ucOTs06NADQnn2ATPWg
Content-Type: multipart/mixed; boundary="9r8dvgd8n2SRY1hNDeX83y156BA75FyMh"

--9r8dvgd8n2SRY1hNDeX83y156BA75FyMh
Content-Type: text/plain; charset=utf-8
Content-Language: en-US-large
Content-Transfer-Encoding: quoted-printable

On 8/28/20 12:35 PM, HardenedArray via Grub-devel wrote:
> Hi Eli,
>=20
> Unless I missed what I said in this very long, convoluted LUKS2 IRC
> history, I do not recall telling you that I could cryptomount from a
> --type luks1 partition, simply because I had never had a reason to do
> so.

2020-08-17 03:27:30 PM  eschwartz       what I mean to say is, for
testing purposes it's useful to narrow down where grub might be failing
2020-08-17 03:28:16 PM  eschwartz       so instead of re-encrypting /
and /boot with luks2, try adding a new disk, encrypted with luks2, and
see if it can be mounted
2020-08-17 03:28:53 PM  eschwartz       this lets you test, in
isolation, whether grub can decrypt luks2 in general

2020-08-17 03:30:42 PM  eschwartz       if that works, then you can
follow on to the next stage -- seeing if the minimal grubx64.efi (or
BIOS core.img embedded in the MBR) can handle luks2 when unlocking /boot
(which is where extended modules are located)

2020-08-18 02:11:55 PM  h4rd3n3D        eschwartz:  following up from
yesterday, if this a sufficient test from your POV?  From a LUKS1 Arch
encrypted /boot system, I can easily mount a Fedora btrfs LUKS2
encrypted / partition.  The reverse boot and mount case is also true.
Both OSes run grub and can be independently booted.


My assumption was, here, that you performed the fedora mount using the
grub command line. In order to test grub.

Did you instead test this using the Linux initramfs command line? That
would test the linux "cryptsetup" program, a useless test.

> Again, grub boots my luks1 encrypted /boot system without issue,
> meaning I enter my passphrase at the grub (correct /dev/sda7 UUID)
> prompt (and NOT the `grub rescue>`) prompt and then boot continues
> until I reach KDE's SDDM login.
>=20
> What I think I told you is:  once I'm logged into KDE on my luks1
> encrypted /boot system, I can easily mount another luks2 encrypted /
> on another partition, be that Fedora or some other OS.  No
> cryptomount command or `grub rescue> prompt involved.  Only entering
> the correct LUKS passphrase is required.
>=20
> Hope that helps...

--=20
Eli Schwartz
Arch Linux Bug Wrangler and Trusted User


--9r8dvgd8n2SRY1hNDeX83y156BA75FyMh--

--CzQocIie76Pvp3ucOTs06NADQnn2ATPWg
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAEBCgAdFiEEvSewel70XCra9w4EhIGKaBmvSpsFAl9JOYUACgkQhIGKaBmv
SptlghAAwM4g5yNy1bkjzKAAmQb3wBDFfsq49UPII41v7MNMsXDGf/uIfBgI8J0i
0M2/uyANi/kkLLqPqpBpOE/4SiV9y+mJ+PlzLvzsqdFbSxuugwrNAMvQlqp/xh8l
mae6wtiiEmXdXN+1gZhbTfKdMOgriT3zn/8fz0lXNWvFQIlw61crH9lJXDkLgTwA
ne+U9t9vCzy+o1baKGiQJ/yTp9ZNNzvmaoccHvywCbivCm/WfjvIGHGHkzsng1YA
Us0yrnbKh5LcJBgMMb4alQHhpm6K2GlzFekbubQjiXXLQp+/Emz/115XS4u9GMp4
EabC5qZafVd3XcquUf1LAH22TD9BtLJZvsUQYoQp099SeuT2IkPTKqsYAnYoLnQE
PIDLpemu2CLngWJqy0wiUCzbQvINar3eIN8HqzJGRwk7u5tz5ssMqmWng2lkqrTs
NSP8HHYlRn23vqkJHsN+Njgz/HMKO+0sFcTYB8tPB1wlPTieUiu7QqeY+216721H
P0znLRA4ATyDuIDd+BjUo7rpg9wkMNtBxVCjIc3Teyxjyq5noOiBLQ5W5XiR0/3z
HpSKnYausaG+cuCdwKznt6oSwNt6dOR/btJMou0BsvZ2Nly2q+T+qwTSyaHGk0Sc
4T06bHe3HcBDopvwSQU0Cr7TU04CBcJepR/Oyyhi7BpXWIGzt6+JAjMEAQEKAB0W
IQRgQRMEwJ02YoNA7v/OsWfvtXIr1gUCX0k5hQAKCRDOsWfvtXIr1s1ND/0SAcB9
0bxz/iKPoysgdDLlPFdiks7c/A4o1NkD481G6jt1+rzhjPLpS8bCG6LSOy8tHKhZ
vNoGh4HfcgcQcCDl/BvH3/9pZzKwAaR/mi1Jw+QMS8BhSRZQMu8d28HEtomAe7KW
8oA1uRjtyPmSz2ysSK09ifi+1y7p2Rlh/+MA+DQhj+/+l2TbUz2V6VNy7L72teXk
XjFhzoCGkkGta8cQgGfSQUiI4ToGZThMIB4QNA1lxyj9iYDI8QFl+KHTB7mSFpU5
bBTYe4mOnD9ldU7YGww7rYPVjGyfZ+pnE/05NxBevwjyINmv08lMy7gXZyhcLtUo
2cATO6WBLPTeAU/qG6G39Q+tSSa8uBk2pveSLQ0/5snMjdHyxNOUgoNm0NHj1Ptt
4ons2qzvzpBVLKvY7ofT6koJTk0BXB4AyULJXR1U7W0gotKLiHTEno2gWf0gj4Gl
AzseZTCm0iv6Z0GC8/0X4NfWdR2JkCpRYpBHT7nPibZlv2YNafeUinEUZK4Wfowd
e0Rn7hZzyq8lCUflJpbyiJHWZhysYcLpZzuMc+nvTA7SyzZnBPmIPGgQjFLYLqSI
/r/5TJYCrnZbWN0pO6ilk2TsuQDb+aoNvvjU8n0Nu0pOBlbGaOcNa4dJ5Mbp4zR0
tcPYmTSG9dkffJwP9L2BJny21PUd7NG1b2UD4Q==
=CL0U
-----END PGP SIGNATURE-----

--CzQocIie76Pvp3ucOTs06NADQnn2ATPWg--

