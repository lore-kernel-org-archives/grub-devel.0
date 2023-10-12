Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B8D56CDB47E
	for <grub-devel@archiver.kernel.org>; Thu, 12 Oct 2023 20:18:36 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qr28H-0001sU-7B; Thu, 12 Oct 2023 16:18:09 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alx@kernel.org>) id 1qr28F-0001sB-IL
 for grub-devel@gnu.org; Thu, 12 Oct 2023 16:18:07 -0400
Received: from sin.source.kernel.org ([2604:1380:40e1:4800::1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alx@kernel.org>) id 1qr28D-00008r-JO
 for grub-devel@gnu.org; Thu, 12 Oct 2023 16:18:07 -0400
Received: from smtp.kernel.org (transwarp.subspace.kernel.org [100.75.92.58])
 by sin.source.kernel.org (Postfix) with ESMTP id D237ACE28A6
 for <grub-devel@gnu.org>; Thu, 12 Oct 2023 20:17:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DBE50C433C8
 for <grub-devel@gnu.org>; Thu, 12 Oct 2023 20:17:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=kernel.org;
 s=k20201202; t=1697141866;
 bh=mDOfbZ/Jq87pVmVRsaByjtQ7wnQ+sEIPxel015fEPyQ=;
 h=Date:From:To:Subject:From;
 b=ZYpdAUPkRGY/e0AL11Dqfn22ynqgI1+MT6A/Fo24LUHUxGmJRDng27029HQCVuweb
 xHE7w0l+g7Yj7EPa3Qx1r3+wP3+LFBQR4iY5ukT4u/NYEYEac3AHhqAsexsEyvM61V
 75lMT+LcPYl/cQa20WSFqH97VrHOesd1wajGr1gk7SFpjCHFSZzviK0YRYcpzCEgDW
 2yV4N7axtwg0YhloSWl0oO0eYGKOBvIaNcdyuBb9/6Rfg2vf/OO5h9+YyWvxyFnbBf
 ZF+AM++WLdEE1Rnc0reNMtieIOsBlHLD+L0Q/0YKq4Sn+5IV0lwoSakl7jSCp8ogXs
 oI7QlfiuvmhJw==
Date: Thu, 12 Oct 2023 22:17:43 +0200
From: Alejandro Colomar <alx@kernel.org>
To: grub-devel@gnu.org
Subject: Form feed in source code
Message-ID: <ZShUZ3lDN7pitdAs@debian>
MIME-Version: 1.0
Received-SPF: pass client-ip=2604:1380:40e1:4800::1;
 envelope-from=alx@kernel.org; helo=sin.source.kernel.org
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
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
Content-Type: multipart/mixed; boundary="===============0244724723710144470=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org


--===============0244724723710144470==
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="hDm0y4mBMiAJAEAd"
Content-Disposition: inline


--hDm0y4mBMiAJAEAd
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Date: Thu, 12 Oct 2023 22:17:43 +0200
From: Alejandro Colomar <alx@kernel.org>
To: grub-devel@gnu.org
Subject: Form feed in source code

Hi,

I've just downloaded to git repository, and found that there are form
feeds ('\f') all around the code.  Are these on purpose, or are they
accidental?  Would you want a patch for removing them?

Thanks,
Alex

--=20
<https://www.alejandro-colomar.es/>

--hDm0y4mBMiAJAEAd
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEE6jqH8KTroDDkXfJAnowa+77/2zIFAmUoVGcACgkQnowa+77/
2zLZBw/+LlKPPm6YHBUoggLfwW2rcrSZNsCTyj/CfUTzrc+WUABPMSICTTYQxvuJ
LAitEKdcCVQkIHpeIH6OZqA4aFJNlz2DZVQNWlbV7E4xIcpudzd/x687H+6pdEBM
WDCpzzao6HHxBN07KPlwG7lcQElgJ0ZgXtKFGh4Ojo9tsOP5MQUc6paO/b341j0H
OFXnb3eBdUKKf4LwPNiY3RgrPcq1dXG387Xrq+TYT3CYxCICgsMMbF3er7OUgqc+
QQ1Z9k1oNgVYHyyGjz/X+M8pCpb/XSzgI29aMMZ+R+QFCUQz8gYL2h0b8nHbXdNn
4sPhqLv6VKWYqO8zUTsY1wjnwSxF5t3OwWouGr3Tqu9nPoNxwGgasF8OzOCVxdHv
STVzQ4Aidmk3xsitmmNlPuyTqHLs8WRlGCcu+IshzE9efFrQAP+O8V2gnUaluyUZ
WNsV1dQJV05w1BpHLiGXq4jq9QiBUzzTtO8dMbhHXmWDOizpuBZ5/kt8CGimCXOi
uiHvkbwyQRe4A3JjOCcvnqL/B1huYlZ5qcDtOdYOqlFFDfKbBLg8Xth1EgPuABql
7MNi+1IIRfoi9ReT6qD2iNTzDfldJAsmzUWUqmlRn4sbRUmRqw8aWvHEF5pjs+xf
NBR+JUJBBhcRu0mVoDjcTVXtlk79sQvfuRs6LSmZ1En4tC1GI9g=
=6PxO
-----END PGP SIGNATURE-----

--hDm0y4mBMiAJAEAd--


--===============0244724723710144470==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============0244724723710144470==--

