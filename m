Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C1849CAC5B0
	for <grub-devel@archiver.kernel.org>; Tue, 30 Sep 2025 02:24:54 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v3Q22-0006rC-Np; Mon, 29 Sep 2025 22:23:58 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1v3Q20-0006qa-Kj
 for grub-devel@gnu.org; Mon, 29 Sep 2025 22:23:56 -0400
Received: from mail-io1-xd36.google.com ([2607:f8b0:4864:20::d36])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1v3Q1t-00033G-3W
 for grub-devel@gnu.org; Mon, 29 Sep 2025 22:23:56 -0400
Received: by mail-io1-xd36.google.com with SMTP id
 ca18e2360f4ac-912d4135379so133294039f.1
 for <grub-devel@gnu.org>; Mon, 29 Sep 2025 19:23:48 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1759199025; x=1759803825; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=lsjOh3I7Jnx3Odq+k7dlV2k3Uq0m3Q4vZTb1sC5K/6U=;
 b=RayP3mDmYWxLFSAIB+2TDVixkPoII+61vaP9NJs/sr+m3aqEkXcIXlkdcnifizWC/a
 EtyEVioxicL9b2pJbp6wEzGbmnwrOsXdYQ3znyGJjNR8JaF7E2wYv2cO+71kQwuKp3W1
 eAJmvIOildQ9iMDpN7QZulZNfqFP38EU/cV4Fw8AgreyGm4y5OcRWAPy9b4LFWL5iXS1
 xKziJJOhP2CrlFOh+SPD0BaDwKVbbk5pUgfn1hCH5oAGAbezrPXrjjnePrFUz3KDLzuf
 SAEOuuRyHbuNLXRmQsjoiUyEFdzW4cqMbHuxQIqIEIOb+9ue6IcMGEg9zLXb8fdMfa8I
 GiqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1759199025; x=1759803825;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=lsjOh3I7Jnx3Odq+k7dlV2k3Uq0m3Q4vZTb1sC5K/6U=;
 b=nFjOHTPvY91kJmOgN5ba9uOk2+61SBR5yuoZtWF0HGlOjLotguvCghFDBpYWYYNxkZ
 uLUp7RUaGj/WTeDsJYyHFYevp2vforqmbbL2N/kJbOhd3Y7fxpgH88rUszAZShhue07v
 9CnagvtRC3Lb6QV9Wi4CAIMeCegBGHt4m0SWzo223hY7tiJnDUwlDt1n6etD/QxUQtdq
 +cJK5zRRMYWW8QCpCX+dKc/+O07Vk8FlV3pkKQxBVENX+oixLHMqFz+1RDTLRoq4SU5W
 vCqRlBpQ+L0x9m9oMyrx/pGNWILABACSkmzYKKgd3mLrpO+IzcZNhu3wwF/OXMqb55ua
 3brw==
X-Gm-Message-State: AOJu0YxxrsobzJ+/aFaPIPXG3X5jZ0MnR5Ufd1DvcdK1rDNezjJdTuGT
 pil547EjyY/jIj3L6oMaThZpUlL9Ji/UF/gxEPtMYtFtelHxhwUjclRORGJSU4QG
X-Gm-Gg: ASbGncvJrtA1tkuuM89SrvYEp4PGks5nEcKXG4a77UQ0oHNjQhHPK8DCzT6bX+MQya3
 ZRpBRDreBURrR8f/Rlwi50eToWE6++HvQMHfZONfgvH5iniQeNn8Bt7M7onkc5HX2k4g1/HWmYo
 loFNM3LT6D3Yp/lB8Ze2QQYDm/C4isjTvtc4zb6C51oTCp6QIKju6RVeHeRoMOpXdFMVFNNQwls
 q4WIuSPT/btI71d8yBuFgH9O6H5w6WoCZAGKrtcqzUfaRS3Xd7Dex4Gmvj8y7FPbhd/NnRjmOUU
 7PgY38XBk1mT8vtPxf8HE5haskMlmMe1mYzzMKCP41aEAX1eBIWG2AZl4YMamreOd5XtnQbJsx6
 n344ZHevvqEttEvSwPnBurK9OTJ5OdmX7kAr4RuMa9G3zH7KINMy6VzBEGs2P2XraSDHk0DvAnY
 zIglA6ZFehpxDmQA==
X-Google-Smtp-Source: AGHT+IEC4RtwgEMIK+nvdXujTtUbPoR0LWakycOSGtv15yPo6UVRCokoSlyvDC/ZLCBkwaMhZx4usQ==
X-Received: by 2002:a05:6e02:160e:b0:429:4c65:e8f7 with SMTP id
 e9e14a558f8ab-4294c65ebb2mr125772915ab.24.1759199025194; 
 Mon, 29 Sep 2025 19:23:45 -0700 (PDT)
Received: from aldkeid3.home.local (204-144-198-4.cgn.imoncommunications.net.
 [204.144.198.4]) by smtp.gmail.com with ESMTPSA id
 8926c6da1cb9f-56a65ff964esm5426300173.37.2025.09.29.19.23.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 29 Sep 2025 19:23:44 -0700 (PDT)
From: Andrew Hamilton <adhamilt@gmail.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, safinaskar@zohomail.com, benh@debian.org,
 bluca@debian.org, kibi@debian.org, Andrew Hamilton <adhamilt@gmail.com>
Subject: [PATCH v2 0/1] Correct Video Corruption for EFI Plus Bochs/Cirrus
Date: Mon, 29 Sep 2025 21:23:39 -0500
Message-ID: <20250930022340.146838-1-adhamilt@gmail.com>
X-Mailer: git-send-email 2.47.3
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::d36;
 envelope-from=adhamilt@gmail.com; helo=mail-io1-xd36.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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

RGlzYWJsZSBidWlsZGluZyB2aWRlb19ib2NocyBhbmQgdmlkZW9fY2lycnVzIGZvciBFRkkgeDg2
IHBsYXRmb3JtcyAoaTM4Nl9lZmkKYW5kIHg4Nl82NF9lZmkpLiBGb3IgeDg2IEVGSSBwbGF0Zm9y
bXMgZWZpX2dvcCBvciBlZmlfdWdhIHNob3VsZCBwcm92aWRlIHRoZQp2aWRlbyBzdXBwb3J0LiBD
dXJyZW50bHksIGluIEVGSSBwbGF0Zm9ybXMgdGhlcmUgaXMgYSByaXNrIHRoYXQgYm90aCB0aGUK
bGVnYWN5IGRldmljZSBpcyBwcmVzZW50IGFuZCB0aGUgRUZJIHZpZGVvIGludGVyZmFjZSAtIHdo
aWNoIGNhbiBjYXVzZQp1bmV4cGVjdGVkIHZpZGVvIGNvcnJ1cHRpb24gd2hlbiBhIG1peCBvZiB0
aGUgdHdvIGludGVyZmFjZXMgYXJlIHVzZWQuIFRoaXMKY2FuIGhhcHBlbiB3aGVuIGFsbF92aWRl
byBpcyBsb2FkZWQgZm9yIHNpbXBsaWNpdHkgaW4gYSBHUlVCIGNvbmZpZy4KClRoZXJlIGlzIHNv
bWUgYWRkaXRpb25hbCBhbmFseXNpcyBmcm9tIHRoZSBRZW11IHRlYW0gaW4gdGhpcyB0aHJlYWQ6
Cmh0dHBzOi8vZ2l0bGFiLmNvbS9xZW11LXByb2plY3QvcWVtdS8tL2lzc3Vlcy8yNTYyCgpUaGlz
IGlzIGFuIGlzc3VlIG9uIHNvbWUgbWFqb3IgZGlzdHJvcyBzdWNoIGFzIERlYmlhbiBvbiBFRkkK
d2hlbiBydW5uaW5nIHVuZGVyIFFlbXUgYW5kIHBvdGVudGlhbGx5IG90aGVyIHNjZW5hcmlvcy4K
ClRoZXJlIGlzIHNvbWUgZGlzY3Vzc2lvbiBvbiB0aGUgRGViaWFuIHNpZGUgaW4gdGhpcyB0aHJl
YWQ6Cmh0dHBzOi8vc2Fsc2EuZGViaWFuLm9yZy9rZXJuZWwtdGVhbS9saW51eC8tL21lcmdlX3Jl
cXVlc3RzLzE0NTMKClRoaXMgcmVsYXRlcyB0byB0aGlzIGRpc2N1c3Npb24gZnJvbSBncnViLWRl
dmVsIGFsc286Cmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9hcmNoaXZlL2h0bWwvZ3J1Yi1kZXZlbC8y
MDI1LTA5L21zZzAwMjQ0Lmh0bWwKCkZvbGxvd2luZyB0aGlzIGNoYW5nZSwgZm9yIHg4Nl82NF9l
ZmkgdGhlIGZvbGxvd2luZyBtb2R1bGVzIHdvdWxkCmJlIGxvYWRlZCBieSAiYWxsX3ZpZGVvIjog
ImVmaV9nb3AiICJlZmlfdWdhIgoKTGluayB0byB2MSB0aHJlYWQ6Cmh0dHBzOi8vbGlzdHMuZ251
Lm9yZy9hcmNoaXZlL2h0bWwvZ3J1Yi1kZXZlbC8yMDI1LTA5L21zZzAwMjU0Lmh0bWwKCkZpeGVz
OiBodHRwczovL3NhdmFubmFoLmdudS5vcmcvYnVncy9pbmRleC5waHA/NjYyMDAKCkNoYW5nZXMg
djEgPT4gdjI6CkFsc28gcmVtb3ZlIHZpZGVvX2NpcnJ1cyB3aGVuIGJ1aWxkaW5nIGZvciBpMzg2
IEVGSSBvciB4ODYtNjQgRUZJCgpBbmRyZXcgSGFtaWx0b24gKDEpOgogIGJ1aWxkOiBEaXNhYmxl
IGJ1aWxkaW5nIHZpZGVvX2JvY2hzL2NpcnJ1cyBmb3IgRUZJIHg4NiBwbGF0Zm9ybXMKCiBncnVi
LWNvcmUvTWFrZWZpbGUuY29yZS5kZWYgfCAxMiArKysrKysrKysrLS0KIDEgZmlsZSBjaGFuZ2Vk
LCAxMCBpbnNlcnRpb25zKCspLCAyIGRlbGV0aW9ucygtKQoKLS0gCjIuNDcuMwoKCl9fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGlu
ZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9s
aXN0aW5mby9ncnViLWRldmVsCg==
