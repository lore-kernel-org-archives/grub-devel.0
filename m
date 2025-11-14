Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 5D4FFCEACFB
	for <grub-devel@archiver.kernel.org>; Fri, 14 Nov 2025 23:43:18 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vK3RG-0002bW-Ge; Fri, 14 Nov 2025 18:42:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1vK3P4-0001TY-2y
 for grub-devel@gnu.org; Fri, 14 Nov 2025 18:40:30 -0500
Received: from mail-io1-xd35.google.com ([2607:f8b0:4864:20::d35])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1vK3P1-0006kV-D9
 for grub-devel@gnu.org; Fri, 14 Nov 2025 18:40:29 -0500
Received: by mail-io1-xd35.google.com with SMTP id
 ca18e2360f4ac-9486248f01bso88927739f.0
 for <grub-devel@gnu.org>; Fri, 14 Nov 2025 15:40:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1763163619; x=1763768419; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=hwmbTbOVYzHBIGMGvl9AXYhkBij2s5pubkYH2lXisEg=;
 b=d4rSP0DDyMRTAyZiORBXq+7Q4mSMi0gn2dJ6ut8fO5nzP4VbCUw86CwCWDuPnxmaUC
 FSFi6g0UV234+Klnik14anw9KSq6O/bS5tNR+96NsgRUVIbIuSrzLtpKejuFJlch7R2D
 VabVM5blXWWdO6fan2I3h/E7tWWUaoM9ursqFXJa0TxlsMWksWEwnJl8d7liKvCrFPjl
 IUIheikSbGoEMfF1y13x9VxSvhTNLWf9KewhyEDQiqZPgZsQljQX4DROVFhJ83/Fkedf
 a6c+eL5L7W+Neo49bN53GaHMXLJ5hZQAk/PCNi7+a0IZaIoEl5nwGOoQ1nUj3/hI7+YU
 bczA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1763163619; x=1763768419;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=hwmbTbOVYzHBIGMGvl9AXYhkBij2s5pubkYH2lXisEg=;
 b=pcnWxd9c63cCZ5RmUSOEl949N+6iE/FLKVxokXGbyF/tmMPI2P95Wq1XP7/5zGnJck
 iJta01Bg0fth42TNB9AE2WbyMXXkTS2sTyvis772m/fk9ecmcYsRk+oMzVfDLT2kJkgp
 RH2jT1qE45xWRywPuTHhq+eYamlT7HCmJMSueanGzCe1IHbiMdh5BWxW2xoDVnTSmoVt
 C72Jn2DS+46qGQRuvaVf2R3/3+V4bJGkzgtCFaEqjMyloJ5cAnRo2D1bavdg1tEh+hT/
 IRGLWxV2mUdjsXJqU2lGi52t1bkqaEFPeVPZp9Jw9Iqy5nle72vJ6cPNSURq5pZmq8Ne
 AD3g==
X-Gm-Message-State: AOJu0Yw6vykiaZ5E7NGT8oD7BUKmMuVNZC/Js8L5aVXuCVFNCGBm7Uda
 LPAPGJKUiLIL5855LKby6YMrhHDhlkV63i9gFGcqg/PZJbWAggO/glwb0pUTgacy
X-Gm-Gg: ASbGncsUek6QjGr2Vm0HyAo9C1Qrd5uufsCc0OtD/zy9G0vKjeBTqRGyd6GuLEu1FTw
 86HWbsT48wjrSUyX7p04LVE41ANNMbbmJng2Y7XpfjJxtVf3ReklUZ20ZS+OgdQyP9ScdH63Wgx
 oe911uisFdFTTaJmqWwaaUquWnazLm5MBsqOUUL+aPCS7ub+faOpYG8uDP3vAYmRNQ8i13ebDhy
 AW/ahdtnFaQ1fgU4mQMRMnNIWmhjqNUNYuI5s+iotkYtQPoA4IO8BiwGB6RrGSFv0jzmQDKc4S+
 Y+f0tLo0Fjy53LGVYE7EXIAjPP32ZqBpxX+oJstnbzED3AIJWmL4jMLd5vCee+e91x1SdMtYoMU
 xEdAT62vk6gtM43Kq0aoht6kcDUCWrSfsjuctjyONrFpPsDeCSR2ylXJPN3pjSrw6jAA+Wjy7uu
 YmjbF0ozC4OnlmiD8MFER0IepEknHDb9+s2lNkEZ/6vdDhjuSZfT7G19o1geb48wy3K3ugfZde
X-Google-Smtp-Source: AGHT+IEY57hCiowfjCRhWmvtgeP1n5bc2QL10PmV8jH5vp1pVb6E8C7CXo7gWsIvXiMVUuy73lqw/g==
X-Received: by 2002:a05:6638:1393:b0:5b7:c46d:f820 with SMTP id
 8926c6da1cb9f-5b7c9c89aaamr668741173.6.1763163618596; 
 Fri, 14 Nov 2025 15:40:18 -0800 (PST)
Received: from hp-eb845-g8.home.local
 (204-144-198-199.cgn.imoncommunications.net. [204.144.198.199])
 by smtp.gmail.com with ESMTPSA id
 8926c6da1cb9f-5b7bd3113c3sm1443680173.34.2025.11.14.15.40.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 14 Nov 2025 15:40:17 -0800 (PST)
From: Andrew Hamilton <adhamilt@gmail.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, lsandova@redhat.com, development@efficientek.com,
 Andrew Hamilton <adhamilt@gmail.com>
Subject: [PATCH v7 0/3] Fix Several Test Failures 
Date: Fri, 14 Nov 2025 17:40:07 -0600
Message-ID: <20251114234012.32925-1-adhamilt@gmail.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::d35;
 envelope-from=adhamilt@gmail.com; helo=mail-io1-xd35.google.com
X-Spam_score_int: 12
X-Spam_score: 1.2
X-Spam_bar: +
X-Spam_report: (1.2 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1, DKIM_VALID=-0.1,
 DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_SBL_CSS=3.335, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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

Q29ycmVjdCBzZXZlcmFsIHRlc3QgZmFpbHVyZXMgb2JzZXJ2ZWQgd2hpbGUgcnVubmluZyBHUlVC
ICdtYWtlIGNoZWNrJwpvbiBEZWJpYW4gMTMuIFRoZSB0ZXN0IGZhaWx1cmVzIGZpeGVkIGhlcmUg
YXJlOgoKMS4gWkZTIFpTVEQgLSBUZXN0IHdhcyBmYWlsaW5nIHpmc190ZXN0IGR1ZSB0byBsYWNr
IG9mIHN1cHBvcnQgaW4KemZzLWZ1c2UgZm9yIHpzdGQgY29tcHJlc3Npb24uIFRoaXMgc3BlY2lm
aWMgdGVzdCBjYXNlIHdhcyBzcGxpdAppbnRvIGEgbmV3IHRlc3QgZmlsZSBhbGxvd2luZyBmYWls
aW5nIGVhcmx5IGlmIHpzdGQgaXMKbm90IHN1cHBvcnRlZCB0byBhdm9pZCBtYXNraW5nIG90aGVy
IHBvc3NpYmxlIChmdXR1cmUpIHpmcyB0ZXN0IGZhaWx1cmVzLgoyLiBDb3JyZWN0IHRlc3QgZmFp
bHVyZSBpbiBlcm9mc190ZXN0IGluIG5ld2VyIExpbnV4IGRpc3Ryb3MgY2F1c2VkCmJ5IGEgY2hh
bmdlIGluIG1rZnMuZXJvZnMgdG8gbGltaXQgdGhlIG1heGltdW0gZmlsZSBzeXN0ZW0gbGFiZWwK
bGVuZ3RoIHRvIDE1IGNoYXJhY3RlcnMuIFJlZHVjZSB0aGUgbGFiZWwgdXNlZCBmb3IgdGVzdGlu
ZyB0byB3b3JrCndpdGhpbiB0aGlzIGxpbWl0LgozLiBDb3JyZWN0IHRlc3QgZmFpbHVyZSBpbiBl
eHQyMzRfdGVzdCBpbiBuZXdlciBMaW51eCBkaXN0cm9zIGNhdXNlZApieSBhIGNoYW5nZSBpbiBl
MmZzcHJvZ3MgdGhhdCByZW1vdmVkIHRoZSBhYmlsaXR5IHRvIHNldCAidmVyc2lvbiAwIgpleHQy
IGZpbGUgc3lzdGVtcyB1c2luZyB0aGUgIi1yIiBmbGFnLiBJbnN0ZWFkIGEgbmV3IGZsYWcgaXMg
YWRkZWQKdG8gc3VwcG9ydCB0aGlzLiBVcGRhdGUgdGhlIHRlc3QgdG8gc3VwcG9ydCB0aGUgb2xk
IG1ldGhvZCBpbiBvbGRlcgpkaXN0cm9zIGFuZCB0aGUgbmV3IG1ldGhvZCBpbiBuZXdlciBkaXN0
cm9zLgoKQ2hhbmdlcyBzaW5jZSB2NjoKLSBBZGQgJy1xJyBvcHRpb24gdG8gZ3JlcCBjb21tYW5k
cyB0byBhdm9pZCBvdXRwdXQgdG8gc3Rkb3V0LgotIENvbWJpbmUgbXVsdGlwbGUgcGlwZWQgZ3Jl
cHMgaW50byBvbmUgaW4gemZzX3pzdGRfdGVzdAoKQ2hhbmdlcyBzaW5jZSB2NToKLSBDaGFuZ2Ug
cmV0dXJuIGNvZGUgZnJvbSA3NyB0byA5OSBpbiB6c3RkIHRlc3QKCkNoYW5nZXMgc2luY2UgdjQ6
Ci0gQ2hhbmdlIHJldHVybiBjb2RlIGZyb20gOTkgdG8gNzcgaW4genN0ZCB0ZXN0CgpDaGFuZ2Vz
IHNpbmNlIHYzOgotIFJlYmFzZSBjaGFuZ2VzIGFnYWluc3QgY3VycmVudCBtYXN0ZXIgYnJhbmNo
LgoKQ2hhbmdlcyBzaW5jZSB2MjoKLSBDaGFuZ2UgcmV0dXJuIGNvZGUgZnJvbSA3NyB0byA5OSBp
biB6c3RkIHRlc3QKCkNoYW5nZXMgc2luY2UgdjE6Ci0gUmVtb3ZlIHVucmVsYXRlZCBjaGFuZ2Vz
IHRvIC5naXRpZ25vcmUKCkFuZHJldyBIYW1pbHRvbiAoMyk6CiAgdGVzdHM6IFNwbGl0IFpGUyBa
U1REIFRlc3QgSW50byBOZXcgRmlsZQogIHRlc3RzOiBBdm9pZCBUZXN0IEZhaWx1cmUgaW4gZXJv
ZnMgZm9yIGxhYmVsIGxlbmd0aAogIHRlc3RzOiBTdXBwb3J0IENoYW5nZWQgbWtmcy5leHQyIEJl
aGF2aW9yIGZvciAtciBGbGFnCgogLmdpdGlnbm9yZSAgICAgICAgICAgICAgICAgICB8ICAxICsK
IE1ha2VmaWxlLnV0aWwuZGVmICAgICAgICAgICAgfCAgNiArKysrKysKIHRlc3RzL3V0aWwvZ3J1
Yi1mcy10ZXN0ZXIuaW4gfCAxMyArKysrKysrKysrLS0tCiB0ZXN0cy96ZnNfdGVzdC5pbiAgICAg
ICAgICAgIHwgIDEgLQogdGVzdHMvemZzX3pzdGRfdGVzdC5pbiAgICAgICB8IDMwICsrKysrKysr
KysrKysrKysrKysrKysrKysrKysrKwogNSBmaWxlcyBjaGFuZ2VkLCA0NyBpbnNlcnRpb25zKCsp
LCA0IGRlbGV0aW9ucygtKQogY3JlYXRlIG1vZGUgMTAwNjQ0IHRlc3RzL3pmc196c3RkX3Rlc3Qu
aW4KCi0tIAoyLjQzLjAKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6
Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
