Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id F2531CFA466
	for <grub-devel@archiver.kernel.org>; Mon, 24 Nov 2025 09:41:40 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vNT4N-0007pC-NO; Mon, 24 Nov 2025 04:41:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <radoslav.kolev@suse.com>)
 id 1vNT3E-0007W3-I7
 for grub-devel@gnu.org; Mon, 24 Nov 2025 04:40:12 -0500
Received: from mail-wm1-x32f.google.com ([2a00:1450:4864:20::32f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <radoslav.kolev@suse.com>)
 id 1vNT39-00088C-8S
 for grub-devel@gnu.org; Mon, 24 Nov 2025 04:40:01 -0500
Received: by mail-wm1-x32f.google.com with SMTP id
 5b1f17b1804b1-477bf34f5f5so21489115e9.0
 for <grub-devel@gnu.org>; Mon, 24 Nov 2025 01:39:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1763977197; x=1764581997; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=tDk1ddb6y+KvvJUem8Ltg/EBM1+4soY6sd89wsNNymI=;
 b=CywyWjSvDQUl9YgUDcb+wUMB8mbpE40dpZlzfXEqbbp2xdDr3hIH2eH/mJKlA+OPOp
 5tiB+rgMcegr77d9VS3WOMipplMaxhlZwIcahW8JZoDsJrNhfV6EW3VeUbM1K7tP7aea
 06CcKQa1pFRc6ndlhZRt0qNNryL0u/UcfYOvT2bD9iQ7tpr71HiwZU/gJ3HEFtTdC+Ud
 5EtOgjAbgYg67l4l/WlzuxDtT8yPOS2FXJ3ku8TYMBOT/8nosSqPxa5YdbhiGR9Rjb4s
 KIfc6RJ6F3FA4R+SsgmyjrJAZD87mJKzHMHTBThE6Ne3E/jJURcDuAbs1jDgAaIpohuC
 if+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1763977197; x=1764581997;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to;
 bh=tDk1ddb6y+KvvJUem8Ltg/EBM1+4soY6sd89wsNNymI=;
 b=YM/xqAI+wVc/EevHkTkr2ZqwGBJelwB3rfedGMzjLA57gsXKIEJe4tPdWzbndoCkpm
 yhTI7yI9wzjv6O5tZubC81ZvUOYBBNhoYORydAH7IIWFiBIXcA+S3o5MBhbdk4EbjDmN
 1RE8eri3LVuD4Bnvgy4CKFM/jueaHWyfq6KUJv8kNLFYFpjN6tkNWgSqw5Ft5ilhKVEx
 Rdo4b1RlVZtvQzhyVeJ18xVSzQC2WFryOQFbiS6vLbKLzOrMVoND0cqdMcesvN8PRUZg
 UfS81Af+jP6AOEJGVztcX+zAXwl+oBO4730cPTg3GpZvcUCMtrLWH+saQe+66w49cgnb
 9E7Q==
X-Gm-Message-State: AOJu0YyuD/HXo6Wb4ev540qER4ldwgRAUKY/RIcNpQfAnsQ92ZTf13CD
 QxJGq7TUAwnPMWoQqAf1PsIvN9xmF9lum3RXBPvWVbeK1YdNHXA+Ik1r8YwXGtNCAludwePB70O
 Mp+Y/
X-Gm-Gg: ASbGncvcJDxmNvzEn+/ZXPOjsNaxUkPfYKdgtzjCrEk6h9XylTdKip43A/VofvzXn+7
 Zby9lSKfDhLbmNiHQv+y3X186CuQkq+a77hBqJ7hxzq8b2quaiNV/Qdr5+9PruBiveYLM0XYCNA
 fwJmCOCrKqLCC4u5B16aHr/fExKllrMd7u2b5/7NLTf0RVTrG8Bn7yYGLcBzOydeX2fi2Qi2jhW
 Af09k6dfFn6XwfGt+kQgYLpUFrqxm4T9/PlSm0waH+SqPlo3LYKCOIhOpCzrA8rbBacXKnRXLd8
 xT2XbF5CRICyhGVQgB0vb8v+hgjCHoW3ANhLdA4EwEOGlmd/9i98ONwaqb6tnrWajYlFyAWec4z
 3f/X4dOR9Kll8VeHUfMzZKU49oyi4XpztlKMOc8gL4uDkluqEiBaG6Vhwbi2+fKS7bxNujb6OJM
 SEAV9EY9riGwJy9zQwKVzPb9hiuiKW7Q==
X-Google-Smtp-Source: AGHT+IGUQQ2MNh7sJI25V9NNuG2kvPaolCadmZYqu1mGjoY8WTfZOc+bhCDnNgZucNoqgBxs8KptPw==
X-Received: by 2002:a05:600c:4216:b0:477:a36f:1a57 with SMTP id
 5b1f17b1804b1-477c016bff4mr77770555e9.3.1763977196887; 
 Mon, 24 Nov 2025 01:39:56 -0800 (PST)
Received: from localhost.localdomain ([46.232.155.125])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-477a9dfd643sm142702435e9.14.2025.11.24.01.39.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 24 Nov 2025 01:39:56 -0800 (PST)
To: grub-devel@gnu.org
Subject: [PATCH v2 1/5] blsuki: fix typo in entry parameter description
Date: Mon, 24 Nov 2025 11:39:43 +0200
Message-ID: <20251124093947.4040532-2-radoslav.kolev@suse.com>
X-Mailer: git-send-email 2.51.1
In-Reply-To: <20251124093947.4040532-1-radoslav.kolev@suse.com>
References: <20251124093947.4040532-1-radoslav.kolev@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::32f;
 envelope-from=radoslav.kolev@suse.com; helo=mail-wm1-x32f.google.com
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

Y2hhbmdlICJzcGVjaWZpY1VLSUkgZW50cmllcyIgdG8gInNwZWNpZmljIFVLSSBlbnRyaWVzIgoK
U2lnbmVkLW9mZi1ieTogUmFkb3NsYXYgS29sZXYgPHJhZG9zbGF2LmtvbGV2QHN1c2UuY29tPgot
LS0KIGdydWItY29yZS9jb21tYW5kcy9ibHN1a2kuYyB8IDIgKy0KIDEgZmlsZSBjaGFuZ2VkLCAx
IGluc2VydGlvbigrKSwgMSBkZWxldGlvbigtKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9jb21t
YW5kcy9ibHN1a2kuYyBiL2dydWItY29yZS9jb21tYW5kcy9ibHN1a2kuYwppbmRleCBkMDg5ZGVj
NjIuLjg4MzdlMTFjOSAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2NvbW1hbmRzL2Jsc3VraS5jCisr
KyBiL2dydWItY29yZS9jb21tYW5kcy9ibHN1a2kuYwpAQCAtODgsNyArODgsNyBAQCBzdGF0aWMg
Y29uc3Qgc3RydWN0IGdydWJfYXJnX29wdGlvbiB1a2lfb3B0W10gPQogICAgIHsiZW5hYmxlLWZh
bGxiYWNrIiwgJ2YnLCAwLCAiRmFsbGJhY2sgdG8gdGhlIGRlZmF1bHQgQkxTIHBhdGggaWYgLS1w
YXRoIGZhaWxzIHRvIGZpbmQgVUtJIGVudHJpZXMuIiwgMCwgQVJHX1RZUEVfTk9ORX0sCiAgICAg
eyJzaG93LWRlZmF1bHQiLCAnZCcsIDAsIE5fKCJBbGxvdyB0aGUgZGVmYXVsdCBVS0kgZW50cnkg
dG8gYmUgYWRkZWQgdG8gdGhlIEdSVUIgbWVudS4iKSwgMCwgQVJHX1RZUEVfTk9ORX0sCiAgICAg
eyJzaG93LW5vbi1kZWZhdWx0IiwgJ24nLCAwLCBOXygiQWxsb3cgdGhlIG5vbi1kZWZhdWx0IFVL
SSBlbnRyaWVzIHRvIGJlIGFkZGVkIHRvIHRoZSBHUlVCIG1lbnUuIiksIDAsIEFSR19UWVBFX05P
TkV9LAotICAgIHsiZW50cnkiLCAnZScsIDAsIE5fKCJBbGxvdyBzcGVjaWZpY1VLSUkgZW50cmll
cyB0byBiZSBhZGRlZCB0byB0aGUgR1JVQiBtZW51LiIpLCBOXygiRklMRSIpLCBBUkdfVFlQRV9G
SUxFfSwKKyAgICB7ImVudHJ5IiwgJ2UnLCAwLCBOXygiQWxsb3cgc3BlY2lmaWMgVUtJIGVudHJp
ZXMgdG8gYmUgYWRkZWQgdG8gdGhlIEdSVUIgbWVudS4iKSwgTl8oIkZJTEUiKSwgQVJHX1RZUEVf
RklMRX0sCiAgICAgezAsIDAsIDAsIDAsIDAsIDB9CiAgIH07CiAjZW5kaWYKLS0gCjIuNTEuMQoK
Cl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2
ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcv
bWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
