Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 77AE7C35274
	for <grub-devel@archiver.kernel.org>; Thu, 21 Dec 2023 07:18:09 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rGDJT-0001it-Fa; Thu, 21 Dec 2023 02:17:47 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <xxc3ncoredxx@gmail.com>)
 id 1rGDJR-0001hm-TM
 for grub-devel@gnu.org; Thu, 21 Dec 2023 02:17:45 -0500
Received: from mail-wm1-x32b.google.com ([2a00:1450:4864:20::32b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <xxc3ncoredxx@gmail.com>)
 id 1rGDJQ-0000On-CD
 for grub-devel@gnu.org; Thu, 21 Dec 2023 02:17:45 -0500
Received: by mail-wm1-x32b.google.com with SMTP id
 5b1f17b1804b1-40d13e4f7abso3469215e9.2
 for <grub-devel@gnu.org>; Wed, 20 Dec 2023 23:17:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1703143062; x=1703747862; darn=gnu.org;
 h=content-disposition:mime-version:mail-followup-to:message-id
 :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to;
 bh=a5QD408WY1GZnl2LaI4x45TKuEfDoVjZbP2DU6KQjL4=;
 b=ZHEX9u1v9j/FZy3vJcVkNMhxajEWi+tb84BEh/+vCcfqcVOSLHST7a6vgvzMaILrvB
 BYDLKMznDYJ9x9u8S8DSLWnjGEyMjNkVE3M43dJuhUiZ8Y7TlVMv49qpsId+cMPsMgpf
 9CY8SJqVKmvSq16A5JHYyudVVssJblfw53JaiBm7znXbnm+ilN1c9m8b3CbgUFf8vdM6
 LBwJQnsCqsJ+987cUyEl4j2tJFH+APMz0cjwsuC1/78f6SkhpONyrnuC/+KvlN8lA/xi
 nayEhwoN/A8Tt50FujBwWyTe5t6oVg1d7wukLBe1u6dOtN7gKZDjOrVRr5ewCl1+VwV3
 AixA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1703143062; x=1703747862;
 h=content-disposition:mime-version:mail-followup-to:message-id
 :subject:cc:to:from:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=a5QD408WY1GZnl2LaI4x45TKuEfDoVjZbP2DU6KQjL4=;
 b=d+lEkZxRRayZLJzc7Kq9D0zIG/l8PNRbUTzxxg10xcX2Rl4SpesF5UfmL43goJfUiV
 8bMaKsA5NZ/lxnFAbYuQNocsresBYAL0SKrLMRDpPCzcQtYp9V0JDsTqPIdXBfCyMD8T
 pkqLT36adz/l6SzkCI/D7yxHrkfc+QfTDUORFOpvu+SWqZTrqbIkz/7uAI7x/6F5UIed
 oQJaHdNSVeEO9apiPN/XN6yUUNRtyM3b6cUyWSvJ+w8Yqt2TPA5tv5wWs7HX1U4YpXND
 NB47uZ1gOwKImSTpgYEdBCVHZVtTxodumBq/wJQN2DUORgE3Pv/jrritrWRcZWk2yBjq
 laVA==
X-Gm-Message-State: AOJu0YwZRy4Jr3tEJ9IUm5T4/ik5aDuHDFFyT3v6o+boRX9p6eELSS+M
 KLHoub5SxyPMMUbWPFAxPzT42P3lajc=
X-Google-Smtp-Source: AGHT+IE0XuOObb2ET2hdyU4VstZxobDzF4KPKyDaxU/1mzpyPwEldmnWVYy/katEghXLnI+IBkfqeA==
X-Received: by 2002:a05:600c:3508:b0:40d:3ad5:7616 with SMTP id
 h8-20020a05600c350800b0040d3ad57616mr567134wmq.114.1703143061662; 
 Wed, 20 Dec 2023 23:17:41 -0800 (PST)
Received: from dj3ntoo (70.sub-97-147-62.myvzw.com. [97.147.62.70])
 by smtp.gmail.com with ESMTPSA id
 fm13-20020a05600c0c0d00b0040b37f107c4sm2203312wmb.16.2023.12.20.23.17.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 20 Dec 2023 23:17:41 -0800 (PST)
Date: Thu, 21 Dec 2023 01:17:35 -0600
From: Oskari Pirhonen <xxc3ncoredxx@gmail.com>
To: grub-devel@gnu.org
Cc: dkiper@net-space.pl, osteffen@redhat.com, mate.kukri@canonical.com
Subject: [PATCH] build: Include grub-core/extra_deps.lst in dist
Message-ID: <ZYPmj-z84DpRk7OQ@dj3ntoo>
Mail-Followup-To: grub-devel@gnu.org, dkiper@net-space.pl,
 osteffen@redhat.com, mate.kukri@canonical.com
MIME-Version: 1.0
Content-Disposition: inline
Received-SPF: pass client-ip=2a00:1450:4864:20::32b;
 envelope-from=xxc3ncoredxx@gmail.com; helo=mail-wm1-x32b.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

Rml4ZXMgYnVpbGQgZmFpbHVyZSBkdWUgdG8gdGhlIGV4dHJhX2RlcHMubHN0IGZpbGUgbm90IGV4
aXN0aW5nIGluIHRoZQp0YXJiYWxsLiBGb3VuZCB3aGlsZSB0cnlpbmcgdG8gcGFja2FnZSBHUlVC
IDIuMTIgZm9yIEdlbnRvby4KCm1ha2VbM106ICoqKiBObyBydWxlIHRvIG1ha2UgdGFyZ2V0ICcv
dmFyL3RtcC9wb3J0YWdlL3N5cy1ib290L2dydWItMi4xMi93b3JrL2dydWItMi4xMi9ncnViLWNv
cmUvZXh0cmFfZGVwcy5sc3QnLCBuZWVkZWQgYnkgJ3N5bWluZm8ubHN0Jy4gIFN0b3AuCgpGaXhl
czogODlmYmUwY2FjIChncnViLWNvcmUvTWFrZWZpbGUuYW06IE1ha2UgcGF0aCB0byBleHRyYV9k
ZXBzLmxzdCByZWxhdGl2ZSB0byAkKHRvcF9zcmNkaXIpL2dydWItY29yZSkKRml4ZXM6IDE1NGRj
YjFhZSAoYnVpbGQ6IEFsbG93IGV4cGxpY2l0IG1vZHVsZSBkZXBlbmRlbmNpZXMpCgpTaWduZWQt
b2ZmLWJ5OiBPc2thcmkgUGlyaG9uZW4gPHh4YzNuY29yZWR4eEBnbWFpbC5jb20+Ci0tLQogY29u
Zi9NYWtlZmlsZS5leHRyYS1kaXN0IHwgMSArCiAxIGZpbGUgY2hhbmdlZCwgMSBpbnNlcnRpb24o
KykKCmRpZmYgLS1naXQgYS9jb25mL01ha2VmaWxlLmV4dHJhLWRpc3QgYi9jb25mL01ha2VmaWxl
LmV4dHJhLWRpc3QKaW5kZXggNWU3MTI2Zjk4Li4wYmVmMmM3NTIgMTAwNjQ0Ci0tLSBhL2NvbmYv
TWFrZWZpbGUuZXh0cmEtZGlzdAorKysgYi9jb25mL01ha2VmaWxlLmV4dHJhLWRpc3QKQEAgLTI3
LDYgKzI3LDcgQEAgRVhUUkFfRElTVCArPSBncnViLWNvcmUvZ2Vuc3ltaW5mby5zaC5pbgogRVhU
UkFfRElTVCArPSBncnViLWNvcmUvZ2Vuc3ltbGlzdC5zaAogRVhUUkFfRElTVCArPSBncnViLWNv
cmUvZ2VuZW11aW5pdC5zaAogRVhUUkFfRElTVCArPSBncnViLWNvcmUvZ2VuZW11aW5pdGhlYWRl
ci5zaAorRVhUUkFfRElTVCArPSBncnViLWNvcmUvZXh0cmFfZGVwcy5sc3QKIAogRVhUUkFfRElT
VCArPSBncnViLWNvcmUvbGliL2dudWxpYi1wYXRjaGVzL2ZpeC13aWR0aC5wYXRjaAogCi0tIAoy
LjQxLjAKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpH
cnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5n
bnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
