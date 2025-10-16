Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 55340CCD183
	for <grub-devel@archiver.kernel.org>; Thu, 16 Oct 2025 06:54:13 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v9Hqm-0006LP-BK; Thu, 16 Oct 2025 02:52:36 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1v9Hql-0006LF-8K
 for grub-devel@gnu.org; Thu, 16 Oct 2025 02:52:35 -0400
Received: from mail-wr1-x436.google.com ([2a00:1450:4864:20::436])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1v9Hqi-0007Fg-V0
 for grub-devel@gnu.org; Thu, 16 Oct 2025 02:52:34 -0400
Received: by mail-wr1-x436.google.com with SMTP id
 ffacd0b85a97d-427015003eeso106369f8f.0
 for <grub-devel@gnu.org>; Wed, 15 Oct 2025 23:52:32 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1760597551; x=1761202351; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=c4Dq0leT5YbBIm1p/BW5sxC16nZ14o4aETCMalommsc=;
 b=WkxQg4uS38rXImkH4U3ro3+GtBApZp3hXcSdPo5jPcibcFq4hc7hdxLmPQ06iWwD13
 6AcmIqVc5RJNI8K6pFxlsxXIFG6U1xnbrCd38+3/VMTyjRUbE+kYKpdYnuhNdOFmbkdj
 dlf6eM9L9WrB2DX8w6UBbDM1gSa6Cl/w0gzjimUNiQlkFe2buVk/6IwfFA4lgN73h+Jb
 SF1c4kEKTPg2BBdJ2ZpdLjatN62NEYMyANNVmqrVFUwnANHODBxJeIkcyfDf/LjhYLZR
 aR6Mn5ajvIMk8pUY7s2lWCEFTHsY4tXz8G1TnpHlxCpPqzhNCFuY770DNDNWnsOYt/fq
 uBcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1760597551; x=1761202351;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=c4Dq0leT5YbBIm1p/BW5sxC16nZ14o4aETCMalommsc=;
 b=X8lcqjE1sDPXFWXpWC3ShuQZ4BY02hISezPuR7svuo07TOCHevdZGXLtYzRLU0LiYc
 at/dOfs0IyAS7d1GW1u0PxYaP+mc9KtmH6qu5MNZ0X8I2RxXEO1ZPJ5PzPcHltD1pppr
 zRrqs/ETN7DuwQYdNRYObc6wpGFEfue++eqPczlv4ef0ieVfqSj4xGf7+SlZpjfkbqEe
 gIbxfytTStGYy/T7cVbIETz/WAE+LsIWcXeIjVE74pAhv1fR1vZNBZh6JspcYvfYdII2
 AFe3ZS8TVA7fwHQbZdX0C+7aLvlaNxMVNbHf43m2B+AjmvFSvCRYdGac8Wv0tSrTGs0m
 g8/A==
X-Gm-Message-State: AOJu0Yy3f8JSLZQs3CbQRfnCdGXBnJ2BBm4VGAW8XAxitOrVwGjugUZX
 JVokNCTq8pcpT+/6jRuEE3NWeszdQsJ6uzt65KIqPAQwsNQh3y4ko0P3JRZZBXgs0jd/UIZ5g62
 X2hVW
X-Gm-Gg: ASbGncsDMgYnRW5FdgRqeevz6V664NHUexhgu3cwBDfjHKdrYWYHkt2K67reDb+Jkjd
 rE3mX/XKbncSflE/GcRNCdeQusZ9+n2XZpUm+T6LnjtJbVslq0aYXCyIIbcB4jT3fQxNOJ1jI8u
 esZuNhXZQiiDxP491mqmoiVFAhPZb9UDZXyCegd6q6xBnBHKPlqNZjtddrk4Wzpx1tbxYx6Blac
 dICajIb8qxp9HFzkC11e4R/217/r8LJUMliFQCZaSIai5XKje1fj/7/2s8S7VTAqRQyJKBeR0oE
 Uo2CO9sLyG0siN3MKgfbM0W96i2dJHlj7d+fGh0uioaDquN9FLuS2tvG2RWprU4iznXTX/IpzK4
 +LBRprA6JHSzmP97QekvsrzF1uoJoVy2KROZYWVm2OED2Fm86jC6Gg1I3UYBYxTBiI4qiLVmx0S
 qSJHpaIhS9fAqHwuWejQM93xrNrDQlyERtc5BMVnoWjKYC7UV06ZmmWoVVD/hiI+Xdg/AB
X-Google-Smtp-Source: AGHT+IGIRrH3/SrkhFWf9UefB86mxKj2DHw/ztIA9jgiEoNY8G49i6U7lIOljC63SDkoPrYdcaH4iw==
X-Received: by 2002:a05:6000:24ca:b0:3f3:3c88:505e with SMTP id
 ffacd0b85a97d-4266e7dfcb8mr20945906f8f.29.1760597550674; 
 Wed, 15 Oct 2025 23:52:30 -0700 (PDT)
Received: from localhost
 (2001-b011-300c-7147-7e57-58ff-fec7-948b.dynamic-ip6.hinet.net.
 [2001:b011:300c:7147:7e57:58ff:fec7:948b])
 by smtp.gmail.com with UTF8SMTPSA id
 d9443c01a7336-2909930fd26sm18357465ad.5.2025.10.15.23.52.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 15 Oct 2025 23:52:30 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v5 10/12] 00_header.in: wire grub.cfg to use env_block when
 present
Date: Thu, 16 Oct 2025 14:51:55 +0800
Message-ID: <20251016065157.370313-11-mchang@suse.com>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20251016065157.370313-1-mchang@suse.com>
References: <20251016065157.370313-1-mchang@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::436;
 envelope-from=mchang@suse.com; helo=mail-wr1-x436.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
From: Michael Chang via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Michael Chang <mchang@suse.com>, Neal Gompa <ngompa13@gmail.com>,
 Marta Lewandowska <mlewando@redhat.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

VGhpcyBwYXRjaCBleHRlbmRzIHRoZSBnZW5lcmF0ZWQgZ3J1Yi5jZmcgc28gdGhhdCBpdCBjYW4g
dXNlIHRoZQpleHRlcm5hbCBlbnZpcm9ubWVudCBibG9jayB3aGVuIHRoZSB2YXJpYWJsZSBlbnZf
YmxvY2sgaXMgZGVmaW5lZC4KRHVyaW5nIGJvb3QsIGlmIGVudl9ibG9jayBpcyBzZXQsIGdydWIu
Y2ZnIGJ1aWxkcyBhIGRldmljZSBwYXRoIGZvciBpdCwKZXhwb3J0cyB0aGUgdmFyaWFibGUsIGFu
ZCB0aGVuIGxvYWRzIGl0cyBjb250ZW50cyBpbiBhZGRpdGlvbiB0byB0aGUKbm9ybWFsIGdydWJl
bnYgZmlsZS4KCldoZW4gR1JVQiB3cml0ZXMgdmFyaWFibGVzIHN1Y2ggYXMgbmV4dF9lbnRyeSBv
ciBzYXZlZF9lbnRyeSwgdGhlIHNhdmUKY29tbWFuZHMgYXJlIGNoYW5nZWQgdG8gd3JpdGUgaW50
byBlbnZfYmxvY2sgaWYgaXQgaXMgc2V0LCBhbmQgdG8gZmFsbApiYWNrIHRvIHRoZSBncnViZW52
IGZpbGUgb3RoZXJ3aXNlLiBJbiB0aGlzIHdheSB0aGUgZXh0ZXJuYWwgZW52aXJvbm1lbnQKYmxv
Y2sgaXMgdXNlZCBhdXRvbWF0aWNhbGx5LCBhbmQgZXhpc3RpbmcgY29tbWFuZHMgbGlrZSBzYXZl
ZGVmYXVsdCBvcgpzYXZlX2VudiBkbyBub3QgbmVlZCB0byBjaGFuZ2UuCgpTaWduZWQtb2ZmLWJ5
OiBNaWNoYWVsIENoYW5nIDxtY2hhbmdAc3VzZS5jb20+ClJldmlld2VkLWJ5OiBOZWFsIEdvbXBh
IDxuZ29tcGExM0BnbWFpbC5jb20+ClJldmlld2VkLWJ5OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5r
aXBlckBvcmFjbGUuY29tPgotLS0KIHV0aWwvZ3J1Yi5kLzAwX2hlYWRlci5pbiB8IDI2ICsrKysr
KysrKysrKysrKysrKysrKysrLS0tCiAxIGZpbGUgY2hhbmdlZCwgMjMgaW5zZXJ0aW9ucygrKSwg
MyBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQgYS91dGlsL2dydWIuZC8wMF9oZWFkZXIuaW4gYi91
dGlsL2dydWIuZC8wMF9oZWFkZXIuaW4KaW5kZXggZjg2YjY5YmFkLi45ZDM2ZmVkYTMgMTAwNjQ0
Ci0tLSBhL3V0aWwvZ3J1Yi5kLzAwX2hlYWRlci5pbgorKysgYi91dGlsL2dydWIuZC8wMF9oZWFk
ZXIuaW4KQEAgLTQ2LDYgKzQ2LDEzIEBAIGNhdCA8PCBFT0YKIGlmIFsgLXMgXCRwcmVmaXgvZ3J1
YmVudiBdOyB0aGVuCiAgIGxvYWRfZW52CiBmaQorCitpZiBbICJcJHtlbnZfYmxvY2t9IiBdIDsg
dGhlbgorICBzZXQgZW52X2Jsb2NrPSIoXCR7cm9vdH0pXCR7ZW52X2Jsb2NrfSIKKyAgZXhwb3J0
IGVudl9ibG9jaworICBsb2FkX2VudiAtZiAiXCR7ZW52X2Jsb2NrfSIKK2ZpCisKIEVPRgogaWYg
WyAieCRHUlVCX0JVVFRPTl9DTU9TX0FERFJFU1MiICE9ICJ4IiBdOyB0aGVuCiAgICAgY2F0IDw8
RU9GCkBAIC01NCw3ICs2MSwxMSBAQCBpZiBjbW9zdGVzdCAkR1JVQl9CVVRUT05fQ01PU19BRERS
RVNTIDsgdGhlbgogZWxpZiBbICJcJHtuZXh0X2VudHJ5fSIgXSA7IHRoZW4KICAgIHNldCBkZWZh
dWx0PSJcJHtuZXh0X2VudHJ5fSIKICAgIHNldCBuZXh0X2VudHJ5PQotICAgc2F2ZV9lbnYgbmV4
dF9lbnRyeQorICAgaWYgWyAiXCR7ZW52X2Jsb2NrfSIgXSA7IHRoZW4KKyAgICAgc2F2ZV9lbnYg
LWYgIlwke2Vudl9ibG9ja30iIG5leHRfZW50cnkKKyAgIGVsc2UKKyAgICAgc2F2ZV9lbnYgbmV4
dF9lbnRyeQorICAgZmkKICAgIHNldCBib290X29uY2U9dHJ1ZQogZWxzZQogICAgc2V0IGRlZmF1
bHQ9IiR7R1JVQl9ERUZBVUxUfSIKQEAgLTY1LDcgKzc2LDExIEBAIGVsc2UKIGlmIFsgIlwke25l
eHRfZW50cnl9IiBdIDsgdGhlbgogICAgc2V0IGRlZmF1bHQ9Ilwke25leHRfZW50cnl9IgogICAg
c2V0IG5leHRfZW50cnk9Ci0gICBzYXZlX2VudiBuZXh0X2VudHJ5CisgICBpZiBbICJcJHtlbnZf
YmxvY2t9IiBdIDsgdGhlbgorICAgICBzYXZlX2VudiAtZiAiXCR7ZW52X2Jsb2NrfSIgbmV4dF9l
bnRyeQorICAgZWxzZQorICAgICBzYXZlX2VudiBuZXh0X2VudHJ5CisgICBmaQogICAgc2V0IGJv
b3Rfb25jZT10cnVlCiBlbHNlCiAgICBzZXQgZGVmYXVsdD0iJHtHUlVCX0RFRkFVTFR9IgpAQCAt
OTMsNyArMTA4LDEyIEBAIGZpCiBmdW5jdGlvbiBzYXZlZGVmYXVsdCB7CiAgIGlmIFsgLXogIlwk
e2Jvb3Rfb25jZX0iIF07IHRoZW4KICAgICBzYXZlZF9lbnRyeT0iXCR7Y2hvc2VufSIKLSAgICBz
YXZlX2VudiBzYXZlZF9lbnRyeQorICAgIGlmIFsgIlwke2Vudl9ibG9ja30iIF0gOyB0aGVuCisg
ICAgICBzYXZlX2VudiAtZiAiXCR7ZW52X2Jsb2NrfSIgc2F2ZWRfZW50cnkKKyAgICBlbHNlCisg
ICAgICBzYXZlX2VudiBzYXZlZF9lbnRyeQorICAgIGZpCisKICAgZmkKIH0KIAotLSAKMi41MS4w
CgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1k
ZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9y
Zy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
