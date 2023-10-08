Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id CE394E95A82
	for <grub-devel@archiver.kernel.org>; Sun,  8 Oct 2023 14:13:47 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qpUXO-0000qW-Gh; Sun, 08 Oct 2023 10:13:42 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qpUXM-0000q9-JW
 for grub-devel@gnu.org; Sun, 08 Oct 2023 10:13:40 -0400
Received: from mail-ot1-x330.google.com ([2607:f8b0:4864:20::330])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qpUXL-0004aL-3f
 for grub-devel@gnu.org; Sun, 08 Oct 2023 10:13:40 -0400
Received: by mail-ot1-x330.google.com with SMTP id
 46e09a7af769-6c646b5028dso2479718a34.3
 for <grub-devel@gnu.org>; Sun, 08 Oct 2023 07:13:38 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1696774417; x=1697379217; darn=gnu.org;
 h=to:subject:message-id:date:from:mime-version:from:to:cc:subject
 :date:message-id:reply-to;
 bh=mfRhuvcT0PV9xJz838iu1eJqCbB9v3fn50dwc38iBlI=;
 b=ZTQ9aECO0jqj7wBniSQH0/kTSmtqnVzfbfM0GOclPQLIB81K4qOJBDYoI4smXSD7sg
 g+Un12U09lf7QITev7XBORMsYZofkB5vla+Rzu7HE7pgdqvY536lIRBDb5jEcJ+oO6bd
 QdsaIKaT06OE1hBJRjcVjYC1rGbk94DXjP5t/j+gku2QzAzG75A/2ExSECv8Qt3sqMgR
 xN3rUPouka+ibs5W64sMmspsftczRUWhZloU+8qMsC1Az8NTXcXNO2mop3zJSa8I/iGd
 W7cVDOeZeoazz0WP7CMdGucx0kTR27HofrE0R+Oj+MNmhsLIF5rbiPRUJE4ZHETLZXS8
 XQcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1696774417; x=1697379217;
 h=to:subject:message-id:date:from:mime-version:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=mfRhuvcT0PV9xJz838iu1eJqCbB9v3fn50dwc38iBlI=;
 b=qFi6GhCZP4gBkxVOC3azDlwDwg8tPnEfBaTb3mtQOyi4dCOr6W5KSWmf/Z21yX6I7l
 QWcnyjUeRt2gHLm/eJrSgyjXJ9gI3x/VjgEZEhTsJ69uPhnjfmnJ4+YCtCA7Fy7u42yg
 i8ip29/pR0h70FnAWcO4LiFJmDHssl2w4ox1g9u2Zg88ySbhGSj/+nm07VbucIXJ7UC5
 8lvcby289DpnR2C2E7J4cuoY/b9tYqCaB8kwbRlQs+7bWpcPEOi80GECVQ4D/5ogMaq9
 VnAY2T7SWR6XB+Pr/15THWYxBMhHu+dXpGpEYIUYRc24+1yAdiu4ppfkU9scix/3XMWG
 2CWA==
X-Gm-Message-State: AOJu0YyhvWYIRQ440X2bSffvyUBWjOYIPl8QbZzo11gSFzRasJc5r+30
 5Zb6Edd1sz4/agQUWImXLomJ86JPf8tuqN6Y04tejlc8j4jEIA==
X-Google-Smtp-Source: AGHT+IFAN+jWM7ck4doBo9JeHeJ4NJAAkFOYDJ8G426CEVds1aFIcYBBKCGbDqqJf+Xj7uY4X/HO47/lMQXYniBnrw0=
X-Received: by 2002:a05:6358:e49d:b0:14c:e2d3:fb2e with SMTP id
 by29-20020a056358e49d00b0014ce2d3fb2emr13421630rwb.0.1696774417389; Sun, 08
 Oct 2023 07:13:37 -0700 (PDT)
MIME-Version: 1.0
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Sun, 8 Oct 2023 16:13:25 +0200
Message-ID: <CAEaD8JPV6+QSJEcQJ2T+gOOPeGT+KXVZPagy--3mKH0B0nwHnQ@mail.gmail.com>
Subject: [PATCH 4/4] 10_illumos: Use --noescape so that $ZFS_BOOTFS is passed
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="0000000000006a7a6f06073514b3"
Received-SPF: pass client-ip=2607:f8b0:4864:20::330;
 envelope-from=phcoder@gmail.com; helo=mail-ot1-x330.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--0000000000006a7a6f06073514b3
Content-Type: multipart/alternative; boundary="0000000000006a7a6e06073514b1"

--0000000000006a7a6e06073514b1
Content-Type: text/plain; charset="UTF-8"



--0000000000006a7a6e06073514b1
Content-Type: text/html; charset="UTF-8"

<div dir="auto"></div>

--0000000000006a7a6e06073514b1--

--0000000000006a7a6f06073514b3
Content-Type: text/x-diff; charset="US-ASCII"; 
	name="0004-10_illumos-Use-noescape-so-that-ZFS_BOOTFS-is-passed.patch"
Content-Disposition: attachment; 
	filename="0004-10_illumos-Use-noescape-so-that-ZFS_BOOTFS-is-passed.patch"
Content-Transfer-Encoding: base64
Content-ID: <18b0fa2b712251479721>
X-Attachment-Id: 18b0fa2b712251479721

RnJvbSAyZWUzMTAwZTFkM2ZlYmFlYmZiMjQ0MzkzZDY3NmZlNDNjNzhlODAyIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBWbGFkaW1pciBTZXJiaW5lbmtvIDxwaGNvZGVyQGdtYWlsLmNv
bT4KRGF0ZTogV2VkLCAxOSBKdWwgMjAyMyAxNToyNzoyNiArMDIwMApTdWJqZWN0OiBbUEFUQ0gg
NC80XSAxMF9pbGx1bW9zOiBVc2UgLS1ub2VzY2FwZSBzbyB0aGF0ICRaRlNfQk9PVEZTIGlzIHBh
c3NlZAogcHJvcGVybHkKClNpZ25lZC1vZmYtYnk6IFZsYWRpbWlyIFNlcmJpbmVua28gPHBoY29k
ZXJAZ21haWwuY29tPgotLS0KIHV0aWwvZ3J1Yi5kLzEwX2lsbHVtb3MuaW4gfCAyICstCiAxIGZp
bGUgY2hhbmdlZCwgMSBpbnNlcnRpb24oKyksIDEgZGVsZXRpb24oLSkKCmRpZmYgLS1naXQgYS91
dGlsL2dydWIuZC8xMF9pbGx1bW9zLmluIGIvdXRpbC9ncnViLmQvMTBfaWxsdW1vcy5pbgppbmRl
eCBhMTMzZTFiM2YuLjU2NDllNDQxZiAxMDA2NDQKLS0tIGEvdXRpbC9ncnViLmQvMTBfaWxsdW1v
cy5pbgorKysgYi91dGlsL2dydWIuZC8xMF9pbGx1bW9zLmluCkBAIC00Nyw3ICs0Nyw3IEBAIG1l
c3NhZ2U9IiQoZ2V0dGV4dF9wcmludGYgIkxvYWRpbmcga2VybmVsIG9mIElsbHVtb3MgLi4uIiki
CiAJZmkKIAl6ZnMtYm9vdGZzICQoJGdydWJfbWtyZWxwYXRoIC8pIFpGU19CT09URlMKICAgICAg
ICAgZWNobyAnJChlY2hvICIkbWVzc2FnZSIgfCBncnViX3F1b3RlKScKLQltdWx0aWJvb3QgJCgk
Z3J1Yl9ta3JlbHBhdGggL3BsYXRmb3JtL2k4NnBjL2tlcm5lbCkvXCRJU0FESVIvdW5peCAvcGxh
dGZvcm0vaTg2cGMva2VybmVsL1wkSVNBRElSL3VuaXggLUIgXCRaRlNfQk9PVEZTLGNvbnNvbGU9
dGV4dAorCW11bHRpYm9vdCAtLW5vZXNjYXBlICQoJGdydWJfbWtyZWxwYXRoIC9wbGF0Zm9ybS9p
ODZwYy9rZXJuZWwpL1wkSVNBRElSL3VuaXggL3BsYXRmb3JtL2k4NnBjL2tlcm5lbC9cJElTQURJ
Ui91bml4IC1CIFwkWkZTX0JPT1RGUyxjb25zb2xlPXRleHQKIAltb2R1bGUgJCgkZ3J1Yl9ta3Jl
bHBhdGggL3BsYXRmb3JtL2k4NnBjKS9cJElTQURJUi9ib290X2FyY2hpdmUgL3BsYXRmb3JtL2k4
NnBjL1wkSVNBRElSL2Jvb3RfYXJjaGl2ZQogfQogRU9GCi0tIAoyLjQyLjAKCg==
--0000000000006a7a6f06073514b3
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--0000000000006a7a6f06073514b3--

