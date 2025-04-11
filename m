Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 606E9C36010
	for <grub-devel@archiver.kernel.org>; Fri, 11 Apr 2025 10:39:57 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u3BnI-0000qS-EM; Fri, 11 Apr 2025 06:39:32 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tobias.heider@canonical.com>)
 id 1u3BnF-0000oO-Pn
 for grub-devel@gnu.org; Fri, 11 Apr 2025 06:39:30 -0400
Received: from smtp-relay-internal-1.canonical.com ([185.125.188.123])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tobias.heider@canonical.com>)
 id 1u3BnD-0007q7-Cg
 for grub-devel@gnu.org; Fri, 11 Apr 2025 06:39:29 -0400
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id E1393402F1
 for <grub-devel@gnu.org>; Fri, 11 Apr 2025 10:39:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1744367955;
 bh=wgmpG2+BEnK750CWwB9E0ie//gXow4qpygJxaNDU3Cg=;
 h=From:To:Cc:Subject:Date:Message-ID:MIME-Version;
 b=Kh9u93TqS1w0ainx+WgzsBWwJ1kh8Pz0d2FYMqTVesGOifRGCa3xUomXkSr9JDKoy
 Ras9cfmZbdDgQ2vbEJkle+zUJeGozS8IxyaNn3/UeuRoWF6bUfb3iY3Z9nuGvnEKYL
 xgiQKQoGF7Bm4B3nB8+JZ7kMnC4js2OEsDplM+pQfOWao5XilB3Xf/w/WWQLZKa80z
 tfj4h99W7i1oUjc5Zp81OJ0KeyYsvfQ35P3t87IX4SU2ukNFmJ6XsgPxzoy5STJ/Lu
 HYG9lOdwgnoGrSSNJK1p7n3/wP5MLAfT0STr+3bh+XpgLSEMDIQBoSwmEk/rvM1cXh
 ioOKAWzqeZQzg==
Received: by mail-wm1-f71.google.com with SMTP id
 5b1f17b1804b1-43d51bd9b45so11722285e9.1
 for <grub-devel@gnu.org>; Fri, 11 Apr 2025 03:39:15 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1744367954; x=1744972754;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=wgmpG2+BEnK750CWwB9E0ie//gXow4qpygJxaNDU3Cg=;
 b=UF5m1Cwx7xPtq5NZfXyVepD4bb/vDIb9lakv8t9HSveKQ2LTP5YdqR/YlY3w3eSl+x
 dZlusI1JAiMUlp11YKQbWQuUWl8L4/AU4em7iLiRlClvDTaV3Jn86xn6e1JRFijvmxet
 QVJiEz4IOk4swgpEFI0+qeB5RWUhnp3t+V5F3jBbHpGxSohR6otHfn0+E1fwjNPCZYiM
 +nau0jCEg9b6lLyRiInr922nZyYshXWwCG+eB65eg+BK6v/gQCsE3I93CS+ujrkYNbK4
 TPpRugl5HQXlNH71O+sObU9RTJZrA/pEpvrgKwOG1z17LSBaS1pND9g8lcSfFdGTxq5f
 i30A==
X-Gm-Message-State: AOJu0Yx+7QKHtuIZ/HdMaZ6UI8s+LtmLjV0mNI09ug0h3bMjE7j6nx7K
 hYIunzJGYpEBBGIcv3MPedDVq33m+AJvN78CQQy/+wKkKMJ1bpQw+nIgpNxpXZUPwtmXV+XpsDQ
 jLPiIvR62jFsVXNJrwXi4lQ16Ok2n4WJWyCtiP/7/BAoBbiFEEaAu3x8LzPVJmbFwbbIdkug0lZ
 s=
X-Gm-Gg: ASbGncuSY15368A4H87XUPqEOvkCaKKiBHtL51s7mKjVdKXaNNDxQjTJUNBG3a6Fzj9
 Zvdxj7PRY0ZkLswaMu7zzVj2L7ItLtlGgdphoYUCDJDFw0xm+/n04KfJV87S4oGJPnDUchzakgb
 zLIP9yT/S7Av0bzn3OqPKXjV423tfIA/8qPzZxmGH768X6evk0O79f7CgBnlu+BEc/qTf1JvlaQ
 0kdGLmUCcrDLG3Tj0Wubw88N3FqSAe1J5oGaf/rRxJREpx2xPqR2YWypt6N9/xJMwe0eIIw8/qZ
 reDHBlpzucRSdXGyJETaR/XgSgj8PUs=
X-Received: by 2002:a05:6000:2906:b0:399:71d4:a9 with SMTP id
 ffacd0b85a97d-39eaaed5709mr1681158f8f.52.1744367954216; 
 Fri, 11 Apr 2025 03:39:14 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IFquC/7vXHDdnId+s6A2IeWZVeNH56m6qp2JM11wAINYw03lGCoAacNHOo+FqS89DC5LVqOUg==
X-Received: by 2002:a05:6000:2906:b0:399:71d4:a9 with SMTP id
 ffacd0b85a97d-39eaaed5709mr1681130f8f.52.1744367953823; 
 Fri, 11 Apr 2025 03:39:13 -0700 (PDT)
Received: from shodan.fritz.box ([2001:a61:25bf:3601:cc6a:27dd:8ade:b5c2])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-39eaf43cb29sm1604835f8f.76.2025.04.11.03.39.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Apr 2025 03:39:13 -0700 (PDT)
From: Tobias Heider <tobias.heider@canonical.com>
To: grub-devel@gnu.org
Cc: phcoder@gmail.com, steev@kali.org,
 Tobias Heider <tobias.heider@canonical.com>
Subject: [PATCH] kern/efi/mm: try allocating in the lower 4GB first
Date: Fri, 11 Apr 2025 12:34:52 +0200
Message-ID: <20250411103820.108548-1-tobias.heider@canonical.com>
X-Mailer: git-send-email 2.48.1
MIME-Version: 1.0
Received-SPF: pass client-ip=185.125.188.123;
 envelope-from=tobias.heider@canonical.com;
 helo=smtp-relay-internal-1.canonical.com
X-Spam_score_int: -49
X-Spam_score: -5.0
X-Spam_bar: -----
X-Spam_report: (-5.0 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.593,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001, SPF_HELO_NONE=0.001,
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gYXJtNjQgd2UgY2FuJ3QgcmVzdHJpY3QgbWVtb3J5IHVzYWdlIGJlbG93IDB4ZmZmZmZmZmYg
YXMgd2UgZG8Kb24geDg2IGJlY2F1c2UgdGhlcmUgaXMgbm8gZ3VhcmFudGVlIG1lbW9yeSBpbiB0
aGF0IHJhbmdlIGV4aXN0cwphdCBhbGwgKGFuIGV4YW1wbGUgaXMgQXBwbGUgU2lsaWNvbikuCklu
c3RlYWQsIHRyeSB0byBhbGxvY2F0ZSBpbiB0aGUgbG93ZXIgNEdCIHJhbmdlIGZpcnN0IGFuZCBm
YWxsCmJhY2sgdG8gdGhlIGVudGlyZSBhdmFpbGFibGUgYWRkcmVzcyBzcGFjZSBpZiB0aGF0IGRp
ZCBub3Qgd29yay4KClRoaXMgZml4ZXMgYSBidWcgb24gU25hcGRyYWdvbiBYIEVsaXRlIGRldmlj
ZXMgc3VjaCBhcyB0aGUgTGVub3ZvClRoaW5rcGFkIFQxNHMgd2hpY2ggY3Jhc2hlcyB3aGVuIGFj
Y2Vzc2luZyBtZW1vcnkgYWJvdmUgMHhmZmZmZmZmZi4KClNpZ25lZC1vZmYtYnk6IFRvYmlhcyBI
ZWlkZXIgPHRvYmlhcy5oZWlkZXJAY2Fub25pY2FsLmNvbT4KLS0tCgogRm9yIHByZXZpb3VzIGRp
c2N1c3Npb24gc2VlCiBodHRwczovL2xpc3RzLmdudS5vcmcvYXJjaGl2ZS9odG1sL2dydWItZGV2
ZWwvMjAyNS0wNC9tc2cwMDA3Mi5odG1sCgogSW4gY29udHJhc3QgdG8gdGhlIHByZXZpb3VzIHBh
dGNoIHRoaXMgb25lIGFmZmVjdHMgYWxsIGFyY2hzLgogSXQgc2VlbXMgZ2VuZXJhbGx5IHNhZmUg
bm90IHRvIGxpbWl0IGl0IHRvIGFybTY0IHdpdGggdGhlIGZhbGxiYWNrCiB0byB0aGUgb2xkIGJl
aGF2aW91ciBidXQgSSdkIGJlIGludGVyZXN0ZWQgdG8gaGVhciBpZiB0aGVyZSBhcmUgYW55CiBj
b25jZXJucy4KIFRlc3RlZCBvbiBhIFNuYXBkcmFnb24gWCBFbGl0ZSBhbmQgTWFjYm9vayBNMiBB
aXIuCgogZ3J1Yi1jb3JlL2tlcm4vZWZpL21tLmMgfCAxNiArKysrKysrKysrKysrLS0tCiAxIGZp
bGUgY2hhbmdlZCwgMTMgaW5zZXJ0aW9ucygrKSwgMyBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQg
YS9ncnViLWNvcmUva2Vybi9lZmkvbW0uYyBiL2dydWItY29yZS9rZXJuL2VmaS9tbS5jCmluZGV4
IGRmMjM4YjE2NS4uMDI5ZDk3NWRkIDEwMDY0NAotLS0gYS9ncnViLWNvcmUva2Vybi9lZmkvbW0u
YworKysgYi9ncnViLWNvcmUva2Vybi9lZmkvbW0uYwpAQCAtMTY4LDkgKzE2OCwxOSBAQCBncnVi
X2VmaV9hbGxvY2F0ZV9wYWdlc19yZWFsIChncnViX2VmaV9waHlzaWNhbF9hZGRyZXNzX3QgYWRk
cmVzcywKIHZvaWQgKgogZ3J1Yl9lZmlfYWxsb2NhdGVfYW55X3BhZ2VzIChncnViX2VmaV91aW50
bl90IHBhZ2VzKQogewotICByZXR1cm4gZ3J1Yl9lZmlfYWxsb2NhdGVfcGFnZXNfcmVhbCAoR1JV
Ql9FRklfTUFYX1VTQUJMRV9BRERSRVNTLAotCQkJCSAgICAgICBwYWdlcywgR1JVQl9FRklfQUxM
T0NBVEVfTUFYX0FERFJFU1MsCi0JCQkJICAgICAgIEdSVUJfRUZJX0xPQURFUl9EQVRBKTsKKyAg
dm9pZCAqcmV0OworCisgIHJldCA9IGdydWJfZWZpX2FsbG9jYXRlX3BhZ2VzX3JlYWwgKDB4ZmZm
ZmZmZmYsCisJCQkJICAgICAgcGFnZXMsIEdSVUJfRUZJX0FMTE9DQVRFX01BWF9BRERSRVNTLAor
CQkJCSAgICAgIEdSVUJfRUZJX0xPQURFUl9EQVRBKTsKKyAgaWYgKHJldCA9PSBOVUxMKQorICAg
IHsKKyAgICAgIGdydWJfZXJybm8gPSBHUlVCX0VSUl9OT05FOworICAgICAgcmV0ID0gZ3J1Yl9l
ZmlfYWxsb2NhdGVfcGFnZXNfcmVhbCAoR1JVQl9FRklfTUFYX1VTQUJMRV9BRERSRVNTLAorCQkJ
CQkgIHBhZ2VzLCBHUlVCX0VGSV9BTExPQ0FURV9NQVhfQUREUkVTUywKKwkJCQkJICBHUlVCX0VG
SV9MT0FERVJfREFUQSk7CisgICAgfQorICByZXR1cm4gcmV0OwogfQogCiB2b2lkICoKLS0gCjIu
NDguMQoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdy
dWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdu
dS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
