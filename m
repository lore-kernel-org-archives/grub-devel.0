Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D5EBDE67482
	for <grub-devel@archiver.kernel.org>; Sun, 21 Dec 2025 15:44:26 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vXLbC-0004BG-68; Sun, 21 Dec 2025 10:43:58 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1vXLb2-00049S-BC
 for grub-devel@gnu.org; Sun, 21 Dec 2025 10:43:49 -0500
Received: from mail-qv1-xf43.google.com ([2607:f8b0:4864:20::f43])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1vXLb0-0004ls-99
 for grub-devel@gnu.org; Sun, 21 Dec 2025 10:43:48 -0500
Received: by mail-qv1-xf43.google.com with SMTP id
 6a1803df08f44-88fca7bce90so6378926d6.3
 for <grub-devel@gnu.org>; Sun, 21 Dec 2025 07:43:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1766331824; x=1766936624; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=cpuAdwDhPEYs7KoTplQeWgREcF1n2ogVo/8VF0TFf0A=;
 b=I7JNvFxHVBH5rcmDlgt9n4tsuAd6xG5wTYsbNJR9FvzKZSdgpysubETdF56Ml1kBEf
 rrnaTIOP+9c77NDH89hQB528vcN8BoaHZYdg3KfvzVuUkDK763+fKUtC8OtXV7sVoeRu
 1KjDuCBkAXtQzp6a2eyc/VWMrIzAZmaWT4TxFTlWr6NJhpUgpmkAqbIjGxbPtgl2GTwJ
 4Fr3EERj7zpy7S5a0MEONufATEvBzgJFUWYnbR5TsU8Z2wBGPCEh1DSTTtoHUmOB0ZnK
 SJOEdwndP5lZVDLBFl3aJgzL8nVrXCTGqa+bw4bwm/+2KrTTB7jXgpkT5Nzbw2gcTKkj
 WsFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1766331824; x=1766936624;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=cpuAdwDhPEYs7KoTplQeWgREcF1n2ogVo/8VF0TFf0A=;
 b=pUY574UIp3QfyIeG43LGh8kQC8sPDba4EjBlx4N3zpjnLCyrh7kGB7Qn2zvb06HPnC
 nsDyS99GH1HZMTdu/n//rtTT16mJOrOLQPmk/xXE5pUBiNz7+HgCDbkn6vmFBt8aZ8nw
 /C6x+y8TbDhpnolGhIK+hdW3gJ8DOSVH83Mz3tTS9HYdTBNtphYyQSq0lSi9lGKnASih
 5pCwpenhmPMFPYJk9lqFx/Hk5jB2ByIYWt+zQwM8wCP+ODhghKR2n5NpM+YX1ClYJS37
 /Z+OyALiySEJdlbfzv/d2ljPlgT0MGokPXFNK/8SYzakTJG+XwTvo+eX6SnTHkW7eLBR
 ln7A==
X-Gm-Message-State: AOJu0YwT7x2cDc+Q/gRS6cHo8sEKgD0J3Taog83ITb+RlfgiT94qhbcS
 4d4TgAiobXKtOjKE1ALBSibaBbFhPJ4UIZbWTBBSGFwHosr7nTR0N5XLGogY0XQ4
X-Gm-Gg: AY/fxX5W67WT1eWiK5HS98WfBaLzqSYH+qeuRWWHeRs/FVewIQg5TknqQcD4mZELFHX
 HrIVLXJb4WWlMsFOkSXBJs7/HRh3aY118sR4koJ5KiIXKbl3XB+JNwpyayn0cVvpTYBJ/LnETyU
 zPueaRaDvcD03GP3WXr+VHaFjUPxgMir/U2f+oLb5kHCbWFD3EOnoUi+lVyAUr1gxfF/uvQCj9A
 IJcHa2cieYvCuQ/BYu7wW4Vy55YCykTMKI6wx1KksYkWI15Y+Q/f04vrmRfDuM8fXWf56ux09GZ
 gwtUcfI2imu7e6cBDv5lT0OoUo+tbyiUUg8D+eJsZr9rIejPx/3hXYrA/NLrp92W9R2ZSSOwoqX
 TSM2PSr0vGfqmXjW+2u4s1zqX+T/Qi/FLB0Rcd5UftJsBbB6wV2VD7HXHKN+yqFZgR7OOcEYdQF
 +lofvT1DX7rr8bo/yG7rH4+z0Owu5q1Y/pe34dhOMj0tFyNC9/BH/MjN6uVELe+qMF+0QI3ceK
X-Google-Smtp-Source: AGHT+IHM4qujTHjA2p8+KwmNMYjG0UEFFj5qPqhCCQIhTPDijutVrRfsievDGa88LGi18W/0Z+S1Cw==
X-Received: by 2002:a05:6214:252a:b0:87c:2967:fd32 with SMTP id
 6a1803df08f44-88d8281226bmr145066196d6.22.1766331824275; 
 Sun, 21 Dec 2025 07:43:44 -0800 (PST)
Received: from hp-eb845-g8.home.local
 (204-144-198-199.cgn.imoncommunications.net. [204.144.198.199])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-88d9624015asm72932416d6.6.2025.12.21.07.43.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 21 Dec 2025 07:43:43 -0800 (PST)
From: Andrew Hamilton <adhamilt@gmail.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com,
	Andrew Hamilton <adhamilt@gmail.com>
Subject: [PATCH 0/1] INSTALL: Document new dependency for configure
Date: Sun, 21 Dec 2025 09:43:34 -0600
Message-ID: <20251221154335.145378-1-adhamilt@gmail.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::f43;
 envelope-from=adhamilt@gmail.com; helo=mail-qv1-xf43.google.com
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

U2luY2UgY29tbWl0IDFhNTQxN2YzOSwgY29uZmlndXJlLmFjIHVzZXMgYSBtYWNybyBjYWxsZWQK
QVhfQ0hFQ0tfTElOS19GTEFHIHdoaWNoIGlzIGRlZmluZWQgaW4gYSBtYWNybyBwcm92aWRlZCBi
eQp0aGUgR05VIEF1dG9jb25mIEFyY2hpdmUgcGFja2FnZSAoYXV0b2NvbmYtYXJjaGl2ZSkuIFdp
dGhvdXQKdGhpcyBwYWNrYWdlIGluc3RhbGxlZCwgdGhlIGZvbGxvd2luZyBlcnJvciBpcyBvYnNl
cnZlZCB3aGVuCnJ1bm5pbmcgY29uZmlndXJlOgoKY29uZmlndXJlLmFjOjE4MDA6IGVycm9yOiBw
b3NzaWJseSB1bmRlZmluZWQgbWFjcm86IEFDX0xBTkdfU09VUkNFCiAgICAgIElmIHRoaXMgdG9r
ZW4gYW5kIG90aGVycyBhcmUgbGVnaXRpbWF0ZSwgcGxlYXNlIHVzZSBtNF9wYXR0ZXJuX2FsbG93
LgogICAgICBTZWUgdGhlIEF1dG9jb25mIGRvY3VtZW50YXRpb24uCmF1dG9yZWNvbmY6IGVycm9y
OiAvdXNyL2Jpbi9hdXRvY29uZiBmYWlsZWQgd2l0aCBleGl0IHN0YXR1czogMQouL2Jvb3RzdHJh
cDogYXV0b3JlY29uZiBmYWlsZWQKCkFkZCB0aGUgYXV0b2NvbmYtYXJjaGl2ZSBkZXBlbmRlbmN5
IHRvIHRoZSBJTlNUQUxMIGluc3RydWN0aW9ucy4KCkFuZHJldyBIYW1pbHRvbiAoMSk6CiAgSU5T
VEFMTDogQWRkIG5ldyByZXF1aXJlbWVudCBmb3IgY29uZmlndXJlCgogSU5TVEFMTCB8IDEgKwog
MSBmaWxlIGNoYW5nZWQsIDEgaW5zZXJ0aW9uKCspCgotLSAKMi40My4wCgoKX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxp
c3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3Rp
bmZvL2dydWItZGV2ZWwK
