Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id F283BC61D9C
	for <grub-devel@archiver.kernel.org>; Wed, 22 Nov 2023 10:07:03 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1r5k7x-0008Sd-Kl; Wed, 22 Nov 2023 05:06:37 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1r5k7v-0008SO-Qw
 for grub-devel@gnu.org; Wed, 22 Nov 2023 05:06:35 -0500
Received: from smtp-relay-internal-1.canonical.com ([185.125.188.123])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1r5k7t-0005Uv-VS
 for grub-devel@gnu.org; Wed, 22 Nov 2023 05:06:35 -0500
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id AC9F340C4C
 for <grub-devel@gnu.org>; Wed, 22 Nov 2023 10:06:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1700647591;
 bh=HeMRAQ04iuMPVZta/NVtkbrlavHkEwXbUSpRIR3rcy4=;
 h=From:To:Cc:Subject:Date:Message-Id:MIME-Version;
 b=b3QsPi5g6rIg1SA2KOZQHIdCAiIe1u/GaMLOB7qQcv52gY0FiDP745H+/cF7YrAom
 b15W22KUB/2zxLTrrq3ckf4dtRdZtxOgeZL+Xy7vjZ11f/tuGY6G6IEQpVhQsny/ri
 qVzMrdFvlRsTJ6C+D0UjRj2NVHvGRo8Bh9rQ2vh8yb9wYnEO3PVrkidcEcQhlqQt7/
 +XAuSBPx1wbaF9TYbvVT8uj2sB11OcmyLkrXEzu2xoyy9xHFmzq58pA6ifGezPfCLn
 eY1SVwsbtZ9IxBdOS7WFuLU4W+2qKn+gowmGE6Y/9qDNHVdDlFG14O0RWwiBfwBh/g
 ko35TjKApPGiw==
Received: by mail-wr1-f71.google.com with SMTP id
 ffacd0b85a97d-332ce06fb7dso317477f8f.1
 for <grub-devel@gnu.org>; Wed, 22 Nov 2023 02:06:31 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1700647589; x=1701252389;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=HeMRAQ04iuMPVZta/NVtkbrlavHkEwXbUSpRIR3rcy4=;
 b=EoflDOuEdymvtuHW5Gp31vgTRHTLXJXQYn5YzPqoktwHzG3ghwekUbIHMVhw1pzvzx
 90PvW/rkhZ4ewow2xYAIKiN5Yi45PP1vc2ooNIrrhiIIx7zjpltMUfdd6NvDnCzDYVaW
 BgyqFVu0jGZ8YNwS9fZHMi+ZD20pkH29mRopD9227cmjK0t92/cxbYD+qb35y5Dxzd4B
 HDPXiKUAX7jRgTJJDLOK1rYrWmnmMafZWXSu5Itp+g7nEQom/rbUJBdzv4mB95smIvQ8
 N8OaSb0oNw5zT04oC3LyOoEiYQ8uHth13uPsGPCxPeXN2v+bbF3J/vafd8ZJid25H2/B
 QZ1A==
X-Gm-Message-State: AOJu0Yz2AU+I0c/ukTKKv33yexSyhk7pY2PoK67RE0IZCLp0uVtiIbyC
 tYJIJlXxCHZEj5zHL+xSrQYdmXlvYHdDx5FokLGpt7O7tYn2jNWmoibfTYS824VA/6yQxLLsBBL
 Onq+MYjRhEisIstyKAQSJlj+/wqVWHtcjxhX/o44=
X-Received: by 2002:adf:fac8:0:b0:32d:cb21:4e99 with SMTP id
 a8-20020adffac8000000b0032dcb214e99mr5080519wrs.13.1700647589592; 
 Wed, 22 Nov 2023 02:06:29 -0800 (PST)
X-Google-Smtp-Source: AGHT+IHX7Ln05D2M89KppxIEmx6UDpSZiXoNY3NlE2roDP1LxLUMsAnwpEKBWbNu0S3gY4q+NuQPeQ==
X-Received: by 2002:adf:fac8:0:b0:32d:cb21:4e99 with SMTP id
 a8-20020adffac8000000b0032dcb214e99mr5080500wrs.13.1700647589277; 
 Wed, 22 Nov 2023 02:06:29 -0800 (PST)
Received: from lungo.lan.mkukri.xyz ([2a01:4b00:d111:4800::3547])
 by smtp.gmail.com with ESMTPSA id
 f1-20020adff581000000b00332c0e934aasm11637061wro.44.2023.11.22.02.06.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 22 Nov 2023 02:06:28 -0800 (PST)
From: Mate Kukri <mate.kukri@canonical.com>
To: grub-devel@gnu.org
Cc: Mate Kukri <mate.kukri@canonical.com>
Subject: [PATCH v2] grub-install: Delay copying files to grubdir after
 install_device was validated.
Date: Wed, 22 Nov 2023 10:06:27 +0000
Message-Id: <20231122100627.26688-1-mate.kukri@canonical.com>
X-Mailer: git-send-email 2.39.2
MIME-Version: 1.0
Received-SPF: pass client-ip=185.125.188.123;
 envelope-from=mate.kukri@canonical.com;
 helo=smtp-relay-internal-1.canonical.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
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

UHJldmlvdXNseSBncnViLWluc3RhbGwgY29waWVkIG1vZHVsZXMgdG8gZ3J1YmRpciBiZWZvcmUg
ZG9pbmcgYW55IHZhbGlkYXRpb24gb24KdGhlIGluc3RhbGxfZGV2aWNlLgoKV2hlbiBncnViLWlu
c3RhbGwgd2FzIGNhbGxlZCB3aXRoIGFuIGludmFsaWQgaW5zdGFsbF9kZXZpY2UsIG1vZHVsZXMK
d2VyZSBhbHJlYWR5IGNvcGllZCB0byAvYm9vdCBiZWZvcmUgaXQgZm91bmQgb3V0IGFuZCB3YXMg
Zm9yY2VkIHRvIHJlbHkKb24gYXRleGl0IHJvbGxiYWNrLgoKVGhpcyBwYXRjaCBkZWxheXMgY29w
eWluZyB0aGUgbW9kdWxlcyBhZnRlciBhdCBsZWFzdCBzb21lIGluc3RhbGxfZGV2aWNlCnZhbGlk
YXRpb24gd2FzIGRvbmUsIGFuZCB0aHVzIHJlZHVjZXMgcmVsaWFuY2Ugb24gc3VjY2Vzc2Z1bCBy
b2xsYmFjay4KLS0tCiB1dGlsL2dydWItaW5zdGFsbC5jIHwgMTQgKysrKysrKy0tLS0tLS0KIDEg
ZmlsZSBjaGFuZ2VkLCA3IGluc2VydGlvbnMoKyksIDcgZGVsZXRpb25zKC0pCgpkaWZmIC0tZ2l0
IGEvdXRpbC9ncnViLWluc3RhbGwuYyBiL3V0aWwvZ3J1Yi1pbnN0YWxsLmMKaW5kZXggMWFkMDRk
YjM2Li5mZDc5OWE3NWYgMTAwNjQ0Ci0tLSBhL3V0aWwvZ3J1Yi1pbnN0YWxsLmMKKysrIGIvdXRp
bC9ncnViLWluc3RhbGwuYwpAQCAtMTI5MSwxMyArMTI5MSw2IEBAIG1haW4gKGludCBhcmdjLCBj
aGFyICphcmd2W10pCiAJfQogICAgIH0KIAotICBncnViX2luc3RhbGxfY29weV9maWxlcyAoZ3J1
Yl9pbnN0YWxsX3NvdXJjZV9kaXJlY3RvcnksCi0JCQkgICBncnViZGlyLCBwbGF0Zm9ybSk7Ci0K
LSAgY2hhciAqZW52ZmlsZSA9IGdydWJfdXRpbF9wYXRoX2NvbmNhdCAoMiwgZ3J1YmRpciwgImdy
dWJlbnYiKTsKLSAgaWYgKCFncnViX3V0aWxfaXNfcmVndWxhciAoZW52ZmlsZSkpCi0gICAgZ3J1
Yl91dGlsX2NyZWF0ZV9lbnZibGtfZmlsZSAoZW52ZmlsZSk7Ci0KICAgc2l6ZV90IG5kZXYgPSAw
OwogCiAgIC8qIFdyaXRlIGRldmljZSB0byBhIHZhcmlhYmxlIHNvIHdlIGRvbid0IGhhdmUgdG8g
dHJhdmVyc2UgL2RldiBldmVyeSB0aW1lLiAgKi8KQEAgLTE0MTksNiArMTQxMiwxMyBAQCBtYWlu
IChpbnQgYXJnYywgY2hhciAqYXJndltdKQogCX0KICAgICB9CiAKKyAgZ3J1Yl9pbnN0YWxsX2Nv
cHlfZmlsZXMgKGdydWJfaW5zdGFsbF9zb3VyY2VfZGlyZWN0b3J5LAorICAgICAgICAgICAgICAg
ICAgICAgICAgICAgZ3J1YmRpciwgcGxhdGZvcm0pOworCisgIGNoYXIgKmVudmZpbGUgPSBncnVi
X3V0aWxfcGF0aF9jb25jYXQgKDIsIGdydWJkaXIsICJncnViZW52Iik7CisgIGlmICghZ3J1Yl91
dGlsX2lzX3JlZ3VsYXIgKGVudmZpbGUpKQorICAgIGdydWJfdXRpbF9jcmVhdGVfZW52YmxrX2Zp
bGUgKGVudmZpbGUpOworCiAgIGlmICghaGF2ZV9hYnN0cmFjdGlvbnMpCiAgICAgewogICAgICAg
aWYgKChkaXNrX21vZHVsZSAmJiBncnViX3N0cmNtcCAoZGlza19tb2R1bGUsICJiaW9zZGlzayIp
ICE9IDApCi0tIAoyLjM5LjIKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0
cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
