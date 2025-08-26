Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id EEB92CA0FE7
	for <grub-devel@archiver.kernel.org>; Tue, 26 Aug 2025 02:04:13 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uqj1c-0006eJ-VF; Mon, 25 Aug 2025 22:03:05 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1uqj1U-0006Zu-Fc
 for grub-devel@gnu.org; Mon, 25 Aug 2025 22:02:57 -0400
Received: from mail-wm1-x332.google.com ([2a00:1450:4864:20::332])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1uqj1N-0004NI-AH
 for grub-devel@gnu.org; Mon, 25 Aug 2025 22:02:55 -0400
Received: by mail-wm1-x332.google.com with SMTP id
 5b1f17b1804b1-45a1b0cbbbaso43364525e9.3
 for <grub-devel@gnu.org>; Mon, 25 Aug 2025 19:02:46 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1756173763; x=1756778563; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=lcC+4iYwm/1FAFZv6fvks1a3ZQ6PBX6NjmLTAkEuga8=;
 b=QWKIEYsg4W5oBdL94ngR8QrJVqjoRts8h9NjJoDW2Ii0v51F2fgnk7YMom70yPSMcT
 jltDGY8MrFPjJrLODA4f5eNJLp7azgh9Aa9Moaypi8HcXl3CNQ//ttegbbPbq/AERpPQ
 UA2tChbrCg6EGWj6RkeejaeSpFOKK5Bc2IZ1ZD6DjRwCoGE/LXLlnRd9bC/JQNK6JGsj
 6FOk48RldnKc3IMFZGfUcEMSDlEHbUZWo9EgAX09ugWXGLsGr/S/zn67bwvonFkw0ES0
 LcTbnnpALoDyPpZSiZI2ZEzm7zsArVKzCs18RihwQNU7Prb2/zGEdNjykjVRJXErAQ1J
 caIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1756173763; x=1756778563;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=lcC+4iYwm/1FAFZv6fvks1a3ZQ6PBX6NjmLTAkEuga8=;
 b=o0eucdAEDL2GvIIMRTGNayM8DmGmiIkjJkDrUpiYYaUCPV8tXatCVc/XS/zFrnkYUE
 POG3lTVD+M/uVLdACQszLt0lHb7K4zRYHF/kaiJt2hAVPRR7JEw02l0ZW9v5uQqUQGZd
 SdvCsnhM6kwXQqLCRb+nZiGpqi4zmkpRpqNPUpFAZ0dOV6ifnXI6qweiMGph/fp3wZqQ
 I7zGWLlTy8fivoyNjBb/0gkhLxVYAefLaWt5OJqySfndteaNZ3ylyHr4daKhGgI5oGAg
 FwfztN+s5EI8n2feZ9+vIuNLEIcxGbqsLqCYTLoab35nfKejEFlpBBSKHMuGDeP+mk+t
 5Ykg==
X-Gm-Message-State: AOJu0Yx4dU2TySEsBp1J8W6Nb8ZP7i00GQtQTa16bnOSULs4378aO51N
 oXJiKNXqsIJ2aMrd281KQROKA/Z1V1rBziOj1osP5RdEbwks92kadjmroWIfC2lf2abVxSh3rGf
 eUUoH
X-Gm-Gg: ASbGnctm7meYjs/ZiDaxDp+TOlWM1IIrGFtpmFqLqdZSovllre5QJVY5pvskXhBGLcn
 yECPQQgZCfYlTK0llUgC0iOllBmuOrysDVHYuKpUL791fikRH2FCf8KVnXmLGR9XALX+p9zXs/0
 m+q0ptaKSwcW+PUmkKRSzH928Gc9GrxbUtE6ZsXuyd02oaJxH12ZeiprpGB7J2IGHGUhYnaR6Wo
 7EPRQihZjodHLrXhEbcs0pMOzVz/lSBNmtY7fF53AvvaYVRHK+op6ksE6TnXYT1nr05uxXel/XH
 B8hAy1Q/U+8gC59uOPVxPbqjGtcsHevKRLdrd4rccgL76wM74I5bJ0eY/qDBk/KEgFtzPwwIHQH
 ySiALelxZOfE+HVWN/e6hcCYmDmONr70TeKYVZd49iwRlxwWols36
X-Google-Smtp-Source: AGHT+IEosum/4TZ91G7txYa9SurB6rrnIDIP9hBgtSUvqA067eduwTxnPzLmuyc1yYEulrxyW2hxzA==
X-Received: by 2002:a5d:5d0a:0:b0:3c7:6348:4086 with SMTP id
 ffacd0b85a97d-3c763484467mr5982792f8f.1.1756173763425; 
 Mon, 25 Aug 2025 19:02:43 -0700 (PDT)
Received: from localhost (111-240-141-138.dynamic-ip.hinet.net.
 [111.240.141.138]) by smtp.gmail.com with UTF8SMTPSA id
 d2e1a72fcca58-771f7fe29b0sm571649b3a.9.2025.08.25.19.02.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 25 Aug 2025 19:02:43 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v3 12/12] docs: Document argon2 and argon2_test
Date: Tue, 26 Aug 2025 10:01:58 +0800
Message-ID: <20250826020158.738-13-glin@suse.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20250826020158.738-1-glin@suse.com>
References: <20250826020158.738-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::332;
 envelope-from=glin@suse.com; helo=mail-wm1-x332.google.com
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
From: Gary Lin via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Gary Lin <glin@suse.com>, Daniel Kiper <daniel.kiper@oracle.com>,
 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>,
 Glenn Washburn <development@efficientek.com>, Michael Chang <mchang@suse.com>,
 Waldemar Brodkorb <wbx@openadk.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

RG9jdW1lbnQgdGhlIGFyZ29uMiBhbmQgYXJnb24yX3Rlc3QgbW9kdWxlcy4KClNpZ25lZC1vZmYt
Ynk6IEdhcnkgTGluIDxnbGluQHN1c2UuY29tPgpUZXN0ZWQtQnk6IFdhbGRlbWFyIEJyb2Rrb3Ji
IDx3YnhAb3BlbmFkay5vcmc+ClJldmlld2VkLWJ5OiBWbGFkaW1pciBTZXJiaW5lbmtvPHBoY29k
ZXJAZ21haWwuY29tPgotLS0KIGRvY3MvZ3J1Yi50ZXhpIHwgMTEgKysrKysrKysrKysKIDEgZmls
ZSBjaGFuZ2VkLCAxMSBpbnNlcnRpb25zKCspCgpkaWZmIC0tZ2l0IGEvZG9jcy9ncnViLnRleGkg
Yi9kb2NzL2dydWIudGV4aQppbmRleCAzNGIzNDg0ZGMuLmIzOTA4ZWNmNiAxMDA2NDQKLS0tIGEv
ZG9jcy9ncnViLnRleGkKKysrIGIvZG9jcy9ncnViLnRleGkKQEAgLTM4ODksNiArMzg4OSw4IEBA
IE1vZHVsZXMgY2FuIGJlIGxvYWRlZCB2aWEgdGhlIEBjb21tYW5ke2luc21vZH0gKEBweHJlZntp
bnNtb2R9KSBjb21tYW5kLgogKiBhb3V0X21vZHVsZTo6CiAqIGFwcGxlbGRyX21vZHVsZTo6CiAq
IGFyY2hlbHBfbW9kdWxlOjoKKyogYXJnb24yX21vZHVsZTo6CisqIGFyZ29uMl90ZXN0X21vZHVs
ZTo6CiAqIGF0X2tleWJvYXJkX21vZHVsZTo6CiAqIGF0YV9tb2R1bGU6OgogKiBiYWNrdHJhY2Vf
bW9kdWxlOjoKQEAgLTQyNDQsNiArNDI0NiwxNSBAQCBjb21wdXRlciAoSW50ZWwgYmFzZWQgTWFj
cykuCiBUaGlzIG1vZHVsZSBwcm92aWRlcyBBcmNoaXZlIEhlbHBlciBmdW5jdGlvbnMgZm9yIGFy
Y2hpdmUgYmFzZWQgZmlsZSBzeXN0ZW1zCiBzdWNoIGFzIFRBUiBhbmQgQ1BJTyBhcmNoaXZlcy4K
IAorQG5vZGUgYXJnb24yX21vZHVsZQorQHNlY3Rpb24gYXJnb24yCitUaGlzIG1vZHVsZSBwcm92
aWRlcyBzdXBwb3J0IGZvciB0aGUgQXJnb24yIGtleSBkZXJpdmF0aW9uIGZ1bmN0aW9uLgorCitA
bm9kZSBhcmdvbjJfdGVzdF9tb2R1bGUKK0BzZWN0aW9uIGFyZ29uMl90ZXN0CitUaGlzIG1vZHVs
ZSBpcyBpbnRlbmRlZCBmb3IgcGVyZm9ybWluZyBhIGZ1bmN0aW9uYWwgdGVzdCBvZiB0aGUgQXJn
b24yCitvcGVyYXRpb24gaW4gR1JVQi4KKwogQG5vZGUgYXRfa2V5Ym9hcmRfbW9kdWxlCiBAc2Vj
dGlvbiBhdF9rZXlib2FyZAogVGhpcyBtb2R1bGUgcHJvdmlkZXMgc3VwcG9ydCBmb3IgdGhlIEFU
IGtleWJvYXJkIGlucHV0IGZvciB0aGUgR1JVQiB0ZXJtaW5hbC4KLS0gCjIuNDMuMAoKCl9fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFp
bGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1h
bi9saXN0aW5mby9ncnViLWRldmVsCg==
