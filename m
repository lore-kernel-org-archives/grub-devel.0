Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C0B88CCD195
	for <grub-devel@archiver.kernel.org>; Fri, 17 Oct 2025 09:04:31 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v9gM0-0005cC-NV; Fri, 17 Oct 2025 05:02:28 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1v9gLr-0005Z9-0Q
 for grub-devel@gnu.org; Fri, 17 Oct 2025 05:02:21 -0400
Received: from mail-wr1-x435.google.com ([2a00:1450:4864:20::435])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1v9gLh-0007aQ-Mz
 for grub-devel@gnu.org; Fri, 17 Oct 2025 05:02:17 -0400
Received: by mail-wr1-x435.google.com with SMTP id
 ffacd0b85a97d-4256866958bso1051373f8f.1
 for <grub-devel@gnu.org>; Fri, 17 Oct 2025 02:02:07 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1760691724; x=1761296524; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=IkBeWzQM+Lnv2sms6PkSDywbF9ncyWvMAUIBceQUwcU=;
 b=Yzsh+yoEFboWW6pjdS/Sl7O+FtJ5kbkEox4YGeSk0KFetEgxwf3MfRGfDWN/DVXHAO
 VEQ6pgQ9NyTAmwpFrtfEr2LBvSs64bfGcRGYmou2IJ1mrJrOOjpOETwA2zfHd4OQx9TG
 kxzokWz+0Pz71pOxfD8uRNbIoEWfiZVX5c0gWFYe4Ji2F5LUm2nuS5IMcHb0VrdQ6qRx
 /T7zTfP2bvH6kjrIdEs+xlRwabKvQMBYia4lE3b68Rwb9ZdSDRw8yPmkLvpiDmCLip/T
 K96jzodcmqri2G3jUUNfkebGrLklp8GrjEkbZXLnjd/ExEu7nxvdUl2PQwsaeuC8M8i4
 E3Kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1760691724; x=1761296524;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=IkBeWzQM+Lnv2sms6PkSDywbF9ncyWvMAUIBceQUwcU=;
 b=WT+YTlNr0muCR2P1fhEX0w1plzYCd1COD1bXf3ss4eVA001FzTHdzmObwK0Cy9Zlgk
 elYA/UBThwvZr1K+pddmywsZA49cw9X6jLMyWNdAo4FsWPD6+dD74WQT+dYluVhrAGT5
 rdS4d0mkg7fyIezcpi3A4JnINSw6CZaciJ5FCpwBD9gjZWk/THrS2u5xQs4OhPS1SQ8r
 haTffoP3cA+lqSwVLrmMlnIfERdgjlHwi0AXumYScO72CR+3Oahi5nLMll5N/8Dru2+l
 fn1dlAJO4VwqUB8RSuHrzgD2PdMKD5FaKAKxbJSveZEewVxw6/k+ml3WEC79Yd5RZ+Zu
 UaqQ==
X-Gm-Message-State: AOJu0Yxvpi4J0MczZY9RK+2++3ai9238roBReknXqyxsi99foco9m31b
 J5NLabzvsdZJVHs+ejMs51vvt74edNrd4FlLwz25ialw9n/nQskDAk1oM7BJv5Pipu2slWuykEI
 7r4AM
X-Gm-Gg: ASbGncvFYq223Im9V/SUWiviHCQnFUwG6mitLTazgpcqc+16qtfHhyMLtzA5RY+jEUl
 XQ3n/GjrsAKMqVKRtoFr1RYZqzWsGC5B4evgCaGzUQz8wbE8ZSDydkmPyg51JLD5XyPa9xKYseI
 TKdZ6HYWUSWzl6vGpnQM8WiVNujlZUODiDIXWJMlUB8WhBUXZJtEPXu1++MNIy7cm41OMyMykVj
 7r20do5RgPFDYApj44ZbgcxRIa7NqI/Wop1DZZwtc4LOVxhjU+0FDNqv6aZ6zQ7brELq3tMqF30
 smwIFhuz6D6waWK6mgLz85uTs0ALuQZF/vk502YhRFbR3GeBTtzowryb6g8jGaNM3kY4LWt60rY
 kein02GnST6vjZrBovzI5dfmNyY/QLwoPy/8ZrXVXkVITguwIFpV4S2HU+OKbFTKTd0VrssE0cI
 oQQwRcegncr4FCLhKzIE8W/7pCIPlsQJpj4j8Fh7WZ8igtwYlgVwSXrLX8SfJUmwy2NYSTA6CRj
 xp6XAnvxApubMJxAw==
X-Google-Smtp-Source: AGHT+IFPFL4e5gCu82unq39YoZ9Up28UfbKUyYQSTSYE70p5bwT4b6sMan2c0ylNu7BpXX8mXb0Wrg==
X-Received: by 2002:a05:6000:220f:b0:427:652:b7ff with SMTP id
 ffacd0b85a97d-4270652bac2mr1228826f8f.60.1760691724084; 
 Fri, 17 Oct 2025 02:02:04 -0700 (PDT)
Received: from localhost
 (2001-b011-300c-7147-7e57-58ff-fec7-948b.dynamic-ip6.hinet.net.
 [2001:b011:300c:7147:7e57:58ff:fec7:948b])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-29099348f97sm57352955ad.27.2025.10.17.02.02.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 17 Oct 2025 02:02:03 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v6 06/12] util/grub-editenv: wire unset_variables to optional
 fs_envblk
Date: Fri, 17 Oct 2025 17:01:37 +0800
Message-ID: <20251017090143.326215-7-mchang@suse.com>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20251017090143.326215-1-mchang@suse.com>
References: <20251017090143.326215-1-mchang@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::435;
 envelope-from=mchang@suse.com; helo=mail-wr1-x435.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_PASS=-0.001,
 T_SPF_HELO_TEMPERROR=0.01 autolearn=ham autolearn_force=no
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

VGhpcyBwYXRjaCB1cGRhdGVzIHVuc2V0X3ZhcmlhYmxlcygpIHNvIHRoYXQgcmVtb3ZhbHMgYXJl
IGFsc28gYXBwbGllZAp0byB0aGUgZXh0ZXJuYWwgZW52aXJvbm1lbnQgYmxvY2sgd2hlbiBpdCBp
cyBwcmVzZW50LiBUaGUgY29kZSBvcGVucyB0aGUKZXh0ZXJuYWwgYmxvY2ssIGRlbGV0ZXMgdGhl
IHNhbWUgbmFtZWQga2V5cyB0aGVyZSwgYW5kIHRoZW4gd3JpdGVzIHRoZQpleHRlcm5hbCBibG9j
ayBiYWNrIHVzaW5nIGZzX2VudmJsa193cml0ZSgpLiBUaGUgZmlsZSBiYXNlZCBlbnZibGsgaXMK
c3RpbGwgdXBkYXRlZCBhbmQgd3JpdHRlbiBhcyBiZWZvcmUuCgpTaWduZWQtb2ZmLWJ5OiBNaWNo
YWVsIENoYW5nIDxtY2hhbmdAc3VzZS5jb20+ClJldmlld2VkLWJ5OiBOZWFsIEdvbXBhIDxuZ29t
cGExM0BnbWFpbC5jb20+ClJldmlld2VkLWJ5OiBBdm5pc2ggQ2hvdWhhbiA8YXZuaXNoQGxpbnV4
LmlibS5jb20+ClJldmlld2VkLWJ5OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5raXBlckBvcmFjbGUu
Y29tPgotLS0KIHV0aWwvZ3J1Yi1lZGl0ZW52LmMgfCAxNCArKysrKysrKysrKysrKwogMSBmaWxl
IGNoYW5nZWQsIDE0IGluc2VydGlvbnMoKykKCmRpZmYgLS1naXQgYS91dGlsL2dydWItZWRpdGVu
di5jIGIvdXRpbC9ncnViLWVkaXRlbnYuYwppbmRleCA3ZDQ5ODFkNjcuLjdmMzlmZjEyMCAxMDA2
NDQKLS0tIGEvdXRpbC9ncnViLWVkaXRlbnYuYworKysgYi91dGlsL2dydWItZWRpdGVudi5jCkBA
IC00OTksMTggKzQ5OSwzMiBAQCBzdGF0aWMgdm9pZAogdW5zZXRfdmFyaWFibGVzIChjb25zdCBj
aGFyICpuYW1lLCBpbnQgYXJnYywgY2hhciAqYXJndltdKQogewogICBncnViX2VudmJsa190IGVu
dmJsazsKKyAgZ3J1Yl9lbnZibGtfdCBlbnZibGtfb25fYmxvY2sgPSBOVUxMOwogCiAgIGVudmJs
ayA9IG9wZW5fZW52YmxrX2ZpbGUgKG5hbWUpOworCisgIGlmIChmc19lbnZibGsgIT0gTlVMTCkK
KyAgICBlbnZibGtfb25fYmxvY2sgPSBmc19lbnZibGstPm9wcy0+b3BlbiAoZW52YmxrKTsKKwog
ICB3aGlsZSAoYXJnYykKICAgICB7CiAgICAgICBncnViX2VudmJsa19kZWxldGUgKGVudmJsaywg
YXJndlswXSk7CiAKKyAgICAgIGlmIChlbnZibGtfb25fYmxvY2sgIT0gTlVMTCkKKwlncnViX2Vu
dmJsa19kZWxldGUgKGVudmJsa19vbl9ibG9jaywgYXJndlswXSk7CisKICAgICAgIGFyZ2MtLTsK
ICAgICAgIGFyZ3YrKzsKICAgICB9CiAKICAgd3JpdGVfZW52YmxrIChuYW1lLCBlbnZibGspOwog
ICBncnViX2VudmJsa19jbG9zZSAoZW52YmxrKTsKKworICBpZiAoZW52YmxrX29uX2Jsb2NrICE9
IE5VTEwpCisgICAgeworICAgICAgZnNfZW52YmxrLT5vcHMtPndyaXRlIChlbnZibGtfb25fYmxv
Y2spOworICAgICAgZ3J1Yl9lbnZibGtfY2xvc2UgKGVudmJsa19vbl9ibG9jayk7CisgICAgfQog
fQogCiBpbnQKLS0gCjIuNTEuMAoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpo
dHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
