Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 8FC74CE7AF4
	for <grub-devel@archiver.kernel.org>; Fri,  6 Sep 2024 09:14:42 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1smV1g-0007jz-G7; Fri, 06 Sep 2024 05:13:08 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1smV1f-0007fw-Bh
 for grub-devel@gnu.org; Fri, 06 Sep 2024 05:13:07 -0400
Received: from mail-lj1-x235.google.com ([2a00:1450:4864:20::235])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1smV1d-0002rT-F2
 for grub-devel@gnu.org; Fri, 06 Sep 2024 05:13:07 -0400
Received: by mail-lj1-x235.google.com with SMTP id
 38308e7fff4ca-2f75129b3a3so8601681fa.2
 for <grub-devel@gnu.org>; Fri, 06 Sep 2024 02:13:04 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1725613983; x=1726218783; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=7gW0uozEmDrToGFozlsfqa0PdTUMika/QW5u1iXFfFA=;
 b=BOrXVtUdBZgnhqdM6yhlQvj0+dggCKS4rcallvaPcPczZzH5UDBUriNO8xLve7NsDB
 LUnbhoZxZa/Q/p4bAtvX5t7Vy/tIeyakkNPU8qqzs79ZAjG5luo3HxgNQkxFDxWjAX2s
 uMo3hR7GH98bmasKhQMojCUARc4xAYiA+mgot9PQ4qysnva+olt1dAX9ti4Uh+6xk7Bh
 RjiHCNFNp2CFQ1wYfRphXkdyE4C8yfYFfToafF1ERgZhiJCtY6c6hfcXUw9R4ECIe4MT
 qbFOHbv+tchZlgWTKGiTlMCTJqGKMswMCm8q6pmbKltGz55knHSFhTaaXBBCkp9SpNtG
 0eEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1725613983; x=1726218783;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=7gW0uozEmDrToGFozlsfqa0PdTUMika/QW5u1iXFfFA=;
 b=K9WkjrOhclNKSkKo9sbNv4VIy2c6C6XlwcA5BZoxJXQ1Chucgr38zAVLRoWfFT+MHy
 4H/96FYz8u3BRcKMr3pySWeDafiy8oyD3mzUR6sh9jpEF/AAFzzr1kjbRJf67xI2bEKA
 +lLff73guO4D0WpJ1ON9QGKpcC30xVOum1JqRjY8DlaaoObXuuJMDaK2D70krDeV4H+V
 nqSITno7dFfQBw2f/p3038qNb6O0mghglAQofM7Utv5bf+pH0eyY9RwN/m7MLQs9oSto
 /pJ2E8C+cKQrnlPtYT3bzz8MHAP+7ry7n1WLiUVuv2bOEtDrr1c+kt+ViL5wskSBnBWf
 W0oQ==
X-Gm-Message-State: AOJu0YzAY2E0vSf5pm45wfBgYwVggQmnbvNUI+I1VwxW2v4fPGIeQIM0
 lot0z9j1aR/O6MjIvJghXIWVSQqexx+ldkKt/t/b5xsb4Pe3BW1+Ush1EZoIUF2Ovp1LEZevrkE
 wTHI=
X-Google-Smtp-Source: AGHT+IGwiNcYAhXpY6OKwloO46itq9L0tmwMV1bk4Las0zOUln4/U/GSv3unJ2ExKeuFBw7/zK+mxQ==
X-Received: by 2002:a2e:bc0c:0:b0:2ee:7a54:3b08 with SMTP id
 38308e7fff4ca-2f751eb2391mr12288331fa.3.1725613983109; 
 Fri, 06 Sep 2024 02:13:03 -0700 (PDT)
Received: from localhost (111-240-140-134.dynamic-ip.hinet.net.
 [111.240.140.134]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-206ae913a8fsm39679975ad.36.2024.09.06.02.13.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 06 Sep 2024 02:13:02 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v19 32/33] cryptodisk: Document the '-P' option
Date: Fri,  6 Sep 2024 17:11:24 +0800
Message-Id: <20240906091125.11570-33-glin@suse.com>
X-Mailer: git-send-email 2.35.3
In-Reply-To: <20240906091125.11570-1-glin@suse.com>
References: <20240906091125.11570-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::235;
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
Cc: Gary Lin <glin@suse.com>, Daniel Kiper <daniel.kiper@oracle.com>,
 Hernan Gatta <hegatta@linux.microsoft.com>, Daniel Axtens <dja@axtens.net>,
 shkhisti@microsoft.com, jaskaran.khurana@microsoft.com,
 christopher.co@microsoft.com, daniel.mihai@microsoft.com, jaredz@redhat.com,
 development@efficientek.com, jejb@linux.ibm.com, mchang@suse.com,
 patrick.colp@oracle.com, Stefan Berger <stefanb@linux.ibm.com>,
 Vladimir Serbinenko <phcoder@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

VGhlICctUCcgb3B0aW9uIGlzIGludHJvZHVjZWQgdG8gc3VwcG9ydCB0aGUga2V5IHByb3RlY3Rv
cnMgZnJhbWV3b3JrLgpUaGlzIGNvbW1pdCBhZGRzIHRoZSBuZXcgb3B0aW9uIHRvIHRoZSBHUlVC
IG1hbnVhbC4KClNpZ25lZC1vZmYtYnk6IEdhcnkgTGluIDxnbGluQHN1c2UuY29tPgotLS0KIGRv
Y3MvZ3J1Yi50ZXhpIHwgNSArKystLQogMSBmaWxlIGNoYW5nZWQsIDMgaW5zZXJ0aW9ucygrKSwg
MiBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQgYS9kb2NzL2dydWIudGV4aSBiL2RvY3MvZ3J1Yi50
ZXhpCmluZGV4IDJlYTZjNTZkMS4uM2U2ZjYwMmIyIDEwMDY0NAotLS0gYS9kb2NzL2dydWIudGV4
aQorKysgYi9kb2NzL2dydWIudGV4aQpAQCAtNjY5NSwxMyArNjY5NSwxNCBAQCBBbGlhcyBmb3Ig
QGNvZGV7aGFzaHN1bSAtLWhhc2ggY3JjMzIgYXJnIEBkb3Rze319LiBTZWUgY29tbWFuZCBAY29t
bWFuZHtoYXNoc3VtfQogQG5vZGUgY3J5cHRvbW91bnQKIEBzdWJzZWN0aW9uIGNyeXB0b21vdW50
CiAKLUBkZWZmbiBDb21tYW5kIGNyeXB0b21vdW50IFsgW0BvcHRpb257LXB9IHBhc3N3b3JkXSB8
IFtAb3B0aW9uey1rfSBrZXlmaWxlIFtAb3B0aW9uey1PfSBrZXlvZmZzZXRdIFtAb3B0aW9uey1T
fSBrZXlzaXplXSBdIF0gW0BvcHRpb257LUh9IGZpbGVdIGRldmljZXxAb3B0aW9uey11fSB1dWlk
fEBvcHRpb257LWF9fEBvcHRpb257LWJ9CitAZGVmZm4gQ29tbWFuZCBjcnlwdG9tb3VudCBbIFtA
b3B0aW9uey1wfSBwYXNzd29yZF0gfCBbQG9wdGlvbnsta30ga2V5ZmlsZSBbQG9wdGlvbnstT30g
a2V5b2Zmc2V0XSBbQG9wdGlvbnstU30ga2V5c2l6ZV0gXSB8IFtAb3B0aW9uey1QfSBwcm90ZWN0
b3JdIF0gW0BvcHRpb257LUh9IGZpbGVdIGRldmljZXxAb3B0aW9uey11fSB1dWlkfEBvcHRpb257
LWF9fEBvcHRpb257LWJ9CiBTZXR1cCBhY2Nlc3MgdG8gZW5jcnlwdGVkIGRldmljZS4gQSBwYXNz
cGhyYXNlIHdpbGwgYmUgcmVxdWVzdGVkIGludGVyYWN0aXZlbHksCiBpZiBuZWl0aGVyIHRoZSBA
b3B0aW9uey1wfSBub3IgQG9wdGlvbnsta30gb3B0aW9ucyBhcmUgZ2l2ZW4uIFRoZSBvcHRpb24K
IEBvcHRpb257LXB9IGNhbiBiZSB1c2VkIHRvIHN1cHBseSBhIHBhc3NwaHJhc2UgKHVzZWZ1bCBm
b3Igc2NyaXB0cykuCiBBbHRlcm5hdGl2ZWx5IHRoZSBAb3B0aW9uey1rfSBvcHRpb24gY2FuIGJl
IHVzZWQgdG8gc3VwcGx5IGEga2V5ZmlsZSB3aXRoCiBvcHRpb25zIEBvcHRpb257LU99IGFuZCBA
b3B0aW9uey1TfSBvcHRpb25hbGx5IHN1cHBseWluZyB0aGUgb2Zmc2V0IGFuZCBzaXplLAotcmVz
cGVjdGl2ZWx5LCBvZiB0aGUga2V5IGRhdGEgaW4gdGhlIGdpdmVuIGtleSBmaWxlLiBUaGUgQG9w
dGlvbnstSH0gb3B0aW9ucyBjYW4KK3Jlc3BlY3RpdmVseSwgb2YgdGhlIGtleSBkYXRhIGluIHRo
ZSBnaXZlbiBrZXkgZmlsZS4gVGhlIEBvcHRpb257LVB9IG9wdGlvbiBjYW4KK2JlIHVzZWQgdG8g
cmV0cmlldmUgdGhlIGtleSBmcm9tIGEga2V5IHByb3RlY3Rvci4gVGhlIEBvcHRpb257LUh9IG9w
dGlvbnMgY2FuCiBiZSB1c2VkIHRvIHN1cHBseSBjcnlwdG9tb3VudCBiYWNrZW5kcyB3aXRoIGFu
IGFsdGVybmF0aXZlIGhlYWRlciBmaWxlIChha2EKIGRldGFjaGVkIGhlYWRlcikuIE5vdCBhbGwg
YmFja2VuZHMgaGF2ZSBoZWFkZXJzIG5vciBzdXBwb3J0IGFsdGVybmF0aXZlIGhlYWRlcgogZmls
ZXMgKGN1cnJlbnRseSBvbmx5IExVS1MxIGFuZCBMVUtTMiBzdXBwb3J0IHRoZW0pLgotLSAKMi4z
NS4zCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1
Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251
Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
