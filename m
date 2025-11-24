Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 05DA7CFD31D
	for <grub-devel@archiver.kernel.org>; Mon, 24 Nov 2025 09:41:40 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vNT4T-0007wU-S4; Mon, 24 Nov 2025 04:41:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <radoslav.kolev@suse.com>)
 id 1vNT3O-0007XE-C2
 for grub-devel@gnu.org; Mon, 24 Nov 2025 04:40:23 -0500
Received: from mail-wm1-x336.google.com ([2a00:1450:4864:20::336])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <radoslav.kolev@suse.com>)
 id 1vNT3E-00088q-UA
 for grub-devel@gnu.org; Mon, 24 Nov 2025 04:40:13 -0500
Received: by mail-wm1-x336.google.com with SMTP id
 5b1f17b1804b1-4775ae77516so41269855e9.1
 for <grub-devel@gnu.org>; Mon, 24 Nov 2025 01:40:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1763977200; x=1764582000; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=OXwL/QegZ7gb9RpT/V5YWYiMMldldI73CB/f1HtOIy0=;
 b=FLainQdIxtX6LXF4QLxpNTDF1tOd8Ez5V8kuUfbeTCQdB8nwAQxl8FOgtMSJegCBcX
 yKL6tvPGb7oPTpgyKzCN+XQXK9/aAEHULvUc+WBmhWxZWBbmY4Lz7aRrlR3ZkhPNMuDp
 du5Cuv8TaNd/GxQ7Z+NLVByzALYZJKTYCxVRGJYNaknS+d/iFdHKTmjICsFN0ByKMTxr
 oLpR9iRJJmcGr0BHUCKbMdc1gRi0IcRuwLXXxD12mBF0q6RhqCajSgXxbsbabHvSAXYu
 b1qyvAt5eEoAPoIhWCEz05No9zK/ZRPEU69JDPAtG1lPEqTWQiaO8q5S42rVVd5TQBE4
 fe1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1763977200; x=1764582000;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to;
 bh=OXwL/QegZ7gb9RpT/V5YWYiMMldldI73CB/f1HtOIy0=;
 b=jHPrpCBXE44cwyoNKYEkYcv9hmio95g7YPJRTE19MUA1f6OE4MRpIammsdw4ge8qEx
 aIMx20ju61AjzVyelJ73O3UvXCNhDl+OOl30QITAs6QQsEsp3CU2US5bUF1EGYf0Ukt3
 2gZxmSB9ossQv1hwYHcPgFbFstMcTHgQWxHFblQSv68LIuLVo1lFimM5NSCYSYlLBvLU
 kkIGGBUWsaEEEQk0A/Ws1/FMzirC6sEZ33sNIFCahdGYVNjCUMIYVaz2JmonvqSAJEhL
 VIIR1H8aa7ccQzV1MA7vWQb69nYbZHW6dbQCmP02WJW3UFeiJlm2YPjstvzPe3+5DP1c
 kEVw==
X-Gm-Message-State: AOJu0YwDRaCIV3Kp/f6mOQQQdg/r/wvD8Fuh/cuv20laZB67U8K6b3rv
 gqmWmUufd+KU4Y8FBwY1xfVYLAsbvl3kRaOYWUkpp9bMP5SoVosMkCXv1KDWzTYxlJ9Fxpkq376
 XCQcV
X-Gm-Gg: ASbGncueKynaS+EOO88Dp8WHyJ4Tl3jcKvsk4lY6QO4PwDq8BSgCvvHgpnrE8JcgN7D
 Z29sOx2tO6CTn+Wt/i0Yo0X36SvyFlBQDBpVk1fpurUyq7rraCMZ2HREGn+bZNwJmCqqiEBuSam
 d1k+NGjlX3i4XPhrBtrFLpc4dgi1xAGvuOOUafv9aPklpboJ9czP2e19DMzo9aQixE4FTNNm21r
 fHiLyBrL+8rI54yDn4zHSMrH/yVHQXKM3iA5UOou8R4rYtVIE4jRllAlHC3EkibgjMRNcmgMwuB
 fGSPEw8csWLnO7SyMclxL/0u3H7X1Z1exnhSu5edq4U6GSXu6L1HCbS/NcJ4lzQZC2RiiX52tCk
 nYiw6LiXKsL+FkDmEbY0l742F2Rx6j9AfFAq9B1iYqPwZ+qwvg5Le5sCtRG19ZGUU1N/CwBCo8H
 CcDd33qpiqgeUAAEwoIHSccJUEU+AqZQ==
X-Google-Smtp-Source: AGHT+IG71asXMQKMnv7uNfBgYadGi8RT2S3BB3dxz6x1wU+GIW/pDEoKc2XIzgee4Mhd3hqaWtLq0w==
X-Received: by 2002:a05:600c:a07:b0:477:a219:cdb7 with SMTP id
 5b1f17b1804b1-477c10523aamr137623395e9.0.1763977200548; 
 Mon, 24 Nov 2025 01:40:00 -0800 (PST)
Received: from localhost.localdomain ([46.232.155.125])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-477a9dfd643sm142702435e9.14.2025.11.24.01.39.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 24 Nov 2025 01:39:59 -0800 (PST)
To: grub-devel@gnu.org
Subject: [PATCH v2 5/5] blsuki: error out if unexpected arguments are supplied
Date: Mon, 24 Nov 2025 11:39:47 +0200
Message-ID: <20251124093947.4040532-6-radoslav.kolev@suse.com>
X-Mailer: git-send-email 2.51.1
In-Reply-To: <20251124093947.4040532-1-radoslav.kolev@suse.com>
References: <20251124093947.4040532-1-radoslav.kolev@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::336;
 envelope-from=radoslav.kolev@suse.com; helo=mail-wm1-x336.google.com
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

VGhpcyBjYW4gYmUgZXNwZWNpYWxseSBoZWxwZnVsLCBhcyB0aGUgRmVkb3JhIHZlcnNpb24gb2Yg
dGhlIGJsc2NmZwphY3R1YWxseSBtYWRlIHVzZSBvZiBhcmd1bWVudHMuIEluIGNhc2Ugb2Ygb2xk
IGNvbmZpZ3Mvc2NyaXB0cyB0aGUKbmV3IGltcGxlbWVudGF0aW9uIHdpbGwgbm93IGVycm9yIG91
dCBpbnN0ZWFkIG9mIGZhbGxpbmcgYmFjayB0bwpkZWZhdWx0cyBzaWxlbnRseS4KClNpZ25lZC1v
ZmYtYnk6IFJhZG9zbGF2IEtvbGV2IDxyYWRvc2xhdi5rb2xldkBzdXNlLmNvbT4KLS0tCiBncnVi
LWNvcmUvY29tbWFuZHMvYmxzdWtpLmMgfCA4ICsrKysrKy0tCiAxIGZpbGUgY2hhbmdlZCwgNiBp
bnNlcnRpb25zKCspLCAyIGRlbGV0aW9ucygtKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9jb21t
YW5kcy9ibHN1a2kuYyBiL2dydWItY29yZS9jb21tYW5kcy9ibHN1a2kuYwppbmRleCAwZmQ0NDU4
ZTYuLjA5ZjZiYjRlZiAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2NvbW1hbmRzL2Jsc3VraS5jCisr
KyBiL2dydWItY29yZS9jb21tYW5kcy9ibHN1a2kuYwpAQCAtMTQ1NCw5ICsxNDU0LDExIEBAIGJs
c3VraV9jbWQgKGdydWJfZXh0Y21kX2NvbnRleHRfdCBjdHh0LCBlbnVtIGJsc3VraV9jbWRfdHlw
ZSBjbWRfdHlwZSkKIH0KIAogc3RhdGljIGdydWJfZXJyX3QKLWdydWJfY21kX2Jsc2NmZyAoZ3J1
Yl9leHRjbWRfY29udGV4dF90IGN0eHQsIGludCBhcmdjIF9fYXR0cmlidXRlX18gKCh1bnVzZWQp
KSwKK2dydWJfY21kX2Jsc2NmZyAoZ3J1Yl9leHRjbWRfY29udGV4dF90IGN0eHQsIGludCBhcmdj
LAogCQkgY2hhciAqKmFyZ3MgX19hdHRyaWJ1dGVfXyAoKHVudXNlZCkpKQogeworICBpZiAoYXJn
YyAhPSAwKQorICAgIHJldHVybiBncnViX2Vycm9yIChHUlVCX0VSUl9CQURfQVJHVU1FTlQsIE5f
KCJubyBhcmd1bWVudHMgZXhwZWN0ZWQsIHNlZSAtLWhlbHAiKSk7CiAgIHJldHVybiBibHN1a2lf
Y21kIChjdHh0LCBCTFNVS0lfQkxTX0NNRCk7CiB9CiAKQEAgLTE0NjQsOSArMTQ2NiwxMSBAQCBz
dGF0aWMgZ3J1Yl9leHRjbWRfdCBibHNfY21kOwogCiAjaWZkZWYgR1JVQl9NQUNISU5FX0VGSQog
c3RhdGljIGdydWJfZXJyX3QKLWdydWJfY21kX3VraSAoZ3J1Yl9leHRjbWRfY29udGV4dF90IGN0
eHQsIGludCBhcmdjIF9fYXR0cmlidXRlX18gKCh1bnVzZWQpKSwKK2dydWJfY21kX3VraSAoZ3J1
Yl9leHRjbWRfY29udGV4dF90IGN0eHQsIGludCBhcmdjLAogCQkgY2hhciAqKmFyZ3MgX19hdHRy
aWJ1dGVfXyAoKHVudXNlZCkpKQogeworICBpZiAoYXJnYyAhPSAwKQorICAgIHJldHVybiBncnVi
X2Vycm9yIChHUlVCX0VSUl9CQURfQVJHVU1FTlQsIE5fKCJubyBhcmd1bWVudHMgZXhwZWN0ZWQs
IHNlZSAtLWhlbHAiKSk7CiAgIHJldHVybiBibHN1a2lfY21kIChjdHh0LCBCTFNVS0lfVUtJX0NN
RCk7CiB9CiAKLS0gCjIuNTEuMQoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpo
dHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
