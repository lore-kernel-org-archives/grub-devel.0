Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kBhb4-0000un-0V
	for mharc-grub-devel@gnu.org; Fri, 28 Aug 2020 12:51:26 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:33134)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ps@pks.im>) id 1kBhb2-0000ug-KZ
 for grub-devel@gnu.org; Fri, 28 Aug 2020 12:51:24 -0400
Received: from out1-smtp.messagingengine.com ([66.111.4.25]:57501)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ps@pks.im>) id 1kBhb0-000196-C3
 for grub-devel@gnu.org; Fri, 28 Aug 2020 12:51:24 -0400
Received: from compute3.internal (compute3.nyi.internal [10.202.2.43])
 by mailout.nyi.internal (Postfix) with ESMTP id 89CAE5C0032
 for <grub-devel@gnu.org>; Fri, 28 Aug 2020 12:51:21 -0400 (EDT)
Received: from mailfrontend1 ([10.202.2.162])
 by compute3.internal (MEProxy); Fri, 28 Aug 2020 12:51:21 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=date
 :from:to:subject:message-id:references:mime-version:content-type
 :in-reply-to; s=fm1; bh=2Ulm+vTkjTWek5YYnDeYNNFjD0H7QzUnuIA8RP9h
 /Yo=; b=iGSI9J5AtJZJTao5KNxe3nQPpSC7Cw0dS6ke/OUMY0NcZo4zMrJufun8
 +lkqyUxRNWDWqwB0Y6WQXxbmDuHKbqnq0lR3cWeDD8s8rF1v5FUdpLeRhZPoT7KC
 Xxzgd0VuIyiWPWFzbKoL3hPNLmO51yy/+xuaP8F0g++wsr/OZu7rQ7un6Ylzf0ce
 CWMGCIIufCOtsLc7gq99rc2+OCAXiFo0dRI59VaQBii3W26+Oq16Lbc0FVvIyoXP
 VIKeHuEKgJ1xe/AMOrYw2rjU1p9n4Ktl3HUPW0/nGYdA+mkMK0bEd5rDPGlatLa2
 QK5+vvuZxFQo5BmXf37bQX+nPqvxbw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to:x-me-proxy
 :x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; bh=2Ulm+v
 TkjTWek5YYnDeYNNFjD0H7QzUnuIA8RP9h/Yo=; b=gZJP7aZ9cfDS81iwjZ5y/K
 vvvbKR3xxz4Zt5JDhMvvbDUB+MvoaImXqW54AiPtc1ely7lKq5Tl9LTPM/7e4TFB
 zdJiMAY24g/arkKTPC5YJ9jPAwwhHhqfkvmoPKrtdkx2yZlMok7+b9ebYP9AzBia
 a79IrFLwr6YW77ylC3KUXPDdSl/aNdkZXv9ghq1WC7uV3CuLSVOc3eyt93wD552E
 TifqpcbeerR94zMMmVFktE9K34HRN33ZDcMphSCmKxtehTKgPmsA2VioLzakUHC7
 fYTjTg+MTaHjD5nNLn+Gi9MgMkZUhIDtLknqyOToMtc3OQrDVduzTPrh49geydmA
 ==
X-ME-Sender: <xms:CTZJX2zMiS7SRKSPbI7I_Dg8wFU58q4wm8xJFMnfIMpsbfSjqqhpuQ>
X-ME-Proxy-Cause: gggruggvucftvghtrhhoucdtuddrgeduiedruddvkedgudehucetufdoteggodetrfdotf
 fvucfrrhhofhhilhgvmecuhfgrshhtofgrihhlpdfqfgfvpdfurfetoffkrfgpnffqhgen
 uceurghilhhouhhtmecufedttdenucesvcftvggtihhpihgvnhhtshculddquddttddmne
 cujfgurhepfffhvffukfhfgggtuggjsehgtderredttddvnecuhfhrohhmpefrrghtrhhi
 tghkucfuthgvihhnhhgrrhguthcuoehpshesphhkshdrihhmqeenucggtffrrghtthgvrh
 hnpeetleeglefhteetheehveehkefgjeeuieehvefgheduvdelvdetueegieeigfduveen
 ucffohhmrghinheprghrtghhlhhinhhugidrohhrghdpghhnuhdrohhrghenucfkphepje
 ekrdehhedrudejkedrudekudenucevlhhushhtvghrufhiiigvpedtnecurfgrrhgrmhep
 mhgrihhlfhhrohhmpehpshesphhkshdrihhm
X-ME-Proxy: <xmx:CTZJXyQu2wHjD-9YYAIzvu3tOQwCFmBQfw5SJXH0PAACDg6ZZx5T9Q>
 <xmx:CTZJX4VVV26vGegTj2EJlFPuPMy4ROLE9PJT7Cne2XPDpfD2ADKTfA>
 <xmx:CTZJX8hThONZJXAKu-maaBFtjiKTuhMpxXIhRrOlevvYPPIBMos_2A>
 <xmx:CTZJXwxzbaByG33bocTeIvStSlQpNda5809SS0NIqHJngw3DKTGNYQ>
Received: from vm-mail.pks.im (x4e37b2b5.dyn.telefonica.de [78.55.178.181])
 by mail.messagingengine.com (Postfix) with ESMTPA id D7AEB3280060
 for <grub-devel@gnu.org>; Fri, 28 Aug 2020 12:51:20 -0400 (EDT)
Received: from localhost (tanuki [10.192.0.23])
 by vm-mail.pks.im (OpenSMTPD) with ESMTPSA id 87f05aa4
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO) for <grub-devel@gnu.org>;
 Fri, 28 Aug 2020 16:51:16 +0000 (UTC)
Date: Fri, 28 Aug 2020 18:51:19 +0200
From: Patrick Steinhardt <ps@pks.im>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Can grub-git be used to decrypt a LUKS2 encrypted partition?
 Testing Results
Message-ID: <20200828165119.GA1192@tanuki.pks.im>
References: <zDhDPWg3Xp_EfG4YK6LDAmvP8w3he6hZTafqybfAhPa_l7Wn4HK_EzopkE_dZuk6o0CXLC1-hxtuqO4vZXxGktXWwXiFOm2HgD-YnG2nk-c=@protonmail.com>
 <aebf92a4-97e3-5245-50a4-57107c98ac4b@archlinux.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="+QahgC5+KEYLbs62"
Content-Disposition: inline
In-Reply-To: <aebf92a4-97e3-5245-50a4-57107c98ac4b@archlinux.org>
Received-SPF: pass client-ip=66.111.4.25; envelope-from=ps@pks.im;
 helo=out1-smtp.messagingengine.com
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/08/28 11:41:34
X-ACL-Warn: Detected OS   = Linux 2.2.x-3.x [generic] [fuzzy]
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Fri, 28 Aug 2020 16:51:24 -0000


--+QahgC5+KEYLbs62
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Fri, Aug 28, 2020 at 11:37:24AM -0400, Eli Schwartz wrote:
> On 8/28/20 11:28 AM, HardenedArray via Grub-devel wrote:
> > I run Arch Linux as an encrypted /, /boot and swap system. That
> > encrypted /boot is nothing more than a folder under /, however two
> > Keyslots are required to boot.
> >=20
> > If I understand the boot process correctly, LUKS Keyslot 1 is used by
> > grub to unlock /boot, then control is handed off to the kernel which
> > uses Keyslot 0 to unlock /. My passphrase, entered once, unlocks
> > both.
> >=20
> > Grub can easily unlock /boot, assuming / is originally encrypted as a
> > `type=3D luks1` partition. It seems, however, it is not possible for
> > grub to unlock this same /boot if / is converted to `--type=3D luks2`.
> >=20
> > Is my assumption correct, and if so, what is preventing grub from
> > this `type=3D luks2` /boot unlocking?
> >=20
> > I am running: grub-git 2.04.rc1.r19.g4e7b5bb3b-1 from the Arch (AUR).
> > This package was last updated on 7 Feb 2020. See:
> > https://aur.archlinux.org/packages/grub-git/
> >=20
> > I originally encrypted the partition with: `cryptsetup -c
> > aes-xts-plain64 -h sha512 -s 512 --use-random --type luks1 luksFormat
> > /dev/sdXZ`
> >=20
> > Then I set up two LVs: swap (512M) and / (remaining partition space).
> > That swap LV is assigned as `dm-1` and / is assigned as `dm-2`. dm-2
> > runs BTRFS, if that matters. Grub boots that system without issue.
> >=20
> > The process I used to test LUKS2 encrypted /boot support:
> >=20
> > 1. UEFI boot from any reasonably recent arch iso, and run:
> > `cryptsetup convert --type luks2 /dev/sdXZ`. That command will
> > succeed, and luksDump will show PBKDF: pbkdf2 for both Keyslot 0 and
> > 1.
> >=20
> > 2. Run cryptsetup open /dev/sdXY <something>
> >=20
> > 3. Mount everything and arch-chroot into /
> >=20
> > 4. Run `mkinitcpio -P linux`
> >=20
> > 5. Run `grub-install --target=3Dx86_64-efi --efi-directory=3D/efi
> > --modules=3D"luks2 part_gpt cryptodisk" --bootloader-id=3D<some-id>`.
> >=20
> > Note: If `--modules=3D"luks2 part_gpt cryptodisk" ` is not appended to
> > grub-install, then the `ls` results in step 9 (below) only lists
> > (proc) and (hd0) - and/or cryptodisk: command not found.
> >=20
> > 6. Run grub-mkconfig -o /boot/grub/grub.cfg
> >=20
> > 7. Exit, umount and reboot.
> >=20
> > 8. Immediately following power on: you are greeted by the dreaded:
> > error: disk 'lvmid/some-lengthy-UUID' not found. Entering rescue
> > mode. That lengthy UUID is exact UUID of my `dm-2` which is my
> > encrypted / LV.
> >=20
> > 9. At the `grub rescue>` prompt: type `ls`. There I see (proc) (hd0)
> > and (hd0,gpt1)...(hd0,gpt7) where gpt7 is my last partition and where
> > my encrypted / resides.
> >=20
> > 10. Still at `grub rescue>` type: `cryptomount (hd0,gpt7)` which then
> > requires my passphrase. After correct passphrase entry, and hitting
> > Enter only returns:
> >=20
> > `error: Could not parse digest 1.`
> >=20
> > Incredibly, if you repeat step 10 and intentionally enter an
> > incorrect passphrase, you get the same:
> >=20
> > `error: Could not parse digest 1.`
> >=20
> > In fact, if you enter NO passphrase and hit Enter, you also get:
> >=20
> > `error: Could not parse digest 1.`
> >=20
> > Very frustrating indeed!
> >=20
> > Does anyone know why grub is failing this way, and does a workaround
> > exist?
> >=20
> > Thank you for your time...suggestions welcome.
>=20
> If I remember correctly, you mentioned on IRC that you could
> successfully use grub-git to cryptomount a luks1 /boot/grub directory,
> then use the grub modules there to further cryptomount a luks2 partition.
>=20
> The problem sounded like an issue actually getting grub-install to
> generate a grubx64.efi with proper, usable luks2 support.
>=20
> Am I right?

If that's the case, then this is entirely expected right now.
grub-install doesn't yet include the required modules automatically for
LUKS2 support. There is ongoing work to enable this, first by
recognizing LUKS2 devices at all [1,2]. But we're not there yet, and
it's unlikely to happen for release 2.06.

Until then, you'll have to manually add required GRUB modules for LUKS2,
PBKDF2 and the gcry modules required for your configured cipher/hash
combination.

Patrick

[1]: https://lists.gnu.org/archive/html/grub-devel/2020-05/msg00235.html
[2]: https://lists.gnu.org/archive/html/grub-devel/2020-07/msg00050.html

--+QahgC5+KEYLbs62
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEF9hrgiFbCdvenl/rVbJhu7ckPpQFAl9JNgYACgkQVbJhu7ck
PpR0bQ//Ymi8AjFkeBtbNckT17rfcRBvn4GF2IdtSW9/0HbS5r1VpRAlKdX5bCu6
AoVJ4Lm083/Fbx3zV5ZykfxtbdXMx2wAYie4KTuuwRl7GZAwiyHiGH1N/e+wg0hF
kJFN41zTnLkbo3UOTCwW+n+ej0tMk5mIJa6UOIQ/efzeARST+xdUvU4EdnQFe53K
rxmLA8lUZP9xVfOdlLujtmVppXBaWPnE9LZwwxmpDJn/RZPDjuNrWZIohk5C1IUJ
rZYB/zUJLwQ1bq06Fi9jGl0yzj5oKp6NCjqIDaV1L1D2nh5JJ62+kfFFcDqK6gbq
AX1VvNC+4pQmCrPwpxnZ/fdL+yEic16nAuXBDiFTBApcGJ7VwdjGJ1PX3kQoXg3b
mXaGs9WR2VtQJN6tj1FIFr81gTvlSAdfryznmvdSrL58RvsdEmnZw6V0kWaEdNUO
44R5k+ql42sUd+twFxv0cLX47nhAlxRT8GBDNIWfYWRtqhZrhjN2AFVReqlpdFST
082yDmDvtwgOog6mS1tGYHIwuhT5qfsu4XklZjV9t5Mfk+cbGEILFXQl8nMV4weS
G3LZyjycYYxMDLjIB4tC4FF5wKeKnKMX4sWZ7SujqZY1nhDSzbDo8YPU1u4nyh6L
2aAAbxLsXkXXqV0GVS4uVvMWqE0MClT3YzFNu1ptWDtS0U8CCN0=
=JLtV
-----END PGP SIGNATURE-----

--+QahgC5+KEYLbs62--

