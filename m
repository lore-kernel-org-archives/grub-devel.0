Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 1D355C5B549
	for <grub-devel@archiver.kernel.org>; Sun,  1 Jun 2025 15:52:57 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uLkzK-0007z0-MW; Sun, 01 Jun 2025 11:52:42 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1uLkzI-0007yW-Pw
 for grub-devel@gnu.org; Sun, 01 Jun 2025 11:52:40 -0400
Received: from mail-io1-xd32.google.com ([2607:f8b0:4864:20::d32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1uLkzH-00072I-BV
 for grub-devel@gnu.org; Sun, 01 Jun 2025 11:52:40 -0400
Received: by mail-io1-xd32.google.com with SMTP id
 ca18e2360f4ac-86cdb330b48so329775739f.0
 for <grub-devel@gnu.org>; Sun, 01 Jun 2025 08:52:38 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1748793157; x=1749397957; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=9FdSxnq/2e8YHSCldSKxk1qxYaTAt7IgNzQykfwFc20=;
 b=jh7/NmeKcCUbySsgDz9cajsz/ConkZjGy0gFcVx6+zxGgfWQNTiYZnlbz6/E2QR7VC
 bjTb/G9i5wdaV6Ptbd1WEcoETzOU3QhyibnRh5hA6/VbFUt7ffuVloqu31GtxV7+geM0
 PvT21Ty15ItAa6p1qp7RavyIaVrcGjkGbuMHKq7QVU8yzFK5iF97zoJZN4Qo5COiKr1+
 gu2ZlrVdfPzX1O8fjrESpc/hOueMF94nx1x5MEh971eb6Z6JZfcwZ/e2LjLkw9RKfI93
 WU/IomshQ/oTGyAxbF1Wc/BZ08HvTEjLxDyRvLEktP46zkjrHIJSQ+1LYqVGhc+NZBGH
 LTwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1748793157; x=1749397957;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=9FdSxnq/2e8YHSCldSKxk1qxYaTAt7IgNzQykfwFc20=;
 b=wHWqxg+2QoJ0Sukj8u67A5BRTO14C8mUvF77GuNdUcgEQtlkMB57xMJ8hAzsfJ9AhI
 wuDzcdtYZwA5hFdXfnL4sMCC3CZvF9z4v1teZXhJQIozqOc2Fwk5YgYNPmhgCeGn37N8
 q+7D108REcHTJJL9EnvR2zEPnYFOsxlguKxLbaN6BYKPVBxl5R/Wnw8/YpdhYJpu5nhN
 rTas98Rr3ANN0E0inDEa1JXIDPXESvmXMKEFxQuB5x2SccryvZvH8Fnm49En0YMdYCT3
 dxGvAbpq8JvaOSmSiWbjD3i06Q4qvK4phORjo6UzVe3tpjvVGOHPfr8trdosVvyFlOaT
 2DgA==
X-Gm-Message-State: AOJu0YwLtnchhQoBu7z1El9w7w1aHymGU44v0DEEkfmSOX1LPCsBa7bM
 IlgC8Wmm+RedQ+LxN5qADVqQ+1q1sZ5WKj1GpZBGyn9QkCJ4sgXhAbU91X9dOLGZ
X-Gm-Gg: ASbGncs1r0Ei9yAFeb6AAsXajBmbMLZ9o+lK+3AU1JMefCT1e3kc0SF/gDOHvNU4KbC
 0J46lYVg9DScRG+us3g8Iekaf+nM+lekJNHXEe4gQJ/XyH1p/xY4kGNoZn7FbJaHpiXln4RxrB/
 /G30WuoIxfjS9lT1sP3V+hzzg3tiof8SoFr9SwluL4nIq5OyTmpEoZBRRReC+vfvMIWooXj7M/j
 Y39KtjQdmTxCBxn/d6GxlAufwdcW7DUd1i36sECQ/NqFClsFlv6jyD6FWxJkcPSqzIUsD0EkmDD
 nSjVQunqCUONpfWo04fOQmBpF40CNQQmPDh9Eem1lddP+q4bBVT91u6ISSf6DvqvPN1oLZN+nUL
 sGiG1zE17EENtORvnnlEK+Id6zY1OTSs4woGQqGINOwEciFJY8f4=
X-Google-Smtp-Source: AGHT+IHeVGuzgRKTYHFgylQsfTh6DSkzqDDrl6y2mmjVn6RjOixBUwzxBBLC8IHxbedVLo6r2UsHLg==
X-Received: by 2002:a05:6e02:1686:b0:3dc:8a5f:7cbe with SMTP id
 e9e14a558f8ab-3dd99b16f7amr107423305ab.0.1748793157571; 
 Sun, 01 Jun 2025 08:52:37 -0700 (PDT)
Received: from localhost.localdomain
 (204-144-197-247.cgn.imoncommunications.net. [204.144.197.247])
 by smtp.gmail.com with ESMTPSA id
 8926c6da1cb9f-4fdd7e3c068sm1374913173.59.2025.06.01.08.52.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 01 Jun 2025 08:52:36 -0700 (PDT)
From: Andrew Hamilton <adhamilt@gmail.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com,
	Andrew Hamilton <adhamilt@gmail.com>
Subject: [PATCH 0/1] One More NTFS Fuzzing Fix
Date: Sun,  1 Jun 2025 10:52:21 -0500
Message-Id: <20250601155222.21934-1-adhamilt@gmail.com>
X-Mailer: git-send-email 2.39.5
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::d32;
 envelope-from=adhamilt@gmail.com; helo=mail-io1-xd32.google.com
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

SSB0b29rIG9uZSBsYXN0IHBhc3MgYXQgbXkgYXR0ZW1wdHMgYXQgYWQtaG9jIGZ1enppbmcgb2Yg
TlRGUwp3aXRoIHRoZSBnb2FsIG9mIGltcHJvdmluZyBjb3ZlcmFnZSBhbmQgbGV0dGluZyB0aGUg
ZnV6emVyIHJ1bgpmb3IgYSB3aGlsZS4gQWZ0ZXIgcmVidWlsZGluZyBhZmwrKyB0byBhbGxvdyBs
YXJnZXIgZmlsZSBpbnB1dHMKdGhhdCBhcmUgbW9yZSByZXByZXNlbnRhdGl2ZSBvZiByZWFsIE5U
RlMgZmlsZSBzeXN0ZW1zLCBpdCB3YXMKdW5jb3ZlcmVkIHRoYXQgbXkgbGFzdCBmaXggdG8gYWRk
cmVzcyBOVEZTIHRlc3QgcmVncmVzc2lvbnMKbGVmdCBhIHBvc3NpYmxlIGFjY2VzcyB2aW9sYXRp
b24gaW4gZmluZF9hdHRyLgoKVGhpcyBmaXhlcyB0aGUgbGFzdCByZW1haW5pbmcgZnV6emluZyBp
c3N1ZSB1bmNvdmVyZWQuCgpDb25maXJtZWQgdGhhdCBOVEZTIHRlc3QgY2FzZXMgc3RpbGwgcGFz
cy4KCkFuZHJldyBIYW1pbHRvbiAoMSk6CiAgZnMvbnRmcy5jOiBDb3JyZWN0IHBvc3NpYmxlIGFj
Y2VzcyB2aW9sYXRpb24gb24gbmV4dF9hdHRyaWJ1dGUKCiBncnViLWNvcmUvZnMvbnRmcy5jIHwg
NyArKysrKystCiAxIGZpbGUgY2hhbmdlZCwgNiBpbnNlcnRpb25zKCspLCAxIGRlbGV0aW9uKC0p
CgotLSAKMi4zOS41CgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8v
bGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
