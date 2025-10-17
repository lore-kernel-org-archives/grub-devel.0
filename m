Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 1C7D3CCD19A
	for <grub-devel@archiver.kernel.org>; Fri, 17 Oct 2025 09:04:27 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v9gM8-0005d7-QN; Fri, 17 Oct 2025 05:02:37 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1v9gM2-0005cM-HT
 for grub-devel@gnu.org; Fri, 17 Oct 2025 05:02:31 -0400
Received: from mail-wr1-x42d.google.com ([2a00:1450:4864:20::42d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1v9gLv-0007cF-Ec
 for grub-devel@gnu.org; Fri, 17 Oct 2025 05:02:30 -0400
Received: by mail-wr1-x42d.google.com with SMTP id
 ffacd0b85a97d-3ecdf2b1751so935982f8f.0
 for <grub-devel@gnu.org>; Fri, 17 Oct 2025 02:02:21 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1760691738; x=1761296538; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=GjUSfbC1lTCGzAP6JWGc/flrTGQ9FxMfBAWmcAjPdlI=;
 b=bR/GGYitfLR4fyzlqOm93mGgFpNEWTWz6g3NF7jyEhjMI+w1QfSKk4nuHyDYw1ZeMR
 10rnxcuf7nRqycGMYS1wV8JB3iULpkk3aC62WoCoP0+jJOEZ7t2B9pX0VcJtLloImDDF
 pSI1gsirKd5vP5WmORRbPWTTFOs5ECOuWKrziCpOPmZ4W+s6lS6h5gC+6clkW0cmAPV+
 Vd+WfS1MKI9q8aYjJxfignN5STf5aNtUC9TEhabQg+LuNVTJZaDVSOExjXl5arwSoF9A
 l2fdV4qeNKx2bY2dz4+rdc/LoIiVoEvlnikveTvAD5YsuyEf4FR2H60gRP30ymy0IIy1
 hJTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1760691738; x=1761296538;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=GjUSfbC1lTCGzAP6JWGc/flrTGQ9FxMfBAWmcAjPdlI=;
 b=p0aO9ijwJXkp1sW74Q90QOOCQSEsCyVLSiyCrTzleB81Z4OgE98neiqOBAodQlTcYu
 KHI69K8ALizhH2BOfYWBb/qaqjkuEFLXDvwO7jYEOSTKR3GkXsAEwAU7lSDfgZaxPkWp
 OD9BEajj2dWmNQObipg7+VLR7Hs2abWHPndiN/q5TZMBg0NSu/izLighdmm3TNDaaCoe
 7XOUiCYOHwU9kDCS88MeBL8XLyLE0NhgajVMhtDQqQNxn2h0aWe5NI3yga4nFhDJy1Ip
 x3THWTj41QnBuixs1XWLH9sNCaWXOnPoMHBHokTnbf5hAXhYsfdtgYb2ZL66KV0s5JzB
 oomA==
X-Gm-Message-State: AOJu0Yw9P4kIX4YIUAASpIAyjjiEc0J4/g6XX94tXLHQCaMEdy6RYghv
 JDkGf7GSQC4t8pkp3Yazqbkw9kfe6N/YtroT3FuiHeT9LcC3BbeERj73K7nLuuw24YaQDl2XLO9
 5aeiY
X-Gm-Gg: ASbGncsuxUhjcZ8PPrsRE4bJVroHr82HHpm9QG6vfFrORMeaHWZbYx/y+5JY/GwH32t
 vcm6rthWzh8Pg35+/PS2EmBHUCsOY3Qz6eCShFmby5iQZedv6L59Ek/YBIsJLK9+1AJkUqovkVZ
 ZFaHsnLVN3C0Dg4b7g0akon8VjT3G/OmgAp3te0pqHJYuCiiwV1zW9c5Dz05tnwgAyhhVEdEmdf
 /R+w0RlOXK579NcWBoFhqZoFQmvlXoU0IFpdgP3da0SwgpqiwmuXiRq8avV3AtcX/Jw7w8aoCei
 hlHwLKucmvYOYsrIRY4W1ZFB9kWaQ0Hy8YimZDRyVNJvDzZIgmJr8HumspSFWAOs69fIEE3J7X8
 IlPXIdM+GEAb3TtI7S919/kuhg+WY81jKjcGAiL2at4YgVHRKrYpzF+H+LLLXdyE9TeqpjBbshd
 4BJ2E50qmHmUur9Ky6jwaJn1VqSBNAMZ53lxWzDwhcSAWL99HyUT1gEILtaKEUQInT6Inj
X-Google-Smtp-Source: AGHT+IFU6+U24eshqyuEogPqL/w5YmpQXqYq3BG+c28PskHGRaYIYXy5LGXtTpmgOv3LDIi1vGI6mQ==
X-Received: by 2002:a5d:5c89:0:b0:427:241:cb86 with SMTP id
 ffacd0b85a97d-42704d1461bmr1501804f8f.7.1760691738127; 
 Fri, 17 Oct 2025 02:02:18 -0700 (PDT)
Received: from localhost
 (2001-b011-300c-7147-7e57-58ff-fec7-948b.dynamic-ip6.hinet.net.
 [2001:b011:300c:7147:7e57:58ff:fec7:948b])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-29099343087sm56707105ad.31.2025.10.17.02.02.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 17 Oct 2025 02:02:17 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v6 11/12] docs: add Btrfs env block and special env vars
Date: Fri, 17 Oct 2025 17:01:42 +0800
Message-ID: <20251017090143.326215-12-mchang@suse.com>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20251017090143.326215-1-mchang@suse.com>
References: <20251017090143.326215-1-mchang@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::42d;
 envelope-from=mchang@suse.com; helo=mail-wr1-x42d.google.com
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
From: Michael Chang via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Michael Chang <mchang@suse.com>, Neal Gompa <ngompa13@gmail.com>,
 Marta Lewandowska <mlewando@redhat.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

VXBkYXRlIGdydWIudGV4aSB0byBkZXNjcmliZSB0aGUgZXh0ZXJuYWwgZW52aXJvbm1lbnQgYmxv
Y2sgaW4gdGhlCnJlc2VydmVkIGFyZWEgb2YgQnRyZnMgaGVhZGVyIHVzZWQgZm9yIGdydWItcmVi
b290IGFuZCBzYXZlZGVmYXVsdCwgYW5kCmFkZCBhIHNlY3Rpb24gZG9jdW1lbnRpbmcgdGhlIHNh
dmVkX2VudHJ5LCBuZXh0X2VudHJ5LCBhbmQgZW52X2Jsb2NrCnZhcmlhYmxlcy4KClNpZ25lZC1v
ZmYtYnk6IE1pY2hhZWwgQ2hhbmcgPG1jaGFuZ0BzdXNlLmNvbT4KUmV2aWV3ZWQtYnk6IE5lYWwg
R29tcGEgPG5nb21wYTEzQGdtYWlsLmNvbT4KUmV2aWV3ZWQtYnk6IERhbmllbCBLaXBlciA8ZGFu
aWVsLmtpcGVyQG9yYWNsZS5jb20+Ci0tLQogZG9jcy9ncnViLnRleGkgfCA2MCArKysrKysrKysr
KysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKwogMSBmaWxlIGNoYW5nZWQs
IDYwIGluc2VydGlvbnMoKykKCmRpZmYgLS1naXQgYS9kb2NzL2dydWIudGV4aSBiL2RvY3MvZ3J1
Yi50ZXhpCmluZGV4IDM0YjM0ODRkYy4uNmZmYjNhMzcwIDEwMDY0NAotLS0gYS9kb2NzL2dydWIu
dGV4aQorKysgYi9kb2NzL2dydWIudGV4aQpAQCAtMzI3MSw2ICszMjcxLDcgQEAgR1JVQi4gIE90
aGVycyBtYXkgYmUgdXNlZCBmcmVlbHkgaW4gR1JVQiBjb25maWd1cmF0aW9uIGZpbGVzLgogQG1l
bnUKICogU3BlY2lhbCBlbnZpcm9ubWVudCB2YXJpYWJsZXM6OgogKiBFbnZpcm9ubWVudCBibG9j
azo6CisqIFNwZWNpYWwgZW52aXJvbm1lbnQgYmxvY2sgdmFyaWFibGVzOjoKIEBlbmQgbWVudQog
CiAKQEAgLTM4NjgsOSArMzg2OSw2OCBAQCBGb3Igc2FmZXR5IHJlYXNvbnMsIHRoaXMgc3RvcmFn
ZSBpcyBvbmx5IGF2YWlsYWJsZSB3aGVuIGluc3RhbGxlZCBvbiBhIHBsYWluCiBkaXNrIChubyBM
Vk0gb3IgUkFJRCksIHVzaW5nIGEgbm9uLWNoZWNrc3VtbWluZyBmaWxlc3lzdGVtIChubyBaRlMp
LCBhbmQKIHVzaW5nIEJJT1Mgb3IgRUZJIGZ1bmN0aW9ucyAobm8gQVRBLCBVU0Igb3IgSUVFRTEy
NzUpLgogCitPbiBCdHJmcyBmaWxlc3lzdGVtcywgYSByZXNlcnZlZCBhcmVhIGluIHRoZSBmaWxl
c3lzdGVtIGhlYWRlciBtYXkgYmUgdXNlZCB0bworc3RvcmUgdGhlIGVudmlyb25tZW50IGJsb2Nr
LiBUaGlzIHN0YXRpYyBibG9jayBhdm9pZHMgdGhlIHByb2JsZW1zIG9mIHVwZGF0aW5nCithIG5v
cm1hbCBmaWxlIG9uIGEgY29weS1vbi13cml0ZSBmaWxlc3lzdGVtLCB3aGVyZSB3cml0aW5nIHJh
dyBibG9jayBpcyBub3QKK3N0YWJsZSBhbmQgcmVxdWlyZXMgbWV0YWRhdGEgdXBkYXRlLiBUaGUg
cmVzZXJ2ZWQgYXJlYSBwcm92aWRlcyBhIGZpeGVkCitsb2NhdGlvbiB0aGF0IEdSVUIgY2FuIHVw
ZGF0ZSBkaXJlY3RseSwgYWxsb3dpbmcgY29tbWFuZHMgc3VjaCBhcworQGNvbW1hbmR7Z3J1Yi1y
ZWJvb3R9IGFuZCBAc2FtcHtHUlVCX1NBVkVERUZBVUxUfSB0byBmdW5jdGlvbiBjb3JyZWN0bHkg
b24KK0J0cmZzIHZvbHVtZXMuCisKIEBjb21tYW5ke2dydWItbWtjb25maWd9IHVzZXMgdGhpcyBm
YWNpbGl0eSB0byBpbXBsZW1lbnQKIEBzYW1we0dSVUJfU0FWRURFRkFVTFR9IChAcHhyZWZ7U2lt
cGxlIGNvbmZpZ3VyYXRpb259KS4KIAorCitAbm9kZSBTcGVjaWFsIGVudmlyb25tZW50IGJsb2Nr
IHZhcmlhYmxlcworQHNlY3Rpb24gU3BlY2lhbCBlbnZpcm9ubWVudCBibG9jayB2YXJpYWJsZXMK
KworVGhlc2Ugc3BlY2lhbCB2YXJpYWJsZXMgYXJlIHVzdWFsbHkgd3JpdHRlbiB0byB0aGUgZW52
aXJvbm1lbnQgYmxvY2sKKyhAcHhyZWZ7RW52aXJvbm1lbnQgYmxvY2t9KSB0byBjdXN0b21pemUg
dGhlIGJlaGF2aW9yIG9mIEBmaWxle2dydWIuY2ZnfQorZ2VuZXJhdGVkIGJ5IEBjb21tYW5ke2dy
dWItbWtjb25maWd9LgorCitAbWVudQorKiBzYXZlZF9lbnRyeTo6CisqIG5leHRfZW50cnk6Ogor
KiBlbnZfYmxvY2s6OgorQGVuZCBtZW51CisKKworQG5vZGUgc2F2ZWRfZW50cnkKK0BzdWJzZWN0
aW9uIHNhdmVkX2VudHJ5CisKK1RoZSBAdmFye3NhdmVkX2VudHJ5fSB2YXJpYWJsZSBzZXRzIHRo
ZSBkZWZhdWx0IGJvb3QgZW50cnkgaW4gQGZpbGV7Z3J1Yi5jZmd9CitjcmVhdGVkIGJ5IEBjb21t
YW5ke2dydWItbWtjb25maWd9LiBJdCBjYW4gYmUgc2V0IHdpdGgKK0Bjb21tYW5ke2dydWItc2V0
LWRlZmF1bHR9IHRvIGNob29zZSBhIGRlZmF1bHQgZW50cnksIG9yIGF0IHJ1bnRpbWUgd2l0aCB0
aGUKK0Bjb2Rle3NhdmVkZWZhdWx0fSBmdW5jdGlvbiBpbiBncnViLmNmZyB0byBzYXZlIHRoZSBj
dXJyZW50IGVudHJ5IGFzIHRoZSBuZXcKK2RlZmF1bHQuIFRoaXMgbWF5IHJlcXVpcmUgd3JpdGUg
YWNjZXNzIGJ5IEdSVUIuCisKKworQG5vZGUgbmV4dF9lbnRyeQorQHN1YnNlY3Rpb24gbmV4dF9l
bnRyeQorCitUaGUgQHZhcntuZXh0X2VudHJ5fSB2YXJpYWJsZSBzZXRzIHRoZSBib290IGVudHJ5
IGZvciB0aGUgbmV4dCBib290IG9ubHkuIEFmdGVyCitpdCBpcyB1c2VkLCBHUlVCIGNsZWFycyB0
aGUgdmFsdWUgc28gaXQgaXMgbm90IHJldXNlZC4gVGhpcyByZXF1aXJlcyB3cml0ZQorYWNjZXNz
IHRvIHRoZSBlbnZpcm9ubWVudCBibG9jayAoQHB4cmVme0Vudmlyb25tZW50IGJsb2NrfSkgYXQg
cnVudGltZS4gVGhlCitAY29tbWFuZHtncnViLXJlYm9vdH0gY29tbWFuZCBpcyB1c3VhbGx5IHVz
ZWQgaW5zdGVhZCBvZiBjaGFuZ2luZyB0aGlzIHZhcmlhYmxlCitkaXJlY3RseS4KKworCitAbm9k
ZSBlbnZfYmxvY2sKK0BzdWJzZWN0aW9uIGVudl9ibG9jaworCitJZiB0aGUgZmlsZXN5c3RlbSBp
cyBCdHJmcyBhbmQgdGhlIGRpc2sgaXMgbm90IGFuIGFic3RyYWN0ZWQgZGV2aWNlIHN1Y2ggYXMK
K0xWTSwgUkFJRCwgb3IgZW5jcnlwdGlvbiwgdGhlIHJlc2VydmVkIHNwYWNlIGluIHRoZSBCdHJm
cyBoZWFkZXIgY2FuIGJlIHVzZWQgYXMKK3RoZSBlbnZpcm9ubWVudCBibG9jayAoQHB4cmVme0Vu
dmlyb25tZW50IGJsb2NrfSkuIFRoaXMgcHJvdmlkZXMgYSBmaXhlZCByYXcKK2Jsb2NrIHRoYXQg
R1JVQiBjYW4gcmVsaWFibHkgd3JpdGUgdG8uIFRoZSBAdmFye2Vudl9ibG9ja30gcmVjb3JkcyB0
aGlzCitsb2NhdGlvbiBpbiBHUlVCIGJsb2NrbGlzdCBzeW50YXggKEBweHJlZntCbG9jayBsaXN0
IHN5bnRheH0pIHNvIHRoYXQKK0Bjb21tYW5ke2dydWItZWRpdGVudn0gYW5kIEBmaWxle2dydWIu
Y2ZnfSBrbm93IGhvdyB0byBhY2Nlc3MgYW5kIHVzZSB0aGUKK2V4dGVybmFsIHJhdyBibG9jay4K
KworVGhpcyB2YXJpYWJsZSBpcyBpbml0aWFsaXplZCB3aGVuIEBmaWxle2dydWJlbnZ9IGlzIGZp
cnN0IGNyZWF0ZWQgYnkKK0Bjb21tYW5ke2dydWItZWRpdGVudn0gYW5kIGlzIHRyZWF0ZWQgYXMg
cmVhZC1vbmx5IHRvIGF2b2lkIGJlaW5nIG92ZXJ3cml0dGVuCit3aXRoIGFuIHVucHJlZGljdGFi
bGUgdmFsdWUuCisKKwogQG5vZGUgTW9kdWxlcwogQGNoYXB0ZXIgTW9kdWxlcwogCi0tIAoyLjUx
LjAKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnVi
LWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUu
b3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
