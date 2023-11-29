Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A7432C4167B
	for <grub-devel@archiver.kernel.org>; Wed, 29 Nov 2023 19:59:19 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1r8Qhq-0006BV-9c; Wed, 29 Nov 2023 14:58:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1r8Qho-0006Ac-Bo
 for grub-devel@gnu.org; Wed, 29 Nov 2023 14:58:44 -0500
Received: from smtp-relay-internal-1.canonical.com ([185.125.188.123])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1r8Qhm-0004ev-Fl
 for grub-devel@gnu.org; Wed, 29 Nov 2023 14:58:44 -0500
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id 44A5E40331
 for <grub-devel@gnu.org>; Wed, 29 Nov 2023 19:58:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1701287919;
 bh=ODBwRuU7tplKiVYF0mvgKgGpC+Vo8/ti7+Un1o6HhH8=;
 h=From:To:Cc:Subject:Date:Message-Id:MIME-Version;
 b=aOVplfRGV1ym5ZOYkCppIO0/WvUVBcTc1HvlaMqND3JQ0iXsv24LutYZRm5qDPaty
 hsF94iPtNR5XyiU9QTK1ok/51+Y+lfcaca/IWXPlCqCvlKQTH6LgHYu+npSzM8g9/y
 pZSGKOnccpUE/rukKiQ7k6A1ZkY1QmqZ4Rsn5MMMVbDGlprRTa/S1BPibP802A8FeV
 LulQKb66kZ6fWk7UhAyapiVLBN2wkk+NLmISdJnt9ggYYqAyaodeW5xG/c6wRHdtvx
 WCWcugo2TBdaR9WW81HON9l8yPx59YA4LxenuKZPV9j16nT2qLBR2jR2X+zwUeeKlZ
 auso2wQoxVtCA==
Received: by mail-wr1-f71.google.com with SMTP id
 ffacd0b85a97d-3331258269fso171115f8f.1
 for <grub-devel@gnu.org>; Wed, 29 Nov 2023 11:58:39 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1701287919; x=1701892719;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=ODBwRuU7tplKiVYF0mvgKgGpC+Vo8/ti7+Un1o6HhH8=;
 b=wQqkRsMlJc1oHMDGaK3fqE+NtzUSTdIb92IDrdKm+LnHtn2kOnBe0PbFKSoozTHAPI
 N+8iI55R+uJZDENIg+CaEOhascMcYK9JYm9RJi3iMNSZlTm9xSbYXUQCwTx06EoDTfzq
 7nqpWRcAGQYeM5z0aau6TbQHmNdacK8vLcSoc1Ms6IGX/bcmJFeofUAGv2Ls18MpttmU
 FOslakvtygNFfOShnlNvyH5HndVNX6vbYnOduqIceaSXYNz2w+qNtuF6Qew/HGpqjxaG
 7zjH2d6meo5FcVhVnoN3L+Luo8cJAOvN5fhQVFMVISrmkwJr7UKMf9jp4b1t6uDRMILW
 63HQ==
X-Gm-Message-State: AOJu0YyKLKdLaZAJe0iCoB5wy5m36kUBo0BcCGY9+wipJNHweh45eSFD
 KupjuzJMReI4GE2OFDvTtF8OkVqNI00EUS56MK7kjuzyZAaPy+CYfC5Wd9xm+lkyaM/oo5AQCBS
 k0UilrplvU0Oq3/lnKYzOxHuxFfDJWYozcSBU
X-Received: by 2002:a5d:4d42:0:b0:333:1cc8:4182 with SMTP id
 a2-20020a5d4d42000000b003331cc84182mr1054001wru.64.1701287918870; 
 Wed, 29 Nov 2023 11:58:38 -0800 (PST)
X-Google-Smtp-Source: AGHT+IE5qQNgZWY2PsYkYEk/pACEy0NoTD2fXhehAd+DrKOxh68zD1gXvPCFRMgTzINzTAOlKTh+mQ==
X-Received: by 2002:a5d:4d42:0:b0:333:1cc8:4182 with SMTP id
 a2-20020a5d4d42000000b003331cc84182mr1053991wru.64.1701287918494; 
 Wed, 29 Nov 2023 11:58:38 -0800 (PST)
Received: from lungo.lan.mkukri.xyz ([2a01:4b00:d111:4800::3547])
 by smtp.gmail.com with ESMTPSA id
 p7-20020a05600c358700b0040849ce7116sm3303520wmq.43.2023.11.29.11.58.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 29 Nov 2023 11:58:38 -0800 (PST)
From: Mate Kukri <mate.kukri@canonical.com>
To: grub-devel@gnu.org
Cc: Mate Kukri <mate.kukri@canonical.com>
Subject: [PATCH v2] grub-core/net/http.c: Fix gcc-13 errors relating to type
 signedness
Date: Wed, 29 Nov 2023 19:58:25 +0000
Message-Id: <20231129195824.205158-1-mate.kukri@canonical.com>
X-Mailer: git-send-email 2.39.2
MIME-Version: 1.0
Received-SPF: pass client-ip=185.125.188.123;
 envelope-from=mate.kukri@canonical.com;
 helo=smtp-relay-internal-1.canonical.com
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

UmVwbGFjZSBkZWZpbml0aW9uIG9mIGBIVFRQX1BPUlRgIHdpdGggYSBwcmUtcHJvY2Vzc29yIG1h
Y3JvIHRoYXQgY29udmVydHMKdGhlIGNvbnN0YW50IHRvIHRoZSBjb3JyZWN0IHR5cGUgYGdydWJf
dWludDE2X3RgLgoKQ2hhbmdlIHRoZSBkZWZpbnRpb24gb2YgbG9jYWwgdmFyaWFibGUgYHBvcnRg
IGluIGBodHRwX2VzdGFibGlzaCgpYCB0bwpoYXZlIHRoZSBzYW1lIHR5cGUuCgpTaWduZWQtb2Zm
LWJ5OiBNYXRlIEt1a3JpIDxtYXRlLmt1a3JpQGNhbm9uaWNhbC5jb20+Ci0tLQogZ3J1Yi1jb3Jl
L25ldC9odHRwLmMgfCA4ICsrLS0tLS0tCiAxIGZpbGUgY2hhbmdlZCwgMiBpbnNlcnRpb25zKCsp
LCA2IGRlbGV0aW9ucygtKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9uZXQvaHR0cC5jIGIvZ3J1
Yi1jb3JlL25ldC9odHRwLmMKaW5kZXggZGY2OTBhY2Y2Li4xYTczYWJmZGEgMTAwNjQ0Ci0tLSBh
L2dydWItY29yZS9uZXQvaHR0cC5jCisrKyBiL2dydWItY29yZS9uZXQvaHR0cC5jCkBAIC0yOSwx
MSArMjksNyBAQAogCiBHUlVCX01PRF9MSUNFTlNFICgiR1BMdjMrIik7CiAKLWVudW0KLSAgewot
ICAgIEhUVFBfUE9SVCA9IDgwCi0gIH07Ci0KKyNkZWZpbmUgSFRUUF9QT1JUICgoZ3J1Yl91aW50
MTZfdCkgODApCiAKIHR5cGVkZWYgc3RydWN0IGh0dHBfZGF0YQogewpAQCAtMzE5LDcgKzMxNSw3
IEBAIGh0dHBfZXN0YWJsaXNoIChzdHJ1Y3QgZ3J1Yl9maWxlICpmaWxlLCBncnViX29mZl90IG9m
ZnNldCwgaW50IGluaXRpYWwpCiAgIHN0cnVjdCBncnViX25ldF9idWZmICpuYjsKICAgZ3J1Yl9l
cnJfdCBlcnI7CiAgIGNoYXIgKnNlcnZlciA9IGZpbGUtPmRldmljZS0+bmV0LT5zZXJ2ZXI7Ci0g
IGludCBwb3J0ID0gZmlsZS0+ZGV2aWNlLT5uZXQtPnBvcnQ7CisgIGdydWJfdWludDE2X3QgcG9y
dCA9IGZpbGUtPmRldmljZS0+bmV0LT5wb3J0OwogCiAgIG5iID0gZ3J1Yl9uZXRidWZmX2FsbG9j
IChHUlVCX05FVF9UQ1BfUkVTRVJWRV9TSVpFCiAJCQkgICArIHNpemVvZiAoIkdFVCAiKSAtIDEK
LS0gCjIuMzkuMgoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xp
c3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
