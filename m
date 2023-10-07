Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id AAB5EE95A63
	for <grub-devel@archiver.kernel.org>; Sat,  7 Oct 2023 15:05:54 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qp8s3-0006rl-MV; Sat, 07 Oct 2023 11:05:35 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qp8s1-0006rG-JX
 for grub-devel@gnu.org; Sat, 07 Oct 2023 11:05:33 -0400
Received: from mail-pg1-x52b.google.com ([2607:f8b0:4864:20::52b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qp8s0-0008PF-4U
 for grub-devel@gnu.org; Sat, 07 Oct 2023 11:05:33 -0400
Received: by mail-pg1-x52b.google.com with SMTP id
 41be03b00d2f7-565334377d0so2479470a12.2
 for <grub-devel@gnu.org>; Sat, 07 Oct 2023 08:05:31 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1696691130; x=1697295930; darn=gnu.org;
 h=to:subject:message-id:date:from:mime-version:from:to:cc:subject
 :date:message-id:reply-to;
 bh=wYefmLu5ivUwNLNTKIb2PS2mRa9sK8uj/iErMgcDKOs=;
 b=YqR8w/c5joFlC+mZSseevDI/MhIbMnS3wxqLmhHW5vmJfIAIUpbGGd99qMsVXKGb6L
 UoiFL6gwxmjtY2V2zkU0ugaE7Fcf9fajHC0dnRN+8QMGCJSLyJEaaa1+1uAVu5vNk3tr
 Au1y+oiMiD7IDvQapuSHhfugdYEL5VaamhmTVgdFaeUlfa+JR9sgTnlyA0QhclAuzUzV
 +kbzwRYIgDRnR73rVAo8qFU6ziWwiN5P7W7WtGwvG0oTjMPmXF97eHq0l+OOCalcVL/S
 /8GnnGwYjL4nPFAVZ68NVEOQZdq2HQGkiMsvRPIyRSD0qzKRJW0+rpZBTAqTWVkzpD2D
 7dFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1696691130; x=1697295930;
 h=to:subject:message-id:date:from:mime-version:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=wYefmLu5ivUwNLNTKIb2PS2mRa9sK8uj/iErMgcDKOs=;
 b=BGZYaUrdkzjoPRAaQmxcUx3ltw8MiYGzi9u+a6sqNXIwxMTkrdY4YYkzshlufMWGou
 tgk1B9ORLCr1VB2W1uVC/gM2gbFtfS1uow0MzGTotP3C1GwWfGWMCVVBZI6zFfClLUoe
 W/TdQvyXLcgpbYbSTYzgQRb1icEFMZYw02dz3DAxxjRXpdCXy72QSxUCJmQdK1tvS4YQ
 lEEQ3K8XXw4rDRP48a3NZgneorBgVsr3vG8rpTRd+n3Zoxwp3ozjFSWx3ePOqme6Iq8C
 RwDY/PqsQEoVwwGzlAwGyWhGhqnO5EKAWGq1zkWAv0Q9Qz2FOoPJB3L2HJDGPgpu1sTQ
 bRRg==
X-Gm-Message-State: AOJu0YwG+GzZvUV511trestJKLFlss3LczDeguhlcbl8nRlNyGdqK9/y
 5hrW+Bfcl9HAme4dSboU1FK/NVvzG8b9Z93UnkCpRp1vkVaIrg==
X-Google-Smtp-Source: AGHT+IGEOr0yv5dML1/hM6uZH+lrG3SawrUlr4BC9qK2Cd54OL4PmgxubVfvF+NmvLOQXXNizr0QSxylfgquE30D1nY=
X-Received: by 2002:a05:6a20:3c8c:b0:169:3769:2776 with SMTP id
 b12-20020a056a203c8c00b0016937692776mr11119031pzj.37.1696691130067; Sat, 07
 Oct 2023 08:05:30 -0700 (PDT)
MIME-Version: 1.0
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Sat, 7 Oct 2023 17:05:17 +0200
Message-ID: <CAEaD8JMfBD3W_HRC49P2VmU74Fcc7WaPP+A00Aw3ZocR3hfxjA@mail.gmail.com>
Subject: [PATCH 2/4] lsefi: Add missing static qualifier
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="0000000000001a8709060721b08a"
Received-SPF: pass client-ip=2607:f8b0:4864:20::52b;
 envelope-from=phcoder@gmail.com; helo=mail-pg1-x52b.google.com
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

--0000000000001a8709060721b08a
Content-Type: multipart/alternative; boundary="0000000000001a8706060721b088"

--0000000000001a8706060721b088
Content-Type: text/plain; charset="UTF-8"



--0000000000001a8706060721b088
Content-Type: text/html; charset="UTF-8"

<div dir="auto"></div>

--0000000000001a8706060721b088--

--0000000000001a8709060721b08a
Content-Type: text/x-patch; charset="US-ASCII"; 
	name="0002-lsefi-Add-missing-static-qualifier.patch"
Content-Disposition: attachment; 
	filename="0002-lsefi-Add-missing-static-qualifier.patch"
Content-Transfer-Encoding: base64
Content-ID: <18b0aabca299760a96f1>
X-Attachment-Id: 18b0aabca299760a96f1

RnJvbSAyMTRkZmEwNzM0MzkwZWFhZDI1N2IxMDg5MjEzODBlNjgyOTQ0MTVhIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBWbGFkaW1pciBTZXJiaW5lbmtvIDxwaGNvZGVyQGdtYWlsLmNv
bT4KRGF0ZTogU3VuLCAxMyBBdWcgMjAyMyAwOToxNTo1NCArMDIwMApTdWJqZWN0OiBbUEFUQ0gg
Mi80XSBsc2VmaTogQWRkIG1pc3Npbmcgc3RhdGljIHF1YWxpZmllcgoKU2lnbmVkLW9mZi1ieTog
VmxhZGltaXIgU2VyYmluZW5rbyA8cGhjb2RlckBnbWFpbC5jb20+Ci0tLQogZ3J1Yi1jb3JlL2Nv
bW1hbmRzL2VmaS9sc2VmaS5jIHwgMiArLQogMSBmaWxlIGNoYW5nZWQsIDEgaW5zZXJ0aW9uKCsp
LCAxIGRlbGV0aW9uKC0pCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2NvbW1hbmRzL2VmaS9sc2Vm
aS5jIGIvZ3J1Yi1jb3JlL2NvbW1hbmRzL2VmaS9sc2VmaS5jCmluZGV4IDA1ZTJlNTExZS4uOTVj
YmE1YmFmIDEwMDY0NAotLS0gYS9ncnViLWNvcmUvY29tbWFuZHMvZWZpL2xzZWZpLmMKKysrIGIv
Z3J1Yi1jb3JlL2NvbW1hbmRzL2VmaS9sc2VmaS5jCkBAIC0yOSw3ICsyOSw3IEBACiAKIEdSVUJf
TU9EX0xJQ0VOU0UgKCJHUEx2MysiKTsKIAotc3RydWN0IGtub3duX3Byb3RvY29sCitzdGF0aWMg
c3RydWN0IGtub3duX3Byb3RvY29sCiB7CiAgIGdydWJfZ3VpZF90IGd1aWQ7CiAgIGNvbnN0IGNo
YXIgKm5hbWU7Ci0tIAoyLjM5LjIKCg==
--0000000000001a8709060721b08a
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--0000000000001a8709060721b08a--

