Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 993F8CAC5B0
	for <grub-devel@archiver.kernel.org>; Thu,  2 Oct 2025 06:48:17 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v4D6O-00068I-UU; Thu, 02 Oct 2025 02:47:46 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1v4D5r-00061a-G7
 for grub-devel@gnu.org; Thu, 02 Oct 2025 02:47:15 -0400
Received: from mail-wr1-x433.google.com ([2a00:1450:4864:20::433])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1v4D5g-0006tq-14
 for grub-devel@gnu.org; Thu, 02 Oct 2025 02:47:11 -0400
Received: by mail-wr1-x433.google.com with SMTP id
 ffacd0b85a97d-3ee130237a8so418043f8f.0
 for <grub-devel@gnu.org>; Wed, 01 Oct 2025 23:46:54 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1759387607; x=1759992407; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=Ca99NecOWITu6XZiODunvpTZD7TYNyQNQNuILBI3zFc=;
 b=eEVEsihg5O/l4AN5paibRbxUEnmd3wc2CMLLT/gv5msnjt4GU+2T7S1mBz+3rJSu3A
 X5Nr5W2KV6DZz8X+DwYWOK/w86OxlYVnXN25A5+OukE/ARJiE+45oCRFV+mR/2tK/0U2
 1vvXGTvlS2BW8SPVbFwbjfh9gT2Dix0m2WbORaQ29SCyDsLSe3BT+xdJATciULSlthLk
 Z5eAafNSoIsNqGSbZgS84COHUC8RrRGot+ygZR2GaUujvwv9k0V+ytJhkdOIkijTEm/T
 ab1doBfOvj3qNJ1dK0WP+LuEyyrDfCla2Npcbc36Z3nmlKK+L5lz+NtdvIeou7DbttpT
 i6Tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1759387607; x=1759992407;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=Ca99NecOWITu6XZiODunvpTZD7TYNyQNQNuILBI3zFc=;
 b=D2S2tRsnOjou4kptj+dfgrcuGlpD2JR/U0Cb17a1oX/2Gwme75hiYPFbnctcwjGs6N
 fZsTw1ZQ4uEK4TeJmxmZGbm4io/QIbxzpUyKfoQkwoC4jtd4+de8j1msq7MpRK9fWbFZ
 VmZ1cNzfmrkDnIzc5urT0jB01Ncg1AGoT2UP2hgSk4jFQ/fRyYjGX/HbFiJ6qns2GwYX
 63xqefEfzfCrK7HmHV+GgA9ObC0Vo4OnX+6SeUyOLoCy5qOU+hgxkz/OWELTmlb+UFTI
 iQoWMXV+6DBVODce9yG3aAWVU7arZuH1WBBygju+wbD/o/pfB86FLFUGsVK9I47g9h3q
 W3Og==
X-Gm-Message-State: AOJu0Ywb4oT1EYNksdTBruhXvZfJUrnNJU4AUx1zjOz3eroI8gG06Aj9
 A75bogV2w8KW+iz0mDEKQKc+4IT3eRJQm5cEMXy2Swjp9JJBjTH29dJbHD5taxfz4/sGUmZkJt3
 vCtYvYCo=
X-Gm-Gg: ASbGncvH++RcxA8ZEVRtkCUNaAET3Z8hQ0YjBr2i9OBHgO6rOI+Z0/UNTRgaqEKWhVP
 aW29itTMqhOJCoauwLHozZtGDKTekz8zg1LUwCzsdDGFnDooOP+SnFv73nkg/ITd2/xmp9zmQMc
 Qg4Is9uSw4i/ELvN9Ec3pFJ+moc9JyZ25KOzC5EWYe+dfeNKZ3oq66A30ooZOumSZ1YvF4XT4tP
 FXT5Uhobdz0dig8RGU/kxXQEENZGAr7C+PCvUvDmquolEyT9VuibD7yH2dYVGg2KKYoAHFG3tcT
 IMyjwD4fXA6Oyv90txrx+U3DzIT5edM0vHOUCYFE29Gbb/EtVAYhFDIZQ+x3Ys+GeYfAk+esXlF
 HrXRHtghXnQqFX5hF7HmhWHbne5czmfzXzp1KJLN3HxlQ8OUfwhYNnikmHexa3pYxoiwKUcNxCn
 zqDKYj4xRRxbv6zKHfH+2vRtPnnPuppUwRP+ve9ts=
X-Google-Smtp-Source: AGHT+IHjxkFQE6My+brCDQFnho5Ln5yPprRrRLEGTROpZbCfVAG3Mpt7VpWZo6TcSWFvhdNa6rjFOw==
X-Received: by 2002:a05:6000:25c3:b0:3ec:d7c4:25d5 with SMTP id
 ffacd0b85a97d-425578183c5mr3686483f8f.50.1759387606879; 
 Wed, 01 Oct 2025 23:46:46 -0700 (PDT)
Received: from localhost
 (2001-b011-300c-39cc-7e57-58ff-fec7-948b.dynamic-ip6.hinet.net.
 [2001:b011:300c:39cc:7e57:58ff:fec7:948b])
 by smtp.gmail.com with UTF8SMTPSA id
 d2e1a72fcca58-78b01fb281bsm1503306b3a.37.2025.10.01.23.46.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 01 Oct 2025 23:46:46 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v3 8/9] 00_header.in: wire grub.cfg to use env_block when
 present
Date: Thu,  2 Oct 2025 14:46:21 +0800
Message-ID: <20251002064622.154952-9-mchang@suse.com>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20251002064622.154952-1-mchang@suse.com>
References: <20251002064622.154952-1-mchang@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::433;
 envelope-from=mchang@suse.com; helo=mail-wr1-x433.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 T_SPF_TEMPERROR=0.01 autolearn=ham autolearn_force=no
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

VGhpcyBwYXRjaCBleHRlbmRzIHRoZSBnZW5lcmF0ZWQgZ3J1Yi5jZmcgc28gdGhhdCBpdCBjYW4g
dXNlIHRoZQpleHRlcm5hbCBlbnZpcm9ubWVudCBibG9jayB3aGVuIHRoZSB2YXJpYWJsZSBlbnZf
YmxvY2sgaXMgZGVmaW5lZC4KRHVyaW5nIGJvb3QsIGlmIGVudl9ibG9jayBpcyBzZXQsIGdydWIu
Y2ZnIGJ1aWxkcyBhIGRldmljZSBwYXRoIGZvciBpdCwKZXhwb3J0cyB0aGUgdmFyaWFibGUsIGFu
ZCB0aGVuIGxvYWRzIGl0cyBjb250ZW50cyBpbiBhZGRpdGlvbiB0byB0aGUKbm9ybWFsIGdydWJl
bnYgZmlsZS4KCldoZW4gR1JVQiB3cml0ZXMgdmFyaWFibGVzIHN1Y2ggYXMgbmV4dF9lbnRyeSBv
ciBzYXZlZF9lbnRyeSwgdGhlIHNhdmUKY29tbWFuZHMgYXJlIGNoYW5nZWQgdG8gd3JpdGUgaW50
byBlbnZfYmxvY2sgaWYgaXQgaXMgc2V0LCBhbmQgdG8gZmFsbApiYWNrIHRvIHRoZSBncnViZW52
IGZpbGUgb3RoZXJ3aXNlLiBJbiB0aGlzIHdheSB0aGUgZXh0ZXJuYWwgZW52aXJvbm1lbnQKYmxv
Y2sgaXMgdXNlZCBhdXRvbWF0aWNhbGx5LCBhbmQgZXhpc3RpbmcgY29tbWFuZHMgbGlrZSBzYXZl
ZGVmYXVsdCBvcgpzYXZlX2VudiBkbyBub3QgbmVlZCB0byBjaGFuZ2UuCgpTaWduZWQtb2ZmLWJ5
OiBNaWNoYWVsIENoYW5nIDxtY2hhbmdAc3VzZS5jb20+ClJldmlld2VkLWJ5OiBOZWFsIEdvbXBh
IDxuZ29tcGExM0BnbWFpbC5jb20+Ci0tLQogdXRpbC9ncnViLmQvMDBfaGVhZGVyLmluIHwgMjYg
KysrKysrKysrKysrKysrKysrKysrKystLS0KIDEgZmlsZSBjaGFuZ2VkLCAyMyBpbnNlcnRpb25z
KCspLCAzIGRlbGV0aW9ucygtKQoKZGlmZiAtLWdpdCBhL3V0aWwvZ3J1Yi5kLzAwX2hlYWRlci5p
biBiL3V0aWwvZ3J1Yi5kLzAwX2hlYWRlci5pbgppbmRleCBmODZiNjliYWQuLjlkMzZmZWRhMyAx
MDA2NDQKLS0tIGEvdXRpbC9ncnViLmQvMDBfaGVhZGVyLmluCisrKyBiL3V0aWwvZ3J1Yi5kLzAw
X2hlYWRlci5pbgpAQCAtNDYsNiArNDYsMTMgQEAgY2F0IDw8IEVPRgogaWYgWyAtcyBcJHByZWZp
eC9ncnViZW52IF07IHRoZW4KICAgbG9hZF9lbnYKIGZpCisKK2lmIFsgIlwke2Vudl9ibG9ja30i
IF0gOyB0aGVuCisgIHNldCBlbnZfYmxvY2s9IihcJHtyb290fSlcJHtlbnZfYmxvY2t9IgorICBl
eHBvcnQgZW52X2Jsb2NrCisgIGxvYWRfZW52IC1mICJcJHtlbnZfYmxvY2t9IgorZmkKKwogRU9G
CiBpZiBbICJ4JEdSVUJfQlVUVE9OX0NNT1NfQUREUkVTUyIgIT0gIngiIF07IHRoZW4KICAgICBj
YXQgPDxFT0YKQEAgLTU0LDcgKzYxLDExIEBAIGlmIGNtb3N0ZXN0ICRHUlVCX0JVVFRPTl9DTU9T
X0FERFJFU1MgOyB0aGVuCiBlbGlmIFsgIlwke25leHRfZW50cnl9IiBdIDsgdGhlbgogICAgc2V0
IGRlZmF1bHQ9Ilwke25leHRfZW50cnl9IgogICAgc2V0IG5leHRfZW50cnk9Ci0gICBzYXZlX2Vu
diBuZXh0X2VudHJ5CisgICBpZiBbICJcJHtlbnZfYmxvY2t9IiBdIDsgdGhlbgorICAgICBzYXZl
X2VudiAtZiAiXCR7ZW52X2Jsb2NrfSIgbmV4dF9lbnRyeQorICAgZWxzZQorICAgICBzYXZlX2Vu
diBuZXh0X2VudHJ5CisgICBmaQogICAgc2V0IGJvb3Rfb25jZT10cnVlCiBlbHNlCiAgICBzZXQg
ZGVmYXVsdD0iJHtHUlVCX0RFRkFVTFR9IgpAQCAtNjUsNyArNzYsMTEgQEAgZWxzZQogaWYgWyAi
XCR7bmV4dF9lbnRyeX0iIF0gOyB0aGVuCiAgICBzZXQgZGVmYXVsdD0iXCR7bmV4dF9lbnRyeX0i
CiAgICBzZXQgbmV4dF9lbnRyeT0KLSAgIHNhdmVfZW52IG5leHRfZW50cnkKKyAgIGlmIFsgIlwk
e2Vudl9ibG9ja30iIF0gOyB0aGVuCisgICAgIHNhdmVfZW52IC1mICJcJHtlbnZfYmxvY2t9IiBu
ZXh0X2VudHJ5CisgICBlbHNlCisgICAgIHNhdmVfZW52IG5leHRfZW50cnkKKyAgIGZpCiAgICBz
ZXQgYm9vdF9vbmNlPXRydWUKIGVsc2UKICAgIHNldCBkZWZhdWx0PSIke0dSVUJfREVGQVVMVH0i
CkBAIC05Myw3ICsxMDgsMTIgQEAgZmkKIGZ1bmN0aW9uIHNhdmVkZWZhdWx0IHsKICAgaWYgWyAt
eiAiXCR7Ym9vdF9vbmNlfSIgXTsgdGhlbgogICAgIHNhdmVkX2VudHJ5PSJcJHtjaG9zZW59Igot
ICAgIHNhdmVfZW52IHNhdmVkX2VudHJ5CisgICAgaWYgWyAiXCR7ZW52X2Jsb2NrfSIgXSA7IHRo
ZW4KKyAgICAgIHNhdmVfZW52IC1mICJcJHtlbnZfYmxvY2t9IiBzYXZlZF9lbnRyeQorICAgIGVs
c2UKKyAgICAgIHNhdmVfZW52IHNhdmVkX2VudHJ5CisgICAgZmkKKwogICBmaQogfQogCi0tIAoy
LjUxLjAKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpH
cnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5n
bnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
