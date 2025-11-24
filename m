Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E0F5ECFD31C
	for <grub-devel@archiver.kernel.org>; Mon, 24 Nov 2025 09:40:48 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vNT3c-0007be-7R; Mon, 24 Nov 2025 04:40:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <radoslav.kolev@suse.com>)
 id 1vNT3B-0007TG-Gn
 for grub-devel@gnu.org; Mon, 24 Nov 2025 04:40:09 -0500
Received: from mail-wm1-x332.google.com ([2a00:1450:4864:20::332])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <radoslav.kolev@suse.com>)
 id 1vNT38-000880-Br
 for grub-devel@gnu.org; Mon, 24 Nov 2025 04:40:00 -0500
Received: by mail-wm1-x332.google.com with SMTP id
 5b1f17b1804b1-4777771ed1aso26418965e9.2
 for <grub-devel@gnu.org>; Mon, 24 Nov 2025 01:39:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1763977196; x=1764581996; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=FAScd7ah99bEgz+i5bW3tqgjkgh6Gu1sAvjI3VBajak=;
 b=JccO20P9UvG8uYXlJLojHr/wP72kHgpjPZxEKFSsoZDswkmvxP0OD4ytY306QycoeJ
 vOWXllpmznhkXHZBJSlR2t5oKbgKTIWQ//xw5GlnUtB89KbSgUAUBp/oDnK4lDdvYQFq
 9xrYpa/gwHV8HdOJEscHzHPaOU57z1TzpNKFla4paIrAptdCLB0VKrSs5tDeLAVVO8Ca
 rm+HKqR25HHE+BUbUe/7PKQR0sNIGEpTv4yIGZIQ83MLKxIfLH/XoGqBGI6VPj7PF2xb
 enZLaCJrOD5Q1lUYMONaXuwQSJirOCUy6AUgM+Ezpj6G/UohCfFOXsbdU1Q+Jxo14ytb
 FBUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1763977196; x=1764581996;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=FAScd7ah99bEgz+i5bW3tqgjkgh6Gu1sAvjI3VBajak=;
 b=NBGmedaqgiSWPc8/n8ShCWV6c8EFqq4j6yquBWxEGuwh6JwbDiDTW6GQn45d3ZEHdZ
 ZmB8SOsenH2zyjich/nxrGAaK3/GYICWv0797uU/htslxhf2EW7L8Np/qdcHm7b170V5
 M3HYWqhstzAehqu/lAK/VDjufBJnsuy/hXAyC7X3eTv75lmGnAjIvnUr0NcI2DT0rE1b
 a/tyc2kbVjSXseqwXPegBgdcsEEmphUcshWpKBohMhHjmzIc0V5eNEJtY3d506vVRYS4
 yrnQdeMKaah04+zfCqRJo7uzEHSk59oWuDpn9W5RqN3uuJExLTVTxfapY1DlmzH4R1PP
 QGPA==
X-Gm-Message-State: AOJu0YwLld4xI7EXUUJBzMnokG9GVJTxsGRmpwoEHfT1mgYo2qHsxGlG
 oGoNtE8uMtoJujpsEw9XNJRRhH6Y8OsPLtE/1MBEkIvyhu5D20QGZQbTxVQUiM/pQShk5AunCBa
 S2GDH
X-Gm-Gg: ASbGnctncfb+HeEMzHZgkS5uaIHA9QpNR3rcbbPKVgaeCs3lsHG8pJ3HiYq13SDLMcG
 s4JmsjAvlA+4X5wO3+OsNkSaIBRqSYotzGpyqvwM8W44HOUgqypj5Xv1Zb4++Whs42LZ7tlqGId
 Qj4ihyfMPuDROdCKCpdtby5ESeVabTAVfHpFIuSbZINvOFQ89hUJa7SiJap0qREDlMLmbUBJYX6
 wrcX9KeAX41LqSmH8HM5B2K3TjBGMw6VIj9UxY7uZf+uTPKeHkajwgP1wmAiINSsQelzJPSBWqB
 xZk6niA7FXkApXDIReWwNDQ3/rMwYVmdcFmF0TQ5Qs1cxao7NrHrcSgcTmbl5sTdbdOxJUlG2o3
 SOyzxWV1fPAkklG+3UJrxDk9T6eChkje792JjY+9ijzgNOu6EPKeccglw3/Kc+1DWQvPa7UfFhW
 +tpdP/0F+wCPQeFDOQUJI/qGhxxNXsqQ==
X-Google-Smtp-Source: AGHT+IGvBV/DsS9W836Xf5pDpCBBrUyAZshlKmFP1ynCFHAy7LA8Y8hC8qyZJNazPkFheqRKLsSCtQ==
X-Received: by 2002:a05:600c:4f88:b0:46e:506b:20c5 with SMTP id
 5b1f17b1804b1-477c01c0c9cmr96857095e9.26.1763977195848; 
 Mon, 24 Nov 2025 01:39:55 -0800 (PST)
Received: from localhost.localdomain ([46.232.155.125])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-477a9dfd643sm142702435e9.14.2025.11.24.01.39.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 24 Nov 2025 01:39:55 -0800 (PST)
To: grub-devel@gnu.org
Subject: [PATCH v2 0/5] blsuki: fix misc comments/issues
Date: Mon, 24 Nov 2025 11:39:42 +0200
Message-ID: <20251124093947.4040532-1-radoslav.kolev@suse.com>
X-Mailer: git-send-email 2.51.1
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::332;
 envelope-from=radoslav.kolev@suse.com; helo=mail-wm1-x332.google.com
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
Cc: Radoslav Kolev <radoslav.kolev@suse.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

QSBudW1iZXIgb2Ygc21hbGwgZml4ZXMgdG8gY29tbWVudHMvZGVzY3JpcHRpb24gaW4gdGhlIGJs
c3VraSBjb21tYW5kLgpBbHNvIGFkZCBhIGNoZWNrIHRoYXQgbm8gYXJndW1lbnRzIGFyZSBzdXBw
bGllZCAobm9uZSBhcmUgZXhwZWN0ZWQpIGFuZAppZiBhbnkgYXJlIGZvdW5kIGRpc3BsYXkgYW4g
ZXJyb3IgaW5zdGVhZCBvZiBpZ25vcmluZyB0aGVtIHNpbGVudGx5LgoKVGhlIG9ubHkgY2hhbmdl
IGluIGJlaGF2aW91ciBpcyBpbiB0aGUgZmFsbGJhY2sgY2FzZSBmb3IgYmxzY2ZnLCB3aGVyZQpj
dXJyZW50bHkgaXQgYWx3YXlzIGZhbGxzIGJhY2sgdG8gdGhlIGRldmljZSBwb2ludGVkIGJ5ICRy
b290LCBldmVuIGlmIAphbm90aGVyIG9uZSB3YXMgc3BlY2lmaWVkIHZpYSB0aGUgLXAgb3B0aW9u
LgoKdjI6IAogKiBNb3ZlZCB0aGUgbm8gYXJndW1lbnRzIGNoZWNrIHRvIGNhbGxlciBmdW5jdGlv
bnMKICogQWRkZWQgZGVzY3JpcHRpb24gb2YgdHlwZSBmaXggaW4gcGF0Y2ggIzEKClJhZG9zbGF2
IEtvbGV2ICg1KToKICBibHN1a2k6IGZpeCB0eXBvIGluIGVudHJ5IHBhcmFtZXRlciBkZXNjcmlw
dGlvbgogIGJsc3VraTogZml4IGJsc2NmZyBjb21tYW5kIHN1bW1hcnkKICBibHN1a2k6IHVzZSBz
cGVjaWZpZWQgZGV2aWNlIGluIGNhc2Ugb2YgZmFsbGJhY2sKICBibHN1a2k6IGZpeCBkZWZhdWx0
IGxvY2F0aW9uIGluIGNvbW1tZW50IHRvIC9sb2FkZXIvZW50cmllcwogIGJsc3VraTogZXJyb3Ig
b3V0IGlmIHVuZXhwZWN0ZWQgYXJndW1lbnRzIGFyZSBzdXBwbGllZAoKIGdydWItY29yZS9jb21t
YW5kcy9ibHN1a2kuYyB8IDE2ICsrKysrKysrKystLS0tLS0KIDEgZmlsZSBjaGFuZ2VkLCAxMCBp
bnNlcnRpb25zKCspLCA2IGRlbGV0aW9ucygtKQoKLS0gCjIuNTEuMQoKCl9fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0
CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5m
by9ncnViLWRldmVsCg==
