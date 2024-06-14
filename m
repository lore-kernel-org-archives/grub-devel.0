Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 2A780C27C77
	for <grub-devel@archiver.kernel.org>; Fri, 14 Jun 2024 06:48:09 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sI0i7-0005ss-Lv; Fri, 14 Jun 2024 02:46:55 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1sI0i3-0005iz-IE
 for grub-devel@gnu.org; Fri, 14 Jun 2024 02:46:51 -0400
Received: from mail-lj1-x235.google.com ([2a00:1450:4864:20::235])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1sI0i1-0006qQ-Vl
 for grub-devel@gnu.org; Fri, 14 Jun 2024 02:46:51 -0400
Received: by mail-lj1-x235.google.com with SMTP id
 38308e7fff4ca-2ec002caeb3so23530411fa.2
 for <grub-devel@gnu.org>; Thu, 13 Jun 2024 23:46:48 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1718347607; x=1718952407; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=ATztPBrlz2sBNLkkl0s70MRrW03xRg5hoLIUaq/cjCg=;
 b=ZAhHTjPxFdhmplSI1kHvr65A3rh0VF6v0yFRXUUCei4jrvECDBmWq/aKFKoTzH/P4C
 tS9iaXIzgrHkDuovh21By7n5QFxRNX1byKC8nU2Do/C5fbDxDtzdVdCnl25FdnOIonch
 4tRXPTu33+bS058L7HiJJY1xFBfskIQa/OlUO7w47zgUN5w8e7DBhVoJEmdGHvExtV1X
 A9b0yCmr9+6yHqJjgDgyIrF3izDPF1U89r8xzmVokW7JdbwKUUtcAG0zlwDlE2rcEQHy
 zUkO//wXiVgVIRAq1iAWDnu0fkICSIVykp7r6ggyAza5FvllhrIkaIion2n80haWkbzR
 R1Uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1718347607; x=1718952407;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=ATztPBrlz2sBNLkkl0s70MRrW03xRg5hoLIUaq/cjCg=;
 b=bkv3Sce3I+5TAwJY2Nd/ZqHcwXIfZx9iNEpaOBljGP7r2XCVc94pneGBzbQB83UCaq
 hH97U+5ZFtyXEQQ9Bab8tYevoMaF/ijJtUhcs8q4ImWLcBSY+uzz6bQvbMuA2bpYv9G4
 z3UhcgWyNeGFseZkQvN9PwSH9wR79V9n6vLUzJmRY0sO+NdYd0vIV1Qb10D3o2VviOzw
 zNl0OHlYDLmVlzKXI9mZHZBCZ9ruYczA+hKBZTAzPyPMKbg3Ccj7Brb6pDZ+wSOnA8Bq
 tTCW6Riufw+gN8lOPyCcIvppHGXyNxq57VY9mPJSoOB+T1y6oK3TtivzK4oi4UIkBLs4
 GY2g==
X-Gm-Message-State: AOJu0YyXuJr8l0c7jfCN4O+4T3ssSgp+X9o3UA/HRNLR1FcDE3nsVVFM
 0rwCDdfvvl8Z69GhCrLOAYHButdGhesvcutspTnJZdFuuxgvThYM1YOxlvl0/ZZZbPgroJi3fj9
 S
X-Google-Smtp-Source: AGHT+IGP+o4N8iSusqj+0D/CcoDoC/YwHACxcj6cczHTeYa6nOLp3TFRJ6E3WVSLm7gLiRC2ooqaxw==
X-Received: by 2002:a2e:6e17:0:b0:2eb:dd71:6b04 with SMTP id
 38308e7fff4ca-2ec0e60e241mr10970181fa.53.1718347607158; 
 Thu, 13 Jun 2024 23:46:47 -0700 (PDT)
Received: from localhost (111-240-129-196.dynamic-ip.hinet.net.
 [111.240.129.196]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-1f855e5bf9bsm25054505ad.41.2024.06.13.23.46.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 13 Jun 2024 23:46:46 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v17 17/20] cryptodisk: wipe out the cached keys from protectors
Date: Fri, 14 Jun 2024 14:45:50 +0800
Message-Id: <20240614064553.21614-18-glin@suse.com>
X-Mailer: git-send-email 2.35.3
In-Reply-To: <20240614064553.21614-1-glin@suse.com>
References: <20240614064553.21614-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: permerror client-ip=2a00:1450:4864:20::235;
 envelope-from=glin@suse.com; helo=mail-lj1-x235.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
From: Gary Lin via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Gary Lin <glin@suse.com>, Hernan Gatta <hegatta@linux.microsoft.com>,
 Daniel Axtens <dja@axtens.net>, Daniel Kiper <daniel.kiper@oracle.com>,
 shkhisti@microsoft.com, jaskaran.khurana@microsoft.com,
 christopher.co@microsoft.com, daniel.mihai@microsoft.com, jaredz@redhat.com,
 development@efficientek.com, jejb@linux.ibm.com, mchang@suse.com,
 patrick.colp@oracle.com, Stefan Berger <stefanb@linux.ibm.com>,
 Fabian Vogt <fvogt@suse.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

QW4gYXR0YWNrZXIgbWF5IGluc2VydCBhIG1hbGljaW91cyBkaXNrIHdpdGggdGhlIHNhbWUgY3J5
cHRvIFVVSUQgYW5kCnRyaWNrIGdydWIyIHRvIG1vdW50IHRoZSBmYWtlIHJvb3QuIEV2ZW4gdGhv
dWdoIHRoZSBrZXkgZnJvbSB0aGUga2V5CnByb3RlY3RvciBmYWlscyB0byB1bmxvY2sgdGhlIGZh
a2Ugcm9vdCwgaXQncyBub3Qgd2lwZWQgb3V0IGNsZWFubHkgc28KdGhlIGF0dGFja2VyIGNvdWxk
IGR1bXAgdGhlIG1lbW9yeSB0byByZXRyaWV2ZSB0aGUgc2VjcmV0IGtleS4gVG8gZGVmZW5kCnN1
Y2ggYXR0YWNrLCB3aXBlIG91dCB0aGUgY2FjaGVkIGtleSB3aGVuIHdlIGRvbid0IG5lZWQgaXQu
CgpDYzogRmFiaWFuIFZvZ3QgPGZ2b2d0QHN1c2UuY29tPgpTaWduZWQtb2ZmLWJ5OiBHYXJ5IExp
biA8Z2xpbkBzdXNlLmNvbT4KUmV2aWV3ZWQtYnk6IFN0ZWZhbiBCZXJnZXIgPHN0ZWZhbmJAbGlu
dXguaWJtLmNvbT4KLS0tCiBncnViLWNvcmUvZGlzay9jcnlwdG9kaXNrLmMgfCA2ICsrKysrLQog
MSBmaWxlIGNoYW5nZWQsIDUgaW5zZXJ0aW9ucygrKSwgMSBkZWxldGlvbigtKQoKZGlmZiAtLWdp
dCBhL2dydWItY29yZS9kaXNrL2NyeXB0b2Rpc2suYyBiL2dydWItY29yZS9kaXNrL2NyeXB0b2Rp
c2suYwppbmRleCBmZmI0MWE1ZmUuLjUwMzJkNmI3MCAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2Rp
c2svY3J5cHRvZGlzay5jCisrKyBiL2dydWItY29yZS9kaXNrL2NyeXB0b2Rpc2suYwpAQCAtMTM5
OSw3ICsxMzk5LDExIEBAIGdydWJfY3J5cHRvZGlza19jbGVhcl9rZXlfY2FjaGUgKHN0cnVjdCBn
cnViX2NyeXB0b21vdW50X2FyZ3MgKmNhcmdzKQogICAgIHJldHVybjsKIAogICBmb3IgKGkgPSAw
OyBjYXJncy0+cHJvdGVjdG9yc1tpXTsgaSsrKQotICAgIGdydWJfZnJlZSAoY2FyZ3MtPmtleV9j
YWNoZVtpXS5rZXkpOworICAgIHsKKyAgICAgIGlmIChjYXJncy0+a2V5X2NhY2hlW2ldLmtleSkK
KwlncnViX21lbXNldCAoY2FyZ3MtPmtleV9jYWNoZVtpXS5rZXksIDAsIGNhcmdzLT5rZXlfY2Fj
aGVbaV0ua2V5X2xlbik7CisgICAgICBncnViX2ZyZWUgKGNhcmdzLT5rZXlfY2FjaGVbaV0ua2V5
KTsKKyAgICB9CiAKICAgZ3J1Yl9mcmVlIChjYXJncy0+a2V5X2NhY2hlKTsKIH0KLS0gCjIuMzUu
MwoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWIt
ZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5v
cmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
