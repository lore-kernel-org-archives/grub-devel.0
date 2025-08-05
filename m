Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C5EC1C87FCB
	for <grub-devel@archiver.kernel.org>; Tue,  5 Aug 2025 04:49:29 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uj9c4-0001i2-Ht; Tue, 05 Aug 2025 00:49:24 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <arraybolt3@gmail.com>)
 id 1uj9by-0001dH-3E
 for grub-devel@gnu.org; Tue, 05 Aug 2025 00:49:18 -0400
Received: from mail-il1-x135.google.com ([2607:f8b0:4864:20::135])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <arraybolt3@gmail.com>)
 id 1uj9bw-00080n-KM
 for grub-devel@gnu.org; Tue, 05 Aug 2025 00:49:17 -0400
Received: by mail-il1-x135.google.com with SMTP id
 e9e14a558f8ab-3e3feceb15eso2187925ab.1
 for <grub-devel@gnu.org>; Mon, 04 Aug 2025 21:49:15 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1754369355; x=1754974155; darn=gnu.org;
 h=mime-version:references:in-reply-to:message-id:subject:to:from:date
 :from:to:cc:subject:date:message-id:reply-to;
 bh=GXs9SwO4XSOIUWvjoKCrX+uREz6ahOCzhSla9A0bVUM=;
 b=hJDTJdJ/zyPMBIc0ptg2MnslNPgfBzuJmCgWdg0sAGJN/3Ahc/bvYSKCCloRRLnQ2o
 zsuWTP6i0AcjBaW6Geg5ytMSK8YI4iss2Bw1TdqOZUOMaf0/IJpPq0o9EqKnjYF2Wq4O
 ogo5R4RjvyJ3YEAroecIUX7Ln0B1QAUQVXBk9eo+c8nwXuBDZAHOlQpFuTWFT/Bj11O5
 xvjpT4t4YXpK6DKDuZm+MMPoC4Uh2r8vsABiGXClwFZmnqbIdBjF5b3TTgXpmoXPHdgy
 F1CUYjYi6wYdX9m87mX48skfxH6J2V6sLnDzv3OOKZjLh4Mn/SEDIte1aBFrJMRSAVCN
 Z9kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1754369355; x=1754974155;
 h=mime-version:references:in-reply-to:message-id:subject:to:from:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=GXs9SwO4XSOIUWvjoKCrX+uREz6ahOCzhSla9A0bVUM=;
 b=BmDH3hzIEvl6ZdBFu3m9auSZPMJVBcOXbzxCMNNBOHNTVI70xVqU0Q2FowZ91jDuOq
 CGU3OWn34IoXJBzw8P4FBjmX2RMBOfTw0kNNOw2smt/jZrps1RiU3+SqDPM6cWudkI61
 5SURKm7ZKmtI0G5s64zRutfD9z474lKw1YYc3LwDgRsaQh8zdwloL/uDWPHQ8pbCHX5m
 WK7cc94ok91LacgBiz0ZftY4ZFRWJjlN0b3qCx5mgS62Kacmyt5jLy13v1SvjZA0wijX
 BnijptmcPooj64Djnxp6Za2Wwf03F4NqVcyvP6ffqXHOo9x7R4aY1Gyt/D/MvXQpBT0w
 /CdA==
X-Gm-Message-State: AOJu0YzxEXSt8vW6MkLmNbcR85MS4vu8cKqmDGxhqAWwm6rHXJ39SYz1
 n4C/uqIWVGxipO54A1vIlF29Rw3uxpBWho4/JtXtaqg7ofbD1DoXqsS73ncxQw==
X-Gm-Gg: ASbGncvTQAv6MZO3SW7OPt+Srhc4vPQ8cLqMBb9ldG0j8mO6/xiWcO2vrCa2z6B1H5r
 7kLLIQamkgG/Eg2kPs5e7g7X9sGhAh3/pRcyf+2l4S41sdq4MJlCfJINxM5D5Dk+/KS6edr0a+5
 q1gmmXdA2U7wax1eDPnDA8BBlR3352E0yP600KeTQtT/M5m4bNB+vaIE4xqyY/QKkvewF0SEN49
 wkkbSxSLMdrpGDLfZUtnsVsLIIbVu841PU0dfw4qaa0r6w/YGnujkm64De1mqFmukM+mCXLSX3b
 tBsLHKB+rm7xlVqLYE5GU08i/AyyJ3UP/WFM+S7N2xo/OJb3KyvvTGynBtjEnpKIse3Xuxcklfp
 uzn29kNGAfeObPl06h21uOWNZQPjPj3U=
X-Google-Smtp-Source: AGHT+IH8VyvpMYmeKrfWuSB8PKhzo0cdcmlppy8+mTsfWjTZFGwyfCTjPHESrMmpxY3ES7MyKSnMtQ==
X-Received: by 2002:a05:6e02:b44:b0:3e3:c947:e323 with SMTP id
 e9e14a558f8ab-3e41610a3fbmr55523055ab.2.1754369354792; 
 Mon, 04 Aug 2025 21:49:14 -0700 (PDT)
Received: from kf-m2g5 ([2607:fb90:bf84:45ad:2f41:d127:adbe:c0d6])
 by smtp.gmail.com with ESMTPSA id
 8926c6da1cb9f-50ab153eeb3sm522662173.25.2025.08.04.21.49.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 04 Aug 2025 21:49:14 -0700 (PDT)
Date: Mon, 4 Aug 2025 23:49:11 -0500
From: Aaron Rainbolt <arraybolt3@gmail.com>
To: grub-devel@gnu.org, xen-devel@lists.xenproject.org
Subject: [PATCH v4 1/2] include/xen: Rename MAX_GUEST_CMDLINE to
 GRUB_XEN_MAX_GUEST_CMDLINE
Message-ID: <20250804234911.3cc3997c@kf-m2g5>
In-Reply-To: <20250804234816.3d14f53f@kf-m2g5>
References: <20250804234816.3d14f53f@kf-m2g5>
X-Mailer: Claws Mail 4.3.1 (GTK 3.24.41; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::135;
 envelope-from=arraybolt3@gmail.com; helo=mail-il1-x135.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
Content-Type: multipart/mixed; boundary="===============1545208988200643127=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============1545208988200643127==
Content-Type: multipart/signed; boundary="Sig_/cayLqM02C/AJXMYF4q/w2jR";
 protocol="application/pgp-signature"; micalg=pgp-sha512

--Sig_/cayLqM02C/AJXMYF4q/w2jR
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: quoted-printable

The xen.h header was using an overly generic name to refer to the
maximum length of the command line passed from Xen to a guest. Rename it
to avoid confusion or conflicts in the future.

Signed-off-by: Aaron Rainbolt <arraybolt3@gmail.com>
---
 include/xen/xen.h | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/include/xen/xen.h b/include/xen/xen.h
index 692f97a..fdf0fc4 100644
--- a/include/xen/xen.h
+++ b/include/xen/xen.h
@@ -823,8 +823,8 @@ struct start_info {
                                 /* (PFN of pre-loaded module if           =
*/
                                 /*  SIF_MOD_START_PFN set in flags).      =
*/
     unsigned long mod_len;      /* Size (bytes) of pre-loaded module.     =
*/
-#define MAX_GUEST_CMDLINE 1024
-    int8_t cmd_line[MAX_GUEST_CMDLINE];
+#define GRUB_XEN_MAX_GUEST_CMDLINE 1024
+    int8_t cmd_line[GRUB_XEN_MAX_GUEST_CMDLINE];
     /* The pfn range here covers both page table and p->m table frames.   =
*/
     unsigned long first_p2m_pfn;/* 1st pfn forming initial P->M table.    =
*/
     unsigned long nr_p2m_frames;/* # of pfns forming initial P->M table.  =
*/
--=20
2.50.1


--Sig_/cayLqM02C/AJXMYF4q/w2jR
Content-Type: application/pgp-signature
Content-Description: OpenPGP digital signature

-----BEGIN PGP SIGNATURE-----

iQIzBAEBCgAdFiEEudh48PFXwyPDa0wGpwkWDXPHkQkFAmiRjUcACgkQpwkWDXPH
kQnPRhAAwD0BnZnH/WypxaZfvHSRWFj2A1vN+TZL4GAj8foEiE9r6ia/uPRVDR60
uayYCi0NQ35VfGYYA8Ok/ses+8kpCtFcNQaGOwu8DwzQu2+4gaTp5EKAz4cl189e
JsRds5jE8nLReqFxKhNbVMTMMlz91THrPM9vMlt3SJLnDveNhZgTCZl+JqQPV0wZ
FxBxb08f8fcA3k6MPZfZkY1su2ncLszFJUidDSjyA+8PHzxiT2n8PNCUJX06a60O
xPNnr9bfb9P13H4hk57gSazsc03iVnbw14njhssBYr2Aw/1J+gGWWRBXTyqFBFiu
JLsZPdFkEKo0CAsuNNW4teNXurCjLMjad/mVvfOUOw65NQUM9bpPAcm+SdgviVG/
Xj1m/fIKVRBoPwfDHXgcDVPIE8YtcP6kN3+YKeJrmHdT7sUPv9Rcbp+jNeRa6BC+
rzIVnkIPXYP95dV0Ycou0lYTBuFSTYAS7wPOotV/HxPp/Z1trRnYXmeWJieF6Iis
z6Ih4dywciqSfy5Q+xanxKC8vq17KZW49QQc/aWC9hJt45KnkcAFJeUFEbZfBWXV
FW/e59JWreNSNQ7IZ87j7Wk8zbBXShNAJ7uONiox00W3cJrglSBbOkI4DZ1zMt/Q
mI0uzhOJ4uAOrRZ3qFS+oei+C8jaz69jgG9PjtJ+HV/hxlzmBpQ=
=xDlH
-----END PGP SIGNATURE-----

--Sig_/cayLqM02C/AJXMYF4q/w2jR--


--===============1545208988200643127==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============1545208988200643127==--

