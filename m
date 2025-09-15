Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 9C1C6CAC59A
	for <grub-devel@archiver.kernel.org>; Mon, 15 Sep 2025 09:10:02 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uy5D4-0003pD-9E; Mon, 15 Sep 2025 05:09:18 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1uy5Cx-0003oi-TZ
 for grub-devel@gnu.org; Mon, 15 Sep 2025 05:09:11 -0400
Received: from mail-wr1-x430.google.com ([2a00:1450:4864:20::430])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1uy5Cm-0005Nh-Ft
 for grub-devel@gnu.org; Mon, 15 Sep 2025 05:09:11 -0400
Received: by mail-wr1-x430.google.com with SMTP id
 ffacd0b85a97d-3d3ff4a4d6fso2692781f8f.0
 for <grub-devel@gnu.org>; Mon, 15 Sep 2025 02:08:54 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1757927332; x=1758532132; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=bxST35KLs648B47Z4B0zqXE4WdpbHY/4HlbCUfGVCUY=;
 b=ZXQSCRYE9iGzxMQwncb8GDlg+P0SJ59dZu+ucVGF66vaEXlslu4o0H+0cDTHza/izl
 O1msByk73HgPOj5BdHgVzdE7toJj8gjRz6x8MzlO3xaHv2e25JczVKBQ5wqftwPbKKaY
 uGRYoKQyL8b7zDKLLNk64cagUQTXoKFwUMsarABjwRGlLX0VwKfWhNct8Fo6rMa2L/ek
 b/KVEf2GKsS4Tpv8jVFKcxns7EH0pzfxEcyYkaiEfbEwH0Gi+vAP1luZIr/xMnimh4cM
 Ryggb1ODgKrdUFqYsrUiXPz+RF88cev4C8+ZzlJUi+ttgcMCmdpqpP48qIA/75+HZWoY
 yLoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1757927332; x=1758532132;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=bxST35KLs648B47Z4B0zqXE4WdpbHY/4HlbCUfGVCUY=;
 b=EM5hpONeq+Gj2r5DIRSpqby2RdG0p2byhOjtnCXPN26tgaBEroAOM4rb/UbCRQ7m9m
 3raQYq2/wVMzLBfPUr4cSfa/+3UN2MVi71kJ5JBmTgETbqymuL0tdwAhRQRZwPeYUNon
 GY9lyZ6of6k54B5RUIDYS0ugvyyM/ke5bS2xdKac1eTX8aNbdWg7SsZbKz9bt5P4os3/
 l+ubfjJ6Lg3k518mq++xjq+waarI7F+GcTjEA9vWbzDGn5j72PX3l5+ZaFNhiuzjhLXe
 bF34xsjPa0ha3SIR12re8GD3mCjIFR6IwtAYzc+K5Q3ptcJ3R+2EQVA92lJknUFqa1L8
 ewgg==
X-Gm-Message-State: AOJu0YwOrBg5oTG7UFOEfuJlA+sqEKqGdpDbbF2smA+fsKCXeaOHaMYF
 95wsGT7QArDuwqg9I6t4FWZbHhjXfGQp0GRpeWjTTEnCrstiYdEcUpOt2nJIAwrZRQd90h9zzrP
 HThJ+
X-Gm-Gg: ASbGncvYYUx3Xkc0x40ZwZ5FTq2f7N6e2Kds5WbBAYWCokZ6G1zeNOpU3v59WxziraZ
 cVEjdE6rhvdedc8eoI9J9fiw3HqS1nAxgdC7W76lEZSpglbuQbeao3rGHVa/SfbckwGgRJHbq3F
 FuTwJNn4sJIHgGr+0J0P16/tGTDviYiCeCYCBgUUZ+EBqBF15w5jJwytjF8hd8sB1VNFUvZEgDM
 c0hCERuq4R/TUFuWtTAsh+Cgj+Fylvf8nEI6nlV3QhbP2OFtc2mHrdOqOc85qC6pzyLoessJB4E
 YlPstQ8T180d6SIkHayERwf87K5K5sqHL7vBHZtCrtQty2G2aRIKYtMQp1BSn9ggkWZPGCTLxgj
 1EySBKvu/DxABwAgU2WRErxoYFQq4xAk9h0Wonc0rpJgu3auxsX8Xf2IZzjFftSS1rJyJr0r6AD
 WPt3PtICVI25fyaPE=
X-Google-Smtp-Source: AGHT+IEX3pduUmqhm4PAMqfQcSoen4AVj0oiraePhzYZNxfNXc/ZqQgMFSXFtR3frs1Alr3gfKXZVA==
X-Received: by 2002:a5d:5d82:0:b0:3c7:36f3:c352 with SMTP id
 ffacd0b85a97d-3e765a562b3mr10763470f8f.59.1757927331880; 
 Mon, 15 Sep 2025 02:08:51 -0700 (PDT)
Received: from localhost
 (2001-b011-300c-1db4-7e57-58ff-fec7-948b.dynamic-ip6.hinet.net.
 [2001:b011:300c:1db4:7e57:58ff:fec7:948b])
 by smtp.gmail.com with UTF8SMTPSA id
 d9443c01a7336-2679423db7fsm12871755ad.70.2025.09.15.02.08.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 15 Sep 2025 02:08:51 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v2 0/9] Add support for external environment block on Btrfs
Date: Mon, 15 Sep 2025 17:08:39 +0800
Message-ID: <20250915090848.131937-1-mchang@suse.com>
X-Mailer: git-send-email 2.51.0
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::430;
 envelope-from=mchang@suse.com; helo=mail-wr1-x430.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_NONE=0.001,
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
Cc: Michael Chang <mchang@suse.com>, Neal Gompa <ngompa13@gmail.com>,
 Marta Lewandowska <mlewando@redhat.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

VGhpcyBwYXRjaCBzZXJpZXMgYWRkcyBzdXBwb3J0IGZvciBzdG9yaW5nIHRoZSBHUlVCIGVudmly
b25tZW50IGJsb2NrIGluCmEgcmVzZXJ2ZWQgYXJlYSBvZiB0aGUgQnRyZnMgaGVhZGVyLiBPbiBj
b3B5IG9uIHdyaXRlIGZpbGVzeXN0ZW1zIHN1Y2gKYXMgQnRyZnMsIHRoZSBub3JtYWwgZmlsZSBi
YXNlZCBlbnZibGsgY2Fubm90IGJlIHVwZGF0ZWQgc2FmZWx5IGF0CnJ1bnRpbWUgYmVjYXVzZSBi
bG9jayBhZGRyZXNzZXMgYXJlIG5vdCBzdGFibGUuIFRoZSByZXNlcnZlZCBhcmVhCnByb3ZpZGVz
IGEgZml4ZWQgbG9jYXRpb24gdGhhdCBHUlVCIGNhbiB3cml0ZSBkaXJlY3RseSwgYWxsb3dpbmcK
Y29tbWFuZHMgc3VjaCBhcyBncnViLXJlYm9vdCBhbmQgc2F2ZWRlZmF1bHQgdG8gd29yayBvbiBC
dHJmcyB2b2x1bWVzLgoKVGhlIHNlcmllcyBwcm9jZWVkcyBpbiBzbWFsbCBjaHVua3MgdG8ga2Vl
cCBlYWNoIGNoYW5nZSBidWlsZGFibGUgYW5kCmVhc2llciB0byByZXZpZXcuIFRoZSBmaXJzdCBw
YXRjaGVzIGFkZCBuZXcgZGF0YSBzdHJ1Y3R1cmVzIGFuZCBoZWxwZXJzCmZvciBjcmVhdGluZywg
b3BlbmluZywgYW5kIHdyaXRpbmcgYW4gZW52aXJvbm1lbnQgYmxvY2sgaW4gdGhlIHJlc2VydmVk
CmFyZWEuIExhdGVyIHBhdGNoZXMgdXBkYXRlIHNldF92YXJpYWJsZXMsIHVuc2V0X3ZhcmlhYmxl
cywgYW5kCmxpc3RfdmFyaWFibGVzIHNvIHRoZXkgY2FuIHVzZSB0aGUgZXh0ZXJuYWwgYmxvY2sg
d2hlbiBpdCBpcyBwcmVzZW50LiBBbgplbnRyeSBpcyBhZGRlZCB0byB0aGUgQnRyZnMgaGVhZGVy
IHRvIHJlc2VydmUgc3BhY2UgYXQgMjU2IEtpQiBmb3IgdGhlCmVudmlyb25tZW50IGJsb2NrLiBG
aW5hbGx5LCBncnViLmNmZyBpcyBtb2RpZmllZCBzbyB0aGF0IGxvYWRfZW52IGFuZApzYXZlX2Vu
diB1c2UgdGhlIGV4dGVybmFsIGJsb2NrIGF1dG9tYXRpY2FsbHkgd2hlbiBlbnZfYmxvY2sgaXMg
ZGVmaW5lZC4KCnYyOgotIERlZmluZSBFTlZfQlRSRlNfT0ZGU0VUIGFzIDI1NioxMDI0Ci0gRG8g
bm90IGNvbmZsYXRlIHR5cGUgYW5kIHZhcmlhYmxlIGRlZmluaXRpb25zCi0gQWxpZ24gdHlwZWRl
ZiB3aXRoIHN0cnVjdCBkZWNsYXJhdGlvbiB0byBmb2xsb3cgY29kaW5nIHN0eWxlCi0gVXNlIGJv
b2wgYXMgdGhlIHJldHVybiB0eXBlIG9mIGlzX2Fic3RyYWN0aW9uKCkKLSBBZGQgImlmIChkZXYt
PmRpc2sgIT0gTlVMTCkiIGNoZWNrIGluIGlzX2Fic3RyYWN0aW9uKCkKLSBSZWZpbmUgdGhlIGxv
b3AgbG9naWMgaW4gaXNfYWJzdHJhY3Rpb24oKSB0ZXN0cwotIFJlbW92ZSBleHRyYSBpbmRlbnRh
dGlvbiBhbmQgcmVkdW5kYW50IGxpbmVzIGluIHJlYWRfZW52YmxrX2ZzCi0gVXNlIG9mZl90IGFu
ZCBzaXplX3QgZm9yIG9mZnNldCBhbmQgc2l6ZSB2YXJpYWJsZXMsIGZpeCBzaW1pbGFyIGNhc2Vz
CiAgdGhyb3VnaG91dAotIFVzZSBleHBsaWNpdCBjaGVjayAiKGZwID09IE5VTEwpIiBpbnN0ZWFk
IG9mICIoISBmcCkiLCBmaXggc2ltaWxhcgogIGNhc2VzIHRocm91Z2hvdXQKLSBVc2UgYm9vbCBm
b3IgdGhlICJmb3VuZCIgZmllbGQgaW4gdmFyX2xvb2t1cF9jdHgKLSBBZGQgZG9jdW1lbnRhdGlv
biBkZXNjcmliaW5nIHRoZSBCdHJmcyBlbnZpcm9ubWVudCBibG9jayBhbmQgc3BlY2lhbAogIGVu
dmlyb25tZW50IGJsb2NrIHZhcmlhYmxlcwoKTWljaGFlbCBDaGFuZyAoOSk6CiAgdXRpbC9ncnVi
LWVkaXRlbnY6IGFkZCBiYXNpYyBzdHJ1Y3R1cmVzIGFuZCBwcm9iZSBjYWxsIGZvciBleHRlcm5h
bAogICAgZW52YmxrCiAgdXRpbC9ncnViLWVkaXRlbnY6IGFkZCBmc19lbnZibGsgb3BlbiBoZWxw
ZXIKICB1dGlsL2dydWItZWRpdGVudjogYWRkIGZzX2VudmJsayB3cml0ZSBoZWxwZXIKICB1dGls
L2dydWItZWRpdGVudjogd2lyZSBzZXRfdmFyaWFibGVzIHRvIG9wdGlvbmFsIGZzX2VudmJsawog
IHV0aWwvZ3J1Yi1lZGl0ZW52OiB3aXJlIHVuc2V0X3ZhcmlhYmxlcyB0byBvcHRpb25hbCBmc19l
bnZibGsKICB1dGlsL2dydWItZWRpdGVudjogd2lyZSBsaXN0X3ZhcmlhYmxlcyB0byBvcHRpb25h
bCBmc19lbnZibGsKICBidHJmczogYWRkIGVudmlyb25tZW50IGJsb2NrIHRvIHJlc2VydmVkIGhl
YWRlciBhcmVhCiAgMDBfaGVhZGVyLmluOiB3aXJlIGdydWIuY2ZnIHRvIHVzZSBlbnZfYmxvY2sg
d2hlbiBwcmVzZW50CiAgZG9jczogYWRkIEJ0cmZzIGVudiBibG9jayBhbmQgc3BlY2lhbCBlbnYg
dmFycwoKIGRvY3MvZ3J1Yi50ZXhpICAgICAgICAgICB8ICA2MCArKysrKysKIGdydWItY29yZS9m
cy9idHJmcy5jICAgICB8ICAgMyArLQogaW5jbHVkZS9ncnViL2ZzLmggICAgICAgIHwgICAyICsK
IHV0aWwvZ3J1Yi1lZGl0ZW52LmMgICAgICB8IDM5MyArKysrKysrKysrKysrKysrKysrKysrKysr
KysrKysrKysrKysrKy0KIHV0aWwvZ3J1Yi5kLzAwX2hlYWRlci5pbiB8ICAyNiArKy0KIDUgZmls
ZXMgY2hhbmdlZCwgNDc3IGluc2VydGlvbnMoKyksIDcgZGVsZXRpb25zKC0pCgotLSAKMi41MS4w
CgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1k
ZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9y
Zy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
