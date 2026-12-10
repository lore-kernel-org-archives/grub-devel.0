Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95BCB606A31A
	for <grub-devel@archiver.kernel.org>; Thu, 10 Dec 2026 13:20:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a4MuMUC2
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1xbe1o-0007Ad-1B; Thu, 10 Dec 2026 08:17:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anyashprasad.work@gmail.com>)
 id 1xbZly-0004m6-4y
 for grub-devel@gnu.org; Thu, 10 Dec 2026 03:45:06 -0500
Received: from mail-ot1-x32c.google.com ([2607:f8b0:4864:20::32c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <anyashprasad.work@gmail.com>)
 id 1xbZlw-0002JE-JM
 for grub-devel@gnu.org; Thu, 10 Dec 2026 03:45:05 -0500
Received: by mail-ot1-x32c.google.com with SMTP id
 46e09a7af769-862b273ed58so197787a34.2
 for <grub-devel@gnu.org>; Thu, 10 Dec 2026 00:45:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796892303; cv=none;
 d=google.com; s=arc-20260327;
 b=QSXt6IyeTrC8VZgUswyN/OuydDNeOmV1Nln83wTJnOk06q7nF//zDFV1WIt8ppepr2
 DbL131tA8QXS++peo59t+0mluGjDyPoOl5liaqddZ0ge8oyHPw3gqRQGxiCmKWuTnMg9
 eq8E2bWXqiBrBWrImAiTC/JDeg9LkBTQnTmVx6zrlcNXC8bc1wr1G82BhJ5B+JAAzNFL
 NZ0wdJcAajcuKaYZEaPjy4mIjpyyJ9T0jjAVwWuURhtmHfvd5nowRoEDJnTOWx7xla3Q
 FiDmaRJ2M3EYJIPnvna/U2eJmFXx9Kn94qI5Ydjv1hwQ/RTHrZo46xcTCTH6zq3Ttqth
 lbRw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
 bh=OvDWXp/OsbLl1ZGmPHtIMNn620VdXB1vGyUnspnGGGU=;
 fh=X249dKTdZbEvvo71tf45CgQzUx7ufgmj0YGsOlNF5HY=;
 b=nzAvkULkPmQSlSUUc80xS3mFYyXGxRGxeXfo8xvHVcezXbxe6nBCRBc0pcg9DI0Dp2
 cooEB35nGnxnDw41MmvBvgyBawgAwGLIjv0ux/Vga5rP4dSAXJT2OZuFCfERXW+xNqxk
 EOYdwBU9BWe8sBm6+CKngsp/ufm+TjcW9Z7pwqfhzrKU4hwHYqguJ5CVItiY1NqoZ/Ng
 Re96hz8YtOYyHQ3KNP0LY1Buhgq7F3MNZ6wVc7IYR35ZUoSXcy3FhN4s8I8IWuk2mzxf
 tYIqmrwwTH18uyoXc8bLkn3APF0eNrwFLNuVD69EQfOuBX7NRzQptUn0N9lAeYXlBXxt
 Tl1A==; darn=gnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796892303; x=1797497103; darn=gnu.org;
 h=content-type:cc:to:subject:message-id:date:mime-version:from:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=OvDWXp/OsbLl1ZGmPHtIMNn620VdXB1vGyUnspnGGGU=;
 b=a4MuMUC2KCBUGfLU0Y58JJ8jknr0V/h2LaAwKI0o7fOZ77wiGBsdrVW+A6y4sfEPQ3
 wdeyC8KGto3gqoRBMmS8rMSFWekUBaRq/5zJocJetk7iAaw/VUdA96vJwONzRnemL9aR
 +fIR3rcAECTFhASMdLs8oQC/HumzCFegZAgPL4a3NYkdFO2zqQsLhgq189Ej1CWrRmqQ
 Yr04exv+yC7QmuTSweLw4Tcb3eh403C5cfPKhPjSSdRKpyhT/Yg6eimxP4SKmESfRP90
 VISJJ5OzurzqZJD2UJSDXKVjFWjNbjU0F5HeKamoHKwr7yIAnjyVT2LC++XXuqzNhWL8
 +CbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796892303; x=1797497103;
 h=content-type:cc:to:subject:message-id:date:mime-version:from
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=OvDWXp/OsbLl1ZGmPHtIMNn620VdXB1vGyUnspnGGGU=;
 b=o3P2/XZigNSXuGIjlZIrSJvE2aj9EzP3dsbhN4WY6Sc4OgPYO8qxanYZVytFedx2Ec
 IdrBFsWB+J/BKc1wIp9dT2nR/foGAmTQ98D89HnbI54huzTVAQfEfFNDSWvICKoewg63
 G1+YJ/hMUcRBro1AHTj55usiCo9kKRtVuqF86667zDXnhfmzDN8JrYBgKXirJC1w+j+p
 MpaxjDkmO+zx8mZwKJC+pkzwZK3XqNrhxYqP4aXWiafzPjdIeROh3EbY3NpGlOd4Fpw3
 qmgD3M2d8C6v0XtMbvmgP8RuaOEcK1HOJVtlSPICH0XTVmJZMhzKWnNNCLToLDExodus
 zNZw==
X-Gm-Message-State: APuU4Z9Iq9qGMHMiZ4A2oGlvdkrIPlPyeFsY9CFWlw7v9DcqhpldUXoA
 X6ZwrSkEGYmv0ATjJaOJL3BlWhXJHaI+YJnZuCWAeX7JKi4mguW0iR0GZi0tQOOOoybctzkadUK
 YGvr6FXY3V3vN0IwhfAL+K2bwq6af8bFtOg==
X-Gm-Gg: AZFdTZeYlIbN4ethjeEMHftld+Ffh3eAeMlI0b2NdbQ8iD0cvxpt3DfYKJT4h7eSxH0
 kJ0H1yO+s27Hi1sgfVFceLIEC/4SQYH3wFPaRbBIqnElDvy4zG8i7gkcXmTq+oBEicTFcvqk8SS
 /6uye4wmL3e/xFLiIxTLgt0rVxc9yqPdi6Phv8UEse6HM9uYN/YOykZhlWXNY8jnmHqS/CNLeWg
 gwKqx4NxNyTwo1hWQVE5q+0MMfHKgMu/8Y1W4PZl4DCHygoRt5qqev6C4s1Qjh7CbgIYJdz/yZW
 SzGy9es0F2TKKUAm+RtuS++KMz1KyXZ8f3wfk3D8W3uhZ3eOpKlirzyxO6P95Hy2ENwvV5o4olN
 AkbwuVgRvV8qpWlVMKNHliUEE0g2Pa/YyYF61xdH/FHd92+zauysNODaK/g==
X-Received: by 2002:a9d:6511:0:b0:862:7464:69db with SMTP id
 46e09a7af769-8643c442cc4mr5424546a34.2.1796892302771; Thu, 10 Dec 2026
 00:45:02 -0800 (PST)
Received: from 511566560828 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 10 Dec 2026 00:45:02 -0800
From: anyashprasad.work@gmail.com
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 00:45:02 -0800
X-Gm-Features: Aa3M54pwFdmOjBylD_Yw7__mGEPz-S5fo0cEPxloMLbDdra6B4KipMcUSOHf2G8
Message-ID: <CAPbPpgOx673Wtb403THc4E2nZwx5-boG8QOMcXx8=qm=puyk=w@mail.gmail.com>
Subject: [PATCH 0/7] fs/bfs, fs/affs, fs/f2fs: hardening fixes for
 crafted-filesystem handling
To: grub-devel@gnu.org
Cc: lsandova@redhat.com
Received-SPF: pass client-ip=2607:f8b0:4864:20::32c;
 envelope-from=anyashprasad.work@gmail.com; helo=mail-ot1-x32c.google.com
X-Spam_score_int: -10
X-Spam_score: -1.1
X-Spam_bar: -
X-Spam_report: (-1.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FORGED_GMAIL_RCVD=1,
 FREEMAIL_FROM=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Thu, 10 Dec 2026 08:17:41 -0500
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
X-Spam-Status: No, score=0.2 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_INVALID,DKIM_SIGNED,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGksCgpUaGlzIHNlcmllcyBmaXhlcyBzZXZlbiBtZW1vcnktc2FmZXR5IGlzc3VlcyBpbiB0aGUg
QkZTLCBBRkZTIGFuZCBGMkZTCmZpbGVzeXN0ZW0gZHJpdmVycywgZm91bmQgYnkgZnV6emluZyBj
cmFmdGVkIGZpbGVzeXN0ZW0gaW1hZ2VzIHVuZGVyCkFkZHJlc3NTYW5pdGl6ZXIgKGdydWItZW11
KS4gU2l4IHdlcmUgZGlzY2xvc2VkIHByaXZhdGVseSB0byB0aGUgR1JVQgpzZWN1cml0eSB0ZWFt
IG9uIDIwMjYtMTEtMjMsIGFuZCB0aGUgdGVhbSBjb25maXJtZWQgb24gMjAyNi0xMi0xMCB0aGF0
CnRoZXkgYXJlIGhhcmRlbmluZ3MsIG5vdCBDVkVzIChCRlMvQUZGUyBhcmUgdW5kZXIgU2VjdXJl
IEJvb3QgbG9ja2Rvd247CnRoZSBGMkZTIGlzc3VlcyB3ZXJlIGZvdW5kIGludGVybmFsbHkgd2l0
aCBhIENWU1MgYmVsb3cgSElHSCksIGFuZAppbnZpdGVkIHRoZXNlIGZpeGVzIGFzIHVwc3RyZWFt
IHBhdGNoZXMuIEEgc2V2ZW50aCBpc3N1ZSwgaW4gdGhlIEFGRlMKZGlyZWN0b3J5IGl0ZXJhdG9y
LCB3YXMgZm91bmQgd2hpbGUgcmV2aWV3aW5nIHRoZSBmaXhlcyBhbmQgaXMKaW5jbHVkZWQgaGVy
ZS4KClRoZSBzZXJpZXMsIGluIG9yZGVyOgoKIDEvNyAgZnMvYmZzOiBGaXggaGVhcCBvdmVyZmxv
dyBpbiBsb25nLXN5bWxpbmsgcmVhZAogICAgICByZWFkX3N5bWxpbmsoKSBhbGxvY2F0ZXMgc3lt
c2l6ZSArIDEgd2l0aCBzeW1zaXplIGZyb20gdGhlCiAgICAgIGlub2RlOyAweEZGRkZGRkZGRkZG
RkZGRkYgd3JhcHMgdGhlIGFkZGl0aW9uIHRvIDAuCiAyLzcgIGZzL2JmczogRml4IGJ1ZmZlciBv
dmVyZmxvdyBhbmQgT09CIHJlYWQgaW4gcmVhZF9iZnNfYXR0ciAoKQogICAgICBUaGUgY29weSBs
ZW5ndGggdG9vayB0aGUgbGFyZ2VyIG9mIHRoZSBidWZmZXIgYW5kIHZhbHVlCiAgICAgIGxlbmd0
aHMsIG92ZXJmbG93aW5nIGFuIDgtYnl0ZSBzdGFjayB2YXJpYWJsZTsgc21hbGxfZGF0YQogICAg
ICBlbnRyaWVzIHdlcmUgYWxzbyByZWFkIHdpdGhvdXQgYm91bmRzIGNoZWNrcy4KIDMvNyAgZnMv
YmZzOiBGaXggb2ZmLWJ5LW9uZSBpbiBkb3VibGUtaW5kaXJlY3QgZXh0ZW50IGJvdW5kcwogICAg
ICBsMW4vbDJuIHdlcmUgYWxsb3dlZCB0byBlcXVhbCB0aGUgZW50cnkgY291bnQsIHJlYWRpbmcg
b25lCiAgICAgIGV4dGVudCBwYXN0IHRoZSBhbGxvY2F0ZWQgYXJyYXlzLgogNC83ICBmcy9iZnM6
IENsYW1wIGJ0cmVlIGtleSBzdGFydCBvZmZzZXRzIGFuZCBlbmZvcmNlIHN0YXJ0IDw9IGVuZAog
ICAgICBVbmNsYW1wZWQga2V5IHN0YXJ0IG9mZnNldCBhbmQgbm9uLW1vbm90b25pYyBrZXkgbGVu
Z3RocyByZWFkCiAgICAgIHBhc3QgdGhlIGFsbG9jYXRlZCBub2RlIGJ1ZmZlcnMuCiA1LzcgIGZz
L2FmZnM6IEZpeCBkb3VibGUtZnJlZSBhbmQgVUFGIG9mIG9yaWdfbm9kZSBpbiBpdGVyYXRlX2Rp
ciAoKQogICAgICBPbmUgc2hhcmVkIG5vZGUgd2FzIHBhc3NlZCB0byB0aGUgaG9vayBmb3IgYm90
aCAiLiIgYW5kICIuLiIuCiA2LzcgIGZzL2FmZnM6IEF2b2lkIGRhbmdsaW5nIGRpci0+cGFyZW50
IHBvaW50ZXIgaW4gaXRlcmF0ZV9kaXIgKCkKICAgICAgVGhlIGJvcnJvd2VkIHBhcmVudCBwb2lu
dGVyIHdhcyBmcmVlZCBieSBmcmVlX3N0YWNrKCkgb24KICAgICAgZGlyZWN0b3JpZXMgdHdvIGxl
dmVscyBkZWVwLgogNy83ICBmcy9mMmZzOiBCb3VuZCBkaXJlY3RvcnktZW50cnkgbmFtZSBjb3Bp
ZXMgdG8gdGhlIGRlbnRyeSBibG9jawogICAgICBObyBjaGVjayB0aGF0IGEgZGVudHJ5IG5hbWUg
Zml0cyB0aGUgZmlsZW5hbWUgYXJyYXkuCgpFYWNoIGZpeCB3YXMgdGVzdGVkIHdpdGggdGhlIFBv
QyBpbWFnZSB0aGF0IHRyaWdnZXJlZCB0aGUgb3JpZ2luYWwKQVNhbiByZXBvcnQgcGx1cyB2YWxp
ZC1maWxlc3lzdGVtIGNvbnRyb2xzOiBhbGwgdHJpZ2dlcnMgbm93IGV4aXQKY2xlYW4gd2l0aCBu
byBBU2FuIHJlcG9ydCwgYW5kIHZhbGlkIEJGUy9BRkZTL0YyRlMgaW1hZ2VzIHN0aWxsIG1vdW50
CmFuZCBsaXN0IGNvcnJlY3RseSAoMTgtY2FzZSBiYXR0ZXJ5LCBubyByZWdyZXNzaW9ucykuIFRo
ZSBzZXJpZXMgaXMKYmFzZWQgb24gbWFzdGVyIGF0IDNmMThiOWEgKGdydWItMi4xOC1yYzEpIGFu
ZCBhcHBsaWVzIGNsZWFubHkuCgpPbmUgbm90ZTogYSBzZXZlbnRoIGRpc2Nsb3NlZCBpc3N1ZSwg
dGhlIEYyRlMgemVyby1sZW5ndGggZGlyZWN0b3J5CmVudHJ5IGluZmluaXRlIGxvb3AsIGlzIGFs
cmVhZHkgZml4ZWQgdXBzdHJlYW0gKGNvbW1pdCA2ZmJjNjA1NSwKTVIgITIwNSkgYW5kIGlzIG5v
dCBpbmNsdWRlZCBoZXJlLgoKVGhhbmtzIHRvIExlb25hcmRvIFNhbmRvdmFsIEdvbnphbGV6IGFu
ZCB0aGUgR1JVQiBzZWN1cml0eSB0ZWFtIGZvcgp0cmlhZ2luZyB0aGUgb3JpZ2luYWwgcmVwb3J0
cy4KCkFueWFzaCBQcmFzYWQKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRw
czovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
