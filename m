Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 89846CCFA05
	for <grub-devel@archiver.kernel.org>; Thu,  6 Nov 2025 02:49:29 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vGq32-0007BS-4h; Wed, 05 Nov 2025 21:48:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1vGq2p-0007A7-UX
 for grub-devel@gnu.org; Wed, 05 Nov 2025 21:48:16 -0500
Received: from mail-qt1-x82b.google.com ([2607:f8b0:4864:20::82b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1vGq2o-0002bu-AW
 for grub-devel@gnu.org; Wed, 05 Nov 2025 21:48:15 -0500
Received: by mail-qt1-x82b.google.com with SMTP id
 d75a77b69052e-4e8a25d96ecso418051cf.0
 for <grub-devel@gnu.org>; Wed, 05 Nov 2025 18:48:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1762397293; x=1763002093; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=Mxw9PKw327rSBihvVBNPryFlMHrePq44qcr1JB2ucRc=;
 b=mfNB6S90aJWj/r+gRZMjCblU/GB2cZh2y9rZVBjykeiK78di8eEJBbTclkhtShcXY+
 bdkbyXQbbk0iU5+/lSehq7rvLQn9DHfnOtOXoLBgGKectnPVvnQQWV5VLw9AHu5JZ0HZ
 GK6H7ZWuo2/gf5rvBKLd3gMxFlpHd2vbjPwMLlJJvGud8Cfbu5QS+f3Pb6oFH2CmvtBB
 yH31H16EG24a6UG3WNbcV76O4NyAhskYgZE7TqShzJ+3PaIsyAvfAM8iarphbDKKZCNQ
 ppCEtkd/qM8Rq1mS9vfcn0w7C9ERFVsX31Q9yVgYSardKo0ZWUxiXPCtBiuTVomG4CJK
 1gKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1762397293; x=1763002093;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=Mxw9PKw327rSBihvVBNPryFlMHrePq44qcr1JB2ucRc=;
 b=RIKEew20DlrJ+l+Q6LthxZOe06Sdf5S84UpneC4mGaEJxBJaXK6eRRyM5JFW4o00/H
 iuDKSxf58z71TP8GISQtO4n0NlDAPAKbHCMj2HQTUT1HebE4LfRYUJjCN91quwHinD1m
 DD7JZqclz73FxyYcpRg7P8mi++H+TFs2OMdxxP9l49tX2VhYdLakg57XfuIB/3+ULALS
 f+MSZohaX5GR/pzTjhLhiogEXT8zeed9QUAXeE8iz2EqDfPc9I3KQuboDXrW4aMi+yY0
 Quun9J69cpgpZCFkmtGx/XtoY8R6ik8ej7baiShuaPPmdyMPheQyH19g49m9Lv9lCx19
 fBOg==
X-Gm-Message-State: AOJu0Yw5C3HlEeBlfbqRFXPVMzJrKXC09zd6wjKvT8V9lN5QmFTsOKYq
 FUNgsEsfHjEkKU8J6IGV29nsUAIl8YZG8scyTmubx1mKRmlJmtQwqS/IAI5AVoAu
X-Gm-Gg: ASbGncv/UJnRoeQJ3Dr3ZI/KqSgSylsZ2DHlgw6rdzzl1x4PJ2HmvrOI4dfy/0iartd
 VrOyZRNIvbUXkUYvt910g85Gbq4f6YQRzTO8u/mirLdLaI6QHwmNmKmsX0F5atHHNX7suykBMfN
 DEeHpq+00VwWAWSDCDWXX+bjwwq2XOgZkexJp0JX76vDGur7brW31a0OuBm5A65OZaeorY6zl4B
 fFJvT041ifuIf0d69yvlJ2DLig3C502IFpSaQwy6qVttYLEGRCbQma7k1n++HPPlGZEgaIlYpg1
 EqxzfEom9ykOG3Xtas7rbFSOTx/lhCGiu1vvJhpFIIFKjtpk81fQU768t6VkT0y3v44dKEVlwoE
 5Egz+oU1nFsfn75KvAMqHcSWrtr/5neTGaNuAq3klhE1CXc3+JwGmTEpm7s8gI/sFdBXg1HmSrA
 qXvDj4L/213pVmi2Nf+WZMIZYYpo/q96kUVM4beoq5ENNhCBB5R5+Wb8on
X-Google-Smtp-Source: AGHT+IEcNFHsOZ2UiEXOhNPrNem319xXJcUF1VURIUNYI6Jt98SA4C0bubQDEOCOykr83Dexwk9JaA==
X-Received: by 2002:a05:622a:228d:b0:4e8:8c99:832d with SMTP id
 d75a77b69052e-4ed7232fc6bmr80034471cf.15.1762397292977; 
 Wed, 05 Nov 2025 18:48:12 -0800 (PST)
Received: from hp-eb845-g8.home.local
 (204-144-198-4.cgn.imoncommunications.net. [204.144.198.4])
 by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-4ed8133579bsm9419621cf.10.2025.11.05.18.48.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 05 Nov 2025 18:48:12 -0800 (PST)
From: Andrew Hamilton <adhamilt@gmail.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, safinaskar@zohomail.com, benh@debian.org,
 bluca@debian.org, kibi@debian.org, Andrew Hamilton <adhamilt@gmail.com>
Subject: [PATCH 3/3] docs: Document new GRUB_FORCE_EFI_ALLVIDEO variable
Date: Wed,  5 Nov 2025 20:47:56 -0600
Message-ID: <20251106024756.7050-4-adhamilt@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20251106024756.7050-1-adhamilt@gmail.com>
References: <20251106024756.7050-1-adhamilt@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::82b;
 envelope-from=adhamilt@gmail.com; helo=mail-qt1-x82b.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

RG9jdW1lbnQgdGhlIG5ldyBHUlVCX0ZPUkNFX0VGSV9BTExWSURFTyB2YXJpYWJsZQp1c2VkIGJ5
IGNvbnRyb2wgd2hldGhlciBncnViLW1rY29uZmlnIHdpbGwgZGVmYXVsdAp0byBsb2FkaW5nIGp1
c3QgRUZJIHZpZGVvIG1vZHVsZXMgb24gRUZJIHBsYXRmb3JtcwpvciBhbGxfdmlkZW8gb24gRUZJ
IHBsYXRmb3Jtcy4KClNpZ25lZC1vZmYtYnk6IEFuZHJldyBIYW1pbHRvbiA8YWRoYW1pbHRAZ21h
aWwuY29tPgotLS0KIGRvY3MvZ3J1Yi50ZXhpIHwgNyArKysrKysrCiAxIGZpbGUgY2hhbmdlZCwg
NyBpbnNlcnRpb25zKCspCgpkaWZmIC0tZ2l0IGEvZG9jcy9ncnViLnRleGkgYi9kb2NzL2dydWIu
dGV4aQppbmRleCA1YjIzYWU0N2IuLjY2OWJjMmMyMyAxMDA2NDQKLS0tIGEvZG9jcy9ncnViLnRl
eGkKKysrIGIvZG9jcy9ncnViLnRleGkKQEAgLTE2NDIsNiArMTY0MiwxMyBAQCBUaGlzIG9wdGlv
biBpcyB1bnNldCBieSBkZWZhdWx0LCBhbmQgaXMgZGVwcmVjYXRlZCBpbiBmYXZvdXIgb2YgdGhl
IGxlc3MKIGNvbmZ1c2luZyBAc2FtcHtHUlVCX1RJTUVPVVRfU1RZTEU9Y291bnRkb3dufSBvcgog
QHNhbXB7R1JVQl9USU1FT1VUX1NUWUxFPWhpZGRlbn0uCiAKK0BpdGVtIEdSVUJfRk9SQ0VfRUZJ
X0FMTFZJREVPCitXaGVuIHNldCB0byB0cnVlLCB0aGlzIHdpbGwgYWxsb3cgZ3J1Yi1ta2NvbmZp
ZyB0byBnZW5lcmF0ZSBhIEdSVUIgY29uZmlnCit0aGF0IHN1cHBvcnRzIGxvYWRpbmcgdGhlIGFs
bF92aWRlbyBtb2R1bGUgb24gdGhlIEVGSSBwbGF0Zm9ybSBpbnN0ZWFkIG9mCitqdXN0IHRoZSBl
ZmlfZ29wIGFuZCBlZmlfdWdhIG1vZHVsZXMuCisKK1RoaXMgb3B0aW9uIGlzIHVuc2V0IGJ5IGRl
ZmF1bHQuCisKIEBlbmQgdGFibGUKIAogRm9yIG1vcmUgZGV0YWlsZWQgY3VzdG9taXNhdGlvbiBv
ZiBAY29tbWFuZHtncnViLW1rY29uZmlnfSdzIG91dHB1dCwgeW91IG1heQotLSAKMi40My4wCgoK
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
