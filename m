Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 1790DE7717F
	for <grub-devel@archiver.kernel.org>; Tue, 17 Dec 2024 21:10:25 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tNepF-0003Xo-MO; Tue, 17 Dec 2024 16:09:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <demi@invisiblethingslab.com>)
 id 1tNeIT-00046D-Pe
 for grub-devel@gnu.org; Tue, 17 Dec 2024 15:36:02 -0500
Received: from fhigh-a7-smtp.messagingengine.com ([103.168.172.158])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <demi@invisiblethingslab.com>)
 id 1tNeIS-0002xV-0K
 for grub-devel@gnu.org; Tue, 17 Dec 2024 15:36:01 -0500
Received: from phl-compute-06.internal (phl-compute-06.phl.internal
 [10.202.2.46])
 by mailfhigh.phl.internal (Postfix) with ESMTP id 64F7711401C3;
 Tue, 17 Dec 2024 15:35:57 -0500 (EST)
Received: from phl-mailfrontend-01 ([10.202.2.162])
 by phl-compute-06.internal (MEProxy); Tue, 17 Dec 2024 15:35:57 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 invisiblethingslab.com; h=cc:cc:content-type:content-type:date
 :date:from:from:in-reply-to:in-reply-to:message-id:mime-version
 :references:reply-to:subject:subject:to:to; s=fm1; t=1734467757;
 x=1734554157; bh=T1tMnhDZHQ3tt8L7QYP4mk6nz85st/CGqDCPfusn0DM=; b=
 td2twgTMcfJ1lyTH0Mo9SvQWP998VS5ct2C49CTedQAghj01MJA8wIuvIXU6Wif8
 7qTKBGgSzMmYlH8glOa22ySE290+FIZPlCzrDm/3NWSXUGHeHbXZClKvf430zaRW
 SQer4l4guGqqsoDHoE4SPMwcqfsGhhrf9CHwUrccCjsvmhB2Cmzao8MNChM29tgr
 9wcPPPv0tUHjZpLKP+xGjKMxUW/wVFZngxOeJqd8SrgycAe27K38g0PW2/Iup3sq
 t9xHKY4w8LA3qDg1Tg8Nf5wo6AwDj7QfUNDCVmDHb370aXcPWgKzeJ7q5gJG6ZMw
 cj/g9v4mNmpUbdwEgYqznw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:cc:content-type:content-type:date:date
 :feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
 :message-id:mime-version:references:reply-to:subject:subject:to
 :to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
 1734467757; x=1734554157; bh=T1tMnhDZHQ3tt8L7QYP4mk6nz85st/CGqDC
 Pfusn0DM=; b=Gk6EeSXpOmlkHmT0CBZ0/50AjsQ4G1BJbT/sCMhU1hSTYzSqUHD
 ozkujCu/+F/8INlnfkoYWSu9JesEV3WxghWcSYicg/Q5oKp59fx02RVXdvaFM8Fs
 cPYFFuyRMP+n1qhEd+Eduvxr6fTCEemtYW98LaBMllnSdu8NZy/XXlBDtAgdJXBf
 1fAzKfeRhpK7GuuBOIIwX4XZASHICm1N4oHTuo1N7rLzrCBz9+CC5L0fG7gI1bHO
 HCXNEk61b7fREMu1qrxJaO6UZGg48R1DmzhbScv1N8UlCsd3idtnxiVAwMZMmGe7
 5IBOrqFv+i3BDqZo90c6HdK1r/TmtHN2SPQ==
X-ME-Sender: <xms:rOBhZ0C1rB467ZBO0twsEIFMRD6fQvJBOMckTcMy1Y2KvI87qH8MMA>
 <xme:rOBhZ2jIVhmSD1cIduRW7XjOgaUtYnCvQEGIJtnZnOtEiitU4MQnQFscXwzrGJ07j
 Vt6sMMHvi64UcI>
X-ME-Received: <xmr:rOBhZ3kcQakUrA93PSoBkm0SOUN3K7bXUH9jzw7ZPEmFmh2bWclHBAbsNQ>
X-ME-Proxy-Cause: gggruggvucftvghtrhhoucdtuddrgeefuddrleehgddugeduucetufdoteggodetrfdotf
 fvucfrrhhofhhilhgvmecuhfgrshhtofgrihhlpdggtfgfnhhsuhgsshgtrhhisggvpdfu
 rfetoffkrfgpnffqhgenuceurghilhhouhhtmecufedttdenucesvcftvggtihhpihgvnh
 htshculddquddttddmnecujfgurhepfffhvfevuffkfhggtggujgesghdtreertddtvden
 ucfhrhhomhepffgvmhhiucforghrihgvucfqsggvnhhouhhruceouggvmhhisehinhhvih
 hsihgslhgvthhhihhnghhslhgrsgdrtghomheqnecuggftrfgrthhtvghrnhepudeileef
 ueetvdelheeuteffjeegjeegffekleevueelueekjeejudffteejkeetnecuvehluhhsth
 gvrhfuihiivgeptdenucfrrghrrghmpehmrghilhhfrhhomhepuggvmhhisehinhhvihhs
 ihgslhgvthhhihhnghhslhgrsgdrtghomhdpnhgspghrtghpthhtohepjedpmhhouggvpe
 hsmhhtphhouhhtpdhrtghpthhtohepiiguvghnvghkrdhkrggsvghlrggtsehgmhgrihhl
 rdgtohhmpdhrtghpthhtohepghhlrghsshdrshhusehsuhhsvgdrtghomhdprhgtphhtth
 hopehhvghmihhnghdriihhrghosehsuhhsvgdrtghomhdprhgtphhtthhopehlihhnuhig
 qdhlvhhmsehlihhsthhsrdhlihhnuhigrdguvghvpdhrtghpthhtohepmhgthhgrnhhgse
 hsuhhsvgdrtghomhdprhgtphhtthhopehgrhhusgdquggvvhgvlhesghhnuhdrohhrghdp
 rhgtphhtthhopehuthhilhdqlhhinhhugiesvhhgvghrrdhkvghrnhgvlhdrohhrgh
X-ME-Proxy: <xmx:rOBhZ6xBvQKWG0CFK3FRldkqbdvn9CXG2gNtedrtxK6A48nWs9IAjQ>
 <xmx:reBhZ5RCaSL3fyMCtYum3mCa6gfe1ek3GL75mEDRPBmHGl6tBAa6FA>
 <xmx:reBhZ1bt-HEJHEE9lTPXiV61fTjNM-G1nWAQgjEdKz9jDMdPulqHiA>
 <xmx:reBhZyTjHf4VLrGMjXwxxZGnh2ZdAelOwIB90RA-g81vfcE-g3sl1g>
 <xmx:reBhZ6Q8I959EBa49SpaSNGFPNL13BMuWikyhuHJx2nOxFYkkW4KmGrc>
Feedback-ID: iac594737:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 17 Dec 2024 15:35:56 -0500 (EST)
Date: Tue, 17 Dec 2024 15:32:50 -0500
From: Demi Marie Obenour <demi@invisiblethingslab.com>
To: Zdenek Kabelac <zdenek.kabelac@gmail.com>, Glass Su <glass.su@suse.com>,
 Heming Zhao <heming.zhao@suse.com>
Cc: "linux-lvm@lists.linux.dev" <linux-lvm@lists.linux.dev>,
 mchang@suse.com, grub-devel@gnu.org, util-linux@vger.kernel.org
Subject: Re: is it possible to add a new filter to detect unusable partition
 types
Message-ID: <Z2HgqxuHQ0elvy8T@itl-email>
References: <826b5136-7ee1-4664-98d6-a3441883f53e@suse.com>
 <43D73CB9-32E4-405E-93A9-E985C94F4A9E__33327.0934455626$1734427189$gmane$org@suse.com>
 <ec0d03c0-40b0-4719-a020-9bae7a3241ec@gmail.com>
MIME-Version: 1.0
In-Reply-To: <ec0d03c0-40b0-4719-a020-9bae7a3241ec@gmail.com>
Received-SPF: pass client-ip=103.168.172.158;
 envelope-from=demi@invisiblethingslab.com;
 helo=fhigh-a7-smtp.messagingengine.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, SPF_HELO_PASS=-0.001, SPF_PASS=-0.001,
 URIBL_SBL_A=0.1 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Tue, 17 Dec 2024 16:09:48 -0500
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="===============2575449463100427286=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org


--===============2575449463100427286==
Content-Type: multipart/signed; micalg=pgp-sha256;
	protocol="application/pgp-signature"; boundary="IMQ1vNhaMg9QkojH"
Content-Disposition: inline


--IMQ1vNhaMg9QkojH
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Date: Tue, 17 Dec 2024 15:32:50 -0500
From: Demi Marie Obenour <demi@invisiblethingslab.com>
To: Zdenek Kabelac <zdenek.kabelac@gmail.com>, Glass Su <glass.su@suse.com>,
	Heming Zhao <heming.zhao@suse.com>
Cc: "linux-lvm@lists.linux.dev" <linux-lvm@lists.linux.dev>,
	mchang@suse.com, grub-devel@gnu.org, util-linux@vger.kernel.org
Subject: Re: is it possible to add a new filter to detect unusable partition
 types

On Tue, Dec 17, 2024 at 11:21:26AM +0100, Zdenek Kabelac wrote:
> Dne 17. 12. 24 v 10:13 Glass Su napsal(a):
> >=20
> > > On Dec 17, 2024, at 16:34, Heming Zhao <heming.zhao@suse.com> wrote:
> > >=20
> > > Hi LVM2 maintainers,
> > >=20
> > > One of SUSE's customers encountered an issue with LVM2. The user crea=
ted several partitions, one of which was marked as "BIOS boot" (4) instead =
of "LINUX LVM" (8E). Subsequently, the user ran pvcreate/vgcreate/lvcreate =
on this partition. During a system update, grub2-install installed GRUB2 in=
 the "BIOS boot" partition, resulting in LVM2 metadata corruption.
> > >=20
> > > The root cause of this issue is that grub2-install targets the "BIOS =
boot" partition when this lvm2 device is specified for installation. If the=
 user had initially marked the partition as "LINUX LVM", grub2-install woul=
d not have chosen this partition.
> > >=20
> > > On the other hand, it would be beneficial if LVM2 could implement a n=
ew filter or a filter function to detect and exclude the "BIOS boot" partit=
ion from being considered a valid target for LVM2 device creation. This cou=
ld involve issuing a warning or error message to alert the user of the pote=
ntial conflict. This may also help user to notice the issue more easily.
>=20
> Hi
>=20
> lvm2 is using  blkid to detect 'present' signature on a block device - and
> normally prompt to confirm wiping such signature.
>=20
> We may possibly add similar logic for 'partition signatures'.
>=20
> However there is still the plain fact that lvm2  with  --force  or even j=
ust
> '--yes' option is assumed to simply proceed  and clean&clear such
> conflicting signatures and simply makes the block device to be a PV.
>=20
> All that said IMHO primary bug here is within  'grub2-install'  which sim=
ply
> should not be blindingly overwriting  block device which is in use - this
> should be fixed ASAP as there is the biggest risk of data loss, although I
> guess everyone is using  'grub2-install --force'  - as without this option
> (even in my personal experience) is typically refusing to do any work....
>=20
> And same applies to most UI tools I've seen that use lvm2 - all seem to be
> pushing  '--force & --yes' with each it emitted lvm2 command...

If prompts were in a machine-parsable format, tools that used lvm2 could
differentiate between ones that should automatically be responded to
with "yes" and ones that should not.
--=20
Sincerely,
Demi Marie Obenour (she/her/hers)
Invisible Things Lab

--IMQ1vNhaMg9QkojH
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAEBCAAdFiEEopQtqVJW1aeuo9/sszaHOrMp8lMFAmdh3/oACgkQszaHOrMp
8lPXHg/+MNPwDkHJXtmyUeG0MhCMYu+2dLMiCx+wYbmPy3D6OwMgD9umCjJDfD8m
6oMAv4uyFSgXnVw3Jh/jA9O7P9C3355Hkj3hDOLAIZt0D6tdiLfNG6dZi5SbI4Rl
/f6CRUEfnMgH/UwSvlu/F2VDsxvZsWTuoqQnNfp6tCGUuYkua1V3xcIF3QTnJR6D
IJY6SWPPXKsh/bp2yQM57G7es/wm2fvNmOPaCMji2dt571Sd4r2VtIUmqhWHxmlh
m8A/seGRpH+p18DAkixDUfvzqoSV0BBcK7xkxD0cnNlhCBhBytvXyaBfYzs/zfHy
tz8+usnjrQxDkr45uDmC2rBRHrWxFzLJCd/mu1p0kIjFjkuI3SzePFAUCxm6kewx
trYvYRmj9SGTParNlpkq67tELMG2KJUNaWjKctPh+8Z+43faWwzJtFIoPOofQ5oZ
Axwc3x75Y4Dr3YxU2K+VinWwwq20CVc2j59ntULBztcj39o3Arzg8AyBm8Z5MPfl
eh0UZToBEVnXiSQrf4n2oQpbbZ8Age92GeqQ7zIOGC84zOrf59j226+aAigJYJ1r
pU2aMi5ac7QYrKn3R5RD/C1/zn3Tqm/i9U/pGQMh3sqX8avntXQ7tXpHARLU+gYN
kpzyuhFTbgbyJ70TnvRlkjsA8P3z7KUPwbP+ydscldHbML+yc4w=
=hJ+p
-----END PGP SIGNATURE-----

--IMQ1vNhaMg9QkojH--


--===============2575449463100427286==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============2575449463100427286==--

