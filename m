Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id DEFA4CAC5B9
	for <grub-devel@archiver.kernel.org>; Mon, 29 Sep 2025 20:00:24 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v3K2K-0003Rh-3j; Mon, 29 Sep 2025 15:59:52 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <benh@debian.org>) id 1v3HyI-0000nX-Qt
 for grub-devel@gnu.org; Mon, 29 Sep 2025 13:47:35 -0400
Received: from stravinsky.debian.org ([2001:41b8:202:deb::311:108])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <benh@debian.org>) id 1v3HyC-0001pu-OZ
 for grub-devel@gnu.org; Mon, 29 Sep 2025 13:47:34 -0400
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=debian.org; 
 s=smtpauto.stravinsky;
 h=X-Debian-User:MIME-Version:Content-Type:References:
 In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Reply-To:
 Content-Transfer-Encoding:Content-ID:Content-Description;
 bh=d5pt3yr0aFKoGaMEhHYbAAY8QJ4jDenAXx0LAn50OF4=; b=G3xBJLaCGVYNG1jDe+kNgz4c75
 COdect+k+6SoMxnpZdWf8319Vp2IelOM/o+mEPlxz0XCwh+5CGQYRKhdwUx3sge2kk4yKjGJC/sU6
 fJQzB3Gc8i7uxEjo+OW/WH06xwNez/Shb9MF+BThDrelYE6Woen4ta3+hqbi4SvCHNnDQfwvF0LwU
 1wUroMYO7HvXnlLwAPUqYMKTxw6fzHw3ZZe9ojCSmv6rwd52s5JVuDNHagY19K38Trkc/M22Qh7L5
 9X+WhiZcJyJgKngsnBmh2+QnR/yyUgeziigqAwEdnEeCixclYlc/iXhQNGi4X6Tare8n1wvYJ4XqW
 66cBmkiw==;
Received: from authenticated user by stravinsky.debian.org with esmtpsa
 (TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
 (Exim 4.94.2) (envelope-from <benh@debian.org>)
 id 1v3Hy2-005uAy-2T; Mon, 29 Sep 2025 17:47:18 +0000
Message-ID: <d1ed4189e27a42d6a206e7135811d366ad52b7fd.camel@debian.org>
Subject: Re: [PATCH 0/1] Correct Video Corruption for EFI Plus Bochs
From: Ben Hutchings <benh@debian.org>
To: Askar Safin <safinaskar@zohomail.com>, The development of GNU GRUB
 <grub-devel@gnu.org>, Andrew Hamilton <adhamilt@gmail.com>
Cc: "daniel.kiper" <daniel.kiper@oracle.com>, bluca <bluca@debian.org>, kibi
 <kibi@debian.org>
Date: Mon, 29 Sep 2025 19:47:11 +0200
In-Reply-To: <19993c7fe3e.11742c1c455552.7689013802903905281@zohomail.com>
References: <20250928142949.142548-1-adhamilt@gmail.com>
 <19993c7fe3e.11742c1c455552.7689013802903905281@zohomail.com>
Organization: Debian
User-Agent: Evolution 3.56.2-2+b1 
MIME-Version: 1.0
X-Debian-User: benh
Received-SPF: none client-ip=2001:41b8:202:deb::311:108;
 envelope-from=benh@debian.org; helo=stravinsky.debian.org
X-Spam_score_int: -23
X-Spam_score: -2.4
X-Spam_bar: --
X-Spam_report: (-2.4 / 5.0 requ) BAYES_00=-1.9, DKIM_INVALID=0.1,
 DKIM_SIGNED=0.1, RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001, SPF_NONE=0.001,
 UNPARSEABLE_RELAY=0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Mon, 29 Sep 2025 15:59:46 -0400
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
Content-Type: multipart/mixed; boundary="===============0419144601963971813=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org


--===============0419144601963971813==
Content-Type: multipart/signed; micalg="pgp-sha512";
	protocol="application/pgp-signature"; boundary="=-Xxoxk8+aUylFpi4mtOib"


--=-Xxoxk8+aUylFpi4mtOib
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, 2025-09-29 at 08:43 +0400, Askar Safin wrote:
>  ---- On Sun, 28 Sep 2025 18:29:48 +0400  Andrew Hamilton <adhamilt@gmail=
.com> wrote ---=20
>  > Disable building video_bochs for EFI x86 platforms. For EFI platforms
>  > efi_gop or efi_uga should provide the video support. Currently,
>=20
> Thank you! I tested your patch, and it indeed solves the issue.
> But the problem still exists if I pass "-vga cirrus" to Qemu.
> I. e. we need to disable video_cirrus, too.
>=20
> So, please, disable ALL video drivers, except for efi_gop and efi_uga.

I support this request.

> And this should apply to all UEFI architectures, not only to x86.

I'm not sure about this, though.  On x86 it seems safe to assume that
the system firmware and discrete graphics cards have a UEFI graphics
driver and support GOP.  On other platforms, UEFI may be implemented by
U-Boot, where video support is optional.  So this could be a regression
for them.

Ben.

--=20
Ben Hutchings - Debian developer, member of kernel, installer and LTS
teams

--=-Xxoxk8+aUylFpi4mtOib
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEErCspvTSmr92z9o8157/I7JWGEQkFAmjaxh8ACgkQ57/I7JWG
EQnrQxAAv5aTgeaK3ABH9beJx86nADO10QX0BWlGk94z6/VO6aqPnfcuD+K2Ns4h
Y14xjCVkkWgOHu6FK0lGoRoisLwrVeZQ+Iw6jNFKAjt84MzuKL4JppQvI/hK75NO
8RHhobmKXCDSxdm7zWxYkJOvHn/G9bDvGNPFtr3fzIW7mXwpZp2QvyYrNesu7UrD
swmWZseSfko0mVhlCHoa/7JHm2NKOdOqaljv0+Aetn3+aYsEz/+Ltw3QlgyMHZp0
VyyNayvUqPz/2zSuDe5DroUM42FLVpq1E2otw57w+p08o+qHAC4Tr0645pMzqsMI
uSpgq9XPb5vD6REBtoo5+8Q87R7AMX9JWZb95YdeIo7h0s2Gz7C5+slSsDSzH4Nm
naVNcgN3DgMRm4ZNuXo/HQorNnImbg5/sFCQdZeZ8KeBDnE82TDIkZwdD8WTy+xp
sS37UARZEFegW4nHlBTqj9Oj0ZE4fNMN44g16x+nILLNRxMpiIt7nQW5qMfEWTg/
dFETyI2LtWu6wMwAyGZ732cX2v+HQhtDWmCxcqXdMFkZrtl46SqNqxSsmqCqDygN
8ryjNa8BIv7QN0q1ubhaQgl5eEz5FL7aW4SPx4MmbW7MEtscWRDCivv/WEwYXsWm
T2Kql4KjLgZZRG6ULn4ZR3OVBhpne/dVPNYOK21L70Yux53uV88=
=1x2E
-----END PGP SIGNATURE-----

--=-Xxoxk8+aUylFpi4mtOib--


--===============0419144601963971813==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============0419144601963971813==--

