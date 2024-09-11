Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 55D3AEE4985
	for <grub-devel@archiver.kernel.org>; Wed, 11 Sep 2024 09:39:57 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1soJoP-0005Ef-C1; Wed, 11 Sep 2024 05:38:57 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1soJoO-0005Ak-BG
 for grub-devel@gnu.org; Wed, 11 Sep 2024 05:38:56 -0400
Received: from mail-lf1-x136.google.com ([2a00:1450:4864:20::136])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1soJoM-00062T-RT
 for grub-devel@gnu.org; Wed, 11 Sep 2024 05:38:56 -0400
Received: by mail-lf1-x136.google.com with SMTP id
 2adb3069b0e04-5365a9574b6so7649522e87.1
 for <grub-devel@gnu.org>; Wed, 11 Sep 2024 02:38:54 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1726047532; x=1726652332; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=+ED+olqjEm8G/jg3VNlr77EWCkGwnrIXChctUtvQN+k=;
 b=de0ju5/Wa4xc6DpItYSHb0G+Aj5lQFO5Nc5TAWv0EgBvpQdaCzxgO811Nl+jXCvW6Z
 TdKlyic91jLPQqU7TxS5yiWNeS1o+8wN6GpR4OzIdk1ZIdszH8QTpsvMgf57LwU8i+dI
 2CU6vZfMVjhKXtJGmILbDvy0vG8rilhy/MXBVlFtGhgBvtjD3TFIgypExwDNfibgay1G
 bTZF/y7XX+4fFpACb6x47k6oGFzeYx9Q4KuCo1X+kZ6hKcA0jmuKt1b1Z1atCpna1/Tu
 4vVo0GlZ3d0OpjsxMGgHuRY3lfpRL0GzFnM9KXgOrcItmn2glbsD1CEN3rqMC00ENpl7
 8X/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1726047532; x=1726652332;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=+ED+olqjEm8G/jg3VNlr77EWCkGwnrIXChctUtvQN+k=;
 b=R3vdSjJBD2U3VRw76IKBo3JiTOd6dB1u6pmdovJiL/5IcWqzY+njHaNaeb3BdOACtZ
 A0r0LYzD4FhOKu+sczkn9srJGpRa5HVHynDP4l9lyDeSajnoOeU/btWER84KYsShfsBh
 5VcblfmWovRSRk0Dnb65ENlxNaSQRBJJBpSBiOILWq6p/0soq4yXFC+bwq/7t/OKriF5
 dOws9VnlMv3/SxvU+eU8tZZQAD+owgh3wxtQ0X+AkP7+x3Ri22ewnshYjXkemjcHWo6B
 vqLX4W8vzFnQy+OeNZT/Uhd8jiXo7yn3yvxbGBupjwY7QVlHNptOu4VuH8K+YTVhP9Qp
 tKqw==
X-Gm-Message-State: AOJu0Yw/Oarj2EEMS6WmC2phVY0tgHYGHx8U+Or3vjVIXKhXFQvObyZJ
 hhbaCY/bfpdOUxHTZ3FJ0ZBiAYka+nNM41gh7H2yXCSAoii6kd/rHiTuFQ==
X-Google-Smtp-Source: AGHT+IGt94cGHs4LC+OJljJPkV1m66yQ0gQyegYuDiDfp07Ps3mra/AGmd8JLZPEoxEgSfo2UELCFQ==
X-Received: by 2002:ac2:5692:0:b0:536:73b5:d961 with SMTP id
 2adb3069b0e04-53673b5da72mr2046694e87.54.1726047532332; 
 Wed, 11 Sep 2024 02:38:52 -0700 (PDT)
Received: from localhost ([5.166.20.5]) by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5365f90be77sm1516511e87.243.2024.09.11.02.38.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 11 Sep 2024 02:38:51 -0700 (PDT)
From: Vladimir Serbinenko <phcoder@gmail.com>
To: grub-devel@gnu.org
Cc: Vladimir Serbinenko <phcoder@gmail.com>
Subject: [PATCH 5/9] grub-shell: Support Fedora arm-efi
Date: Wed, 11 Sep 2024 12:37:31 +0300
Message-Id: <20240911093735.1701-5-phcoder@gmail.com>
X-Mailer: git-send-email 2.39.2
In-Reply-To: <20240911093735.1701-1-phcoder@gmail.com>
References: <20240911093735.1701-1-phcoder@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::136;
 envelope-from=phcoder@gmail.com; helo=mail-lf1-x136.google.com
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

VGhpcyBuZWVkcyAyIGFkanVzdG1lbnRzOgoKKiBObyBzZXBhcmF0ZSB2YXJzIGZpbGUKKiBTaHV0
ZG93biBjb21tYW5kIGlzIHRvbyBjaGF0dHkgc28gd2UgbmVlZCB0byB0cmltIGl0LgoKU2lnbmVk
LW9mZi1ieTogVmxhZGltaXIgU2VyYmluZW5rbyA8cGhjb2RlckBnbWFpbC5jb20+Ci0tLQogdGVz
dHMvdXRpbC9ncnViLXNoZWxsLmluIHwgOCArKysrKystLQogMSBmaWxlIGNoYW5nZWQsIDYgaW5z
ZXJ0aW9ucygrKSwgMiBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQgYS90ZXN0cy91dGlsL2dydWIt
c2hlbGwuaW4gYi90ZXN0cy91dGlsL2dydWItc2hlbGwuaW4KaW5kZXggMzVlY2MyOGRjLi5iN2E3
ZGZmMDEgMTAwNjQ0Ci0tLSBhL3Rlc3RzL3V0aWwvZ3J1Yi1zaGVsbC5pbgorKysgYi90ZXN0cy91
dGlsL2dydWItc2hlbGwuaW4KQEAgLTI5NSw3ICsyOTUsMTEgQEAgY2FzZSAiJHtncnViX21vZGlu
Zm9fdGFyZ2V0X2NwdX0tJHtncnViX21vZGluZm9fcGxhdGZvcm19IiBpbgogCWVsc2UKIAkgICAg
cGZsYXNoPS91c3Ivc2hhcmUvQUFWTUYvQUFWTUYzMi5mZAogCSAgICBwZmxhc2hfY29kZT0vdXNy
L3NoYXJlL0FBVk1GL0FBVk1GMzJfQ09ERS5mZAotCSAgICBwZmxhc2hfdmFycz0vdXNyL3NoYXJl
L0FBVk1GL0FBVk1GMzJfVkFSUy5mZAorCSAgICBpZiBbIC1mIC91c3Ivc2hhcmUvQUFWTUYvQUFW
TUYzMl9WQVJTLmZkIF07IHRoZW4KKwkJcGZsYXNoX3ZhcnM9L3Vzci9zaGFyZS9BQVZNRi9BQVZN
RjMyX1ZBUlMuZmQKKwkgICAgZWxzZQorCQlwZmxhc2hfdmFycz0vdXNyL3NoYXJlL0FBVk1GL0FB
Vk1GX1ZBUlMuZmQKKwkgICAgZmkKIAkgICAgaWYgWyAtZiAiJHBmbGFzaCIgXTsgdGhlbgogCQlx
ZW11b3B0cz0iLWRyaXZlIGlmPXBmbGFzaCxmb3JtYXQ9cmF3LHVuaXQ9MCxzbmFwc2hvdD1vbixm
aWxlPSRwZmxhc2ggJHFlbXVvcHRzIgogCSAgICBlbGlmIFsgLWYgIiRwZmxhc2hfY29kZSIgXTsg
dGhlbgpAQCAtNTQwLDcgKzU0NCw3IEBAIHNvdXJjZSAiXCRwcmVmaXgvdGVzdGNhc2UuY2ZnIgog
IyBTdG9wIHNlcmlhbCBvdXRwdXQgdG8gc3VwcHJlc3MgIkFDUEkgc2h1dGRvd24gZmFpbGVkIiBl
cnJvci4KIEVPRgogIyBBdHRlbXB0IHRvIHN3aXRjaCB0byBjb25zb2xlIG9uIGkzODYtaWVlZTEy
NzUgY2F1c2VzICJzY3JlZW4gbm90IGZvdW5kIiBtZXNzYWdlCi1pZiBbIHgiJHtncnViX21vZGlu
Zm9fdGFyZ2V0X2NwdX0tJHtncnViX21vZGluZm9fcGxhdGZvcm19IiA9IHhyaXNjdjY0LWVmaSBd
OyB0aGVuCitpZiBbIHgiJHtncnViX21vZGluZm9fdGFyZ2V0X2NwdX0tJHtncnViX21vZGluZm9f
cGxhdGZvcm19IiA9IHhyaXNjdjY0LWVmaSBdIHx8IFsgeCIke2dydWJfbW9kaW5mb190YXJnZXRf
Y3B1fS0ke2dydWJfbW9kaW5mb19wbGF0Zm9ybX0iID0geGFybS1lZmkgXTsgdGhlbgogICAgIGVj
aG8gImVjaG8gJHRyaW1fdGFpbCIgPj4ke2NmZ2ZpbGV9CiBmaQogaWYgWyB4JGNvbnNvbGUgIT0g
eCBdICYmIFsgeCIke2dydWJfbW9kaW5mb190YXJnZXRfY3B1fS0ke2dydWJfbW9kaW5mb19wbGF0
Zm9ybX0iICE9IHhpMzg2LWllZWUxMjc1IF07IHRoZW4KLS0gCjIuMzkuMgoKCl9fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBs
aXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0
aW5mby9ncnViLWRldmVsCg==
