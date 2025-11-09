Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 33371CCFA13
	for <grub-devel@archiver.kernel.org>; Sun,  9 Nov 2025 03:21:26 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vHvyq-0006CI-6G; Sat, 08 Nov 2025 22:20:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1vHvyc-0005q9-6g
 for grub-devel@gnu.org; Sat, 08 Nov 2025 22:20:31 -0500
Received: from mail-ej1-x636.google.com ([2a00:1450:4864:20::636])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1vHvya-0002NV-8v
 for grub-devel@gnu.org; Sat, 08 Nov 2025 22:20:25 -0500
Received: by mail-ej1-x636.google.com with SMTP id
 a640c23a62f3a-b725ead5800so255703066b.1
 for <grub-devel@gnu.org>; Sat, 08 Nov 2025 19:20:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1762658422;
 x=1763263222; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=yBM9RXhiLG8EiUx2Cu4QW+a53Fl9GaQhhG536bNdatQ=;
 b=0++R6XOClzxenHG6/MMcbkZ1IHu3Z9ySqrXTKxhzkNNubQC42dKoXHaErW8Us9YfrF
 wtIH5c5qb+o75tf2C82FAmwVwXotRe9cZlCuDptuJK2a3c72XNfZo5b6lXdyO1p6YIme
 QHgLSQVVa6BLhenLbbOSC5Dm/AALaYExhPnKO0rCAJiY/NXv9abIMzCTH9ythk12X3YH
 t1+RGaVi5CFrNecYb0bYWEJwvFCToJLfzdnD1DZiWCCfgz1Dm/8AQxXMQ9epfhSmHV5Q
 68uuenv2jHat+qhj8TyEgl+bLah7X98Ehh+Qsg3neluGb8O098hUiBrgKXB1H234cJg2
 bLtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1762658422; x=1763263222;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=yBM9RXhiLG8EiUx2Cu4QW+a53Fl9GaQhhG536bNdatQ=;
 b=kyba14wXPULX+EYGP4ErUaT2opEkpOWkPfg4yD3LoADgu3v7VXRjw/cAO2VdK46nf7
 7Jyy5Q5KbU1rq+mtIyP1dPDQB9784Kx9VMZDaHzCjmeks/+jB9V921vR9ho9onmj+9gc
 S/fkuGPCvW9tmQHs2siVTTm07yHMmNNLAIEFos4TJhvlQX6Iz58zm/YKkXfX7vOstet0
 m5S5xQt6k0W7UHgjdPM/+iVTByuH0av4oaN1MltLcRDXoiY/EBY6fIoNS6WEre+WdAUB
 VSW5vbbzxhtcjyzZuLRmBBvKswxcmWU9v/kaB/cI22Np8le/LAr+aA4FAWJ0p16w2Uts
 qmfQ==
X-Gm-Message-State: AOJu0YwLnsVcbq2RqZlbrkoBQ2/vhdOeFCoD1pDpfm6ohI88DWedVvdu
 O+TGHAX0TsOulv1w4+gHQ7gnWsMHkuBt0xrdYp2pyZWAroXSyOiBCPe0DsfHhPJGs/BYNbvXI6A
 U2+I=
X-Gm-Gg: ASbGnctQHWt2BUYWpR9tRKs/vJ/sks3u9di44MoyG0fdZm14XVed8swyTeuvTUyRNzA
 LYUAXI5GRoKdq92Mb+Mi56JCMgV5ZYUXzHjmiM8twj7lyfSCyaePMuZ3pAzoKZnrnMy9HqTuo6e
 8LumsxRvkPE9YUXTPFO77gXrgjxjI1KmSJk92OZ60RSGJEls8hZL7qcLEo8GZUdeWJMgkwwgH/9
 fFRw7D5g1TkOajHC1t/DcvkKplIhMh8cM+L3tYV8PvWaR0OzNNJ1mCfdrsdjK8OKzMQy2bavMi2
 IHmCUK6uYB5aUDq5S5RzjmGpqizSSy73KautLL6Ero0eNwI6udFPEGj7yxXLRbL7KLxLCsKvJls
 UkJtUo1sphvdZaBxR/MwemRm6aQylsTjGwbKRSlYF0TsyFCDs/KXzX12UGHidMI6Av33JahV4y2
 LTk7a7JCZFrITGZsmcBnGhX7/W
X-Google-Smtp-Source: AGHT+IGzWcUtp0Mh0x+QU8uMzrR1Lkhm7sa1ffU6s6J+9B4iA//vW0jT/TRPqyllVoFe1p3W7ySkXg==
X-Received: by 2002:a17:907:9303:b0:b6d:55fe:a50f with SMTP id
 a640c23a62f3a-b72e0412755mr400423366b.42.1762658422416; 
 Sat, 08 Nov 2025 19:20:22 -0800 (PST)
Received: from crass-HP-ZBook-15-G2.lan ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-b72bdbcea8csm688092366b.8.2025.11.08.19.20.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 08 Nov 2025 19:20:22 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org
Cc: Daniel Kiper <dkiper@net-space.pl>, Leo Sandoval <lsandova@redhat.com>,
 Andrew Hamilton <adhamilt@gmail.com>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH 0/4] EROFS test fixes and improvements
Date: Sat,  8 Nov 2025 21:20:06 -0600
Message-Id: <cover.1762657969.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::636;
 envelope-from=development@efficientek.com; helo=mail-ej1-x636.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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

SSBiZWxpZXZlIHRoZXNlIHBhdGNoZXMgdG8gYmUgYWRlcXVhdGVseSBleHBsYWluZWQgaW4gdGhl
aXIgY29tbWl0Cm1lc3NhZ2VzLgoKR2xlbm4KCkdsZW5uIFdhc2hidXJuICg0KToKICB0ZXN0cy9l
cm9mc190ZXN0OiBPbmx5IHRlc3QgYW5kIHNldCBsYWJlbHMgaWYgc3VwcG9ydGVkIGJ5IGVyb2Zz
LXV0aWxzCiAgdGVzdHMvZXJvZnNfdGVzdDogUmVtb3ZlIHJvb3QgY2hlY2sKICB0ZXN0cy9lcm9m
c190ZXN0OiBEaXNhYmxlIGZpbGV0aW1lIGNoZWNrIGZvciBlcm9mc19jb21wYWN0CiAgdGVzdHMv
ZXJvZnNfdGVzdDogSW1wcm92ZSBhY2N1cmFjeSBvZiBGU1RJTUUgY2hlY2sKCiB0ZXN0cy9lcm9m
c190ZXN0LmluICAgICAgICAgIHwgIDggLS0tLS0tLS0KIHRlc3RzL3V0aWwvZ3J1Yi1mcy10ZXN0
ZXIuaW4gfCAyOCArKysrKysrKysrKysrKysrKysrKysrLS0tLS0tCiAyIGZpbGVzIGNoYW5nZWQs
IDIyIGluc2VydGlvbnMoKyksIDE0IGRlbGV0aW9ucygtKQoKLS0gCjIuMzQuMQoKCl9fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGlu
ZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9s
aXN0aW5mby9ncnViLWRldmVsCg==
