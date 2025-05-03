Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id BFB35C369D9
	for <grub-devel@archiver.kernel.org>; Sat,  3 May 2025 08:12:30 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uB7xw-0006Fb-55; Sat, 03 May 2025 04:11:20 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1uB7xu-0006FI-SU
 for grub-devel@gnu.org; Sat, 03 May 2025 04:11:18 -0400
Received: from mail-lf1-x12d.google.com ([2a00:1450:4864:20::12d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1uB7xt-0001K8-4j
 for grub-devel@gnu.org; Sat, 03 May 2025 04:11:18 -0400
Received: by mail-lf1-x12d.google.com with SMTP id
 2adb3069b0e04-5498d2a8b89so3436955e87.1
 for <grub-devel@gnu.org>; Sat, 03 May 2025 01:11:16 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1746259875; x=1746864675; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=zyXlqoMYlizR2fchq8e/X6RtcqfoQecQQhiDCDvCIS8=;
 b=cO1RmHaXRC4Nx4kjLbfSbnFnL9wmoTYanno6R6K0A5u1HWzoGwYbEdrGXNKrRR29m2
 IgeIsLLgO/E1VrbyoWvFynaLJ60JNsgOaNE9muvr2ByJt2r3kiUzubSbuU/6CRNXQZoC
 4GcKagwRHaxkEkrYoW6vJWX6EGTSZFdOdR5a6QYSrBkDUBI1qhfTFvw4CwGNjOOI9KT/
 4dzxi9eDj1Vo/wkwAWyhfZNGFSOes6RzWuuUD6Y5GKo5tYtJHVVkHwz4IQteSTDNZBtZ
 fS67mwoTElOI5hoqUvywALTpgA2d0MzAneG2Fh32p3BA1Pdh/PQq9Ng4islwoGy6g/z9
 A6Bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1746259875; x=1746864675;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=zyXlqoMYlizR2fchq8e/X6RtcqfoQecQQhiDCDvCIS8=;
 b=PWTJrmlxGRxQNzW9QsxsOgA5kAYDIk2l1PiUKu/DkMqCoMjGwuxa/5UVO4GVkBh8Yc
 T/WF/fCEAs0hVZfAd1NGBjNgbabDJdTMYwPUeD/JYCvgqSUPpv3kbpLxu2Q8m/Rxz/Bp
 wLrXY7su7nRu9pk+WcmGefg6MFh2H9Am8vX8OrAQ5PY7RWiWFF4Sot1z/Y+yITbOPDvW
 QWZFUNLCPEKwm1UGiznxbzIFWoLU1jdCvRHgesRbtApBquiIk0vjtK/u9+L8pqRTRfqX
 gHXnLOqfWoVY8O4XscjoyKoDWfNjJE8mXTzwQNpaydCIk8kud0yrMhS/lw9PAwMiH1c3
 wKKQ==
X-Gm-Message-State: AOJu0YynaO2VPrY/cvTfme/Tb5WNAdqmK3Ai89GBPpU33n5fDhcDWv2v
 DsqrmRSoMT3vC3jaPXZdw/nIHxuKuwojd/QD1vj9HhC8bQobgA8yd5KH0A==
X-Gm-Gg: ASbGncuhlQfs1cRR4MgKajLmRcRgCWjAzTlc6CDjsX528HJxfZs2fhLWfMYVLuB/4sf
 H7zj78XthFO1EGy/eQCYvVcVnlweK9W8Z7xEcJQBdhAB8AIQ0olAhfVGzzJx76UpLEo3ltII2oo
 jLv+hLJ++0xFbqPphXaPouPJtcckZMtIbZoPCco+dgNlhyzNgwRDhG1km3iC4tP0zVDFKN6iaUZ
 z0K8GGcqYR/fTfyIqvFcNpMPTQjvVcS9KcRxFBh+/pin8vlhFQdbdYwzFDoh8xv384S8Mb2xrz7
 r9osJef+ekEaezkdMhD+bic6fcY2SQ7ZFQ==
X-Google-Smtp-Source: AGHT+IERDUfWYmOId681jr0N2bXDgBGVG6EuLa0TXdBp3dIl3PGg//xqbFD0yPZIslB96/RY96sOHQ==
X-Received: by 2002:a05:6512:138e:b0:549:4a13:3a82 with SMTP id
 2adb3069b0e04-54f9efcc405mr111145e87.21.1746259875032; 
 Sat, 03 May 2025 01:11:15 -0700 (PDT)
Received: from localhost ([178.178.93.161]) by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-54ea94ee194sm689862e87.113.2025.05.03.01.11.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 03 May 2025 01:11:14 -0700 (PDT)
From: Vladimir Serbinenko <phcoder@gmail.com>
To: grub-devel@gnu.org
Cc: Vladimir Serbinenko <phcoder@gmail.com>
Subject: [PATCH v2 1/9] Fix error when cross-compiling for windows from
 unix-like OS
Date: Sat,  3 May 2025 08:06:49 +0000
Message-ID: <20250503081104.13555-2-phcoder@gmail.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20250503081104.13555-1-phcoder@gmail.com>
References: <20250503081104.13555-1-phcoder@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::12d;
 envelope-from=phcoder@gmail.com; helo=mail-lf1-x12d.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

SW4gdGhpcyBjYXNlIGV4ZWV4dCBkb2Vzbid0IG1hdGNoIHRoZSBleHBlY3RlZCB2YWx1ZSBieSBh
dXRvY29uZgphbmQgc28gdGVzdHMgZmFpbCBhcyBhdXRvY29uZiBsb29rcyBmb3IgY29tcGlsZWQg
YmluYXJpZXMgdW5kZXIKd3JvbmcgbmFtZS4KClNpZ25lZC1vZmYtYnk6IFZsYWRpbWlyIFNlcmJp
bmVua28gPHBoY29kZXJAZ21haWwuY29tPgotLS0KIGNvbmZpZ3VyZS5hYyB8IDEyICsrKysrKysr
KysrKwogMSBmaWxlIGNoYW5nZWQsIDEyIGluc2VydGlvbnMoKykKCmRpZmYgLS1naXQgYS9jb25m
aWd1cmUuYWMgYi9jb25maWd1cmUuYWMKaW5kZXggODNlM2RkZjkwLi5lOWM2YWQ4Y2MgMTAwNjQ0
Ci0tLSBhL2NvbmZpZ3VyZS5hYworKysgYi9jb25maWd1cmUuYWMKQEAgLTU3NSwxMiArNTc1LDIy
IEBAIHRtcF9DRkxBR1M9IiRDRkxBR1MiCiB0bXBfTERGTEFHUz0iJExERkxBR1MiCiB0bXBfQ1BQ
RkxBR1M9IiRDUFBGTEFHUyIKIHRtcF9MSUJTPSIkTElCUyIKK3RtcF9FWEVFWFQ9IiRFWEVFWFQi
Cit0bXBfYWNfZXhlZXh0PSIkYWNfZXhlZXh0IgogQ0M9IiRUQVJHRVRfQ0MiCiBDRkxBR1M9IiRU
QVJHRVRfQ0ZMQUdTIgogQ1BQRkxBR1M9IiRUQVJHRVRfQ1BQRkxBR1MiCiBMREZMQUdTPSIkVEFS
R0VUX0xERkxBR1MiCiBMSUJTPSIiCiAKK2Nhc2UgIiR0YXJnZXRfb3MiIGluCisgIGN5Z3dpbip8
bWluZ3czMip8bWluZ3c2NCopCQlUQVJHRVRfRVhFRVhUPS5leGUgOzsKKyAgKikJCQkJCVRBUkdF
VF9FWEVFWFQ9IDs7Citlc2FjCisKK0VYRUVYVD0iJFRBUkdFVF9FWEVFWFQiCithY19leGVleHQ9
IiRUQVJHRVRfRVhFRVhUIgorCiBpZiB0ZXN0ICJ4JHRhcmdldF9tMzIiID0geDE7IHRoZW4KICAg
IyBGb3JjZSAzMi1iaXQgbW9kZS4KICAgVEFSR0VUX0NGTEFHUz0iJFRBUkdFVF9DRkxBR1MgLW0z
MiIKQEAgLTE2MTgsNiArMTYyOCw4IEBAIENGTEFHUz0iJHRtcF9DRkxBR1MiCiBDUFBGTEFHUz0i
JHRtcF9DUFBGTEFHUyIKIExERkxBR1M9IiR0bXBfTERGTEFHUyIKIExJQlM9IiR0bXBfTElCUyIK
K0VYRUVYVD0iJHRtcF9FWEVFWFQiCithY19leGVleHQ9IiR0bXBfYWNfZXhlZXh0IgogCiAjCiAj
IENoZWNrIGZvciBvcHRpb25zLgotLSAKMi40OS4wCgoKX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZl
bEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2
ZWwK
