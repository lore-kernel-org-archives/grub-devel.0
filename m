Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 06522CCD1A2
	for <grub-devel@archiver.kernel.org>; Fri, 17 Oct 2025 09:04:36 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v9gMA-0005dZ-0h; Fri, 17 Oct 2025 05:02:38 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1v9gM3-0005cN-6w
 for grub-devel@gnu.org; Fri, 17 Oct 2025 05:02:32 -0400
Received: from mail-wr1-x435.google.com ([2a00:1450:4864:20::435])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1v9gLt-0007c0-IB
 for grub-devel@gnu.org; Fri, 17 Oct 2025 05:02:30 -0400
Received: by mail-wr1-x435.google.com with SMTP id
 ffacd0b85a97d-3f0ae439b56so1207246f8f.3
 for <grub-devel@gnu.org>; Fri, 17 Oct 2025 02:02:19 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1760691735; x=1761296535; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=c4Dq0leT5YbBIm1p/BW5sxC16nZ14o4aETCMalommsc=;
 b=BEbzLZmdzip78cmbFzawYAGj26PUWse/kJ6n+0Z9g7xTQtDqhKFTRJTuAtCFdaE9sX
 fFVHYJJzPhMNoU6JtBAx/dlFzlBri6pvjpjs3fuHzeaPKcOumrMgZLWRlOq4pzrvDDlX
 lUnoK8GyB3h24IKzN3Cb6OhH2rCGh5MrRFWErKlkgG4YJRqhm7mI8Zkx0hsIbaUt34xM
 hnvkXLArxfnFI7tebq9XOaohLVLoGaaAhUV0Zc4ifyZwDedQDYb2znD/Hk6uEP+lS03U
 Vxl2flU/SjGozPJCXYKNVBW55HPF08nnTodSPSYyEF8lQEAUVtDwMzmOnBMGHC7D36Y/
 zsbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1760691735; x=1761296535;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=c4Dq0leT5YbBIm1p/BW5sxC16nZ14o4aETCMalommsc=;
 b=b/r87Ovqh6J5ntyWbl3z1nUSCIovGCo4UdQajVmVk61LTk/wZN44XjJZOzSDrVgCTB
 ah27BohjtAlGIGS1myBej9vBzgP/x8w5bDP7MG+UbGCjAQcS7KcwAA6LYf5227QpdpaV
 8LiT6jYn1eIwah+1lskDw9rx9ZpVbf9Yio0XRSGX4QGtcE1aHYHN2236SnJIemU32sbt
 kaTSaxp7mLI7WZwbkgZ67vPVpn+9lgkVzztgHgeGWg7yAIRpf8kDRGtDwD/Q8Rv27rem
 2nThsDVLUv5IzUTOXZvRCIVuaD730fPyMpNyC7ezpBrLGwRua0xrVuX+DXMuISpsX7q2
 3IrQ==
X-Gm-Message-State: AOJu0YyDX6HNj3MS39Z5WbZwEl04tNmRwWS2i2IMiKw7P3xxaDPA4Pcd
 Mw8xY5Mf/QZ+r0NhKywMwLbCwrH2VpBxYgwhJOCgfOIkM8Kot9G7sfWd1EtvEDZ+RJaUTLMH48O
 o0vC6
X-Gm-Gg: ASbGncu0nRmZTBGkqgsagw20CUrZGeb2bQ1DsMh9dCMWsqHC7o1n1NaXq4aXQJyLsy4
 46x0p90AtUPLk2T/aKJblXulFarPGjRN+zXzXyKUZdTgXEkCREcmoRzcuFeli8rTAC05BNlSsbc
 ietulavyqdWEyukCTlQg1g8EqG4rCUrVCVcEsusK+atta/jrCcT1jgVm3FYf3Bbw/XjfG3jKh/n
 TsBxq8iO3vOAar/SF0e5zK25euYY+1t1O52nwfcx+zPJRgi1pNHY1YnYobGSfpoaCNZzyrfkbFj
 Ch11A91QhEXX/x+0fzSmBulpOL6cWXlbM+DGyIGC5Kd3RLZATOFyYcdXSA12jW++P1uXkjVVzYx
 1xPvXCJCWsWgEeSsArTOkvIbAG2WiUEI+ypwPYN1hYi+UVTDWHJsAAKBCp5iYfbdyK9jl+YpN5e
 kW1coXQncwJxaw9pCbqSiwpXx1BTgLUN3hkwWYnaVOogLnT/WQxsRD98dgjMY9v2tINelMNEHXk
 aD7qBw=
X-Google-Smtp-Source: AGHT+IE3ufUP54I/rwmxg5IqpNHpgzcbdES7+hwtg8e2QIvDC5TMYztq3VyMEz/oDJqx8OpXoxhu/A==
X-Received: by 2002:a05:6000:186e:b0:3e0:c28a:abbb with SMTP id
 ffacd0b85a97d-42704d51e46mr2255701f8f.13.1760691735402; 
 Fri, 17 Oct 2025 02:02:15 -0700 (PDT)
Received: from localhost
 (2001-b011-300c-7147-7e57-58ff-fec7-948b.dynamic-ip6.hinet.net.
 [2001:b011:300c:7147:7e57:58ff:fec7:948b])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-29099343093sm57592325ad.28.2025.10.17.02.02.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 17 Oct 2025 02:02:14 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v6 10/12] 00_header.in: wire grub.cfg to use env_block when
 present
Date: Fri, 17 Oct 2025 17:01:41 +0800
Message-ID: <20251017090143.326215-11-mchang@suse.com>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20251017090143.326215-1-mchang@suse.com>
References: <20251017090143.326215-1-mchang@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::435;
 envelope-from=mchang@suse.com; helo=mail-wr1-x435.google.com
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
