Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 010E6C61DB2
	for <grub-devel@archiver.kernel.org>; Mon,  9 Jun 2025 07:47:20 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uOXDh-0003DE-37; Mon, 09 Jun 2025 03:47:01 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1uOXDL-0003B1-ND
 for grub-devel@gnu.org; Mon, 09 Jun 2025 03:46:39 -0400
Received: from mail-wm1-x32d.google.com ([2a00:1450:4864:20::32d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1uOXDF-0007GA-IF
 for grub-devel@gnu.org; Mon, 09 Jun 2025 03:46:39 -0400
Received: by mail-wm1-x32d.google.com with SMTP id
 5b1f17b1804b1-450cfb790f7so29205385e9.0
 for <grub-devel@gnu.org>; Mon, 09 Jun 2025 00:46:33 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1749455192; x=1750059992; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=4Q/TX34hOjAonpew2X+Wybhxyrms3ixlfIPrenrbocQ=;
 b=LTAVVFfR2oRuNQ90ikZgLgdUW0iCBeqvDZr1PTz0XgDMnE6QxbnzjCILJHOfEsuJXA
 1c2hqRfZ5BDFyVQ3doi7E+FI7fZ78zT7Q82ljYYdFXU5b1YZWoiJt+m4utiuT4sYC1iz
 o5/g3rna//u37XIUb+wN5L1KWh16ySEN/5WjWs19byPDpw8rz2PnlZZqQxsOiIuGTHnT
 yynNYOwOZ7W2SsGuArJYk81+e12h+1sh9Eir4Vqz/6IOcWXhI2HnJS64YmTIsdKV15HV
 6oocg7krMqJbVQ0IuKqc2bgWv3CFwUUaatjEqI//LkLaqazBjn+91nya1xGajjRISj4M
 kMRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1749455192; x=1750059992;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=4Q/TX34hOjAonpew2X+Wybhxyrms3ixlfIPrenrbocQ=;
 b=CKLWgOeceCiJSdoUvOzG5zSycsB5Qt5uyw+nj7tWKuUXNzX1Gf/ajybNbu+TZzjPCb
 9X+AD6+DjQT70bZiYUB6D9kNmmYKrNHfJqam0ult2GC3yvIgE0iYC7Q0C3TRzzsYI52O
 axgkwbMMZhETo0z8WRJDkNwTV7wld76aVH+dY/gUiWryPO/4VBZRnYvjOPKBSvXND4Ad
 76ucUjl9oNFl6OYaw0GEj3Ic5adLVJUya/rR1sRpPSzsOEMkT0AWnZCtmemETsaBKDCS
 Rjxl6A/iOFBaXyslalgHZ5VsQ4RLSIBM0QOgMmSMNH7yHp4Jd9+WEbaE/0ZbqrZT0LoS
 5oXQ==
X-Gm-Message-State: AOJu0YxaAgeHmSgOgdCXmg2YJPJxtrIntUvZDh8Fsk9Iu2104zHJO6e7
 ZXrCTCNmEpd5UlrRujyFBRuP1zSp48ibtkZmteYbpwztEmLz3leoxb3HFY9Rx3fRI81zYSglaLO
 ViPYa
X-Gm-Gg: ASbGncuFmizdmGfDvrfhx9VVvvOdXECoKxcLE7jlPJMOyjRyl2L//Jd/+K4GnijXpBY
 tZuy4NvZwDohwOUlTdhTXUbBxylfkb9i5wYaoQvw5amRjNV13kErVJT2SPglX/gz0S0v2ISFSYG
 9QuDArPP7jyly3Ieo7ZcGMXAiZzapb6LWJ6ej2oeiShQdKwWTsOXTn8/Pxm2DPaHljmp5ciw4xm
 fyC+mfirKg4sUHIp6oZnCWX3mHWrIcRkHskB3YDHXhmQlbLZ3Ns7KYLxOVz5Rxyn10GTpk9DOz9
 HovgNiHTjG1kfnr7KHKaXh1X6MDpB0x9EDk6wJI6e6gos0tHqqm/Ily0jKVqaD098tAQ78dN74V
 7mShY/vBLXh1/73q6
X-Google-Smtp-Source: AGHT+IEmsexrWGHmOslZmYodzLsQiSl4CppVcIDdF2pf2fRak3NUGsww0AJWOUWzi9MY9mgcuspYiw==
X-Received: by 2002:adf:ce8e:0:b0:3a4:f513:7f03 with SMTP id
 ffacd0b85a97d-3a531cafabdmr7382898f8f.44.1749455191952; 
 Mon, 09 Jun 2025 00:46:31 -0700 (PDT)
Received: from localhost (111-240-133-122.dynamic-ip.hinet.net.
 [111.240.133.122]) by smtp.gmail.com with UTF8SMTPSA id
 d2e1a72fcca58-7482b0e9c3csm5122521b3a.153.2025.06.09.00.46.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 09 Jun 2025 00:46:31 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH 3/3] tests/tpm2_key_protector_test: Add tests for SHA384 PCR
 bank
Date: Mon,  9 Jun 2025 15:46:20 +0800
Message-ID: <20250609074620.10129-4-glin@suse.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20250609074620.10129-1-glin@suse.com>
References: <20250609074620.10129-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::32d;
 envelope-from=glin@suse.com; helo=mail-wm1-x32d.google.com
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
 Stefan Berger <stefanb@linux.ibm.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

QWRkIGEgZmV3IG1vcmUgdGVzdHMgdG8gc2VhbCBhbmQgdW5zZWFsIHRoZSBrZXkgd2l0aCB0aGUg
U0hBMzg0IFBDUgpiYW5rIGluc3RlYWQgb2YgdGhlIGRlZmF1bHQgU0hBMjU2IFBDUiBiYW5rLgoK
U2lnbmVkLW9mZi1ieTogR2FyeSBMaW4gPGdsaW5Ac3VzZS5jb20+Ci0tLQogdGVzdHMvdHBtMl9r
ZXlfcHJvdGVjdG9yX3Rlc3QuaW4gfCAzNCArKysrKysrKysrKysrKysrKysrKysrKysrKysrKy0t
LQogMSBmaWxlIGNoYW5nZWQsIDMxIGluc2VydGlvbnMoKyksIDMgZGVsZXRpb25zKC0pCgpkaWZm
IC0tZ2l0IGEvdGVzdHMvdHBtMl9rZXlfcHJvdGVjdG9yX3Rlc3QuaW4gYi90ZXN0cy90cG0yX2tl
eV9wcm90ZWN0b3JfdGVzdC5pbgppbmRleCBmYWUyN2Y5ZTQuLjUyNzUzZDE5MSAxMDA2NDQKLS0t
IGEvdGVzdHMvdHBtMl9rZXlfcHJvdGVjdG9yX3Rlc3QuaW4KKysrIGIvdGVzdHMvdHBtMl9rZXlf
cHJvdGVjdG9yX3Rlc3QuaW4KQEAgLTEzNiwxNiArMTM2LDI4IEBAIGRvbmUKICMgRXhwb3J0IHRo
ZSBUQ1RJIHZhcmlhYmxlIGZvciB0cG0yLXRvb2xzCiBleHBvcnQgVFBNMlRPT0xTX1RDVEk9ImRl
dmljZToke3RwbTJkZXZ9IgogCisjIENoZWNrIGlmIHRoZSBzaGEzODQgYmFuayBpcyBhdmFpbGFi
bGUKK2lmIFsgIiQodHBtMl9nZXRjYXAgcGNycyB8IGdyZXAgc2hhMzg0KSIgIT0gIiIgXTsgdGhl
bgorICAgIHdpdGhfc2hhMzg0PXRydWUKK2ZpCisKICMgRXh0ZW5kIFBDUiAwCiB0cG0yX3BjcmV4
dGVuZCAwOnNoYTI1Nj0kKGVjaG8gInRlc3QwIiB8IHNoYTI1NnN1bSB8IGN1dCAtZCAnICcgLWYg
MSkgfHwgZXhpdCA5OQoraWYgWyAiJHt3aXRoX3NoYTM4NH0iID0gInRydWUiIF07IHRoZW4KKyAg
ICB0cG0yX3BjcmV4dGVuZCAwOnNoYTM4ND0kKGVjaG8gInRlc3QwIiB8IHNoYTM4NHN1bSB8IGN1
dCAtZCAnICcgLWYgMSkgfHwgZXhpdCA5OQorZmkKIAogIyBFeHRlbmQgUENSIDEKIHRwbTJfcGNy
ZXh0ZW5kIDE6c2hhMjU2PSQoZWNobyAidGVzdDEiIHwgc2hhMjU2c3VtIHwgY3V0IC1kICcgJyAt
ZiAxKSB8fCBleGl0IDk5CitpZiBbICIke3dpdGhfc2hhMzg0fSIgPSAidHJ1ZSIgXTsgdGhlbgor
ICAgIHRwbTJfcGNyZXh0ZW5kIDE6c2hhMzg0PSQoZWNobyAidGVzdDEiIHwgc2hhMzg0c3VtIHwg
Y3V0IC1kICcgJyAtZiAxKSB8fCBleGl0IDk5CitmaQogCiB0cG0yX3NlYWxfdW5zZWFsKCkgewog
ICAgIHNya19hbGc9IiQxIgogICAgIGhhbmRsZV90eXBlPSIkMiIKICAgICBzcmtfdGVzdD0iJDMi
CisgICAgcGNyX2Jhbms9IiQ0IgogCiAgICAgZ3J1Yl9zcmtfYWxnPSR7c3JrX2FsZ30KIApAQCAt
MTY0LDEzICsxNzYsMTcgQEAgdHBtMl9zZWFsX3Vuc2VhbCgpIHsKIAlleHRyYV9vcHQ9IiR7ZXh0
cmFfb3B0fSAtLXRwbTItYXN5bW1ldHJpYz0ke3Nya19hbGd9IgogICAgIGZpCiAKKyAgICBpZiBb
ICIke3Bjcl9iYW5rfSIgPSAiIiBdOyB0aGVuCisgICAgICAgIHBjcl9iYW5rPSJzaGEyNTYiCisg
ICAgZmkKKwogICAgICMgU2VhbCB0aGUgcGFzc3dvcmQgd2l0aCBncnViLXByb3RlY3QKICAgICBn
cnViLXByb3RlY3QgJHtleHRyYV9vcHR9IFwKIAktLXRwbTItZGV2aWNlPSIke3RwbTJkZXZ9IiBc
CiAJLS1hY3Rpb249YWRkIFwKIAktLXByb3RlY3Rvcj10cG0yIFwKIAktLXRwbTJrZXkgXAotCS0t
dHBtMi1iYW5rPXNoYTI1NiBcCisJLS10cG0yLWJhbms9IiR7cGNyX2Jhbmt9IiBcCiAJLS10cG0y
LXBjcnM9MCwxIFwKIAktLXRwbTIta2V5ZmlsZT0iJHtsdWtza2V5ZmlsZX0iIFwKIAktLXRwbTIt
b3V0ZmlsZT0iJHtzZWFsZWRrZXl9IiB8fCByZXQ9JD8KQEAgLTIyOCw2ICsyNDQsNyBAQCBFT0YK
IHRwbTJfc2VhbF91bnNlYWxfbnYoKSB7CiAgICAgaGFuZGxlX3R5cGU9IiQxIgogICAgIGtleV90
eXBlPSIkMiIKKyAgICBwY3JfYmFuaz0iJDMiCiAKICAgICBleHRyYV9vcHQ9IiIKICAgICBleHRy
YV9ncnViX29wdD0iIgpAQCAtMjM4LDEwICsyNTUsMTQgQEAgdHBtMl9zZWFsX3Vuc2VhbF9udigp
IHsKIAludl9pbmRleD0iMHg4MTAwMDAwMCIKICAgICBmaQogCisgICAgaWYgWyAiJHtwY3JfYmFu
a30iID0gIiIgXTsgdGhlbgorICAgICAgICBwY3JfYmFuaz0ic2hhMjU2IgorICAgIGZpCisKICAg
ICBpZiBbICIka2V5X3R5cGUiID0gInRwbTJrZXkiIF07IHRoZW4KIAlleHRyYV9vcHQ9Ii0tdHBt
MmtleSIKICAgICBlbHNlCi0JZXh0cmFfZ3J1Yl9vcHQ9Ii0tcGNycz0wLDEiCisJZXh0cmFfZ3J1
Yl9vcHQ9Ii0tcGNycz0wLDEgLWIgJHtwY3JfYmFua30iCiAgICAgZmkKIAogICAgIGdydWJfY2Zn
PSR7dHBtMnRlc3RkaXJ9L3Rlc3RjYXNlLmNmZwpAQCAtMjUxLDcgKzI3Miw3IEBAIHRwbTJfc2Vh
bF91bnNlYWxfbnYoKSB7CiAJLS10cG0yLWRldmljZT0iJHt0cG0yZGV2fSIgXAogCS0tYWN0aW9u
PWFkZCBcCiAJLS1wcm90ZWN0b3I9dHBtMiBcCi0JLS10cG0yLWJhbms9c2hhMjU2IFwKKwktLXRw
bTItYmFuaz0iJHtwY3JfYmFua30iIFwKIAktLXRwbTItcGNycz0wLDEgXAogCS0tdHBtMi1rZXlm
aWxlPSIke2x1a3NrZXlmaWxlfSIgXAogCS0tdHBtMi1udmluZGV4PSIke252X2luZGV4fSIgfHwg
cmV0PSQ/CkBAIC0zMDAsNiArMzIxLDkgQEAgc3JrdGVzdHMrPSgiUlNBIHBlcnNpc3RlbnQgbm9f
ZmFsbGJhY2tfc3JrIikKIHNya3Rlc3RzKz0oIkVDQyBwZXJzaXN0ZW50IG5vX2ZhbGxiYWNrX3Ny
ayIpCiBzcmt0ZXN0cys9KCJSU0EgdHJhbnNpZW50IGZhbGxiYWNrX3NyayIpCiBzcmt0ZXN0cys9
KCJFQ0MgdHJhbnNpZW50IGZhbGxiYWNrX3NyayIpCitpZiBbICIke3dpdGhfc2hhMzg0fSIgPSAi
dHJ1ZSIgXTsgdGhlbgorICAgIHNya3Rlc3RzKz0oImRlZmF1bHQgdHJhbnNpZW50IG5vX2ZhbGxi
YWNrX3NyayBzaGEzODQiKQorZmkKIAogZXhpdF9zdGF0dXM9MAogCkBAIC0zMjIsNiArMzQ2LDEw
IEBAIGRlY2xhcmUgLWEgbnZ0ZXN0cz0oKQogbnZ0ZXN0cys9KCJwZXJzaXN0ZW50IHJhdyIpCiBu
dnRlc3RzKz0oIm52aW5kZXggcmF3IikKIG52dGVzdHMrPSgibnZpbmRleCB0cG0ya2V5IikKK2lm
IFsgIiR7d2l0aF9zaGEzODR9IiA9ICJ0cnVlIiBdOyB0aGVuCisgICAgbnZ0ZXN0cys9KCJwZXJz
aXN0ZW50IHJhdyBzaGEzODQiKQorICAgIG52dGVzdHMrPSgibnZpbmRleCB0cG0ya2V5IHNoYTM4
NCIpCitmaQogCiBmb3IgaSBpbiAiJHshbnZ0ZXN0c1tAXX0iOyBkbwogICAgIHRwbTJfc2VhbF91
bnNlYWxfbnYgJHtudnRlc3RzWyRpXX0gfHwgcmV0PSQ/Ci0tIAoyLjQzLjAKCgpfX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcg
bGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlz
dGluZm8vZ3J1Yi1kZXZlbAo=
