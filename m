Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B8C57D1038E
	for <grub-devel@archiver.kernel.org>; Fri, 25 Oct 2024 01:38:48 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t49Hq-0004fu-Ca; Thu, 24 Oct 2024 21:38:46 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1t49Hi-0004aE-QR
 for grub-devel@gnu.org; Thu, 24 Oct 2024 21:38:39 -0400
Received: from mail-io1-xd30.google.com ([2607:f8b0:4864:20::d30])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1t49Hg-00010j-CH
 for grub-devel@gnu.org; Thu, 24 Oct 2024 21:38:38 -0400
Received: by mail-io1-xd30.google.com with SMTP id
 ca18e2360f4ac-83ab694ebe5so61430239f.0
 for <grub-devel@gnu.org>; Thu, 24 Oct 2024 18:38:36 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1729820315; x=1730425115; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=6C+BQKj+n+yY4MTRLtk+N8lXTLf2WEDqlndFc9h/gV0=;
 b=Ca5BuPG28Sp4QWWpNHG7O5bjrE0vb39qJtsBvSWlzTdXGZSFvaOnJwLJ00nua8/HVy
 jLsiVJ1AGjoQY8Yck1vi341yYDe7DUGgq38DGxQS9OvNIPq8JrSeOgN0nN7Vh9Hd+Vb3
 q5JWR65r4LK2ZhD9x3ttenndpkJbxmqTymHYzAaQ5XlUQKXpPAne0cP0MZJ7YdZ18IQ3
 OcqylHiI+65uLKvUSfRK7wqtuMGLUsZK/eXPAD/ixWiT7roOXukSuLcb2ruz6gK7qK6e
 Fwh6ZYeGf7urO6+6ZiVDJY+c5hO90X09vhhBpA4A9dZ/QdwdGueqI5k/XDisJUfHdq/4
 dpVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1729820315; x=1730425115;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=6C+BQKj+n+yY4MTRLtk+N8lXTLf2WEDqlndFc9h/gV0=;
 b=JTb0zQKJGhcY0hKEvSZX1WdfuMkhjcsPrizwPPAU2lugYraiLorPuzRA5McvT0Qs5v
 DjRtfmllcGSo6tSFYRM8HvcEwB/+fOxOE8FD20C9Ul0u8cPJVwOcv7DY+dDz8v+VkVy6
 YXa2oTvTAXjraSqDBDyzRaAOzjoEvVnNngPr4fpsieA+rQpXZ3Gbsm+U9T2a15NzdZ5E
 jj3Jt7HcVCBEz4DbQSZfhLrRPMAQoL/k8PoK/APyeZkTQ6hFlvazkVxq2FI3g5IPeKe5
 Xw+ZJNR7N+Bi8fl7p7L+Sgqn6kcqx4xoYOj4pA/NsvSMGvCQVQ+KzcbMAP4dkmXZpgug
 Zk5g==
X-Gm-Message-State: AOJu0Yw4WeQA0E6NndcNmwQt/Ympr+KmKW8cKvhWYu9Bo2Eg3xKwYE3G
 caGDYgKaa6SG8QLRYMvrtuyBJeY5SJmqG54SS4ijDHwN7qgPRWfVjJKdPOMj
X-Google-Smtp-Source: AGHT+IEISSm51oXLAts9Q0VXyBbHR+vD0JgEcfmXhNUG5Bz/XD53yXBF99r2MOFJbkY241hLKh9OKQ==
X-Received: by 2002:a05:6602:2b01:b0:82d:129f:acb6 with SMTP id
 ca18e2360f4ac-83b041817d3mr544384739f.14.1729820314991; 
 Thu, 24 Oct 2024 18:38:34 -0700 (PDT)
Received: from localhost.localdomain
 (204-144-197-247.cgn.imoncommunications.net. [204.144.197.247])
 by smtp.gmail.com with ESMTPSA id
 8926c6da1cb9f-4dc727b06c2sm23700173.163.2024.10.24.18.38.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Oct 2024 18:38:34 -0700 (PDT)
From: Andrew Hamilton <adhamilt@gmail.com>
To: grub-devel@gnu.org
Cc: Andrew Hamilton <adhamilt@gmail.com>
Subject: [PATCH v3 2/3] docs: Small Fixes for Network, Secure Boot, PXE
Date: Thu, 24 Oct 2024 20:37:53 -0500
Message-Id: <20241025013754.10532-3-adhamilt@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20241025013754.10532-1-adhamilt@gmail.com>
References: <20241025013754.10532-1-adhamilt@gmail.com>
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

Q29ycmVjdCBkb2N1bWVudGF0aW9uIGZvciBzZWN1cmUgYm9vdCB3aXRoIFVFRkkgdG8gcmVtb3Zl
IHN0YXRlbWVudCB0aGF0CmNoYWlubG9hZGVyIGRvZXMgbm90IHdvcmsgd2l0aCBzZWN1cmUgYm9v
dCwgYXMgdGhpcyB3YXMgYWRkZWQgYnkgYQpwcmV2aW91cyBHUlVCIHVwZGF0ZS4KCkZpeGVzOiBo
dHRwczovL3NhdmFubmFoLmdudS5vcmcvYnVncy8/NjIwMDQKClNpZ25lZC1vZmYtYnk6IEFuZHJl
dyBIYW1pbHRvbiA8YWRoYW1pbHRAZ21haWwuY29tPgotLS0KIGRvY3MvZ3J1Yi50ZXhpIHwgMTQg
KysrKysrKy0tLS0tLS0KIDEgZmlsZSBjaGFuZ2VkLCA3IGluc2VydGlvbnMoKyksIDcgZGVsZXRp
b25zKC0pCgpkaWZmIC0tZ2l0IGEvZG9jcy9ncnViLnRleGkgYi9kb2NzL2dydWIudGV4aQppbmRl
eCA2MmRhY2U4MjguLjVkZDRlZDg0ZiAxMDA2NDQKLS0tIGEvZG9jcy9ncnViLnRleGkKKysrIGIv
ZG9jcy9ncnViLnRleGkKQEAgLTg2NzgsMTMgKzg2NzgsMTMgQEAgc2VjdXJlIGJvb3QgY2hhaW4u
CiBAbm9kZSBVRUZJIHNlY3VyZSBib290IGFuZCBzaGltCiBAc2VjdGlvbiBVRUZJIHNlY3VyZSBi
b290IGFuZCBzaGltIHN1cHBvcnQKIAotVGhlIEdSVUIsIGV4Y2VwdCB0aGUgQGNvbW1hbmR7Y2hh
aW5sb2FkZXJ9IGNvbW1hbmQsIHdvcmtzIHdpdGggdGhlIFVFRkkgc2VjdXJlCi1ib290IGFuZCB0
aGUgc2hpbS4gVGhpcyBmdW5jdGlvbmFsaXR5IGlzIHByb3ZpZGVkIGJ5IHRoZSBzaGltX2xvY2sg
dmVyaWZpZXIuIEl0Ci1pcyBidWlsdCBpbnRvIHRoZSBAZmlsZXtjb3JlLmltZ30gYW5kIGlzIHJl
Z2lzdGVyZWQgaWYgdGhlIFVFRkkgc2VjdXJlIGJvb3QgaXMKLWVuYWJsZWQuIFRoZSBAc2FtcHtz
aGltX2xvY2t9IHZhcmlhYmxlIGlzIHNldCB0byBAc2FtcHt5fSB3aGVuIHNoaW1fbG9jayB2ZXJp
ZmllcgotaXMgcmVnaXN0ZXJlZC4gSWYgaXQgaXMgZGVzaXJlZCB0byB1c2UgVUVGSSBzZWN1cmUg
Ym9vdCB3aXRob3V0IHNoaW0sIG9uZSBjYW4KLWRpc2FibGUgc2hpbV9sb2NrIGJ5IGRpc2FibGlu
ZyBzaGltIHZlcmlmaWNhdGlvbiB3aXRoIE1va1NiU3RhdGUgVUVGSSB2YXJpYWJsZQotb3IgYnkg
YnVpbGRpbmcgZ3J1YiBpbWFnZSB3aXRoIEBzYW1wey0tZGlzYWJsZS1zaGltLWxvY2t9IG9wdGlv
bi4KK1RoZSBHUlVCIHdvcmtzIHdpdGggVUVGSSBzZWN1cmUgYm9vdCBhbmQgdGhlIHNoaW0uIFRo
aXMgZnVuY3Rpb25hbGl0eSBpcworcHJvdmlkZWQgYnkgdGhlIHNoaW1fbG9jayB2ZXJpZmllci4g
SXQgaXMgYnVpbHQgaW50byB0aGUgQGZpbGV7Y29yZS5pbWd9IGFuZCBpcworcmVnaXN0ZXJlZCBp
ZiB0aGUgVUVGSSBzZWN1cmUgYm9vdCBpcyBlbmFibGVkLiBUaGUgQHNhbXB7c2hpbV9sb2NrfSB2
YXJpYWJsZSBpcworc2V0IHRvIEBzYW1we3l9IHdoZW4gc2hpbV9sb2NrIHZlcmlmaWVyIGlzIHJl
Z2lzdGVyZWQuIElmIGl0IGlzIGRlc2lyZWQgdG8gdXNlCitVRUZJIHNlY3VyZSBib290IHdpdGhv
dXQgc2hpbSwgb25lIGNhbiBkaXNhYmxlIHNoaW1fbG9jayBieSBkaXNhYmxpbmcgc2hpbQordmVy
aWZpY2F0aW9uIHdpdGggTW9rU2JTdGF0ZSBVRUZJIHZhcmlhYmxlIG9yIGJ5IGJ1aWxkaW5nIGdy
dWIgaW1hZ2Ugd2l0aAorQHNhbXB7LS1kaXNhYmxlLXNoaW0tbG9ja30gb3B0aW9uLgogCiBBbGwg
R1JVQiBtb2R1bGVzIG5vdCBzdG9yZWQgaW4gdGhlIEBmaWxle2NvcmUuaW1nfSwgT1Mga2VybmVs
cywgQUNQSSB0YWJsZXMsCiBEZXZpY2UgVHJlZXMsIGV0Yy4gaGF2ZSB0byBiZSBzaWduZWQsIGUu
ZywgdXNpbmcgUEdQLiBBZGRpdGlvbmFsbHksIHRoZSBjb21tYW5kcwotLSAKMi4zOS41CgoKX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBt
YWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWls
bWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
