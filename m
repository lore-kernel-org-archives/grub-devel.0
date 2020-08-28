Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kBgRj-00058M-Ns
	for mharc-grub-devel@gnu.org; Fri, 28 Aug 2020 11:37:43 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:44910)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eschwartz@archlinux.org>)
 id 1kBgRh-00056K-Pp
 for grub-devel@gnu.org; Fri, 28 Aug 2020 11:37:41 -0400
Received: from orion.archlinux.org ([88.198.91.70]:56158)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eschwartz@archlinux.org>)
 id 1kBgRc-0000RX-RG
 for grub-devel@gnu.org; Fri, 28 Aug 2020 11:37:40 -0400
Received: from orion.archlinux.org (localhost [127.0.0.1])
 by orion.archlinux.org (Postfix) with ESMTP id 7A8161D384BBE4
 for <grub-devel@gnu.org>; Fri, 28 Aug 2020 15:37:30 +0000 (UTC)
X-Spam-BL-Results: 
Subject: Re: Can grub-git be used to decrypt a LUKS2 encrypted partition?
 Testing Results
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=archlinux.org;
 s=orion; t=1598629050;
 bh=sYkAwc1Hmaj0LsckbewLjyv+d+nHu0Ooa63Cdp4lc6g=;
 h=Subject:To:References:From:Date:In-Reply-To;
 b=F5o6RajoJG81Mapbq5IVVVjueoOlxEzdNCaI1MqsPcrAm5Cr8H6QaKQHPIRX+ARGn
 +rYs6bQqd1aZ5+MO8DNzUTNUPfAS5wSWm5B2YKToulDp6aVUtU2VU22KMByCxkOKOt
 QQDLdLIsXzBsSWsGQnqv1Gw4nGfki1yf4T+Us8HkHyZOoowCIZJKQgK03uuG98R5EX
 KPi+4+VOKMPXR+hirZBo+R8nMJwToeBzg0lCQuYAm0nqGuG10j0Y7CabUdE0hO6EAP
 D3V0pPSeh7nl2kYM4lkwP+OkPUkni3J1/VT9at0uw6m4DJ+0IGCLBFHbpj4G++6d1I
 DwoRl6l2v/LTtKynUnPRI7ep6LySaW9Pz/7YlWbindxrK69HgQeMnfJn0QFK2aGfr6
 VkRUKeDZGde714ij6PuQZRC5vgzEAeVX+izSe+bOBgZsPp/7DC8vGEKcvyvJXVPuVO
 TWnOGgRLSKXwv+tpDK9FwP5L8mclLPx6WHs+ocjUzauC6dNnv9ZLHoAepRZWRIrLsZ
 bmntZ8vEIs/tTVUSXylJu6kj1ylKOSOI5BUNF0RyAEwyn6Ch7dXI0w3muMngs4D2LN
 PXIoOqJwyJ5t3XQfIZpKkn3FlBV40zX0GiST08ay8oHeOH+yzMXHc+ctdpf8haWBG3
 3Ur1bET0tHz/6QR0ojiFxicM=
To: grub-devel@gnu.org
References: <zDhDPWg3Xp_EfG4YK6LDAmvP8w3he6hZTafqybfAhPa_l7Wn4HK_EzopkE_dZuk6o0CXLC1-hxtuqO4vZXxGktXWwXiFOm2HgD-YnG2nk-c=@protonmail.com>
From: Eli Schwartz <eschwartz@archlinux.org>
X-Clacks-Overhead: GNU Terry Pratchett
Message-ID: <aebf92a4-97e3-5245-50a4-57107c98ac4b@archlinux.org>
Date: Fri, 28 Aug 2020 11:37:24 -0400
MIME-Version: 1.0
In-Reply-To: <zDhDPWg3Xp_EfG4YK6LDAmvP8w3he6hZTafqybfAhPa_l7Wn4HK_EzopkE_dZuk6o0CXLC1-hxtuqO4vZXxGktXWwXiFOm2HgD-YnG2nk-c=@protonmail.com>
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature";
 boundary="gLgcaqhIGomnfTqS7yKnYUVne67wKRinc"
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
X-List-Received-Date: Fri, 28 Aug 2020 15:37:42 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--gLgcaqhIGomnfTqS7yKnYUVne67wKRinc
Content-Type: multipart/mixed; boundary="jwZuPC1dS8IOmu3dKVnbCnMVlMZHaKNFL"

--jwZuPC1dS8IOmu3dKVnbCnMVlMZHaKNFL
Content-Type: text/plain; charset=utf-8
Content-Language: en-US-large
Content-Transfer-Encoding: quoted-printable

On 8/28/20 11:28 AM, HardenedArray via Grub-devel wrote:
> I run Arch Linux as an encrypted /, /boot and swap system. That
> encrypted /boot is nothing more than a folder under /, however two
> Keyslots are required to boot.
>=20
> If I understand the boot process correctly, LUKS Keyslot 1 is used by
> grub to unlock /boot, then control is handed off to the kernel which
> uses Keyslot 0 to unlock /. My passphrase, entered once, unlocks
> both.
>=20
> Grub can easily unlock /boot, assuming / is originally encrypted as a
> `type=3D luks1` partition. It seems, however, it is not possible for
> grub to unlock this same /boot if / is converted to `--type=3D luks2`.
>=20
> Is my assumption correct, and if so, what is preventing grub from
> this `type=3D luks2` /boot unlocking?
>=20
> I am running: grub-git 2.04.rc1.r19.g4e7b5bb3b-1 from the Arch (AUR).
> This package was last updated on 7 Feb 2020. See:
> https://aur.archlinux.org/packages/grub-git/
>=20
> I originally encrypted the partition with: `cryptsetup -c
> aes-xts-plain64 -h sha512 -s 512 --use-random --type luks1 luksFormat
> /dev/sdXZ`
>=20
> Then I set up two LVs: swap (512M) and / (remaining partition space).
> That swap LV is assigned as `dm-1` and / is assigned as `dm-2`. dm-2
> runs BTRFS, if that matters. Grub boots that system without issue.
>=20
> The process I used to test LUKS2 encrypted /boot support:
>=20
> 1. UEFI boot from any reasonably recent arch iso, and run:
> `cryptsetup convert --type luks2 /dev/sdXZ`. That command will
> succeed, and luksDump will show PBKDF: pbkdf2 for both Keyslot 0 and
> 1.
>=20
> 2. Run cryptsetup open /dev/sdXY <something>
>=20
> 3. Mount everything and arch-chroot into /
>=20
> 4. Run `mkinitcpio -P linux`
>=20
> 5. Run `grub-install --target=3Dx86_64-efi --efi-directory=3D/efi
> --modules=3D"luks2 part_gpt cryptodisk" --bootloader-id=3D<some-id>`.
>=20
> Note: If `--modules=3D"luks2 part_gpt cryptodisk" ` is not appended to
> grub-install, then the `ls` results in step 9 (below) only lists
> (proc) and (hd0) - and/or cryptodisk: command not found.
>=20
> 6. Run grub-mkconfig -o /boot/grub/grub.cfg
>=20
> 7. Exit, umount and reboot.
>=20
> 8. Immediately following power on: you are greeted by the dreaded:
> error: disk 'lvmid/some-lengthy-UUID' not found. Entering rescue
> mode. That lengthy UUID is exact UUID of my `dm-2` which is my
> encrypted / LV.
>=20
> 9. At the `grub rescue>` prompt: type `ls`. There I see (proc) (hd0)
> and (hd0,gpt1)...(hd0,gpt7) where gpt7 is my last partition and where
> my encrypted / resides.
>=20
> 10. Still at `grub rescue>` type: `cryptomount (hd0,gpt7)` which then
> requires my passphrase. After correct passphrase entry, and hitting
> Enter only returns:
>=20
> `error: Could not parse digest 1.`
>=20
> Incredibly, if you repeat step 10 and intentionally enter an
> incorrect passphrase, you get the same:
>=20
> `error: Could not parse digest 1.`
>=20
> In fact, if you enter NO passphrase and hit Enter, you also get:
>=20
> `error: Could not parse digest 1.`
>=20
> Very frustrating indeed!
>=20
> Does anyone know why grub is failing this way, and does a workaround
> exist?
>=20
> Thank you for your time...suggestions welcome.

If I remember correctly, you mentioned on IRC that you could
successfully use grub-git to cryptomount a luks1 /boot/grub directory,
then use the grub modules there to further cryptomount a luks2 partition.=


The problem sounded like an issue actually getting grub-install to
generate a grubx64.efi with proper, usable luks2 support.

Am I right?

--=20
Eli Schwartz
Arch Linux Bug Wrangler and Trusted User


--jwZuPC1dS8IOmu3dKVnbCnMVlMZHaKNFL--

--gLgcaqhIGomnfTqS7yKnYUVne67wKRinc
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAEBCgAdFiEEvSewel70XCra9w4EhIGKaBmvSpsFAl9JJLUACgkQhIGKaBmv
SpuUQw/+J1xbzTFDUaYl4PEIjTzHX6LqPZrPeJRo0H+zkTxVb2/xaBahQuIAjZl3
OJF7/nmJKZhxV0eBVundWLB9peAmCMjHQ7o2mdCh1aq2jIDbaVdkpY9r0EahGOr1
MSohf4fYoDb+jPGnS/UqAvQo5QgeyZ2t/5lxktiRm3MAUSGIB3fuhgW0gQ4PBAHA
3c+QDJSfDhW0ZYGS29GYkgMuZDY12u1pt+FEkZFlCnWj60UQuxZ7/CIcUs6rmd70
TlY19iI7jloYwRKygx1DIR1gbIBHc+6Yrt0dZKrNK0rdsqyCUf1qLL6bRKhLklrV
HT2B5an0IhlST3R8RVeFb5rsTMANeNFiimWR71+Yp8skss46nvL2f6fisv49ZIeC
UmLFSmD0klMd8m3+ctwrM1+Yb35q31E/Mq91O5UaWOwMx+2fZVjzcSw9TTrNvkMd
bN8xKjU8UhSgAe+7CHkq+jPGmaydfifHIqIO3Yny1+92/tP/2c9fuVpk49lB8XOu
r5FCXBc1DnDglucYYIUWyJhPXW+WOU8G5MOBw2bblcNvplv5QyRRtJY+HS9qOY54
UMVrj/d8piNJme/R50GQB65qa0pr+bIAyEPWDTdTxbYTVWsIYPVsvVxa7Q+w/PNl
uD5QyURXAeTdISX3QMOquxCk9fiVL9mtRiU1qG1D+i8uV3J/HreJAjMEAQEKAB0W
IQRgQRMEwJ02YoNA7v/OsWfvtXIr1gUCX0kktQAKCRDOsWfvtXIr1q7MD/96wJmR
9+rnX4yOsHxxFXg2c4GpyiuGF438XGLwd5hIo2peDdK50FyolweriwyMGRiCHfuq
wP8GOcjZliwvZaczBDelk77g5ykHZ/Dcs8R4Mi83h3qm8DDj7wHRa79xfUEGC8Jb
Av1lfr8/VIJdvMxHyQygJxn8IKcsYeidu769mUzNVIPAW9YqaWtsQX2f7VP9QCpc
8vXRAxXhpDyTAfSLk1/uxvw6LlL71IcN1GfSQFS08f1dbfxk9DGP/lufmHKxYi9A
KDRtiLgFidzrmM/mG9lcOl/MJxCGmrCl6Z5YTYbdgrR8a+qe2pWsgWQlO4qkxDPW
ITrqZoBwdX8vRbhdgkZ4yY2KrrZ1dD81sC/AVVu2iWo63y3ajLq6cUQuZUPF02eA
4a+p6D4D7oR0Ar1OHCedIyX6JKfyXx+R3MuDnMQccKFvH9+4k4rDeuROr/b0N2r4
ZgoqoMIPstcc80V3GdituGuKFYjYhGKbdmBYiK2uziOq0h7GlMFYW5ZmjbNjrNDh
azaWJnsqqI7Dv8e/4Y/rlk1UJggXyWYu3FXQKZ6WXAn0AZkVTWBNB4vLDPbEH9AZ
jcK6w+EdLI3MDesnsxihhQnNuv082Ebk4gs7/odZ6iRHDUvPPwQ61EchBF2HELfB
sLs1BsJ1Me0nQivtGSdo4ocGwyduvLqkbYrmRQ==
=uXkY
-----END PGP SIGNATURE-----

--gLgcaqhIGomnfTqS7yKnYUVne67wKRinc--

