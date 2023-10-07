Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 134D3E95A61
	for <grub-devel@archiver.kernel.org>; Sat,  7 Oct 2023 15:09:14 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qp8vR-0007jc-Lo; Sat, 07 Oct 2023 11:09:05 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qp8vQ-0007jU-4Z
 for grub-devel@gnu.org; Sat, 07 Oct 2023 11:09:04 -0400
Received: from mail-pg1-x534.google.com ([2607:f8b0:4864:20::534])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qp8vO-0000Kz-Lb
 for grub-devel@gnu.org; Sat, 07 Oct 2023 11:09:03 -0400
Received: by mail-pg1-x534.google.com with SMTP id
 41be03b00d2f7-5859b2eaa55so2154079a12.1
 for <grub-devel@gnu.org>; Sat, 07 Oct 2023 08:09:02 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1696691341; x=1697296141; darn=gnu.org;
 h=to:subject:message-id:date:from:mime-version:from:to:cc:subject
 :date:message-id:reply-to;
 bh=sSpF0wFtHnUBJA5xiKL8WjOCkj2WPdFqpK5rKwlCs1Q=;
 b=OF3LoJdERLVdLMJ6fSoZDfkiajW0S3i9Y+WuyC8Y5+Cq0AA1HUAvaJW0CEBwFrouS5
 q6SOL82o46QrdZ2ll1p/BQXZRlhup2l7uoBj33+REtkf0WCJNUngsXlu1ivtUxCMcBnv
 ujRWqjheiEoPhoZGRu4tmpY8mQX5zhHE4bxGHvfrNVug0Ks/f4Xax1yanx7Qi3h4Hv5d
 ntG3fSJ4dQx1/Vs+w0oa+hvE1KKgSDF8k8RiSrdDs7iVw6wC0s8MCYLL26q6WgaAN8Rs
 bOzPGI/wEJ1HmOGsx6qd8pruw6Q4YQCFOWJj2sf3XmCTZzy2vQ5IwS4j3MumxO8nWC2Y
 63OA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1696691341; x=1697296141;
 h=to:subject:message-id:date:from:mime-version:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=sSpF0wFtHnUBJA5xiKL8WjOCkj2WPdFqpK5rKwlCs1Q=;
 b=NQQnhCNgM0UqNgXel9rK4snpn2w7xh435ejWo12y3Ca/EfT1LQQJlOCp4FFaMO7TxB
 IfjubaoB/VLxBwq+fm1Hyf28zvgNBP4aZD5E4RpWfGxRe4MAPa9pZFhOGsZ7gGIf42X4
 PquGbb4lH20mzBY9TqbnlLGpbOmPrfNrllxmTbP3mIlJN86sQDQUXkw+Y2uqFj+oBFZi
 aLRWOhChH+0LXOXdmemnBaYQ8TK/5i69F0wV34/UzFUQnVMEi1Mbwv6X/b6g+VUerVJF
 X8K2z4ahwDgasXfThMRRGuJnXSyPu7MXh6NmieM1Nw/3+55I2A4a3nKgQSYYtRJHdfD8
 erSg==
X-Gm-Message-State: AOJu0Yxo8HxV/XJ4khXnTW7DEB4TI+wYoUg0bK0sC6tet9DqvBvzvZpQ
 EHea/z/4shwzARZQrAgHf0kuezDCOC4NSTpk1fqwknWBs4JWOg==
X-Google-Smtp-Source: AGHT+IE+ppDCUKLgFDEkHaTR+13lInFfx0IbieK0OeXNBxZMa2B/S1+eRbgDUzU5IZNniu2NrSkVEZ4YZw/WWy1fxn8=
X-Received: by 2002:a17:90b:1981:b0:274:2efc:2fe5 with SMTP id
 mv1-20020a17090b198100b002742efc2fe5mr9994333pjb.7.1696691340586; Sat, 07 Oct
 2023 08:09:00 -0700 (PDT)
MIME-Version: 1.0
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Sat, 7 Oct 2023 17:08:48 +0200
Message-ID: <CAEaD8JMoLWu1SAYzoL6=hunp2fLhcM1MU1mNFvHKmNZ=OUccwA@mail.gmail.com>
Subject: [PATCH 4/4] gpt: Add compile time asserts for guid and gpt_partentry
 sizes
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="000000000000a68e80060721bca0"
Received-SPF: pass client-ip=2607:f8b0:4864:20::534;
 envelope-from=phcoder@gmail.com; helo=mail-pg1-x534.google.com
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

--000000000000a68e80060721bca0
Content-Type: multipart/alternative; boundary="000000000000a68e7d060721bc9e"

--000000000000a68e7d060721bc9e
Content-Type: text/plain; charset="UTF-8"



--000000000000a68e7d060721bc9e
Content-Type: text/html; charset="UTF-8"

<div dir="auto"></div>

--000000000000a68e7d060721bc9e--

--000000000000a68e80060721bca0
Content-Type: text/x-patch; charset="US-ASCII"; 
	name="0004-gpt-Add-compile-time-asserts-for-guid-and-gpt_parten.patch"
Content-Disposition: attachment; 
	filename="0004-gpt-Add-compile-time-asserts-for-guid-and-gpt_parten.patch"
Content-Transfer-Encoding: base64
Content-ID: <18b0aaeded3c2ca79511>
X-Attachment-Id: 18b0aaeded3c2ca79511

RnJvbSBjMzM4YzU0YTEyNzY1NmVmMGY3NTBkNzhiYWQ2MzcxODc0YTk4Y2E4IE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBWbGFkaW1pciBTZXJiaW5lbmtvIDxwaGNvZGVyQGdtYWlsLmNv
bT4KRGF0ZTogU3VuLCAxMyBBdWcgMjAyMyAwOToxODo1MyArMDIwMApTdWJqZWN0OiBbUEFUQ0gg
NC80XSBncHQ6IEFkZCBjb21waWxlIHRpbWUgYXNzZXJ0cyBmb3IgZ3VpZCBhbmQgZ3B0X3BhcnRl
bnRyeQogc2l6ZXMKClNpZ25lZC1vZmYtYnk6IFZsYWRpbWlyIFNlcmJpbmVua28gPHBoY29kZXJA
Z21haWwuY29tPgotLS0KIGdydWItY29yZS9wYXJ0bWFwL2dwdC5jIHwgMyArKysKIDEgZmlsZSBj
aGFuZ2VkLCAzIGluc2VydGlvbnMoKykKCmRpZmYgLS1naXQgYS9ncnViLWNvcmUvcGFydG1hcC9n
cHQuYyBiL2dydWItY29yZS9wYXJ0bWFwL2dwdC5jCmluZGV4IDg3N2NlZWZjMy4uNDI2ZjYxNmFl
IDEwMDY0NAotLS0gYS9ncnViLWNvcmUvcGFydG1hcC9ncHQuYworKysgYi9ncnViLWNvcmUvcGFy
dG1hcC9ncHQuYwpAQCAtMjI5LDYgKzIyOSw5IEBAIHN0YXRpYyBzdHJ1Y3QgZ3J1Yl9wYXJ0aXRp
b25fbWFwIGdydWJfZ3B0X3BhcnRpdGlvbl9tYXAgPQogCiBHUlVCX01PRF9JTklUKHBhcnRfZ3B0
KQogeworICBDT01QSUxFX1RJTUVfQVNTRVJUKHNpemVvZihncnViX2d1aWRfdCkgPT0gMTYpOwor
ICBDT01QSUxFX1RJTUVfQVNTRVJUKHNpemVvZihncnViX3BhY2tlZF9ndWlkX3QpID09IDE2KTsK
KyAgQ09NUElMRV9USU1FX0FTU0VSVChzaXplb2Yoc3RydWN0IGdydWJfZ3B0X3BhcnRlbnRyeSkg
PT0gMTI4KTsKICAgZ3J1Yl9wYXJ0aXRpb25fbWFwX3JlZ2lzdGVyICgmZ3J1Yl9ncHRfcGFydGl0
aW9uX21hcCk7CiB9CiAKLS0gCjIuMzkuMgoK
--000000000000a68e80060721bca0
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--000000000000a68e80060721bca0--

