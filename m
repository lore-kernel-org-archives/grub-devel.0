Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id EB9D5C47258
	for <grub-devel@archiver.kernel.org>; Tue, 16 Jan 2024 09:21:45 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rPfdB-0005AI-5S; Tue, 16 Jan 2024 04:21:13 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1rPfd8-0005A2-Mv
 for grub-devel@gnu.org; Tue, 16 Jan 2024 04:21:10 -0500
Received: from mail-lf1-x135.google.com ([2a00:1450:4864:20::135])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1rPfd6-0007GE-Rg
 for grub-devel@gnu.org; Tue, 16 Jan 2024 04:21:10 -0500
Received: by mail-lf1-x135.google.com with SMTP id
 2adb3069b0e04-50e80d40a41so12269710e87.1
 for <grub-devel@gnu.org>; Tue, 16 Jan 2024 01:21:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1705396866; x=1706001666; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=atyNcncebyX9Qi7C4WswmlRzKMoI1LdmOrESgcKjd/E=;
 b=FTyZZuwYAA4M5nFjDi7zYgfdScKiIvMuALMofhxaO0bEGPzRpAg48Xjuy7zmOdvtQv
 h6ac5Fg7lhP+typKtdt8CMQpqyMtbghsE824asaYz00ct8QZPINniG3BnadqqUpZzhSv
 IUV3JapWPWT1Zu7HtgQVLjPERcT5CKXMKOL10+bUJj+2MRwDcRBwRFC+W0X9gYY7yn2e
 iDf/8yZH6M7u43nyt9mU52ZeR74G417A9ZLDzOaryAZN3qF1WOUvCj90QANMi2cw3dty
 ftrCNY/ddcrlkJYitwW0uF2Z/B/j7vQwpkqp3eHglhJghNiospe7hJu08lv2nN5FRoGL
 lQUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1705396866; x=1706001666;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=atyNcncebyX9Qi7C4WswmlRzKMoI1LdmOrESgcKjd/E=;
 b=GgF8sRp8B+kf3C5BJMheiki2lmmGiOR9XMw5DuL6y6yrP84Klh+S5ihVEp8KsUv06I
 dc6innPuzhliF5ue5aqDAmBfD2udm+tYCZOKq6bSP3tvbI0BUie9I1zYNtY6bE5+2Yxr
 eSfASBLCSFxKjawatcpTr6/FdGMzHoxZmdqJO5N3vhfZUOhZ7ZQYMKmAX1nq4TkfG8F+
 iXGROj3HnphzaFzPgBmerQkAi728W1cEhmzjP2IN5pRHrE0lwI09RxRueG+QYWciqCpQ
 LMqLI4sKSxFRRigIPdv4vPCIEQoY849NQbi5YVokTq51oFED1Eg5fupbV6Elc2ulFXXH
 tHyg==
X-Gm-Message-State: AOJu0YwGpMFDR0CWvgdc7a9Vn+O0XQJzkBE1FPb1nonHEAHV7kWjKPf/
 acA383wHq5mIDZeceDwSIVyBYLtwfgHow8iRLpUZdz0NYuM=
X-Google-Smtp-Source: AGHT+IGnnHY8Mq1d/KNPUxfS9YpK6aZdWzqASJw4UZkeA8YJAfz2YfOxPHGx7A3km2SAT3PxyRS5/g==
X-Received: by 2002:a05:6512:39cd:b0:50e:7b5e:b650 with SMTP id
 k13-20020a05651239cd00b0050e7b5eb650mr3869869lfu.31.1705396866136; 
 Tue, 16 Jan 2024 01:21:06 -0800 (PST)
Received: from localhost (111-240-149-174.dynamic-ip.hinet.net.
 [111.240.149.174]) by smtp.gmail.com with ESMTPSA id
 c8-20020a170902d48800b001d49c0daf60sm8899105plg.265.2024.01.16.01.21.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 16 Jan 2024 01:21:05 -0800 (PST)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v8 01/22] posix_wrap: tweaks in preparation for libtasn1
Date: Tue, 16 Jan 2024 17:20:39 +0800
Message-Id: <20240116092100.1221-2-glin@suse.com>
X-Mailer: git-send-email 2.35.3
In-Reply-To: <20240116092100.1221-1-glin@suse.com>
References: <20240116092100.1221-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: permerror client-ip=2a00:1450:4864:20::135;
 envelope-from=glin@suse.com; helo=mail-lf1-x135.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
From: Gary Lin via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Gary Lin <glin@suse.com>, Hernan Gatta <hegatta@linux.microsoft.com>,
 Daniel Axtens <dja@axtens.net>, Daniel Kiper <daniel.kiper@oracle.com>,
 shkhisti@microsoft.com, jaskaran.khurana@microsoft.com,
 christopher.co@microsoft.com, daniel.mihai@microsoft.com, jaredz@redhat.com,
 development@efficientek.com, jejb@linux.ibm.com, mchang@suse.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

RnJvbTogRGFuaWVsIEF4dGVucyA8ZGphQGF4dGVucy5uZXQ+CgogLSBEZWZpbmUgU0laRU9GX1VO
U0lHTkVEX0xPTkdfSU5ULCBpdCdzIHRoZSBzYW1lIGFzCiAgIFNJWkVPRl9VTlNJR05FRF9MT05H
LgoKIC0gRGVmaW5lIFdPUkRfQklULCB0aGUgc2l6ZSBpbiBiaXRzIG9mIGFuIGludC4gVGhpcyBp
cyBhIGRlZmluZWQKICAgaW4gdGhlIFNpbmdsZSBVbml4IFNwZWNpZmljYXRpb24gYW5kIGluIGdu
dWxpYidzIGxpbWl0cy5oLiBnbnVsaWIKICAgYXNzdW1lcyBpdCdzIDMyIGJpdHMgb24gYWxsIG91
ciBwbGF0Zm9ybXMsIGluY2x1ZGluZyA2NCBiaXQKICAgcGxhdGZvcm1zLCBzbyB3ZSBhbHNvIHVz
ZSB0aGF0IHZhbHVlLgoKIC0gUHJvdmlkZSBzdHJ0b1t1XWxbbF0gcHJlcHJvY2Vzc29yIG1hY3Jv
cyB0aGF0IHJlc29sdmUgdG8KICAgZ3J1Yl9zdHJ0b1t1XWxbbF0uIFRvIGF2b2lkIGdjcnlwdCBy
ZWRlZmluaW5nIHN0cnRvdWwsIHdlCiAgIGFsc28gZGVmaW5lIEhBVkVfU1RSVE9VTCBoZXJlLgoK
U2lnbmVkLW9mZi1ieTogRGFuaWVsIEF4dGVucyA8ZGphQGF4dGVucy5uZXQ+ClNpZ25lZC1vZmYt
Ynk6IEdhcnkgTGluIDxnbGluQHN1c2UuY29tPgotLS0KIGdydWItY29yZS9saWIvcG9zaXhfd3Jh
cC9saW1pdHMuaCAgICB8IDEgKwogZ3J1Yi1jb3JlL2xpYi9wb3NpeF93cmFwL3N0ZGxpYi5oICAg
IHwgOCArKysrKysrKwogZ3J1Yi1jb3JlL2xpYi9wb3NpeF93cmFwL3N5cy90eXBlcy5oIHwgMSAr
CiAzIGZpbGVzIGNoYW5nZWQsIDEwIGluc2VydGlvbnMoKykKCmRpZmYgLS1naXQgYS9ncnViLWNv
cmUvbGliL3Bvc2l4X3dyYXAvbGltaXRzLmggYi9ncnViLWNvcmUvbGliL3Bvc2l4X3dyYXAvbGlt
aXRzLmgKaW5kZXggMjY5MThjOGEwLi40YmU3YjQwODAgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9s
aWIvcG9zaXhfd3JhcC9saW1pdHMuaAorKysgYi9ncnViLWNvcmUvbGliL3Bvc2l4X3dyYXAvbGlt
aXRzLmgKQEAgLTQxLDUgKzQxLDYgQEAKICNkZWZpbmUgTE9OR19NQVggR1JVQl9MT05HX01BWAog
CiAjZGVmaW5lIENIQVJfQklUIDgKKyNkZWZpbmUgV09SRF9CSVQgMzIKIAogI2VuZGlmCmRpZmYg
LS1naXQgYS9ncnViLWNvcmUvbGliL3Bvc2l4X3dyYXAvc3RkbGliLmggYi9ncnViLWNvcmUvbGli
L3Bvc2l4X3dyYXAvc3RkbGliLmgKaW5kZXggZjUyNzk3NTZhLi4xNGU0ZWZkZDAgMTAwNjQ0Ci0t
LSBhL2dydWItY29yZS9saWIvcG9zaXhfd3JhcC9zdGRsaWIuaAorKysgYi9ncnViLWNvcmUvbGli
L3Bvc2l4X3dyYXAvc3RkbGliLmgKQEAgLTY0LDQgKzY0LDEyIEBAIGFib3J0ICh2b2lkKQogICBn
cnViX2Fib3J0ICgpOwogfQogCisjZGVmaW5lIHN0cnRvbCBncnViX3N0cnRvbAorCisvKiBmb3Ig
bGliZ2NyeXB0ICovCisjZGVmaW5lIEhBVkVfU1RSVE9VTAorI2RlZmluZSBzdHJ0b3VsIGdydWJf
c3RydG91bAorCisjZGVmaW5lIHN0cnRvdWxsIGdydWJfc3RydG91bGwKKwogI2VuZGlmCmRpZmYg
LS1naXQgYS9ncnViLWNvcmUvbGliL3Bvc2l4X3dyYXAvc3lzL3R5cGVzLmggYi9ncnViLWNvcmUv
bGliL3Bvc2l4X3dyYXAvc3lzL3R5cGVzLmgKaW5kZXggZWVkYTU0M2M0Li4yZjNlODY1NDkgMTAw
NjQ0Ci0tLSBhL2dydWItY29yZS9saWIvcG9zaXhfd3JhcC9zeXMvdHlwZXMuaAorKysgYi9ncnVi
LWNvcmUvbGliL3Bvc2l4X3dyYXAvc3lzL3R5cGVzLmgKQEAgLTUwLDYgKzUwLDcgQEAgdHlwZWRl
ZiBncnViX3VpbnQ4X3QgYnl0ZTsKIHR5cGVkZWYgZ3J1Yl9hZGRyX3QgdWludHB0cl90OwogCiAj
ZGVmaW5lIFNJWkVPRl9VTlNJR05FRF9MT05HIEdSVUJfQ1BVX1NJWkVPRl9MT05HCisjZGVmaW5l
IFNJWkVPRl9VTlNJR05FRF9MT05HX0lOVCBHUlVCX0NQVV9TSVpFT0ZfTE9ORwogI2RlZmluZSBT
SVpFT0ZfVU5TSUdORURfSU5UIDQKICNkZWZpbmUgU0laRU9GX1VOU0lHTkVEX0xPTkdfTE9ORyA4
CiAjZGVmaW5lIFNJWkVPRl9VTlNJR05FRF9TSE9SVCAyCi0tIAoyLjM1LjMKCgpfX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcg
bGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlz
dGluZm8vZ3J1Yi1kZXZlbAo=
