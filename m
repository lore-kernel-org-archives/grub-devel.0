Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1ko05F-0004FG-MK
	for mharc-grub-devel@gnu.org; Sat, 12 Dec 2020 03:16:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:57918)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ps@pks.im>) id 1ko05D-0004DC-JJ
 for grub-devel@gnu.org; Sat, 12 Dec 2020 03:16:51 -0500
Received: from wout2-smtp.messagingengine.com ([64.147.123.25]:48735)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ps@pks.im>) id 1ko05B-0005sL-TI
 for grub-devel@gnu.org; Sat, 12 Dec 2020 03:16:51 -0500
Received: from compute1.internal (compute1.nyi.internal [10.202.2.41])
 by mailout.west.internal (Postfix) with ESMTP id 9137076A;
 Sat, 12 Dec 2020 03:16:48 -0500 (EST)
Received: from mailfrontend1 ([10.202.2.162])
 by compute1.internal (MEProxy); Sat, 12 Dec 2020 03:16:48 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=date
 :from:to:cc:subject:message-id:references:mime-version
 :content-type:in-reply-to; s=fm2; bh=iKO51Fy0C9aDcRWApew+md0kBqe
 LN8880HihONADtDY=; b=Jb3bWy9yQad9tPY90HljNBn4WmaUolYwbXRAI7LBIV9
 F2M70xNhxOSNVy7YF029pm51mcjE30AjxnVpDiOebhrqyeaVRwKMKWGEUCYEYEsu
 Ve8QMpXn3bPqX/SUEmAYJASNyD/RPpS+sJrLm9Vog6/NEzoj3iC7iPlMqzEUk+uQ
 hbNZytK5RvEno0PNIpHRmMk07F4oJlfyAf9raCKv4e8Xl7Ax1Pkf4Gtn1WddDuVt
 yLBbL3aijdCX2JPY7cs+1tM/sniPw+av8vkyOV/I3ihlh8+Jxo3bvQCG5ofG7vhx
 BY2ylg8ly4R6qUcL0rEsypBAJIxJ62/Mj/2fLh/1t0A==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to:x-me-proxy
 :x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; bh=iKO51F
 y0C9aDcRWApew+md0kBqeLN8880HihONADtDY=; b=WppCWGdzfjLh5hJgOppLn3
 uYhboJdTl/asXVFWMzZP8V9pClslkUBoI82CwR0J4SyzpD39n+4VcvnnU2cQ8dVk
 S13VTruqXOertIQVFz3NvkVSxW+FGL7Yjsr0xS/cx8si9qAVzcrcDKVzUOkA8DJu
 jfyDQAB300g0tjcQRLiJyPLr49AXiPmS/y8Ups0ueuCeEQG2jmNYbPJ5LQ9kwX9c
 Nl1TVRFUEwcWXKMpYkgiIjEUcrJ9xs05qe/UjsTpaymn1AXn8u0wIVaXEe+8zR4W
 RqVDC/TdvQ1y+l4Re+G8sF3EEeP6WI1lNMATywoPnMnh9mdkY4At/Zv7wwk1C3ZQ
 ==
X-ME-Sender: <xms:cHzUX_bGKMrKtsaT48Ez5mdUQgvpYa05pcusu92Xo5qhyLqHB3PnQQ>
 <xme:cHzUX-bW27xOdXf6unQYH5_KNgtp62YxBGfPEliekK-SlroNq61myCPZL4VVjEHL5
 soJsUUD57IF_LqkJg>
X-ME-Proxy-Cause: gggruggvucftvghtrhhoucdtuddrgedujedrudekfedguddulecutefuodetggdotefrod
 ftvfcurfhrohhfihhlvgemucfhrghsthforghilhdpqfgfvfdpuffrtefokffrpgfnqfgh
 necuuegrihhlohhuthemuceftddtnecusecvtfgvtghiphhivghnthhsucdlqddutddtmd
 enucfjughrpeffhffvuffkfhggtggujgesghdtreertddtvdenucfhrhhomheprfgrthhr
 ihgtkhcuufhtvghinhhhrghrughtuceophhssehpkhhsrdhimheqnecuggftrfgrthhtvg
 hrnhepheeghfdtfeeuffehkefgffduleffjedthfdvjeektdfhhedvlefgtefgvdettdfh
 necukfhppeejjedrudeluddruddtrdduleegnecuvehluhhsthgvrhfuihiivgepfeenuc
 frrghrrghmpehmrghilhhfrhhomhepphhssehpkhhsrdhimh
X-ME-Proxy: <xmx:cHzUXx98FXQ-7dEwxIh4L4oiNgjsdalZSsgTkrkZ8E3z7OzVxpDntw>
 <xmx:cHzUX1ofIU7BFzTwM3JNzHlAyIYqJKE4TqqsZCinQu9yGR1-pIEGCg>
 <xmx:cHzUX6r5gDUKEq8JOJBfUxA--3csXUwl5w_-U97AVDMH0rZVsTYzVw>
 <xmx:cHzUXxRepKh1BuVgJ584NrHuIfizbZ2vETpHOR5ABPmYY3iTnmefRg>
Received: from vm-mail (x4dbf0ac2.dyn.telefonica.de [77.191.10.194])
 by mail.messagingengine.com (Postfix) with ESMTPA id 939BF24005A;
 Sat, 12 Dec 2020 03:16:47 -0500 (EST)
Received: from localhost (ncase [10.192.0.11])
 by vm-mail (OpenSMTPD) with ESMTPSA id 153cf33f
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO); 
 Sat, 12 Dec 2020 08:16:46 +0000 (UTC)
Date: Sat, 12 Dec 2020 09:16:45 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org, Daniel Kiper <dkiper@net-space.pl>
Subject: Re: [PATCH v8 16/18] mips: Enable __clzdi2()
Message-ID: <X9R8bUnPKJSYZ4+1@ncase>
References: <cover.1604723348.git.development@efficientek.com>
 <cover.1607466704.git.development@efficientek.com>
 <60e37ca9fffb22c31e5d7085345db8e31c8d9967.1607466704.git.development@efficientek.com>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="XwZtxXvW48rZrqBu"
Content-Disposition: inline
In-Reply-To: <60e37ca9fffb22c31e5d7085345db8e31c8d9967.1607466704.git.development@efficientek.com>
Received-SPF: pass client-ip=64.147.123.25; envelope-from=ps@pks.im;
 helo=wout2-smtp.messagingengine.com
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
X-List-Received-Date: Sat, 12 Dec 2020 08:16:51 -0000


--XwZtxXvW48rZrqBu
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 08, 2020 at 04:45:47PM -0600, Glenn Washburn wrote:
> This patch is similiar to commit 9dab2f51e (sparc: Enable __clzsi2() and
> __clzdi2()) but for MIPS target and __clzdi2 only, __clzsi2 was already
> enabled.
>=20
> Signed-off-by: Glenn Washburn <development@efficientek.com>
> Suggested-by: Daniel Kiper <dkiper@net-space.pl>

Reviewed-by: Patrick Steinhardt <ps@pks.im>

> ---
>  grub-core/kern/compiler-rt.c | 2 +-
>  include/grub/compiler-rt.h   | 2 +-
>  2 files changed, 2 insertions(+), 2 deletions(-)
>=20
> diff --git a/grub-core/kern/compiler-rt.c b/grub-core/kern/compiler-rt.c
> index a464200c6..2057c2e0c 100644
> --- a/grub-core/kern/compiler-rt.c
> +++ b/grub-core/kern/compiler-rt.c
> @@ -448,7 +448,7 @@ __clzsi2 (grub_uint32_t val)
>  }
>  #endif
> =20
> -#if defined(__riscv) || defined(__sparc__)
> +#if defined(__mips__) || defined(__riscv) || defined(__sparc__)
>  int
>  __clzdi2 (grub_uint64_t val)
>  {
> diff --git a/include/grub/compiler-rt.h b/include/grub/compiler-rt.h
> index 7591980b4..17828b322 100644
> --- a/include/grub/compiler-rt.h
> +++ b/include/grub/compiler-rt.h
> @@ -115,7 +115,7 @@ int
>  EXPORT_FUNC (__clzsi2) (grub_uint32_t val);
>  #endif
> =20
> -#if defined(__riscv) || defined(__sparc__)
> +#if defined(__mips__) || defined(__riscv) || defined(__sparc__)
>  int
>  EXPORT_FUNC (__clzdi2) (grub_uint64_t val);
>  #endif
> --=20
> 2.27.0
>=20

--XwZtxXvW48rZrqBu
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEF9hrgiFbCdvenl/rVbJhu7ckPpQFAl/UfGwACgkQVbJhu7ck
PpQgSQ/9FnVLQv2fs+BSWuYe/WLp5T8zZwHswmqXV1D8PN8mMpMrBAGvdE6ehD9g
YuB5MyvMZXyxDFiK5/I2BTYMZPMyL5z5ng5Okr2Yd/7aMMNDhjmFBet3LPxdYfcW
uOQxYgH7xAPTD8j5o2+3xrESVRfh72BG/ARU84d9O1yk9CkTe3wQ+qiolbkTqs3A
5Pi9l1Nq+5Gqj43hofCPq4VaE5YR+GSa8GXGteSBdz5Rpkn6S/+ntr9hlFL6b62Z
DM3fZLgCKMfq/106fE9rJ0eX6dS7fxJECeJFrSEBCOzodZeBm5oRNY/z5k17RjSY
sXzbHeioj0qw53xwJIta00v39gktH4+Gte3bAE7lMxL2RCcoZeDvUFy+EUMgrACF
1S94Ep3t0VvSfAHxxziiMQ5PYfvB9xFSr0nXFAABAerm79ezXypiDMv5nlPGVq5h
Lebp/NfS9tE5AF2tQXMU1fOdwCiYzzdULEjHXZ9KtNE1AEv3/ue4xm8gfHRW5TXm
Ucsbgj5a1F/MeLf7xuEpuPiUf6x0Ip4MvSSS0CCaoTUe4H1tCmOL2tKYPMlSoKiE
wFibp0odcAXXPrm889/6Q0oT39FUAQoA7Oy9fbSwkDahclcWYOZAuFJ8A4bidWUN
0pYx+zaQd3uEgkD03UHcevdynvuAx59TT3bBV8yCXGPHEy54U8E=
=xmEF
-----END PGP SIGNATURE-----

--XwZtxXvW48rZrqBu--

