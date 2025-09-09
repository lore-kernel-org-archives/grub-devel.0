Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id F1F62CAC589
	for <grub-devel@archiver.kernel.org>; Tue,  9 Sep 2025 08:10:31 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uvtQR-0007Qg-9D; Tue, 09 Sep 2025 04:10:04 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1uvtQO-0007PX-Fw
 for grub-devel@gnu.org; Tue, 09 Sep 2025 04:10:00 -0400
Received: from mail-ed1-x531.google.com ([2a00:1450:4864:20::531])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1uvtQJ-0007VR-O6
 for grub-devel@gnu.org; Tue, 09 Sep 2025 04:10:00 -0400
Received: by mail-ed1-x531.google.com with SMTP id
 4fb4d7f45d1cf-62bec18abe6so881637a12.3
 for <grub-devel@gnu.org>; Tue, 09 Sep 2025 01:09:51 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1757405390; x=1758010190; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=WIGDJvbO6maSCVptSdt6HhHODpjmhj3qC7sN5ilwO70=;
 b=BDPrQ0+fz5X8Byr6eNfo4RqXYhozi9UOn79Bp933Y6xArfwde7/G1oOY6PUJBkTjGm
 bLOrGsQgNI305yZuZ7PqHLX3i9SSvZJmg0XVVurH3XHXh78Ze8qbhcYvQhstK5qDsW2E
 qje55cFdqDqR5mwP1kWApjIWbcBVheuSjdW+XwUmrriC/dgwa2qriiCz5CUK2bmg/Y1q
 9B7Hvh+CY88GF5O97gMiMB9/C5sPxB0Locx/ng6TWu85KDE9UurE4wxVCIP5V2glzbr4
 t5UsyOD6Vstyg1+UpKmHJazATSHFNz/KUzpxU290I50yj270gvGVoz9eGtfI6aqr2YAb
 hX1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1757405390; x=1758010190;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=WIGDJvbO6maSCVptSdt6HhHODpjmhj3qC7sN5ilwO70=;
 b=VStDR593UZGEe4hLHYuoLy1xc4PS8qBed1HmSc66drDEuDtKaxLGl0VZtudaLuWIFd
 TlwtRwGozIYsl1ihcxAl4PA6z99G/g2AqtnVqOErq2DV9WEv2rcMiz3tRl5ThuhGMlr+
 +8pPVeKu2qz7ZR5ywh7VEgFchO4SqqzxeJy2LQrsdq2jFERuvoRcKs3EQyZ6Bxzchxy+
 BM9NeIyTH4DgZakZ+DkaTXzNdQZdwAtz+obcNTeX8Mp5Dfv5tusjHNb8kozu527LB4EU
 /5xyLUSPDaGiF66MUSOMsUuB0Iv6hVDDvDioEY+MG3Te7no+THh34wCvatZyT70vpraI
 0mbQ==
X-Gm-Message-State: AOJu0Yz0RJY9kzvmlaKEzrjxTAQdaj+FMzPjcgX9jMASGYdidiJfUoOh
 Qj6NU1a9yQJ15OZjlQepKdvO500943jPM7pzXeIYV7PAJK1bQeuqV2kZjCniis9gkd9Dv5K6qCR
 Rosz1
X-Gm-Gg: ASbGncs1Pz2gZtV1HpjNM8SOardJ65V8UeCWQPBiYUE3ax5DbyTfKnAv7gDp3UnK7o7
 iCQJc5tBask8YCU3YYsMp83xce2msNFZlYOEei89g8w8g/kb8TM5ZueJwmKtcdnPjgwDghSPCCF
 D8hJ8sY4X8rq4gcK5WRAbM3tZEwspZrHQAyn9bmRw/7AfcCzkdWbFLcT9/zLa3wwGaOFfg3s29V
 JZAEWxwvWZT+rshHBdJxYt37M3TcwL+VynQ5u5rx0Yz+o/GLTle0mYMW4LN1xoyyHTm0fCsQFnA
 nROsap9oJ5hFKGfEp+HfAMRTJRG70I+qgQ9ySnKPDpmrLR9/7Ws6tgoxuzcMQKssVYlX/yaepHX
 41Q1CxnsAhCTmeflNoLxDwHkoIa29GvLwrHsgaYSWrPry5A44fDk9EucWJZ59IM0=
X-Google-Smtp-Source: AGHT+IHpdWA9WJplbz6P9sAyN//idBByitQQfvU72V2e43pjfz6eDdLnkhm4u1Zb4zRxq3gKRZa2pw==
X-Received: by 2002:a05:6402:21c1:b0:61e:9307:705f with SMTP id
 4fb4d7f45d1cf-62372bbf0f2mr8244663a12.7.1757405389779; 
 Tue, 09 Sep 2025 01:09:49 -0700 (PDT)
Received: from localhost (111-240-135-247.dynamic-ip.hinet.net.
 [111.240.135.247]) by smtp.gmail.com with UTF8SMTPSA id
 4fb4d7f45d1cf-62c018f6a7esm783419a12.42.2025.09.09.01.09.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 09 Sep 2025 01:09:49 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH 00/10] Enable Hardware Acceleration for SHA2 Family
Date: Tue,  9 Sep 2025 16:09:34 +0800
Message-ID: <20250909080944.30501-1-glin@suse.com>
X-Mailer: git-send-email 2.51.0
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::531;
 envelope-from=glin@suse.com; helo=mail-ed1-x531.google.com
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
 Glenn Washburn <development@efficientek.com>, Michael Chang <mchang@suse.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

VGhpcyBwYXRjaCBzZXJpZXMgc3BlZWRzIHVwIExVS1MgUEJLREYyIHVubG9ja2luZyBieSB1c2lu
ZyBhc3NlbWJseSBmaWxlcwpmcm9tIGxpYmdjcnlwdCAxLjExLjAgdG8gZW5hYmxlIGhhcmR3YXJl
LWFjY2VsZXJhdGVkIFNIQS0yNTYgYW5kIFNIQS01MTIuCgpBcyBhbiBpbml0aWFsIHN0ZXAsIHRo
ZSBzY29wZSBpcyBsaW1pdGVkIHRvIHg4Nl82NCBFRkkgdGFyZ2V0cy4KClBhdGNoIDEgbW9kaWZp
ZXMgYXV0b2NvbmYvYXV0b21ha2UgZmlsZXMgdG8gY2hlY2sgdGhlIGF2YWlsYWJsaXR5IG9mCnNw
ZWNpYWwgQ1BVIGluc3RydWN0aW9ucy4KUGF0Y2ggMiBhbmQgMyBpbnRyb2R1Y2UgdGhlIGZ1bmN0
aW9ucyB0byBlbmFibGUvZGlzYWJsZSB0aGUgaGFyZHdhcmUKZmVhdHVyZXMuClBhdGNoIDQgYW5k
IDUgY29weSB0aGUgc2VsZWN0ZWQgYXNzZW1ibHkgZmlsZXMuClBhdGNoIDYgaW1wbGVtZW50cyBf
Z2NyeV9nZXRfaHdfZmVhdHVyZXMoKSB0byBjb250cm9sIHRoZSBoYXJkd2FyZQpmZWF0dXJlcyBk
ZXRlY3Rpb24gaW4gbGliZ2NyeXB0LgpQYXRjaCA3IGZpeGVzIGEgcG90ZW50aWFsIGJ1aWxkIGVy
cm9yIHdoZW4gY29tcGlsaW5nIHRoZSBJbnRlbCBTSEEKZXh0ZW50aW9uIGZ1bmN0aW9uIGZvciB0
aGUgZ2NyeV9zaGEyNTYgbW9kdWxlLgpQYXRjaCA4IGFuZCA5IGJ1aWxkIHRoZSBnY3J5X3NoYTI1
NiBhbmQgZ2NyeV9zaGE1MTIgbW9kdWxlcyB3aXRoIHRoZQphc3NlbWJseSBmaWxlcy4KUGF0Y2gg
MTAgYWRkcyBhIG5ldyBvcHRpb24gdG8gY3J5cHRvbW91bnQgdG8gZW5hYmxlIGhhcmR3YXJlCmFj
Y2VsZXJhdGlvbi4KCk5PVEU6IFRoZSBsaWJnY3J5cHQgcGF0Y2ggbnVtYmVyaW5nIGJlZ2lucyBh
dCAxMyB0byBmb2xsb3cgdGhlIEFyZ29uMgpwYXRjaCBzZXQoKikuCgooKikgaHR0cHM6Ly9saXN0
cy5nbnUub3JnL2FyY2hpdmUvaHRtbC9ncnViLWRldmVsLzIwMjUtMDkvbXNnMDAwMjAuaHRtbAoK
R2FyeSBMaW4gKDEwKToKICBUd2VhayBhdXRvY29uZi9hdXRvbWFrZSBmaWxlcyB0byBkZXRlY3Qg
eDg2XzY0IGZlYXR1cmVzCiAgbGliL2h3ZmVhdHVyZXMtZ2NyeTogSW50cm9kdWNlIGZ1bmN0aW9u
cyB0byBtYW5hZ2UgaGFyZHdhcmUgZmVhdHVyZXMKICBsaWIvaHdmZWF0dXJlcy1nY3J5OiBFbmFi
bGUgU1NFIGFuZCBBVlggZm9yIHg4Nl82NCBFRkkKICBsaWJnY3J5cHQ6IENvcHkgc2hhMjU2IHg4
Nl82NCBhc3NlbWJseSBmaWxlcwogIGxpYmdjcnlwdDogQ29weSBzaGE1MTIgeDg2XzY0IGFzc2Vt
Ymx5IGZpbGVzCiAgbGliZ2NyeXB0OiBJbXBsZW1lbnQgX2djcnlfZ2V0X2h3X2ZlYXR1cmVzKCkK
ICBsaWJnY3J5cHQ6IERlY2xhcmUgdGhlIHNoYTI1NiBzaGFleHQgZnVuY3Rpb24KICBsaWJnY3J5
cHQ6IEFkZCBoYXJkd2FyZSBhY2NlbGVyYXRpb24gZm9yIGdjcnlfc2hhMjU2CiAgbGliZ2NyeXB0
OiBBZGQgaGFyZHdhcmUgYWNjZWxlcmF0aW9uIGZvciBnY3J5X3NoYTUxMgogIGRpc2svY3J5cHRv
ZGlzazogQWRkICctLWh3LWFjY2VsJyB0byBlbmFibGUgaGFyZHdhcmUgYWNjZWxlcmF0aW9uCgog
TWFrZWZpbGUudXRpbC5kZWYgICAgICAgICAgICAgICAgICAgICAgICAgICAgIHwgICAxICsKIGF1
dG9nZW4uc2ggICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICB8ICAxMSArCiBjb25m
L01ha2VmaWxlLmNvbW1vbiAgICAgICAgICAgICAgICAgICAgICAgICAgfCAgIDIgKwogY29uZi9N
YWtlZmlsZS5leHRyYS1kaXN0ICAgICAgICAgICAgICAgICAgICAgIHwgICA0ICsKIGNvbmZpZ3Vy
ZS5hYyAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICB8IDIzMyArKysrKysrKysrKysr
KysrKwogZG9jcy9ncnViLnRleGkgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIHwgICA1
ICstCiBncnViLWNvcmUvTWFrZWZpbGUuY29yZS5kZWYgICAgICAgICAgICAgICAgICAgfCAgIDIg
KwogZ3J1Yi1jb3JlL2Rpc2svY3J5cHRvZGlzay5jICAgICAgICAgICAgICAgICAgIHwgIDI2ICst
CiBncnViLWNvcmUvbGliL2h3ZmVhdHVyZXMtZ2NyeS5jICAgICAgICAgICAgICAgfCAgNTIgKysr
KwogLi4uL2xpYmdjcnlwdC1wYXRjaGVzLzEzX2FkZF9od2ZlYXR1cmVzLnBhdGNoIHwgIDg3ICsr
KysrKysKIC4uLi8xNF9maXhfYnVpbGRfc2hhZXh0LnBhdGNoICAgICAgICAgICAgICAgICB8ICAz
NSArKysKIC4uLi8xNV9idWlsZF9zaGEyNTZfeDg2XzY0X2VmaV9vcHRfY29kZS5wYXRjaCB8ICA0
MyArKysKIC4uLi8xNl9idWlsZF9zaGE1MTJfeDg2XzY0X2VmaV9vcHRfY29kZS5wYXRjaCB8ICAz
NSArKysKIGdydWItY29yZS9saWIveDg2XzY0L2VmaS9od2ZlYXR1cmVzLWdjcnkuYyAgICB8IDI0
NCArKysrKysrKysrKysrKysrKysKIGdydWItY29yZS9ub3JtYWwvbWFpbi5jICAgICAgICAgICAg
ICAgICAgICAgICB8ICAgMiArLQogaW5jbHVkZS9ncnViL2NyeXB0by5oICAgICAgICAgICAgICAg
ICAgICAgICAgIHwgICA3ICstCiBpbmNsdWRlL2dydWIvaHdmZWF0dXJlcy1nY3J5LmggICAgICAg
ICAgICAgICAgfCAgMjYgKysKIGluY2x1ZGUvZ3J1Yi94ODZfNjQvY3B1aWQuaCAgICAgICAgICAg
ICAgICAgICB8ICAgMSArCiBpbmNsdWRlL2dydWIveDg2XzY0L2VmaS9od2ZlYXR1cmVzLWdjcnku
aCAgICAgfCAgMjUgKysKIDE5IGZpbGVzIGNoYW5nZWQsIDgzMyBpbnNlcnRpb25zKCspLCA4IGRl
bGV0aW9ucygtKQogY3JlYXRlIG1vZGUgMTAwNjQ0IGdydWItY29yZS9saWIvaHdmZWF0dXJlcy1n
Y3J5LmMKIGNyZWF0ZSBtb2RlIDEwMDY0NCBncnViLWNvcmUvbGliL2xpYmdjcnlwdC1wYXRjaGVz
LzEzX2FkZF9od2ZlYXR1cmVzLnBhdGNoCiBjcmVhdGUgbW9kZSAxMDA2NDQgZ3J1Yi1jb3JlL2xp
Yi9saWJnY3J5cHQtcGF0Y2hlcy8xNF9maXhfYnVpbGRfc2hhZXh0LnBhdGNoCiBjcmVhdGUgbW9k
ZSAxMDA2NDQgZ3J1Yi1jb3JlL2xpYi9saWJnY3J5cHQtcGF0Y2hlcy8xNV9idWlsZF9zaGEyNTZf
eDg2XzY0X2VmaV9vcHRfY29kZS5wYXRjaAogY3JlYXRlIG1vZGUgMTAwNjQ0IGdydWItY29yZS9s
aWIvbGliZ2NyeXB0LXBhdGNoZXMvMTZfYnVpbGRfc2hhNTEyX3g4Nl82NF9lZmlfb3B0X2NvZGUu
cGF0Y2gKIGNyZWF0ZSBtb2RlIDEwMDY0NCBncnViLWNvcmUvbGliL3g4Nl82NC9lZmkvaHdmZWF0
dXJlcy1nY3J5LmMKIGNyZWF0ZSBtb2RlIDEwMDY0NCBpbmNsdWRlL2dydWIvaHdmZWF0dXJlcy1n
Y3J5LmgKIGNyZWF0ZSBtb2RlIDEwMDY0NCBpbmNsdWRlL2dydWIveDg2XzY0L2NwdWlkLmgKIGNy
ZWF0ZSBtb2RlIDEwMDY0NCBpbmNsdWRlL2dydWIveDg2XzY0L2VmaS9od2ZlYXR1cmVzLWdjcnku
aAoKLS0gCjIuNTEuMAoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczov
L2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
