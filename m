Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 4BD51CAC5BB
	for <grub-devel@archiver.kernel.org>; Sun, 28 Sep 2025 14:31:26 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v2sQ8-00041N-PT; Sun, 28 Sep 2025 10:30:36 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1v2sQ4-0003an-4D
 for grub-devel@gnu.org; Sun, 28 Sep 2025 10:30:32 -0400
Received: from mail-il1-x136.google.com ([2607:f8b0:4864:20::136])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1v2sPr-00088h-K0
 for grub-devel@gnu.org; Sun, 28 Sep 2025 10:30:29 -0400
Received: by mail-il1-x136.google.com with SMTP id
 e9e14a558f8ab-4258bd8c19bso32940195ab.2
 for <grub-devel@gnu.org>; Sun, 28 Sep 2025 07:30:13 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1759069810; x=1759674610; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=VyV0WNMkH33FvEwBwBLHzpdzs1jMSOGj+qn4tznaA1o=;
 b=hFGYT3qxHm9j4OZRth4B3S9XRTpJogTzjdPAlwYBNR+G89SDopFaq2bIVUcHcQpRyi
 sucx55TLcojVhnf1uz0d8Ul7FLb0LdSs/dIdmkWSXmUa5NJvbTXZLlUdBMAPXiLkGYMH
 e889am6pRletfBasXVEicZgQdwzKu+sHp6BoU562LrYoLRcWApl5gxTHfW3JyVVWakQF
 MktcEEu2zLir0qJBQjzku0kBXfOUSe/ybi5k9tiJOGPxK76o8PB1gLvY0NcR05dGczky
 8RcHsfc7PguEzSZih4ZVTytEHrX0oSNbCwRF7QhtZIVDup+m9ssYCeenIle3Bn05stCZ
 Kmcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1759069810; x=1759674610;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=VyV0WNMkH33FvEwBwBLHzpdzs1jMSOGj+qn4tznaA1o=;
 b=HZ2b3NBRPWACDMdbgIRzVNYVMfN0BUXIjWCNHScGIdidGGugW5v4K4N/WmVtSDI/ez
 eA94U6eytCGBn4yGRJHKHgapOGIER+xQDMejq5YgRr9PGVfOleJS2rik9Zg1p32Q1DfT
 MVl2wKmSUG/tgo3oBk16IsIcjGGG+DRAxW3gn1iKy6T2S9DfcTvrk0y3zjuyUEjSiXHe
 fmrDQjSLmYvdnWNgt4fONPlryxH4OcFt4PZpJ75UoBBJkK8eiYMGkfqfUTwqUaJ/sMFh
 Z9LsyvIgzfrEcNYD3a8gq6iNdabFUk9uK7/1NS+Qjazt3Q+vH0PBo/tGDIBD0D10bmvM
 Dynw==
X-Gm-Message-State: AOJu0Yw6joTj73TlkwiP9ZDUNOsRfJAOoetJWKWnehNg1SovYAhqKhyU
 1FiSOS0OPuQgJbYSFRUF9V7ZU0VTdPDcN8FdJvkvC8FhVN0RoTQkJ2sTZ13pe+1h
X-Gm-Gg: ASbGncvcdkY4nWiiQqZg0L9UXEimWWgh6/ctEpESC+O0T+hq17popL5QK7i5a22CvTj
 VMKHaTVpSOdGa+zHfYdbS9pQtAOfEasw1Bsof7ZcZ/Xt9v9Cd/ACiF79hcBfe0L+7MCZinYXk0J
 um6vhKU/Bx8BysLOZQAYVh8gINDINXl1OZ0QgcV3oN2zB1BeNcvD6kRaf+t+eo4aBNdXBPk0Xjy
 FneeT31jjT5aQ6094KkhcoI6ymk5gMQS/OoWNOQteDzeli7Im23H4vqpkLhnn7iw5YW0364x+Df
 gxQtqDRwyZCQrKw+H9wQva48FIpcaZ1hEtM0wD1XlGqM0Y//fMFfple8Gp8WE/2vzfQw/2Lvsug
 JQHzjSBARlMhTXyrSoSkEIB5P9VYr6OaCrPCpj9IQV2KjjJFdLm9f1Co3MzswZ/JdMi4y1HNdeR
 rK5mFa/6PWNiz2JQ==
X-Google-Smtp-Source: AGHT+IEvrOiI/VQnHGbXG5Sh8AJL3ZMwdc6bJb26mX1QJ0EBFhBlD5kuGDQ9LL2LcGSQx8qOt6g93A==
X-Received: by 2002:a05:6e02:184c:b0:424:7de2:61ca with SMTP id
 e9e14a558f8ab-4259562e40fmr180278745ab.20.1759069810261; 
 Sun, 28 Sep 2025 07:30:10 -0700 (PDT)
Received: from aldkeid3.home.local (204-144-198-4.cgn.imoncommunications.net.
 [204.144.198.4]) by smtp.gmail.com with ESMTPSA id
 8926c6da1cb9f-56a6b15044dsm3880897173.83.2025.09.28.07.30.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 28 Sep 2025 07:30:09 -0700 (PDT)
From: Andrew Hamilton <adhamilt@gmail.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, safinaskar@zohomail.com, benh@debian.org,
 bluca@debian.org, kibi@debian.org, Andrew Hamilton <adhamilt@gmail.com>
Subject: [PATCH 0/1] Correct Video Corruption for EFI Plus Bochs
Date: Sun, 28 Sep 2025 09:29:48 -0500
Message-ID: <20250928142949.142548-1-adhamilt@gmail.com>
X-Mailer: git-send-email 2.47.3
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::136;
 envelope-from=adhamilt@gmail.com; helo=mail-il1-x136.google.com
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

RGlzYWJsZSBidWlsZGluZyB2aWRlb19ib2NocyBmb3IgRUZJIHg4NiBwbGF0Zm9ybXMuIEZvciBF
RkkgcGxhdGZvcm1zCmVmaV9nb3Agb3IgZWZpX3VnYSBzaG91bGQgcHJvdmlkZSB0aGUgdmlkZW8g
c3VwcG9ydC4gQ3VycmVudGx5LAppbiBFRkkgcGxhdGZvcm1zIHRoZXJlIGlzIGEgcmlzayB0aGF0
IGJvdGggdGhlIGJvY2hzIGRldmljZXMgaXMKcHJlc2VudCBhbmQgdGhlIEVGSSB2aWRlbyBpbnRl
cmZhY2UgLSB3aGljaCBjYW4gY2F1c2UgdW5leHBlY3RlZAp2aWRlbyBjb3JydXB0aW9uIHdoZW4g
YSBtaXggb2YgdGhlIHR3byBpbnRlcmZhY2VzIGFyZSB1c2VkLiBUaGlzCmNhbiBoYXBwZW4gd2hl
biBhbGxfdmlkZW8gaXMgbG9hZGVkIGZvciBzaW1wbGljaXR5IGluIGEgR1JVQiBjb25maWcuCgpU
aGVyZSBpcyBzb21lIGFkZGl0aW9uYWwgYW5hbHlzaXMgZnJvbSB0aGUgUWVtdSB0ZWFtIGluIHRo
aXMgdGhyZWFkOgpodHRwczovL2dpdGxhYi5jb20vcWVtdS1wcm9qZWN0L3FlbXUvLS9pc3N1ZXMv
MjU2MgoKVGhpcyBpcyBhbiBpc3N1ZSBvbiBzb21lIG1ham9yIGRpc3Ryb3Mgc3VjaCBhcyBEZWJp
YW4gb24gRUZJCndoZW4gcnVubmluZyB1bmRlciBRZW11IGFuZCBwb3RlbnRpYWxseSBvdGhlciBz
Y2VuYXJpb3MuCgpUaGVyZSBpcyBzb21lIGRpc2N1c3Npb24gb24gdGhlIERlYmlhbiBzaWRlIGlu
IHRoaXMgdGhyZWFkOgpodHRwczovL3NhbHNhLmRlYmlhbi5vcmcva2VybmVsLXRlYW0vbGludXgv
LS9tZXJnZV9yZXF1ZXN0cy8xNDUzCgpUaGlzIHJlbGF0ZXMgdG8gdGhpcyBkaXNjdXNzaW9uIGZy
b20gZ3J1Yi1kZXZlbCBhbHNvOgpodHRwczovL2xpc3RzLmdudS5vcmcvYXJjaGl2ZS9odG1sL2dy
dWItZGV2ZWwvMjAyNS0wOS9tc2cwMDI0NC5odG1sCgpGaXhlczogaHR0cHM6Ly9zYXZhbm5haC5n
bnUub3JnL2J1Z3MvaW5kZXgucGhwPzY2MjAwCgpBbmRyZXcgSGFtaWx0b24gKDEpOgogIGJ1aWxk
OiBEaXNhYmxlIGJ1aWxkaW5nIHZpZGVvX2JvY2hzIGZvciBFRkkgeDg2IHBsYXRmb3JtcwoKIGdy
dWItY29yZS9NYWtlZmlsZS5jb3JlLmRlZiB8IDYgKysrKystCiAxIGZpbGUgY2hhbmdlZCwgNSBp
bnNlcnRpb25zKCspLCAxIGRlbGV0aW9uKC0pCgotLSAKMi40Ny4zCgoKX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QK
R3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZv
L2dydWItZGV2ZWwK
