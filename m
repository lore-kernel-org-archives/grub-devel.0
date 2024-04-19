Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E211FC4345F
	for <grub-devel@archiver.kernel.org>; Fri, 19 Apr 2024 08:32:37 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rxjfP-0000pt-85; Fri, 19 Apr 2024 04:32:19 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1rxjel-0000jX-2q
 for grub-devel@gnu.org; Fri, 19 Apr 2024 04:31:39 -0400
Received: from mail-wm1-x32c.google.com ([2a00:1450:4864:20::32c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1rxjej-0003lh-2s
 for grub-devel@gnu.org; Fri, 19 Apr 2024 04:31:38 -0400
Received: by mail-wm1-x32c.google.com with SMTP id
 5b1f17b1804b1-418c2bf2f15so14859485e9.3
 for <grub-devel@gnu.org>; Fri, 19 Apr 2024 01:31:36 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1713515495; x=1714120295; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=DjYBXnVffwX6JNTdL/IS/gAtfJ0yGeM/m1ioHe4Y6Wk=;
 b=UjS7YQqItQozRG3J74/66ILeO+LshZfbxn/WomuOavCIInQNccs0YZ5mZj/yWV4g9G
 8VZzMYcRDPPrH43IAwyEmHnGxAhnPiBoJ4B0OXhE6VA16uGJP7olPrhUtVroQF0sf0VA
 1bQntrG3q63afyoxovznT5mDTsahs+W8s2P3m0b1w+mkPLPNS0OFIQb9XVNKuYbD3sH6
 VI8ZF1RlxHBxHXjIZhu9FxEkdKF/sEb9BlcXJA7ewG54fDwCJXaGOUGuzk/vZYByrW1j
 JySGxmX0y8pOBGSxMhbcxahOMJeL4G91S4QeORjeP+6m4ElgU75Nhqpn9BeKKESRYW90
 2bWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1713515495; x=1714120295;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=DjYBXnVffwX6JNTdL/IS/gAtfJ0yGeM/m1ioHe4Y6Wk=;
 b=ahyZlzWdTGbcwFQXhC784qRftfagnLYUg7q3OxfR/yjqZU9xcPp2HdbxKZMfVhfdez
 GGss7AtrZTRAyMPPr+fWvtyG2QlLsJUe5FfP88yOy8AoDNOLUJ62TN3pJ1msV3QVV5mJ
 OyRvVCMIYLH+SbLUZuZt/JmrO71+VsTABzT88R1W7ga2Etatp9pSDXdKwP0ed4r5JTBW
 +JW5cMgTm1aEgF4rlzjjWtQ4L5GAe4buFx1xHna3Nxv49Sw9uNAHMYTCykTyTcyhi+kZ
 UY85hONlYzDjpZG/HqOawnDTzzWaj/B993iOugZMpQk4RzN/NFMol3o7Wr8pmKTZdbdZ
 cqog==
X-Gm-Message-State: AOJu0Yz+a/oeD5Q5G9BVDf8QHJf5fpj3oCVyAlePgXd4YHJwcJYtZcgQ
 q1nG6Sz712w3AwlV6h+ujTkeM3pftcSBSl/CFsp7+ONTwTPp71CybO0Psx3/06wYmJju2n1QeJ4
 4
X-Google-Smtp-Source: AGHT+IElFFYxFRgEy/ZSjTl62a7AHCPggO/0qlB0xSyYeCUuMt2dRvi577KYusGsuUZrNm6o8EctLg==
X-Received: by 2002:a05:600c:4ed2:b0:418:16c3:499 with SMTP id
 g18-20020a05600c4ed200b0041816c30499mr838410wmq.37.1713515495418; 
 Fri, 19 Apr 2024 01:31:35 -0700 (PDT)
Received: from localhost (111-240-132-174.dynamic-ip.hinet.net.
 [111.240.132.174]) by smtp.gmail.com with ESMTPSA id
 fj4-20020a05600c0c8400b004163321790esm5620206wmb.19.2024.04.19.01.31.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 19 Apr 2024 01:31:35 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v12 05/20] libtasn1: fix the potential buffer overrun
Date: Fri, 19 Apr 2024 16:30:49 +0800
Message-Id: <20240419083104.22350-6-glin@suse.com>
X-Mailer: git-send-email 2.35.3
In-Reply-To: <20240419083104.22350-1-glin@suse.com>
References: <20240419083104.22350-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: permerror client-ip=2a00:1450:4864:20::32c;
 envelope-from=glin@suse.com; helo=mail-wm1-x32c.google.com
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
From: Gary Lin via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Gary Lin <glin@suse.com>, Hernan Gatta <hegatta@linux.microsoft.com>,
 Daniel Axtens <dja@axtens.net>, Daniel Kiper <daniel.kiper@oracle.com>,
 shkhisti@microsoft.com, jaskaran.khurana@microsoft.com,
 christopher.co@microsoft.com, daniel.mihai@microsoft.com, jaredz@redhat.com,
 development@efficientek.com, jejb@linux.ibm.com, mchang@suse.com,
 patrick.colp@oracle.com, Stefan Berger <stefanb@linux.ibm.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

SW4gX2FzbjFfdGFnX2RlcigpLCB0aGUgZmlyc3Qgd2hpbGUgbG9vcCBmb3IgdGhlIGxvbmcgZm9y
bSBtYXkgZW5kIHVwCndpdGggYSAnaycgdmFsdWUgd2l0aCAnQVNOMV9NQVhfVEFHX1NJWkUnIGFu
ZCBjYXVzZSB0aGUgYnVmZmVyIG92ZXJydW4KaW4gdGhlIHNlY29uZCB3aGlsZSBsb29wLiBUaGlz
IGNvbW1pdCB0d2Vha3MgdGhlIGNvbmRpdGlvbmFsIGNoZWNrIHRvCmF2b2lkIHByb2R1Y2luZyBh
IHRvbyBsYXJnZSAnaycuCgpUaGlzIGlzIGEgcXVpY2sgZml4IGFuZCBtYXkgZGlmZmVyIGZyb20g
dGhlIG9mZmljaWFsIHVwc3RyZWFtIGZpeC4KCmxpYnRhc24xIGlzc3VlOiBodHRwczovL2dpdGxh
Yi5jb20vZ251dGxzL2xpYnRhc24xLy0vaXNzdWVzLzQ5CgpTaWduZWQtb2ZmLWJ5OiBHYXJ5IExp
biA8Z2xpbkBzdXNlLmNvbT4KLS0tCiBncnViLWNvcmUvbGliL2xpYnRhc24xL2xpYi9jb2Rpbmcu
YyB8IDIgKy0KIDEgZmlsZSBjaGFuZ2VkLCAxIGluc2VydGlvbigrKSwgMSBkZWxldGlvbigtKQoK
ZGlmZiAtLWdpdCBhL2dydWItY29yZS9saWIvbGlidGFzbjEvbGliL2NvZGluZy5jIGIvZ3J1Yi1j
b3JlL2xpYi9saWJ0YXNuMS9saWIvY29kaW5nLmMKaW5kZXggNWQwM2JjYTlkLi4wNDU4ODI5YTUg
MTAwNjQ0Ci0tLSBhL2dydWItY29yZS9saWIvbGlidGFzbjEvbGliL2NvZGluZy5jCisrKyBiL2dy
dWItY29yZS9saWIvbGlidGFzbjEvbGliL2NvZGluZy5jCkBAIC0xNDMsNyArMTQzLDcgQEAgX2Fz
bjFfdGFnX2RlciAodW5zaWduZWQgY2hhciBjbGFzcywgdW5zaWduZWQgaW50IHRhZ192YWx1ZSwK
IAkgIHRlbXBbaysrXSA9IHRhZ192YWx1ZSAmIDB4N0Y7CiAJICB0YWdfdmFsdWUgPj49IDc7CiAK
LQkgIGlmIChrID4gQVNOMV9NQVhfVEFHX1NJWkUgLSAxKQorCSAgaWYgKGsgPj0gQVNOMV9NQVhf
VEFHX1NJWkUgLSAxKQogCSAgICBicmVhazsJCS8qIHdpbGwgbm90IGVuY29kZSBsYXJnZXIgdGFn
cyAqLwogCX0KICAgICAgICphbnNfbGVuID0gayArIDE7Ci0tIAoyLjM1LjMKCgpfX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcg
bGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlz
dGluZm8vZ3J1Yi1kZXZlbAo=
