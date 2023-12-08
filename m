Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 00E75C4167B
	for <grub-devel@archiver.kernel.org>; Fri,  8 Dec 2023 17:21:08 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rBeWt-0002xA-4z; Fri, 08 Dec 2023 12:20:49 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1rBeWg-0002wT-Ee
 for grub-devel@gnu.org; Fri, 08 Dec 2023 12:20:35 -0500
Received: from smtp-relay-internal-0.canonical.com ([185.125.188.122])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1rBeWe-0005Cf-7H
 for grub-devel@gnu.org; Fri, 08 Dec 2023 12:20:34 -0500
Received: from mail-lf1-f70.google.com (mail-lf1-f70.google.com
 [209.85.167.70])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id 6FC3940AB2
 for <grub-devel@gnu.org>; Fri,  8 Dec 2023 17:20:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1702056029;
 bh=p5BTPFhkhmIDO5CQSP+p4CaHOOkzuM/it2b1w852mgw=;
 h=From:To:Cc:Subject:Date:Message-Id:MIME-Version;
 b=nqJ3VSF+Gd4sH0MC/rL8t8yLP5RevkykXMV5MiJYNZPkpOF3/urJWz2MaIJmnYGMa
 mmyEGcREmkp3blRYbptkWMbFSwCbM74n4KJV8P8hP2hUzeI3VH+e3Z4V4g23RJ3AOq
 bN4I8JVSRr3NAC/RtjExqWLVH0j2kjwRjAa7zZ3bAf60UDOcguw8Er8kYtma02yIf4
 EclNER/0dmJdbysDUdGplwp6xHkLPc1qdej+1NqePDeMRSavF70jf445gSWXNrU9/L
 VVGdbReNLifj+RLRPeRTMBt9LRqfDMW23U7KoQmZVN14G1VEDRj7Wq95kkyQbzApGC
 qGd/wOC7cUUUw==
Received: by mail-lf1-f70.google.com with SMTP id
 2adb3069b0e04-50c0047a34dso2020544e87.1
 for <grub-devel@gnu.org>; Fri, 08 Dec 2023 09:20:29 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1702056027; x=1702660827;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=p5BTPFhkhmIDO5CQSP+p4CaHOOkzuM/it2b1w852mgw=;
 b=tpJDg920t8xvjnFhbvmJVwehx2XwTMvLiepY6ujlxDRQj6ERggoJDVTFTqDWrNPlv5
 FlnmuS0qU/dlcjeldb1jJ368lkPHhtJJ94kZO+bxgAEOzvRE2HY3scyMDzyBydIr8Ubj
 ukEc6I0vp2FuNOLoCGZ1oXKKsMnYpadmUBmDRzaCi7TrcSPeLrz05b2qsrYJhWsilfG3
 OLtg4cDkeBsS74j39wswcps9XTSv2Z2rnNhAndatFyqYbgcUXaqyUGi9o7eNwa0+Yvpq
 A/wZSX+Cq/33PoctxTuND0p8Q63cOWaNwypJvgv3e5B9HCxuJ49b/h56LBueQdJasj0t
 EGAw==
X-Gm-Message-State: AOJu0YwWVxR6+y3rV6jiaoXLpugVByFrh9tSIqbuXMI9fr+JgRA6qLfj
 Sm8MMXfanQ9Tn9G+c1wXpl0gemOqE27M4mhOIbyyNI+hcG66epf9P79K6qp0Jx/sPkz2mtdjjIU
 PecirucL3PuwA0Y8e8Jf/IwWQOvphD4CZ+mFq
X-Received: by 2002:ac2:4152:0:b0:50b:e710:1579 with SMTP id
 c18-20020ac24152000000b0050be7101579mr115632lfi.137.1702056027334; 
 Fri, 08 Dec 2023 09:20:27 -0800 (PST)
X-Google-Smtp-Source: AGHT+IHYcg9wAAhnLljNFzJCsxjlVHTLXxfSEbocw2AQN1+Puq/P/gZeyn1XTk808s7mWTWrgd18FQ==
X-Received: by 2002:ac2:4152:0:b0:50b:e710:1579 with SMTP id
 c18-20020ac24152000000b0050be7101579mr115628lfi.137.1702056026874; 
 Fri, 08 Dec 2023 09:20:26 -0800 (PST)
Received: from lungo.lan.mkukri.xyz ([2a01:4b00:d111:4800::3547])
 by smtp.gmail.com with ESMTPSA id
 h5-20020a05600c314500b0040b56f2cce3sm5762449wmo.23.2023.12.08.09.20.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 08 Dec 2023 09:20:26 -0800 (PST)
From: Mate Kukri <mate.kukri@canonical.com>
To: grub-devel@gnu.org
Cc: Mate Kukri <mate.kukri@canonical.com>
Subject: [PATCH] grub-core/Makefile.am: Make path to extra_deps.lst relative
 to $(top_srcdir)/grub-core
Date: Fri,  8 Dec 2023 17:20:12 +0000
Message-Id: <20231208172011.896440-1-mate.kukri@canonical.com>
X-Mailer: git-send-email 2.39.2
MIME-Version: 1.0
Received-SPF: pass client-ip=185.125.188.122;
 envelope-from=mate.kukri@canonical.com;
 helo=smtp-relay-internal-0.canonical.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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

MTU0ZGNiMWFlYTlmOGZjNDJiMmJjZTk4YmViZWQwMDRkNzc4M2E3ZCBicm9rZSBvdXQgb2YgdHJl
ZSBidWlsZHMgYnkKaW50cm9kdWNpbmcgdGhlIGV4dHJhX2RlcHMubHN0IGZpbGUgaW50byB0aGUg
c291cmNlIHRyZWUgYnV0IHJlZmVyZW5jaW5nCml0IGp1c3QgYnkgbmFtZSBpbiBncnViLWNvcmUv
TWFrZWZpbGUuYW0uCgpTaWduZWQtb2ZmLWJ5OiBNYXRlIEt1a3JpIDxtYXRlLmt1a3JpQGNhbm9u
aWNhbC5jb20+Ci0tLQogZ3J1Yi1jb3JlL01ha2VmaWxlLmFtIHwgNCArKy0tCiAxIGZpbGUgY2hh
bmdlZCwgMiBpbnNlcnRpb25zKCspLCAyIGRlbGV0aW9ucygtKQoKZGlmZiAtLWdpdCBhL2dydWIt
Y29yZS9NYWtlZmlsZS5hbSBiL2dydWItY29yZS9NYWtlZmlsZS5hbQppbmRleCBhNDhjZTM3YjQu
LmYxODU1MGMxYyAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL01ha2VmaWxlLmFtCisrKyBiL2dydWIt
Y29yZS9NYWtlZmlsZS5hbQpAQCAtNDU0LDggKzQ1NCw4IEBAIGNyeXB0by5sc3Q6ICQoc3JjZGly
KS9saWIvbGliZ2NyeXB0LWdydWIvY2lwaGVyL2NyeXB0by5sc3QKIHBsYXRmb3JtX0RBVEEgKz0g
Y3J5cHRvLmxzdAogQ0xFQU5GSUxFUyArPSBjcnlwdG8ubHN0CiAKLXN5bWluZm8ubHN0OiBnZW5z
eW1pbmZvLnNoIGtlcm5lbF9zeW1zLmxzdCBleHRyYV9kZXBzLmxzdCAkKE1PRFVMRV9GSUxFUykK
LQljYXQga2VybmVsX3N5bXMubHN0IGV4dHJhX2RlcHMubHN0ID4gJEAubmV3CitzeW1pbmZvLmxz
dDogZ2Vuc3ltaW5mby5zaCBrZXJuZWxfc3ltcy5sc3QgJCh0b3Bfc3JjZGlyKS9ncnViLWNvcmUv
ZXh0cmFfZGVwcy5sc3QgJChNT0RVTEVfRklMRVMpCisJY2F0IGtlcm5lbF9zeW1zLmxzdCAkKHRv
cF9zcmNkaXIpL2dydWItY29yZS9leHRyYV9kZXBzLmxzdCA+ICRALm5ldwogCWZvciBtIGluICQo
TU9EVUxFX0ZJTEVTKTsgZG8gXAogCSAgc2ggJDwgJCRtID4+ICRALm5ldyB8fCBleGl0IDE7IFwK
IAlkb25lCi0tIAoyLjM5LjIKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0
cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
