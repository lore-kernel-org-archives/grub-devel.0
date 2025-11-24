Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 99ECFCFD31C
	for <grub-devel@archiver.kernel.org>; Mon, 24 Nov 2025 09:42:40 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vNT5C-0008UP-BX; Mon, 24 Nov 2025 04:42:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <radoslav.kolev@suse.com>)
 id 1vNT3M-0007X1-26
 for grub-devel@gnu.org; Mon, 24 Nov 2025 04:40:21 -0500
Received: from mail-wm1-x334.google.com ([2a00:1450:4864:20::334])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <radoslav.kolev@suse.com>)
 id 1vNT3C-00088Y-Vs
 for grub-devel@gnu.org; Mon, 24 Nov 2025 04:40:06 -0500
Received: by mail-wm1-x334.google.com with SMTP id
 5b1f17b1804b1-4779cc419b2so38785825e9.3
 for <grub-devel@gnu.org>; Mon, 24 Nov 2025 01:40:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1763977199; x=1764581999; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=Wxc1JWFbUqz4uS6CZavYlD7bYM2AGHydk+aBa7CMlzk=;
 b=WMJ18D9SzrgekmS+w1rQG62hc6VnhXIu5hOPGcipjXjWKhx/sB+9e83lAF7RwWhUr7
 XXqinhVHdfgav9KSL1b1IpneWiyWtm1K/W/pGrKbic3355BchAGUZKia/bApM6QLnSo9
 cqMrkPWG3BvNntjBxxyaO/PoCMU9/D4I7Oa8JLg2/Z1MTnCpl77ZlEJtk2edlaO9DgAN
 IBiaq4xhDnjPwqp/LP2w2Pr5Vzads6oNsvA35amZpTz3qOreYXBsL9Hwdg9ZFn4bF1r9
 JQVY5Yta0g0gbDyrwIZ9bpJGm6BzXWBwJ/bU+QyNc1axJdNYYyQyXrNy0x4E5viVZdL6
 zqPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1763977200; x=1764582000;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to;
 bh=Wxc1JWFbUqz4uS6CZavYlD7bYM2AGHydk+aBa7CMlzk=;
 b=JvRt3uJnDaU6y6m9ObCx6FPe7pO/XFiox73c2WYzqZutacWTwGJyd4+ziGlA6LwGbk
 +95pbtaKNMSWnkCnlqyGBPDPE/KZF+LdMIwkeIgbv3kql8AYRqcWh7yf3GaP3oyZP7f8
 QODAE4XrDo0OD686Z9x+evn2gnEq3YuFCEwzW7NPusx8KaXA32XeW8Gc4nz7MkWC4VwL
 usIEt0BU2ELjyMNEdF05acIELRgMg9r4JxeEzZ7GA7O9DuNJDcrdRYIa2v2RmsGwoUql
 EHyWSJYr1oHdaNotdaEOeN0yx6o/aEEF2cgjtmQJxmChI4pg1unxxfzKMoUhBirnDohl
 xzTQ==
X-Gm-Message-State: AOJu0YxB1zxVVxoYGnQF4U7w+UIdVNkbnrtDcoj/EqI2vEk7B2+OmAYK
 lAjKdziZZccqhjNr+B3RdeejXrMbnD7XRmAr+JJdnWmic8KNFr3uZKJjA8z2O7ien2Sj+KcFvbt
 dAp86
X-Gm-Gg: ASbGncu0YDZrhmpOJHNM4UF2zfaPHmc2SPg18J9nfcL0DiuS2Bqz5wbL05GzAbATimX
 mUbB1MRYG1daQN/0CT2oN9+0/UrdBUYixXE6PhPUz7egQoFjC9Ok+0TR3AxqFVY0QFB+27iifRb
 A/oWnmgg5FaRxJQ4l7px9HUBN7CRjEK+qY6VHNNEVe4u5bGyn8n6p4gAwanifAsSDnYv+2laPs+
 9xATE2jaGZtoNkZvVV/5oEygSTRoZjmBzZB4hj45YLUrKVocm9BrKDVaeTJQORIen3MhiGdPpHK
 Bmmgi922jpyWaIhLXV1fOclnPQAfDXMWWGsXBGHjwB6SqGbgWDkeRZ4DgXrohSghuYROsyxjclO
 VpDrkmIEGgNyiNsJs/T0wXY1d3mwJGrGaeFOHR8k1XMQUvIOIkBk97IXskTH+14W08xuXlfjXBk
 nICGc7l0gqWMIVm8AI+vGuntPXYTJgfy/RKg3MDg8P
X-Google-Smtp-Source: AGHT+IGRTJtda5KgsczqnotvD/PohuMmzYsov4w8OMVmSsitPRD9PAWvNfDKkz860Acx/tLk5qWx9A==
X-Received: by 2002:a05:600c:35cf:b0:46e:4a13:e6c6 with SMTP id
 5b1f17b1804b1-477c114476fmr110388355e9.19.1763977199619; 
 Mon, 24 Nov 2025 01:39:59 -0800 (PST)
Received: from localhost.localdomain ([46.232.155.125])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-477a9dfd643sm142702435e9.14.2025.11.24.01.39.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 24 Nov 2025 01:39:59 -0800 (PST)
To: grub-devel@gnu.org
Subject: [PATCH v2 4/5] blsuki: fix default location in commment to
 /loader/entries
Date: Mon, 24 Nov 2025 11:39:46 +0200
Message-ID: <20251124093947.4040532-5-radoslav.kolev@suse.com>
X-Mailer: git-send-email 2.51.1
In-Reply-To: <20251124093947.4040532-1-radoslav.kolev@suse.com>
References: <20251124093947.4040532-1-radoslav.kolev@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::334;
 envelope-from=radoslav.kolev@suse.com; helo=mail-wm1-x334.google.com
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
From: Radoslav Kolev via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Radoslav Kolev <radoslav.kolev@suse.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

U2lnbmVkLW9mZi1ieTogUmFkb3NsYXYgS29sZXYgPHJhZG9zbGF2LmtvbGV2QHN1c2UuY29tPgot
LS0KIGdydWItY29yZS9jb21tYW5kcy9ibHN1a2kuYyB8IDIgKy0KIDEgZmlsZSBjaGFuZ2VkLCAx
IGluc2VydGlvbigrKSwgMSBkZWxldGlvbigtKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9jb21t
YW5kcy9ibHN1a2kuYyBiL2dydWItY29yZS9jb21tYW5kcy9ibHN1a2kuYwppbmRleCBlOTMwYjcz
MTIuLjBmZDQ0NThlNiAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2NvbW1hbmRzL2Jsc3VraS5jCisr
KyBiL2dydWItY29yZS9jb21tYW5kcy9ibHN1a2kuYwpAQCAtMTIxMCw3ICsxMjEwLDcgQEAgYmxz
dWtpX2ZpbmRfZW50cnkgKHN0cnVjdCBmaW5kX2VudHJ5X2luZm8gKmluZm8sIGJvb2wgZW5hYmxl
X2ZhbGxiYWNrLCBlbnVtIGJsc3UKIAogICAgICAgLyoKICAgICAgICAqIElmIHdlIGFyZW4ndCBh
YmxlIHRvIGZpbmQgQkxTIGVudHJpZXMgaW4gdGhlIGRpcmVjdG9yeSBnaXZlbiBieSBpbmZvLT5k
aXJuYW1lLAotICAgICAgICogd2UgY2FuIGZhbGxiYWNrIHRvIHRoZSBkZWZhdWx0IGxvY2F0aW9u
ICIvYm9vdC9sb2FkZXIvZW50cmllcy8iIGFuZCBzZWUgaWYgd2UKKyAgICAgICAqIHdlIGNhbiBm
YWxsYmFjayB0byB0aGUgZGVmYXVsdCBsb2NhdGlvbiBvZiAiL2xvYWRlci9lbnRyaWVzLyIgYW5k
IHNlZSBpZiB3ZQogICAgICAgICogY2FuIGZpbmQgdGhlIGZpbGVzIHRoZXJlLiBJZiB3ZSBjYW4n
dCBmaW5kIFVLSSBlbnRyaWVzLCBmYWxsYmFjayB0bwogICAgICAgICogIi9FRkkvTGludXgiIG9u
IHRoZSBFRkkgc3lzdGVtIHBhcnRpdGlvbi4KICAgICAgICAqLwotLSAKMi41MS4xCgoKX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWls
aW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFu
L2xpc3RpbmZvL2dydWItZGV2ZWwK
