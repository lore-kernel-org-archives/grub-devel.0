Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id BDF70C04A94
	for <grub-devel@archiver.kernel.org>; Mon, 14 Aug 2023 18:58:24 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qVcl4-0001hL-Gc; Mon, 14 Aug 2023 14:57:42 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qVcky-0001Dm-Ow
 for grub-devel@gnu.org; Mon, 14 Aug 2023 14:57:36 -0400
Received: from mail-vk1-xa2f.google.com ([2607:f8b0:4864:20::a2f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qVcku-00008x-FG
 for grub-devel@gnu.org; Mon, 14 Aug 2023 14:57:35 -0400
Received: by mail-vk1-xa2f.google.com with SMTP id
 71dfb90a1353d-487442d5e49so1685868e0c.2
 for <grub-devel@gnu.org>; Mon, 14 Aug 2023 11:57:30 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20221208.gappssmtp.com; s=20221208; t=1692039449;
 x=1692644249; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=M37flTRo+LTkACgI7u5epzlnEbcYDsw6ayEyzJt1GaU=;
 b=uuTjjuaQuWHlt6+IzvFZSjRHSRAWtaqcWownTlD9ZQ69cRfIB4pNqyamYaSBjQlqVk
 O8/P1K+nQz0EhXDmA6zdJ9n7aAT9dqkXeC7Uveg5O/gHx9gz5HsW4mitGH0ecbR+8Gvr
 jnX2nZ+9/Om3hI+DqHcpCBqrWWve4U7SoLl9YaWH9Uq7tjOHsfU4P7iFA01QywLNOOhp
 DoSsJsQla4w/E2Les7ulm6lU3LCK2hvlUz+gOXRdP7p512nSBBcAsViKqtC/NHwUOKRo
 7hBNAUtMCkj8+mxk3HT4gUbKdIiRLaDNbZumsjhgze5h9OvSCk6YAsSoi8UZPYi/M/mG
 stnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1692039449; x=1692644249;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=M37flTRo+LTkACgI7u5epzlnEbcYDsw6ayEyzJt1GaU=;
 b=BNPWSkuAKuct0+wonkRomEy5BR6IGsGdVwjwzQb0SIBni5Z0cdEwZB+jq6ou+XbQSG
 FC/tQ5ISuHVU98SSdEgMLOaMG857pKoEut1heWEIJs5gmPUE5hOG5rsKLIG5pjL9LcP6
 d36KJxS5+gqtBUUOKogy1eMjp/iJMNUWlj1350sqVC40PULXTEdNbAIniHWRPlG3MqYf
 9cxQwTV6DMkoCPxLLYBqntXWSpWjWQ3Ba0jO9SWt2eZB50JTcZN0C1BMUuvoexx/oc4E
 NCLcKOLn+/xMStFmSk7EPneqyUx5ilpc3mgwHCKFk596d+E5/Sc9tCONh8QtQrBUtBiQ
 JgNA==
X-Gm-Message-State: AOJu0YyYY0EOjGs8qeUUoP4Pl/flv5YSD2VPx3f9sjdOugAYX04M1OW7
 nmp9qifbzYGGKFPUzqLXqIat4NqJsdyn6ISiHB0=
X-Google-Smtp-Source: AGHT+IGy8hTrRnAXnky1i3nBJSVlPjN5VTgBBKbiRMOw5YnOXZfpSUrWau+ufx6AehNzrRgjtDgW+A==
X-Received: by 2002:a1f:4941:0:b0:486:47fc:a6a2 with SMTP id
 w62-20020a1f4941000000b0048647fca6a2mr12287308vka.9.1692039449092; 
 Mon, 14 Aug 2023 11:57:29 -0700 (PDT)
Received: from localhost.localdomain ([37.218.244.249])
 by smtp.gmail.com with ESMTPSA id
 f18-20020ac5c5b2000000b00486051dc660sm1610524vkl.3.2023.08.14.11.57.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Aug 2023 11:57:28 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <dkiper@net-space.pl>
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PATCH 0/4] More ls improvements
Date: Mon, 14 Aug 2023 13:57:06 -0500
Message-Id: <cover.1692039025.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::a2f;
 envelope-from=development@efficientek.com; helo=mail-vk1-xa2f.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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

Q3VycmVudGx5IHdoZW4gZ2l2ZW4gYSBwYXRoIHRvIGEgZmlsZSwgbHMgd2lsbCBvcGVuIHRoZSBm
aWxlIHRvIGRldGVybWluZQppZiBpdHMgaXMgdmFsaWQgYW5kIHRoZW4gcnVuIHRoZSBhcHByb3By
aWF0ZSBwcmludCBmdW5jdGlvbiwgaW4gY29udHJhc3QgdG8KZGlyZWN0b3J5IGFyZ3VtZW50cyB0
aGF0IHVzZSB0aGUgZGlyZWN0b3J5IGl0ZXJhdG9yIGFuZCBjYWxsYmFjayBvbiBlYWNoCmZpbGUu
IE9uZSBpc3N1ZSB3aXRoIHRoaXMgaXMgdGhhdCBvcGVuaW5nIGEgZmlsZSBkb2VzIG5vdCBhbGxv
dyBhY2Nlc3MgdG8KaXRzIG1vZGlmaWNhdGlvbiB0aW1lIGluZm9ybWF0aW9uLCB3aGVyZWFzIHRo
ZSBpbmZvIG9iamVjdCBmcm9tIHRoZSBjYWxsYmFjawpjYWxsZWQgYnkgdGhlIGRpcmVjdG9yeSBp
dGVyYXRvciBkb2VzIGFuZCB0aGUgbG9uZ2xpc3QgcHJpbnQgZnVuY3Rpb24gd2lsbApwcmludCB0
aGUgbW9kaWZpY2F0aW9uIHRpbWUgaWYgcHJlc2VudC4gVGhlIHJlc3VsdCBpcyB0aGF0IHdoZW4g
bG9uZ2xpc3RpbmcKbHMgYXJndW1lbnRzLCBkaXJlY3RvcnkgYXJndW1lbnRzIHNob3cgbW9kaXRp
Y2F0aW9uIHRpbWVzIGJ1dCBmaWxlIGFyZ3VtZW50cwpkbyBub3QuIFBhdGNoIDIgcmVjdGlmaWVz
IHRoaXMgYW4gaW4gdGhlIHByb2Nlc3Mgc2ltcGxpZmllcyB0aGUgY29kZSBwYXRoCmJ5IHVzaW5n
IHRoZSBkaXJlY3RvcnkgaXRlcmF0b3IgZm9yIGZpbGUgYXJndW1lbnRzIGFzIHdlbGwuCgpUaGUg
aW1wbGVtZW50YXRpb24gb2YgcGF0Y2ggMiBleHBvc2VkIGEgYnVnIGluIGdydWJfZGlza19yZWFk
KCkgd2hpY2ggaXMKZml4ZWQgaW4gcGF0Y2ggMS4KClBhdGNoZXMgMyBhbmQgNCBhaW0gdG8gbWFr
ZSB0aGUgb3V0cHV0IG9mIEdSVUIncyBscyBsb29rIG1vcmUgbGlrZSBHTlUncwpscyBvdXRwdXQu
IEFuZCBwYXRjaCA0IGFsc28gZml4ZXMgYW4gaXNzdWUgd2hlcmUgdGhlcmUgYXJlIGJsYW5rIGxp
bmVzCmJldHdlZW4gY29uc2VjdXRpdmUgZmlsZSBhcmd1bWVudHMuCgpHbGVubgoKR2xlbm4gV2Fz
aGJ1cm4gKDQpOgogIGRpc2s6IFJlc2V0IGdydWJfZXJybm8gdXBvbiBlbnRlcmluZyBncnViX2Rp
c2tfcmVhZCgpCiAgY29tbWFuZHMvbHM6IEFsbG93IHByaW50aW5nIG10aW1lIGZvciBmaWxlIGFy
Z3VtZW50cwogIGNvbW1hbmRzL2xzOiBBZGQgZGlyZWN0b3J5IGhlYWRlciBmb3IgZGlyIGFyZ3Mg
YW5kIHByaW50IGZ1bGwgcGF0aHMKICAgIGZvciBmaWxlIGFyZ3MKICBjb21tYW5kcy9sczogUHJv
cGVyIGxpbmUgYnJlYWtzIGJldHdlZW4gYXJndW1lbnRzCgogZ3J1Yi1jb3JlL2NvbW1hbmRzL2xz
LmMgfCAxMTcgKysrKysrKysrKysrKysrKysrKysrKystLS0tLS0tLS0tLS0tLS0tLQogZ3J1Yi1j
b3JlL2tlcm4vZGlzay5jICAgfCAgIDIgKwogMiBmaWxlcyBjaGFuZ2VkLCA3MSBpbnNlcnRpb25z
KCspLCA0OCBkZWxldGlvbnMoLSkKCi0tIAoyLjM0LjEKCgpfX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRl
dmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1k
ZXZlbAo=
