Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C25CFCA1005
	for <grub-devel@archiver.kernel.org>; Tue,  2 Sep 2025 07:19:14 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1utLI0-0001dV-Kk; Tue, 02 Sep 2025 03:18:49 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1utLHz-0001cw-0o
 for grub-devel@gnu.org; Tue, 02 Sep 2025 03:18:47 -0400
Received: from mail-wr1-x42e.google.com ([2a00:1450:4864:20::42e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1utLHw-0005Tc-VM
 for grub-devel@gnu.org; Tue, 02 Sep 2025 03:18:46 -0400
Received: by mail-wr1-x42e.google.com with SMTP id
 ffacd0b85a97d-3cdfb1ff7aeso2471781f8f.2
 for <grub-devel@gnu.org>; Tue, 02 Sep 2025 00:18:44 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1756797523; x=1757402323; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=2dxxIMIQEVl+MqejTEoe7Qw0frzJ1mTdBzQJHI18i3Q=;
 b=hFQVQhzMN/iQlqlNwvsSheieWjMWVjmKLWQXY4n92g/O6woY01mJwMtnfe6d9ZzVUO
 1rcqs0uNJtXpvhumTAxycTTZkjo2QLN5WEzH6/L8mKZjK+p7Iq303KbxHqtiGQZ5XSui
 7qhic6mkfu64JLc9iwQn8q6JWKH7BresPZGw6Dq4nYIGZZmpaNDZq1GmVLz4eqhkOmHq
 hIj9XaoDBglVOKhM41crhDz74OjpA/5EEQZR2s4FW6gDSh+8cvA+dZA42LzC/FYNtZTJ
 V9TB7uiu7osRHo30xAIXZ2pP+PKQcDqeNSlhTdCANNDJy63/k2WOSs5MWt7VEkwYGYYY
 RBrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1756797523; x=1757402323;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=2dxxIMIQEVl+MqejTEoe7Qw0frzJ1mTdBzQJHI18i3Q=;
 b=gU9BLvgXNhElW9TeOkfTvYWu0bQRMAKvJOjA+jOFF7CTra3oAUP8lSd0EZPBavKqKB
 PkFWB7xy7KQuwyACwqu3PtYgG6YxgSPElZT/rpdLKjbE1rHzSVDopIOj/LcJkXUC/rpn
 x2pz1mvKHg1VIbiZ5fLODzGY/+AqnfO34cEt6rXnl/eFzez91uoLRdBdAsYSq8PJSjnI
 5eH1zubfmQYEBT66U8gboO/kETLkmGGvfClEvDP7RohdG0OUAqgyEJamfmx075W3ENNy
 HrXsA7edIuVIWl0ffvIEtG/jEzAWTWUJxCCAKhtvJjVepbtCYFqOThHW5kRb66tpAJME
 SmAg==
X-Gm-Message-State: AOJu0YwR0Jbzdr2Tr2cDFTkcFRizWSDxuDGmhCGEPT8LgMs1Co7Qo87I
 QplpSIz6cPu8e9b9bdBSU+1zinaqB1jwaRreWIsjMG2XHP//C8tzdVnc1qzMfwpLj0SmxLLmhzh
 Mpoad
X-Gm-Gg: ASbGncuPMRrmHT4Xd2ZiOeCgd+VPme4iVi3zg+CSl3L6bKnq2Uq6e5Pp7RsgIqwcm1B
 vmght/D/Y0y3t3a/UbQnp5aWsISIX+SwoCYj5MJGRAg+8vCys8yMmy0FoL2AR+4LbWQx2+HGO4N
 TNLVqg89YiPcNcJsbiLYzE+J5k0usasQRxzWw0qxky0VJpq+L/kuOgz51PTEex1r94FjA+wA1MJ
 uexLMj+OYT4hVkVSTemZDzHIG8HXX84w7dZ37i6fDPmE45CafHG9lqe7Zmt0TLL9NnS9Kg9SduG
 TX3bN+Us5Soy8jMIYvzZekiMsVJ5W28gmyIdF9fLvEkryKRRc7dq2kaWCg69s2LmVj2q/TzmbMH
 tKcNUSPbnT8oJcLS2/meLYTEoHuGMKTWjYlLMeykGxHm8ArsfSzA+e09MY1on6+k=
X-Google-Smtp-Source: AGHT+IHIpIaR3i5iRiGclE5BYqh78CIkbIDiNwi6cFZn2erHIcutLwg+ltg1/mUUfzhn+uB/KW2zUA==
X-Received: by 2002:a05:6000:188f:b0:3d5:2c3f:99c0 with SMTP id
 ffacd0b85a97d-3d52c3fa1a5mr5656113f8f.5.1756797523210; 
 Tue, 02 Sep 2025 00:18:43 -0700 (PDT)
Received: from localhost (111-240-149-209.dynamic-ip.hinet.net.
 [111.240.149.209]) by smtp.gmail.com with UTF8SMTPSA id
 d2e1a72fcca58-772396d2b97sm10320610b3a.67.2025.09.02.00.18.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 02 Sep 2025 00:18:42 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v4 12/13] docs: Document argon2 and argon2_test
Date: Tue,  2 Sep 2025 15:18:04 +0800
Message-ID: <20250902071805.2584-13-glin@suse.com>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20250902071805.2584-1-glin@suse.com>
References: <20250902071805.2584-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::42e;
 envelope-from=glin@suse.com; helo=mail-wr1-x42e.google.com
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
IGtleWJvYXJkIGlucHV0IGZvciB0aGUgR1JVQiB0ZXJtaW5hbC4KLS0gCjIuNTEuMAoKCl9fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFp
bGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1h
bi9saXN0aW5mby9ncnViLWRldmVsCg==
