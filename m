Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 8FC7CC4345F
	for <grub-devel@archiver.kernel.org>; Fri,  3 May 2024 14:46:27 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1s2uAq-0008Rn-1l; Fri, 03 May 2024 10:46:08 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mat@neutrality.ch>) id 1s2u11-0004Rp-BE
 for grub-devel@gnu.org; Fri, 03 May 2024 10:35:59 -0400
Received: from mail-4317.proton.ch ([185.70.43.17])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mat@neutrality.ch>) id 1s2u0z-00089j-3R
 for grub-devel@gnu.org; Fri, 03 May 2024 10:35:59 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=neutrality.ch;
 s=protonmail; t=1714746953; x=1715006153;
 bh=SQROCr3yP9eGyvEKmTwR5rTQgAW2ioF+ckH0vu5U/TE=;
 h=Date:To:From:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
 b=apgINCulHSsCxQK9OwQ/CeO65i4PiifWSO4kHixv+FoQjqsXRrO0JgOKYpBw/KcPV
 Aph1qRWHWzJLQyql+QhyQ7IsjTuQD+hh3dBJjKGKDYC7fcagtjAe7z+Y7SIp0iDPKJ
 rQR8Zbba6Yx1PFVhuGYz5GpZc446YE64ZA7p1VOs=
Date: Fri, 03 May 2024 14:35:46 +0000
To: grub-devel@gnu.org
From: Mathieu Mirmont <mat@neutrality.ch>
Subject: [PATCH] elf: accept elf files without section header table
Message-ID: <53fe173b-a348-4621-b7d1-a9a63398cef8@neutrality.ch>
Feedback-ID: 17506550:user:proton
X-Pm-Message-ID: a970278ee8944df7f73c2aa4fe862ab5eb4ca7e6
MIME-Version: 1.0
Received-SPF: pass client-ip=185.70.43.17; envelope-from=mat@neutrality.ch;
 helo=mail-4317.proton.ch
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Fri, 03 May 2024 10:46:03 -0400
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
Content-Type: multipart/mixed; boundary="===============7248199161313127807=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--===============7248199161313127807==
Content-Type: multipart/signed; protocol="application/pgp-signature"; micalg=pgp-sha256; boundary="------6f076923ba7c544e712777a16bf63f040e6d96a7dd19c590c4e0cac516e4d838"; charset=utf-8

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------6f076923ba7c544e712777a16bf63f040e6d96a7dd19c590c4e0cac516e4d838
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Message-ID: <53fe173b-a348-4621-b7d1-a9a63398cef8@neutrality.ch>
Date: Fri, 3 May 2024 16:33:53 +0200
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-GB
To: grub-devel@gnu.org
From: Mathieu Mirmont <mat@neutrality.ch>
Subject: [PATCH] elf: accept elf files without section header table
Autocrypt: addr=mat@neutrality.ch; keydata=
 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

It isn't an error for an elf executable to be lacking a section header
table. In this case we should just be returning shnum = 0.

According to the elf(5) manual page:
"
e_shoff  This member holds the section header table's file offset in
           bytes. If the file has no section header table, this member
           holds zero.
"

Signed-off-by: Mathieu Mirmont <mat@neutrality.ch>
---
  grub-core/kern/elfXX.c | 6 +++---
  1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/grub-core/kern/elfXX.c b/grub-core/kern/elfXX.c
index aabf4b9d7..fe4ffb261 100644
--- a/grub-core/kern/elfXX.c
+++ b/grub-core/kern/elfXX.c
@@ -220,12 +220,12 @@ grub_elfXX_get_shnum (ElfXX_Ehdr *e, ElfXX_Shnum 
*shnum)
    if (e == NULL)
      return grub_error (GRUB_ERR_BAD_ARGUMENT, N_("NULL pointer passed 
for elf header"));

+  if (e->e_shoff == 0)
+    return GRUB_ERR_NONE;
+
    *shnum = e->e_shnum;
    if (*shnum == SHN_UNDEF)
      {
-      if (e->e_shoff == 0)
-	
return grub_error (GRUB_ERR_BAD_NUMBER, N_("invalid section header 
table offset in e_shoff"));
-
        s = (ElfXX_Shdr *) ((grub_uint8_t *) e + e->e_shoff);
        *shnum = s->sh_size;
        if (*shnum < SHN_LORESERVE)
-- 
2.30.2

--------6f076923ba7c544e712777a16bf63f040e6d96a7dd19c590c4e0cac516e4d838
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: ProtonMail

wsBzBAEBCAAnBQJmNPY7CRAS5+jKQRyl0BYhBHKiMxHQ8nN3knnycBLn6MpB
HKXQAAABRAgAhB4cv0ZBETDXgsK+K0g8TSYT6vEqrT+Td/z3G03DnF/wcz+U
j9+okNnlRpiLsCQvjclLlOgUTzXENPIr3Du6kJHZBepDcAW2ekR3SY7PPFnp
k7Eh6GWzZrZXYFeI19MIBsWvApgn7UnhMpOiLz8LAOHkruX2p3AWMRwWUj0r
awDpoaj/KXvA41dU2AhA4+IQZpW0yRj748KIg1z1uHomkXJD+NgdetAw2ENo
NGVWG2dYarBQO27W7L/FZ6MXwYuUT84OzfFr9US8gbst078S0xt4k4MBQHPc
GnUuHez83s54dI7Dg5UT4p4ySxdmUob9hTmJgrrjfIKFNQTWY7SuwQ==
=wovP
-----END PGP SIGNATURE-----


--------6f076923ba7c544e712777a16bf63f040e6d96a7dd19c590c4e0cac516e4d838--



--===============7248199161313127807==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============7248199161313127807==--


