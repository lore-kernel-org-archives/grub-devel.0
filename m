Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id EBE38E6BF3C
	for <grub-devel@archiver.kernel.org>; Fri, 30 Jan 2026 22:42:41 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vlxC0-00018c-9u; Fri, 30 Jan 2026 17:42:20 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <i.am.the.tablet@proton.me>)
 id 1vlvvn-0001R7-Pa
 for grub-devel@gnu.org; Fri, 30 Jan 2026 16:21:31 -0500
Received: from mail-0701.mail-europe.com ([51.83.17.38]
 helo=mail-07.mail-europe.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <i.am.the.tablet@proton.me>)
 id 1vlvvk-00077M-G7
 for grub-devel@gnu.org; Fri, 30 Jan 2026 16:21:31 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
 s=protonmail; t=1769808081; x=1770067281;
 bh=dWeMTSlrLH5Jbbftf4zYATQfYO2ydnl2eLG41BjvD0Q=;
 h=Date:To:From:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
 b=HjbrxYD2EhA1t2Rezq64kMcitYZqhsm3nuCKWwCIMELs71tvHBKVc2SKewdxu7zTb
 rMLyFDLI5DRD8WKbj+eN+Nffu5NBa3ztxaNnwwgkd/E3yMmhyN9rs742UCLJ+JXfEA
 8HMFiq2DDcBZb4I8zNGRX9eMs7X3ZvIeNoRu8e0181sE1/Pewlyn1/Dnax+zGLLySi
 cM0aYDJAjPaBQgJf5pwJQDu3Zi42N5wfvhRvS0zhcv1LEHDnngvLVCMq1EnHRu3Hqp
 SdOi97bJTqJB0Ksja5gmG4cb9QYBT/9wzi/799GpAq6Tr6UcdioPfCJPOFGv1yvF6G
 QxKO5YGwDx14w==
Date: Fri, 30 Jan 2026 21:21:17 +0000
To: grub-devel@gnu.org
Subject: Feature/Proposal: Add ability to show date and time in the gfx menu
Message-ID: <JOoUcp8eRmAQ87aI8GM2kmor_uIiMP3yI3n_qeZFKaDEKGQ21CXi-QycvASHdsrmf-cpboo71sVXWSODpQ8buZOJvoTTwzP2nUs3bMkeEpc=@proton.me>
Feedback-ID: 75276094:user:proton
X-Pm-Message-ID: 5c880d2b69b45727c3afc24ec62c8b3e62a7d6d3
MIME-Version: 1.0
Content-Type: multipart/mixed;
 boundary="b1=_DHL0Xev2kwTREYUQwBvtCdHdr0B7uceSunVfLa7pk"
Received-SPF: softfail client-ip=51.83.17.38;
 envelope-from=i.am.the.tablet@proton.me; helo=mail-07.mail-europe.com
X-Spam_score_int: -13
X-Spam_score: -1.4
X-Spam_bar: -
X-Spam_report: (-1.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_MSPIKE_H2=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001, SPF_HELO_NONE=0.001,
 SPF_SOFTFAIL=0.665 autolearn=no autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Fri, 30 Jan 2026 17:42:17 -0500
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
From: =?utf-8?b?4piZ4pem4p2AIFRoZSBUYWJsZXQg4p2A4pem4p2nIHZpYSBHcnViLWRldmVs?=
 <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: =?utf-8?B?4piZ4pem4p2AIFRoZSBUYWJsZXQg4p2A4pem4p2n?=
 <i.am.the.tablet@proton.me>
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--b1=_DHL0Xev2kwTREYUQwBvtCdHdr0B7uceSunVfLa7pk
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA512

From the theme file format documentation:


> =E2=80=98id=E2=80=99
>=20
> The identifier for the component. This can be any arbitrary string. The I=
D can be used by scripts to refer to various components in the GUI componen=
t tree. Currently, there is one special ID value that GRUB recognizes:
>=20
> =E2=80=9C__timeout__=E2=80=9C
>=20
> Component with this ID will be updated by GRUB and will indicate time ela=
psed to an automatical boot of the default entry. Affected components: =
=E2=80=9Clabel=E2=80=9C, =E2=80=9Ccircular_progress=E2=80=9C, =E2=80=9Cprog=
ress_bar=E2=80=9C.


My proposal is that we add another specially recognized ID value for labels=
,=C2=A0=E2=80=9C__time__=E2=80=9D, that displays the current date and time,=
 updating every second like labels with the=C2=A0=E2=80=9C__timeout__=
=E2=80=9D ID.


If I were to submit a patch that achieves this, would it be accepted?

=E2=80=94 Corinthe
-----BEGIN PGP SIGNATURE-----
Version: ProtonMail

wrsEARYKAG0Fgml9ILwJEJJKX2rwUeh8RRQAAAAAABwAIHNhbHRAbm90YXRp
b25zLm9wZW5wZ3Bqcy5vcmdzUcn5nzioUDFzgVd682kPEOMrN7tjFypI/i4A
1s0W6RYhBEXpnmpARmZ7VJMq/ZJKX2rwUeh8AAAbcQD+P0kXisiS5+gVT982
6SBzgpIxh70T0q9Fh9y7ywNC5n8A/37iIoBAgiasr0e427cELM+NjiMTAKMU
/33y21ZYArEL
=3Drhmf
-----END PGP SIGNATURE-----

--b1=_DHL0Xev2kwTREYUQwBvtCdHdr0B7uceSunVfLa7pk
Content-Type: application/pgp-keys; name="publickey - i.am.the.tablet@proton.me - 0x45E99E6A.asc"
Content-Transfer-Encoding: base64
Content-Disposition: attachment; filename="publickey - i.am.the.tablet@proton.me - 0x45E99E6A.asc"

LS0tLS1CRUdJTiBQR1AgUFVCTElDIEtFWSBCTE9DSy0tLS0tCgp4ak1FWkdQcThSWUpLd1lCQkFI
YVJ3OEJBUWRBaFdrbysyWld3YVdmNzlKRmxrcktpeFFRaEM0WGsxZXVHdDA5CnF4TmZSYjNOWGVL
WW1lS1hwaUJVYUdVZ1ZHRmliR1YwSU9LZGdDQkhZVzFsY2tkcGNteGhibVJEYnlEaWw2YmkKbmFj
Z0tPS2NrU0RpbUpuaWw2YmluWURpbDZiaW5hY3BJRHhwTG1GdExuUm9aUzUwWVdKc1pYUkFjSEp2
ZEc5dQpMbTFsUHNLVEJCTVdDZ0E3RmlFRVJlbWVha0JHWm50VWt5cjlra3BmYXZCUjZId0ZBbVJq
NnZFQ0d3TUZDd2tJCkJ3SUNJZ0lHRlFvSkNBc0NCQllDQXdFQ0hnY0NGNEFBQ2drUWtrcGZhdkJS
Nkh5a1BRRUEwRVI2U1NTYXo3SFoKRFhPTGlQU0thTVZjZ2doa3llazU0VzdRQ2RFZ0taWUEvMFBN
b29BSlJyYkV0QkNodVZ6WmRvd1RXaTdLVFNhYwpUdnF3Wlc1a3dVQUV6amdFWkdQcThSSUtLd1lC
QkFHWFZRRUZBUUVIUUlrbEYyOGQ3SW5KZ1cvRHhzNWhYb3RCCkxvb0pBeGpjUGxuTDY3Q05Nd1Ev
QXdFSUI4SjRCQmdXQ2dBZ0ZpRUVSZW1lYWtCR1pudFVreXI5a2twZmF2QlIKNkh3RkFtUmo2dkVD
R3d3QUNna1Fra3BmYXZCUjZIdzV0d0QrTFJPY0hhay81ajhCYTF2TEljWnVrTFBkMXVYMApUT3o0
RFNKYmtVcEhOQ1FBL2l4dVJ6T1hPOVhKNVEveGJGRzZzZkFhKytCR3BZTWJNZEhtVTVNRWZRb0wK
PU1MN0cKLS0tLS1FTkQgUEdQIFBVQkxJQyBLRVkgQkxPQ0stLS0tLQ==

--b1=_DHL0Xev2kwTREYUQwBvtCdHdr0B7uceSunVfLa7pk
Content-Type: application/pgp-signature; name="publickey - i.am.the.tablet@proton.me - 0x45E99E6A.asc.sig"
Content-Transfer-Encoding: base64
Content-Disposition: attachment; filename="publickey - i.am.the.tablet@proton.me - 0x45E99E6A.asc.sig"

wrsEABYKAG0Fgml9C9IJEJJKX2rwUeh8RRQAAAAAABwAIHNhbHRAbm90YXRpb25zLm9wZW5wZ3Bq
cy5vcmeBoDj0ZHGEiqneUaQimRGsfKeA8uQP0b9ovOLEvRuwgRYhBEXpnmpARmZ7VJMq/ZJKX2rw
Ueh8AAA/+wD/XvKZk0WPuneSNKwh+ZF6XvJOQhg/9OKo3ZEtazDmHPgA/RGDW8+ad6bIhoSktw/g
Kx+ItUVznxWnDFhtBBrMeAsE

--b1=_DHL0Xev2kwTREYUQwBvtCdHdr0B7uceSunVfLa7pk
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--b1=_DHL0Xev2kwTREYUQwBvtCdHdr0B7uceSunVfLa7pk--


