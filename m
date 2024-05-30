Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E3C03C25B74
	for <grub-devel@archiver.kernel.org>; Thu, 30 May 2024 14:14:50 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sCgXA-0001zh-9G; Thu, 30 May 2024 10:13:36 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1sCgX6-0001yM-9X
 for grub-devel@gnu.org; Thu, 30 May 2024 10:13:32 -0400
Received: from smtp-relay-internal-1.canonical.com ([185.125.188.123])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1sCgX4-00024M-Pa
 for grub-devel@gnu.org; Thu, 30 May 2024 10:13:32 -0400
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id 149CB3F220
 for <grub-devel@gnu.org>; Thu, 30 May 2024 14:13:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1717078409;
 bh=OKP20/NbEvDKvi2amIXdXxzT/b4W1klAc3G39SPLQMA=;
 h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
 MIME-Version;
 b=R8o3ZSdYSiUk+KfZXwi8PhH7+BfG+UZccSjRhZThsIUngfvPt7yg+fn2aovGVwsxS
 /DdTHcWvIwIHdUlFmizvEW746/05fDBuGlksuf3QGZLTFVDAdQOWGfb2jAFLoVjOyJ
 quv9Nsw3TYyXLbAsd98MNRsFVauAvMOsSsd0s1/Knt7eVa7JDjAzv+MAIL717QSz7U
 s0SLTNgXUscW6KhELy2LdRBqoVdHBtrFp8Q6SONqtr13Pj76Z3Ns205CizL2za0J6/
 HmWwsPMD7zqcUrVXUS5MEjDh7+K/i2AgpdYJrnWQB9B9NXSw6OR2sk2SKSXsuXfozt
 LjPeRXjctkxDA==
Received: by mail-wm1-f72.google.com with SMTP id
 5b1f17b1804b1-42117a61bccso8454385e9.0
 for <grub-devel@gnu.org>; Thu, 30 May 2024 07:13:29 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1717078408; x=1717683208;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=OKP20/NbEvDKvi2amIXdXxzT/b4W1klAc3G39SPLQMA=;
 b=uHJhHNjB0W9a4Ias2CD31jVQOhKBjyVKkxh2ceM8PyAud49/cOTy7pHdzJsqgO2Bq4
 1nIUnT6oHMlg3j3tKnbVxRe4bDUB6xVEipVLMr63j69DTywAC9uCXYQPh2iELpXmicHd
 mXyDocWzX08pmVn4wBd/m4mgBThfCZN9HLSADo+DPxucnuWqufMExo6T6NgTGNNB62Bd
 8G3nuLef5f+iY6baoe69e4gcjDLUFS5KtD0LJmcd3UXsl7pmGOjaWymWn8u4sV7s7Irq
 FbfEw++FgfM/s1yojlNAANJ8xaR+HSRNupzUR5wGsmWYw5hMRaQ7HBr5pKC/apk6lq7t
 AAgA==
X-Gm-Message-State: AOJu0Yz2QP/6aAYs7EEbrt1dg1hxLfqn0+EA/iOZX0Yv8PN5biK6OCu9
 Ah9rsZJNuXvoxxTwe8Q1isRtzPGQdzW88vz1t3RAax2q11EkPppeG1IkP3mf5EfvOCPqToiTpce
 OhhDJhMPdjjIgOpDMUk16fB9FUn8OIBRtRrD2ABUVMJgeXQYh2oDMtE/sCAE0PSjdTctWwQy0YL
 Y=
X-Received: by 2002:a05:600c:1391:b0:418:f760:abfb with SMTP id
 5b1f17b1804b1-4212780abaemr20733515e9.5.1717078408623; 
 Thu, 30 May 2024 07:13:28 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IHSt64hvwQU3CsDpWIfAGEaK81Bgrws+uH857ZYqBDReyvW/Cbdh3g+arwQNp8cy5HJ0z7FMg==
X-Received: by 2002:a05:600c:1391:b0:418:f760:abfb with SMTP id
 5b1f17b1804b1-4212780abaemr20733395e9.5.1717078408348; 
 Thu, 30 May 2024 07:13:28 -0700 (PDT)
Received: from lungo.lan.mkukri.xyz ([2a01:4b00:d111:4800::4668])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4212706c46fsm26284395e9.28.2024.05.30.07.13.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 30 May 2024 07:13:27 -0700 (PDT)
From: Mate Kukri <mate.kukri@canonical.com>
To: grub-devel@gnu.org
Cc: Peter Jones <pjones@redhat.com>,
 Jan Setje-Eilers <jan.setjeeilers@oracle.com>,
 Mate Kukri <mate.kukri@canonical.com>
Subject: [PATCH v2 03/10] modules: Don't allocate space for non-allocable
 sections.
Date: Thu, 30 May 2024 15:12:35 +0100
Message-Id: <20240530141241.369886-4-mate.kukri@canonical.com>
X-Mailer: git-send-email 2.39.2
In-Reply-To: <20240530141241.369886-1-mate.kukri@canonical.com>
References: <20240530141241.369886-1-mate.kukri@canonical.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=185.125.188.123;
 envelope-from=mate.kukri@canonical.com;
 helo=smtp-relay-internal-1.canonical.com
X-Spam_score_int: -44
X-Spam_score: -4.5
X-Spam_bar: ----
X-Spam_report: (-4.5 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.085,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

RnJvbTogUGV0ZXIgSm9uZXMgPHBqb25lc0ByZWRoYXQuY29tPgoKQ3VycmVudGx5IHdoZW4gbG9h
ZGluZyBncnViIG1vZHVsZXMsIHdlIGFsbG9jYXRlIHNwYWNlIGZvciBhbGwgc2VjdGlvbnMsCmlu
Y2x1ZGluZyB0aG9zZSB3aXRob3V0IFNIRl9BTExPQyBzZXQuICBXZSB0aGVuIGNvcHkgdGhlIHNl
Y3Rpb25zIHRoYXQKL2RvLyBoYXZlIFNIRl9BTExPQyBzZXQgaW50byB0aGUgYWxsb2NhdGVkIG1l
bW9yeSwgbGVhdmluZyBzb21lIG9mIG91cgphbGxvY2F0aW9uIHVudG91Y2hlZCBmb3JldmVyLiAg
QWRkaXRpb25hbGx5LCBvbiBwbGF0Zm9ybXMgd2l0aCBHT1QKZml4dXBzIGFuZCB0cmFtcG9saW5l
cywgd2UgY3VycmVudGx5IGNvbXB1dGUgYWxpZ25tZW50IHJvdW5kLXVwcyBmb3IgdGhlCnNlY3Rp
b25zIGFuZCBzZWN0aW9ucyB3aXRoIHNoX3NpemUgPSAwLgoKVGhpcyBwYXRjaCByZW1vdmVzIHRo
ZSBleHRyYSBzcGFjZSBmcm9tIHRoZSBhbGxvY2F0aW9uIGNvbXB1dGF0aW9uLCBhbmQKbWFrZXMg
dGhlIGFsbG9jYXRpb24gY29tcHV0YXRpb24gbG9vcCBza2lwIGVtcHR5IHNlY3Rpb25zIGFzIHRo
ZSBsb2FkaW5nCmxvb3AgZG9lcy4KClNpZ25lZC1vZmYtYnk6IFBldGVyIEpvbmVzIDxwam9uZXNA
cmVkaGF0LmNvbT4KU2lnbmVkLW9mZi1ieTogSmFuIFNldGplLUVpbGVycyA8amFuLnNldGplZWls
ZXJzQG9yYWNsZS5jb20+ClNpZ25lZC1vZmYtYnk6IE1hdGUgS3VrcmkgPG1hdGUua3VrcmlAY2Fu
b25pY2FsLmNvbT4KUmV2aWV3ZWQtQnk6IFZsYWRpbWlyIFNlcmJpbmVua28KLS0tCiBncnViLWNv
cmUva2Vybi9kbC5jIHwgMyArKysKIDEgZmlsZSBjaGFuZ2VkLCAzIGluc2VydGlvbnMoKykKCmRp
ZmYgLS1naXQgYS9ncnViLWNvcmUva2Vybi9kbC5jIGIvZ3J1Yi1jb3JlL2tlcm4vZGwuYwppbmRl
eCAwYmY0MGNhYTYuLjM3ZGI5ZmFiMCAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2tlcm4vZGwuYwor
KysgYi9ncnViLWNvcmUva2Vybi9kbC5jCkBAIC0yMzcsNiArMjM3LDkgQEAgZ3J1Yl9kbF9sb2Fk
X3NlZ21lbnRzIChncnViX2RsX3QgbW9kLCBjb25zdCBFbGZfRWhkciAqZSkKICAgICAgICBpIDwg
ZS0+ZV9zaG51bTsKICAgICAgICBpKyssIHMgPSAoY29uc3QgRWxmX1NoZHIgKikoKGNvbnN0IGNo
YXIgKikgcyArIGUtPmVfc2hlbnRzaXplKSkKICAgICB7CisgICAgICBpZiAocy0+c2hfc2l6ZSA9
PSAwIHx8ICEocy0+c2hfZmxhZ3MgJiBTSEZfQUxMT0MpKQorCWNvbnRpbnVlOworCiAgICAgICB0
c2l6ZSA9IEFMSUdOX1VQICh0c2l6ZSwgcy0+c2hfYWRkcmFsaWduKSArIHMtPnNoX3NpemU7CiAg
ICAgICBpZiAodGFsaWduIDwgcy0+c2hfYWRkcmFsaWduKQogCXRhbGlnbiA9IHMtPnNoX2FkZHJh
bGlnbjsKLS0gCjIuMzkuMgoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRw
czovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
