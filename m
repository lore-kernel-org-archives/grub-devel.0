Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E75E1C369AB
	for <grub-devel@archiver.kernel.org>; Tue, 15 Apr 2025 23:01:09 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u4pGP-0005h9-Va; Tue, 15 Apr 2025 19:00:22 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1u4pFx-0005Pe-Vx
 for grub-devel@gnu.org; Tue, 15 Apr 2025 18:59:56 -0400
Received: from mail-lf1-x12f.google.com ([2a00:1450:4864:20::12f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1u4pFt-0007up-Uc
 for grub-devel@gnu.org; Tue, 15 Apr 2025 18:59:52 -0400
Received: by mail-lf1-x12f.google.com with SMTP id
 2adb3069b0e04-54acc0cd458so7010106e87.0
 for <grub-devel@gnu.org>; Tue, 15 Apr 2025 15:59:49 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1744757987; x=1745362787; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=OIHoaM1mf2fD3/LrmoSW/twXuqqK8XbKZrfzp4fZhgk=;
 b=Eprkvim3ad7XHi/AOMYO5zUYUneY3Pnb347yBZQPzJrW7FeRAvr4CmiXDxUKlqffNX
 cMexGb45R9XlyKO7e14qmbAbuWRgRt+xrphHU3dabG9OiPNdDlGpQ4Lxmg3satSnDN7m
 zjnhj+GXS0a+GO8yHAaOUQJDKhl//UYt9oQ8x/tFXObai//FHhpBX674FMf09Y6MtDyN
 yAdub/pOL/nazlOCcxBPePwX1N5LaXzmAqJI4W0Yq0QBH5/nZh0swLb0xi4K0hsPGtc+
 GI950MRgccmNeWMzA01iRM+pNxVJSBdy/7XEZ4kH8rxrSfuOnw5RKz5ch+CAHd+WfffE
 StIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1744757987; x=1745362787;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=OIHoaM1mf2fD3/LrmoSW/twXuqqK8XbKZrfzp4fZhgk=;
 b=uuhUbdKfCEwQB37BM82Ce4HXfAPNdL+Jlt/qRIN8DPm+D58tDTxYG2CU6+xlgDhzkF
 yf33d5R2lTDYWkyZIeC5PEAFPYQQr0h4vTLSXyWO94bYvRI3NpL+jJ+UKHJQTfFyvQQ4
 FguKfeBnrXAvDkus3hR/veinuYQCknao1iEE11jkrIt5gLEbXJEVuoSTEW3jh18OqEj6
 LUQi2TrG9dE/DGmxbvWPwL/ujNgyHyjQMXdnDWl4Dgm1zPIkzYjXUZ4JQq3z5F7JXqHV
 5foWZotHTMpmzO2fDEsAchPa/klUif0Uy1T9482nvLq0xt4+hOdAxGFUSoxMTymtvyGJ
 Y+nw==
X-Gm-Message-State: AOJu0YyenaSU85eho/D+1aAro2tRnRhkbite1B9vC2Kt8iaSLTzuILlJ
 /al0v1ycaL621L7oCf8sKFeMeCSenVCeU1YdAofVpWjdceEO+LL9ctu6MfeO
X-Gm-Gg: ASbGncuPSyoYuXLBKMxehibZ8egd6PxeP9k9S99TLZ6vJimIv4sVo54ioBQSh+hHx4D
 vEQ83OSQ8GEC+cICDD5BpJGBHJwKrkxz/l5fLDHCpjCnJ3/bRqSeFEWd1CWXJCLTiQnuIgz1iY4
 cSTuaV6q80tKtIsDQZm1BGUFRpn0U+HdYbQTaW067dYdJ6VUiL3VhQYV17jW/U288HEUQnCjiA3
 1o63PkO2dAEOlahqei8ZiL2GmKflXKuISTCyjXMSs1IshsVKxL3WwUXxb+9o3O3G3ybZWUEEjU7
 J6kLPcrTpsnG4WNNsF4y3vzYIexBb1kq3tPchnmA4KO74B5PI8RYiLw=
X-Google-Smtp-Source: AGHT+IEIR7uJK1MvOPAfiQL7G+91cpNXYwkh1dxao9Q8ffI+Se8KD9SAPhKbhyvit3sE5OSUKmjGzg==
X-Received: by 2002:a05:6512:b15:b0:549:8d07:ff0d with SMTP id
 2adb3069b0e04-54d6053a146mr178359e87.45.1744757986816; 
 Tue, 15 Apr 2025 15:59:46 -0700 (PDT)
Received: from localhost (vds2213055.my-ihor.ru. [94.142.141.192])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-54d3d123d92sm1542022e87.46.2025.04.15.15.59.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Apr 2025 15:59:46 -0700 (PDT)
From: Vladimir Serbinenko <phcoder@gmail.com>
To: grub-devel@gnu.org
Cc: Vladimir Serbinenko <phcoder@gmail.com>
Subject: [PATCH v12 13/13] libgcrypt: Don't use 64-bit division on platforms
 where it's slow
Date: Tue, 15 Apr 2025 22:57:08 +0000
Message-ID: <20250415225914.361036-14-phcoder@gmail.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20250415225914.361036-1-phcoder@gmail.com>
References: <20250415225914.361036-1-phcoder@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::12f;
 envelope-from=phcoder@gmail.com; helo=mail-lf1-x12f.google.com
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
LQogLi4uL2xpYi9saWJnY3J5cHQtcGF0Y2hlcy8wN19kaXNhYmxlXzY0ZGl2LnBhdGNoICB8IDE1
ICsrKysrKysrKysrKysrKwogMSBmaWxlIGNoYW5nZWQsIDE1IGluc2VydGlvbnMoKykKIGNyZWF0
ZSBtb2RlIDEwMDY0NCBncnViLWNvcmUvbGliL2xpYmdjcnlwdC1wYXRjaGVzLzA3X2Rpc2FibGVf
NjRkaXYucGF0Y2gKCmRpZmYgLS1naXQgYS9ncnViLWNvcmUvbGliL2xpYmdjcnlwdC1wYXRjaGVz
LzA3X2Rpc2FibGVfNjRkaXYucGF0Y2ggYi9ncnViLWNvcmUvbGliL2xpYmdjcnlwdC1wYXRjaGVz
LzA3X2Rpc2FibGVfNjRkaXYucGF0Y2gKbmV3IGZpbGUgbW9kZSAxMDA2NDQKaW5kZXggMDAwMDAw
MDAwLi41YzVlMDIwOWYKLS0tIC9kZXYvbnVsbAorKysgYi9ncnViLWNvcmUvbGliL2xpYmdjcnlw
dC1wYXRjaGVzLzA3X2Rpc2FibGVfNjRkaXYucGF0Y2gKQEAgLTAsMCArMSwxNSBAQAorRG9uJ3Qg
dXNlIDY0LWJpdCBkaXZpc2lvbiBvbiBwbGF0Zm9ybXMgd2hlcmUgaXQncyBzbG93CisKK2RpZmYg
LS1naXQgYS9ncnViLWNvcmUvbGliL2xpYmdjcnlwdC9tcGkvbG9uZ2xvbmcuaCBiL2dydWItY29y
ZS9saWIvbGliZ2NyeXB0L21waS9sb25nbG9uZy5oCitpbmRleCAyMWJkMWE3ZWYuLjY3MjQ0ODcy
NCAxMDA2NDQKKy0tLSBhL2dydWItY29yZS9saWIvbGliZ2NyeXB0LWdydWIvbXBpL2xvbmdsb25n
LmgKKysrKyBiL2dydWItY29yZS9saWIvbGliZ2NyeXB0LWdydWIvbXBpL2xvbmdsb25nLmgKK0BA
IC0xNzA5LDcgKzE3MDksNyBAQCB0eXBlZGVmIHVuc2lnbmVkIGludCBVVEl0eXBlIF9fYXR0cmli
dXRlX18gKChtb2RlIChUSSkpKTsKKyAgIH0gd2hpbGUgKDApCisgCisgLyogVXNlIGRvdWJsZSB3
b3JkIHR5cGUgaWYgYXZhaWxhYmxlLiAqLworLSNpZiAhZGVmaW5lZCAodWRpdl9xcm5uZCkgJiYg
ZGVmaW5lZCAoVURXdHlwZSkKKysjaWYgIWRlZmluZWQgKHVkaXZfcXJubmQpICYmIGRlZmluZWQg
KFVEV3R5cGUpICYmICFkZWZpbmVkKF9fYXJtX18pICYmICFkZWZpbmVkKF9fbWlwc19fKSAmJiAh
ZGVmaW5lZChfX3Bvd2VycGNfXykKKyAjICBkZWZpbmUgdWRpdl9xcm5uZChxLCByLCBuaCwgbmws
IGQpIFwKKyAgIGRvIHsJCQkJCQkJCQlcCisgICAgIFVXdHlwZSBfX2QgPSAoZCk7CQkJCQkJCVwK
LS0gCjIuNDkuMAoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xp
c3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
