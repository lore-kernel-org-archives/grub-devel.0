Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 6CE3FC3ABC9
	for <grub-devel@archiver.kernel.org>; Sat, 17 May 2025 01:27:41 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uG6KK-0004GE-TD; Fri, 16 May 2025 21:27:00 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1uG6KJ-0004Em-4e
 for grub-devel@gnu.org; Fri, 16 May 2025 21:26:59 -0400
Received: from mail-io1-xd30.google.com ([2607:f8b0:4864:20::d30])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1uG6KH-0000Ti-L5
 for grub-devel@gnu.org; Fri, 16 May 2025 21:26:58 -0400
Received: by mail-io1-xd30.google.com with SMTP id
 ca18e2360f4ac-85e1b1f08a5so77157739f.2
 for <grub-devel@gnu.org>; Fri, 16 May 2025 18:26:56 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1747445215; x=1748050015; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=ciWsrIZLXwnI5WXcg+VpHlWlTCtHosx3Mlpe+JIJIM4=;
 b=CjlaN/oPU7u1PtbziK4LL2VD/PDu/kvvALbNFfTRX6GwPbIPXa3nBybabGuTfRoyBP
 65DdrxGGI4cTYVEKWPPwwTZyva9V/mqN7bwWhdehpUHybXa2zwEO5sAtKlQQSXnWdLT9
 HfE8nW0Y9fdfNQz6Ldl7izskGkHyTvpO+TXvu3yqIkHZCnhh775fVkHyN8S+1EMbA82m
 iUNjA5xzgBIy2bBB7fkG5yr4EFxgmQMPcmgy+T87kPGf4cisAcRIVbffX2sx5TksvJeF
 rYA1+w+hCczbQIaOzrUxo8EBlITaTzv/aCNjiDVBZZOed/kiRdmyC8uahHq7ZBbcTgLE
 pMDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1747445215; x=1748050015;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=ciWsrIZLXwnI5WXcg+VpHlWlTCtHosx3Mlpe+JIJIM4=;
 b=BzL0KHnH9lmFauvDxs/lEWUbX/smYC/FWsNHxept7H5vlHb7+qczkeW+ywNP7pZMJg
 OvHhhmJ5T1TfSPZSGdxl6hI0KAqLw5AVoHKBz3Zkfy2ODp4XpUqb1vdr8a/XukClHM7j
 1lJ4RdpsCFhUgp/EwP+oEJ6cKBXMSLhx2nmOCFQ6KS6DAft+5Hk175OeGuAu2KLuldYw
 0qfeBDIIhAFDm5gRxzQui8yF01BTIdYIQWoniyHps0dXYcsH5qZUpErtRe53FxCiwbQo
 7J+75IOL6ltx19qUoPh/Xfn5IJg+DE12avZG+phOgeoYyr+5ugquTiRbUDr3pAMFoSyv
 MpSA==
X-Gm-Message-State: AOJu0Yz5pa0pjL/sdCt7AncP9JpyUGBcLZblMi3drl+u9mXQUJebyCjk
 Xv1EEDCXxkZKNxl3gfSd9Cc+B4N3O4MOQvhhWmjfCt5VsGGpH+A0th0t2Egz4S2Q
X-Gm-Gg: ASbGncsxRxx9pDaT/J5uHclOwS12YdxFXHh87cHsJO9YqURbGHAZdKz3oBYajoHi4hn
 ahUg9Tmy3L3iANmWfXbTn0ZCpa7thjXsnw5uYEIxs31Eekk4E5WA9aYToiJm3FSCh9DmxEplVZH
 c1BSe+3O94q1l0PSMoN0axZIME6bt0FHUPsb1Kn4nGqBxmVQ5fLnRqRIv4HiqFs8qkmnMyE+gSb
 FaePPLXFMQ+wORzcYSu5X/zCUcac+tg1qn189KLXn8nqoGNgCps4MBhdqy7Q+SjX3Jw1i2/WRg9
 /2VOp82+VwWHeBOxlT3AzogAd4KjlshnLEprd5U2UyUFFvwltpK4m45EfYGwSYxKgpV67RO/JTS
 8aW85PcHJOOOYASxZDxSPSCVDBVSdacYoTdmE4Us6/i/IBSrgT2o=
X-Google-Smtp-Source: AGHT+IH3QroFnG43kUeUksP09UHy9C5eGSCYrSEn0VcwDZ43ONt1RFxTuq6Ug2nUuL6HlGxjp1hdcQ==
X-Received: by 2002:a05:6e02:1fc9:b0:3db:836f:d999 with SMTP id
 e9e14a558f8ab-3db843134ebmr59068745ab.10.1747445214836; 
 Fri, 16 May 2025 18:26:54 -0700 (PDT)
Received: from localhost.localdomain
 (204-144-197-247.cgn.imoncommunications.net. [204.144.197.247])
 by smtp.gmail.com with ESMTPSA id
 8926c6da1cb9f-4fbcc3b1c78sm691951173.57.2025.05.16.18.26.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 16 May 2025 18:26:53 -0700 (PDT)
From: Andrew Hamilton <adhamilt@gmail.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, phcoder@gmail.com, development@efficientek.com,
 Andrew Hamilton <adhamilt@gmail.com>
Subject: [PATCH 0/3] fs: Test failure fixes and fuzzer fixes
Date: Fri, 16 May 2025 20:26:43 -0500
Message-Id: <20250517012646.73523-1-adhamilt@gmail.com>
X-Mailer: git-send-email 2.39.5
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::d30;
 envelope-from=adhamilt@gmail.com; helo=mail-io1-xd30.google.com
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

Q29ycmVjdCBzb21lIE5URlMgdGVzdCBmYWlsdXJlcyBpbnRyb2R1Y2VkIGJ5IHByZXZpb3VzIGZp
eGVzIGZvciBDVkVzLiAKV2l0aCB0aGVzZSBjaGFuZ2VzLCB0aGUgTlRGUyB0ZXN0cyBydW4gc3Vj
Y2Vzc2Z1bGx5LgoKQWxzbyBjb3JyZWN0IHNvbWUgZnV6emVyIGlkZW50aWZpZWQgY3Jhc2hlcyBh
bmQgaGFuZ3MgKGluIE5URlMgYW5kIG9uZQp0aGF0IG1heSBpbiB0aGVvcnkgaW1wYWN0IEhGUyB0
b28pLgoKU2lnbmVkLW9mZi1ieTogQW5kcmV3IEhhbWlsdG9uIDxhZGhhbWlsdEBnbWFpbC5jb20+
CgpBbmRyZXcgSGFtaWx0b24gKDMpOgogIGZzL250ZnM6IENvcnJlY3Qgc29tZSBOVEZTIHJlZ3Jl
c3Npb25zCiAgZnMvZnNoZWxwOiBBdm9pZCBwb3NzaWJsZSBOVUxMIHBvaW50ZXIgZGVmZXJlbmNl
CiAgZnMvbnRmczogQ29ycmVjdCBwb3NzaWJsZSBhY2Nlc3MgdmlvbGF0aW9ucyBhbmQgaGFuZ3MK
CiBncnViLWNvcmUvZnMvZnNoZWxwLmMgfCAgIDUgKy0KIGdydWItY29yZS9mcy9udGZzLmMgICB8
IDE0NyArKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrLS0tLS0tLS0KIDIgZmlsZXMg
Y2hhbmdlZCwgMTIzIGluc2VydGlvbnMoKyksIDI5IGRlbGV0aW9ucygtKQoKLS0gCjIuMzkuNQoK
Cl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2
ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcv
bWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
