Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A4460E7718B
	for <grub-devel@archiver.kernel.org>; Thu, 19 Dec 2024 08:13:43 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tOBeD-0001zo-OZ; Thu, 19 Dec 2024 03:12:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1tOBeB-0001yi-FA
 for grub-devel@gnu.org; Thu, 19 Dec 2024 03:12:39 -0500
Received: from mail-wr1-x430.google.com ([2a00:1450:4864:20::430])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1tOBe9-0008Ux-B9
 for grub-devel@gnu.org; Thu, 19 Dec 2024 03:12:39 -0500
Received: by mail-wr1-x430.google.com with SMTP id
 ffacd0b85a97d-386329da1d9so213031f8f.1
 for <grub-devel@gnu.org>; Thu, 19 Dec 2024 00:12:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1734595953; x=1735200753; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=rCqvUqECXuaMo+LQiWk1lH+cOrNnaeBIvDcSjkcBSTs=;
 b=MRmbzKkyVXJtWBUbO3dxe7tWq5IVS8oRdd/dt/hMqNX+6EGJ25AzG5ZsUbdHxewZB+
 RcIjg8j+9S/zq3Lh6wNAX1ADvQl+DQCYLJfnne8mCfItnQNhAdVSddcq/GuVsHGJXR5f
 5umWIjULsHt2KSN3Ujho+K6lDdeekNdBxJb0tfOPaf07twupGUNuig7RDNkQRLGtC8HB
 oCrz+y0t+QlwPfTuFU02NT1MKxo6Wv3+LxEP1aJ5LZIsu7IgTimgH7ARmLsmBthDqg5B
 9NKya0OAqGMopzB8YkGG+wyFtkx0hv3UAyytFWCAQQQrTLPoeP69cTpmUxLNDkE//LT/
 b4bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1734595953; x=1735200753;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=rCqvUqECXuaMo+LQiWk1lH+cOrNnaeBIvDcSjkcBSTs=;
 b=KNWwvTyLL/U4KuCCFhqTNffM9WKbcV7e5/xKCK9T25Zpy86iIkBkKUr3uZ/2bIkh5S
 AoEgIU9tbdMmbVv+l1b2l0Q+BXOXPDPFLfTM2Ep2k1ZiwJzS+DlbJZAcLtjGsyGSogRn
 AUTf9ACM+YhKVIfS5AYF546TzcWzdjtFqcm2vYYAyjNE02S5PFlsPchWNm3prOlNvZek
 yCEAcOHuKr9kf5R2xUDMgNowMUqTEHWvAnDptHlXSuKsx2Ux3+04Z8P6uvxmdlB8gXgG
 YC9aQ7Yk/Ymzp1E6i1R0vhIvCfOnGFzyf3+fboxHwB3jZDY6hK9B7UxOpzvRfyBa7DRz
 HeOQ==
X-Gm-Message-State: AOJu0YzwktiM7sssO8fkO8dj8VyHgE8fPfdHq0UBRyL3qAlokvkxgjpf
 9mVOnPl4NGo5MwfLUKTOcCTEgkveeadDmrrBu5pyM15ge1sI3Z3IKw7cYRtJarmXQaAV538q1zs
 K
X-Gm-Gg: ASbGnct8UIX0R9eDHkvHlg4zdy8r+pn4Zq/iSdex01UyntLJo+3/jWnqzMn0meXoTZd
 b3GfsFbcBLemoauZ93vtCehP6ZjA3N3ZljmuPf1Wri1Th/y3Vt+ehs59+fXmCif2Gi7nUvhFhsI
 MguhmjiTZpuAIjLXsISmPNcwExR+YygUoVyohiRy1PUPKrdP8wRLg8aURI2H953+t1kUgMjOxms
 grGhwGKMOMTSDbDXj1Xrpnp2yO14oIbZd9po6Qs2e+p0RvTyLU2h8jMpfUUVaZfhr2+PWC+KnA0
 469XFXPX
X-Google-Smtp-Source: AGHT+IH6wXdUpT8Qk5EcDlkrkBRnC6VtxOLUHwUl7WSOcYlVpgiF8YEJsfURBltQ8GegyGvdRer3lQ==
X-Received: by 2002:a5d:47a9:0:b0:386:32ca:9e22 with SMTP id
 ffacd0b85a97d-38a19b37052mr1871834f8f.41.1734595953045; 
 Thu, 19 Dec 2024 00:12:33 -0800 (PST)
Received: from localhost (111-240-151-87.dynamic-ip.hinet.net.
 [111.240.151.87]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-219dca029ccsm7092995ad.260.2024.12.19.00.12.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 19 Dec 2024 00:12:32 -0800 (PST)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH 03/10] docs: Document tpm2_dump_pcr
Date: Thu, 19 Dec 2024 16:12:13 +0800
Message-ID: <20241219081220.22076-4-glin@suse.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20241219081220.22076-1-glin@suse.com>
References: <20241219081220.22076-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::430;
 envelope-from=glin@suse.com; helo=mail-wr1-x430.google.com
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
Cc: Gary Lin <glin@suse.com>, Daniel Kiper <daniel.kiper@oracle.com>,
 mchang@suse.com, patrick.colp@oracle.com,
 Stefan Berger <stefanb@linux.ibm.com>, jejb@linux.ibm.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

VXBkYXRlIHRoZSBkb2N1bWVudGF0aW9uIHRvIGFkZHJlc3MgdHBtMl9kdW1wX3Bjci4KClNpZ25l
ZC1vZmYtYnk6IEdhcnkgTGluIDxnbGluQHN1c2UuY29tPgotLS0KIGRvY3MvZ3J1Yi50ZXhpIHwg
MTMgKysrKysrKysrKysrKwogMSBmaWxlIGNoYW5nZWQsIDEzIGluc2VydGlvbnMoKykKCmRpZmYg
LS1naXQgYS9kb2NzL2dydWIudGV4aSBiL2RvY3MvZ3J1Yi50ZXhpCmluZGV4IDIwMGU3NDdhZi4u
YWJhNDNlMzVlIDEwMDY0NAotLS0gYS9kb2NzL2dydWIudGV4aQorKysgYi9kb2NzL2dydWIudGV4
aQpAQCAtNjQzMyw2ICs2NDMzLDcgQEAgeW91IGZvcmdldCBhIGNvbW1hbmQsIHlvdSBjYW4gcnVu
IHRoZSBjb21tYW5kIEBjb21tYW5ke2hlbHB9CiAqIHRlc3Q6OiAgICAgICAgICAgICAgICAgICAg
ICAgIENoZWNrIGZpbGUgdHlwZXMgYW5kIGNvbXBhcmUgdmFsdWVzCiAqIHRwbTJfa2V5X3Byb3Rl
Y3Rvcl9pbml0OjogICAgIEluaXRpYWxpemUgdGhlIFRQTTIga2V5IHByb3RlY3RvcgogKiB0cG0y
X2tleV9wcm90ZWN0b3JfY2xlYXI6OiAgICBDbGVhciB0aGUgVFBNMiBrZXkgcHJvdGVjdG9yCisq
IHRwbTJfZHVtcF9wY3I6OiAgICAgICAgICAgICAgIER1bXAgVFBNMiBQQ1JzCiAqIHRydWU6OiAg
ICAgICAgICAgICAgICAgICAgICAgIERvIG5vdGhpbmcsIHN1Y2Nlc3NmdWxseQogKiB0cnVzdDo6
ICAgICAgICAgICAgICAgICAgICAgICBBZGQgcHVibGljIGtleSB0byBsaXN0IG9mIHRydXN0ZWQg
a2V5cwogKiB1bnNldDo6ICAgICAgICAgICAgICAgICAgICAgICBVbnNldCBhbiBlbnZpcm9ubWVu
dCB2YXJpYWJsZQpAQCAtODA0NCw2ICs4MDQ1LDE4IEBAIGtleSBhbmQgdW5zZWFsIGl0IHdpdGgg
dGhlIGdpdmVuIFBDUiBsaXN0IGFuZCBiYW5rLgogQ2xlYXIgdGhlIFRQTTIga2V5IHByb3RlY3Rv
ciBpZiBwcmV2aW91c2x5IGluaXRpYWxpemVkLgogQGVuZCBkZWZmbgogCitAbm9kZSB0cG0yX2R1
bXBfcGNyCitAc3Vic2VjdGlvbiB0cG0yX2R1bXBfcGNyCisKK0BkZWZmbiBDb21tYW5kIHRwbTJf
ZHVtcF9wY3IgW0B2YXJ7YmFua31dCitQcmludCBhbGwgUENScyBvZiB0aGUgc3BlY2lmaWVkIFRQ
TSAyLjAgQHZhcntiYW5rfS4gVGhlIHN1cHBvcnRlZCBiYW5rcyBhcmUKK0BzYW1we3NoYTF9LCBA
c2FtcHtzaGEyNTZ9LCBAc2FtcHtzaGEzODR9LCBhbmQgQHNhbXB7c2hhNTEyfS4gSWYgQHZhcnti
YW5rfQoraXMgbm90IHNwZWNpZmllZCwgQHNhbXB7c2hhMjU2fSBpcyBjaG9zZW4gYnkgZGVmYXVs
dC4KKworU2luY2UgR1JVQiBtZWFzdXJlcyBldmVyeSBjb21tYW5kIGludG8gUENSIDgsIGludm9r
aW5nIEBjb21tYW5ke3RwbTJfZHVtcF9wY3J9CithbHNvIGV4dGVuZHMgUENSIDgsIHNvIFBDUiA4
IHdpbGwgbm90IGJlIGEgc3RhYmxlIHZhbHVlIGluIEdSVUIgc2hlbGwuCitAZW5kIGRlZmZuCisK
IEBub2RlIHRydWUKIEBzdWJzZWN0aW9uIHRydWUKIAotLSAKMi40My4wCgoKX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxp
c3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3Rp
bmZvL2dydWItZGV2ZWwK
