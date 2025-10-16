Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 014DBCCD183
	for <grub-devel@archiver.kernel.org>; Thu, 16 Oct 2025 06:52:56 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v9Hqb-0006FB-6D; Thu, 16 Oct 2025 02:52:25 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1v9HqQ-0006Dd-Si
 for grub-devel@gnu.org; Thu, 16 Oct 2025 02:52:16 -0400
Received: from mail-wr1-x42b.google.com ([2a00:1450:4864:20::42b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1v9HqJ-0007Ch-VO
 for grub-devel@gnu.org; Thu, 16 Oct 2025 02:52:13 -0400
Received: by mail-wr1-x42b.google.com with SMTP id
 ffacd0b85a97d-42568669606so256505f8f.2
 for <grub-devel@gnu.org>; Wed, 15 Oct 2025 23:52:07 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1760597524; x=1761202324; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=xU84LnuI7KOzOgqv1deDtb1rQ+/B/qr92EH8UTt6eOk=;
 b=Z+IJG5WJ9hI3I8sg9KR15HDuA3cojHxGmD3BkJJG3prJ7uIhsECLnDeG6US8Xce147
 W3qYhI8Y44KkeujHLcAD+FCjuDvorZP4xQzVjTFQMN23Sja02aoUL925ssZkPnP4QXf+
 BE8CFv7OQZul1VFOM5AA+58LpvaRZKeHQQ9aqDzDMR9m2BqvgWl+8znycp+SSh8jkum3
 4eFI+XGyZ7spyDNlrUW0WMRzyGjAO06eVPns3HGtBWWhu5+Tq6yJ5d7wv0J+ziKfvpcc
 eiT3vupUDVRFlvMqVSHOoe0bGsgCQ/3+MAAFTOABekFVXZK1mfcKMlG657wXUJt53lUB
 1ZKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1760597524; x=1761202324;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=xU84LnuI7KOzOgqv1deDtb1rQ+/B/qr92EH8UTt6eOk=;
 b=waeiOUYjEd3IzoZGQnZ9fR9jp04SFTPggLrfFAv8B575H3LI4UwaKUQzR6SchDe0kY
 Q6VJL5fKvMxD4J86KXFPJ45nQlwB8iihKQBk1vcvhN4EXeqG/5Ph3qr3uOT2aMYdQi1y
 X+BR95G/zyVv5GiXlgEHPjJSq906Nzfvfj81o72KvuoehgZuwjuilhTsdu+IRpwmFYHz
 C6wFJAuz9lGSAE1qKD303qo0VqiX9tcYAAyOVxGDZjby7z6ZmnPZgD4byBA4e9BXR8LW
 trbzWzlwb58DCDyRm1GIGbAT5rseJ4XOqWMR1YBlCNgXHHpAe0L1rk3roOlIbRMMTgJs
 jaRw==
X-Gm-Message-State: AOJu0YzbQUr+7cKrYowGWSJJZ/t9DEcGFaqTAXuMI1B39dVNbDqOeDhi
 uH4zQ0wBL8iiSLYw2pc5VIPzOSuCFrqrtIa3Fi1z+CZBaV0Bp32rE10wSHzJFNnV+829jms59l4
 qhMDm
X-Gm-Gg: ASbGnctanUfRiyaIIGZ6d/uZroJhzhf1pEgmiRuO/2k0Aa4NflOFoz5kz433UESMNrM
 7n4J9uWVXzn4ake1bLKN0I3TPcKgFF3fj2GJBmPAl05u8kAsh1+CDUv0zUhRGbToJze9j5anBdG
 3NcLJ3l2I5rwDHIrQox3bqA/ZFbDDessSOV7Lhf1dkeYXFyWujbwuiOz84osS7k5TbyvCotXqXy
 bCqt4AwTuOdNe19C77j0EaiwuMQ8r1MVVxK2iZoVoLRfHvjTxqwdTfUqQUUSoZKZux8JV1SKTKi
 IZzKBPT4KTIDTiGexBqwCXr6CdTVQ9O47LKxrDHUWH5UY9PzoOXu0W0cqnWoR9HY3dKhEcNflXM
 Jo08OSSoUjB7pmlJ22ShmLAohm2wem5t6b2aHnoueCPKdvddaslONOfvyr3MQIVLJ2PZvyJB24P
 SMhvX5vxm3fPOFioyPeGW2qoQdnp6wZcIF4NU4qe6F0c/I5GCIq7JhQkHeIyYb0r+Pi7acJOK4M
 pzwhZ4=
X-Google-Smtp-Source: AGHT+IEpKRBQs6XNaNxn+2IHH/spNNt4drU6osG9tmd3Ja0Ngj1TwpQl2OGRGWY1yQpza9K440L7Xw==
X-Received: by 2002:a05:6000:40c7:b0:411:3c14:3aac with SMTP id
 ffacd0b85a97d-42666ac43a0mr16811419f8f.7.1760597524097; 
 Wed, 15 Oct 2025 23:52:04 -0700 (PDT)
Received: from localhost
 (2001-b011-300c-7147-7e57-58ff-fec7-948b.dynamic-ip6.hinet.net.
 [2001:b011:300c:7147:7e57:58ff:fec7:948b])
 by smtp.gmail.com with UTF8SMTPSA id
 d9443c01a7336-29099a7d458sm18163445ad.75.2025.10.15.23.52.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 15 Oct 2025 23:52:03 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v5 01/12] misc: add z length modifier support
Date: Thu, 16 Oct 2025 14:51:46 +0800
Message-ID: <20251016065157.370313-2-mchang@suse.com>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20251016065157.370313-1-mchang@suse.com>
References: <20251016065157.370313-1-mchang@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::42b;
 envelope-from=mchang@suse.com; helo=mail-wr1-x42b.google.com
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

QWRkIHN1cHBvcnQgZm9yIHRoZSAneicgbGVuZ3RoIG1vZGlmaWVyIGluIHRoZSBwcmludGYgY29k
ZS4gVGhpcyBhbGxvd3MKcHJpbnRpbmcgb2Ygc2l6ZV90IGFuZCBzc2l6ZV90IHZhbHVlcyB1c2lu
ZyAlenUsICV6ZCBhbmQgcmVsYXRlZApmb3JtYXRzLiBUaGUgcGFyc2VyIG1hcHMgJ3onIHRvIHRo
ZSBjb3JyZWN0IGludGVnZXIgd2lkdGggYmFzZWQgb24Kc2l6ZW9mIChzaXplX3QpLgoKU2lnbmVk
LW9mZi1ieTogTWljaGFlbCBDaGFuZyA8bWNoYW5nQHN1c2UuY29tPgpSZXZpZXdlZC1ieTogTmVh
bCBHb21wYSA8bmdvbXBhMTNAZ21haWwuY29tPgpSZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVyIDxk
YW5pZWwua2lwZXJAb3JhY2xlLmNvbT4KLS0tCiBncnViLWNvcmUva2Vybi9taXNjLmMgfCAyMCAr
KysrKysrKysrKysrKysrKysrKwogMSBmaWxlIGNoYW5nZWQsIDIwIGluc2VydGlvbnMoKykKCmRp
ZmYgLS1naXQgYS9ncnViLWNvcmUva2Vybi9taXNjLmMgYi9ncnViLWNvcmUva2Vybi9taXNjLmMK
aW5kZXggMmI3OTIyMzkzLi5mZjYxNGFkZDUgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9rZXJuL21p
c2MuYworKysgYi9ncnViLWNvcmUva2Vybi9taXNjLmMKQEAgLTI2LDYgKzI2LDcgQEAKICNpbmNs
dWRlIDxncnViL2kxOG4uaD4KICNpbmNsdWRlIDxncnViL3R5cGVzLmg+CiAjaW5jbHVkZSA8Z3J1
Yi9jaGFyc2V0Lmg+CisjaW5jbHVkZSA8c3RkZGVmLmg+CiAKIHVuaW9uIHByaW50Zl9hcmcKIHsK
QEAgLTczOSw2ICs3NDAsOSBAQCBwYXJzZV9wcmludGZfYXJnX2ZtdCAoY29uc3QgY2hhciAqZm10
MCwgc3RydWN0IHByaW50Zl9hcmdzICphcmdzLAogICBDT01QSUxFX1RJTUVfQVNTRVJUIChzaXpl
b2YgKGxvbmcpIDw9IHNpemVvZiAobG9uZyBsb25nKSk7CiAgIENPTVBJTEVfVElNRV9BU1NFUlQg
KHNpemVvZiAobG9uZyBsb25nKSA9PSBzaXplb2YgKHZvaWQgKikKIAkJICAgICAgIHx8IHNpemVv
ZiAoaW50KSA9PSBzaXplb2YgKHZvaWQgKikpOworICBDT01QSUxFX1RJTUVfQVNTRVJUIChzaXpl
b2YgKHNpemVfdCkgPT0gc2l6ZW9mICh1bnNpZ25lZCkKKwkJICAgICAgIHx8IHNpemVvZiAoc2l6
ZV90KSA9PSBzaXplb2YgKHVuc2lnbmVkIGxvbmcpCisJCSAgICAgICB8fCBzaXplb2YgKHNpemVf
dCkgPT0gc2l6ZW9mICh1bnNpZ25lZCBsb25nIGxvbmcpKTsKIAogICBmbXQgPSBmbXQwOwogICB3
aGlsZSAoKGMgPSAqZm10KyspICE9IDApCkBAIC03NzMsMTEgKzc3NywxNyBAQCBwYXJzZV9wcmlu
dGZfYXJnX2ZtdCAoY29uc3QgY2hhciAqZm10MCwgc3RydWN0IHByaW50Zl9hcmdzICphcmdzLAog
CWZtdCsrOwogCiAgICAgICBjID0gKmZtdCsrOworICAgICAgaWYgKGMgPT0gJ3onKQorCXsKKwkg
IGMgPSAqZm10Kys7CisJICBnb3RvIGRvX2NvdW50OworCX0KICAgICAgIGlmIChjID09ICdsJykK
IAljID0gKmZtdCsrOwogICAgICAgaWYgKGMgPT0gJ2wnKQogCWMgPSAqZm10Kys7CiAKKyBkb19j
b3VudDoKICAgICAgIHN3aXRjaCAoYykKIAl7CiAJY2FzZSAncCc6CkBAIC04NzQsNiArODg0LDE0
IEBAIHBhcnNlX3ByaW50Zl9hcmdfZm10IChjb25zdCBjaGFyICpmbXQwLCBzdHJ1Y3QgcHJpbnRm
X2FyZ3MgKmFyZ3MsCiAJICBjb250aW51ZTsKIAl9CiAKKyAgICAgIGlmIChjID09ICd6JykKKwl7
CisJICBjID0gKmZtdCsrOworCSAgaWYgKHNpemVvZiAoc2l6ZV90KSA9PSBzaXplb2YgKHVuc2ln
bmVkIGxvbmcpKQorCSAgICBsb25nZm10ID0gMTsKKwkgIGVsc2UgaWYgKHNpemVvZiAoc2l6ZV90
KSA9PSBzaXplb2YgKHVuc2lnbmVkIGxvbmcgbG9uZykpCisJICAgIGxvbmdmbXQgPSAyOworCX0K
ICAgICAgIGlmIChjID09ICdsJykKIAl7CiAJICBjID0gKmZtdCsrOwpAQCAtMTA1MCw2ICsxMDY4
LDggQEAgZ3J1Yl92c25wcmludGZfcmVhbCAoY2hhciAqc3RyLCBncnViX3NpemVfdCBtYXhfbGVu
LCBjb25zdCBjaGFyICpmbXQwLAogCX0KIAogICAgICAgYyA9ICpmbXQrKzsKKyAgICAgIGlmIChj
ID09ICd6JykKKwljID0gKmZtdCsrOwogICAgICAgaWYgKGMgPT0gJ2wnKQogCWMgPSAqZm10Kys7
CiAgICAgICBpZiAoYyA9PSAnbCcpCi0tIAoyLjUxLjAKCgpfX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRl
dmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1k
ZXZlbAo=
