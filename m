Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 4DEC3C83F12
	for <grub-devel@archiver.kernel.org>; Mon, 28 Aug 2023 21:49:45 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qak70-00069P-MM; Mon, 28 Aug 2023 17:49:30 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <heinrich.schuchardt@canonical.com>)
 id 1qak6y-000699-JE
 for grub-devel@gnu.org; Mon, 28 Aug 2023 17:49:28 -0400
Received: from smtp-relay-canonical-0.canonical.com ([185.125.188.120])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <heinrich.schuchardt@canonical.com>)
 id 1qak6v-0008R6-R9
 for grub-devel@gnu.org; Mon, 28 Aug 2023 17:49:28 -0400
Received: from LT2ubnt.fritz.box (ip-062-143-244-162.um16.pools.vodafone-ip.de
 [62.143.244.162])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-canonical-0.canonical.com (Postfix) with ESMTPSA id 908093F20A; 
 Mon, 28 Aug 2023 21:49:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1693259361;
 bh=PHxzOP0PfyxNyOe0e+rIAPn0mc31cycCQhLrpQ2ok8E=;
 h=From:To:Cc:Subject:Date:Message-Id:MIME-Version;
 b=RKuB32y66bE/MKZsh8zZmLpUneG3EJ4CQQeBjc55PBBYOiS+8ycvqRu2+A5EizkfV
 9DSfh0EaGbohh2vXo7tIMgbJpsSFwDWYTNYLB8Dqoa98N1YE2NddZ79jFpsF8NHKen
 4EOIPqu6avTElBr8h5z3x66WEETOvKyhmzg+NAdvb52uajbkyy6lI5F8+xhpYjNjDx
 vuRM8Cx1TUCF+B/3blf3clCVKFJY3e8a7wrO5UGSp203OvsqWh2GxrBOuDcmyYKRLG
 7tWbalqlFMhDGZ7fE0EdZAXhF89tcZPQKc2li26MmYMNU3urMP0sH8su0PHolcAdlu
 45pMehFH+eaqA==
From: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
To: Daniel Kiper <daniel.kiper@oracle.com>
Cc: GRUB development mailing list <grub-devel@gnu.org>,
 Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
Subject: [PATCH 1/1] efi/gop: require shadow if PixelBltOnly
Date: Mon, 28 Aug 2023 23:50:09 +0200
Message-Id: <20230828215009.118241-1-heinrich.schuchardt@canonical.com>
X-Mailer: git-send-email 2.40.1
MIME-Version: 1.0
Received-SPF: pass client-ip=185.125.188.120;
 envelope-from=heinrich.schuchardt@canonical.com;
 helo=smtp-relay-canonical-0.canonical.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001,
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

SWYgdGhlIEVGSSBncmFwaGljcyBwaXhlbCBmb3JtYXQgaXMgUGl4ZWxCbHRPbmx5LCB3ZSBjYW5u
b3Qgd3JpdGUgZGlyZWN0bHkKdG8gdGhlIGZyYW1lIGJ1ZmZlci4gV2UgbmVlZCB0aGUgc2hhZG93
IGZyYW1lIGJ1ZmZlciB3aGljaCB3ZSBjb3B5IHZpYQp0aGUgQml0Qmx0IG9wZXJhdGlvbiB0byB0
aGUgaGFyZHdhcmUuCgpJZiB0aGUgcGl4ZWwgZm9ybWF0IGlzIFBpeGVsQmx0T25seSBhbmQgYWxs
b2NhdGlvbiBvZiB0aGUgc2hhZG93IGZyYW1lCmJ1ZmZlciBmYWlscywgd2UgbXVzdCByYWlzZSBh
biBlcnJvciB0byBzaWduYWwgdGhhdCB0aGUgRUZJIEdPUCBwcm90b2NvbCBpcwpub3QgdXNhYmxl
LgoKU2lnbmVkLW9mZi1ieTogSGVpbnJpY2ggU2NodWNoYXJkdCA8aGVpbnJpY2guc2NodWNoYXJk
dEBjYW5vbmljYWwuY29tPgotLS0KIGdydWItY29yZS92aWRlby9lZmlfZ29wLmMgfCA0ICsrKysK
IDEgZmlsZSBjaGFuZ2VkLCA0IGluc2VydGlvbnMoKykKCmRpZmYgLS1naXQgYS9ncnViLWNvcmUv
dmlkZW8vZWZpX2dvcC5jIGIvZ3J1Yi1jb3JlL3ZpZGVvL2VmaV9nb3AuYwppbmRleCA3MjQ3YWVl
YTcuLjA5ZWU3MWI0NSAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL3ZpZGVvL2VmaV9nb3AuYworKysg
Yi9ncnViLWNvcmUvdmlkZW8vZWZpX2dvcC5jCkBAIC00ODAsNiArNDgwLDEwIEBAIGdydWJfdmlk
ZW9fZ29wX3NldHVwICh1bnNpZ25lZCBpbnQgd2lkdGgsIHVuc2lnbmVkIGludCBoZWlnaHQsCiAg
IGlmICghYnVmZmVyKQogICAgIHsKICAgICAgIGdydWJfZHByaW50ZiAoInZpZGVvIiwgIkdPUDog
Y291bGRuJ3QgYWxsb2NhdGUgc2hhZG93XG4iKTsKKyAgICAgIGlmIChpbmZvLT5waXhlbF9mb3Jt
YXQgPT0gR1JVQl9FRklfR09UX0JMVF9PTkxZKQorICAgICAgICB7CisgICAgICAgICAgcmV0dXJu
IGdydWJfZXJyb3IgKEdSVUJfRVJSX09VVF9PRl9NRU1PUlksIE5fKCJvdXQgb2YgbWVtb3J5Iikp
OworICAgICAgICB9CiAgICAgICBncnViX2Vycm5vID0gMDsKICAgICAgIGdydWJfdmlkZW9fZ29w
X2ZpbGxfbW9kZV9pbmZvIChnb3AtPm1vZGUtPm1vZGUsIGluZm8sCiAJCQkJICAgICAmZnJhbWVi
dWZmZXIubW9kZV9pbmZvKTsKLS0gCjIuNDAuMQoKCl9fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxA
Z251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVs
Cg==
