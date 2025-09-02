Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 3F4B3CA1007
	for <grub-devel@archiver.kernel.org>; Tue,  2 Sep 2025 01:48:00 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1utG7Y-0003b5-Ib; Mon, 01 Sep 2025 21:47:40 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1utG7X-0003ac-4e
 for grub-devel@gnu.org; Mon, 01 Sep 2025 21:47:39 -0400
Received: from mail-wr1-x42d.google.com ([2a00:1450:4864:20::42d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1utG7V-0007cf-FP
 for grub-devel@gnu.org; Mon, 01 Sep 2025 21:47:38 -0400
Received: by mail-wr1-x42d.google.com with SMTP id
 ffacd0b85a97d-3cf991e8bb8so2153399f8f.2
 for <grub-devel@gnu.org>; Mon, 01 Sep 2025 18:47:37 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1756777656; x=1757382456; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=kCqbk3iVh6m4hAaY5quPRKyWtUBOroexjYEqQVQiu3s=;
 b=LiiBXvSQdWjC8fj4L+pSf45d5Ksq25jcrPGtM+f1PmH3zJGWT4Tj1XsC7aWSxTG2ou
 mTMt7UhRa2xEmGeJEM1YXR8zUJS1w1jmBhd4iQahZy9o+voKDss9KqhXZkHihcSoQas7
 DArJr6b1iv1RxoSLgWR+gBP3GC/G014lJasTKG391m1TNBJog20KVQjQ937JCkUKmgTa
 H/16sra/WwiNZ6UpJuDPGW1x7VgTaWC1rO1znMBMMr128Fbm/N5EgvY/OWORBaSsbY9u
 ZbfpIX/te0i+yxBP1nNfDOmxHqEv598opr6IZwfEbJKj/gqh6oK6NdbAZioxKjBK0gkN
 jigQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1756777656; x=1757382456;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=kCqbk3iVh6m4hAaY5quPRKyWtUBOroexjYEqQVQiu3s=;
 b=q8j1/ZlARugcKXp4tCzTuhhFPAwc7HjAwytYCm7v5RHcVnOJXOM+sLnGzB9w4xVpyr
 opMykpgCuz2Ouw8EmNX3IN1/x9SIIxJyJkw5f2FgexIEdh9rPwPkN5sodDW7cuLhE7sC
 lF/Dwe2xc4FM49sKk5i9KnXtT6JPn6C0i+ezlP/uA0QV7R2kD2CJYCHTXIyBp3JBFDsR
 VSYqPOKt0gXcIaNPij2xEkRRcE+JqGxKn3H0+6XMM2m+m4YzgCXc1vdZ3LYntPQlctl1
 uBRK1L3R81GczokcAfx2g8pY8wVOPWAqOHueth4XaSFOwG2Qhf3AoQ9LXbKyanSRAqbQ
 c2aw==
X-Gm-Message-State: AOJu0YwJNBh4guQSoCCL0goOPJSE0nw7sR30ZyImbUwRlGLv6u6eU88e
 yAWldYdhbNiRibmkjZjH+R0cP+2QwxcXDUCNkDDUx3pY0JBjnqZtW4Jy+YGfbYmpLlUP1LcL0qS
 Niy9U
X-Gm-Gg: ASbGnctJKWRnNVbOUMg5JXHffjXOuLdRb7rDvimpux5+8etj66s58bzmswTMNg8fGsq
 ElzC6TDfCjWS8/Li0XNFMepSerdNou7raE6uGuTIESrPWqnPQh9QxHLsPnZEoB/cT+49IEnzh8q
 szQ7VZsRCG0tYWGHdoEYzUeC4ySYaWMbiaHb1YUNPD2umsqpgT5rXCDQe2pocbm1EofB16X+JwJ
 FsL+KShSLDWFDAjhhX1lJtwGriNjnz7QCDAmdLCOi4qMPGQu+1oDjjPA0Gl8JBlbhMUb+vIRh/5
 rjtwsJOYz7viUfOqu47ERPaSlJ2k2JyuWA5NArc6XySdgbPqZA+jZ0vGmvEJiky8MYa27IIETD6
 iohkhkFoyKhWfCqJ8oq7d4I61X661AhJ8fyssamygMIHNkvPoIRfG
X-Google-Smtp-Source: AGHT+IEZfSi0Z6JG0F7zqyanxjw0YPA20h6aytqvVu4eLef0jx15zyrLT87Uy564JiK7ukVyzJU7iw==
X-Received: by 2002:a05:6000:1786:b0:3d1:4c3d:1933 with SMTP id
 ffacd0b85a97d-3d1dea8c5e9mr7677197f8f.43.1756777655670; 
 Mon, 01 Sep 2025 18:47:35 -0700 (PDT)
Received: from localhost (111-240-149-209.dynamic-ip.hinet.net.
 [111.240.149.209]) by smtp.gmail.com with UTF8SMTPSA id
 d9443c01a7336-249037022d9sm117166785ad.23.2025.09.01.18.47.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 01 Sep 2025 18:47:35 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v3 3/7] tss2: Implement grub_tcg2_cap_pcr() for EFI
Date: Tue,  2 Sep 2025 09:47:18 +0800
Message-ID: <20250902014722.27665-4-glin@suse.com>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20250902014722.27665-1-glin@suse.com>
References: <20250902014722.27665-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::42d;
 envelope-from=glin@suse.com; helo=mail-wr1-x42d.google.com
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
 mchang@suse.com, patrick.colp@oracle.com,
 Stefan Berger <stefanb@linux.ibm.com>,
 Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

VGhpcyBjb21taXQgaW1wbGVtZW50cyBncnViX3RjZzJfY2FwX3BjcigpIGZvciBFRkkgYnkgdXNp
bmcgdGhlIFVFRkkKVENHMiBwcm90b2NvbCwgSGFzaExvZ0V4dGVuZEV2ZW50LCB0byBleHRlbmQg
dGhlIHNwZWNpZmllZCBQQ1Igd2l0aCBhbgpFVl9TRVBBUkFUT1IgZXZlbnQgYW5kIGVuc3VyZSB0
aGUgZXZlbnQgd2lsbCBiZSByZWNvcmRlZCBwcm9wZXJseSBpbiB0aGUKVFBNIGV2ZW50IGxvZy4K
ClNpZ25lZC1vZmYtYnk6IEdhcnkgTGluIDxnbGluQHN1c2UuY29tPgpSZXZpZXdlZC1ieTogU3Rl
ZmFuIEJlcmdlciA8c3RlZmFuYkBsaW51eC5pYm0uY29tPgpSZXZpZXdlZC1ieTogU3VkaGFrYXIg
S3VwcHVzYW15IDxzdWRoYWthckBsaW51eC5pYm0uY29tPgotLS0KIGdydWItY29yZS9saWIvZWZp
L3RjZzIuYyB8IDQwICsrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysKIDEg
ZmlsZSBjaGFuZ2VkLCA0MCBpbnNlcnRpb25zKCspCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2xp
Yi9lZmkvdGNnMi5jIGIvZ3J1Yi1jb3JlL2xpYi9lZmkvdGNnMi5jCmluZGV4IDg0MWJmNTBiYi4u
OWVhMmU5MTExIDEwMDY0NAotLS0gYS9ncnViLWNvcmUvbGliL2VmaS90Y2cyLmMKKysrIGIvZ3J1
Yi1jb3JlL2xpYi9lZmkvdGNnMi5jCkBAIC0yMiw2ICsyMiw3IEBACiAjaW5jbHVkZSA8Z3J1Yi9l
ZmkvdHBtLmg+CiAjaW5jbHVkZSA8Z3J1Yi9tbS5oPgogCisjaW5jbHVkZSA8dHNzMl90eXBlcy5o
PgogI2luY2x1ZGUgPHRjZzIuaD4KIAogc3RhdGljIGdydWJfZXJyX3QKQEAgLTE0MSwzICsxNDIs
NDIgQEAgZ3J1Yl90Y2cyX3N1Ym1pdF9jb21tYW5kIChncnViX3NpemVfdCBpbnB1dF9zaXplLAog
CiAgIHJldHVybiBHUlVCX0VSUl9OT05FOwogfQorCitncnViX2Vycl90CitncnViX3RjZzJfY2Fw
X3BjciAoZ3J1Yl91aW50OF90IHBjcikKK3sKKyAgZ3J1Yl9lcnJfdCBlcnI7CisgIGdydWJfZWZp
X3N0YXR1c190IHN0YXR1czsKKyAgZ3J1Yl9lZmlfdHBtMl9wcm90b2NvbF90ICpwcm90b2NvbDsK
KyAgRUZJX1RDRzJfRVZFTlQgKmV2ZW50OworICBncnViX3VpbnQ4X3Qgc2VwYXJhdG9yWzRdID0g
ezB9OworCisgIGlmIChwY3IgPj0gVFBNX01BWF9QQ1JTKQorICAgIHJldHVybiBHUlVCX0VSUl9C
QURfQVJHVU1FTlQ7CisKKyAgZXJyID0gdGNnMl9nZXRfcHJvdG9jb2wgKCZwcm90b2NvbCk7Cisg
IGlmIChlcnIgIT0gR1JVQl9FUlJfTk9ORSkKKyAgICByZXR1cm4gZXJyOworCisgIGV2ZW50ID0g
Z3J1Yl96YWxsb2MgKHNpemVvZiAoRUZJX1RDRzJfRVZFTlQpICsgc2l6ZW9mIChzZXBhcmF0b3Ip
KTsKKyAgaWYgKGV2ZW50ID09IE5VTEwpCisgICAgcmV0dXJuIGdydWJfZXJyb3IgKEdSVUJfRVJS
X09VVF9PRl9NRU1PUlksCisJCSAgICAgICBOXygiY2Fubm90IGFsbG9jYXRlIFRQTSBldmVudCBi
dWZmZXIiKSk7CisKKyAgZXZlbnQtPkhlYWRlci5IZWFkZXJTaXplID0gc2l6ZW9mIChFRklfVENH
Ml9FVkVOVF9IRUFERVIpOworICBldmVudC0+SGVhZGVyLkhlYWRlclZlcnNpb24gPSAxOworICBl
dmVudC0+SGVhZGVyLlBDUkluZGV4ID0gcGNyOworICBldmVudC0+SGVhZGVyLkV2ZW50VHlwZSA9
IEVWX1NFUEFSQVRPUjsKKyAgZXZlbnQtPlNpemUgPSBzaXplb2YgKCpldmVudCkgLSBzaXplb2Yg
KGV2ZW50LT5FdmVudCkgKyBzaXplb2YgKHNlcGFyYXRvcik7CisgIGdydWJfbWVtY3B5IChldmVu
dC0+RXZlbnQsIHNlcGFyYXRvciwgc2l6ZW9mIChzZXBhcmF0b3IpKTsKKworICBzdGF0dXMgPSBw
cm90b2NvbC0+aGFzaF9sb2dfZXh0ZW5kX2V2ZW50IChwcm90b2NvbCwgMCwKKwkJCQkJICAgIChn
cnViX2FkZHJfdCkgc2VwYXJhdG9yLAorCQkJCQkgICAgc2l6ZW9mIChzZXBhcmF0b3IpLCBldmVu
dCk7CisgIGdydWJfZnJlZSAoZXZlbnQpOworCisgIGlmIChzdGF0dXMgIT0gR1JVQl9FRklfU1VD
Q0VTUykKKyAgICByZXR1cm4gZ3J1Yl9lcnJvciAoR1JVQl9FUlJfQkFEX0RFVklDRSwgTl8oImNh
bm5vdCBjYXAgUENSICV1IiksIHBjcik7CisKKyAgcmV0dXJuIEdSVUJfRVJSX05PTkU7Cit9Ci0t
IAoyLjUxLjAKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
XwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0
cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
