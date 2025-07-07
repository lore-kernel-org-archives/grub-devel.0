Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B857DC83F0C
	for <grub-devel@archiver.kernel.org>; Mon,  7 Jul 2025 15:23:47 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uYngl-0008Pr-F7; Mon, 07 Jul 2025 11:23:27 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1uYnG8-0000gQ-DU
 for grub-devel@gnu.org; Mon, 07 Jul 2025 10:55:57 -0400
Received: from mail-wr1-x432.google.com ([2a00:1450:4864:20::432])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1uYnG1-0007fm-TX
 for grub-devel@gnu.org; Mon, 07 Jul 2025 10:55:54 -0400
Received: by mail-wr1-x432.google.com with SMTP id
 ffacd0b85a97d-3a588da60dfso2143192f8f.1
 for <grub-devel@gnu.org>; Mon, 07 Jul 2025 07:55:49 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1751900148; x=1752504948; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=vS4bBpMkVlhlb5wxPwdTrKh5ffwBTJml2W0QKtqrAAU=;
 b=NUrutGoSFxSzsj+dfogxFXlSVu7bZXGnUlrCnxpCanjD8wt0fUk5L+ZyP0Kw5ARPiZ
 lpuyaRxnnBe2UpOdcMtiG3VbNCESwI1rz2N9ekYkWRytMGPx64E9OVEyj7ACcwirDbQY
 pjzglU49nTMs313nfKPgY0QNuacLukILbVF+JCKfUiRsE5D+YwjBGtM1aA/QU41LSlGD
 I0Bi4Pf4D6oNVs6xXHGfmeEevIJR20kf/WHjFAlSyhDmxB5XVeJqVkgy7eWgOraMuD94
 VeW6wIzH7VwycgVvMVsfT7/goi7zJyYZti9YdOTfI9S5zhptp9EZtQVvkFxxMJdD57qp
 56Xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1751900148; x=1752504948;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=vS4bBpMkVlhlb5wxPwdTrKh5ffwBTJml2W0QKtqrAAU=;
 b=q/8tvZK7Fb9K9Hmp3lXA0LBMz+j16TgPF1e/xrFPZRgWR5hfUhaa6ZkXI5856oZqx9
 IM6Q/tMCExUgaOm1j8/73rTkhbG5O1S6H5Er/G95SSTnuAN3vTWL90VNCDZvArRSx+DK
 1OAvG3ncYdbZPfzTdAM8Y0P9TkpJ++6OkRWbcmwB+mVo076GN6mumxlay406QV5PmPc8
 OTd6dqIwN455z/yD/Hn15GQqtHm4sLDpiNtevKViEJqHAykYDQ1/ozw8M2Xz4cBhWu9x
 35nART97DKEhIx8DjxPJ5ypsNzKYdWlVEMqZnVYe5H5sz5MtHU2G/vlO7uUdzCdhTcgw
 mzaQ==
X-Gm-Message-State: AOJu0YzDce2rHR1VnnUPpAATmNBopfnG/ARyDNm9HaFZsBx/o2m+grZJ
 Wt+NtiaK+TYGLAQgDXD+dJCUJ1VK5SuUY6L7GTEH0y+h7b+XpBQ/s6pwS3qlZsVh
X-Gm-Gg: ASbGncsdLUhA8bEu/2RQ+8E1nQrc0AEOzNB1UOxe5ORf0h7FNrbCFC+J4Sd91H5bXYr
 Qp10Ltz6A8O3tGm4iElY+2+A4SHzFG+DRvgqg0I6+ufqv6hp+TupWHrwYdCcRRkdOBG4Odv+k8k
 LFwl07ICkvND6FiBdEntRIQIyPCS3INu6R3UYVyKFjZzr1pXNEgm7de0XpIbynbwzNZKfrJ/Hch
 /HdkLYAif7C6vu05UD7PevmhkqZf5xfXD7KYPNW4OW+560zC3g90Y3Y6o1rMyN2mpfnjSnri/55
 kcWzxZrh37pYwPJ9jxq60bfOslsQSNuu+75c6wRf21T5oJSNgXEzIih+P6rdpU+DILDE8/Ibp7q
 YZckl7Xi+9YQ/U7z7p3H9MOzJUw==
X-Google-Smtp-Source: AGHT+IGaEVbaZcPFawQWsFGb3quxVSjOlpb1DMIB5Lv3YDVBCS6wUk2gqp8zFvdANdsL1Z38exkdZQ==
X-Received: by 2002:a05:6000:26cb:b0:3a4:f936:7882 with SMTP id
 ffacd0b85a97d-3b4964edf3amr10440535f8f.55.1751900147833; 
 Mon, 07 Jul 2025 07:55:47 -0700 (PDT)
Received: from localhost (92-184-98-90.mobile.fr.orangecustomers.net.
 [92.184.98.90]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-3b4708d0941sm10313812f8f.26.2025.07.07.07.55.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Jul 2025 07:55:47 -0700 (PDT)
From: Vladimir Serbinenko <phcoder@gmail.com>
To: grub-devel@gnu.org
Cc: Vladimir Serbinenko <phcoder@gmail.com>
Subject: [PATCH v14 14/15] libgcrypt: Fix a memory leak
Date: Mon,  7 Jul 2025 14:52:20 +0000
Message-ID: <20250707145318.97596-15-phcoder@gmail.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20250707145318.97596-1-phcoder@gmail.com>
References: <20250707145318.97596-1-phcoder@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::432;
 envelope-from=phcoder@gmail.com; helo=mail-wr1-x432.google.com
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

U2lnbmVkLW9mZi1ieTogVmxhZGltaXIgU2VyYmluZW5rbyA8cGhjb2RlckBnbWFpbC5jb20+Ci0t
LQogLi4uL2xpYi9saWJnY3J5cHQtcGF0Y2hlcy8wOF9zZXhwX2xlYWsucGF0Y2ggICAgICB8IDE1
ICsrKysrKysrKysrKysrKwogMSBmaWxlIGNoYW5nZWQsIDE1IGluc2VydGlvbnMoKykKIGNyZWF0
ZSBtb2RlIDEwMDY0NCBncnViLWNvcmUvbGliL2xpYmdjcnlwdC1wYXRjaGVzLzA4X3NleHBfbGVh
ay5wYXRjaAoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9saWIvbGliZ2NyeXB0LXBhdGNoZXMvMDhf
c2V4cF9sZWFrLnBhdGNoIGIvZ3J1Yi1jb3JlL2xpYi9saWJnY3J5cHQtcGF0Y2hlcy8wOF9zZXhw
X2xlYWsucGF0Y2gKbmV3IGZpbGUgbW9kZSAxMDA2NDQKaW5kZXggMDAwMDAwMDAwLi43MDZiOTUz
OTUKLS0tIC9kZXYvbnVsbAorKysgYi9ncnViLWNvcmUvbGliL2xpYmdjcnlwdC1wYXRjaGVzLzA4
X3NleHBfbGVhay5wYXRjaApAQCAtMCwwICsxLDE1IEBACitkaWZmIC11ciAuLi9saWJnY3J5cHQt
MS4xMS4wL3NyYy9zZXhwLmMgZ3J1Yi1jb3JlL2xpYi9saWJnY3J5cHQvc3JjL3NleHAuYworLS0t
IGEvZ3J1Yi1jb3JlL2xpYi9saWJnY3J5cHQtZ3J1Yi9zcmMvc2V4cC5jCTIwMjQtMDMtMjggMTA6
MDc6MjcuMDAwMDAwMDAwICswMDAwCisrKysgYi9ncnViLWNvcmUvbGliL2xpYmdjcnlwdC1ncnVi
L3NyYy9zZXhwLmMJMjAyNS0wNy0wMiAxNzoxMDozMi43MTQ4NjQ0NTkgKzAwMDAKK0BAIC0yNzE0
LDggKzI3MTQsMTAgQEAKKyAgIGxlbmd0aCA9IDA7CisgICBmb3IgKHM9c3RyaW5nOyAqczsgcyAr
PTIgKQorICAgICB7CistICAgICAgaWYgKCFoZXhkaWdpdHAgKHMpIHx8ICFoZXhkaWdpdHAgKHMr
MSkpCisrICAgICAgaWYgKCFoZXhkaWdpdHAgKHMpIHx8ICFoZXhkaWdpdHAgKHMrMSkpIHsKKysJ
ZnJlZSAoYnVmZmVyKTsKKyAgICAgICAgIHJldHVybiBOVUxMOyAgICAgICAgICAgLyogSW52YWxp
ZCBoZXggZGlnaXRzLiAqLworKyAgICAgIH0KKyAgICAgICAoKHVuc2lnbmVkIGNoYXIqKWJ1ZmZl
cilbbGVuZ3RoKytdID0geHRvaV8yIChzKTsKKyAgICAgfQorICAgKnJfbGVuZ3RoID0gbGVuZ3Ro
OwotLSAKMi40OS4wCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8v
bGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
