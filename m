Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 0385DC02187
	for <grub-devel@archiver.kernel.org>; Thu, 16 Jan 2025 12:26:32 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tYOwO-0002XK-Of; Thu, 16 Jan 2025 07:25:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <heinrich.schuchardt@canonical.com>)
 id 1tYOwD-0002Uh-Kj
 for grub-devel@gnu.org; Thu, 16 Jan 2025 07:25:29 -0500
Received: from smtp-relay-internal-0.canonical.com ([185.125.188.122])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <heinrich.schuchardt@canonical.com>)
 id 1tYOwB-00086D-EI
 for grub-devel@gnu.org; Thu, 16 Jan 2025 07:25:29 -0500
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id C18623F5B6
 for <grub-devel@gnu.org>; Thu, 16 Jan 2025 12:25:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1737030321;
 bh=ofcyHXxTR2VyFPgiJkHHnPV0pYjJ4oZLw3oUkOB0KEk=;
 h=From:To:Cc:Subject:Date:Message-ID:MIME-Version;
 b=cM8w1eMvKOQwNLG63OpikAyjx0SPV+M5f+zaeNO1FSaz8KJKnSsZFgmUBAdG0YEn0
 ey1CurlmScaQ+XA5qkVaBJzpfwvYa+CCKFYmZncFiDEUkwUIqHMLtbzWKnLrh/q6fM
 A2uVbjO4+8TeJ4GLsjaSbXrwuRh0Uz9B7Zb0dBjPo8LzFR+NIJBVpCXdmvGZAGb6DX
 0cqDzNwn1IzzV48JMVVM22UqapRCkyvfKGkZdt+JMWgk7if8sl3EZoYLPuvDBI8zQ7
 tv9laq3jqD7jI+NA1ggfRl/JsAI/ufFbHvR7vDC2lje7vcDRuEAAcWW6NlsQWALxGs
 zrXr81NERUWog==
Received: by mail-wr1-f71.google.com with SMTP id
 ffacd0b85a97d-385e2579507so408851f8f.1
 for <grub-devel@gnu.org>; Thu, 16 Jan 2025 04:25:21 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1737030321; x=1737635121;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=ofcyHXxTR2VyFPgiJkHHnPV0pYjJ4oZLw3oUkOB0KEk=;
 b=Ya4FZ7D6eS8w2hGLHMkLWApmSXt0jwbuuIhALSPcTSyGZDiHfOLlx86oTGQne6MYIC
 SPknTE/yjOYr53QWi7fV2OVsBteV0iVqvdPb3RN6AWB5i79dHOH6w7lmW242PHWwEyQz
 opJDvHm5oa6SGCwasaRlB588zwqj9q2qNL2WrP7Z+X91ugvFi8yVCH/CWW9Ir5Fll7Iv
 fWuU0rcHw/CQmL4ujnwIxfwzDYXpDIARINdmNoHmEgzVQTpCQ1DQID3/YOKqvptdyze2
 uw7Pgyas2cNif8j1G5UI6tfok/9EsgBDbq0/pvBC+AmUYi0ywl0vseeGquqP+nNJTdYj
 DDlQ==
X-Gm-Message-State: AOJu0YwFmvD4tDbDEZw2ohFW8hCXU5BWvJhuKVPiF1nkvPdu8Q2FFdgQ
 celc85RLsVmel4mctQoBj6GQjIEHRpw2o4FbPw6Stzfl7rjSxmKQab0g1E4x88B0lkv3alnxHuq
 GadLmZ3OV8snqYWbPhVIufTtrwtezi/gYrKEedlqRHQgG+O3DGCl5ivE0sZUkBPM0AOcZrURj
X-Gm-Gg: ASbGncuirfGYR8BaeIlgs/8gFh947yNx3U004kqOQ27Cv6cobgHDDbeGxZN4XNl/0wg
 OR/9WwN4mA1zXd5iQcNlPNWsuDKsQ/T+4uh+7DKbh00tbXMtuvfh7dSX4Zlx5U7ktDrpBVvIbgc
 EIoiy4gKH3guCt1Tibnu18Eojwl2Hyeyec0DJqdMDZzDzpg0swgf0eKx7gEWnvXbP1CxajUe55t
 jScX4T9Qpg++6tCVQsHTHw+vTwzcKD+OJkc8ug9VJYEoO2PaWU+kIyEU9ld1dOImGunj4LUzo/+
 BEeutTTGs75Z8A==
X-Received: by 2002:a05:6000:4107:b0:38b:e109:1e0d with SMTP id
 ffacd0b85a97d-38be1092010mr8333150f8f.49.1737030321406; 
 Thu, 16 Jan 2025 04:25:21 -0800 (PST)
X-Google-Smtp-Source: AGHT+IESXKI9E8MrMEhV1ZbFDGOysmgN/GINDHWO2KkIaqRhpcucb1hms5fBRwngU7T8wGesDQY2yw==
X-Received: by 2002:a05:6000:4107:b0:38b:e109:1e0d with SMTP id
 ffacd0b85a97d-38be1092010mr8333128f8f.49.1737030320935; 
 Thu, 16 Jan 2025 04:25:20 -0800 (PST)
Received: from localhost.localdomain ([2a02:3035:6e0:18b7:2225:e8f4:a4b5:e79])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-38a8e38c7aesm20742160f8f.53.2025.01.16.04.25.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 16 Jan 2025 04:25:20 -0800 (PST)
From: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
To: Daniel Kiper <daniel.kiper@oracle.com>
Cc: GRUB development <grub-devel@gnu.org>,
 Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
Subject: [PATCH 1/1] gdb: typo hueristic
Date: Thu, 16 Jan 2025 13:25:14 +0100
Message-ID: <20250116122514.211833-1-heinrich.schuchardt@canonical.com>
X-Mailer: git-send-email 2.47.1
MIME-Version: 1.0
Received-SPF: pass client-ip=185.125.188.122;
 envelope-from=heinrich.schuchardt@canonical.com;
 helo=smtp-relay-internal-0.canonical.com
X-Spam_score_int: -44
X-Spam_score: -4.5
X-Spam_bar: ----
X-Spam_report: (-4.5 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.093,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, SPF_HELO_NONE=0.001,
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

JXMvaHVlcmlzdGljL2hldXJpc3RpYy8KClNpZ25lZC1vZmYtYnk6IEhlaW5yaWNoIFNjaHVjaGFy
ZHQgPGhlaW5yaWNoLnNjaHVjaGFyZHRAY2Fub25pY2FsLmNvbT4KLS0tCiBncnViLWNvcmUvZ2Ri
X2hlbHBlci5weS5pbiB8IDIgKy0KIDEgZmlsZSBjaGFuZ2VkLCAxIGluc2VydGlvbigrKSwgMSBk
ZWxldGlvbigtKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9nZGJfaGVscGVyLnB5LmluIGIvZ3J1
Yi1jb3JlL2dkYl9oZWxwZXIucHkuaW4KaW5kZXggNWVkOWVhYjBmLi5hMmNhYjQxNmEgMTAwNjQ0
Ci0tLSBhL2dydWItY29yZS9nZGJfaGVscGVyLnB5LmluCisrKyBiL2dydWItY29yZS9nZGJfaGVs
cGVyLnB5LmluCkBAIC0xMCw3ICsxMCw3IEBAIGdkYi5wcm9tcHRfaG9vayA9IHByb21wdF9ob29r
CiAKIGNsYXNzIElzR3J1YkxvYWRlZCAoZ2RiLkZ1bmN0aW9uKToKICAgIiIiUmV0dXJuIDEgaWYg
R1JVQiBoYXMgYmVlbiBsb2FkZWQgaW4gbWVtb3J5LCBvdGhlcndpc2UgMC4KLVRoZSBodWVyaXN0
aWMgdXNlZCBpcyBjaGVja2luZyBpZiB0aGUgZmlyc3QgNCBieXRlcyBvZiB0aGUgbWVtb3J5IHBv
aW50ZWQKK1RoZSBoZXVyaXN0aWMgdXNlZCBpcyBjaGVja2luZyBpZiB0aGUgZmlyc3QgNCBieXRl
cyBvZiB0aGUgbWVtb3J5IHBvaW50ZWQKIHRvIGJ5IHRoZSBfc3RhcnQgc3ltYm9sIGFyZSBub3Qg
MC4gVGhpcyBpcyB0cnVlIGZvciBRRU1VIG9uIHRoZSBmaXJzdCBydW4KIG9mIEdSVUIuIFRoaXMg
bWF5IG5vdCBiZSB0cnVlIG9uIHBoeXNpY2FsIGhhcmR3YXJlLCB3aGVyZSBtZW1vcnkgaXMgbm90
CiBuZWNlc3NhcmlseSBjbGVhcmVkIG9uIHNvZnQgcmVzZXQuIFRoaXMgbWF5IG5vdCBhbHNvIGJl
IHRydWUgaW4gUUVNVSBvbgotLSAKMi40Ny4xCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBn
bnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
