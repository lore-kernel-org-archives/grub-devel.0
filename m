Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id CF28CCAC597
	for <grub-devel@archiver.kernel.org>; Mon, 15 Sep 2025 09:11:28 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uy5DM-0003so-Ti; Mon, 15 Sep 2025 05:09:37 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1uy5DF-0003rY-RB
 for grub-devel@gnu.org; Mon, 15 Sep 2025 05:09:30 -0400
Received: from mail-wr1-x42f.google.com ([2a00:1450:4864:20::42f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1uy5D3-0005Op-C9
 for grub-devel@gnu.org; Mon, 15 Sep 2025 05:09:28 -0400
Received: by mail-wr1-x42f.google.com with SMTP id
 ffacd0b85a97d-3eb0a50a4c3so386050f8f.1
 for <grub-devel@gnu.org>; Mon, 15 Sep 2025 02:09:11 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1757927349; x=1758532149; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=JrCO5bkKkqhs6h0iCV6wh/FZ+V9FWNN6l/Xiul6BXQY=;
 b=J+lLsdRI6h/+j4GfEH1WanYZxhsKkcWlGCEqFDQf6luZSd+cEiqnLof7pnCBAC0kYt
 +jSuFko3FBaJW6kS2OmcPTEMYkZ3MiUAZdFjNgpJLRwwwbRNXZBj5uOxLXEm8M0Ha0tY
 c+aVBzkkQdHR0lPLcWBm4ixP0QB3c+3o2baapIfSZP1lrr4DHaHXaF4rmhk5RwlRFehN
 T3tjOkrd+le0A/XqyY+dBtx8irR+FQ8lZuBSmhhkr7s6hHT8qjh60CxzzONDGZowKr4E
 BUfyYnjb8l9cLE996bHnHGoucT5TYTAlXu559m3zXeiojYxtPdEf/In/jmeMc17gjAvA
 hfLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1757927349; x=1758532149;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=JrCO5bkKkqhs6h0iCV6wh/FZ+V9FWNN6l/Xiul6BXQY=;
 b=uOO3B2n5a8iqJfQlE64C6GzLMI+xRYirtINRrCfwDfoAV7YhAVCDkv14R/fm9H8gOj
 TRCarUUEZclcnMf/ZMv3HEN2n9nmj8TiC8AKV3Mb0pwe+WO8hyg0sI4NQdaxl7/ctWuR
 D3+pL7yw4UDKCzGIOxPzuD0L6U5esAqGRkMqFELb4r9gRngpg6y+ksabF1tMYchNwJLC
 3gTWb6yOu3/BwBv3gpv7rtqSmDzrWE2oXt26rSh/qocM/dSntFOQIw5vR4l68KEu7yYn
 iQ/yPI8JmL+OyaHGW/J70mVM07twrR7jDU8eO1IJc2fXCmM5b/8GxnrSVFBP8QB35lVg
 Yf3Q==
X-Gm-Message-State: AOJu0YwNP2xo6aj54JKnCQ8G9qsv1HZ6hq+WrFzf8cjLdIwarVoNLWA+
 kvaxzbLa24xFgqrlrhVb7Nge1/a+MkLu+Peu7Gk3amhKp1twJs9SxDuC8w+obvHDtvWzOhaCBzt
 ww3wI
X-Gm-Gg: ASbGncsWJ1Mw3boeKkklLRh8vUZw0wPyXsv4i3gKzBtROELS9iANBB60VMH2pZ9wdoK
 nMub0NSmCizC8CvsZVmsDQo457sBT9B/3UIFl9h2K9VNTjKhO/RxyZ2MljEQgjMmCTuOw2Fu9Iv
 pHxcUYaaOAKxhoiNiEbWg32zFtsLS5FF1hNpt502/f8mypK5QxFOb6xvsxYHhaYXPv+pYQ6nkal
 F+yGmpHMHDGd+6/9cgFhZNW3UZQkn+qqrWLakRakCAMR2QK/mx/0N7r8bBKrkEgdh+Q+3vpx56Q
 Df7Eh5CcU1kwY9ALRF+D2FdiFXUJTczY+ZSAuE0Jdf3LjvR6QeXx4XfTA/md2EXkasairBDehhg
 Sd/LQ88nF6/FbjBdVrAUJpyn/7BRxbz+es0oNOozGrYC6kXiRdQhju8xDhO8Or+jxZftKCOPp4E
 M4dyNmJ6X7H4fI9H6IjySB1z2/Tg==
X-Google-Smtp-Source: AGHT+IGR1lkRUYcryVcjqewYj6Inb7Vqj92WBQEN4e54Nm30aIG3wbEMX5tH/s8VirdkeZzZvtZnlw==
X-Received: by 2002:a05:6000:1886:b0:3ea:c893:95a7 with SMTP id
 ffacd0b85a97d-3eac8939a55mr1801130f8f.31.1757927348879; 
 Mon, 15 Sep 2025 02:09:08 -0700 (PDT)
Received: from localhost
 (2001-b011-300c-1db4-7e57-58ff-fec7-948b.dynamic-ip6.hinet.net.
 [2001:b011:300c:1db4:7e57:58ff:fec7:948b])
 by smtp.gmail.com with UTF8SMTPSA id
 d9443c01a7336-267a5b097f6sm8994235ad.11.2025.09.15.02.09.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 15 Sep 2025 02:09:08 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v2 6/9] util/grub-editenv: wire list_variables to optional
 fs_envblk
Date: Mon, 15 Sep 2025 17:08:45 +0800
Message-ID: <20250915090848.131937-7-mchang@suse.com>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20250915090848.131937-1-mchang@suse.com>
References: <20250915090848.131937-1-mchang@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::42f;
 envelope-from=mchang@suse.com; helo=mail-wr1-x42f.google.com
X-Spam_score_int: -16
X-Spam_score: -1.7
X-Spam_bar: -
X-Spam_report: (-1.7 / 5.0 requ) BAYES_00=-1.9, DKIM_INVALID=0.1,
 DKIM_SIGNED=0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
From: Michael Chang via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Michael Chang <mchang@suse.com>, Neal Gompa <ngompa13@gmail.com>,
 Marta Lewandowska <mlewando@redhat.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

VGhpcyBwYXRjaCB1cGRhdGVzIGxpc3RfdmFyaWFibGVzIHNvIHRoYXQgaXQgYWxzbyBwcmludHMg
ZW50cmllcyBmcm9tCnRoZSBleHRlcm5hbCBlbnZpcm9ubWVudCBibG9jayB3aGVuIG9uZSBpcyBw
cmVzZW50LiBUaGUgZnVuY3Rpb24gZmlyc3QKbGlzdHMgYWxsIHZhcmlhYmxlcyBmcm9tIHRoZSBm
aWxlIGJhc2VkIGVudmJsaywgdGhlbiBpdGVyYXRlcyBvdmVyIHRoZQpleHRlcm5hbCBlbnZibGsg
YW5kIHByaW50cyB0aG9zZSBhcyB3ZWxsLgoKVGhlIG91dHB1dCBmb3JtYXQgcmVtYWlucyB0aGUg
c2FtZSBhcyBiZWZvcmUuIFRoZSBjaGFuZ2UgbWFrZXMgaXQKcG9zc2libGUgdG8gaW5zcGVjdCB2
YXJpYWJsZXMgcmVnYXJkbGVzcyBvZiB3aGV0aGVyIHRoZXkgYXJlIHN0b3JlZCBpbgp0aGUgZmls
ZSBlbnZibGsgb3IgaW4gdGhlIHJlc2VydmVkIGJsb2NrLgoKU2lnbmVkLW9mZi1ieTogTWljaGFl
bCBDaGFuZyA8bWNoYW5nQHN1c2UuY29tPgotLS0KIHV0aWwvZ3J1Yi1lZGl0ZW52LmMgfCA3ICsr
KysrKysKIDEgZmlsZSBjaGFuZ2VkLCA3IGluc2VydGlvbnMoKykKCmRpZmYgLS1naXQgYS91dGls
L2dydWItZWRpdGVudi5jIGIvdXRpbC9ncnViLWVkaXRlbnYuYwppbmRleCA1ZmUyNDBjNDIuLjQz
Yzg3YWE3MyAxMDA2NDQKLS0tIGEvdXRpbC9ncnViLWVkaXRlbnYuYworKysgYi91dGlsL2dydWIt
ZWRpdGVudi5jCkBAIC0zMzUsMTAgKzMzNSwxNyBAQCBzdGF0aWMgdm9pZAogbGlzdF92YXJpYWJs
ZXMgKGNvbnN0IGNoYXIgKm5hbWUpCiB7CiAgIGdydWJfZW52YmxrX3QgZW52YmxrOworICBncnVi
X2VudmJsa190IGVudmJsa19mcyA9IE5VTEw7CiAKICAgZW52YmxrID0gb3Blbl9lbnZibGtfZmls
ZSAobmFtZSk7CisgIGdydWJfZW52YmxrX2l0ZXJhdGUgKGVudmJsaywgJmVudmJsa19mcywgcmVh
ZF9lbnZibGtfZnMpOwogICBncnViX2VudmJsa19pdGVyYXRlIChlbnZibGssIE5VTEwsIHByaW50
X3Zhcik7CiAgIGdydWJfZW52YmxrX2Nsb3NlIChlbnZibGspOworICBpZiAoZW52YmxrX2ZzICE9
IE5VTEwpCisgICAgeworICAgICAgZ3J1Yl9lbnZibGtfaXRlcmF0ZSAoZW52YmxrX2ZzLCBOVUxM
LCBwcmludF92YXIpOworICAgICAgZ3J1Yl9lbnZibGtfY2xvc2UgKGVudmJsa19mcyk7CisgICAg
fQogfQogCiBzdGF0aWMgdm9pZAotLSAKMi41MS4wCgoKX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZl
bEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2
ZWwK
