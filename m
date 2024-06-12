Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 141C1C27C53
	for <grub-devel@archiver.kernel.org>; Wed, 12 Jun 2024 15:12:15 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sHPdl-0002P5-OT; Wed, 12 Jun 2024 11:11:57 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1sHPdj-0002OZ-IE
 for grub-devel@gnu.org; Wed, 12 Jun 2024 11:11:55 -0400
Received: from smtp-relay-internal-1.canonical.com ([185.125.188.123])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1sHPdi-0008Ix-50
 for grub-devel@gnu.org; Wed, 12 Jun 2024 11:11:55 -0400
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id 5992040C83
 for <grub-devel@gnu.org>; Wed, 12 Jun 2024 15:11:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1718205112;
 bh=9ZdeTrombjM7z9aVXxcf79egtgf6Q7Bv/q0I5f99QkU=;
 h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
 MIME-Version;
 b=GRZXaRUerZgjE3jOOrXdFmHhzqxn1oVbpDwLCR5WxreyJse/aTl7eteRMhMgqWobH
 2SqgAutCZ3Fj4xd34fo2uzmo6ighEVXG+CsTDJCanY2o3oHetf2IyHYb51woITTD1b
 t+3aJAtznH44RVtMAsklbr/kBH5GKbW0FAkjVOCa0XbMlmNckG4ZqPWwMMcJQMfeGa
 uQlnOgR/jOgTdE+fXGHc+mAFVd6JdAcibFLLfolarykZmTRjWHq4qWkuR0ROBBPW+U
 lwsX/kkqyDiBhABuPl+ClH8A/RSTfwhQVhTZDE9x1uTvccHIzJkbUSOqBdl8hhHkrV
 HH5A7B9I0APvg==
Received: by mail-wr1-f70.google.com with SMTP id
 ffacd0b85a97d-35f1ddd8a47so2063614f8f.3
 for <grub-devel@gnu.org>; Wed, 12 Jun 2024 08:11:52 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1718205112; x=1718809912;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=9ZdeTrombjM7z9aVXxcf79egtgf6Q7Bv/q0I5f99QkU=;
 b=cavVvi3phJEBST4tDdBHoAMDfAjbJ8chVRdH+MVrJHpsg7LopNNSOgKUqWL+VDOTx8
 VO2lrdoAtnN0rPxIt7pvBtjqAGKErpiUp809QeDl2F0SYUBzXMUcMh3fFjf+mvJ7ep29
 rwGtW7QQxHNxns7ounIBkhO17JFWi1jjJf2cc4f10gZqb1+gWRcXlq0C3cX8PJpLbPdS
 I17VwWPeiVyUA6SR1+2gvbRa7pV5M8tNIT4ALTn8Vc5YVvdcHRDzzR7QMFghuvXpTSFw
 U6VIyDDaVY9N+UWyRRIgA6BuIsiX2kSa8cn2eBqQjUy5IayKs1T/OVXr5bnFbj5w/7Oy
 PWkA==
X-Gm-Message-State: AOJu0YxXGnRVu1CZ1V4Hahdhun2BmEOn0/andyPCiYSE5y70WccTAFaA
 rKgkNBkL7JVb+28hOnZW+wIceke4UW/nvPcO3+cGbvZT+zTA9FJZZ3k4NJQSC6pbaejdeTU8Y3Q
 lVJYpCkGbfhoUMzHe0y7PVo7ni7TbRAshOE7pf0FstdnOQYj0CqrdGAyK8UMYHM2OvLe1rgVY
X-Received: by 2002:a5d:6383:0:b0:35f:303b:ca0 with SMTP id
 ffacd0b85a97d-35fdf7acbf0mr1562199f8f.28.1718205112097; 
 Wed, 12 Jun 2024 08:11:52 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IFLaTgOfo6FOXNlfmO4wTy/tKzu8LuguIthYRU/CjyaKIn+oi0fpI4AMto7LQLoLVXxbFoiBg==
X-Received: by 2002:a5d:6383:0:b0:35f:303b:ca0 with SMTP id
 ffacd0b85a97d-35fdf7acbf0mr1562186f8f.28.1718205111880; 
 Wed, 12 Jun 2024 08:11:51 -0700 (PDT)
Received: from lungo.lan.mkukri.xyz ([2a01:4b00:d111:4800::4668])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-35f2024b1c8sm9779567f8f.39.2024.06.12.08.11.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 12 Jun 2024 08:11:51 -0700 (PDT)
From: Mate Kukri <mate.kukri@canonical.com>
To: grub-devel@gnu.org
Cc: Mate Kukri <mate.kukri@canonical.com>
Subject: [PATCH 2/3] kern/efi/mm: Change grub_efi_allocate_pages_real() to
 call semantically correct free function
Date: Wed, 12 Jun 2024 16:10:50 +0100
Message-Id: <20240612151051.1897689-2-mate.kukri@canonical.com>
X-Mailer: git-send-email 2.39.2
In-Reply-To: <20240612151051.1897689-1-mate.kukri@canonical.com>
References: <20240612151051.1897689-1-mate.kukri@canonical.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=185.125.188.123;
 envelope-from=mate.kukri@canonical.com;
 helo=smtp-relay-internal-1.canonical.com
X-Spam_score_int: -45
X-Spam_score: -4.6
X-Spam_bar: ----
X-Spam_report: (-4.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.143,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

SWYgdGhlIGZpcm13YXJlIGhhcHBlbnMgdG8gcmV0dXJuIDAgYXMgYW4gYWRkcmVzcyBvZiBhbGxv
Y2F0ZWQgcGFnZXMsCmdydWJfZWZpX2FsbG9jYXRlX3BhZ2VzX3JlYWwoKSB0cmllcyB0byBhbGxv
Y2F0ZSBhIG5ldyBzZXQgb2YgcGFnZXMsCmFuZCB0aGVuIGZyZWUgdGhlIG9uZXMgYXQgYWRkcmVz
cyAwLgoKSG93ZXZlciBhdCB0aGF0IHBvaW50IGdydWJfZWZpX3N0b3JlX2FsbG9jKCkgd2Fzbid0
IHlldCBjYWxsZWQsIHNvCmZyZWVpbmcgdGhlIHBhZ2VzIGF0IDAgdXNpbmcgZ3J1Yl9lZmlfZnJl
ZV9wYWdlcygpIHdoaWNoIGNhbGxzCmdydWJfZWZpX2Ryb3BfYWxsb2MoKSBpc24ndCBuZWNlc3Nh
cnksIHNvIGxldCdzIGNhbGwgYi0+ZnJlZV9wYWdlcygpCmluc3RlYWQuCgpUaGUgY2FsbCB0byBn
cnViX2VmaV9kcm9wX2FsbG9jKCkgZG9lc24ndCBzZWVtIHBhcnRpY3VsYXJseSBoYXJtZnVsLApi
ZWNhdXNlIGl0IHNlZW1zIHRvIGRvIG5vdGhpbmcgaWYgdGhlIGFsbG9jYXRpb24gaXQgaXMgYXNr
ZWQgdG8gZHJvcAppc24ndCBvbiB0aGUgbGlzdCwgYnV0IHRoZSBjYWxsIHRvIGl0IGlzIG9idmlv
dXNseSB1bm5lY2Vzc2FyeSBoZXJlLgoKU2lnbmVkLW9mZi1ieTogTWF0ZSBLdWtyaSA8bWF0ZS5r
dWtyaUBjYW5vbmljYWwuY29tPgotLS0KIGdydWItY29yZS9rZXJuL2VmaS9tbS5jIHwgMiArLQog
MSBmaWxlIGNoYW5nZWQsIDEgaW5zZXJ0aW9uKCspLCAxIGRlbGV0aW9uKC0pCgpkaWZmIC0tZ2l0
IGEvZ3J1Yi1jb3JlL2tlcm4vZWZpL21tLmMgYi9ncnViLWNvcmUva2Vybi9lZmkvbW0uYwppbmRl
eCA0ZmVjMTg4YWUuLjY2MTMxOTE5NCAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2tlcm4vZWZpL21t
LmMKKysrIGIvZ3J1Yi1jb3JlL2tlcm4vZWZpL21tLmMKQEAgLTE1MCw3ICsxNTAsNyBAQCBncnVi
X2VmaV9hbGxvY2F0ZV9wYWdlc19yZWFsIChncnViX2VmaV9waHlzaWNhbF9hZGRyZXNzX3QgYWRk
cmVzcywKIAkgc28gcmVhbGxvY2F0ZSBhbm90aGVyIG9uZS4gICovCiAgICAgICBhZGRyZXNzID0g
R1JVQl9FRklfTUFYX1VTQUJMRV9BRERSRVNTOwogICAgICAgc3RhdHVzID0gYi0+YWxsb2NhdGVf
cGFnZXMgKGFsbG9jdHlwZSwgbWVtdHlwZSwgcGFnZXMsICZhZGRyZXNzKTsKLSAgICAgIGdydWJf
ZWZpX2ZyZWVfcGFnZXMgKDAsIHBhZ2VzKTsKKyAgICAgIGItPmZyZWVfcGFnZXMgKDAsIHBhZ2Vz
KTsKICAgICAgIGlmIChzdGF0dXMgIT0gR1JVQl9FRklfU1VDQ0VTUykKIAl7CiAJICBncnViX2Vy
cm9yIChHUlVCX0VSUl9PVVRfT0ZfTUVNT1JZLCBOXygib3V0IG9mIG1lbW9yeSIpKTsKLS0gCjIu
MzkuMgoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdy
dWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdu
dS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
