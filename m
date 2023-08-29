Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 0B9C1C83F12
	for <grub-devel@archiver.kernel.org>; Tue, 29 Aug 2023 19:46:13 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qb4ef-0000eu-0w; Tue, 29 Aug 2023 15:45:37 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <olaf@aepfle.de>) id 1qb4bQ-0000UP-IB
 for grub-devel@gnu.org; Tue, 29 Aug 2023 15:42:16 -0400
Received: from mo4-p00-ob.smtp.rzone.de ([81.169.146.216])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <olaf@aepfle.de>) id 1qb4bM-0004PE-4L
 for grub-devel@gnu.org; Tue, 29 Aug 2023 15:42:16 -0400
ARC-Seal: i=1; a=rsa-sha256; t=1693338126; cv=none;
 d=strato.com; s=strato-dkim-0002;
 b=X1dYtzCowMtnbwA+lR0K4/alypvxTnuG1Zp5dlMAjodwIp3eRrSZmrHLfi2vYVswK4
 ZS2HMWnK2PRQR08ESzgM3ASbflT6bXeec6RHSwkULBqL8WNpiiCdZkNFYKXdorH/Z5kV
 1dyA4H8jTo33bw9zMuEgcQmQLVgZTAq6KfjQzbaCj4WNdQYVh8LOZ6FebjXf7agz+R3q
 vqvY/pKLUn2kb1uPKh0jx8cEL53JeLuuo6txYUlIxydfwux0Q0LZ6TxkINRD9lgGJbgV
 Ns/FfEU1TnjM2nBQ382xn3cQfOuFgbKoBpv463HItOCaRjFL4GLHJWijlY4tZgxzzsZY
 V/Vg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1693338126;
 s=strato-dkim-0002; d=strato.com;
 h=References:In-Reply-To:Message-ID:Subject:Cc:To:From:Date:Cc:Date:
 From:Subject:Sender;
 bh=TqfZKc69hyjTFbmy6k5Tm5IYeR6TPXPDi+ASpJm+wvo=;
 b=KsBLHC0YiSPkzvCZUwrRoH++w/isKKcr7KI+PUJvcdr7H5HeRVGyvt1iI/Y8G9QSdx
 /lMRh1y25aprZePSO7w9wBYH27nYcPJFGpXm/eQ81BPGozZ6O+atQEqXuLyICfllGjcJ
 WEG+0XTfRbq0UTQQt820tnuFfZzSa0Rp+9giFnZDbklEf+BihRiTRPS1clgfXwnKblmk
 vBhSrJWUgpH4g23LJK1XZC+hKyUzG4Zkkr/xYOAwEr7p6Q2QJaq9AZ9mZTsIaAT/bN62
 fHpiEtjYwoAui+N5dE2FuNTrnhiqqysz/18SZSkD3JTAnFlrwCU74UCn20MmVI+eGCkp
 4P0Q==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo00
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1693338126;
 s=strato-dkim-0002; d=aepfle.de;
 h=References:In-Reply-To:Message-ID:Subject:Cc:To:From:Date:Cc:Date:
 From:Subject:Sender;
 bh=TqfZKc69hyjTFbmy6k5Tm5IYeR6TPXPDi+ASpJm+wvo=;
 b=D1yAhqtqj7rUuqXmF07PkGwDzkuQmB0p/ZgYIaK0GVsEYVL3oCVEdM2KOMqVJnVTfm
 Im0XKfXMrQUUCCTXQ9kcR6jN+K9/tZFm9ZD6I33fKcdEOlL7JNAKt/aDtP+A0vXsizeS
 TqfxPYJEFUVreKzSE9HCcjX0r9IiPRLna9zPwkz8qXLE0x4liw/qCcGD2X4JkDM1aQSX
 Sm5w5s77IMcNEBziAtFRHmP55HYPqF7JPJ/WbsDdYimlJ4nsxY8j2Ssu4wO+i6n7qcVV
 dXMt8GcTeTqNOS2a2Zi5iXIp5MR2WjgUsoaublOhjaQ/iCrUrL05CyNGVK0GVxJ/YLCH
 oiCA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1693338126;
 s=strato-dkim-0003; d=aepfle.de;
 h=References:In-Reply-To:Message-ID:Subject:Cc:To:From:Date:Cc:Date:
 From:Subject:Sender;
 bh=TqfZKc69hyjTFbmy6k5Tm5IYeR6TPXPDi+ASpJm+wvo=;
 b=VS0xTjiPC6CtBlVi5nywLnDXOW8NM68PA7o6etYNvvAH3rAGtANFUEtEac4xAbfi35
 vhOtxKIG/+Cjg0meahBg==
X-RZG-AUTH: ":P2EQZWCpfu+qG7CngxMFH1J+3q8wa/QLpd5ylWvMDX3y/OuD5rXVisR5BhCIPE3sysa+UU7IFhRiQZ+dtlI2F9hsYoi+"
Received: from sender by smtp.strato.de (RZmta 49.8.1 AUTH)
 with ESMTPSA id gb2fcdz7TJg6X9q
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
 (Client did not present a certificate);
 Tue, 29 Aug 2023 21:42:06 +0200 (CEST)
Date: Tue, 29 Aug 2023 21:41:59 +0200
From: Olaf Hering <olaf@aepfle.de>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: Glenn Washburn <development@efficientek.com>, grub-devel@gnu.org, Oskari
 Pirhonen <xxc3ncoredxx@gmail.com>
Subject: Re: [PATCH v2 0/2] Fix documentation issues reported by Olaf
Message-ID: <20230829214159.4af0c537.olaf@aepfle.de>
In-Reply-To: <20230829144339.6l6hdls32qve4h4b@tomti.i.net-space.pl>
References: <cover.1692728553.git.development@efficientek.com>
 <20230824110249.3b19f52c.olaf@aepfle.de>
 <20230829144339.6l6hdls32qve4h4b@tomti.i.net-space.pl>
X-Mailer: Claws Mail 20230817T113819.a897c59c hat ein Softwareproblem,
 kann man nichts machen.
MIME-Version: 1.0
Received-SPF: none client-ip=81.169.146.216; envelope-from=olaf@aepfle.de;
 helo=mo4-p00-ob.smtp.rzone.de
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_NONE=0.001 autolearn=ham autolearn_force=no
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
Content-Type: multipart/mixed; boundary="===============0768953867405190173=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============0768953867405190173==
Content-Type: multipart/signed; boundary="Sig_/5uyKEI4G1Yc7QNOLrA/6zhk";
 protocol="application/pgp-signature"; micalg=pgp-sha256
Content-Transfer-Encoding: 7bit

--Sig_/5uyKEI4G1Yc7QNOLrA/6zhk
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: quoted-printable

Tue, 29 Aug 2023 16:43:39 +0200 Daniel Kiper <dkiper@net-space.pl>:

> Olaf, may I add "Tested-by" on your behalf?

Yes, please. Thanks.

Olaf

--Sig_/5uyKEI4G1Yc7QNOLrA/6zhk
Content-Type: application/pgp-signature
Content-Description: Digitale Signatur von OpenPGP

-----BEGIN PGP SIGNATURE-----

iQIzBAEBCAAdFiEE97o7Um30LT3B+5b/86SN7mm1DoAFAmTuSgcACgkQ86SN7mm1
DoDl7w//QBvMy+NgnRhC9QFxo0lVY/+FxkeygaCEgtYHQDJlOxz8FkOB1WuRp36L
XLib/r+tJLHba4YFq9piRGIm3LpG3Lfy37Ck6A6HJH4h1kSqK2CVnVE6QwoPo95O
T41wsyaNYkvh8Htk8oq4QKLaqKjdDrYP+QolxD29Ab6L8jiHlJM8TqL5uIsIOaC6
PWbQc3L9DfqYp+kzKOUuv9045fv1jf6K0rSEdl6rMfGttwfBfoOrB586c3lAISKe
nHBb7iBhFKC/l1eXhP0rJObuLfo3Wpt2M9vzwhI5juiTz3CyLYMCIYLaeQlCgZbj
3ZQMdyn9/3F57dfsHj2Jvih4KciBsAtctePDYZQRpjmRkNdk1FZk94km+6sJL7GU
TdyTvilKsPiqNkwkQvJ7bsV+OBwh7dRRo4fMiY3HeYydNH3bRgT68oUU/jEewZIF
ZJHpL2/Fjc6Wt4guUB6uzoMKfh8oWLuMe6aIc+ABIcyI7a0Mu19VTXI4T9XAM94/
O+IKzQTDs6dfTdmgpG2k/e53r3lI3hi/AbgLzsVtrqlZqk4tL7HiHxAW/RgKgQEM
XKELYBEYYCAz3yW2yDivvfjSsWJhg+XObHjduxv0Re7LvWL/SKvm527MTCraZeX7
f99P3Fdfr9GLvWdqXA1PDq9T+M/mqblpeyFLKbNMbBqbFHQwmsU=
=rQlM
-----END PGP SIGNATURE-----

--Sig_/5uyKEI4G1Yc7QNOLrA/6zhk--


--===============0768953867405190173==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============0768953867405190173==--

