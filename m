Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C72CEC4345F
	for <grub-devel@archiver.kernel.org>; Fri, 12 Apr 2024 08:41:11 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rvCSf-0006Lo-L6; Fri, 12 Apr 2024 04:40:41 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1rvCSe-0006HM-75
 for grub-devel@gnu.org; Fri, 12 Apr 2024 04:40:40 -0400
Received: from mail-lf1-x129.google.com ([2a00:1450:4864:20::129])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1rvCSL-0002jL-Hf
 for grub-devel@gnu.org; Fri, 12 Apr 2024 04:40:39 -0400
Received: by mail-lf1-x129.google.com with SMTP id
 2adb3069b0e04-516d0c004b1so932284e87.2
 for <grub-devel@gnu.org>; Fri, 12 Apr 2024 01:40:18 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1712911217; x=1713516017; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=DjYBXnVffwX6JNTdL/IS/gAtfJ0yGeM/m1ioHe4Y6Wk=;
 b=X5LkleLK5ec3zrIKHpxFvEZJexddEIw+yNHVgLVF23vTfGCzkb+gz/JHO6X9zIIqMN
 M1tZaiGmZJVDkIS6sCqx27gPZA36aORH/u5MDtRslUIxm3w/CoQDSei1tPYLK4u70j/K
 jRPBc/CTY3aiTX1nW9zyjwnV4JjAVdrY3ypiQq0d786XT8+nMu01KNREbagvo/Q5BGne
 29HAjpxCpqSwn79Uw7gJBuaRfx/yXBpnvFAVVvnsX9HJX9V+Cf09yYiE+IaS6+6i2pzt
 K40un4adDana1FKF3E7vTfH8y24LJ5Xr/rPpPjiNQ/EjUgxZ5hctMEhpPxu5cGAxvlWr
 sizQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1712911217; x=1713516017;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=DjYBXnVffwX6JNTdL/IS/gAtfJ0yGeM/m1ioHe4Y6Wk=;
 b=qk18ZdRe/AeN3Y3V7yH4hf0T2XG6Df1lD96p5e8hEOxt8fdBfYhqLnsqfdjtKFjBpu
 2p0FtbRaWxNcJdyCl6BeyO1Sh7fve+Pm+oSfLhNktEy3hH9B7WC46mNbPWORZZwtUpQI
 EV5bpugZGGm3Uy+RGoGwzWky9qQOj1Q+nJSOQzZfn4oCcWd1awVuuQyw5ADxgtv3Rlzh
 e86yqolxRWN+dHmfT71ppO6jv8z+VXnKf+5btvyPdBo5WZGY6LAY3kCYO5+UThfNPD9I
 TjwOloqaFfNjFOcJ97Y5MCi29Ju/2Cx2Fk8KectX63LURUfVzGzW5OFCd6+su2l08BYK
 rBHw==
X-Gm-Message-State: AOJu0Ywc/Wgzq2ct5LJh27Fo36YhMfa5mdpVjVqkeNWz64N3ryEDE/84
 uuUfouuJDMYkhsc07B2SnH1l2Rie7vmLJOWGiGO4ljOTuiCOr8mJB8yumDtgaqT7PlUfMggGeLq
 g
X-Google-Smtp-Source: AGHT+IGlYSuNs7SBifwBDz9lNoqO7OCdH23gde0sdekmlKTvyapfKWgcN67sRNg9Ve27VkSx3hkaDA==
X-Received: by 2002:a2e:8055:0:b0:2d8:60b9:1d74 with SMTP id
 p21-20020a2e8055000000b002d860b91d74mr1591656ljg.18.1712911217360; 
 Fri, 12 Apr 2024 01:40:17 -0700 (PDT)
Received: from localhost (111-240-138-204.dynamic-ip.hinet.net.
 [111.240.138.204]) by smtp.gmail.com with ESMTPSA id
 a9-20020a170902ee8900b001e2194ab34bsm2461653pld.245.2024.04.12.01.40.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 12 Apr 2024 01:40:16 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v11 05/20] libtasn1: fix the potential buffer overrun
Date: Fri, 12 Apr 2024 16:39:45 +0800
Message-Id: <20240412084000.4864-6-glin@suse.com>
X-Mailer: git-send-email 2.35.3
In-Reply-To: <20240412084000.4864-1-glin@suse.com>
References: <20240412084000.4864-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: permerror client-ip=2a00:1450:4864:20::129;
 envelope-from=glin@suse.com; helo=mail-lf1-x129.google.com
X-Spam_score_int: -16
X-Spam_score: -1.7
X-Spam_bar: -
X-Spam_report: (-1.7 / 5.0 requ) BAYES_00=-1.9, DKIM_INVALID=0.1,
 DKIM_SIGNED=0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
Cc: Gary Lin <glin@suse.com>, Hernan Gatta <hegatta@linux.microsoft.com>,
 Daniel Axtens <dja@axtens.net>, Daniel Kiper <daniel.kiper@oracle.com>,
 shkhisti@microsoft.com, jaskaran.khurana@microsoft.com,
 christopher.co@microsoft.com, daniel.mihai@microsoft.com, jaredz@redhat.com,
 development@efficientek.com, jejb@linux.ibm.com, mchang@suse.com,
 patrick.colp@oracle.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

SW4gX2FzbjFfdGFnX2RlcigpLCB0aGUgZmlyc3Qgd2hpbGUgbG9vcCBmb3IgdGhlIGxvbmcgZm9y
bSBtYXkgZW5kIHVwCndpdGggYSAnaycgdmFsdWUgd2l0aCAnQVNOMV9NQVhfVEFHX1NJWkUnIGFu
ZCBjYXVzZSB0aGUgYnVmZmVyIG92ZXJydW4KaW4gdGhlIHNlY29uZCB3aGlsZSBsb29wLiBUaGlz
IGNvbW1pdCB0d2Vha3MgdGhlIGNvbmRpdGlvbmFsIGNoZWNrIHRvCmF2b2lkIHByb2R1Y2luZyBh
IHRvbyBsYXJnZSAnaycuCgpUaGlzIGlzIGEgcXVpY2sgZml4IGFuZCBtYXkgZGlmZmVyIGZyb20g
dGhlIG9mZmljaWFsIHVwc3RyZWFtIGZpeC4KCmxpYnRhc24xIGlzc3VlOiBodHRwczovL2dpdGxh
Yi5jb20vZ251dGxzL2xpYnRhc24xLy0vaXNzdWVzLzQ5CgpTaWduZWQtb2ZmLWJ5OiBHYXJ5IExp
biA8Z2xpbkBzdXNlLmNvbT4KLS0tCiBncnViLWNvcmUvbGliL2xpYnRhc24xL2xpYi9jb2Rpbmcu
YyB8IDIgKy0KIDEgZmlsZSBjaGFuZ2VkLCAxIGluc2VydGlvbigrKSwgMSBkZWxldGlvbigtKQoK
ZGlmZiAtLWdpdCBhL2dydWItY29yZS9saWIvbGlidGFzbjEvbGliL2NvZGluZy5jIGIvZ3J1Yi1j
b3JlL2xpYi9saWJ0YXNuMS9saWIvY29kaW5nLmMKaW5kZXggNWQwM2JjYTlkLi4wNDU4ODI5YTUg
MTAwNjQ0Ci0tLSBhL2dydWItY29yZS9saWIvbGlidGFzbjEvbGliL2NvZGluZy5jCisrKyBiL2dy
dWItY29yZS9saWIvbGlidGFzbjEvbGliL2NvZGluZy5jCkBAIC0xNDMsNyArMTQzLDcgQEAgX2Fz
bjFfdGFnX2RlciAodW5zaWduZWQgY2hhciBjbGFzcywgdW5zaWduZWQgaW50IHRhZ192YWx1ZSwK
IAkgIHRlbXBbaysrXSA9IHRhZ192YWx1ZSAmIDB4N0Y7CiAJICB0YWdfdmFsdWUgPj49IDc7CiAK
LQkgIGlmIChrID4gQVNOMV9NQVhfVEFHX1NJWkUgLSAxKQorCSAgaWYgKGsgPj0gQVNOMV9NQVhf
VEFHX1NJWkUgLSAxKQogCSAgICBicmVhazsJCS8qIHdpbGwgbm90IGVuY29kZSBsYXJnZXIgdGFn
cyAqLwogCX0KICAgICAgICphbnNfbGVuID0gayArIDE7Ci0tIAoyLjM1LjMKCgpfX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcg
bGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlz
dGluZm8vZ3J1Yi1kZXZlbAo=
