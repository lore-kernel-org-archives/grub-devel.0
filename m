Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 1FD22CA0EFF
	for <grub-devel@archiver.kernel.org>; Mon, 25 Aug 2025 01:39:45 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uqMAm-0001xg-Ox; Sun, 24 Aug 2025 21:39:00 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1uqMAk-0001wz-8P
 for grub-devel@gnu.org; Sun, 24 Aug 2025 21:38:58 -0400
Received: from mail-il1-x135.google.com ([2607:f8b0:4864:20::135])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1uqMAi-0005vR-EO
 for grub-devel@gnu.org; Sun, 24 Aug 2025 21:38:58 -0400
Received: by mail-il1-x135.google.com with SMTP id
 e9e14a558f8ab-3ec25655e38so4145265ab.2
 for <grub-devel@gnu.org>; Sun, 24 Aug 2025 18:38:55 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1756085934; x=1756690734; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=R9djslaK7vQndEIC3Zg5VlJNOT3OruFxvrAMc/2KuNw=;
 b=mXLyvuuoSrdFPcbVKVjULpu010MUv9qeYQ+pQpO+NGxMyw8H8qXoRDyRZid4R1WDhm
 MKZmM4FH+LrAZTmuHgmwE+VBYaywIpmk5CgGzrDJwN7r4u3nXIwNloKuGjdXzXc+0DxN
 GiK/QL5XJvjqj66BEaQPgkymszoSE2qKrcq4zwpiUT/tMVov/CicsbgPc5PhAMOZgrMZ
 FODVGBhElfFk0COowhJ6UjCIdxsd+KBtYsFiNBSAErlnTNbGxt4jeEnJyWs+ZBXJPXXG
 AUQ+otGK/RuMJDwKeN0HIg2ZJuxbuSMRYLpe3D5c/j2MorFU1j8R1CYDiOME+tAYAMIY
 xVdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1756085934; x=1756690734;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=R9djslaK7vQndEIC3Zg5VlJNOT3OruFxvrAMc/2KuNw=;
 b=LzRSmfnpg/uNkH6PkOLfymHI3BxzW4jeIad258jUo6VbdKmjz1Uzysy9qYXXLRN0t0
 0iRsEf31yhU1Ie6m0KVoZSbj3HwL2UeXyI9ick9C1mePJgfMkQ+RKqwsWgrA3ZJrn3Qy
 KTBg7jQHdJVwiKCcVjEvzALe4g6NJRRPZAfVz6BZFFQxUqxaem9fLnHu++RF0tiK4ZD3
 U9Q8mHF+hzIs7aHZVtOxcNMluXgKI0SITfYcCn6F5Ej0mVJvFYml1CfLuQkdUwUbNgW6
 Uih36eiaJtgtz+95TQc6WAB32Qk363PFwyvBjiiHwocuUNgC4zd884jLqPc0bJL4TQ8b
 MscA==
X-Gm-Message-State: AOJu0YynjsK23W+DW0br8ubsNp4rvZREikAZzxo/OfwvZF65v4nfYm85
 4pTpu7Z2ExUH/MEOUQeV44Ex6EmWghvpj4SsGv2x3w53M+vBt0bAl65c38qffXLq
X-Gm-Gg: ASbGncu/DtFZ6DKx2BHa1Bvef7dgxdDogSY2i7699+l5aBumvtQNAWI391KAf++JNpn
 q4amviXbkYTt/t+4NVcKR2/pbNEd/+mZCyT2yxf9OY/OuoMn2wUKr7qyowPovGUdHhAZ5mnBz/a
 SiC8MFtv6DVsfUF/wasKxiv8bLwPyiAtFejFaRcfdCfsv5Fhs+xKKEdkDL+xcKKNpavDKQd8mkG
 sqij01Tdu4Xacq91lu/FL2d1QJZ3xtcLzQh7XTUSxGtpaN6AOV6d85JGJsP5Jr2+loDOT8mrW0a
 Dojxkj7DoK4a8q7iJGKjSsVFJ6yCRHjwzRAO3ae3fUT3LzuItpr7YsEpRKA+WrqBoyvZJuvOE/d
 la+axmENljAyVV6zFL0f0jZv48lgOQ8dEAkqEyeHbjphxv4HhpepNXdKXkm7stRNQXlJYqmi0mm
 0/jGfrh5fO6Q==
X-Google-Smtp-Source: AGHT+IFT661OHUw8yO/Mzt3cB36zLVY7JRUfRz9w4YKVM6VFmcS01NTOznql7t/xZM4kTK1JQ6/dOA==
X-Received: by 2002:a05:6e02:12e5:b0:3e9:e1fd:2fb with SMTP id
 e9e14a558f8ab-3e9e1fd2146mr131561805ab.31.1756085934138; 
 Sun, 24 Aug 2025 18:38:54 -0700 (PDT)
Received: from a9342.home.local (204-144-198-4.cgn.imoncommunications.net.
 [204.144.198.4]) by smtp.gmail.com with ESMTPSA id
 e9e14a558f8ab-3eb18693d2esm29847175ab.42.2025.08.24.18.38.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 24 Aug 2025 18:38:53 -0700 (PDT)
From: Andrew Hamilton <adhamilt@gmail.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, ghetman@gmail.com,
 Andrew Hamilton <adhamilt@gmail.com>
Subject: [PATCH v2 0/1] bootstrap: Reduce GNULIB Size on Newer GIT
Date: Sun, 24 Aug 2025 20:38:40 -0500
Message-Id: <20250825013841.60952-1-adhamilt@gmail.com>
X-Mailer: git-send-email 2.39.5
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::135;
 envelope-from=adhamilt@gmail.com; helo=mail-il1-x135.google.com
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

VXBkYXRlIHRoZSBib290c3RyYXAgc2NyaXB0IHRvIGJlIGNvbXBhdGlibGUgd2l0aCBuZXdlciB2
ZXJzaW9ucwpvZiBHSVQgdGhhdCBjaGFuZ2VkIHRoZSBnaXQgY2xvbmUgLWggb3V0cHV0IGZyb20g
Y29udGFpbmluZzoKIi0tZGVwdGgiCnRvOgoiLS1bbm8tXWRlcHRoIgpUaGlzIGJvb3RzdHJhcCBz
Y3JpcHQgaXMgcHVsbGVkIHRoZSBsYXRlc3QgR05VTElCIHZlcnNpb24KZnJvbSBHTlVMSUIgR0lU
LCBjb21taXQgOWExYTYzODUKVGhpcyBjaGFuZ2UgYXZvaWRzIGEgZnVsbCBjbG9uZSBvbiBHTlVM
SUIsIHNhdmluZwpzb21ldGhpbmcgbGlrZSA1MCBNQi4KClRoZSBzY3JpcHQgd2FzIHRlc3RlZCBi
eSBydW5uaW5nIHRoZSBvbGQgYW5kIG5ldyB2ZXJzaW9ucwppbiBjbGVhbiBjbG9uZXMgb2YgR1JV
QiBzb3VyY2UsIHdpdGggb25lIGZvbGRlciB1cGRhdGVkCnRvIHVzZSB0aGUgbmV3IGJvb3RzdHJh
cCBzY3JpcHQgdGhlbiB0aGUgcmVzdWx0aW5nCmRpcmVjdG9yaWVzIHdlcmUgY29tcGFyZWQsIHRo
ZSBvbmx5IGRpZmZlcmVuY2VzIG9ic2VydmVkCndlcmUgLmdpdC8gZmlsZXMgYW5kIC5hdXRvbTR0
ZS5jYWNoZS8gZmlsZXMuCgpGaXhlczogaHR0cHM6Ly9zYXZhbm5haC5nbnUub3JnL2J1Z3MvPzY2
MzU3CgpTaWduZWQtb2ZmLWJ5OiBBbmRyZXcgSGFtaWx0b24gPGFkaGFtaWx0QGdtYWlsLmNvbT4K
CkFuZHJldyBIYW1pbHRvbiAoMSk6CiAgYm9vdHN0cmFwOiBFbnN1cmUgc2hhbGxvdyBHTlVMSUIg
Y2xvbmUgV29ya3Mgb24gTmV3ZXIgR0lUCgogYm9vdHN0cmFwIHwgMTk4MCArKysrKysrKysrKysr
KysrKysrKysrKysrKysrKysrKystLS0tLS0tLS0tLS0tLS0tLS0tLQogMSBmaWxlIGNoYW5nZWQs
IDEyNDYgaW5zZXJ0aW9ucygrKSwgNzM0IGRlbGV0aW9ucygtKQoKLS0gCjIuMzkuNQoKCl9fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFp
bGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1h
bi9saXN0aW5mby9ncnViLWRldmVsCg==
