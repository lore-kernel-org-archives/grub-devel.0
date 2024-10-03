Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id CCD9DCF8574
	for <grub-devel@archiver.kernel.org>; Thu,  3 Oct 2024 10:22:05 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1swIxz-0002Pf-W7; Thu, 03 Oct 2024 06:21:52 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1swIxx-0002Lf-Ot
 for grub-devel@gnu.org; Thu, 03 Oct 2024 06:21:49 -0400
Received: from mail-ed1-x52d.google.com ([2a00:1450:4864:20::52d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1swIxv-0008V4-1F
 for grub-devel@gnu.org; Thu, 03 Oct 2024 06:21:49 -0400
Received: by mail-ed1-x52d.google.com with SMTP id
 4fb4d7f45d1cf-5c5cf26b95aso916266a12.3
 for <grub-devel@gnu.org>; Thu, 03 Oct 2024 03:21:46 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1727950905; x=1728555705; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:from:to:cc:subject:date:message-id:reply-to;
 bh=LMNiAYR7aAiiq69OuD5dUnZDdQrQPgjyErygkpbD/xY=;
 b=VZeUdYanmsrnti+hY8bBiNbf9KfZZOKpGplcPPSJe+Aj+VNE6dFReEnXuXMOif2BR6
 W8NyrtAWGqiQG/LAQbYsqYacXSJVyde9qMORHLRgUlxYxSDHbtvHIhFbkql4yly4KYbY
 pwdXnWmsKqz2HtKEkyJ0viRcEjxBGM2YKj0FWBjKuMgnbzbu/5qHgLGWPb9wWsSJfLiA
 FWsjvH9TGnaQ+AU46OU+9nZHVE9DjC8JXElJA8RSGD0c9ChBx8PR73SOml5y/kLEzOjP
 n3iZQX1yY4nCPgAF5EdEoRONXEEHcaDE9OAV4BatLhh6h6+dJKL5DR7WVaadJOwzDLae
 5rIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1727950905; x=1728555705;
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=LMNiAYR7aAiiq69OuD5dUnZDdQrQPgjyErygkpbD/xY=;
 b=f1CqPR8S0jErY2oqKqHsE6wQg3Jy4sYwol4Zu3amLVStlkrfah68jnB2ZfhctuofEf
 EUIVzf5r766RK/a6EvdnZHTfyKWj/NMChJCaTRjxtQ27MO1UX6+dHU+vCdMgQeUrQN5V
 c1XGo/61sKsrF5BMjujCuHWcwGFfiNAFG1PX8W2RvVGASPHVqNfAIvYK/aher2GF9kyO
 yZf497J45AJExV4ZgMY5iTvmglX46Dsn2fP9S/ZWCdhpflvChTdJzHLRtc4qv4SCSN9U
 nwWvY1sQiYHOtmqEQeX8qxLLTX4q4HkotAR9U6aCLvBSU36gX0hp7VocmZkc5T/Pt+QY
 +GOQ==
X-Gm-Message-State: AOJu0YyRbh0SkuGvNQHydGxqNHBAyTQPl3cQQsgXkIlx0POm/LRDxEtj
 /1LZMqgt5yUwyQjefcnFNxrpKKX9EvZ77ynwejUl8aYAH5MPl9JeLILmSaaOjyWvPHYqSfxFtIF
 X
X-Google-Smtp-Source: AGHT+IFjgBA3lQqTUZkDNkadT3GPy8vMgI6lxN8PALe0gH4liGbi/EZLx8ZuK0VKpe7ekLyCMExhhA==
X-Received: by 2002:a05:6000:2a3:b0:37c:d179:2f72 with SMTP id
 ffacd0b85a97d-37cfb8b53d6mr4321102f8f.3.1727940191619; 
 Thu, 03 Oct 2024 00:23:11 -0700 (PDT)
Received: from localhost
 (2001-b011-300c-9157-7e57-58ff-fec7-948b.dynamic-ip6.hinet.net.
 [2001:b011:300c:9157:7e57:58ff:fec7:948b])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-7e9dcb5ef88sm133625a12.89.2024.10.03.00.23.10
 for <grub-devel@gnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Oct 2024 00:23:10 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH] Fix screen coud be filled with leftover artifacts
Date: Thu,  3 Oct 2024 15:23:08 +0800
Message-ID: <20241003072308.21934-1-mchang@suse.com>
X-Mailer: git-send-email 2.46.1
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::52d;
 envelope-from=mchang@suse.com; helo=mail-ed1-x52d.google.com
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
ZS0+Y29uX291dDsKLS0gCjIuNDYuMQoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9y
ZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
