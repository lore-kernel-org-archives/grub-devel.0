Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id ABC36D44149
	for <grub-devel@archiver.kernel.org>; Fri, 12 Dec 2025 09:02:32 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vTz1d-00036w-KF; Fri, 12 Dec 2025 04:01:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <radoslav.kolev@suse.com>)
 id 1vTz1W-00034Q-RM
 for grub-devel@gnu.org; Fri, 12 Dec 2025 04:01:14 -0500
Received: from mail-ej1-x633.google.com ([2a00:1450:4864:20::633])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <radoslav.kolev@suse.com>)
 id 1vTz1S-0003ho-R7
 for grub-devel@gnu.org; Fri, 12 Dec 2025 04:01:13 -0500
Received: by mail-ej1-x633.google.com with SMTP id
 a640c23a62f3a-b7cee045187so194161266b.0
 for <grub-devel@gnu.org>; Fri, 12 Dec 2025 01:01:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1765530064; x=1766134864; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=wgrcYFe4tlneNFwDimnHwun0E4oPrm38wqCkhjSDnu0=;
 b=QYecEVKYcMQiXhkc/XQHHuJ5RtIdNaJCv3a7pn38/goaJ3QYVnhUS+qBJ2c2Jh6PeO
 y88Xg3ATlo2Yt153VMn2S6Ct8lSDlur8ssxrBVEfzWM6PugPD5XoiOQACKkrNhP/F7mD
 64xiMFoWIya4e22oRWllmXFVo55vF0VDF2d4jfkBkU/EDsUQSejAn1wlaaLpTJfI5RpH
 Yz6Ua+cUs5/2NBINEBV5Me8u8SZvAou7oEfAQs+OALL/1E2FdotS0lXwz1L2/ozhrgBq
 abAraYgNsh4Qg1JkrB3GyOycv4AVOG3387Nq9zJywdK1JFwuBF7Poq4xbey9xiVVy1NC
 l8iQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1765530064; x=1766134864;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=wgrcYFe4tlneNFwDimnHwun0E4oPrm38wqCkhjSDnu0=;
 b=l6j0wPxrXWeEBdB8kapeVHW8VRW5rUmnhMr5TVN5Cgzgx5DmqlPnazlGR5sLF//mLU
 mubdIXjMVBKkdL3fsB4QERqcFB6cE+VxhH/7uVZJWrCMwc9eO2OcGFqEa1dFxnl5EoQr
 chEPF4d9T2LFGhebVVTdbm/Z6EjJvEXJnVBJ7mEEmksK3sUYsYMR76854Fos8NKsTp/y
 TwS9l/lKn+tyI7rF6yY8nDOFh+iNSl/IsHLy8so0svRiMQwxlYXBK/M3KnH2asqdlvMA
 qB/BFI7yDEY5EjYQqP/2h4VRlRD64THLen/KHe6eIH8Zx2JtattR30suSXV/numDDK8o
 CGmA==
X-Gm-Message-State: AOJu0Yyd1qHKtKtsx9G2lVurTcmO2nF+3B/Zm6GPYdTT/zbiJcJqyz+7
 FWqMAy1bL+p/BWtgjyF8M92l5F5PImrf5DFb9hIgNzHzqbhmTLU5mQ2x+y6VywaOnsiKU3TmPQu
 Yh9+F9zs=
X-Gm-Gg: AY/fxX5/f1jeYRwLCV3Lhmgz6DpqWgGDGRIIV4eq4p6zLBH9S8TegKp2cysdY9InfvE
 kXxTa9DVVqW4tHWfyn1g0HYUv4xrO9KGOtxmtxNnFBw60zSVdYVxCvHINKk01h2pVDUCG0dRZTd
 oHm3iU1wzZ7Fh8O9CMmYlgv4q9IxJ8ywS7sKGxB7EcO8S/mrHVII2OPVyYnsLmyT0i6YLBq62cM
 zmMHi8WAJGXr5u84JcIMFXwESpKPTFSmjPuHKuWwFoJjgHMSlnx+0xopF5l4lgVMGF+ikbIteyg
 weA6Oc6Hun7vEgRg2upO5teoKze/vwbIvI1z5r6PCGpI3avsMfrX+kcTvSDBkXwleB8qyIS1m6B
 UQ9LO6DBd7OeBWPnvhVzdmf/0n60t60G0IG0vg3jF8R9krZKLl9vT/e454q5HDlNHW6ibRAXGOJ
 LJEDfvPIXqN0E6G5SgwrYPh4OO+wQRvw==
X-Google-Smtp-Source: AGHT+IEYOT4AkjtEOB6uFf6FCwHaT1WCrE868mFgwVPHFBemjigWbawIWTYmApsilk2RTt5UXCgeNw==
X-Received: by 2002:a17:907:9410:b0:b7a:617d:5f40 with SMTP id
 a640c23a62f3a-b7d2187ea54mr148252366b.25.1765530063739; 
 Fri, 12 Dec 2025 01:01:03 -0800 (PST)
Received: from localhost.localdomain ([46.232.155.125])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-b7cfa51757asm507398866b.45.2025.12.12.01.01.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 12 Dec 2025 01:01:03 -0800 (PST)
To: grub-devel@gnu.org
Subject: [PATCH 0/2] blsuki: Add support for the XBOOTLDR partition
Date: Fri, 12 Dec 2025 11:00:48 +0200
Message-ID: <20251212090050.2893967-1-radoslav.kolev@suse.com>
X-Mailer: git-send-email 2.51.1
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::633;
 envelope-from=radoslav.kolev@suse.com; helo=mail-ej1-x633.google.com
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
From: Radoslav Kolev via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Radoslav Kolev <radoslav.kolev@suse.com>, alec.r.brown@oracle.com,
 pjones@redhat.com, 93sam@debian.org, mlewando@redhat.com, lsandova@redhat.com,
 bluca@debian.org, mate.kukri@canonical.com, julian.klode@canonical.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

VGhlIGRlZmF1bHQgRVNQIHBhcnRpdGlvbiBvbiBzb21lIHN5c3RlbXMgaXMgbGltaXRlZCBpbgpz
cGFjZSBhbmQgc3RvcmluZyBhIG51bWJlciBvZiBrZXJuZWwgYW5kIGluaXRyZCBpbWFnZXMKY2Fu
IGZpbGwgaXQgdXAgcXVpY2tseS4KICAgIApJdCdzIG5vdCBhbHdheXMgcHJhY3RpY2FsIHRvIGlu
Y3JlYXNlIHRoZSBzaXplIG9mIHRoZQpleGlzdGluZyBFU1AsIHNvIHRoZSBCb290IExvYWRlciBT
cGVjIGRlZmluZXMgYSBuZXcgRXh0ZW5kZWQKQm9vdCBMb2FkZXIgUGFydGl0aW9uIChYQk9PVExE
Uikgd2l0aCBHUFQgdHlwZSBHVUlEIG9mCmJjMTNjMmZmLTU5ZTYtNDI2Mi1hMzUyLWIyNzVmZDZm
NzE3MiB0byBiZSBzZWFyY2hlZCBmb3IgQkxTCmVudGllcyBhbmQgVUtJcyBpbiBhZGRpdGlvbiB0
byB0aGUgRVNQLgoKQ3VycmVudGx5IHNlYXJjaGluZyBmb3IgdGhpcyBwYXJ0aXRpb24gaXMgYmFz
ZWQgb24gdGhlICRyb290CnZhcmlhYmxlLCBidXQgdGhlIHNwZWMgcmVxdWlyZXMgZm9yIHRoaXMg
cGFydGl0aW9uIHRvIGJlIG9uIHRoZSBzYW1lCmRldmljZSBhcyB0aGUgRVNQLiBJbiBtYW55IGNh
c2VzIHRoYXQgd291bGQgYmUgdGhlIGNhc2UgZm9yICRyb290LCBidXQKdGhlcmUgbWF5IGJlIGV4
Y2VwdGlvbnMuIEFmdGVyIGxvb2tpbmcgaW50byBpdCBhIGJpdCBJJ20gdGhpbmtpbmcgaXQgbWF5
IGJlCmJldHRlciBpbiB0aGlzIGNhc2UgdG8gc2VsZWN0IHRoZSBkZXZpY2UgdG8gc2VhcmNoIGJh
c2VkIG9uICRjbWRwYXRoIGluc3RlYWQKUGxlYXNlIGxldCBtZSBrbm93IHlvdXIgb3BwaW5pb24g
b24gdGhpcy4KICAgIApNb3JlIGRhdGFpbHMgY2FuIGJlIGZvdW5kIGF0ICBodHRwczovL3VhcGkt
Z3JvdXAub3JnL3NwZWNpZmljYXRpb25zL3NwZWNzL2Jvb3RfbG9hZGVyX3NwZWNpZmljYXRpb24v
CgpSYWRvc2xhdiBLb2xldiAoMik6CiAgYmxzdWtpOiBzY2FuIFhCT09UTERSIHBhcnRpdGlvbiBm
b3IgQkxTL1VLSXMgaWYgaXQgZXhpc3RzCiAgYmxzdWtpOiBzZWFyY2ggZGVmYXVsdCBsb2NhdGlv
biBvbiBYQk9PVExEUiBwYXJ0aXRpb24sIGV2ZW4gaWYgZW50cmllcwogICAgZm91bmQgb24gRVNQ
CgogZ3J1Yi1jb3JlL2NvbW1hbmRzL2Jsc3VraS5jICB8IDk1ICsrKysrKysrKysrKysrKysrKysr
KysrKysrKysrKysrLS0tLQogaW5jbHVkZS9ncnViL2dwdF9wYXJ0aXRpb24uaCB8ICA3ICsrKwog
MiBmaWxlcyBjaGFuZ2VkLCA5MyBpbnNlcnRpb25zKCspLCA5IGRlbGV0aW9ucygtKQoKLS0gCjIu
NTEuMQoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdy
dWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdu
dS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
