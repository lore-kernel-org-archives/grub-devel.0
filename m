Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 124B8CDD1A9
	for <grub-devel@archiver.kernel.org>; Mon, 30 Sep 2024 19:20:16 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1svLvk-0003nu-Nx; Mon, 30 Sep 2024 15:19:36 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <scottie.shore@gmail.com>)
 id 1svLvi-0003nX-R3
 for grub-devel@gnu.org; Mon, 30 Sep 2024 15:19:34 -0400
Received: from mail-il1-x133.google.com ([2607:f8b0:4864:20::133])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <scottie.shore@gmail.com>)
 id 1svLvh-0007rJ-9c
 for grub-devel@gnu.org; Mon, 30 Sep 2024 15:19:34 -0400
Received: by mail-il1-x133.google.com with SMTP id
 e9e14a558f8ab-3a34460a45eso23741885ab.3
 for <grub-devel@gnu.org>; Mon, 30 Sep 2024 12:19:32 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1727723972; x=1728328772; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=lTpXjde2i0U1ZjrfQ6Wgpvu3/3/9XLiuFt/o/OpJDew=;
 b=bKLGE4UwigmoKxYnNyWFRFhIEkqQrepndEu1IoD9RlsuukYqzSVSRlSZ7jrLKGlRgU
 57NRhYmnF3JtJ0hdPGdIDmcb3DdMPVXNYGA4CH5JpMV6Up31shgPt6zr8E3HuRnGCPry
 lMTjJQ6TW3QekHreEqo9aAV6/cblZnYpExiOjNfshgbtbZUffRXV8TfCvmhE0cj+GioM
 fC0N0lLjDtJyeGxz/PVWIZSXpDbge2daVyUUiH9Au4vCiPfIbLOGvzWzm4POk15AHHli
 kOKKrt5QCQuPPygimAk+TUJVwB/8bz6lWaLn+akopeXSGZZAVn0zcrkJua2bQwkmIY2A
 rUBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1727723972; x=1728328772;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=lTpXjde2i0U1ZjrfQ6Wgpvu3/3/9XLiuFt/o/OpJDew=;
 b=FWx5xKpSwYX9QHKtcb/OFBZrkEWLfByAy2lDTa2djI0/b8cCLI7r/2I6G5qImfoI5x
 9nOQKdrhNwufyVLx231wOjzoiqYMbyBi2KQ4nwJdP1T8vRUGPczR+GrbPFv+U1ed3NlU
 m5POYAZDbiTX1IiZOIlJxrgB1THnBbHod2PE2rsPp3qage1wE5icMaodzysBYqAM4omr
 0Msy+LgyQfFD1DIDfdoEiYHuLvOG1jEQrjNqZOcXZ8GtGXMIC9IVN2S5hEU6bpSAFZzM
 C5NWdYSJ0fGeLcVNiT4TSM9cOde7nWNhBdzy1BJqgkU6DQr9fXZvCf0HBMOKpEc1X+lq
 0+AQ==
X-Gm-Message-State: AOJu0YwU4TyfZJQEiSbwout1IjCYpH4wF6U9kSCa/wGn9aKLdjZHYGY0
 SFWPNby+qtgFimveKYmkg0vA+HYc05IJpHroIzlhvJ8F33sjeU6shnAQuw==
X-Google-Smtp-Source: AGHT+IEsgCX4xZv1JOJG6TJ7ZYHxaF1RAwEZuDYgKvt1H5r1pkX9IeCnOeal/Se9ZKun1cWuDNQ/kg==
X-Received: by 2002:a05:6e02:214e:b0:39f:5e12:1dde with SMTP id
 e9e14a558f8ab-3a3451c201emr112462225ab.21.1727723971558; 
 Mon, 30 Sep 2024 12:19:31 -0700 (PDT)
Received: from XPS-8700.home ([131.226.61.180])
 by smtp.googlemail.com with ESMTPSA id
 8926c6da1cb9f-4d8888f97a7sm2269716173.169.2024.09.30.12.19.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Sep 2024 12:19:31 -0700 (PDT)
From: Scottie Shore <scottie.shore@gmail.com>
To: grub-devel@gnu.org
Cc: Scottie Shore <scottie.shore@gmail.com>
Subject: [PATCH 1/1] Detect cachevol LVs
Date: Mon, 30 Sep 2024 14:18:58 -0500
Message-ID: <20240930191920.1070540-2-scottie.shore@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20240930191920.1070540-1-scottie.shore@gmail.com>
References: <20240930191920.1070540-1-scottie.shore@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::133;
 envelope-from=scottie.shore@gmail.com; helo=mail-il1-x133.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

LS0tCiBncnViLWNvcmUvZGlzay9sdm0uYyB8IDUgKysrKy0KIDEgZmlsZSBjaGFuZ2VkLCA0IGlu
c2VydGlvbnMoKyksIDEgZGVsZXRpb24oLSkKCmRpZmYgLS1naXQgYS9ncnViLWNvcmUvZGlzay9s
dm0uYyBiL2dydWItY29yZS9kaXNrL2x2bS5jCmluZGV4IDBjMzJjOTVmOS4uNjYxMjgwZDNkIDEw
MDY0NAotLS0gYS9ncnViLWNvcmUvZGlzay9sdm0uYworKysgYi9ncnViLWNvcmUvZGlzay9sdm0u
YwpAQCAtODA4LDcgKzgwOCwxMCBAQCBncnViX2x2bV9kZXRlY3QgKGdydWJfZGlza190IGRpc2ss
CiAJCQl9CiAJCSAgICB9CiAJCSAgZWxzZSBpZiAoZ3J1Yl9tZW1jbXAgKHAsICJjYWNoZVwiIiwK
LQkJCQkgICBzaXplb2YgKCJjYWNoZVwiIikgLSAxKSA9PSAwKQorCQkJCQlzaXplb2YgKCJjYWNo
ZVwiIikgLSAxKSA9PSAwIHx8CisJCQkgICBncnViX21lbWNtcCAocCwgImNhY2hlK0NBQ0hFX1VT
RVNfQ0FDSEVWT0xcIiIsCisJCQkJCXNpemVvZiAoImNhY2hlK0NBQ0hFX1VTRVNfQ0FDSEVWT0xc
IiIpCisJCQkJCS0gMSkgPT0gMCkKIAkJICAgIHsKIAkJICAgICAgc3RydWN0IGNhY2hlX2x2ICpj
YWNoZSA9IE5VTEw7CiAKLS0gCjIuNDMuMAoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251
Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
