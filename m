Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 6C27FC3ABC3
	for <grub-devel@archiver.kernel.org>; Mon, 12 May 2025 19:16:31 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uEYdV-0002nl-AG; Mon, 12 May 2025 15:16:25 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <khaliidcaliy@gmail.com>)
 id 1uEYdL-0002hf-6x
 for grub-devel@gnu.org; Mon, 12 May 2025 15:16:21 -0400
Received: from mail-wm1-x332.google.com ([2a00:1450:4864:20::332])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <khaliidcaliy@gmail.com>)
 id 1uEYdJ-0000I6-ES
 for grub-devel@gnu.org; Mon, 12 May 2025 15:16:14 -0400
Received: by mail-wm1-x332.google.com with SMTP id
 5b1f17b1804b1-442ccf0e1b3so55923795e9.3
 for <grub-devel@gnu.org>; Mon, 12 May 2025 12:16:13 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1747077371; x=1747682171; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=ykjmcYtRkRJbT1iEncMT64ftI46870jl/xG24uSEJjY=;
 b=hofYN4bhT/rFf5a9Fsd2ab6xotS3YE9V7bxzcyaVBa7+FvsG1EhqW3QW2iAwQgvjUA
 dFQFcqHe3DeI6+dBF0mWnW0pif9ae5p4haTILF7Qa/GVxdeMg7vcGI/eJrOzjJkcHgA5
 6zFuEIW+yL3lLy7ckbrs664odPfpVNGpan7Ywt0GiosPOHRA6vXGEMHbTUpuD1ZRRYSH
 2Rsv5zGcO3VuMtlQT5u+0dwWtYiOrtzaQBf5THIoviLQdEp/CUwlKCDRcRGvOhFG2c4P
 SazsRWvKPbS3XJ8bIM+dw5GlYLKvDiNQ3QoqXu7WUt6dnADF7K4KGwArdXAv3vezEVlh
 8I0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1747077371; x=1747682171;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=ykjmcYtRkRJbT1iEncMT64ftI46870jl/xG24uSEJjY=;
 b=PktcBbzk376aMlwyx6Y/ZRBUt0vx2Upz7DRRKsp0Iwz2Ldt4tHpRTvwTtRUHfUvRvr
 QR2EDAKzh/3ItICrAyFtlFAdQDFxtUX1aGbCUDdK9LtLJb5NsdceXgmXRehdfNhHlNZl
 CTCsLiCxCKHlHq+M+42ia023P2fteZ+RkMVRydYszq0OJYB0ioMQuLq9yKBrOxlk7adN
 WFbbboMp2rOe826Z6YO8h+5uPy/F8iW+h+UYGWEkTlufC7cnHWDvGn2mSEbwFEL1j6qQ
 KYDu7ajTUGWTzlYuRHH9TVKBdFZX2MJ292em5x7Yy0zbCGLNd69bsFnAtSliRUE5WPbI
 8E0A==
X-Gm-Message-State: AOJu0YxNbcdNlB1/aIkj4ZzEivhNAKexiEshfgirv4Lf/GkTEHUjMQXh
 y/5yP94XBecRCYzmNj/fwpQZz6fnsqNOb5Qoc8n5SwbOEr7nLRaDI1lL6pHo
X-Gm-Gg: ASbGncsjwull9JAFYpr572dtD4d1Sfz3S/P802IintCei23Gt40uM+yCGCHfZsGAD8y
 Slxkyqs+SR/97T0edtuxGUZP5MtdZiKto4WfxKg9rtWWokRAqzwYgXMtIL+SeUfq37BKcT1U667
 pZDjcO4p9TxzpAzxdaiyzHvRIr6zM48yQJU1j9g+l5kFM1So6pCrj9r81fNVp0v8Q1J3l0sj/Gg
 BpnWQEurwm0kfAhXX5aQJm8cINDk/FgQPpYzZEymH/jeNlqAPGTDu2U1/9XvTFUTlOKbWzyApCQ
 AhV7PC64QR1I3CfjWlS7KLqvteh6EuwZmNoeBTKPfK0HzT/G9qQGUKV1L9PMDzbkpX0c0E3gtBZ
 P
X-Google-Smtp-Source: AGHT+IHXi1VFDwycbk35aE19Qsr9Iz4trY/k9Ik4Y5ndiRX2mSJu4yvpHtPKQ5VlXz4/g1uQA4Y2uw==
X-Received: by 2002:a05:600c:c0d2:10b0:43c:f895:cb4e with SMTP id
 5b1f17b1804b1-442d9cac8b6mr75519075e9.17.1747077371076; 
 Mon, 12 May 2025 12:16:11 -0700 (PDT)
Received: from localhost.localdomain ([41.79.198.12])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-442d67ee33bsm135744415e9.20.2025.05.12.12.16.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 12 May 2025 12:16:10 -0700 (PDT)
From: khaalid cali <khaliidcaliy@gmail.com>
X-Google-Original-From: khaalid cali <khaliidcaliy@gmail.com
To: grub-devel@gnu.org
Cc: khaalid <khaliidcaliy@gmail.com>
Subject: [PATCH v3 1/1] loader/efi/linux: Enhance error message of linux
 command
Date: Mon, 12 May 2025 19:15:50 +0000
Message-ID: <20250512191550.1329-1-khaliidcaliy@gmail.com>
X-Mailer: git-send-email 2.49.0
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::332;
 envelope-from=khaliidcaliy@gmail.com; helo=mail-wm1-x332.google.com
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

RnJvbToga2hhYWxpZCA8a2hhbGlpZGNhbGl5QGdtYWlsLmNvbT4KCkFzIHNhaWQgaW4gbXkgcHJp
dmlvdXMgcGF0Y2guIAoKVGhlIGVycm9yIG1lc3NhZ2UgImNhbm5vdCBzdGFydCBpbWFnZSIgc2Vl
bXMgYmV0dGVyIHRoYW4gInN0YXJ0X2ltYWdlZApyZXR1cm5lZCAuLiIsIHRvIG1ha2UgaXQgY29u
c2lzdGVudCB3aXRoIHRoZSBvdGhlciBvbmUuCgpTaWduZWQtb2ZmLWJ5OiBraGFsaWQgQWxpPGto
YWxpaWRjYWxpeUBnbWFpbC5jb20+Ci0tLQogZ3J1Yi1jb3JlL2xvYWRlci9lZmkvbGludXguYyB8
IDQgKystLQogMSBmaWxlIGNoYW5nZWQsIDIgaW5zZXJ0aW9ucygrKSwgMiBkZWxldGlvbnMoLSkK
CmRpZmYgLS1naXQgYS9ncnViLWNvcmUvbG9hZGVyL2VmaS9saW51eC5jIGIvZ3J1Yi1jb3JlL2xv
YWRlci9lZmkvbGludXguYwppbmRleCA3OGVhMDdjYTguLmI0NWEzY2M2MSAxMDA2NDQKLS0tIGEv
Z3J1Yi1jb3JlL2xvYWRlci9lZmkvbGludXguYworKysgYi9ncnViLWNvcmUvbG9hZGVyL2VmaS9s
aW51eC5jCkBAIC0yMTIsNyArMjEyLDcgQEAgZ3J1Yl9hcmNoX2VmaV9saW51eF9ib290X2ltYWdl
IChncnViX2FkZHJfdCBhZGRyLCBncnViX3NpemVfdCBzaXplLCBjaGFyICphcmdzKQogCQkJICAo
Z3J1Yl9lZmlfZGV2aWNlX3BhdGhfdCAqKSBtZW1wYXRoLAogCQkJICAodm9pZCAqKSBhZGRyLCBz
aXplLCAmaW1hZ2VfaGFuZGxlKTsKICAgaWYgKHN0YXR1cyAhPSBHUlVCX0VGSV9TVUNDRVNTKQot
ICAgIHJldHVybiBncnViX2Vycm9yIChHUlVCX0VSUl9CQURfT1MsICJjYW5ub3QgbG9hZCBpbWFn
ZSIpOworICAgIHJldHVybiBncnViX2Vycm9yIChHUlVCX0VSUl9CQURfT1MsICJjYW5ub3QgbG9h
ZCBpbWFnZSAweCVseCIsIHN0YXR1cyk7CiAKICAgZ3J1Yl9kcHJpbnRmICgibGludXgiLCAibGlu
dXggY29tbWFuZCBsaW5lOiAnJXMnXG4iLCBhcmdzKTsKIApAQCAtMjM4LDcgKzIzOCw3IEBAIGdy
dWJfYXJjaF9lZmlfbGludXhfYm9vdF9pbWFnZSAoZ3J1Yl9hZGRyX3QgYWRkciwgZ3J1Yl9zaXpl
X3Qgc2l6ZSwgY2hhciAqYXJncykKICAgc3RhdHVzID0gYi0+c3RhcnRfaW1hZ2UgKGltYWdlX2hh
bmRsZSwgMCwgTlVMTCk7CiAKICAgLyogV2hlbiBzdWNjZXNzZnVsLCBub3QgcmVhY2hlZCAqLwot
ICBncnViX2Vycm9yIChHUlVCX0VSUl9CQURfT1MsICJzdGFydF9pbWFnZSgpIHJldHVybmVkIDB4
JSIgUFJJeEdSVUJfRUZJX1VJTlROX1QsIHN0YXR1cyk7CisgIGdydWJfZXJyb3IgKEdSVUJfRVJS
X0JBRF9PUywgImNhbm5vdCBzdGFydCBpbWFnZSAweCVseCIsIHN0YXR1cyk7CiAgIGdydWJfZWZp
X2ZyZWVfcGFnZXMgKChncnViX2FkZHJfdCkgbG9hZGVkX2ltYWdlLT5sb2FkX29wdGlvbnMsCiAJ
CSAgICAgICBHUlVCX0VGSV9CWVRFU19UT19QQUdFUyAobGVuKSk7CiAgIGxvYWRlZF9pbWFnZS0+
bG9hZF9vcHRpb25zID0gTlVMTDsKLS0gCjIuNDkuMAoKCl9fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2
ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRl
dmVsCg==
