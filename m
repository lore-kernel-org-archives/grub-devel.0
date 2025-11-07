Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 0077ECCFA13
	for <grub-devel@archiver.kernel.org>; Fri,  7 Nov 2025 03:42:33 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vHDMO-0001AJ-0V; Thu, 06 Nov 2025 22:42:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1vHDML-00019o-V5
 for grub-devel@gnu.org; Thu, 06 Nov 2025 22:41:57 -0500
Received: from mail-qt1-x833.google.com ([2607:f8b0:4864:20::833])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1vHDMC-0007Iy-5X
 for grub-devel@gnu.org; Thu, 06 Nov 2025 22:41:57 -0500
Received: by mail-qt1-x833.google.com with SMTP id
 d75a77b69052e-4ed75832448so5335021cf.2
 for <grub-devel@gnu.org>; Thu, 06 Nov 2025 19:41:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1762486906; x=1763091706; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=qivXlZyE0E3b0ZjFLF9ySF6ZmMAs2lR3zyVSKu+/pik=;
 b=E1MufcjZIvVlW3V3B20EptTLLHwfm1JTUjxxOpXyFa9FC1Is+W/r4BOV/CJAaLybzE
 BZv7B6D0VJy1ulmVlT7Wu273FSftACpcQr3c0F4QnxejJ+bfjsXtkllqmCbXL0MPB7cN
 Krur/LEL8rKLoBU1avWWl4xAm3ByBeDgkFfN3WX9y51OejzepSfvJcNuSV8evfSG3ih6
 YW4k5rsJfV8VcDJeZnzLi1tYghNn9QP5soyNF4kvILxX9hF72sAyrRKfwW21yl+4Kj/J
 QIJR+etPvCpDmN1lbVkF+EOtKiY1vNg6Qn/BCGl1acy/1BrKbAesLYOhNjcPcCP5MsKg
 EPbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1762486906; x=1763091706;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=qivXlZyE0E3b0ZjFLF9ySF6ZmMAs2lR3zyVSKu+/pik=;
 b=XdhN/t3fLwtMwsIwjZHZmoZFBHnU8dxm+0BL4Gyzmz/k7nmEBvZNQ0Ko1ZnQ9g60k/
 /skXLJ9gCvrSvPCSR/IXIsD36hagHLWNZicDtuUhoHToZSfJwbn1uYSgqaLi8u80lVj4
 cBq877hK28MNizn7lAsf/clxD8hWurbZu+j25LpPqsIzV8NjQz6QsX4cAjCWFOhThGfw
 NKSw5MXw6ZKXZioWq4cN7iAPZmYk63tqSFIBrGcZ7U1p+3jWYlkwR1h0Ra+xtdQ/MmHP
 8j2fN4Wrm8AY8EmMtCXTjuv/gGxPKgnIbgMFoXDhFWHQx9JhiEis6ytX9MgKIJ+/8yL5
 vqgQ==
X-Gm-Message-State: AOJu0YwdhEx9xKXlUOArJqubDX4abaI5BkPkWyeYipe8Uk+Ju0CKY0Xl
 omjBb93ZJDyMf7C7ZrJN7/KHd/LPihODvao3zZDgVnbc3VKJKoeTfsPq8LPr4nZH
X-Gm-Gg: ASbGncuYF+Tj6lUkRdhMIOETlAivr2NwjoJusFghpbMzH1Gn+qJd/LvXWF9yqmqcB4+
 SJwHBLW3dUMn9P51ijjzkNhGRjZwffKGyGUhJqx3L2443ZjSagWtHkh3X4pUDNw0fFGnFJMuNJP
 lDfffRrzWRostP2ySmuj2TwesxXeJH5Zl7LiFs1+DlLzUCN0KZGRW1wHtH0cPpvHWgEdo2q9w+k
 FmzhC5MCJzgKo6+ZLv+Ji7lxYPgetSDYBo0WZuFO9WCurVG6vjoU33rLDD+0I/nLpyMWlXozEVx
 BV36xHoFm1MdeS+TU65ccKKi+28thQ+6OpvwInePXRc/Ow+zCWkx5jqGsl/HfjtRcrre9Log7uP
 t5mGGkjk18WnoMfm9nXg2PwHc39CBmYzwjU5PodNSzP++DXJFy5x8VHEJD1DAMJE77qm2NtR5nz
 ykl4iJoeRnaPBvcT5dlQYOn/fI+rAHe44UA+TEMM8FzhRcbVPbS1NFiXF7i6pAceV/6PA=
X-Google-Smtp-Source: AGHT+IGpew+cZD71bdcQV3zJPK8KPjUk9K4gu0QiNlugulz9JHgE3TtX8X+qX83kZL8xUh/MgKEbGw==
X-Received: by 2002:a05:622a:1a01:b0:4ec:fc63:2587 with SMTP id
 d75a77b69052e-4ed94a3dddamr20510441cf.50.1762486905898; 
 Thu, 06 Nov 2025 19:41:45 -0800 (PST)
Received: from hp-eb845-g8.home.local
 (204-144-198-4.cgn.imoncommunications.net. [204.144.198.4])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-8b2358224d2sm329270885a.49.2025.11.06.19.41.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 06 Nov 2025 19:41:44 -0800 (PST)
From: Andrew Hamilton <adhamilt@gmail.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, lsandova@redhat.com,
 Andrew Hamilton <adhamilt@gmail.com>
Subject: [PATCH v5 0/3] Fix Several Test Failures
Date: Thu,  6 Nov 2025 21:41:36 -0600
Message-ID: <20251107034141.578535-1-adhamilt@gmail.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::833;
 envelope-from=adhamilt@gmail.com; helo=mail-qt1-x833.google.com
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

Q29ycmVjdCBzZXZlcmFsIHRlc3QgZmFpbHVyZXMgb2JzZXJ2ZWQgd2hpbGUgcnVubmluZyBHUlVC
ICdtYWtlIGNoZWNrJwpvbiBEZWJpYW4gMTMuIFRoZSB0ZXN0IGZhaWx1cmVzIGZpeGVkIGhlcmUg
YXJlOgoKMS4gWkZTIFpTVEQgLSBUZXN0IHdhcyBmYWlsaW5nIHpmc190ZXN0IGR1ZSB0byBsYWNr
IG9mIHN1cHBvcnQgaW4KemZzLWZ1c2UgZm9yIHpzdGQgY29tcHJlc3Npb24uIFRoaXMgc3BlY2lm
aWMgdGVzdCBjYXNlIHdhcyBzcGxpdAppbnRvIGEgbmV3IHRlc3QgZmlsZSBhbGxvd2luZyBza2lw
cGluZyBpZiB6c3RkIGlzCm5vdCBzdXBwb3J0ZWQgdG8gYXZvaWQgbWFza2luZyBvdGhlciBwb3Nz
aWJsZSAoZnV0dXJlKSB6ZnMgdGVzdCBmYWlsdXJlcy4KMi4gQ29ycmVjdCB0ZXN0IGZhaWx1cmUg
aW4gZXJvZnNfdGVzdCBpbiBuZXdlciBMaW51eCBkaXN0cm9zIGNhdXNlZApieSBhIGNoYW5nZSBp
biBta2ZzLmVyb2ZzIHRvIGxpbWl0IHRoZSBtYXhpbXVtIGZpbGUgc3lzdGVtIGxhYmVsCmxlbmd0
aCB0byAxNSBjaGFyYWN0ZXJzLiBSZWR1Y2UgdGhlIGxhYmVsIHVzZWQgZm9yIHRlc3RpbmcgdG8g
d29yawp3aXRoaW4gdGhpcyBsaW1pdC4KMy4gQ29ycmVjdCB0ZXN0IGZhaWx1cmUgaW4gZXh0MjM0
X3Rlc3QgaW4gbmV3ZXIgTGludXggZGlzdHJvcyBjYXVzZWQKYnkgYSBjaGFuZ2UgaW4gZTJmc3By
b2dzIHRoYXQgcmVtb3ZlZCB0aGUgYWJpbGl0eSB0byBzZXQgInZlcnNpb24gMCIKZXh0MiBmaWxl
IHN5c3RlbXMgdXNpbmcgdGhlICItciIgZmxhZy4gSW5zdGVhZCBhIG5ldyBmbGFnIGlzIGFkZGVk
CnRvIHN1cHBvcnQgdGhpcy4gVXBkYXRlIHRoZSB0ZXN0IHRvIHN1cHBvcnQgdGhlIG9sZCBtZXRo
b2QgaW4gb2xkZXIKZGlzdHJvcyBhbmQgdGhlIG5ldyBtZXRob2QgaW4gbmV3ZXIgZGlzdHJvcy4K
CkNoYW5nZXMgc2luY2UgdjQ6Ci0gQ2hhbmdlIHJldHVybiBjb2RlIGZyb20gOTkgdG8gNzcgaW4g
enN0ZCB0ZXN0CgpDaGFuZ2VzIHNpbmNlIHYzOgotIFJlYmFzZSBjaGFuZ2VzIGFnYWluc3QgY3Vy
cmVudCBtYXN0ZXIgYnJhbmNoLgoKQ2hhbmdlcyBzaW5jZSB2MjoKLSBDaGFuZ2UgcmV0dXJuIGNv
ZGUgZnJvbSA3NyB0byA5OSBpbiB6c3RkIHRlc3QKCkNoYW5nZXMgc2luY2UgdjE6Ci0gUmVtb3Zl
IHVucmVsYXRlZCBjaGFuZ2VzIHRvIC5naXRpZ25vcmUKCkFuZHJldyBIYW1pbHRvbiAoMyk6CiAg
dGVzdHM6IFNwbGl0IFpGUyBaU1REIFRlc3QgSW50byBOZXcgRmlsZQogIHRlc3RzOiBBdm9pZCBU
ZXN0IEZhaWx1cmUgaW4gZXJvZnMgZm9yIGxhYmVsIGxlbmd0aAogIHRlc3RzOiBTdXBwb3J0IENo
YW5nZWQgbWtmcy5leHQyIEJlaGF2aW9yIGZvciAtciBGbGFnCgogLmdpdGlnbm9yZSAgICAgICAg
ICAgICAgICAgICB8ICAxICsKIE1ha2VmaWxlLnV0aWwuZGVmICAgICAgICAgICAgfCAgNiArKysr
KysKIHRlc3RzL3V0aWwvZ3J1Yi1mcy10ZXN0ZXIuaW4gfCAxMyArKysrKysrKysrLS0tCiB0ZXN0
cy96ZnNfdGVzdC5pbiAgICAgICAgICAgIHwgIDEgLQogdGVzdHMvemZzX3pzdGRfdGVzdC5pbiAg
ICAgICB8IDMwICsrKysrKysrKysrKysrKysrKysrKysrKysrKysrKwogNSBmaWxlcyBjaGFuZ2Vk
LCA0NyBpbnNlcnRpb25zKCspLCA0IGRlbGV0aW9ucygtKQogY3JlYXRlIG1vZGUgMTAwNjQ0IHRl
c3RzL3pmc196c3RkX3Rlc3QuaW4KCi0tIAoyLjQzLjAKCgpfX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRl
dmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1k
ZXZlbAo=
