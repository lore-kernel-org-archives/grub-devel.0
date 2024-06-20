Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A67C5C2BA18
	for <grub-devel@archiver.kernel.org>; Thu, 20 Jun 2024 06:49:26 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sKBbU-0003Dh-5T; Thu, 20 Jun 2024 02:49:04 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1sKBbS-0003Ca-Tx
 for grub-devel@gnu.org; Thu, 20 Jun 2024 02:49:02 -0400
Received: from mail-wm1-x334.google.com ([2a00:1450:4864:20::334])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1sKBbQ-0004Y5-Tj
 for grub-devel@gnu.org; Thu, 20 Jun 2024 02:49:02 -0400
Received: by mail-wm1-x334.google.com with SMTP id
 5b1f17b1804b1-42108856c33so10037035e9.1
 for <grub-devel@gnu.org>; Wed, 19 Jun 2024 23:48:59 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1718866138; x=1719470938; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:from:to:cc:subject:date:message-id:reply-to;
 bh=zrOCqXd+6rc4xbOsBkHW21g7TxuQIfOO/4O543ihiqk=;
 b=gWmBDEY/TDdce9/qogTrSJDUEcLzCya5xq/CPVFLhm3cF2vPJpE9UOE+Swt2/6rlX8
 j5xQAAiemR3Mky5dwMICa675ShYx1K0hzxeUZiZ5qREMXAwylZo8brT6A8zIIf4SFOQ6
 xnp4T7WDm1FFgpcFOxqFWWDmJe6UcUKys7UYJO8OJSZVVGdTBDZXNyX/tQ4muP1ktIB9
 Cc5LH4sLZ76VdO5HusbHPgj3Kq9RvFaZd5r3gFfCOqw4UPI0U6WXtOrFehUAkGxPcO70
 hV+GKgcFepx1ktBHwCBp5wrz/ngL76xHnRkfgxjDzbOPDZfmONFpXekrPuFT+raAA9Gu
 FTAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1718866138; x=1719470938;
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=zrOCqXd+6rc4xbOsBkHW21g7TxuQIfOO/4O543ihiqk=;
 b=SmYyghGECjBlC6/QOS0MdgoYVdAvzLN/afgdiKl8BVfMEoFEOLRC6jBQIfttXFyDOs
 SJKRW1pqyKvxTf7DNScaL8q9dufqospJs+D6pL+iKFgQ6n5nwM/9V808BGp3niUoAJT0
 IKLGu3p1npzJIwhKA6UKP+BrPxAAvYVjllHb9JUys97G6+2tif3NEW6kH3NWqLZuG9K/
 ccTvjxaix1MxdnXmMKxNbRHAbBBB1/W2+2Jg8Jc+G5OUh7ahpwLEbnkQsecPeKnLWXGX
 aPoNrChFnLg3ZnfoS6v6dSEdWQQabsgiGcdkMlaZGVLZtXJ5PIS+YnhXWRuL2UH+EJnd
 efjw==
X-Gm-Message-State: AOJu0YzlvlXSdkYPKVj/peA0RTvWbpNDT58zz3AZSFwGv4yvF34qaDvk
 CRc4gwVbSRaokkdlwZSZ6UuKs5k83koCLHsyAtgeZH87cu2K1PwZW+xJT7kG6sxEE28D8lZDNrO
 g
X-Google-Smtp-Source: AGHT+IE+c+dwvESlpdvrxJwCqDIS/NX9aQw8+WQoK+7f2kSrIqvnQ4BUiiF/v3OhqfUOhBYEzFPenQ==
X-Received: by 2002:a5d:4705:0:b0:363:b3ea:7290 with SMTP id
 ffacd0b85a97d-363b3ea733emr2798671f8f.20.1718866138200; 
 Wed, 19 Jun 2024 23:48:58 -0700 (PDT)
Received: from localhost (118-168-150-11.dynamic-ip.hinet.net.
 [118.168.150.11]) by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-705ccb6dfcasm12121708b3a.172.2024.06.19.23.48.57
 for <grub-devel@gnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 19 Jun 2024 23:48:57 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH] Fix screen coud be filled with leftover artifacts
Date: Thu, 20 Jun 2024 14:48:55 +0800
Message-ID: <20240620064855.1871-1-mchang@suse.com>
X-Mailer: git-send-email 2.45.2
MIME-Version: 1.0
Received-SPF: permerror client-ip=2a00:1450:4864:20::334;
 envelope-from=mchang@suse.com; helo=mail-wm1-x334.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
From: Michael Chang via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Michael Chang <mchang@suse.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

QSByZWdyZXNzaW9uIGluIGdydWIgMi4xMiBjYXVzZXMgdGhlIGdydWIgc2NyZWVuIHRvIGJlY29t
ZSBjbHV0dGVyZWQKd2l0aCBhcnRpZmFjdHMgZnJvbSB0aGUgcHJldmlvdXMgc2NyZWVuLCB3aGV0
aGVyIGl0J3MgdGhlIFVFRkkgcG9zdCB1aSwKVUVGSSBzaGVsbCwgb3IgYW55IGdyYXBoaWNhbCBV
SSBydW5uaW5nIGJlZm9yZSBncnViLiB0aGlzIGlzc3VlIG9jY3VycwppbiBzaXR1YXRpb25zIGxp
a2UgYm9vdGluZyBncnViIGZyb20gdGhlIFVFRkkgc2hlbGwgYW5kIGdvaW5nIHN0cmFpZ2h0CnRv
IHRoZSByZXNjdWUgb3IgY29tbWFuZCBzaGVsbCwgY2F1c2luZyB2aXN1YWwgZGlzY29tZm9ydC4K
ClRoZSByZWdyZXNzaW9uIHdhcyBpbnRyb2R1Y2VkIGJ5IGNvbW1pdCAyZDdjM2FiZDggKGVmaS9j
b25zb2xlOiBEbyBub3QKc2V0IHRleHQtbW9kZSB1bnRpbCBpdCBpcyBhY3R1YWxseSBuZWVkZWQp
LiBUbyBhZGRyZXNzIHRoZSBzY3JlZW4KZmxpY2tlcmluZyBpc3N1ZSwgdGhpcyBjb21taXQgc3Vw
cHJlc3NlcyB0aGUgdGV4dC1tb2RlIHNldHRpbmcgdW50aWwgdGhlCmZpcnN0IG91dHB1dCBpcyBy
ZXF1ZXN0ZWQuIEJlZm9yZSB0ZXh0LW1vZGUgaXMgc2V0LCBhbnkgYXR0ZW1wdCB0byBjbGVhcgp0
aGUgc2NyZWVuIGhhcyBubyBlZmZlY3QuIFRoaXMgaW5hY3RpdmUgcGVyaW9kIHJlbmRlcnMgdGhl
IGNsZWFyIHNjcmVlbgppbmVmZmVjdGl2ZSBpbiBlYXJseSBib290IHN0YWdlcywgcG90ZW50aWFs
bHkgbGVhdmluZyBsZWZ0b3ZlciBhcnRpZmFjdHMKdGhhdCB3aWxsIGNsdXR0ZXIgdGhlIGdydWIg
Y29uc29sZSBkaXNwbGF5LCBhcyB0aGVyZSBpcyBubyBndWFyYW50ZWUKdGhlcmUgd2lsbCBhbHdh
eXMgYmUgYSBjbGVhciBzY3JlZW4gYWZ0ZXIgdGhlIGZpcnN0IG91dHB1dC4KClRoZSBpc3N1ZSBp
cyBmaXhlZCBieSBlbnN1cmluZyBncnViX2NvbnNvbGVfY2xzKCkgdG8gd29yayB0aHJvdWdoIGxh
enkKbW9kZS1zZXR0aW5nLCB3aGlsZSBhbHNvIGF2b2lkaW5nIHNjcmVlbiBjbGVhcmluZyBmb3Ig
dGhlIGhpZGRlbiBtZW51LAp3aGljaCB0aGUgZmxpY2tlci1mcmVlIHBhdGNoIGFpbXMgdG8gaW1w
cm92ZS4KCkZpeGVzOiAyZDdjM2FiZDggKGVmaS9jb25zb2xlOiBEbyBub3Qgc2V0IHRleHQtbW9k
ZSB1bnRpbCB3ZSBhY3R1YWxseSBuZWVkIGl0KQpTaWduZWQtb2ZmLWJ5OiBNaWNoYWVsIENoYW5n
IDxtY2hhbmdAc3VzZS5jb20+Ci0tLQogZ3J1Yi1jb3JlL25vcm1hbC9tZW51LmMgICAgICB8IDcg
KysrKy0tLQogZ3J1Yi1jb3JlL3Rlcm0vZWZpL2NvbnNvbGUuYyB8IDIgKy0KIDIgZmlsZXMgY2hh
bmdlZCwgNSBpbnNlcnRpb25zKCspLCA0IGRlbGV0aW9ucygtKQoKZGlmZiAtLWdpdCBhL2dydWIt
Y29yZS9ub3JtYWwvbWVudS5jIGIvZ3J1Yi1jb3JlL25vcm1hbC9tZW51LmMKaW5kZXggNmE5MGUw
OTFmLi5mMjQ1NDRiMjcgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9ub3JtYWwvbWVudS5jCisrKyBi
L2dydWItY29yZS9ub3JtYWwvbWVudS5jCkBAIC04ODEsMTMgKzg4MSwxNCBAQCBzaG93X21lbnUg
KGdydWJfbWVudV90IG1lbnUsIGludCBuZXN0ZWQsIGludCBhdXRvYm9vdGVkKQogICAgICAgaWYg
KCEgZSkKIAljb250aW51ZTsgLyogTWVudSBpcyBlbXB0eS4gICovCiAKLSAgICAgIGdydWJfY2xz
ICgpOwotCiAgICAgICBpZiAoYXV0b19ib290KQogCWdydWJfbWVudV9leGVjdXRlX3dpdGhfZmFs
bGJhY2sgKG1lbnUsIGUsIGF1dG9ib290ZWQsCiAJCQkJCSAmZXhlY3V0aW9uX2NhbGxiYWNrLCAm
bm90aWZ5X2Jvb3QpOwogICAgICAgZWxzZQotCWdydWJfbWVudV9leGVjdXRlX2VudHJ5IChlLCAw
KTsKKwl7CisJICBncnViX2NscyAoKTsKKwkgIGdydWJfbWVudV9leGVjdXRlX2VudHJ5IChlLCAw
KTsKKwl9CiAgICAgICBpZiAoYXV0b2Jvb3RlZCkKIAlicmVhazsKICAgICB9CmRpZmYgLS1naXQg
YS9ncnViLWNvcmUvdGVybS9lZmkvY29uc29sZS5jIGIvZ3J1Yi1jb3JlL3Rlcm0vZWZpL2NvbnNv
bGUuYwppbmRleCBiYjU4N2YzOWQuLjI1OGI1MjczNyAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL3Rl
cm0vZWZpL2NvbnNvbGUuYworKysgYi9ncnViLWNvcmUvdGVybS9lZmkvY29uc29sZS5jCkBAIC00
MzIsNyArNDMyLDcgQEAgZ3J1Yl9jb25zb2xlX2NscyAoc3RydWN0IGdydWJfdGVybV9vdXRwdXQg
KnRlcm0gX19hdHRyaWJ1dGVfXyAoKHVudXNlZCkpKQogICBncnViX2VmaV9zaW1wbGVfdGV4dF9v
dXRwdXRfaW50ZXJmYWNlX3QgKm87CiAgIGdydWJfZWZpX2ludDMyX3Qgb3JpZ19hdHRyOwogCi0g
IGlmIChncnViX2VmaV9pc19maW5pc2hlZCB8fCB0ZXh0X21vZGUgIT0gR1JVQl9URVhUX01PREVf
QVZBSUxBQkxFKQorICBpZiAoZ3J1Yl9wcmVwYXJlX2Zvcl90ZXh0X291dHB1dCAodGVybSkgIT0g
R1JVQl9FUlJfTk9ORSkKICAgICByZXR1cm47CiAKICAgbyA9IGdydWJfZWZpX3N5c3RlbV90YWJs
ZS0+Y29uX291dDsKLS0gCjIuNDUuMgoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9y
ZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
