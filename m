Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 0702CE95A82
	for <grub-devel@archiver.kernel.org>; Sun,  8 Oct 2023 14:03:41 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qpUNZ-0006xO-6e; Sun, 08 Oct 2023 10:03:33 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qpUNX-0006x5-J6
 for grub-devel@gnu.org; Sun, 08 Oct 2023 10:03:31 -0400
Received: from mail-pg1-x52c.google.com ([2607:f8b0:4864:20::52c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qpUNV-0002JY-Vs
 for grub-devel@gnu.org; Sun, 08 Oct 2023 10:03:31 -0400
Received: by mail-pg1-x52c.google.com with SMTP id
 41be03b00d2f7-5859a7d6556so2767808a12.0
 for <grub-devel@gnu.org>; Sun, 08 Oct 2023 07:03:29 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1696773808; x=1697378608; darn=gnu.org;
 h=to:subject:message-id:date:from:mime-version:from:to:cc:subject
 :date:message-id:reply-to;
 bh=YMorWIU3+vgwxHsvk9Le9+BJ0p3igVJomKmrElRUXrk=;
 b=AkfXC4aAVgYqciT0htIPojMoiDsH3ur9D2bQZo/HRxzsQcYdnQ19Yv2q/dLp+dWqk4
 GEw9XLfQN6u+dY0mSn5y22K6Xzw2ME0u1oy4dm/+pxWRKhT8qltkOHVmy1RhZhV4W+Dn
 OaaUSrj7Q2zYw/LeKsltssP3fRZDPF03lhtSX3NCRTsbtGZgoojTDv71VSE+Outp2nze
 9KrdS+EP3xO3z+HETSCVCrvXXc67Hq37n2hBuT719AFG3NpFR768yXWkpJDw8vap7gTu
 ZHhYxqVhw7IyD7xRj44H2ICCrp4qb2Qi33u2X4zpiSCf/BBohGsj30yn4B9FYy51sUrB
 7PgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1696773808; x=1697378608;
 h=to:subject:message-id:date:from:mime-version:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=YMorWIU3+vgwxHsvk9Le9+BJ0p3igVJomKmrElRUXrk=;
 b=L5I2SNwkv2H27gkkAHH7R5duQXynqhhqgnef1SUsdbNuX2TXMUR9t6QisTCCYOUjUu
 r0z7DhY6BhldG/hncpQJPoEube262ynTG/jAnVFVoXQXcqqcdpjhosPeHdgtcEMJ8pwM
 PNokZv9Z06X9tUXZFuafDrzak4sAPgrDxHWDPxCzbjFXRRJh9zYyYruZwUqksMXcxGbY
 ZMy9PZrM3+clvxqzFrS9RcNvnFUhu/CDg50anVRLU8TV8u9hBOfUlIhaM0ASCCv4BUtH
 ryyGa4dccjifWkfafvK7dDvTiPuyG5ddVdkeiB0URpKycNtiewH0diMQJcV9srdvqicQ
 7jqw==
X-Gm-Message-State: AOJu0YxRO1EKO78PuvSipnEV8qtU+Hmp/fcuYt/voR7/7Ln9GqWnIbHs
 WZ8EN9XrWxK13Fet7HTiqALT/kyb62mj8EJZ5ae0SGwv9c+BqA==
X-Google-Smtp-Source: AGHT+IGH2U6kb8VC8leHwD0TROeRmvozP6wDbNUSdt6YnmEF75BJIIsIpmywmo1rtpbjY7L5j4dIj893fGzcoqGKWXM=
X-Received: by 2002:a17:90a:ba87:b0:268:b682:23de with SMTP id
 t7-20020a17090aba8700b00268b68223demr13214715pjr.28.1696773808227; Sun, 08
 Oct 2023 07:03:28 -0700 (PDT)
MIME-Version: 1.0
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Sun, 8 Oct 2023 16:03:15 +0200
Message-ID: <CAEaD8JO9wOE-or4m3-CMrYpMj+D7JyTNhUFy1jN_+0=88xWyFQ@mail.gmail.com>
Subject: [PATCH 12/13] configure: Add RPATH for freetype on NetBSD
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="0000000000001a9f58060734f0df"
Received-SPF: pass client-ip=2607:f8b0:4864:20::52c;
 envelope-from=phcoder@gmail.com; helo=mail-pg1-x52c.google.com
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

--0000000000001a9f58060734f0df
Content-Type: multipart/alternative; boundary="0000000000001a9f40060734f0dd"

--0000000000001a9f40060734f0dd
Content-Type: text/plain; charset="UTF-8"



--0000000000001a9f40060734f0dd
Content-Type: text/html; charset="UTF-8"

<div dir="auto"></div>

--0000000000001a9f40060734f0dd--

--0000000000001a9f58060734f0df
Content-Type: text/x-diff; charset="US-ASCII"; 
	name="0012-configure-Add-RPATH-for-freetype-on-NetBSD.patch"
Content-Disposition: attachment; 
	filename="0012-configure-Add-RPATH-for-freetype-on-NetBSD.patch"
Content-Transfer-Encoding: base64
Content-ID: <18b0f9966b547f0f5b01>
X-Attachment-Id: 18b0f9966b547f0f5b01

RnJvbSAwMTBlZmM0OWE5NmM5NzI5ODhiNGJhOGE1OWQxNzViOWM5NGZkYzNkIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBWbGFkaW1pciBTZXJiaW5lbmtvIDxwaGNvZGVyQGdtYWlsLmNv
bT4KRGF0ZTogRnJpLCAyNSBBdWcgMjAyMyAwMTo1NDowOSArMDIwMApTdWJqZWN0OiBbUEFUQ0gg
MTIvMTNdIGNvbmZpZ3VyZTogQWRkIFJQQVRIIGZvciBmcmVldHlwZSBvbiBOZXRCU0QKCldpdGhv
dXQgdGhpcyBta2ZvbnQgZmFpbHMgZHluYW1pYyBsaW5raW5nLiBUSGlzIGlzIG5vdCBpZGVhbApi
dXQgaW1wcm92ZXMgdGhlIHNpdHVhdGlvbiB1bnRpbCBhIGJldHRlciBzb2x1dGlvbiBpcyBhdmFp
bGFibGUKLS0tCiBjb25maWd1cmUuYWMgfCA4ICsrKysrKysrCiAxIGZpbGUgY2hhbmdlZCwgOCBp
bnNlcnRpb25zKCspCgpkaWZmIC0tZ2l0IGEvY29uZmlndXJlLmFjIGIvY29uZmlndXJlLmFjCmlu
ZGV4IDlmYTA5MzFiMy4uNmYzYTA4ZjM0IDEwMDY0NAotLS0gYS9jb25maWd1cmUuYWMKKysrIGIv
Y29uZmlndXJlLmFjCkBAIC0xNzE2LDYgKzE3MTYsOSBAQCBpZiB0ZXN0IHgiJGdydWJfbWtmb250
X2V4Y3VzZSIgPSB4IDsgdGhlbgogICAgIENQUEZMQUdTPSIkU0FWRURfQ1BQRkxBR1MiCiAgICAg
TElCUz0iJFNBVkVEX0xJQlMiCiAgIF0sIFtncnViX21rZm9udF9leGN1c2U9WyJuZWVkIGZyZWV0
eXBlMiBsaWJyYXJ5Il1dKQorICBpZiB0ZXN0IHgiJGdydWJfbWtmb250X2V4Y3VzZSIgPSB4ICYm
IHRlc3QgeCIkaG9zdF9rZXJuZWwiID0geG5ldGJzZCA7IHRoZW4KKyAgICAgIEZSRUVUWVBFX0xJ
QlM9IiRGUkVFVFlQRV9MSUJTIC1XbCwtUiwvdXNyL3BrZy9saWIiIDsKKyAgZmkKIGZpCiAKIGlm
IHRlc3QgeCIkZW5hYmxlX2dydWJfbWtmb250IiA9IHh5ZXMgJiYgdGVzdCB4IiRncnViX21rZm9u
dF9leGN1c2UiICE9IHggOyB0aGVuCkBAIC0xNzcwLDYgKzE3NzMsMTEgQEAgaWYgdGVzdCB4IiRn
cnViX2J1aWxkX21rZm9udF9leGN1c2UiID0geCA7IHRoZW4KICAgICBMSUJTPSIkU0FWRURfTElC
UyIKICAgICBDUFBGTEFHUz0iJFNBVkVEX0NQUEZMQUdTXzIiCiAgIF0sIFtncnViX2J1aWxkX21r
Zm9udF9leGN1c2U9WyJuZWVkIGZyZWV0eXBlMiBsaWJyYXJ5Il1dKQorICBpZiB0ZXN0IHgiJGdy
dWJfYnVpbGRfbWtmb250X2V4Y3VzZSIgPSB4IDsgdGhlbgorICAgIGNhc2UgeCIkYnVpbGRfb3Mi
IGluCisgICAgICB4bmV0YnNkKikgQlVJTERfRlJFRVRZUEVfTElCUz0iJEJVSUxEX0ZSRUVUWVBF
X0xJQlMgLVdsLC1SLC91c3IvcGtnL2xpYiIgOzsKKyAgICBlc2FjCisgIGZpCiAgIFBLR19DT05G
SUc9IiRTQVZFRF9QS0dfQ09ORklHIgogZmkKIAotLSAKMi40Mi4wCgo=
--0000000000001a9f58060734f0df
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--0000000000001a9f58060734f0df--

