Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 2D690CFC518
	for <grub-devel@archiver.kernel.org>; Sat, 22 Nov 2025 01:29:51 +0000 (UTC)
Received: from [::1] (helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vMRqC-00009h-Rg; Fri, 21 Nov 2025 09:10:42 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <radoslav.kolev@suse.com>)
 id 1vMNnM-0005tm-VA
 for grub-devel@gnu.org; Fri, 21 Nov 2025 04:51:13 -0500
Received: from mail-wr1-x434.google.com ([2a00:1450:4864:20::434])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <radoslav.kolev@suse.com>)
 id 1vMNnL-0006RL-97
 for grub-devel@gnu.org; Fri, 21 Nov 2025 04:51:12 -0500
Received: by mail-wr1-x434.google.com with SMTP id
 ffacd0b85a97d-42b3669ca3dso762301f8f.0
 for <grub-devel@gnu.org>; Fri, 21 Nov 2025 01:51:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1763718669; x=1764323469; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=t0kPf+wxBEj6kZlvqatvdAtvUwD//YfcUsT6XFktfmI=;
 b=Mndwl9Zezcvb0y/QZnHiqueDt0cxZRqfkM2iLZ+xBgsg84LnLbExPgGDHykupXD9TT
 4bXUzRbsTKuVF8Y6IzqOOz/h/e3LJw3MURTbwosR21eAiFj6N2IrTbSIID19wLNDu9dI
 81e19nkW3HgPL138l9UW/pq4vi97tRCn96pHAGzYyzngKinrqsHIb8uxLSD7MAadgKRM
 aO5ckTCaFTfJaeShF8IjZpNu7UaUQ9VZ/dVMnGhjvt1ApHeISLLMDoLHKXUTYfLuiXbk
 I8Nwez2ForEqiY7lDd4Xk6b/be0gaeLxYy8m/nGB72iKDyqoDx1Ta25DdCKizlt0bXFr
 1v9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1763718669; x=1764323469;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to;
 bh=t0kPf+wxBEj6kZlvqatvdAtvUwD//YfcUsT6XFktfmI=;
 b=qOauMNXDAkv6LPCRgGFrRLXhkaDZXYzkYor9iR1UbzkwK6wb2W1gB88L2XPL0vre6d
 FRxNRhwMMA+I2xKDGq7bR5iYfcWn8t+ej1Gcj4zpLsOZQBsIeA2YVKcxhXhVE53mNswO
 jdAzqzXs+1dtQDxIhWiCEcecTbQOlU2l5wFFzKEDIh3p7zCgXpfFEkE1p0mVX/UZUdH+
 PpVuhWzUILYnooV7Jx05vwqL/X6MOjO+FW31ZZ0uj99XoOmaOxTAC3P0mkEBC9ccXExj
 0IWuS9DyUmx0E65aDJaDkX6HlASd0A8D2Tj6W1toysLYb0/AsEQ18eTx3eIObkTWhi93
 C4CA==
X-Gm-Message-State: AOJu0YygsMNVPX2tK14WhREODaQmmevhEuB4ghexwgvBpC/cz2hQie69
 RAeXQMnCoL5nD56anHE8m2/QmfFirOIAbrrFq0O2L/qVz9OLkPtYE+vB+Q2lFvggxL/kElR4Rbj
 bBUTq
X-Gm-Gg: ASbGncshY0rZBPZi4B1Jf9pQD6DQAWup54nhROgAnE6UZghpstBvmLe5L4TuP97vPHy
 8wT3hV7eTA4Avc5/ieYWTPv0X6WL9KAA3lHI5U6/vk25okVZiGKZ8X/n3Ad5NyhlkHKPc0tAGKX
 wqepM38AGUAVaJBnuWg6atkApYn2VCSeB21PuXbZPKeCqF3Lk+5m/YyOp4kh+C0legW7GTL4Oa6
 jXvuYp9Jx/VtWM82fmmjAu3NzK1qF5BS3NS4Gu6dzSle9slCs0uFadJKalJ0g7CMUp/lNplUiM6
 0vKmrLc2Adf5hjo2N3hoGQY5v80J6PLApW0Nkjgk612L1P84TtM06Je2nFtTaT13TaiDCYJSFua
 +5NZeLE4yYwdIPYc7aX6suJXX3hRnhScbE/HKjlbpNUlJodWAShPVkVO4QgQFLljIXMSlDUjdvW
 k4i8yxzDSmq2fbb768qRW3yuKO9QwaGw==
X-Google-Smtp-Source: AGHT+IHbPFmb+QHXGRFtTk1g2nmn2zT+elCz0CHlz4bhEokfj9ukuh0VIAZ1IpjCu5dMqLUZ/BL60A==
X-Received: by 2002:a05:6000:1a8f:b0:42b:5567:857b with SMTP id
 ffacd0b85a97d-42cc1d19e16mr1590380f8f.48.1763718669248; 
 Fri, 21 Nov 2025 01:51:09 -0800 (PST)
Received: from localhost.localdomain ([46.232.155.125])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-42cb7fa35c2sm9255536f8f.25.2025.11.21.01.51.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 21 Nov 2025 01:51:08 -0800 (PST)
To: grub-devel@gnu.org
Subject: [PATCH 3/5] blsuki: use specified device in case of fallback
Date: Fri, 21 Nov 2025 11:50:50 +0200
Message-ID: <20251121095052.3585756-4-radoslav.kolev@suse.com>
X-Mailer: git-send-email 2.51.1
In-Reply-To: <20251121095052.3585756-1-radoslav.kolev@suse.com>
References: <20251121095052.3585756-1-radoslav.kolev@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::434;
 envelope-from=radoslav.kolev@suse.com; helo=mail-wr1-x434.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Fri, 21 Nov 2025 08:56:01 -0500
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
From: Radoslav Kolev via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Radoslav Kolev <radoslav.kolev@suse.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

Q3VycmVudGx5IGlmIHRoZSBmYWxsYmFjayBvcHRpb24gaXMgZW5hYmxlZCBhbmQgbm8gZmlsZXMK
YXJlIGZvdW5kIGluIHRoZSBzcGVjaWZpZWQgZGlyZWN0b3J5IGl0IHNlYXJjaGVzIHRoZQpkZWZh
dWx0IChsb2FkZXIvY29uZikgZGlyZWN0b3J5IGJ1dCBhbHdheXMgaW4gdGhlCmRldmljZSBzZXQg
YnkgdGhlIHJvb3QgZW52aXJvbm1lbnQgdmFyaWFibGUuIEl0IG1ha2VzIG1vcmUKc2Vuc2UgYW5k
IGFsc28gdGhlIGNvbW1lbnQgaW4gdGhlIGNvZGUgaW1wbGllcywgdGhhdCB0aGUKZGVmYXVsdCBk
aXJlY3Rvcnkgb24gdGhlIGN1cnJlbnQgZGV2aWNlIHNob3VsZCBiZSBzZWFyY2hlZC4KClNpZ25l
ZC1vZmYtYnk6IFJhZG9zbGF2IEtvbGV2IDxyYWRvc2xhdi5rb2xldkBzdXNlLmNvbT4KLS0tCiBn
cnViLWNvcmUvY29tbWFuZHMvYmxzdWtpLmMgfCAyICstCiAxIGZpbGUgY2hhbmdlZCwgMSBpbnNl
cnRpb24oKyksIDEgZGVsZXRpb24oLSkKCmRpZmYgLS1naXQgYS9ncnViLWNvcmUvY29tbWFuZHMv
YmxzdWtpLmMgYi9ncnViLWNvcmUvY29tbWFuZHMvYmxzdWtpLmMKaW5kZXggY2RkOGRjYzFlLi5l
OTMwYjczMTIgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9jb21tYW5kcy9ibHN1a2kuYworKysgYi9n
cnViLWNvcmUvY29tbWFuZHMvYmxzdWtpLmMKQEAgLTEyMzEsNyArMTIzMSw3IEBAIGJsc3VraV9m
aW5kX2VudHJ5IChzdHJ1Y3QgZmluZF9lbnRyeV9pbmZvICppbmZvLCBib29sIGVuYWJsZV9mYWxs
YmFjaywgZW51bSBibHN1CiAJICB0bXAgPSBibHN1a2lfdXBkYXRlX2Jvb3RfZGV2aWNlIChkZWZh
dWx0X2Rpcik7CiAJICB0bXAgPSBncnViX3N0cGNweSAodG1wLCBjbWRfZGlyKTsKIAotCSAgYmxz
dWtpX3NldF9maW5kX2VudHJ5X2luZm8gKGluZm8sIGRlZmF1bHRfZGlyLCBOVUxMLCBjbWRfdHlw
ZSk7CisJICBibHN1a2lfc2V0X2ZpbmRfZW50cnlfaW5mbyAoaW5mbywgZGVmYXVsdF9kaXIsIGlu
Zm8tPmRldmlkLCBjbWRfdHlwZSk7CiAJICBncnViX2RwcmludGYgKCJibHN1a2kiLCAiRW50cmll
cyB3ZXJlbid0IGZvdW5kIGluICVzLCBmYWxsYmFjayB0byAlc1xuIiwKIAkJCXJlYWRfZW50cnlf
aW5mby5kaXJuYW1lLCBpbmZvLT5kaXJuYW1lKTsKIAkgIGZhbGxiYWNrID0gdHJ1ZTsKLS0gCjIu
NTEuMQoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdy
dWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdu
dS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
