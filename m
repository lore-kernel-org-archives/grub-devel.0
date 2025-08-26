Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A6309C8303F
	for <grub-devel@archiver.kernel.org>; Tue, 26 Aug 2025 00:29:48 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uqhYe-0007wM-Ne; Mon, 25 Aug 2025 20:29:05 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1uqhYW-0007uH-Cs
 for grub-devel@gnu.org; Mon, 25 Aug 2025 20:28:56 -0400
Received: from mail-il1-x135.google.com ([2607:f8b0:4864:20::135])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1uqhYL-0002hp-Tt
 for grub-devel@gnu.org; Mon, 25 Aug 2025 20:28:56 -0400
Received: by mail-il1-x135.google.com with SMTP id
 e9e14a558f8ab-3ea8b3a64a7so14093575ab.0
 for <grub-devel@gnu.org>; Mon, 25 Aug 2025 17:28:42 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1756168120; x=1756772920; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=7vm1xvosCdHYQzyqjzPSpXWhBuNXziTE2TT+SB2i/jo=;
 b=GEUgJKCNtVpTE90EDJBnX64e1kEXD+pxe3gCEerlJbZDHfS4GIvbTcBQCYRpqu0QBJ
 TbdEkS8WYTvqrRBR8nhvapVc3mMJkbMuNQ4GNM9VM5EHqmn8mfehNoD7RLRx1SFH8Lww
 8tPFrIQ3qmDnIwy1y0mHZuS6pgD8oOVZue820x/BX4VmL4Dn4UYuV8HuCHOJPS7bFCmy
 JHzttLD2agWH8NuHfEN1T9VJcYkzkYFrE5iDl93pzU9/HesjC3PMkGl6xH6lqHVURRoA
 Dv6HwAREPpc1KZ5Ami1XvEBlx4dvNUwTaG9u7FbVkhYbPV7iWXo9woLHrJWJmm0rY4Dw
 SfQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1756168120; x=1756772920;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=7vm1xvosCdHYQzyqjzPSpXWhBuNXziTE2TT+SB2i/jo=;
 b=a68w9xQ9GgizbYr00RtCZHY8MH9MdSVb5Y3NYP88gOlPqcKuN/cWEJlfipxQb0WrWJ
 R6f6HlqRNRyEQUA2YYu/o4JlFV69C98mDHgZsP9lPmATxNg0MPtysQVQ9PYHvFzvzqWl
 gQyqgR5hpaoKPqBpsiydgn0fJ0PhxJ31DNuSyLDckURYL8Rk5Dp03QOTTlENm0UtmXmP
 yXAfQhq0LGA6uoWgA1COfV9wcqB8pTLGM50Fke6vMsJSzx4RbV7+uqtobE3a9zazx8JS
 9T2mocDsMu6XikgO5MHXHjDry6c6FLqVjhrnLHSlavm4rMqoz06NcJ/oO3MgTFSUTUYJ
 EmPQ==
X-Gm-Message-State: AOJu0Ywo9GLn+5xQcDXNsTD1QKQr5rb8qnBvNafQRSZ1iwzjPsBNecL/
 6cNbY7A2fL3CFwVTmHKreovmLBqpeaLjra9cak2C1iUSBPXcKgRJnBikUBmwnh9m
X-Gm-Gg: ASbGnctqgCb9lJINvXkUTLqvfIq3C8kDsyDWVCRGP7DBwXLeRrdji6cqibU9dWLyWFg
 YEiSWNx1jyzsolm9F1SovOxKo35gWH5nXRndJkbqNp1N86etAs1L+MthGyvPw2Xvyqt0Mp2VBtf
 rExSCC9vNUusj4RFFBkKZN8QMY36qGgcMnSKp/H0XRk9Bj9jZCHuljo+wXn/hgIONAMUkYyOcdx
 8/uExG040EdYyafBhHLo4Uu7WEHUjt0Q+L2qp90+fHD6QSHzjl7HFcEbZl0SOUowlPgXKFH8D/S
 BsWgl6YXsFv4tMwiL/X/jOmBuxFHD4U/9Wd2Tc2e5xIXLSM/rkhY8Zc/1HO4K7gX+HlspkSmwTP
 BcL7F70CjP51yzID8OeCWV3AxSTt8pra3uspI+TA5MxnwiheejfLKYOPqw0XsV/vFhIZme2MOe0
 6SNG6f6QAB2w==
X-Google-Smtp-Source: AGHT+IGG+nsi/E9NiAX227qF6iRpImKAaXHtcmb9B3LFWrW+ARV62dvgl+mp7rGRj7Ntq/8sbzOqNQ==
X-Received: by 2002:a05:6e02:19cf:b0:3ec:6e58:beb5 with SMTP id
 e9e14a558f8ab-3ec6e58c207mr77724755ab.3.1756168119767; 
 Mon, 25 Aug 2025 17:28:39 -0700 (PDT)
Received: from a9342.home.local (204-144-198-4.cgn.imoncommunications.net.
 [204.144.198.4]) by smtp.gmail.com with ESMTPSA id
 ca18e2360f4ac-886cf7a8c82sm460611939f.16.2025.08.25.17.28.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 25 Aug 2025 17:28:38 -0700 (PDT)
To: grub-devel@gnu.org
Subject: [PATCH v2 3/3] tests: Support Changed mkfs.ext2 Behavior for -r Flag
Date: Mon, 25 Aug 2025 19:28:26 -0500
Message-Id: <20250826002826.51477-4-adhamilt@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20250826002826.51477-1-adhamilt@gmail.com>
References: <20250826002826.51477-1-adhamilt@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::135;
 envelope-from=adhamilt@gmail.com; helo=mail-il1-x135.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 T_SPF_TEMPERROR=0.01 autolearn=ham autolearn_force=no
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
From: Andrew Hamilton via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Andrew Hamilton <adhamilt@gmail.com>, daniel.kiper@oracle.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

Q29ycmVjdCBudWlzYW5jZSBleHQyMzRfdGVzdCBmYWlsdXJlIG9uIG5ld2VyIExpbnV4CmRpc3Ry
b3MuCgpSZWNlbnRseSwgdGhlIG1rZnMuZXh0MiB1dGlsaXR5IHJlbW92ZWQgc3VwcG9ydCBmb3Ig
dGhlCi1yIGZsYWcgdG8gc3BlY2lmeSBvbGQgKHZlcnNpb24gMCkgZm9ybWF0cyBvZiBleHQyLiBB
Cm5ldyBmbGFnIHdhcyBhZGRlZCB0byBhbGxvdyB0aGUgc2FtZSBiZWhhdmlvci4gU3VwcG9ydApi
b3RoIHdheXMgb2Ygc3BlY2lmeWluZyB2ZXJzaW9uIDAgZXh0MiBmaWxlIHN5c3RlbXMKd2hlbiB0
ZXN0aW5nIGV4dDIgaW4gR1JVQi4KClNpZ25lZC1vZmYtYnk6IEFuZHJldyBIYW1pbHRvbiA8YWRo
YW1pbHRAZ21haWwuY29tPgotLS0KIHRlc3RzL3V0aWwvZ3J1Yi1mcy10ZXN0ZXIuaW4gfCA2ICsr
KysrLQogMSBmaWxlIGNoYW5nZWQsIDUgaW5zZXJ0aW9ucygrKSwgMSBkZWxldGlvbigtKQoKZGlm
ZiAtLWdpdCBhL3Rlc3RzL3V0aWwvZ3J1Yi1mcy10ZXN0ZXIuaW4gYi90ZXN0cy91dGlsL2dydWIt
ZnMtdGVzdGVyLmluCmluZGV4IDIzZjcyZGQzNS4uYzRhZjE2ZDUxIDEwMDY0NAotLS0gYS90ZXN0
cy91dGlsL2dydWItZnMtdGVzdGVyLmluCisrKyBiL3Rlc3RzL3V0aWwvZ3J1Yi1mcy10ZXN0ZXIu
aW4KQEAgLTg3NCw3ICs4NzQsMTEgQEAgZm9yIExPR1NFQ1NJWkUgaW4gJChyYW5nZSAiJE1JTkxP
R1NFQ1NJWkUiICIkTUFYTE9HU0VDU0laRSIgMSk7IGRvCiAJCXhuaWxmczIpCiAJCSAgICAibWtm
cy5uaWxmczIiIC1MICIkRlNMQUJFTCIgLWIgJEJMS1NJWkUgIC1xICIke01PVU5UREVWSUNFfSIg
OzsKIAkJeGV4dDJfb2xkKQotCQkgICAgTUtFMkZTX0RFVklDRV9TRUNUU0laRT0kU0VDU0laRSAi
bWtmcy5leHQyIiAtciAwIC1iICRCTEtTSVpFIC1MICIkRlNMQUJFTCIgLXEgIiR7TU9VTlRERVZJ
Q0V9IgorCQkgICAgaWYgIm1rZnMuZXh0MiIgLXIgMCAyPiYxIHwgZ3JlcCAtRiAidGhlIC1yIG9w
dGlvbiBoYXMgYmVlbiByZW1vdmVkIjsgdGhlbgorCQkJTUtFMkZTX0RFVklDRV9TRUNUU0laRT0k
U0VDU0laRSAibWtmcy5leHQyIiAtRSByZXZpc2lvbj0wIC1iICRCTEtTSVpFIC1MICIkRlNMQUJF
TCIgLXEgIiR7TU9VTlRERVZJQ0V9IgorCQkgICAgZWxzZQorCQkJTUtFMkZTX0RFVklDRV9TRUNU
U0laRT0kU0VDU0laRSAibWtmcy5leHQyIiAtciAwIC1iICRCTEtTSVpFIC1MICIkRlNMQUJFTCIg
LXEgIiR7TU9VTlRERVZJQ0V9IgorCQkgICAgZmkKIAkJICAgIE1PVU5URlM9ZXh0MgogCQkgICAg
OzsKIAkJeGV4dDRfbWV0YWJnKQotLSAKMi4zOS41CgoKX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZl
bEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2
ZWwK
