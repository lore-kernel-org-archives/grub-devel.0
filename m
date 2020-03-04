Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1j9LCp-0001XV-N9
	for mharc-grub-devel@gnu.org; Tue, 03 Mar 2020 23:00:23 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:32974)
 by lists.gnu.org with esmtp (Exim 4.90_1) (envelope-from <ps@pks.im>)
 id 1j9LCm-0001X6-H4
 for grub-devel@gnu.org; Tue, 03 Mar 2020 23:00:21 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <ps@pks.im>) id 1j9LCl-0005V6-B1
 for grub-devel@gnu.org; Tue, 03 Mar 2020 23:00:20 -0500
Received: from out2-smtp.messagingengine.com ([66.111.4.26]:48931)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <ps@pks.im>) id 1j9LCk-0005Py-Vm
 for grub-devel@gnu.org; Tue, 03 Mar 2020 23:00:19 -0500
Received: from compute3.internal (compute3.nyi.internal [10.202.2.43])
 by mailout.nyi.internal (Postfix) with ESMTP id 6E15C2221C;
 Tue,  3 Mar 2020 23:00:16 -0500 (EST)
Received: from mailfrontend2 ([10.202.2.163])
 by compute3.internal (MEProxy); Tue, 03 Mar 2020 23:00:16 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=date
 :from:to:cc:subject:message-id:references:mime-version
 :content-type:in-reply-to; s=fm3; bh=fG99ghD6LSWhcNTukHReo0K79Ys
 hrfxH9i77FqBlVDo=; b=Bdu147Jv4k58ao99YKO2I39RJzrJBBjqtzz69j3wUUW
 LDU6LB78J7dyodWo+o3i2ckwIfTY7utNYcBMEVMpjyhlro3tpgGsBuAKOUBMBtcH
 SARULojCeEd6pRGGOSz0iCnRaFE5Z3jWePWsQLYHHAneI9giwMBtThOpBlq84fcI
 bOs6sJhUYrus5Ve5lFs4+OBGFW0kkYDH6Dat0aDJcZNwU7ftUV6wcPXru1MJdPdr
 olQX6WmcnZJI8jkNQ7v2E0slGGYqWWVF39XtRb8cWP+gIbnXg4k9e0tghaOqdyCB
 LY1DM59W22bAahTgfCABJIw8GsR6bwGdkMq3Kzxl3hg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to:x-me-proxy
 :x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm2; bh=fG99gh
 D6LSWhcNTukHReo0K79YshrfxH9i77FqBlVDo=; b=VrtBQt9wlJPWB8SHY0/Fpm
 OfyJ3LXJC88jzTCSK6wfqrROUxGAZzpuZXyZ1Yqvl7UFpgZW/V3t8IItskNWM2+j
 QbMlatfqp15V+awFkZYLFH0cRc7jIQ7iww4SYAHrr66UuSW184hJA9ZIFMKdgQeP
 zPvJt8UcKbYKH42DrsykS81mv97i5zKqVv54QseYtmZfVMIQANLICH0Gh0yEyNWk
 492FGIbZZjVmYtemTtInwoCI6KcgSLrGxin4qymyQwzsfTstBd3e2ceW3ghCFddm
 yE7QwFwX1SaoLJqI8Svy+gxL86VPbgVOD83eS49s8cPZSYi7E2NbizJo3iUSVQIg
 ==
X-ME-Sender: <xms:zydfXphpXu80iiFWz1u_hwcFpnHV10wuPhuV96db1IqoZ62_n5Z1mQ>
X-ME-Proxy-Cause: gggruggvucftvghtrhhoucdtuddrgedugedruddtjedgieeiucetufdoteggodetrfdotf
 fvucfrrhhofhhilhgvmecuhfgrshhtofgrihhlpdfqfgfvpdfurfetoffkrfgpnffqhgen
 uceurghilhhouhhtmecufedttdenucesvcftvggtihhpihgvnhhtshculddquddttddmne
 cujfgurhepfffhvffukfhfgggtuggjsehgtderredttddvnecuhfhrohhmpefrrghtrhhi
 tghkucfuthgvihhnhhgrrhguthcuoehpshesphhkshdrihhmqeenucffohhmrghinhepoh
 hpvghnshhushgvrdhorhhgnecukfhppeejjedrudeluddrkedvrddvvddunecuvehluhhs
 thgvrhfuihiivgeptdenucfrrghrrghmpehmrghilhhfrhhomhepphhssehpkhhsrdhimh
X-ME-Proxy: <xmx:zydfXhm7Me5xWYT5cmsU_tiIWOpy0DlyrsAiR6ujwRzftKhYbxa-mA>
 <xmx:zydfXiXC-9ORrKCcOWvtvMsxlKScdOM6YYf7MzldND8zn3fvnzZOHA>
 <xmx:zydfXiPiHN7yXqFVo6b7Um0wyQ1Y46MCoX9RbifqDtCaEfBqAfQGEQ>
 <xmx:0CdfXosCFPQjzCzSOOFcSm_PkXFaYWCUOPIG6c6ZLMixkC2RJefo4w>
Received: from vm-mail (x4dbf52dd.dyn.telefonica.de [77.191.82.221])
 by mail.messagingengine.com (Postfix) with ESMTPA id 641A230614FA;
 Tue,  3 Mar 2020 23:00:14 -0500 (EST)
Received: from localhost (xps [10.192.0.12])
 by vm-mail (OpenSMTPD) with ESMTPSA id cd18815d
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO); 
 Wed, 4 Mar 2020 04:00:11 +0000 (UTC)
Date: Wed, 4 Mar 2020 05:01:02 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: Olaf Hering <olaf@aepfle.de>, Paul Menzel <pmenzel@molgen.mpg.de>,
 grub-devel@gnu.org
Subject: Re: master fails to create moddep.lst, related to luks2 changes
Message-ID: <20200304040102.GA8913@xps>
References: <20200303094824.297e6f84.olaf@aepfle.de>
 <85a85a78-0d54-0c4c-b93f-cc56c7658eb9@molgen.mpg.de>
 <20200303162837.GA10784@aepfle.de>
 <20200303165224.lkrobfkcheiombfz@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature"; boundary="J/dobhs11T7y2rNN"
Content-Disposition: inline
In-Reply-To: <20200303165224.lkrobfkcheiombfz@tomti.i.net-space.pl>
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
 [fuzzy]
X-Received-From: 66.111.4.26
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
X-List-Received-Date: Wed, 04 Mar 2020 04:00:21 -0000


--J/dobhs11T7y2rNN
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Tue, Mar 03, 2020 at 05:52:24PM +0100, Daniel Kiper wrote:
> Adding Patrick...
>=20
> On Tue, Mar 03, 2020 at 05:28:37PM +0100, Olaf Hering wrote:
> > On Tue, Mar 03, Paul Menzel wrote:
> >
> > > Please bisect the problem to found out the commit introducing the bui=
ld regression in your environment.
> >
> >
> > git bisect start
> > # bad: [d5a32255de0e073881980fca0262000c865b30dd] misc: Make grub_strto=
l() "end" pointers have safer const qualifiers
> > git bisect bad d5a32255de0e073881980fca0262000c865b30dd
> > # good: [4e75b2ae313b13b5bfb54cc5e5c53368d6eb2a08] sparc64: Fix BIOS Bo=
ot Partition support
> > git bisect good 4e75b2ae313b13b5bfb54cc5e5c53368d6eb2a08
> > # good: [528938d503088ce0e2fe7d83f8f711efefaed0fd] json: Import upstrea=
m jsmn-1.1.0
> > git bisect good 528938d503088ce0e2fe7d83f8f711efefaed0fd
> > # bad: [8c2c35dcc027a77aee48de89093d8770de0a8cf8] kern: Add %X option t=
o printf functions
> > git bisect bad 8c2c35dcc027a77aee48de89093d8770de0a8cf8
> > # bad: [365e0cc3e7e44151c14dd29514c2f870b49f9755] disk: Implement suppo=
rt for LUKS2
> > git bisect bad 365e0cc3e7e44151c14dd29514c2f870b49f9755
> > # good: [9fbdec2f6b4fa8b549daa4d49134d1fe89d95ef9] bootstrap: Add gnuli=
b's base64 module
> > git bisect good 9fbdec2f6b4fa8b549daa4d49134d1fe89d95ef9
> > # good: [dd3f49b106497416d4da557e8d583e1e9d6f2357] luks: Move configura=
tion of ciphers into cryptodisk
> > git bisect good dd3f49b106497416d4da557e8d583e1e9d6f2357
> > # first bad commit: [365e0cc3e7e44151c14dd29514c2f870b49f9755] disk: Im=
plement support for LUKS2
> >
> > This is always a clean build.
> >
> > Full logfile at https://build.opensuse.org/package/live_build_log/home:=
olh/grub2/SLE_15/x86_64
> > # curl https://build.opensuse.org/build/home:olh/SLE_15/x86_64/grub2/_l=
og
>=20
> Patrick, could you take a look at this?

Will do. Currently traveling because of a conference until Saturday, but
I'll try to find some time on Sunday.

> > Where is grub_debug_malloc/grub_debug_free supposed to come from?
>=20
> IIRC these are memory allocator debug functions. It seems to me that
> --disable-mm-debug is a culprit...
>=20
> Daniel

--J/dobhs11T7y2rNN
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCAAdFiEEtmscHsieVjl9VyNUEXxntp6r8SwFAl5fJ/wACgkQEXxntp6r
8SwVaQ//ZOgljCsinBRCMhOAfVv6y0ze5+qS/DhxHpyv9gOanhQk9VxkBbpZDy1h
y5nal0HkRQpsuNTYNcV82wPMyayeNVa/NgGNZ1flFCBHfdKzRQ73CkdDOS/E51D9
YOdv4i1ZXQ/Oe2oIRVES1XdEq1vzIc95//6ZvHHRYmi2yQ4IUvEzlwbE6fPgsksv
KsCOtg43QznC5L2fIjeCZ0s4rgvKmDsqACANbssq/xqSc3TvcsktP3MBzRZQ8aRs
pbTliIhSUmn9azuGkM0K1nWvEzktqXVuQYwaLm1/H89V51ejpzFLnpdY8SV2W66T
0UFjSbBkMVu+m1fRuiia8p4SahTbpmDxcJNd/qN2pX4MJPrdHpg3cFUi76nq5ftM
gn6SYTjiUe1NUVG+GgPFeNZqZJeWIH5ApnnkG3PwbxrRBDErHUHti4K2Lrs1WnaO
Arp6YddioH2D4xGiH/N8VWcSfsuWai3l2P7bTNvx5HWid/SqJ5OGhkMTh2mFcdpu
72M5VkdJxyJ0j8CklgHUxXvkIYEo1MuekVzPS1eMvELLgWq2B/LEuDDxlNpFH/1N
cYyrRMU7WxTUE5YYjdxzHNW9O7iSrvq5JBu6fNf39elFIJAjmygWI6xxJM1dACmY
EQkMokjoRG4mV55rYe+ONQ6EgmYgZVhB3XplGcWhOJNItp8Y0TI=
=rFnI
-----END PGP SIGNATURE-----

--J/dobhs11T7y2rNN--

