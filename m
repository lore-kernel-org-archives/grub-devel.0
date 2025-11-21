Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C177CCFC51D
	for <grub-devel@archiver.kernel.org>; Sat, 22 Nov 2025 07:08:45 +0000 (UTC)
Received: from [::1] (helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vMRt6-0001FQ-Qp; Fri, 21 Nov 2025 09:13:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <radoslav.kolev@suse.com>)
 id 1vMNnO-0005vU-Co
 for grub-devel@gnu.org; Fri, 21 Nov 2025 04:51:14 -0500
Received: from mail-wr1-x436.google.com ([2a00:1450:4864:20::436])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <radoslav.kolev@suse.com>)
 id 1vMNnM-0006Ro-SI
 for grub-devel@gnu.org; Fri, 21 Nov 2025 04:51:14 -0500
Received: by mail-wr1-x436.google.com with SMTP id
 ffacd0b85a97d-42b31c610fcso1558345f8f.0
 for <grub-devel@gnu.org>; Fri, 21 Nov 2025 01:51:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1763718671; x=1764323471; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=RvLtrBNqAMH5SQQwbnqMCEPNwuxNsJcf0gMLEDtttWU=;
 b=L+kN9ttlMzBdBn087VaGKBp6FhoIzVxAWKqU44633Y0FdRoLvXhRHaThCeRCaGOB0h
 o1ZFLa439xIV54rWHFhpCs2y/7DeNOi1j1ptB0YU3dTkqEO6sPzS+ENvYfHbJ1/S+/2u
 CceLMK6SpYBZlkZeHA++Spsro7g97DlGUnVUU7UkcgpsrDp2lDbDauNTpLCn5qR0ru8k
 CqdQT5XOfCvo9RihJhWkXV4xxuTFmjmasXt5cbv1lVhrQJ7wGlNq8lqKR60/K3vWZCwa
 bgm306cK0AoIVmM2XXSCgfCVSelLGTI1ENVXQO8fhRwK0LSj9lwbuhMLHAj4iTSXJKH8
 /1HQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1763718671; x=1764323471;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to;
 bh=RvLtrBNqAMH5SQQwbnqMCEPNwuxNsJcf0gMLEDtttWU=;
 b=jX4U/1TvklpPreKmCLwR/q7egalv/pol3EqRrKv/JseuMeqUfXEn8DodP7Zm8z5/dA
 H3sUwW8YDdVo/56eYU7Qf9hGtap0eu9rQPfeztTSt4/mCL0u8G7nxs5U3rEKCSrQyUn+
 LTUpH7LzzLfGQgb7nWtg0AVcrlzkEPa1qUiP0rYeYrvd+qZ0IUTVGaduh2R2WQI4BPhT
 +5ywbg1+u+RgpTJn1JM0KJOdvV/Wa14dk+GN0PwZioTi1H1oOyUcJJ82X4Up17JS1zBW
 SQzjm3vpbr5cmKds7C+l74yPE0oIQJp7Scv2L7m1IPq+ODFH/HaFF+nlIk8pR478X543
 OGYg==
X-Gm-Message-State: AOJu0Ywk6V/9fpWhhu4SlkhQkLPsHAwAMPix7Nf0FkevUEqoG5v8r2z+
 PyWfMAsshq4xLSZXAb0RSBskpg8ZCuS/Kbnou9yWiJOnctAMAk5srkr/5nqgumDy4Dc7t7NOEZq
 +6u/S
X-Gm-Gg: ASbGnctXshSFUzKdu4J5rcyAldgD3o6MOsKW71ITHuYQ9HDzxqXtCRg0G4wYqyoeC4v
 Ftg2vBQGmEsgVyphRGCB+MVDQnj4U6dd+cYjfJdvA3OQMs0nLl1nSpQzHDzbNIAPOY596u2aSOx
 LztHP31qwGRLyILTgXYApi0DWjqn+z3s9Q/FnF2BbIXs2LcJTkocyuUbLAp34gU8WZmQeOdSrhr
 aUOpez1Xy7sbSHN4pMhRqoZvV58RACMRsr/i0wR08htu9iVnVzKg36BfSTcggP7ns430PCbIKL2
 El0NwP378HRY7ECn1Ycgbw9nU9UFILsaRmIEzamLDf24chq+Sw8xEsYQU2UVL0v6SJGqz8HIXyc
 pVgzJAFrQuMq6D1BiXdXF5RP0QHVoOmy7xSn6tjZ7XdlFKns+uhVvpYwMcyu6AOHeu/1Und01UT
 G9sHHHhYbKD+04ljeTANvrEvXGEJLc7w==
X-Google-Smtp-Source: AGHT+IE1skzfsONcB/g1fituxPUIKT7MoeSo6XA4kCVx1bPule++mdJVd/DrHZ27ZRCY5+sumpc4cA==
X-Received: by 2002:a05:6000:2f86:b0:42b:32a0:3490 with SMTP id
 ffacd0b85a97d-42cc1d19ed4mr1520873f8f.49.1763718671019; 
 Fri, 21 Nov 2025 01:51:11 -0800 (PST)
Received: from localhost.localdomain ([46.232.155.125])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-42cb7fa35c2sm9255536f8f.25.2025.11.21.01.51.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 21 Nov 2025 01:51:10 -0800 (PST)
To: grub-devel@gnu.org
Subject: [PATCH 5/5] blsuki: error out if unexpected arguments are supplied
Date: Fri, 21 Nov 2025 11:50:52 +0200
Message-ID: <20251121095052.3585756-6-radoslav.kolev@suse.com>
X-Mailer: git-send-email 2.51.1
In-Reply-To: <20251121095052.3585756-1-radoslav.kolev@suse.com>
References: <20251121095052.3585756-1-radoslav.kolev@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::436;
 envelope-from=radoslav.kolev@suse.com; helo=mail-wr1-x436.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Fri, 21 Nov 2025 08:56:01 -0500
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

VGhpcyBjYW4gYmUgZXNwZWNpYWxseSBoZWxwZnVsLCBhcyB0aGUgRmVkb3JhIHZlcnNpb24gb2Yg
dGhlIGJsc2NmZwphY3R1YWxseSBtYWRlIHVzZSBvZiBhcmd1bWVudHMuIEluIGNhc2Ugb2Ygb2xk
IGNvbmZpZ3Mvc2NyaXB0cyB0aGUKbmV3IGltcGxlbWVudGF0aW9uIHdpbGwgbm93IGVycm9yIG91
dCBpbnN0ZWFkIG9mIGZhbGxpbmcgYmFjayB0bwpkZWZhdWx0cyBzaWxlbnRseS4KClNpZ25lZC1v
ZmYtYnk6IFJhZG9zbGF2IEtvbGV2IDxyYWRvc2xhdi5rb2xldkBzdXNlLmNvbT4KLS0tCiBncnVi
LWNvcmUvY29tbWFuZHMvYmxzdWtpLmMgfCAxMiArKysrKysrLS0tLS0KIDEgZmlsZSBjaGFuZ2Vk
LCA3IGluc2VydGlvbnMoKyksIDUgZGVsZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3Jl
L2NvbW1hbmRzL2Jsc3VraS5jIGIvZ3J1Yi1jb3JlL2NvbW1hbmRzL2Jsc3VraS5jCmluZGV4IDBm
ZDQ0NThlNi4uOTkxMWJjYmU4IDEwMDY0NAotLS0gYS9ncnViLWNvcmUvY29tbWFuZHMvYmxzdWtp
LmMKKysrIGIvZ3J1Yi1jb3JlL2NvbW1hbmRzL2Jsc3VraS5jCkBAIC0xNDA5LDcgKzE0MDksNyBA
QCBibHN1a2lfY3JlYXRlX2VudHJpZXMgKGJvb2wgc2hvd19kZWZhdWx0LCBib29sIHNob3dfbm9u
X2RlZmF1bHQsIGNoYXIgKmVudHJ5X2lkLAogfQogCiBzdGF0aWMgZ3J1Yl9lcnJfdAotYmxzdWtp
X2NtZCAoZ3J1Yl9leHRjbWRfY29udGV4dF90IGN0eHQsIGVudW0gYmxzdWtpX2NtZF90eXBlIGNt
ZF90eXBlKQorYmxzdWtpX2NtZCAoZ3J1Yl9leHRjbWRfY29udGV4dF90IGN0eHQsIGludCBhcmdj
LCBlbnVtIGJsc3VraV9jbWRfdHlwZSBjbWRfdHlwZSkKIHsKICAgZ3J1Yl9lcnJfdCBlcnI7CiAg
IHN0cnVjdCBncnViX2FyZ19saXN0ICpzdGF0ZSA9IGN0eHQtPnN0YXRlOwpAQCAtMTQyMCw2ICsx
NDIwLDggQEAgYmxzdWtpX2NtZCAoZ3J1Yl9leHRjbWRfY29udGV4dF90IGN0eHQsIGVudW0gYmxz
dWtpX2NtZF90eXBlIGNtZF90eXBlKQogICBib29sIHNob3dfbm9uX2RlZmF1bHQgPSBmYWxzZTsK
ICAgYm9vbCBhbGwgPSB0cnVlOwogICBlbnRyaWVzID0gTlVMTDsKKyAgaWYgKGFyZ2MgIT0gMCkK
KyAgICByZXR1cm4gZ3J1Yl9lcnJvciAoR1JVQl9FUlJfQkFEX0FSR1VNRU5ULCBOXygibm8gYXJn
dW1lbnRzIGV4cGVjdGVkLCBzZWUgLS1oZWxwIikpOwogCiAgIGlmIChzdGF0ZVswXS5zZXQpCiAg
ICAgcGF0aCA9IHN0YXRlWzBdLmFyZzsKQEAgLTE0NTQsMjAgKzE0NTYsMjAgQEAgYmxzdWtpX2Nt
ZCAoZ3J1Yl9leHRjbWRfY29udGV4dF90IGN0eHQsIGVudW0gYmxzdWtpX2NtZF90eXBlIGNtZF90
eXBlKQogfQogCiBzdGF0aWMgZ3J1Yl9lcnJfdAotZ3J1Yl9jbWRfYmxzY2ZnIChncnViX2V4dGNt
ZF9jb250ZXh0X3QgY3R4dCwgaW50IGFyZ2MgX19hdHRyaWJ1dGVfXyAoKHVudXNlZCkpLAorZ3J1
Yl9jbWRfYmxzY2ZnIChncnViX2V4dGNtZF9jb250ZXh0X3QgY3R4dCwgaW50IGFyZ2MsCiAJCSBj
aGFyICoqYXJncyBfX2F0dHJpYnV0ZV9fICgodW51c2VkKSkpCiB7Ci0gIHJldHVybiBibHN1a2lf
Y21kIChjdHh0LCBCTFNVS0lfQkxTX0NNRCk7CisgIHJldHVybiBibHN1a2lfY21kIChjdHh0LCBh
cmdjLCBCTFNVS0lfQkxTX0NNRCk7CiB9CiAKIHN0YXRpYyBncnViX2V4dGNtZF90IGJsc19jbWQ7
CiAKICNpZmRlZiBHUlVCX01BQ0hJTkVfRUZJCiBzdGF0aWMgZ3J1Yl9lcnJfdAotZ3J1Yl9jbWRf
dWtpIChncnViX2V4dGNtZF9jb250ZXh0X3QgY3R4dCwgaW50IGFyZ2MgX19hdHRyaWJ1dGVfXyAo
KHVudXNlZCkpLAorZ3J1Yl9jbWRfdWtpIChncnViX2V4dGNtZF9jb250ZXh0X3QgY3R4dCwgaW50
IGFyZ2MsCiAJCSBjaGFyICoqYXJncyBfX2F0dHJpYnV0ZV9fICgodW51c2VkKSkpCiB7Ci0gIHJl
dHVybiBibHN1a2lfY21kIChjdHh0LCBCTFNVS0lfVUtJX0NNRCk7CisgIHJldHVybiBibHN1a2lf
Y21kIChjdHh0LCBhcmdjLCBCTFNVS0lfVUtJX0NNRCk7CiB9CiAKIHN0YXRpYyBncnViX2V4dGNt
ZF90IHVraV9jbWQ7Ci0tIAoyLjUxLjEKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5v
cmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
