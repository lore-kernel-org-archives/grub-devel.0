Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E2230D78784
	for <grub-devel@archiver.kernel.org>; Fri, 19 Dec 2025 14:26:02 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vWbQZ-0006LU-21; Fri, 19 Dec 2025 09:25:55 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <radoslav.kolev@suse.com>)
 id 1vWbQ3-0006Cn-A9
 for grub-devel@gnu.org; Fri, 19 Dec 2025 09:25:28 -0500
Received: from mail-wm1-x336.google.com ([2a00:1450:4864:20::336])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <radoslav.kolev@suse.com>)
 id 1vWbQ1-00034N-Ra
 for grub-devel@gnu.org; Fri, 19 Dec 2025 09:25:23 -0500
Received: by mail-wm1-x336.google.com with SMTP id
 5b1f17b1804b1-4779cb0a33fso18766935e9.0
 for <grub-devel@gnu.org>; Fri, 19 Dec 2025 06:25:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1766154318; x=1766759118; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=SLqF3Y0zMObI2NuEv7MQdpm/SK7JorSVM4n0RREEnhg=;
 b=YW9gq4wy23WBbxaectgJIjA+/Rzj2sQ+mXTWSShTntgMP/P3oGDBQfLVtRnRB16Y/u
 suVJSh0shQ4T+iYm1IBM36drqUEEFbMRo6FPFbQ7HRhvr4qAmvF/LzkkGAD6qaM+LlYH
 xk8qye40xbBXYmdOkD8L2fMZzxd0EGERW/6WqgUM3aXg5JK4/Gu3Bgd/q5xU3z0y3DrB
 0uOG4xTLz/zQ95DxEZHvGGnLZVuh4oNwgHPMcXiX+KRPbJ1w5lbA5b66u8kX5krcEYhR
 0DJzHAHCnjXmSMqPAd7VNMj5JJVGBnvYoRhC+6Fo1hz8k+w/GL6iifzkVUwWhWRse/0F
 W5cg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1766154318; x=1766759118;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to;
 bh=SLqF3Y0zMObI2NuEv7MQdpm/SK7JorSVM4n0RREEnhg=;
 b=WVC57NoKnv+rLSwxLy1EV8ZjVpR7/H5FofsyU8Gu0Jx6+Sph5bim/LwJupc5ftKvk9
 3CEnc66D6VpG7l55Qoeeq7VEAT89+P9CqWwdz1EjKWD8I1elItQl5P6I4rIExueWU2Gv
 DsSJzkZ2u3Pl8+hbuLd21EU/AgqNgo3gPS0HYo1AwiTd473cZGuTRxnXReSHlzG5zcx8
 MjeFUgvm/XYYp5jQnCBpdIwPAjVjE/raxgryGkeT2wafPLiW7EJ9nx0ZlB99SfZM4/IV
 BbCp0CkNtr75rOFcJcYogsd0OTMvdwDG5qubPCUdg35wplbmwtm0Rwa+37gusvdWubn9
 B39g==
X-Gm-Message-State: AOJu0Yw0OZ5VR/oVf5gkylD/Lq7H495CVlojxGkSitrX5nyzBi04icI9
 YlZGjW1Nu/f9j5bArUNo2LGcWSITKK/kRcd9Uvkamke7Xx7BhxPj8djctyKMFetrjtPqbdyOilx
 nWDh2
X-Gm-Gg: AY/fxX6hbNckPoHQYCQK7XMYkYbUsR/ZstaJeXk46Mbb2DxbAQ+oBfWAUNUNw1Hfmn2
 Zmu56m/cen6KDlK6ZU2lsCuQoq6xZHnKRgfqmMSrROTqC1MiH8i+4aEF/DBc8Y+d6nWQPcpUs2N
 GZlKMgOc3+JHopGFUXu9KpGsIELM+YJ+evyQwvnEkqsDdyczMlMF4g2tKord3g+wsNYAjxszfB8
 d4xceQrsL2ZWyd6cNLzX+DcG/9bmNbINEGivUYn5NV5uSLlsiAUT8n66QrzFJfP/LmjHjYFRCEC
 lbP3L/r4EiK51GhRsu/xwjEdwPtBWAno7lzZK/DaefrBIBBOqa6TQdRv4Cce/x5flH3RZ+KixcE
 h2TahERHT0j6WPzDwAUsdQQkO+Vnj5cwGP99+IXboPkJUh7P84FFj2YII1vuptkIr6ewWFGHv/C
 +iP4qX+3ZMS9T63VBDHXSkeWpr27QsJA==
X-Google-Smtp-Source: AGHT+IG8KEmeAcC8Orw2xUU0ZI3HSUX+j6rI7DKelGpCe1Te/qgtEgw9ILkFjXEItxvk+mb4CLKWRQ==
X-Received: by 2002:a05:600c:3504:b0:479:1a09:1c4a with SMTP id
 5b1f17b1804b1-47d195a50ecmr27536765e9.31.1766154318267; 
 Fri, 19 Dec 2025 06:25:18 -0800 (PST)
Received: from localhost.localdomain ([46.232.155.125])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-47be279c637sm93071735e9.11.2025.12.19.06.25.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 19 Dec 2025 06:25:17 -0800 (PST)
To: grub-devel@gnu.org
Subject: [PATCH v3 4/5] blsuki: fix default location in commment to
 /loader/entries
Date: Fri, 19 Dec 2025 16:25:02 +0200
Message-ID: <20251219142503.417995-5-radoslav.kolev@suse.com>
X-Mailer: git-send-email 2.51.1
In-Reply-To: <20251219142503.417995-1-radoslav.kolev@suse.com>
References: <20251219142503.417995-1-radoslav.kolev@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::336;
 envelope-from=radoslav.kolev@suse.com; helo=mail-wm1-x336.google.com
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
 bluca@debian.org, mate.kukri@canonical.com, julian.klode@canonical.com,
 dkiper@net-space.pl
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

U2lnbmVkLW9mZi1ieTogUmFkb3NsYXYgS29sZXYgPHJhZG9zbGF2LmtvbGV2QHN1c2UuY29tPgot
LS0KIGdydWItY29yZS9jb21tYW5kcy9ibHN1a2kuYyB8IDIgKy0KIDEgZmlsZSBjaGFuZ2VkLCAx
IGluc2VydGlvbigrKSwgMSBkZWxldGlvbigtKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9jb21t
YW5kcy9ibHN1a2kuYyBiL2dydWItY29yZS9jb21tYW5kcy9ibHN1a2kuYwppbmRleCBlOGU2YWVl
YmMuLmJmYzRlZjZkOCAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2NvbW1hbmRzL2Jsc3VraS5jCisr
KyBiL2dydWItY29yZS9jb21tYW5kcy9ibHN1a2kuYwpAQCAtMTIxMCw3ICsxMjEwLDcgQEAgYmxz
dWtpX2ZpbmRfZW50cnkgKHN0cnVjdCBmaW5kX2VudHJ5X2luZm8gKmluZm8sIGJvb2wgZW5hYmxl
X2ZhbGxiYWNrLCBlbnVtIGJsc3UKIAogICAgICAgLyoKICAgICAgICAqIElmIHdlIGFyZW4ndCBh
YmxlIHRvIGZpbmQgQkxTIGVudHJpZXMgaW4gdGhlIGRpcmVjdG9yeSBnaXZlbiBieSBpbmZvLT5k
aXJuYW1lLAotICAgICAgICogd2UgY2FuIGZhbGxiYWNrIHRvIHRoZSBkZWZhdWx0IGxvY2F0aW9u
ICIvYm9vdC9sb2FkZXIvZW50cmllcy8iIGFuZCBzZWUgaWYgd2UKKyAgICAgICAqIHdlIGNhbiBm
YWxsYmFjayB0byB0aGUgZGVmYXVsdCBsb2NhdGlvbiBvZiAiL2xvYWRlci9lbnRyaWVzLyIgYW5k
IHNlZSBpZiB3ZQogICAgICAgICogY2FuIGZpbmQgdGhlIGZpbGVzIHRoZXJlLiBJZiB3ZSBjYW4n
dCBmaW5kIFVLSSBlbnRyaWVzLCBmYWxsYmFjayB0bwogICAgICAgICogIi9FRkkvTGludXgiIG9u
IHRoZSBFRkkgc3lzdGVtIHBhcnRpdGlvbi4KICAgICAgICAqLwotLSAKMi41MS4xCgoKX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWls
aW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFu
L2xpc3RpbmZvL2dydWItZGV2ZWwK
