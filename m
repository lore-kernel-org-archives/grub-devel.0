Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id EE362CA0EFA
	for <grub-devel@archiver.kernel.org>; Sat, 23 Aug 2025 23:10:04 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1upxMd-0001d2-Qw; Sat, 23 Aug 2025 19:09:35 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1upxMa-0001aB-MR
 for grub-devel@gnu.org; Sat, 23 Aug 2025 19:09:32 -0400
Received: from mail-il1-x12a.google.com ([2607:f8b0:4864:20::12a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1upxMZ-0000Ko-7g
 for grub-devel@gnu.org; Sat, 23 Aug 2025 19:09:32 -0400
Received: by mail-il1-x12a.google.com with SMTP id
 e9e14a558f8ab-3ea8b3a6454so5777815ab.1
 for <grub-devel@gnu.org>; Sat, 23 Aug 2025 16:09:30 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1755990569; x=1756595369; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=j4sxX3nXBZriBXhZYYV9kH/GuGat1mmRt8zXEpNsDAo=;
 b=BNp7K11O+VtPeqqx73ANos/aFN0/DkOdXZLGXOJu2CFYOYnd0NwZsJXZKyoqJpwxyL
 Ng0d/Gv41zsk7mVg5xkjv3DjF/YfyPnkj0QmZtyxy2Q8PUYmrXz1yW9K61mblKjcDygu
 9bmGs1o79qnaNKUxx75HsZTtiHlgfjowYMiCksBFl7U6TnG0mDdLOJ8s7kdSjCiF3xcL
 uHIzW6XLRB6YD9R5lliDOeIl08IJD1LXEyP1a40IDpKMOy2LfBuGmC336I2FH3fma81S
 Wt38ZgF/t2WAZzBsgAXxAP/s1ycnFph7nJC3axnWZQj2zs6sGogMM+asNuLwxHf2BRgr
 xZKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1755990569; x=1756595369;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=j4sxX3nXBZriBXhZYYV9kH/GuGat1mmRt8zXEpNsDAo=;
 b=ZaUBNUAx9451XsSOKtPwtJ1MNV+qG2k0lisVHr901ZbLqEtiJEywdi/WNQ613FxUbB
 oFWmLv1oRJkRT9lP1WxC+KaIvWIuAN5Kxr214DnFhLpJ8EJv6sPI//wYm4lkjGUBV3bV
 CWb69AdCiAUQYtHCSByS7WF4bdgEXOfe5pAmyLXhzsXLFWcDEwr5raCKk9vnfNSgOrvq
 Ygbh7HnuLOpZzkpxKCtpRmbThOAa0NxWEH22bRaUiYKOEenl/HfraE5UGUQnki84RxO2
 sP47PBCJU4TX+Xr7nbq2IfblFMyO60H+SLujZ6pl9D8Su6IWuXj3Ws4HtOmC+PpNqvgs
 OuHQ==
X-Gm-Message-State: AOJu0YxL8otAHUR/Gztx+6EKmwhqhVogeCMwxnWrlgQrGW3Y2XKK0T26
 rT4MDXNQCQMYLfO612o6ilrEsI3uMWp29UdAynQKdc6E4bvjy4oCdgkE4+mxkACA
X-Gm-Gg: ASbGncv1I85UejOQUug4rSE00qVHMtfguryz/uw+6WKin+S+fs9+AbiP+9Ox6KzLMNe
 B2DEoWVrWXepXgc4sfuK12NOzFyXdjWCmbCjLZu6K+TN6o+Xcn8gqIz2e6gBV+Exy+QURRI2sd+
 jlmtIOdvudSYaujYVwiDg9kPXipCNee56QYg96n18IoQEtptY4QQQk1dELQqSWr6Z9xsuWxMmhb
 HlhTuCasj40LhJROpn7QIjDLv/0EY/+wamVajlXy2L7zfMqbwx4X9lqnN2DvC4+0qlqHOvAoXcz
 EuEECQldI1RCh8i1pQeaer6qKnEsdFgrtcbzn6czPsmEVcE3YbOnKVCAJqvZ7mmNCsuMXTeiaxd
 WsqSAJOBbLfpRGrpUwP2Df9x2MXkREYO4X5XbtnLYXq0LCjhwnn9v4IgcsWJ7N8qgnoXJK5OJCH
 QniE7C/okqSTxzcyvlKXre5GqrXw==
X-Google-Smtp-Source: AGHT+IF3LVMUYsROm4leGt2WX163H8wfttLRlu/uWxlbqZlkqIIhc7Y6x1MtxcpKeXTLNp40g1jexg==
X-Received: by 2002:a05:6e02:184c:b0:3eb:b030:e6df with SMTP id
 e9e14a558f8ab-3ebb030e757mr17802435ab.1.1755990569411; 
 Sat, 23 Aug 2025 16:09:29 -0700 (PDT)
Received: from e039302dk.home.local (204-144-198-4.cgn.imoncommunications.net.
 [204.144.198.4]) by smtp.gmail.com with ESMTPSA id
 e9e14a558f8ab-3ea4ea35fe0sm23790945ab.37.2025.08.23.16.09.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 23 Aug 2025 16:09:28 -0700 (PDT)
From: Andrew Hamilton <adhamilt@gmail.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com,
	Andrew Hamilton <adhamilt@gmail.com>
Subject: [PATCH 2/2] BUGS: Update to Point to Bug Tracking System
Date: Sat, 23 Aug 2025 18:09:18 -0500
Message-ID: <20250823230918.157344-3-adhamilt@gmail.com>
X-Mailer: git-send-email 2.47.2
In-Reply-To: <20250823230918.157344-1-adhamilt@gmail.com>
References: <20250823230918.157344-1-adhamilt@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::12a;
 envelope-from=adhamilt@gmail.com; helo=mail-il1-x12a.google.com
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

VXBkYXRlIHRoZSBCVUdTIGZpbGUgdG8ganVzdCBwb2ludCB0byB0aGUgR1JVQgpidWcgdHJhY2tp
bmcgc3lzdGVtLgoKU2lnbmVkLW9mZi1ieTogQW5kcmV3IEhhbWlsdG9uIDxhZGhhbWlsdEBnbWFp
bC5jb20+Ci0tLQogQlVHUyB8IDggKystLS0tLS0KIDEgZmlsZSBjaGFuZ2VkLCAyIGluc2VydGlv
bnMoKyksIDYgZGVsZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEvQlVHUyBiL0JVR1MKaW5kZXggNDZm
YWE2NDUyLi40NjljOWFiMjYgMTAwNjQ0Ci0tLSBhL0JVR1MKKysrIGIvQlVHUwpAQCAtMSw3ICsx
LDMgQEAKLUdSVUIgdGVhbSBpcyBhd2FyZSBvZiBmb2xsb3dpbmcgcHJvYmxlbXM6Ci0gIC0gQ3Vy
cmVudGx5IHNlYXJjaCBhbmQgYXNzZW1ibGluZyBtdWx0aWRldmljZSBhYnN0cmFjdGlvbnMgc2Nh
bnMKLSAgICBhbGwgdGhlIGRldmljZXMgd2hpY2ggY2FuIGJlIHNsb3cuCi0gIC0gQ2FjaGUgaXNu
J3QgdXNlZCBjb3JyZWN0bHkgZm9yIHZpZGVvIHdoaWNoIHJlc3VsdHMgaW4gc2xvd25lc3MuCitP
cGVuIGJ1Z3MgYW5kIGlzc3VlcyBhcmUgY2FwdHVyZWQgaW4gdGhlIEdSVUIgYnVnIHRyYWNraW5n
IHN5c3RlbToKK2h0dHBzOi8vc2F2YW5uYWguZ251Lm9yZy9idWdzLz9ncm91cD1ncnViCiAKLVdo
aWxlIHRoZXNlIGFyZSBidWdzIHRoZWlyIHNvbHV0aW9uIGhhcyBhIHBvdGVudGlhbCBvZiBicmVh
a2luZyBtb3JlIGFuZCBtb3JlCi1zZXJpb3VzbHkuIFNvIGl0IHdhcyBkZWNpZGVkIGZvciAxLjk5
IHRoYXQgdGhleSBhcmVuJ3QgZml4ZWQuCi0tIAoyLjQ3LjIKCgpfX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnVi
LWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1
Yi1kZXZlbAo=
