Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 47760C3ABDD
	for <grub-devel@archiver.kernel.org>; Mon, 19 May 2025 18:29:37 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uH5Eb-0002Hi-UZ; Mon, 19 May 2025 14:29:10 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <yesshedi@gmail.com>)
 id 1uH5Ea-0002Gv-4q
 for grub-devel@gnu.org; Mon, 19 May 2025 14:29:08 -0400
Received: from mail-pj1-x102f.google.com ([2607:f8b0:4864:20::102f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <yesshedi@gmail.com>)
 id 1uH5EX-0001Vb-JX
 for grub-devel@gnu.org; Mon, 19 May 2025 14:29:07 -0400
Received: by mail-pj1-x102f.google.com with SMTP id
 98e67ed59e1d1-30ea7770bd2so3240864a91.0
 for <grub-devel@gnu.org>; Mon, 19 May 2025 11:29:05 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1747679343; x=1748284143; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=ruAbTv3HlMBZEDFZeyGLSLHyQMi+SdXVpVijSh/xfjQ=;
 b=YgEZ7bf3E8J1+zDQRVEGT1476rbxXrBasEeCBOlmLHsRWihtM5jfOzEOLoVVMIIU8r
 anpFOr2wZZqJlqRPY13HwFfYkaU553P02s6JQVnEeCv2t4V11u1tDYQeHMScBvjjhPns
 wO/CYSYy+XUClaJFwqKLywQ7vUw7bbGzEeOFWIfa9uKmOqVOrYe8qPjNgxTkN80kKs8b
 P1zo4mzGAbMDIVeZgbh/L9dBNrawKdzFEjybMJgA8wTor7LtevXtK3UrMA2bbBY0DIfi
 Nixhb6MvbIF9Vh7NMi1X9LUsTjGE5LdqNhTuUVWGqYO0dTql2gmuiLIVOW2BIGW6Mi4E
 VcHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1747679343; x=1748284143;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=ruAbTv3HlMBZEDFZeyGLSLHyQMi+SdXVpVijSh/xfjQ=;
 b=KUHHnxgFNoCnDpyiK0YLC9y4BoVsvmozh0QTi6UueOID+rxyDCwfvkiADmnzfciBcu
 UqyfWJSKjTGcjGkVXXlnnoQAZNyz4nFYo+jDiVz/+dft3JrPBO4N6gBZdlyPyw2uzZEY
 gekywVB1N3wPx6whfGh7IZ3gbpuhNd4eqbHuz5FsBLLJ1IWC8IG7j3bhyZ2YFzEnOLec
 jWuWBExxfndVusHP9i6LCXl/qlzFHU2o2jEY/nKmB44cIoQbFfxitQBzjrWPP3pKyL/q
 EodP8rnBSdymIpGG5h1nmhCZ29HM7uRFFrV22mBFwooBXFKXS2ZHk9Effm95UpY4bDBK
 W2Uw==
X-Gm-Message-State: AOJu0YwZNUPjU7ZN0u4Xl9xq2SDN8S8Jz0mpDjXUjIMPn8qNdrWkYz//
 i3V+T/qgl8veUn7FchleJkGr6Vc5gpxXj6gyBk+k/pj3Ad6dJZP9HDJOmco5Hg==
X-Gm-Gg: ASbGncsOAMEhwth1zcLTz/W/igNQ5sINv78kHsrB+pCqT0IGDy9qNVdmDPh46MT+OBn
 HF4fune1lcje7qYRhVjaGdL/30YenOiVvWI1HEf48lyMDFBl8bJG3W9ZW4geHSsi0mH7R89Iu+8
 GjlnyiUj6OjLZ84qJCkAqtefNdC4PsIzLeVqsc94eywG7m7x+cmH0DckFScHKsUDGN8/5MwUS3j
 dIo0bvtGBfK0lTiXmJyqYce9AJBaAQkoaKXyuROA/rxwzbWxP0gpCLuaAg7S9ymVdjxrYoO7rNm
 kVNR6Qz9crg3mdg7sLM/MxNIYQiKSK+lxQ+GerF3YMjB0qWKnFzJR0zBIjnLkgn6reMDmqdVguj
 VWx1Tzq0NFP9TPy4ioAU=
X-Google-Smtp-Source: AGHT+IFUJxdmwBCM2xMVe4PxwgBKW3UN7l428yY98GlMRu7+3g3JFAnvI3PUU9tiWDK/S0DYWSDHKQ==
X-Received: by 2002:a17:90b:574c:b0:30e:37be:698d with SMTP id
 98e67ed59e1d1-30e7d5bb328mr19587280a91.31.1747679342972; 
 Mon, 19 May 2025 11:29:02 -0700 (PDT)
Received: from f42.lvn.broadcom.net ([192.19.161.250])
 by smtp.googlemail.com with ESMTPSA id
 98e67ed59e1d1-30e7d46f494sm7018656a91.9.2025.05.19.11.29.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 19 May 2025 11:29:02 -0700 (PDT)
From: Shreenidhi Shedi <yesshedi@gmail.com>
To: grub-devel@gnu.org
Cc: yesshedi@gmail.com, alexey.makhalov@broadcom.com, daniel.kiper@oracle.com
Subject: [PATCH v2 0/2] Fix cfg file parsing and command line parsing
Date: Mon, 19 May 2025 23:49:53 +0530
Message-ID: <20250519181955.94588-1-yesshedi@gmail.com>
X-Mailer: git-send-email 2.49.0
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::102f;
 envelope-from=yesshedi@gmail.com; helo=mail-pj1-x102f.google.com
X-Spam_score_int: 12
X-Spam_score: 1.2
X-Spam_bar: +
X-Spam_report: (1.2 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1, DKIM_VALID=-0.1,
 DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_SBL_CSS=3.335, SPF_HELO_NONE=0.001,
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

SGkgR1JVQiBEZXZlbG9wZXJzLAoKVGhpcyBwYXRjaCBzZXJpZXMgY29udGFpbnMgdHdvIGZpeGVz
IHRvIGltcHJvdmUgaG93IEdSVUIgaGFuZGxlcwplbnZpcm9ubWVudCBmaWxlcyBhbmQgY29uc3Ry
dWN0cyB0aGUga2VybmVsIGNvbW1hbmQgbGluZSwgdGhlc2UgaXNzdWVzCndlcmUgcmVwb3J0ZWQg
YnkgUGhvdG9uT1MgY3VzdG9tZXJzLgoKVGhlIGZpcnN0IHBhdGNoIGVuc3VyZXMgdGhhdCBlbXB0
eSBsaW5lcyBpbiBlbnZpcm9ubWVudCBmaWxlcyBhcmUKc2tpcHBlZCBkdXJpbmcgcGFyc2luZy4K
ClRoZSBzZWNvbmQgcGF0Y2ggcmVtb3ZlcyB1bm5lY2Vzc2FyeSBlc2NhcGluZyBvZiBxdW90ZXMg
aW4gdGhlCmNvbnN0cnVjdGVkIGNvbW1hbmQgbGluZSwgYXMgdGhlIExpbnV4IGtlcm5lbCBkb2Vz
IG5vdCBzdXBwb3J0IGVzY2FwZWQKcXVvdGVzLgoKVGhhbmtzIGZvciB5b3VyIHRpbWUgYW5kIGNv
bnNpZGVyYXRpb24uCgp2MCBjaGFuZ2VzOgotIEluaXRpYWwgcmV2aXNpb24uCi0gaHR0cHM6Ly9s
aXN0cy5nbnUub3JnL2FyY2hpdmUvaHRtbC9ncnViLWRldmVsLzIwMjUtMDUvbXNnMDAwODUuaHRt
bAoKdjEgY2hhbmdlczoKLSBBZGRlZCBjb3ZlciBsZXRlcgotIEltcHJvdmVkIGNvbW1pdCBtZXNz
YWdlIGFzIHN1Z2dlc3RlZCBieSBEYW5pZWwgS2lwZXIKCnYyIGNoYW5nZXM6Ci0gSGFuZGxlICdc
cicgYWxvbmcgd2l0aCAnXG4nIGluIGVudmJsawoKLS0KU2hyZWVuaWRoaSBTaGVkaQoKLS0KMi40
OS4wCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1
Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251
Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
