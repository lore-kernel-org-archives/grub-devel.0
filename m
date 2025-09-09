Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 0CB5ECAC589
	for <grub-devel@archiver.kernel.org>; Tue,  9 Sep 2025 08:11:58 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uvtR4-0007cQ-QW; Tue, 09 Sep 2025 04:10:42 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1uvtR1-0007be-Qb
 for grub-devel@gnu.org; Tue, 09 Sep 2025 04:10:40 -0400
Received: from mail-ej1-x62b.google.com ([2a00:1450:4864:20::62b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1uvtQt-0007mt-Uj
 for grub-devel@gnu.org; Tue, 09 Sep 2025 04:10:39 -0400
Received: by mail-ej1-x62b.google.com with SMTP id
 a640c23a62f3a-b04abcc1356so458430766b.0
 for <grub-devel@gnu.org>; Tue, 09 Sep 2025 01:10:30 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1757405428; x=1758010228; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=Rf1xbFlb7bNdlXaICdy3gZuZSz3qaf6dk4WyT17VO7E=;
 b=DDZtlIMMApfeF1TQZpMLfqyS2AzR3i4ncz23yN5kiRLWZHDWENpLRhkputIUeyviGj
 5Ds3dVGo8cjXwUftmqpz9/AdjHw/IvCNNKoSFYDHGgBx41EloEsWOS3GiQReLsFopgfT
 h/BW44FEG77Ta5BqfssAjGcuga1MC/Pk6sXMLQrc4y2Cjew+bPhUWkvgyVsa+2ec2wKH
 JAQ3uHPPxphKP+tI+q1fh9h+/1du72TQ1w1tPvXOI8heokoClEukqc992kmXbimEPS9D
 NJEmv1vB3dEQ0jI7cQket/pGdPSRdzmS3sQxF4ssUSrAGWC1aJchlRrSE8b1xm6hQNEL
 WzZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1757405428; x=1758010228;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=Rf1xbFlb7bNdlXaICdy3gZuZSz3qaf6dk4WyT17VO7E=;
 b=wuGim7Dv6ol/rLDJYpdMSUGjLD3tfa6n1gWbVqMNhq32L7h9F1zIecH2z6YN0m8oaS
 g/7KtvJwL0AZmxhaLDwpSmUutKMUG8svZUqEv2zD/uXTn0Ft9S9JXW3/7sIT/mTibIuR
 6PaVaE2oZfoW164p4PzbWYJ6Y9+D6i9Knf8l/fK885M5NFGDMucNh1A+Tx12TfOWUZDz
 xgdTMehEEETqgdIxcUrezlYK6V2hF01riD8fF8UCMHGBhaGQKJAxU0lKJF5eZERvol7p
 R5Q0FaywgTw8R7dhxTUapNZho5xlYvahO99AuPGGi+6o2SUCx227ufyjevJe3bGih9Xw
 F8Ig==
X-Gm-Message-State: AOJu0YzDE2/LmZhK4wEvZvnUTwrk3xDyz7915JpNQgsQ8YOrb4ic+nP0
 5pWxd9L3Cg0QJMBA728PTH07lvxZB6Lq81nCF8NvoMuzr3cCQ6F1e95/1W32MGHtZyHtrMMfoQX
 WQQyX
X-Gm-Gg: ASbGncuB85NU/FaYZFpNb1S9GR1uFgwePM60HHZ4b6mqRO3Ft7idm2oO9wpTZ3fbWis
 049Cjzq9p8x8nHNEQ69fw3XBYa1iFnxb7qAZqE1TM6OHuyDoa0KE+vud+eOSiEzn+JMIjgmSwbV
 aaczo1VOrhu+A0l/tyRDwlQO01ouqFQ+fIWmerOOpOBd5rRmWURIlFmdY/rIV6tBy3WV/XJcf+v
 sV5v8busJ/HCrneVj/7/6ZUAdAnHrv6abID+eo0usxM1Wpvy0hjNAB6hdwNVMgGYTDeHBajO88j
 uUBYVTkgq15AHYUkncYl9DSMQ2ogv2QKuXQ+XcxLgtTdbTApRwKE72tyAioKii4pHdKMehnOpxT
 GcBfG7NxI4+XNuV7Xwa16s3IFClBGQUhYJstguNkoKXgl/ehyjYF/
X-Google-Smtp-Source: AGHT+IEG204o7Lz2nB/YPhQZfH4f0bfpfXoiGrcsc9eaE3H4XTa+/Ik4J9YRlvkvyv+bzm6MSyNeCw==
X-Received: by 2002:a17:906:c115:b0:b04:8d6c:507d with SMTP id
 a640c23a62f3a-b04b1792999mr1002758166b.51.1757405428577; 
 Tue, 09 Sep 2025 01:10:28 -0700 (PDT)
Received: from localhost (111-240-135-247.dynamic-ip.hinet.net.
 [111.240.135.247]) by smtp.gmail.com with UTF8SMTPSA id
 4fb4d7f45d1cf-62bfef68629sm798859a12.15.2025.09.09.01.10.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 09 Sep 2025 01:10:28 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH 08/10] libgcrypt: Add hardware acceleration for gcry_sha256
Date: Tue,  9 Sep 2025 16:09:42 +0800
Message-ID: <20250909080944.30501-9-glin@suse.com>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20250909080944.30501-1-glin@suse.com>
References: <20250909080944.30501-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::62b;
 envelope-from=glin@suse.com; helo=mail-ej1-x62b.google.com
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

RW5hYmxlIGhhcmR3YXJlIGFjY2VsZXJhdGlvbiBmb3IgdGhlIGdjcnlfc2hhMjU2IG1vZHVsZSB3
aGVuIGJ1aWxkaW5nCmZvciB0aGUgeDg2XzY0IEVGSSB0YXJnZXQuCgpTaWduZWQtb2ZmLWJ5OiBH
YXJ5IExpbiA8Z2xpbkBzdXNlLmNvbT4KLS0tCiBjb25mL01ha2VmaWxlLmV4dHJhLWRpc3QgICAg
ICAgICAgICAgICAgICAgICAgfCAgMSArCiAuLi4vMTVfYnVpbGRfc2hhMjU2X3g4Nl82NF9lZmlf
b3B0X2NvZGUucGF0Y2ggfCA0MyArKysrKysrKysrKysrKysrKysrCiAyIGZpbGVzIGNoYW5nZWQs
IDQ0IGluc2VydGlvbnMoKykKIGNyZWF0ZSBtb2RlIDEwMDY0NCBncnViLWNvcmUvbGliL2xpYmdj
cnlwdC1wYXRjaGVzLzE1X2J1aWxkX3NoYTI1Nl94ODZfNjRfZWZpX29wdF9jb2RlLnBhdGNoCgpk
aWZmIC0tZ2l0IGEvY29uZi9NYWtlZmlsZS5leHRyYS1kaXN0IGIvY29uZi9NYWtlZmlsZS5leHRy
YS1kaXN0CmluZGV4IDJjNzhhOTcxMi4uZTg1MzlmNzdiIDEwMDY0NAotLS0gYS9jb25mL01ha2Vm
aWxlLmV4dHJhLWRpc3QKKysrIGIvY29uZi9NYWtlZmlsZS5leHRyYS1kaXN0CkBAIC00OSw2ICs0
OSw3IEBAIEVYVFJBX0RJU1QgKz0gZ3J1Yi1jb3JlL2xpYi9saWJnY3J5cHQtcGF0Y2hlcy8xMS1r
ZGYtcmVtb3ZlLXVuc3VwcG9ydGVkLWtkZnMucGF0CiBFWFRSQV9ESVNUICs9IGdydWItY29yZS9s
aWIvbGliZ2NyeXB0LXBhdGNoZXMvMTIta2RmLXVzZS1ncnViX2Rpdm1vZDY0LnBhdGNoCiBFWFRS
QV9ESVNUICs9IGdydWItY29yZS9saWIvbGliZ2NyeXB0LXBhdGNoZXMvMTNfYWRkX2h3ZmVhdHVy
ZXMucGF0Y2gKIEVYVFJBX0RJU1QgKz0gZ3J1Yi1jb3JlL2xpYi9saWJnY3J5cHQtcGF0Y2hlcy8x
NF9maXhfYnVpbGRfc2hhZXh0LnBhdGNoCitFWFRSQV9ESVNUICs9IGdydWItY29yZS9saWIvbGli
Z2NyeXB0LXBhdGNoZXMvMTVfYnVpbGRfc2hhMjU2X3g4Nl82NF9lZmlfb3B0X2NvZGUucGF0Y2gK
IAogRVhUUkFfRElTVCArPSBncnViLWNvcmUvbGliL2xpYnRhc24xLXBhdGNoZXMvMDAwMS1saWJ0
YXNuMS1kaXNhYmxlLWNvZGUtbm90LW5lZWRlZC1pbi1ncnViLnBhdGNoCiBFWFRSQV9ESVNUICs9
IGdydWItY29yZS9saWIvbGlidGFzbjEtcGF0Y2hlcy8wMDAyLWxpYnRhc24xLXJlcGxhY2Utc3Ry
Y2F0LXdpdGgtc3RyY3B5LWluLV9hc24xX3N0cl9jYXQucGF0Y2gKZGlmZiAtLWdpdCBhL2dydWIt
Y29yZS9saWIvbGliZ2NyeXB0LXBhdGNoZXMvMTVfYnVpbGRfc2hhMjU2X3g4Nl82NF9lZmlfb3B0
X2NvZGUucGF0Y2ggYi9ncnViLWNvcmUvbGliL2xpYmdjcnlwdC1wYXRjaGVzLzE1X2J1aWxkX3No
YTI1Nl94ODZfNjRfZWZpX29wdF9jb2RlLnBhdGNoCm5ldyBmaWxlIG1vZGUgMTAwNjQ0CmluZGV4
IDAwMDAwMDAwMC4uOGNhYjliODY2Ci0tLSAvZGV2L251bGwKKysrIGIvZ3J1Yi1jb3JlL2xpYi9s
aWJnY3J5cHQtcGF0Y2hlcy8xNV9idWlsZF9zaGEyNTZfeDg2XzY0X2VmaV9vcHRfY29kZS5wYXRj
aApAQCAtMCwwICsxLDQzIEBACitGcm9tIDM0NDNiMjEzYmI4NzExMjE0NGQ3NTM2NzhkMGYxYmJi
YzcyYjJiN2EgTW9uIFNlcCAxNyAwMDowMDowMCAyMDAxCitGcm9tOiBHYXJ5IExpbiA8Z2xpbkBz
dXNlLmNvbT4KK0RhdGU6IEZyaSwgMTggSnVsIDIwMjUgMTU6MjM6MjUgKzA4MDAKK1N1YmplY3Q6
IFtQQVRDSCAzLzRdIGxpYmdjcnlwdDogQWRkIGhhcmR3YXJlIGFjY2VsZXJhdGlvbiBmb3IgZ2Ny
eV9zaGEyNTYKKworRW5hYmxlIGhhcmR3YXJlIGFjY2VsZXJhdGlvbiBmb3IgdGhlIGdjcnlfc2hh
MjU2IG1vZHVsZSB3aGVuIGJ1aWxkaW5nCitmb3IgdGhlIHg4Nl82NCBFRkkgdGFyZ2V0LgorCitT
aWduZWQtb2ZmLWJ5OiBHYXJ5IExpbiA8Z2xpbkBzdXNlLmNvbT4KKy0tLQorIGdydWItY29yZS9N
YWtlZmlsZS5nY3J5LmRlZiB8IDggKysrKysrKy0KKyAxIGZpbGUgY2hhbmdlZCwgNyBpbnNlcnRp
b25zKCspLCAxIGRlbGV0aW9uKC0pCisKK2RpZmYgLS1naXQgYS9ncnViLWNvcmUvTWFrZWZpbGUu
Z2NyeS5kZWYgYi9ncnViLWNvcmUvTWFrZWZpbGUuZ2NyeS5kZWYKK2luZGV4IGM4Y2FmMTdkYy4u
YWMxZDlhMDg4IDEwMDY0NAorLS0tIGEvZ3J1Yi1jb3JlL01ha2VmaWxlLmdjcnkuZGVmCisrKysg
Yi9ncnViLWNvcmUvTWFrZWZpbGUuZ2NyeS5kZWYKK0BAIC0xNyw2ICsxNyw3IEBAIG1vZHVsZSA9
IHsKKyBtb2R1bGUgPSB7CisgICBuYW1lID0gZ2NyeV9ibGFrZTI7CisgICBjb21tb24gPSBsaWIv
bGliZ2NyeXB0LWdydWIvY2lwaGVyL2JsYWtlMi5jOworKworICAgY2ZsYWdzID0gJyQoQ0ZMQUdT
X0dDUlkpJzsKKyAgIGNwcGZsYWdzID0gJyQoQ1BQRkxBR1NfR0NSWSknOworIH07CitAQCAtMTcy
LDggKzE3MywxMyBAQCBtb2R1bGUgPSB7CisgbW9kdWxlID0geworICAgbmFtZSA9IGdjcnlfc2hh
MjU2OworICAgY29tbW9uID0gbGliL2xpYmdjcnlwdC1ncnViL2NpcGhlci9zaGEyNTYuYzsKKysg
IHg4Nl82NF9lZmkgPSBsaWIvbGliZ2NyeXB0LWdydWIvY2lwaGVyL3NoYTI1Ni1zc3NlMy1hbWQ2
NC5TOworKyAgeDg2XzY0X2VmaSA9IGxpYi9saWJnY3J5cHQtZ3J1Yi9jaXBoZXIvc2hhMjU2LWF2
eC1hbWQ2NC5TOworKyAgeDg2XzY0X2VmaSA9IGxpYi9saWJnY3J5cHQtZ3J1Yi9jaXBoZXIvc2hh
MjU2LWF2eDItYm1pMi1hbWQ2NC5TOworKyAgeDg2XzY0X2VmaSA9IGxpYi9saWJnY3J5cHQtZ3J1
Yi9jaXBoZXIvc2hhMjU2LWludGVsLXNoYWV4dC5jOworKworICAgY2ZsYWdzID0gJyQoQ0ZMQUdT
X0dDUlkpIC1Xbm8tY2FzdC1hbGlnbic7CistICBjcHBmbGFncyA9ICckKENQUEZMQUdTX0dDUlkp
JzsKKysgIGNwcGZsYWdzID0gJyQoQ1BQRkxBR1NfR0NSWSkgLURVU0VfU0hBMjU2ICQoQ1BQRkxB
R1NfR0NSWV9BU00pJzsKKyB9OworIAorIG1vZHVsZSA9IHsKKy0tIAorMi41MS4wCisKLS0gCjIu
NTEuMAoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdy
dWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdu
dS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
