Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 3B3ADC4332F
	for <grub-devel@archiver.kernel.org>; Mon, 11 Dec 2023 19:28:55 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rClxB-0003Iq-QD; Mon, 11 Dec 2023 14:28:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1rClx8-0003G5-Ee
 for grub-devel@gnu.org; Mon, 11 Dec 2023 14:28:31 -0500
Received: from mail-pf1-x432.google.com ([2607:f8b0:4864:20::432])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1rClx6-0000Gx-MC
 for grub-devel@gnu.org; Mon, 11 Dec 2023 14:28:30 -0500
Received: by mail-pf1-x432.google.com with SMTP id
 d2e1a72fcca58-6ce939ecfc2so4169735b3a.2
 for <grub-devel@gnu.org>; Mon, 11 Dec 2023 11:28:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1702322907;
 x=1702927707; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=sXvjszc/dBlBnyiMO1JH7nxk7sCiT3tHSVHKpL5HL8o=;
 b=eavwwlJhP7pYq+Ua7/QcKy1sjaK22MZVpX6od/vs2H+IBa1OFqib8Qo2VeIiM4kk/M
 yUe4RH7Bzy3H3CbuyIbPLiwUA4xCtQCwcIyhmsESfpZdH9nGeVqY8ZWcq2k+iWsYj1CV
 qh1XXNnkr5sqEDAA0TC8MvoS0nh/9WVlbCZ2t9lpvB1HLvVW39AqeoHqVIBxc7UeTo3G
 UolQ8YjszSPPCTMOtWglGgvxQPigQ3QQ3wYJ8czIWEsgHaW0jcKrKBut90OyE9rkcep9
 xfXeD6OswMv6B+JN9dNs6Oc5nPujprh91zb+sP68JJN9BbZj6uWN984g6S1SKAz3359g
 EHRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1702322907; x=1702927707;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=sXvjszc/dBlBnyiMO1JH7nxk7sCiT3tHSVHKpL5HL8o=;
 b=N55nwi6J993l0WFAH5DTB0OXYxJnNq8kCUjvJ7bP2zJdR1/CNgLXynw4U3lLjmUl3x
 0R0wUSMFUb09BtX8Wolv+kEij14JUeudOfWVywBFq9QPwj3K3Z1j3XEjM66RS2CiE1Wd
 OpzNIw/0fjMilwsAOTuDAgALh4BeiPLqJFPF4PP2QARRqGw9ZDtaolc/f2jzHrSuqbvO
 OP+mEfV5+lHAkWEXXMbOvlO960eKFqlIAkGYCKFpW9nBgiDRAQfhCUgpkHR8HyfTETVH
 /WlxQaOCQpTURjH8qs4AbCGIdowrjjrFY70/uS7ZPXOZ/+hgbraugXb/WT2mIyv8Dw9T
 /SGA==
X-Gm-Message-State: AOJu0Ywy1FwQWG6KmK8MrTT8h8UgcLktCSCBeyf1ULZihSZ/m5cIQnst
 j0A4CjnWcndIgeymGQQEpBIsO74k1RimKo1MFy0=
X-Google-Smtp-Source: AGHT+IFgY364fM+G3TGWjpTH52yPQeeDpkVBu/gB6l6WpgL98QDKqLQX8JmKWLRiBofrPJjyxG5XDg==
X-Received: by 2002:a05:6a20:b927:b0:187:a119:908f with SMTP id
 fe39-20020a056a20b92700b00187a119908fmr5131462pzb.3.1702322906700; 
 Mon, 11 Dec 2023 11:28:26 -0800 (PST)
Received: from localhost.localdomain ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 v5-20020a17090a778500b0028098225450sm8773679pjk.1.2023.12.11.11.28.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 11 Dec 2023 11:28:26 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: The development of GNU GRUB <grub-devel@gnu.org>,
 Daniel Kiper <dkiper@net-space.pl>
Cc: Heinrich Schuchardt <xypron.glpk@gmx.de>,
 Dimitri John Ledkov <dimitri.ledkov@canonical.com>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH v2 3/3] efi: Add support for reproducible builds
Date: Mon, 11 Dec 2023 13:27:50 -0600
Message-Id: <c38fa7791697e1610a4a733d24c89453619cbf1b.1702321396.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1702321396.git.development@efficientek.com>
References: <cover.1702321396.git.development@efficientek.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::432;
 envelope-from=development@efficientek.com; helo=mail-pf1-x432.google.com
X-Spam_score_int: 14
X-Spam_score: 1.4
X-Spam_bar: +
X-Spam_report: (1.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1, DKIM_VALID=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_SBL_CSS=3.335, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=no autolearn_force=no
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

SGF2aW5nIHJhbmRvbWx5IGdlbmVyYXRlZCBieXRlcyBpbiB0aGUgYmluYXJ5IG91dHB1dCBicmVh
a3MgcmVwcm9kdWNpYmxlCmJ1aWxkcy4gU2luY2UgYnVpbGQgdGltZXN0YW1wcyBhcmUgdXN1YWxs
eSB0aGUgc291cmNlIG9mIGlycmVwcm9kdWNpYmlsaXR5CnRoZXJlIGlzIGEgc3RhbmRhcmQgd2hp
Y2ggZGVmaW5lcyBhbiBlbnZpcm9ubWVudCB2YXJpYWJsZSBTT1VSQ0VfREFURV9FUE9DSAp0byBi
ZSB1c2VkIHdoZW4gc2V0IGZvciBidWlsZCB0aW1lc3RhbXBzLiBBY2NvcmRpbmcgdG8gdGhlIHN0
YW5kYXJkWzFdLCB0aGUKdmFsdWUgb2YgU09VUkNFX0RBVEVfRVBPQ0ggaXMgYSBiYXNlLTEwIGlu
dGVnZXIgb2YgdGhlIG51bWJlciBvZiBzZWNvbmRzCnNpbmNlIHRoZSBVTklYIGVwb2NoLiBDdXJy
ZW50bHksIHRoaXMgaXMgYSAxMCBkaWdpdCBudW1iZXIgdGhhdCBmaXRzIGludG8KMzItYml0cywg
YnV0IHdpbGwgbm90IHNob3J0bHkgYWZ0ZXIgdGhlIHllYXIgMjEwMC4gU28gdG8gYmUgZnV0dXJl
LXByb29mCm9ubHkgdXNlIHRoZSBsZWFzdCBzaWduaWZpY2FudCAzMi1iaXRzLiBPbiA2NC1iaXQg
YXJjaGl0ZWN0dXJlcywgd2hlcmUgdGhlCmNhbmFyeSBpcyBhbHNvIDY0LWJpdHMsIHRoZXJlIGlz
IGFuIGV4dHJhIDMyLWJpdHMgdGhhdCBjYW4gYmUgZmlsbGVkIHRvCnByb3ZpZGUgbW9yZSBlbnRy
b3B5LiBUaGUgZmlyc3QgYnl0ZSBpcyBudWxsIHRvIGZpbHRlciBvdXQgc3RyaW5nIGJ1ZmZlcgpv
dmVyZmxvdyBhdHRhY2tzIGFuZCB0aGUgcmVtYWluaW5nIDI0LWJpdHMgYXJlIHNldCB0byBzdGF0
aWMgcmFuZG9tIGJ5dGVzLgoKWzFdIGh0dHBzOi8vcmVwcm9kdWNpYmxlLWJ1aWxkcy5vcmcvc3Bl
Y3Mvc291cmNlLWRhdGUtZXBvY2gKClNpZ25lZC1vZmYtYnk6IEdsZW5uIFdhc2hidXJuIDxkZXZl
bG9wbWVudEBlZmZpY2llbnRlay5jb20+Ci0tLQogY29uZmlndXJlLmFjIHwgNCArKystCiAxIGZp
bGUgY2hhbmdlZCwgMyBpbnNlcnRpb25zKCspLCAxIGRlbGV0aW9uKC0pCgpkaWZmIC0tZ2l0IGEv
Y29uZmlndXJlLmFjIGIvY29uZmlndXJlLmFjCmluZGV4IDc4OGY1ZjMyMDZmMS4uM2QzMjZiODcy
NWYyIDEwMDY0NAotLS0gYS9jb25maWd1cmUuYWMKKysrIGIvY29uZmlndXJlLmFjCkBAIC0xNDM5
LDcgKzE0MzksOSBAQCBlbHNlCiAgIGZpCiAgIFRBUkdFVF9DUFBGTEFHUz0iJFRBUkdFVF9DUFBG
TEFHUyAtREdSVUJfU1RBQ0tfUFJPVEVDVE9SPTEiCiAKLSAgaWYgdGVzdCAtciAvZGV2L3VyYW5k
b207IHRoZW4KKyAgaWYgdGVzdCAtbiAiJFNPVVJDRV9EQVRFX0VQT0NIIjsgdGhlbgorICAgICBH
UlVCX1NUQUNLX1BST1RFQ1RPUl9JTklUPSIweDAwZjJiN2UyJChwcmludGYgIiV4IiAiJFNPVVJD
RV9EQVRFX0VQT0NIIiB8IHNlZCAncy8uKlwoLi4uLi4uLi5cKSQvXDEvJykiCisgIGVsaWYgdGVz
dCAtciAvZGV2L3VyYW5kb207IHRoZW4KICAgICAgIyBHZW5lcmF0ZSB0aGUgOCBieXRlIHN0YWNr
IHByb3RlY3RvciBjYW5hcnkgYXQgYnVpbGQgdGltZSBpZiAvZGV2L3VyYW5kb20KICAgICAgIyBp
cyBhYmxlIHRvIGJlIHJlYWQuIFRoZSBmaXJzdCBieXRlIHNob3VsZCBiZSBOVUxMIHRvIGZpbHRl
ciBvdXQgc3RyaW5nCiAgICAgICMgYnVmZmVyIG92ZXJmbG93IGF0dGFja3MuCi0tIAoyLjM0LjEK
CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRl
dmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3Jn
L21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
