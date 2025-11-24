Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id DE6ADCFD31C
	for <grub-devel@archiver.kernel.org>; Mon, 24 Nov 2025 09:40:54 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vNT3f-0007eZ-HX; Mon, 24 Nov 2025 04:40:31 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <radoslav.kolev@suse.com>)
 id 1vNT3G-0007Wl-PD
 for grub-devel@gnu.org; Mon, 24 Nov 2025 04:40:14 -0500
Received: from mail-wm1-x329.google.com ([2a00:1450:4864:20::329])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <radoslav.kolev@suse.com>)
 id 1vNT3A-00088O-KK
 for grub-devel@gnu.org; Mon, 24 Nov 2025 04:40:02 -0500
Received: by mail-wm1-x329.google.com with SMTP id
 5b1f17b1804b1-477619f8ae5so22669195e9.3
 for <grub-devel@gnu.org>; Mon, 24 Nov 2025 01:40:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1763977199; x=1764581999; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=t0kPf+wxBEj6kZlvqatvdAtvUwD//YfcUsT6XFktfmI=;
 b=RcudwSc9E0ps6LH1pef5piU3MpEcxNrND1Z54ccw9npG6tAlSsygXHcfLv7tFJPKX5
 niXb75Vy4HFML96kN6Img1pwbCmHg/mkRCHtEGwLV5pCEItNaJUrRi8YT5QH9Vzg9ibl
 2ZQhbjeo6Uj/G7f4RKNUCl1Tu34lNyPIy3GqoMLo8aPpSTJjHRjtAVkkNpMUeDKfDr9m
 BfaRw10kv2Iu0VKKVAmHisAsPAjYTKRKL6SLmGYZ6j7IlZbeGMP9NQxPBtoC1/Mf0fj7
 WjZuXhc1Xyn+gaSLphMNEbNuWQv0sLkDUTKg0DRtInx8Ulz5sIpwZa9DUYCMrB5cbzgn
 dEGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1763977199; x=1764581999;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to;
 bh=t0kPf+wxBEj6kZlvqatvdAtvUwD//YfcUsT6XFktfmI=;
 b=vGr1l/eFYWZBIfyp3835Z9CDQwhQyDKuAqzFQ6Yq0wtf94ZGGrv4916iEOYmU/sIRW
 zxHoPNIb4/1TXHV2CdbZZdGLtdC+aOHO/K+CWvns7zcfURZ+6dNMHgwWCV0UDKXEewrw
 NkcCC2TkloZylKGJ+mSdAfYV6ULkgr6psRTFIbuHkKZVNaV8V637h/EloHazIpGYDqV5
 w3nCxUQux4eDvG2fGC6AJq7Y0GSi4wBLCDAgpaNhJYQm9RkxYU6Hoe/wpmL0D/VIP28H
 iJ8BZzuItTWti6gqa1mENjKiinxNi8xI8GSCC07+osxmVkBIy/mTfhxEvqgK8fosAter
 qhlg==
X-Gm-Message-State: AOJu0Yz+0Ld4d9wEq8VEsswmpzij7c7795uDj+gWlLQWKnBRu9IAE++2
 YQFl1PCKpAYCIa13pYLXoe7T6HYndg2VIet71zpSdB9Gf32hnc2x8hu+fWukp+sU0O5Oi0Py63U
 TS/h8
X-Gm-Gg: ASbGncuejh3ahTBzBaySxJXK0gdAL1OiC4DnZBagZt6r9pt4B7X82sL7IQSmZVXPVkw
 TrYSleioXvO3/gLYsaA6q4e1m0a4uktWvwU0DpByg4DjQ0qHbM9VExW8sEDXAofClq2JuRgqfr1
 luvYyZTnWychVcIHn7q3+wX3ahWgIpsyzC+TLlqaIzmdDcd3wmA90UpDPlZk1CPeOtZvHwlBVMA
 igaz0b/4I1CHhAG2TzgmgMepN606uFrV+FkP1+wQSq8fiLikiNdZG8iE2M45NM9nPrnPshtIGJ7
 e7ZBJWSPOF0kOLOn/a3xyOS4peH98SUU5YbiV0NGhPIiG7nyipNj54qnHShOimpsNs2MytkgKJc
 LOVgpP3WAu2ZBdiDMQ2r06J2+Dl94U7mTR0HrJ9dPSr+KQJaEw8pxuambB1K4Jr/xwqzUYCVSTH
 VXJ95AzpoFtfxNwEqMy4crxEwmoz7vbVbPAnjcrBmR
X-Google-Smtp-Source: AGHT+IENedCw1aQ9XtU7YcaJTIPKcK37Ro2FGp8+rGneeGNkVwECFVWdZPgxCUu+SgfhF7aIHT4Zww==
X-Received: by 2002:a05:600c:4f83:b0:46e:396b:f5ae with SMTP id
 5b1f17b1804b1-477c01b23b1mr121676975e9.16.1763977198700; 
 Mon, 24 Nov 2025 01:39:58 -0800 (PST)
Received: from localhost.localdomain ([46.232.155.125])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-477a9dfd643sm142702435e9.14.2025.11.24.01.39.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 24 Nov 2025 01:39:58 -0800 (PST)
To: grub-devel@gnu.org
Subject: [PATCH v2 3/5] blsuki: use specified device in case of fallback
Date: Mon, 24 Nov 2025 11:39:45 +0200
Message-ID: <20251124093947.4040532-4-radoslav.kolev@suse.com>
X-Mailer: git-send-email 2.51.1
In-Reply-To: <20251124093947.4040532-1-radoslav.kolev@suse.com>
References: <20251124093947.4040532-1-radoslav.kolev@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::329;
 envelope-from=radoslav.kolev@suse.com; helo=mail-wm1-x329.google.com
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
From: Radoslav Kolev via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Radoslav Kolev <radoslav.kolev@suse.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

Q3VycmVudGx5IGlmIHRoZSBmYWxsYmFjayBvcHRpb24gaXMgZW5hYmxlZCBhbmQgbm8gZmlsZXMK
YXJlIGZvdW5kIGluIHRoZSBzcGVjaWZpZWQgZGlyZWN0b3J5IGl0IHNlYXJjaGVzIHRoZQpkZWZh
dWx0IChsb2FkZXIvY29uZikgZGlyZWN0b3J5IGJ1dCBhbHdheXMgaW4gdGhlCmRldmljZSBzZXQg
YnkgdGhlIHJvb3QgZW52aXJvbm1lbnQgdmFyaWFibGUuIEl0IG1ha2VzIG1vcmUKc2Vuc2UgYW5k
IGFsc28gdGhlIGNvbW1lbnQgaW4gdGhlIGNvZGUgaW1wbGllcywgdGhhdCB0aGUKZGVmYXVsdCBk
aXJlY3Rvcnkgb24gdGhlIGN1cnJlbnQgZGV2aWNlIHNob3VsZCBiZSBzZWFyY2hlZC4KClNpZ25l
ZC1vZmYtYnk6IFJhZG9zbGF2IEtvbGV2IDxyYWRvc2xhdi5rb2xldkBzdXNlLmNvbT4KLS0tCiBn
cnViLWNvcmUvY29tbWFuZHMvYmxzdWtpLmMgfCAyICstCiAxIGZpbGUgY2hhbmdlZCwgMSBpbnNl
cnRpb24oKyksIDEgZGVsZXRpb24oLSkKCmRpZmYgLS1naXQgYS9ncnViLWNvcmUvY29tbWFuZHMv
YmxzdWtpLmMgYi9ncnViLWNvcmUvY29tbWFuZHMvYmxzdWtpLmMKaW5kZXggY2RkOGRjYzFlLi5l
OTMwYjczMTIgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9jb21tYW5kcy9ibHN1a2kuYworKysgYi9n
cnViLWNvcmUvY29tbWFuZHMvYmxzdWtpLmMKQEAgLTEyMzEsNyArMTIzMSw3IEBAIGJsc3VraV9m
aW5kX2VudHJ5IChzdHJ1Y3QgZmluZF9lbnRyeV9pbmZvICppbmZvLCBib29sIGVuYWJsZV9mYWxs
YmFjaywgZW51bSBibHN1CiAJICB0bXAgPSBibHN1a2lfdXBkYXRlX2Jvb3RfZGV2aWNlIChkZWZh
dWx0X2Rpcik7CiAJICB0bXAgPSBncnViX3N0cGNweSAodG1wLCBjbWRfZGlyKTsKIAotCSAgYmxz
dWtpX3NldF9maW5kX2VudHJ5X2luZm8gKGluZm8sIGRlZmF1bHRfZGlyLCBOVUxMLCBjbWRfdHlw
ZSk7CisJICBibHN1a2lfc2V0X2ZpbmRfZW50cnlfaW5mbyAoaW5mbywgZGVmYXVsdF9kaXIsIGlu
Zm8tPmRldmlkLCBjbWRfdHlwZSk7CiAJICBncnViX2RwcmludGYgKCJibHN1a2kiLCAiRW50cmll
cyB3ZXJlbid0IGZvdW5kIGluICVzLCBmYWxsYmFjayB0byAlc1xuIiwKIAkJCXJlYWRfZW50cnlf
aW5mby5kaXJuYW1lLCBpbmZvLT5kaXJuYW1lKTsKIAkgIGZhbGxiYWNrID0gdHJ1ZTsKLS0gCjIu
NTEuMQoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdy
dWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdu
dS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
