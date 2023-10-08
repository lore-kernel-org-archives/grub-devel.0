Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id BDDA8E95A92
	for <grub-devel@archiver.kernel.org>; Sun,  8 Oct 2023 14:01:45 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qpULb-0005Zx-7G; Sun, 08 Oct 2023 10:01:31 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qpULa-0005VS-5E
 for grub-devel@gnu.org; Sun, 08 Oct 2023 10:01:30 -0400
Received: from mail-pj1-x102f.google.com ([2607:f8b0:4864:20::102f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qpULW-000210-Iy
 for grub-devel@gnu.org; Sun, 08 Oct 2023 10:01:29 -0400
Received: by mail-pj1-x102f.google.com with SMTP id
 98e67ed59e1d1-27b13d586beso2972372a91.2
 for <grub-devel@gnu.org>; Sun, 08 Oct 2023 07:01:25 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1696773684; x=1697378484; darn=gnu.org;
 h=to:subject:message-id:date:from:mime-version:from:to:cc:subject
 :date:message-id:reply-to;
 bh=ff86wj0F1yf2iqQNw2ilI9pNbp6n92skneShgR5RiWo=;
 b=L60tJaJ0WemPBLjcZk8kaBtWhQiyTN4TCyufyyh76VGci42W6xPwN7XejzF62JaxgF
 p6XQjNrclH7F/ixjUMG8lqPPYLV8TMUlMe41wOdoBn36KW0y1uXtUCSsnaZShdqdpJ5B
 +he6SzCV9OB00yztaPuySZK2ICkUZZgDqwAK16Qc9b7EglS1kslIcWgQENOPG4nQFgin
 sUv4Ie/5a7mctMq+EMbyI7cmemdRbMar1iI0SNRqmIM3VvtHJwlgMehYMT+VSHIwspCb
 ZNlTh4J7eXbI4MUPAWWgPfBu7WtpIO0QbBZYxBh0BvCs0c8qjPiHVUy8wbbW9o8rkgTR
 Sg7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1696773684; x=1697378484;
 h=to:subject:message-id:date:from:mime-version:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=ff86wj0F1yf2iqQNw2ilI9pNbp6n92skneShgR5RiWo=;
 b=VFSwZqqGi9FbEnaw3q01CcLRs8EnY2RZeegp60SS/dkv6VsDxThMS+55mz87vboI1D
 iYTRUSfyfbW1bUi42JsB0R9e3fDsxZDBUBTqjXOTmlScQR66Vrsxtb/aFIK4p87ogtnX
 Z/OJLw8kWmxJHmOD1h5weXdAPjscauRwU7BVTkfXqVLikm8i8YvqyH8mVdmBRwfO9V1S
 fdNmylj9Zln1aCfc47mW0fXGtheTi62fQh82cVsCnO0jxbDNddKt5arLZU7Yd/jFLFNk
 wlJVIDGEq3MwoYIHv0XMDRcZQh+cZwQ7wauSDAOxIOZIau2RQF9LabjnLzc4N0/yZhLc
 yyWw==
X-Gm-Message-State: AOJu0YwKjZoL7tfgRdrPrNhlFdXhNr6fytHq490b0Qj4wSOpOM6C4s1O
 Jz+x4Z6SVCn8Hn1KKTvQnnysnTyvy3PUxQfpbyA01q82OBzLbg==
X-Google-Smtp-Source: AGHT+IGWa3w9Zw3J6wo5R3HfP8zb9SI0J2kGclHGK1SIuNphC1iIfI1waE69ncHC78gTAcBggvReND90pFJa8AwbVX8=
X-Received: by 2002:a17:90a:db8a:b0:274:945b:6979 with SMTP id
 h10-20020a17090adb8a00b00274945b6979mr11583777pjv.16.1696773683861; Sun, 08
 Oct 2023 07:01:23 -0700 (PDT)
MIME-Version: 1.0
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Sun, 8 Oct 2023 16:01:10 +0200
Message-ID: <CAEaD8JOXm+OYOkzNdrhoufPH9vZ1VvhkuM6oEoPyY0ZdDf953Q@mail.gmail.com>
Subject: [PATCH 09/13] autogen: Accept python3.10 as a python alternative
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="000000000000b0fd02060734e8d1"
Received-SPF: pass client-ip=2607:f8b0:4864:20::102f;
 envelope-from=phcoder@gmail.com; helo=mail-pj1-x102f.google.com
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

--000000000000b0fd02060734e8d1
Content-Type: multipart/alternative; boundary="000000000000b0fd00060734e8cf"

--000000000000b0fd00060734e8cf
Content-Type: text/plain; charset="UTF-8"



--000000000000b0fd00060734e8cf
Content-Type: text/html; charset="UTF-8"

<div dir="auto"></div>

--000000000000b0fd00060734e8cf--

--000000000000b0fd02060734e8d1
Content-Type: text/x-diff; charset="US-ASCII"; 
	name="0009-autogen-Accept-python3.10-as-a-python-alternative.patch"
Content-Disposition: attachment; 
	filename="0009-autogen-Accept-python3.10-as-a-python-alternative.patch"
Content-Transfer-Encoding: base64
Content-ID: <18b0f97829733ef0a3b1>
X-Attachment-Id: 18b0f97829733ef0a3b1

RnJvbSA4YWM4OGM3YjA3MTYzNWM3ZmI2OGYzN2Y0NjAwNWU5MmY3OTRmMmM5IE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBWbGFkaW1pciBTZXJiaW5lbmtvIDxwaGNvZGVyQGdtYWlsLmNv
bT4KRGF0ZTogVGh1LCAyNCBBdWcgMjAyMyAyMzoyNTo0OCArMDIwMApTdWJqZWN0OiBbUEFUQ0gg
MDkvMTNdIGF1dG9nZW46IEFjY2VwdCBweXRob24zLjEwIGFzIGEgcHl0aG9uIGFsdGVybmF0aXZl
CgpOZXRCU0QgZG9lc24ndCBwcm92aWRlIHB5dGhvbiBvciBweXRob24zCi0tLQogYXV0b2dlbi5z
aCB8IDIgKy0KIDEgZmlsZSBjaGFuZ2VkLCAxIGluc2VydGlvbigrKSwgMSBkZWxldGlvbigtKQoK
ZGlmZiAtLWdpdCBhL2F1dG9nZW4uc2ggYi9hdXRvZ2VuLnNoCmluZGV4IDVhNWMzNTZmZC4uMTk1
ZGFhNTQxIDEwMDc1NQotLS0gYS9hdXRvZ2VuLnNoCisrKyBiL2F1dG9nZW4uc2gKQEAgLTksNyAr
OSw3IEBAIGZpCiAKICMgRGV0ZWN0IHB5dGhvbgogaWYgWyAteiAiJFBZVEhPTiIgXTsgdGhlbgot
ICBmb3IgaSBpbiBweXRob24zIHB5dGhvbjsgZG8KKyAgZm9yIGkgaW4gcHl0aG9uMyBweXRob24z
LjEwIHB5dGhvbjsgZG8KICAgICBpZiBjb21tYW5kIC12ICIkaSIgPiAvZGV2L251bGwgMj4mMTsg
dGhlbgogICAgICAgUFlUSE9OPSIkaSIKICAgICAgIGVjaG8gIlVzaW5nICRQWVRIT04uLi4iCi0t
IAoyLjQyLjAKCg==
--000000000000b0fd02060734e8d1
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--000000000000b0fd02060734e8d1--

