Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 33F66E95A82
	for <grub-devel@archiver.kernel.org>; Sun,  8 Oct 2023 13:58:21 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qpUIV-0003yo-Fe; Sun, 08 Oct 2023 09:58:19 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qpUIU-0003yY-Pl
 for grub-devel@gnu.org; Sun, 08 Oct 2023 09:58:18 -0400
Received: from mail-oo1-xc2c.google.com ([2607:f8b0:4864:20::c2c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qpUIT-0001Li-Dk
 for grub-devel@gnu.org; Sun, 08 Oct 2023 09:58:18 -0400
Received: by mail-oo1-xc2c.google.com with SMTP id
 006d021491bc7-57ba2cd3507so2179110eaf.2
 for <grub-devel@gnu.org>; Sun, 08 Oct 2023 06:58:17 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1696773496; x=1697378296; darn=gnu.org;
 h=to:subject:message-id:date:from:mime-version:from:to:cc:subject
 :date:message-id:reply-to;
 bh=PvePp7BcGYR2YP9zXRUopLIFlocvY6d7BFf4OF4d9pQ=;
 b=gZF3+T6qcHdLU5O1WoSEgDBdFhfb99csOpZM3MieFT/WHNcURy960PKkp6wk3pFBMH
 iKd+NMVCa2TOk75y0rfNp6J800BPkNXfGUNpJr7u5m1+lZJtMeSKbrB81idHYXydq/97
 Id5JBHqavHgUFJfMqtkbfoi4MxHwZUP6hmyVe4sOsLTDJTbZK1i0nMfVsQtAN0k5vZpa
 bC7q4fqL6OHu8dc9z8kzHzAK+l068B+tGORW1JjIVT5gZWQig5ynkwVBMwIfkH96bMky
 heT7PqpkSs5CrGmxOvGFAp/Msc9YbhFkQaVUMcCLy09ZDw6pL5lmNk8MJ+ju/y98eD1M
 +aTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1696773496; x=1697378296;
 h=to:subject:message-id:date:from:mime-version:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=PvePp7BcGYR2YP9zXRUopLIFlocvY6d7BFf4OF4d9pQ=;
 b=RcCyyelmMe0JlZqX9PGrA/b+9wy2Zw3mWsDskJm1IJiLCNjqpjXo3GG+ozLMZ+WuNo
 zXGypxZMZcmREhYfloFQGZxBI3eb5RpcZ8uKYSQehso04zELh6bM0fCVpegOjBxTdQ71
 cofnUfg0hsUdChySnNBkyaBAMQWuArvB6wOdusciVP77WVu3IoHW57ZN6msupNc/PLb8
 hWZFFB87m0RTefD+ViVq4ihdo5DBJBa6Ub+qlIm1JKgm2WZCDZTr2He3kYk1Qbjbir6J
 cLORah9VUV5kcBt26hky7mfthNkoMQU09p9ub1hA/eHiVvHw7OjXdtX8Ebfuv1PVPl6T
 Hg4Q==
X-Gm-Message-State: AOJu0Yz/2zyBpcK6HLw/ZOPWFP9FdvR+bQXS8j39F2zF9Jjo8sjT7YCl
 sGR8CfHtoisZoNCWzM+ij0b7hJOPusZ8vCnpIh1KTYmI3TZpBA==
X-Google-Smtp-Source: AGHT+IH4iFAONP9thj/ix8zDIszIK/3Yhysnc1TWqr0JRLaN15NeQo+24NpGphbDdgcNGqSvqQkEP/+ys9SvrsPjHpQ=
X-Received: by 2002:a05:6358:2825:b0:143:9dcb:1d with SMTP id
 k37-20020a056358282500b001439dcb001dmr13878978rwb.21.1696773495737; Sun, 08
 Oct 2023 06:58:15 -0700 (PDT)
MIME-Version: 1.0
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Sun, 8 Oct 2023 15:58:02 +0200
Message-ID: <CAEaD8JOrHQ-MMmCDD3HU=gWt3s_cEzrp1dHXkxJ6m5d7WUuFkw@mail.gmail.com>
Subject: [PATCH 04/13] bootstrap: Don't check gettext version
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="0000000000007b17cb060734ddc9"
Received-SPF: pass client-ip=2607:f8b0:4864:20::c2c;
 envelope-from=phcoder@gmail.com; helo=mail-oo1-xc2c.google.com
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

--0000000000007b17cb060734ddc9
Content-Type: multipart/alternative; boundary="0000000000007b17ca060734ddc7"

--0000000000007b17ca060734ddc7
Content-Type: text/plain; charset="UTF-8"



--0000000000007b17ca060734ddc7
Content-Type: text/html; charset="UTF-8"

<div dir="auto"></div>

--0000000000007b17ca060734ddc7--

--0000000000007b17cb060734ddc9
Content-Type: text/x-diff; charset="US-ASCII"; 
	name="0004-bootstrap-Don-t-check-gettext-version.patch"
Content-Disposition: attachment; 
	filename="0004-bootstrap-Don-t-check-gettext-version.patch"
Content-Transfer-Encoding: base64
Content-ID: <18b0f94a3de1ace24f81>
X-Attachment-Id: 18b0f94a3de1ace24f81

RnJvbSAzZjE2MGRmZDY4MDJiNDdmOTYxZDcwOTlhMTNiN2FhOTA3Y2RjNDc5IE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBWbGFkaW1pciBTZXJiaW5lbmtvIDxwaGNvZGVyQGdtYWlsLmNv
bT4KRGF0ZTogVGh1LCAyNCBBdWcgMjAyMyAyMTo0Nzo1MCArMDIwMApTdWJqZWN0OiBbUEFUQ0gg
MDQvMTNdIGJvb3RzdHJhcDogRG9uJ3QgY2hlY2sgZ2V0dGV4dCB2ZXJzaW9uCgotLS0KIGJvb3Rz
dHJhcC5jb25mIHwgMiArLQogMSBmaWxlIGNoYW5nZWQsIDEgaW5zZXJ0aW9uKCspLCAxIGRlbGV0
aW9uKC0pCgpkaWZmIC0tZ2l0IGEvYm9vdHN0cmFwLmNvbmYgYi9ib290c3RyYXAuY29uZgppbmRl
eCA2NGVhOWJjYjUuLjdhNzgxM2QyOCAxMDA2NDQKLS0tIGEvYm9vdHN0cmFwLmNvbmYKKysrIGIv
Ym9vdHN0cmFwLmNvbmYKQEAgLTY4LDcgKzY4LDcgQEAgU0tJUF9QTz10CiBidWlsZHJlcT0iXAog
YXV0b2NvbmYgICAyLjY0CiBhdXRvbWFrZSAgIDEuMTQKLWdldHRleHQgICAgMC4xOC4zCitnZXR0
ZXh0ICAgIC0KIGdpdCAgICAgICAgMS41LjUKIHBhdGNoICAgICAgLQogdGFyICAgICAgICAtCi0t
IAoyLjQyLjAKCg==
--0000000000007b17cb060734ddc9
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--0000000000007b17cb060734ddc9--

