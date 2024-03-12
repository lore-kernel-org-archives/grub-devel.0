Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 50309C54E5D
	for <grub-devel@archiver.kernel.org>; Tue, 12 Mar 2024 04:53:53 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rju8q-0005DQ-TE; Tue, 12 Mar 2024 00:53:33 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <yong.huang@smartx.com>)
 id 1rjsSM-00052k-2d
 for grub-devel@gnu.org; Mon, 11 Mar 2024 23:05:35 -0400
Received: from mail-pl1-x62f.google.com ([2607:f8b0:4864:20::62f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <yong.huang@smartx.com>)
 id 1rjsSJ-0006FV-K6
 for grub-devel@gnu.org; Mon, 11 Mar 2024 23:05:33 -0400
Received: by mail-pl1-x62f.google.com with SMTP id
 d9443c01a7336-1dd611d5645so29961805ad.1
 for <grub-devel@gnu.org>; Mon, 11 Mar 2024 20:03:26 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=smartx-com.20230601.gappssmtp.com; s=20230601; t=1710212605; x=1710817405;
 darn=gnu.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=/ZqVmxS2mY46oDyKw2QYEoh7JSEW1Y7KaI2i+IBOb1w=;
 b=nwpa1cgX1RJRWhpNh4QkE2IFlMwCqyRz1FCe8h0aKgJs1Psbyitfl4DoJnWvjwdb/i
 l0PvyH16FK1fpEaWl7PVAphOWxT5ekDeohIBLXGZSUOydTtar0qYX2usICEUMTrMRYgs
 uZHlDYPEOdQGeZJntZfPex/mxoPPEjBxz83rgrODMATyMj8iE+sugNVu3kAuvaBzrXg8
 5lLLjoZ/IsDT+tm/2qRSteruNRtYMq5/4PqQ/T76J8+IHl/LtNBhv0D6I/Bpknringp+
 5R/rDwz4UTfDwj+AUYx+INGqdI9q2Jit3Trb8nGH+nblStrlFu252K98pHZJWaTiWsOL
 p28A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1710212605; x=1710817405;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=/ZqVmxS2mY46oDyKw2QYEoh7JSEW1Y7KaI2i+IBOb1w=;
 b=oH3AdIz7rbXrajTNjbXKGYgjhkiQ7wYBs7soOjvCStsbZKoPXWW6XU3YKIhppeXHr+
 V8ippXq6v0u3ErGJfCtKOkpsJB1WaLHWZI1dfERlalpSlO88cvDwrQ72CyeKeq9SZuiF
 iJb+QvXsYLJ7lTMHyWPiqxu4H+528NyNtvOLCastqzKA39Rc1rKrNlIpsknpt1yloHjQ
 JYbs+EHVPPMQLs8mknCzP498r5kB5weG5GlgIuPjWiMuUE52Wr0Bpbfwe3B2Z6KCeKHm
 aLsEySrWghJzacugHI2u+i/5iy4tM3C6H1WWNYrzWvJdUsRheqPxkQyLlCxLZqCmilvo
 A7hg==
X-Gm-Message-State: AOJu0YyY60ytIShkiP1eqdpi+/mmmsxVYJ3gx2qcYRuORcNOypA4NLaF
 IJ+pOPzwRyd+znIgP9+4XjRfMlZsgje7kK2SDsVCrkmj5TLIEQqyDUriRShODXWRLFk7Qa8iZf2
 bf04BSQ==
X-Google-Smtp-Source: AGHT+IFhL27S/OWsLIbBElCT0c571dnLvYn+RQJxjeawQIJ3migFVyYM1Uy11Mt2k9iy2xHxJu1Rvw==
X-Received: by 2002:a17:902:7595:b0:1db:d826:45a1 with SMTP id
 j21-20020a170902759500b001dbd82645a1mr10110022pll.9.1710212604253; 
 Mon, 11 Mar 2024 20:03:24 -0700 (PDT)
Received: from anolis-dev.zelin.local ([221.122.98.162])
 by smtp.gmail.com with ESMTPSA id
 y15-20020a17090264cf00b001d9b537ad0bsm5550533pli.275.2024.03.11.20.03.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 11 Mar 2024 20:03:23 -0700 (PDT)
From: Hyman Huang <yong.huang@smartx.com>
To: grub-devel@gnu.org
Cc: James Bottomley <jejb@linux.ibm.com>,
	yong.huang@smartx.com
Subject: [PATCH RFC 0/2] use confidential computing provisioned secrets for
 disk decryption
Date: Tue, 12 Mar 2024 11:03:17 +0800
Message-Id: <cover.1710208174.git.yong.huang@smartx.com>
X-Mailer: git-send-email 2.39.3
MIME-Version: 1.0
Received-SPF: none client-ip=2607:f8b0:4864:20::62f;
 envelope-from=yong.huang@smartx.com; helo=mail-pl1-x62f.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_NONE=0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Tue, 12 Mar 2024 00:53:27 -0400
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

VGhpcyBwYXRjaHNldCBhaW1zIHRvIHN1cHBsZW1lbnQgSmFtZXMncyBwcmV2aW91cyB3b3JrLCBw
bGVhc2UgcmVmZXIgdG8KdGhlIGZvbGxvd2luZyBsaW5rIGZvciBkZXRhaWxzOgpodHRwczovL2xp
c3RzLmdudS5vcmcvYXJjaGl2ZS9odG1sL2dydWItZGV2ZWwvMjAyMC0xMi9tc2cwMDI1Ny5odG1s
CgpUaGUgYWx0ZXJhdGlvbnMgbGlzdGVkIGJlbG93IHdlcmUgbWFkZSBpbiBsaWdodCBvZiBlYXJs
aWVyIHJlc2VhcmNoOgoxLiBBcyBHbGVubiBhZHZpc2VkLCByZW1vdmUgdGhlIGZpcnN0IGNvbW1p
dCAoW1BBVENIIHYzIDEvM10gY3J5cHRvZGlzazoKICAgbWFrZSB0aGUgcGFzc3dvcmQgZ2V0dGVy
IGFuZCBhZGRpdGlvbmFsIGFyZ3VtZW50IHRvIHJlY292ZXJfa2V5KSB3aGlsZQogICBtYWludGFp
bmluZyB0aGUgb3JpZ2luYWwgcmVjb3ZlciBrZXkgZnVuY3Rpb24gZGVjbGFyYXRpb24uCgoyLiBU
byBkZWNyeXB0IHRoZSBkaXNrLCB1c2UgdGhlIHBhc3N3b3JkIHRoYXQgd2FzIHJldHJpZXZlZCBm
cm9tIHRoZSBFRkkKICAgc2VjcmV0IGFyZWEgYW5kIHN0b3JlIGl0IGluIHRoZSBrZXlfZGF0YSBm
aWVsZCBvZiB0aGUKICAgZ3J1Yl9jcnlwdG9tb3VudF9hcmdzX3QuIFRoZW4sIHBhc3MgdGhlIHBh
c3N3b3JkIHRvIHRoZQogICBncnViX2NyeXB0b2Rpc2tfc2Nhbl9kZXZpY2UgZnVuY3Rpb24uCgoz
LiBNb2RpZnkgdGhlIHB1dCBtZXRob2QncyBmdW5jdGlvbiBkZWZpbml0aW9uIGluIHN0cnVjdAog
ICBncnViX3NlY3JldF9lbnRyeSwgYW5kIHVzZSBncnViX2Vycm5vIHRvIGxvZyBtZXRob2QgZXJy
b3JzLgoKV2UgdXBsb2FkZWQgdGhpcyBzZXJpZXMgd2l0aCB0aGUgaW50ZW50aW9uIG9mIHJlY2Vp
dmluZyBmZWVkYmFjaywgYXMKdGhlIHRpdGxlIHN1Z2dlc3RzLiBBbnkgc3VnZ2VzdGlvbnMgYW5k
IGZlZWRiYWNrIHJlZ2FyZGluZyB0aGlzIHBhdGNoc2V0CmFyZSB3ZWxjb20uIAoKVGhhbmtzLAoK
WW9uZwoKSHltYW4gSHVhbmcgKDIpOgogIGNyeXB0b2Rpc2s6IGFkZCBPUyBwcm92aWRlZCBzZWNy
ZXQgc3VwcG9ydAogIGVmaTogQWRkIEFQSSBmb3IgcmV0cmlldmluZyB0aGUgRUZJIHNlY3JldCBm
b3IgY3J5cHRvZGlzawoKIGdydWItY29yZS9NYWtlZmlsZS5jb3JlLmRlZiAgICB8ICAgOCArKysK
IGdydWItY29yZS9kaXNrL2NyeXB0b2Rpc2suYyAgICB8ICA0OSArKysrKysrKysrKystCiBncnVi
LWNvcmUvZGlzay9lZmkvZWZpc2VjcmV0LmMgfCAxMjMgKysrKysrKysrKysrKysrKysrKysrKysr
KysrKysrKysrCiBpbmNsdWRlL2dydWIvY3J5cHRvZGlzay5oICAgICAgfCAgMTQgKysrKwogaW5j
bHVkZS9ncnViL2VmaS9hcGkuaCAgICAgICAgIHwgIDE1ICsrKysKIDUgZmlsZXMgY2hhbmdlZCwg
MjA2IGluc2VydGlvbnMoKyksIDMgZGVsZXRpb25zKC0pCiBjcmVhdGUgbW9kZSAxMDA2NDQgZ3J1
Yi1jb3JlL2Rpc2svZWZpL2VmaXNlY3JldC5jCgotLSAKMi4zOS4zCgoKX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QK
R3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZv
L2dydWItZGV2ZWwK
