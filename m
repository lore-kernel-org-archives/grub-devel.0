Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 8CDE0CF8843
	for <grub-devel@archiver.kernel.org>; Fri,  4 Oct 2024 14:42:53 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1swjVh-0001E3-4q; Fri, 04 Oct 2024 10:42:27 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1swjV9-000199-Ru
 for grub-devel@gnu.org; Fri, 04 Oct 2024 10:41:51 -0400
Received: from smtp-relay-internal-0.canonical.com ([185.125.188.122])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1swjV8-0006Mb-1c
 for grub-devel@gnu.org; Fri, 04 Oct 2024 10:41:51 -0400
Received: from mail-ej1-f70.google.com (mail-ej1-f70.google.com
 [209.85.218.70])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id 1AC8E40666
 for <grub-devel@gnu.org>; Fri,  4 Oct 2024 14:41:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1728052908;
 bh=VUp1Wr8DKpRvr0ighLrDu0CwAogf62R3M78bLzsIvgw=;
 h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
 MIME-Version;
 b=MD1yyTNGUhJXuXRml5iBmGKS4g2oG4YPoBuNpnbogXZTrpFHHARNVQmT5ifkGmA+I
 q8JtRJ4na9JniN14uQomqvniwOEkZDAw27cZuMD6HixwjFOnepDnXuCBv7/5tMakIu
 SNz1cqsw2OLZobbTdbLbE768T/y+GhyuUncJVf3KwU6pZgtPmJsNelUkGgR1jGZ149
 T3EuPNtyXQI+g1ZOQB6xrMYrNm96lQtfyykmn1O+PBJKbNOJ3LwbNMGAROEFt3jH30
 SwVVuA3l3H9np+Q9UHW0g0E9NIuvXHEWfNxBuaFFSzh8cK2pTcJHJAW8CXjGAoqaZO
 ZdGvZ+717cLqw==
Received: by mail-ej1-f70.google.com with SMTP id
 a640c23a62f3a-a8d1095442cso167510466b.3
 for <grub-devel@gnu.org>; Fri, 04 Oct 2024 07:41:48 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1728052903; x=1728657703;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=VUp1Wr8DKpRvr0ighLrDu0CwAogf62R3M78bLzsIvgw=;
 b=EPzbLG5TjipeVc0nG5Rfnxf4PaRXsLYGneyvw28odx2xwbaGbERdanF/RmSVSx2/CP
 uRW9zS2aiBqq5XnN9zKBnb7IRUufWiRmEwWw9QJfScKbMpoMl8VmgllWga+mdoMO+LM0
 83djZq6cu5ttyXcnmrjc70tJZUziKsuMfKvs1ppHk3bsFd7xcc/UKPyQ3MX3S+8v7nqf
 CCE1/L39QEtuKvhijsODhG2WjBdTmKyhDHfhKl9duFHKty229XaB0/YOpcE28b27z+A5
 WKFMEV7rMCzM7+V8J7qoVradM3wM4Z6NV5krFCNqRn/W2+oZA55cIdow/nxTwu2bd609
 LQCQ==
X-Gm-Message-State: AOJu0YzC4VljswvVzq1H1LTh7HFYksJjMabslH++5TTrUEQdb8Qr9sun
 zIIaVsRTLTR+R2acaw5I6a9+mSh3w2RkP4jCpNQu5NnLLbii70YBsGdZ7/OoMEo0xqO3Vk9Nuen
 RAU0M1dRoOecnBgDEAitxVN1O/0Eh1gueRhHSOQWq6wN1LDEtD6v6PUovMW9/6S7ke9fa2cwz
X-Received: by 2002:a17:907:f15c:b0:a98:f1b7:f79f with SMTP id
 a640c23a62f3a-a991bfebf60mr245713066b.63.1728052903141; 
 Fri, 04 Oct 2024 07:41:43 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IEJvPzDJAe0mU6oQNQkIEpUpmeQJobuuutvRObDBsT53KWktwEsDstE13vlf7vQZjudk/5uRQ==
X-Received: by 2002:a17:907:f15c:b0:a98:f1b7:f79f with SMTP id
 a640c23a62f3a-a991bfebf60mr245711266b.63.1728052902694; 
 Fri, 04 Oct 2024 07:41:42 -0700 (PDT)
Received: from lungo.lan.mkukri.xyz ([2a01:4b00:d111:4800::4668])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-a992e623dc4sm64666b.46.2024.10.04.07.41.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Oct 2024 07:41:42 -0700 (PDT)
From: Mate Kukri <mate.kukri@canonical.com>
To: grub-devel@gnu.org
Cc: Mate Kukri <mate.kukri@canonical.com>
Subject: [PATCH v7 10/10] efi: Disallow fallback to legacy Linux loader when
 shim says NX is required.
Date: Fri,  4 Oct 2024 15:41:32 +0100
Message-Id: <20241004144132.193965-11-mate.kukri@canonical.com>
X-Mailer: git-send-email 2.39.2
In-Reply-To: <20241004144132.193965-1-mate.kukri@canonical.com>
References: <20241004144132.193965-1-mate.kukri@canonical.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=185.125.188.122;
 envelope-from=mate.kukri@canonical.com;
 helo=smtp-relay-internal-0.canonical.com
X-Spam_score_int: -44
X-Spam_score: -4.5
X-Spam_bar: ----
X-Spam_report: (-4.5 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.146,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, SPF_HELO_NONE=0.001,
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

U2lnbmVkLW9mZi1ieTogTWF0ZSBLdWtyaSA8bWF0ZS5rdWtyaUBjYW5vbmljYWwuY29tPgotLS0K
IGdydWItY29yZS9rZXJuL2VmaS9zYi5jICAgICAgfCAyOCArKysrKysrKysrKysrKysrKysrKysr
KysrKysrCiBncnViLWNvcmUvbG9hZGVyL2VmaS9saW51eC5jIHwgMTIgKysrKysrKy0tLS0tCiBp
bmNsdWRlL2dydWIvZWZpL2FwaS5oICAgICAgIHwgIDIgKysKIGluY2x1ZGUvZ3J1Yi9lZmkvc2Iu
aCAgICAgICAgfCAgMiArKwogNCBmaWxlcyBjaGFuZ2VkLCAzOSBpbnNlcnRpb25zKCspLCA1IGRl
bGV0aW9ucygtKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9rZXJuL2VmaS9zYi5jIGIvZ3J1Yi1j
b3JlL2tlcm4vZWZpL3NiLmMKaW5kZXggZDNkZTM5NTk5Li5jYmRiMjlhZTEgMTAwNjQ0Ci0tLSBh
L2dydWItY29yZS9rZXJuL2VmaS9zYi5jCisrKyBiL2dydWItY29yZS9rZXJuL2VmaS9zYi5jCkBA
IC0yMjUsMyArMjI1LDMxIEBAIGdydWJfc2hpbV9sb2NrX3ZlcmlmaWVyX3NldHVwICh2b2lkKQog
ICBncnViX2Vudl9zZXQgKCJzaGltX2xvY2siLCAieSIpOwogICBncnViX2Vudl9leHBvcnQgKCJz
aGltX2xvY2siKTsKIH0KKworYm9vbAorZ3J1Yl9lZmlfY2hlY2tfbnhfcmVxdWlyZWQgKHZvaWQp
Cit7CisgIGludCBueF9yZXF1aXJlZCA9IDE7IC8qIGFzc3VtZSByZXF1aXJlZCwgdW5sZXNzIHdl
IGNhbiBwcm92ZSBvdGhlcndpc2UgKi8KKyAgZ3J1Yl9lZmlfc3RhdHVzX3Qgc3RhdHVzOworICBn
cnViX3NpemVfdCBtb2tfcG9saWN5X3N6ID0gMDsKKyAgY2hhciAqbW9rX3BvbGljeSA9IE5VTEw7
CisgIGdydWJfdWludDMyX3QgbW9rX3BvbGljeV9hdHRycyA9IDA7CisKKyAgc3RhdHVzID0gZ3J1
Yl9lZmlfZ2V0X3ZhcmlhYmxlX3dpdGhfYXR0cmlidXRlcyAoIk1va1BvbGljeSIsCisJCQkJCQkg
ICYoZ3J1Yl9ndWlkX3QpIEdSVUJfRUZJX1NISU1fTE9DS19HVUlELAorCQkJCQkJICAmbW9rX3Bv
bGljeV9zeiwKKwkJCQkJCSAgKHZvaWQgKiopJm1va19wb2xpY3ksCisJCQkJCQkgICZtb2tfcG9s
aWN5X2F0dHJzKTsKKyAgaWYgKHN0YXR1cyAhPSBHUlVCX0VGSV9TVUNDRVNTIHx8CisgICAgICBt
b2tfcG9saWN5X3N6ICE9IDEgfHwKKyAgICAgIG1va19wb2xpY3kgPT0gTlVMTCB8fAorICAgICAg
bW9rX3BvbGljeV9hdHRycyAhPSBHUlVCX0VGSV9WQVJJQUJMRV9CT09UU0VSVklDRV9BQ0NFU1Mp
CisgICAgZ290byBvdXQ7CisKKyAgbnhfcmVxdWlyZWQgPSAhIShtb2tfcG9saWN5WzBdICYgR1JV
Ql9NT0tfUE9MSUNZX05YX1JFUVVJUkVEKTsKKworIG91dDoKKyAgZ3J1Yl9mcmVlIChtb2tfcG9s
aWN5KTsKKworICByZXR1cm4gbnhfcmVxdWlyZWQ7Cit9CmRpZmYgLS1naXQgYS9ncnViLWNvcmUv
bG9hZGVyL2VmaS9saW51eC5jIGIvZ3J1Yi1jb3JlL2xvYWRlci9lZmkvbGludXguYwppbmRleCBk
Njg2MGZkYmEuLjg3NjBmMmRhOSAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2xvYWRlci9lZmkvbGlu
dXguYworKysgYi9ncnViLWNvcmUvbG9hZGVyL2VmaS9saW51eC5jCkBAIC00NzMsMjEgKzQ3Mywy
MyBAQCBncnViX2NtZF9saW51eCAoZ3J1Yl9jb21tYW5kX3QgY21kIF9fYXR0cmlidXRlX18gKCh1
bnVzZWQpKSwKIAogICBrZXJuZWxfc2l6ZSA9IGdydWJfZmlsZV9zaXplIChmaWxlKTsKIAotICBp
ZiAoZ3J1Yl9hcmNoX2VmaV9saW51eF9sb2FkX2ltYWdlX2hlYWRlciAoZmlsZSwgJmxoKSAhPSBH
UlVCX0VSUl9OT05FKQogI2lmICFkZWZpbmVkKF9faTM4Nl9fKSAmJiAhZGVmaW5lZChfX3g4Nl82
NF9fKQorICBpZiAoZ3J1Yl9hcmNoX2VmaV9saW51eF9sb2FkX2ltYWdlX2hlYWRlciAoZmlsZSwg
JmxoKSAhPSBHUlVCX0VSUl9OT05FKQogICAgIGdvdG8gZmFpbDsKICNlbHNlCi0gICAgZ290byBm
YWxsYmFjazsKLQotICBpZiAoIWluaXRyZF91c2VfbG9hZGZpbGUyKQorICBpZiAoZ3J1Yl9hcmNo
X2VmaV9saW51eF9sb2FkX2ltYWdlX2hlYWRlciAoZmlsZSwgJmxoKSAhPSBHUlVCX0VSUl9OT05F
IHx8CisgICAgICAhaW5pdHJkX3VzZV9sb2FkZmlsZTIpCiAgICAgeworICAgICAgLyogV2UgY2Fu
bm90IHVzZSB0aGUgbGVnYWN5IGxvYWRlciB3aGVuIE5YIGlzIHJlcXVpcmVkICovCisgICAgICBp
ZiAoZ3J1Yl9lZmlfY2hlY2tfbnhfcmVxdWlyZWQgKCkpCisgICAgICAgIGdvdG8gZmFpbDsKKwog
ICAgICAgLyoKICAgICAgICAqIFRoaXMgaXMgYSBFRkkgc3R1YiBpbWFnZSBidXQgaXQgaXMgdG9v
IG9sZCB0byBpbXBsZW1lbnQgdGhlIExvYWRGaWxlMgogICAgICAgICogYmFzZWQgaW5pdHJkIGxv
YWRpbmcgc2NoZW1lLCBhbmQgTGludXgveDg2IGRvZXMgbm90IHN1cHBvcnQgdGhlIERUCiAgICAg
ICAgKiBiYXNlZCBtZXRob2QgZWl0aGVyLiBTbyBmYWxsIGJhY2sgdG8gdGhlIHg4Ni1zcGVjaWZp
YyBsb2FkZXIgdGhhdAogICAgICAgICogZW50ZXJzIExpbnV4IGluIEVGSSBtb2RlIGJ1dCB3aXRo
b3V0IGdvaW5nIHRocm91Z2ggaXRzIEVGSSBzdHViLgogICAgICAgICovCi1mYWxsYmFjazoKICAg
ICAgIGdydWJfZmlsZV9jbG9zZSAoZmlsZSk7CiAgICAgICByZXR1cm4gZ3J1Yl9jbWRfbGludXhf
eDg2X2xlZ2FjeSAoY21kLCBhcmdjLCBhcmd2KTsKICAgICB9CmRpZmYgLS1naXQgYS9pbmNsdWRl
L2dydWIvZWZpL2FwaS5oIGIvaW5jbHVkZS9ncnViL2VmaS9hcGkuaAppbmRleCA5YWU5MDg3Mjku
LjU3NzFkOTZmMiAxMDA2NDQKLS0tIGEvaW5jbHVkZS9ncnViL2VmaS9hcGkuaAorKysgYi9pbmNs
dWRlL2dydWIvZWZpL2FwaS5oCkBAIC0xNzg1LDYgKzE3ODUsOCBAQCBzdHJ1Y3QgZ3J1Yl9lZmlf
YmxvY2tfaW8KIH07CiB0eXBlZGVmIHN0cnVjdCBncnViX2VmaV9ibG9ja19pbyBncnViX2VmaV9i
bG9ja19pb190OwogCisjZGVmaW5lIEdSVUJfTU9LX1BPTElDWV9OWF9SRVFVSVJFRAkweDEKKwog
c3RydWN0IGdydWJfZWZpX3NoaW1fbG9ja19wcm90b2NvbAogewogICAvKgpkaWZmIC0tZ2l0IGEv
aW5jbHVkZS9ncnViL2VmaS9zYi5oIGIvaW5jbHVkZS9ncnViL2VmaS9zYi5oCmluZGV4IGJmOGQy
ZGI1Zi4uYmU1MTdiMWRjIDEwMDY0NAotLS0gYS9pbmNsdWRlL2dydWIvZWZpL3NiLmgKKysrIGIv
aW5jbHVkZS9ncnViL2VmaS9zYi5oCkBAIC0zMyw2ICszMyw4IEBAIEVYUE9SVF9GVU5DIChncnVi
X2VmaV9nZXRfc2VjdXJlYm9vdCkgKHZvaWQpOwogCiBleHRlcm4gdm9pZAogZ3J1Yl9zaGltX2xv
Y2tfdmVyaWZpZXJfc2V0dXAgKHZvaWQpOworZXh0ZXJuIGJvb2wKK0VYUE9SVF9GVU5DIChncnVi
X2VmaV9jaGVja19ueF9yZXF1aXJlZCkgKHZvaWQpOwogI2Vsc2UKIHN0YXRpYyBpbmxpbmUgZ3J1
Yl91aW50OF90CiBncnViX2VmaV9nZXRfc2VjdXJlYm9vdCAodm9pZCkKLS0gCjIuMzkuMgoKCl9f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwg
bWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFp
bG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
