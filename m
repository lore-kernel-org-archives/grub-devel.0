Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 6D450CF8565
	for <grub-devel@archiver.kernel.org>; Thu,  3 Oct 2024 08:01:42 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1swGgd-0007Sv-Fs; Thu, 03 Oct 2024 03:55:54 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1swGfu-0007K3-VQ
 for grub-devel@gnu.org; Thu, 03 Oct 2024 03:55:29 -0400
Received: from mail-lf1-x12e.google.com ([2a00:1450:4864:20::12e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1swGfD-0005Sd-LG
 for grub-devel@gnu.org; Thu, 03 Oct 2024 03:54:50 -0400
Received: by mail-lf1-x12e.google.com with SMTP id
 2adb3069b0e04-539973829e7so617736e87.0
 for <grub-devel@gnu.org>; Thu, 03 Oct 2024 00:53:27 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1727941996; x=1728546796; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:from:to:cc:subject:date:message-id:reply-to;
 bh=TUB3QAyqdOdqsL0pg2JQo1G+WqqUaQzcsddO1kxEuog=;
 b=PIs21vQA6Iv3a0NZB2TUroxCmRX7laq18PwIHfyJl3BTT23WsyFK/xC2l6ncad6WkK
 mbA/AeH5humYjjWpbyr1KNyvj1b6CQOR+7U/eX/zWzGmg19DMH/jRk5A4uC/rYojsvty
 q9ucCD7+WGYJulgQpjAnXni9z7/CRMlfduqoJzXm4d/krHnKZNFlqsrL5mOjUmFpS8KA
 8ZWc/VNzDgEJGuSM/9s+sBW9HmqJXkgFZFwIc93zHSESq5PMn/pJzPFuaqViC7sVA1b3
 BHVOAqyFF00N7ZwOdYtekKJzYqfszBKZ+eoJNzULMW/1+fzmRohQc99lnu908+WJ5xCz
 skfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1727941996; x=1728546796;
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=TUB3QAyqdOdqsL0pg2JQo1G+WqqUaQzcsddO1kxEuog=;
 b=dcArXx+TAjb2/dBh84n+dbIvT5oAzRTG83HZtsdbJK/cPWeFw6IkVE3LN/bBfS6HAU
 jKbRAvO7Vj/5ntkyFRwFCyJ30l4mbvpWrH1R9sEIfXJ+Dgs1ls7pqevTmod3B+3ZMlsO
 ccNqocJ2iumUf5TdRpal+f+MRzqIpNm01IaqY5EVO1P6b3A1iiTj275Ote+BzfNH5nr8
 hJWt0igni6W/XVQk66q6Qjwp76dsVSmpHQQ02ZSyMXvvPi6dd8Zvx5U0Q0/UQJMCoTWh
 ufF3RO9NKf9a5VoTBBVQrMr1Cjn+zGT9DAJY5R1vt2Ti0ZBs4HethxBCEMeJcGmIps4O
 FJ1Q==
X-Gm-Message-State: AOJu0Yzdu17yas6vL3P7jvONq8sYyjjOT3caIaoFYmxrMQG7aG6i/UU7
 iwJCB+jJr3UxCBhBjVYvnAtgGebnlXmfxIHnbZqDEfT2Qcsa+rI0/JyI5Lt/O1nKydkaupeOAYR
 d
X-Google-Smtp-Source: AGHT+IF+ifbZjA/tzpwBOmV1Fg14ZohbFc8lDfNsGtbCl4RSk7FJk2Le0kBQl99HGO+7fSgadDIgMg==
X-Received: by 2002:a2e:be9e:0:b0:2f9:d0d1:6169 with SMTP id
 38308e7fff4ca-2fae107aa47mr38325281fa.31.1727940197837; 
 Thu, 03 Oct 2024 00:23:17 -0700 (PDT)
Received: from localhost
 (2001-b011-300c-9157-7e57-58ff-fec7-948b.dynamic-ip6.hinet.net.
 [2001:b011:300c:9157:7e57:58ff:fec7:948b])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-71dd9d7e2acsm675835b3a.46.2024.10.03.00.23.17
 for <grub-devel@gnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Oct 2024 00:23:17 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH] efinet: Skip virtual VLAN devices during card enumeration
Date: Thu,  3 Oct 2024 15:23:15 +0800
Message-ID: <20241003072315.21955-1-mchang@suse.com>
X-Mailer: git-send-email 2.46.1
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::12e;
 envelope-from=mchang@suse.com; helo=mail-lf1-x12e.google.com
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
Cc: Michael Chang <mchang@suse.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

U2ltaWxhciB0byB0aGUgZml4IGluIGNvbW1pdCAiYzUyYWU0MDU3IGVmaW5ldDogc2tpcCB2aXJ0
dWFsIElQdjQgYW5kCklQdjYgZGV2aWNlcyBkdXJpbmcgY2FyZCBlbnVtZXJhdGlvbiIsIHRoZSBV
RUZJIFBYRSBkcml2ZXIgY3JlYXRlcwphZGRpdGlvbmFsIFZMQU4gY2hpbGQgZGV2aWNlcyB3aGVu
IGEgVkxBTiBJRCBpcyBjb25maWd1cmVkIG9uIGEgbmV0d29yawppbnRlcmZhY2UgYXNzb2NpYXRl
ZCB3aXRoIGEgcGh5c2ljYWwgTklDLiBUaGVzZSB2aXJ0dWFsIFZMQU4gZGV2aWNlcwptdXN0IGJl
IHNraXBwZWQgZHVyaW5nIGNhcmQgZW51bWVyYXRpb24gdG8gZW5zdXJlIHRoYXQgdGhlIHN1YnNl
cXVlbnQKU05QIGV4Y2x1c2l2ZSBvcGVuIG9wZXJhdGlvbiB0YXJnZXRzIHRoZSBjb3JyZWN0IHBo
eXNpY2FsIGNhcmQKaW5zdGFuY2VzLCBvdGhlcndpc2UgcGFja2V0IHRyYW5zZmVyIHdvdWxkIGZh
aWwuCgpFeGFtcGxlIGRldmljZSBwYXRoIHdpdGggVkxBTiBub2RlczoKCi9NQUMoMTIzNDU2Nzg5
QUJDLDB4MSkvVmxhbigyMCkvSVB2NCgwLjAuMC4wLDB4MCxESENQLDAuMC4wLjAsMC4wLjAuMCww
LjAuMC4wKQoKU2lnbmVkLU9mZi1ieTogTWljaGFlbCBDaGFuZyA8bWNoYW5nQHN1c2UuY29tPgot
LS0KIGdydWItY29yZS9uZXQvZHJpdmVycy9lZmkvZWZpbmV0LmMgfCAxMiArKysrKysrKysrKy0K
IDEgZmlsZSBjaGFuZ2VkLCAxMSBpbnNlcnRpb25zKCspLCAxIGRlbGV0aW9uKC0pCgpkaWZmIC0t
Z2l0IGEvZ3J1Yi1jb3JlL25ldC9kcml2ZXJzL2VmaS9lZmluZXQuYyBiL2dydWItY29yZS9uZXQv
ZHJpdmVycy9lZmkvZWZpbmV0LmMKaW5kZXggM2VhMjVjZjk4Li41OGZlMzgxYWIgMTAwNjQ0Ci0t
LSBhL2dydWItY29yZS9uZXQvZHJpdmVycy9lZmkvZWZpbmV0LmMKKysrIGIvZ3J1Yi1jb3JlL25l
dC9kcml2ZXJzL2VmaS9lZmluZXQuYwpAQCAtMjc2LDcgKzI3Niw4IEBAIGdydWJfZWZpbmV0X2Zp
bmRjYXJkcyAodm9pZCkKIAkgICAgICB8fCBHUlVCX0VGSV9ERVZJQ0VfUEFUSF9TVUJUWVBFIChj
aGlsZCkgPT0gR1JVQl9FRklfSVBWNl9ERVZJQ0VfUEFUSF9TVUJUWVBFKQogCSAgJiYgcGFyZW50
CiAJICAmJiBHUlVCX0VGSV9ERVZJQ0VfUEFUSF9UWVBFIChwYXJlbnQpID09IEdSVUJfRUZJX01F
U1NBR0lOR19ERVZJQ0VfUEFUSF9UWVBFCi0JICAmJiBHUlVCX0VGSV9ERVZJQ0VfUEFUSF9TVUJU
WVBFIChwYXJlbnQpID09IEdSVUJfRUZJX01BQ19BRERSRVNTX0RFVklDRV9QQVRIX1NVQlRZUEUp
CisJICAmJiAoR1JVQl9FRklfREVWSUNFX1BBVEhfU1VCVFlQRSAocGFyZW50KSA9PSBHUlVCX0VG
SV9NQUNfQUREUkVTU19ERVZJQ0VfUEFUSF9TVUJUWVBFCisJICAgICAgfHwgR1JVQl9FRklfREVW
SUNFX1BBVEhfU1VCVFlQRSAocGFyZW50KSA9PSBHUlVCX0VGSV9WTEFOX0RFVklDRV9QQVRIX1NV
QlRZUEUpKQogCWNvbnRpbnVlOwogCiAgICAgICBuZXQgPSBncnViX2VmaV9vcGVuX3Byb3RvY29s
ICgqaGFuZGxlLCAmbmV0X2lvX2d1aWQsCkBAIC0zODksNiArMzkwLDE1IEBAIGdydWJfZWZpX25l
dF9jb25maWdfcmVhbCAoZ3J1Yl9lZmlfaGFuZGxlX3QgaG5kLCBjaGFyICoqZGV2aWNlLAogCWR1
cF9sZHAtPnR5cGUgPSBHUlVCX0VGSV9FTkRfREVWSUNFX1BBVEhfVFlQRTsKIAlkdXBfbGRwLT5z
dWJ0eXBlID0gR1JVQl9FRklfRU5EX0VOVElSRV9ERVZJQ0VfUEFUSF9TVUJUWVBFOwogCWR1cF9s
ZHAtPmxlbmd0aCA9IHNpemVvZiAoKmR1cF9sZHApOworCisJZHVwX2xkcCA9IGdydWJfZWZpX2Zp
bmRfbGFzdF9kZXZpY2VfcGF0aCAoZHVwX2RwKTsKKwlpZiAoR1JVQl9FRklfREVWSUNFX1BBVEhf
U1VCVFlQRSAoZHVwX2xkcCkgPT0gR1JVQl9FRklfVkxBTl9ERVZJQ0VfUEFUSF9TVUJUWVBFKQor
CSAgeworCSAgICBkdXBfbGRwLT50eXBlID0gR1JVQl9FRklfRU5EX0RFVklDRV9QQVRIX1RZUEU7
CisJICAgIGR1cF9sZHAtPnN1YnR5cGUgPSBHUlVCX0VGSV9FTkRfRU5USVJFX0RFVklDRV9QQVRI
X1NVQlRZUEU7CisJICAgIGR1cF9sZHAtPmxlbmd0aCA9IHNpemVvZiAoKmR1cF9sZHApOworCSAg
fQorCiAJbWF0Y2ggPSBncnViX2VmaV9jb21wYXJlX2RldmljZV9wYXRocyAoZHVwX2RwLCBjZHAp
ID09IDA7CiAJZ3J1Yl9mcmVlIChkdXBfZHApOwogCWlmICghbWF0Y2gpCi0tIAoyLjQ2LjEKCgpf
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVs
IG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21h
aWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
