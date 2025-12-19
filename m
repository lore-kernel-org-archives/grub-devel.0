Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 006E5D74962
	for <grub-devel@archiver.kernel.org>; Fri, 19 Dec 2025 14:26:48 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vWbQa-0006M0-U5; Fri, 19 Dec 2025 09:25:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <radoslav.kolev@suse.com>)
 id 1vWbQ2-0006Cc-4L
 for grub-devel@gnu.org; Fri, 19 Dec 2025 09:25:24 -0500
Received: from mail-wm1-x330.google.com ([2a00:1450:4864:20::330])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <radoslav.kolev@suse.com>)
 id 1vWbPz-00033Z-KD
 for grub-devel@gnu.org; Fri, 19 Dec 2025 09:25:21 -0500
Received: by mail-wm1-x330.google.com with SMTP id
 5b1f17b1804b1-47aa03d3326so11183065e9.3
 for <grub-devel@gnu.org>; Fri, 19 Dec 2025 06:25:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1766154317; x=1766759117; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=Mogy8Cs6lY0iLW3w+SB4IPrUKvaEcxtPmXQkFnitpZs=;
 b=A6ohPGEaggbh3p3B9m/I0L0g1oOcxGV5A8icsFwM+lE70Rts+K4g552YHpW0qSGEtk
 W5kbHh3HAFvrrtU3nw1FZwit9z5nYBqmhhvIFZnIemFqqLCZdS1APY7yvqsOYnNzNx1l
 Hkvyyu7C1JaUhX+HflKjHGoaUXrBI64L72KnhxwegiVpdcCEfEYtdt1T40HcTXLT38jT
 Qwi0lP4/SNBaZrB+tO3ra6nu1ZdtufbCo0henUYVWF/aPCffcFqdOVg2Na/lNih3kZ5u
 vgSro61ta+dDcLdjApbNbU6JYhO7Nzqp6d3PRYfRRFiZsM0zPmXCWHIV/AHIfGtIcEqq
 3q6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1766154317; x=1766759117;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to;
 bh=Mogy8Cs6lY0iLW3w+SB4IPrUKvaEcxtPmXQkFnitpZs=;
 b=CSGXYLhP+VvdXQSmImuVs+51rx8r5YhXP0vtxIe22rbqM1jqNa/J1cxbIzAtPSO+Yg
 FVAHi6lK7ZmPA2ylzQDdPncqU13h2+fOTRw0VunLsE25mMtmVmNoW0bLDjOYCHOgrUIo
 6Bl79YUZV3XNY1yAZUMIgAYtuqflTD6cYvZSggFsZ5EIiZlH8GO1GwXlh2HeiXQKYPcK
 F59UjCvdCdNPovQ9+jNxkW+JSs2aV0hS6kV2qybQgjpFM4hHx9IsOu4ggeGJJWv7d0VE
 +u966yEYCb5y31+wptigRqJhgk+CjsC/bdu27ZQDkH3zp7QcdSztKpCaYrqTg0nRrT3j
 vfLg==
X-Gm-Message-State: AOJu0YwAjAHkCi3ykCfUSrcKKSKrTRdqEoUaoa2TMJJIJZqnsowRGKfK
 yd5MyUNI04VW4RPE1maYDl477IePV/agbegLqlnWUYWs68wIcGGigV9GcoCvb7R+zU4jxxgZwU4
 Ih/WL
X-Gm-Gg: AY/fxX48BA3rU3O2PU5diIVi0uJurZo3zkPujw6b6na0Aw3MQyO7s1yDb9KFDAGVWU2
 1hW1T2/4Mx0tklv/iG308ycSnvWleDK8aekbE9sDVCSadNpYaxYo675LIHTvyiQVOWQNPt+c6FD
 4n9WbqhOmlHHoxhPcjLuKZN73xoQX4TXddQW/kkdPc86AF1w2jygJSZYb4BJeHNXjobCFGAYby0
 tIFeGQYJL+6MDTfpEjD7vHev6l3/pADDDGS9mqNdbb71mRN5sCZjHFpsVJn1x55K5OTW6zrlLBO
 vuPfbpmkHRtcNj2IYrvMFk7QiW+A17vmwPLkaz/+KPqxn32Tw2aIdaMlk+JfhL/0xY/dtE4tCf2
 4KTNFs0Ov6NY3LRHl0eEcF277etHz6H9tXwOoK67AC3gRpJcN/OL2Lp0R42fSnO9dxtivskUwmq
 r9speOcgYSE+563CQWyzgs0PsyrkpUJg==
X-Google-Smtp-Source: AGHT+IFd7IEwQ3GszGRTfOuGqq1rCyHOLf/AVDZh52IZzCkYYRSdID5lRSW3BCjjnZM98VrL+4EXOQ==
X-Received: by 2002:a05:600c:8819:b0:471:1765:839c with SMTP id
 5b1f17b1804b1-47d1957b7aamr26891055e9.20.1766154317090; 
 Fri, 19 Dec 2025 06:25:17 -0800 (PST)
Received: from localhost.localdomain ([46.232.155.125])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-47be279c637sm93071735e9.11.2025.12.19.06.25.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 19 Dec 2025 06:25:16 -0800 (PST)
To: grub-devel@gnu.org
Subject: [PATCH v3 3/5] blsuki: use specified device in case of fallback
Date: Fri, 19 Dec 2025 16:25:01 +0200
Message-ID: <20251219142503.417995-4-radoslav.kolev@suse.com>
X-Mailer: git-send-email 2.51.1
In-Reply-To: <20251219142503.417995-1-radoslav.kolev@suse.com>
References: <20251219142503.417995-1-radoslav.kolev@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::330;
 envelope-from=radoslav.kolev@suse.com; helo=mail-wm1-x330.google.com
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
Cc: Radoslav Kolev <radoslav.kolev@suse.com>, alec.r.brown@oracle.com,
 pjones@redhat.com, 93sam@debian.org, mlewando@redhat.com, lsandova@redhat.com,
 bluca@debian.org, mate.kukri@canonical.com, julian.klode@canonical.com,
 dkiper@net-space.pl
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
YmxzdWtpLmMgYi9ncnViLWNvcmUvY29tbWFuZHMvYmxzdWtpLmMKaW5kZXggYzEwN2Y0YmIzLi5l
OGU2YWVlYmMgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9jb21tYW5kcy9ibHN1a2kuYworKysgYi9n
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
