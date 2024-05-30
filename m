Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D92DDC25B74
	for <grub-devel@archiver.kernel.org>; Thu, 30 May 2024 14:14:14 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sCgXW-0002cd-0U; Thu, 30 May 2024 10:13:58 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1sCgXM-0002Kj-HV
 for grub-devel@gnu.org; Thu, 30 May 2024 10:13:48 -0400
Received: from smtp-relay-internal-1.canonical.com ([185.125.188.123])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1sCgXG-00025v-IM
 for grub-devel@gnu.org; Thu, 30 May 2024 10:13:48 -0400
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id 52CE83F223
 for <grub-devel@gnu.org>; Thu, 30 May 2024 14:13:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1717078420;
 bh=2RmGtTQnZzvPifE6zXvLg0lxstrCPOjEMD/MYGGcG68=;
 h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
 MIME-Version;
 b=jsfWYzprxOWAmdjcZaq8RANvnVeiQiingZmksBw24PKWMrTmjVMIpx7srWeqYu8gU
 TQbwvmxfQXCJGjj5+ZVJ3ffvaocCftph6qC9sRadm02HGXGVWaMkAhQi2qtfkTLPcg
 bXX7Ayv62cBRx9NgjEputMOfQ3bLJM8p6WeZqNMDsYLNHz5N4Uz2vAfFFqnRnzeuij
 a1/F7Hl5LHwbTL3JXuF2cyd3YUbE/IeYjr+jjVOGTTLUQ58McMfAEy7CM9nx8oqDLV
 Il4GY2r4bzyH8szN7Dy72UYZqMWAvNWYLYERHNaTOORVuoh0DMTsQWlUNuQGtYrV1o
 WaScuFjvAbYTw==
Received: by mail-wm1-f72.google.com with SMTP id
 5b1f17b1804b1-420fe1575bbso7712215e9.2
 for <grub-devel@gnu.org>; Thu, 30 May 2024 07:13:40 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1717078420; x=1717683220;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=2RmGtTQnZzvPifE6zXvLg0lxstrCPOjEMD/MYGGcG68=;
 b=XhV01PmZGefFsRxGbtHqcjwuJDZ8R0TJfcp4IpO7FiQr6hNDVBSMa4bI8cUoCKy/Aq
 /Eo2tD1cJYPtXI4Gm96l+p8tjKonR0LC09wtaq0srXQ5ms7EW2kG4ZssUeuQ2HvoRO2U
 iEu9MRMX09RLJybuV3Sxa6KxJ0QAvTL4wb+qP8kVv+SXeydTS4OhLcyNDAjEYjnH0jVC
 AHz2F9pJHKlLGAhe3AzbzFQcefXtrZKJVwQvUTu4iqDMHgF6OzYTDyM8Qfu09LwgfV/z
 z4Rxoj8V9UeCncgE1pkUl7nfIYjws3RSvyaRcK+CuEaze46lsGdO96br4t7+7hmKwSQy
 uQ0w==
X-Gm-Message-State: AOJu0YwiB4ide5xgsPWbHk6P3cdjPLD3Sbc3b4SBoD+s51Zg2wGsBnj1
 fcuTuDYRPS91o3K6pLnFX7bkuONNaP8uA5m+EfkublIqTvmb+WkUHlDEvqVAnsn8eDyUbphOhFP
 0FJwsk+pU40i05fkp/u3VPD0I4veTqcepEeHoYC3w8cWgburCPhJz5OLKxDkjT6rmRajxebaXgJ
 k=
X-Received: by 2002:a05:600c:470a:b0:41a:e995:b915 with SMTP id
 5b1f17b1804b1-421278130cbmr22006625e9.1.1717078420092; 
 Thu, 30 May 2024 07:13:40 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IHQ0I60k5oJ2FBSgK6NyTfJbZnye0qDUYjetpvgg4pk9sfxVfH8x2phixAGtMJC4AeyOzckBA==
X-Received: by 2002:a05:600c:470a:b0:41a:e995:b915 with SMTP id
 5b1f17b1804b1-421278130cbmr22006545e9.1.1717078419831; 
 Thu, 30 May 2024 07:13:39 -0700 (PDT)
Received: from lungo.lan.mkukri.xyz ([2a01:4b00:d111:4800::4668])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4212706c46fsm26284395e9.28.2024.05.30.07.13.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 30 May 2024 07:13:39 -0700 (PDT)
From: Mate Kukri <mate.kukri@canonical.com>
To: grub-devel@gnu.org
Cc: Mate Kukri <mate.kukri@canonical.com>
Subject: [PATCH v2 10/10] efi: Disallow fallback to legacy Linux loader when
 shim says NX is required.
Date: Thu, 30 May 2024 15:12:42 +0100
Message-Id: <20240530141241.369886-11-mate.kukri@canonical.com>
X-Mailer: git-send-email 2.39.2
In-Reply-To: <20240530141241.369886-1-mate.kukri@canonical.com>
References: <20240530141241.369886-1-mate.kukri@canonical.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=185.125.188.123;
 envelope-from=mate.kukri@canonical.com;
 helo=smtp-relay-internal-1.canonical.com
X-Spam_score_int: -39
X-Spam_score: -4.0
X-Spam_bar: ----
X-Spam_report: (-4.0 / 5.0 requ) BAYES_00=-1.9, DKIM_INVALID=0.1,
 DKIM_SIGNED=0.1, RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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

U2lnbmVkLW9mZi1ieTogTWF0ZSBLdWtyaSA8bWF0ZS5rdWtyaUBjYW5vbmljYWwuY29tPgotLS0K
IGdydWItY29yZS9sb2FkZXIvZWZpL2xpbnV4LmMgfCA0MSArKysrKysrKysrKysrKysrKysrKysr
KysrKysrKysrLS0tLS0KIDEgZmlsZSBjaGFuZ2VkLCAzNiBpbnNlcnRpb25zKCspLCA1IGRlbGV0
aW9ucygtKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9sb2FkZXIvZWZpL2xpbnV4LmMgYi9ncnVi
LWNvcmUvbG9hZGVyL2VmaS9saW51eC5jCmluZGV4IDk5MzY1NTM2YS4uZTQ0NjkyYzkyIDEwMDY0
NAotLS0gYS9ncnViLWNvcmUvbG9hZGVyL2VmaS9saW51eC5jCisrKyBiL2dydWItY29yZS9sb2Fk
ZXIvZWZpL2xpbnV4LmMKQEAgLTQ1MCw2ICs0NTAsMzUgQEAgZ3J1Yl9jbWRfaW5pdHJkIChncnVi
X2NvbW1hbmRfdCBjbWQgX19hdHRyaWJ1dGVfXyAoKHVudXNlZCkpLAogICByZXR1cm4gZ3J1Yl9l
cnJubzsKIH0KIAorI2RlZmluZSBHUlVCX01PS19QT0xJQ1lfTlhfUkVRVUlSRUQgICAweDEKKwor
c3RhdGljIGludAorZ3J1Yl9lZmlfY2hlY2tfbnhfcmVxdWlyZWQgKHZvaWQpCit7CisgIGdydWJf
ZWZpX3N0YXR1c190IHN0YXR1czsKKyAgZ3J1Yl9ndWlkX3QgZ3VpZCA9IEdSVUJfRUZJX1NISU1f
TE9DS19HVUlEOworICBncnViX3NpemVfdCBtb2tfcG9saWN5X3N6ID0gMDsKKyAgY2hhciAqbW9r
X3BvbGljeSA9IE5VTEw7CisgIGdydWJfdWludDMyX3QgbW9rX3BvbGljeV9hdHRycyA9IDA7CisK
KyAgc3RhdHVzID0gZ3J1Yl9lZmlfZ2V0X3ZhcmlhYmxlX3dpdGhfYXR0cmlidXRlcyAoIk1va1Bv
bGljeSIsICZndWlkLAorICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAmbW9rX3BvbGljeV9zeiwKKyAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgKHZvaWQgKiopJm1va19wb2xpY3ksCisgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICZtb2tfcG9saWN5X2F0dHJzKTsKKyAg
aWYgKHN0YXR1cyA9PSBHUlVCX0VGSV9OT1RfRk9VTkQgfHwKKyAgICAgIG1va19wb2xpY3lfc3og
PT0gMCB8fAorICAgICAgbW9rX3BvbGljeSA9PSBOVUxMKQorICAgIHJldHVybiAxOworCisgIGlm
IChtb2tfcG9saWN5X3N6ICE9IDEgfHwKKyAgICAgIChtb2tfcG9saWN5WzBdICYgR1JVQl9NT0tf
UE9MSUNZX05YX1JFUVVJUkVEKSB8fAorICAgICAgKG1va19wb2xpY3lfYXR0cnMgIT0gKEdSVUJf
RUZJX1ZBUklBQkxFX0JPT1RTRVJWSUNFX0FDQ0VTUyB8CisgICAgICAgICAgICAgICAgICAgICAg
ICAgICBHUlVCX0VGSV9WQVJJQUJMRV9SVU5USU1FX0FDQ0VTUykpKQorICAgIHJldHVybiAxOwor
CisgIHJldHVybiAwOworfQorCiBzdGF0aWMgZ3J1Yl9lcnJfdAogZ3J1Yl9jbWRfbGludXggKGdy
dWJfY29tbWFuZF90IGNtZCBfX2F0dHJpYnV0ZV9fICgodW51c2VkKSksCiAJCWludCBhcmdjLCBj
aGFyICphcmd2W10pCkBAIC00NzIsMjEgKzUwMSwyMyBAQCBncnViX2NtZF9saW51eCAoZ3J1Yl9j
b21tYW5kX3QgY21kIF9fYXR0cmlidXRlX18gKCh1bnVzZWQpKSwKIAogICBrZXJuZWxfc2l6ZSA9
IGdydWJfZmlsZV9zaXplIChmaWxlKTsKIAotICBpZiAoZ3J1Yl9hcmNoX2VmaV9saW51eF9sb2Fk
X2ltYWdlX2hlYWRlciAoZmlsZSwgJmxoKSAhPSBHUlVCX0VSUl9OT05FKQogI2lmICFkZWZpbmVk
KF9faTM4Nl9fKSAmJiAhZGVmaW5lZChfX3g4Nl82NF9fKQorICBpZiAoZ3J1Yl9hcmNoX2VmaV9s
aW51eF9sb2FkX2ltYWdlX2hlYWRlciAoZmlsZSwgJmxoKSAhPSBHUlVCX0VSUl9OT05FKQogICAg
IGdvdG8gZmFpbDsKICNlbHNlCi0gICAgZ290byBmYWxsYmFjazsKLQotICBpZiAoIWluaXRyZF91
c2VfbG9hZGZpbGUyKQorICBpZiAoZ3J1Yl9hcmNoX2VmaV9saW51eF9sb2FkX2ltYWdlX2hlYWRl
ciAoZmlsZSwgJmxoKSAhPSBHUlVCX0VSUl9OT05FIHx8CisgICAgICAhaW5pdHJkX3VzZV9sb2Fk
ZmlsZTIpCiAgICAgeworICAgICAgLyogV2UgY2Fubm90IHVzZSB0aGUgbGVnYWN5IGxvYWRlciB3
aGVuIE5YIGlzIHJlcXVpcmVkICovCisgICAgICBpZiAoZ3J1Yl9lZmlfY2hlY2tfbnhfcmVxdWly
ZWQoKSkKKyAgICAgICAgZ290byBmYWlsOworCiAgICAgICAvKgogICAgICAgICogVGhpcyBpcyBh
IEVGSSBzdHViIGltYWdlIGJ1dCBpdCBpcyB0b28gb2xkIHRvIGltcGxlbWVudCB0aGUgTG9hZEZp
bGUyCiAgICAgICAgKiBiYXNlZCBpbml0cmQgbG9hZGluZyBzY2hlbWUsIGFuZCBMaW51eC94ODYg
ZG9lcyBub3Qgc3VwcG9ydCB0aGUgRFQKICAgICAgICAqIGJhc2VkIG1ldGhvZCBlaXRoZXIuIFNv
IGZhbGwgYmFjayB0byB0aGUgeDg2LXNwZWNpZmljIGxvYWRlciB0aGF0CiAgICAgICAgKiBlbnRl
cnMgTGludXggaW4gRUZJIG1vZGUgYnV0IHdpdGhvdXQgZ29pbmcgdGhyb3VnaCBpdHMgRUZJIHN0
dWIuCiAgICAgICAgKi8KLWZhbGxiYWNrOgogICAgICAgZ3J1Yl9maWxlX2Nsb3NlIChmaWxlKTsK
ICAgICAgIHJldHVybiBncnViX2NtZF9saW51eF94ODZfbGVnYWN5IChjbWQsIGFyZ2MsIGFyZ3Yp
OwogICAgIH0KLS0gCjIuMzkuMgoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpo
dHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
