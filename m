Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 7DA97C25B76
	for <grub-devel@archiver.kernel.org>; Mon,  3 Jun 2024 09:02:42 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sE3aE-0001Ie-QW; Mon, 03 Jun 2024 05:02:26 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1sE3a9-0001Dg-CU
 for grub-devel@gnu.org; Mon, 03 Jun 2024 05:02:21 -0400
Received: from smtp-relay-internal-0.canonical.com ([185.125.188.122])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1sE3a6-0005PZ-G3
 for grub-devel@gnu.org; Mon, 03 Jun 2024 05:02:21 -0400
Received: from mail-lf1-f70.google.com (mail-lf1-f70.google.com
 [209.85.167.70])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id 79940412C1
 for <grub-devel@gnu.org>; Mon,  3 Jun 2024 09:02:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1717405336;
 bh=OKP20/NbEvDKvi2amIXdXxzT/b4W1klAc3G39SPLQMA=;
 h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
 MIME-Version;
 b=M/s5dGXdYobP6rMvVa0g24nxpvGL43I3oHGYTfE/Q4SpuSahEH2fdiVz3be8LJ6Ko
 QrqWJxO4OqKhhF6okLhnH8k3/vPusHk3G1Y0/cHW7anxOY6mQMFBH3wEGG8T3v6T9O
 nyHgY+9gqUDKUJm8ROBI014k/g4EqmAlDIA1U/Nf58j9heq0iwcyvuj7JxD1CuK8oa
 EasX/jEg0tb33r8IABNSpyO10xTt3HsQU8WqrXOz5jiCMlE/mnVDCl6cbtFZ8pcqTZ
 V3apB5QX/Do/fGD9cfMF8phwlc8E37e0tK1vx4HNT1gsbYVfyW+uQY8z3IyhkIgK61
 CKOZPHNstv1CA==
Received: by mail-lf1-f70.google.com with SMTP id
 2adb3069b0e04-52b90dc90easo1354170e87.3
 for <grub-devel@gnu.org>; Mon, 03 Jun 2024 02:02:16 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1717405335; x=1718010135;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=OKP20/NbEvDKvi2amIXdXxzT/b4W1klAc3G39SPLQMA=;
 b=fRNQPDrW8PGk03C2R9xj4kJ0HmM54tmVI/Zkn20VbC3Z7o787BQNVZlyrK7zGYC3vL
 CZV9Y/sCh6LoF8YPkFQIwrK4peH9vq7zi9yuBahD8DEc7NGuxyvnXqtdNXHxlHsGDQaa
 PtoygfqZ0JXC3IFJ+M94GVGG8N7IuyjCFWayBJQ1o23tpikDhtfEbkb7fsMDiC2JJ9HQ
 dEjDBq5PNSNSIPOE1PyIfLM8FJk2b9N3SV8whPQaMXptS43rZ+ckSnWRBkJ+sm+a9kdq
 AoI5RTpBR8ZiIPvfQQ9O9ObeH4aUgV0G/1aCoo/152btbkHPOStQKFvYolgUINX4s9fK
 h6mw==
X-Gm-Message-State: AOJu0Yx+GDkW/HjZv7Gnn+TDfA1Yj8NhMo/9yEr8nbAoS9ZM5wJpJRC4
 aqP1Kx157/Y6UHb1dnrJ18Q9uYwq98Bt9marwtIGqxvqme3wlMcPfPiYCRJsZYTKys5BqpZVb3X
 pYME9l90wH+imQACKX0f4tS4LBv4Kd3vAklkmbKG70gY1yT8ci9AVP1zUaWN85oH+uOMKN2Lzw8
 s=
X-Received: by 2002:ac2:518e:0:b0:51d:1d42:3eef with SMTP id
 2adb3069b0e04-52b89585dfdmr6338740e87.29.1717405335224; 
 Mon, 03 Jun 2024 02:02:15 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IFpdYONflbLGVbrvnodQ5C1AgocFFBtAUYJeNCarjCrmmBPxl2EsOEtwZEKzkB8ACSSC98Thg==
X-Received: by 2002:ac2:518e:0:b0:51d:1d42:3eef with SMTP id
 2adb3069b0e04-52b89585dfdmr6338716e87.29.1717405334924; 
 Mon, 03 Jun 2024 02:02:14 -0700 (PDT)
Received: from lungo.lan.mkukri.xyz ([2a01:4b00:d111:4800::4668])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-35dd062eda6sm8200933f8f.86.2024.06.03.02.02.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 03 Jun 2024 02:02:14 -0700 (PDT)
From: Mate Kukri <mate.kukri@canonical.com>
To: grub-devel@gnu.org
Cc: Peter Jones <pjones@redhat.com>,
 Jan Setje-Eilers <jan.setjeeilers@oracle.com>,
 Mate Kukri <mate.kukri@canonical.com>
Subject: [PATCH v3 03/10] modules: Don't allocate space for non-allocable
 sections.
Date: Mon,  3 Jun 2024 10:02:01 +0100
Message-Id: <20240603090208.337999-4-mate.kukri@canonical.com>
X-Mailer: git-send-email 2.39.2
In-Reply-To: <20240603090208.337999-1-mate.kukri@canonical.com>
References: <20240603090208.337999-1-mate.kukri@canonical.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=185.125.188.122;
 envelope-from=mate.kukri@canonical.com;
 helo=smtp-relay-internal-0.canonical.com
X-Spam_score_int: -45
X-Spam_score: -4.6
X-Spam_bar: ----
X-Spam_report: (-4.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.142,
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
