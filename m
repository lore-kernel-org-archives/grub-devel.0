Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F21AD606A327
	for <grub-devel@archiver.kernel.org>; Thu, 10 Dec 2026 13:19:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KnJNwEN2
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1xbe1s-0007DE-8R; Thu, 10 Dec 2026 08:17:48 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anyashprasad.work@gmail.com>)
 id 1xbZmB-0004ok-Gf
 for grub-devel@gnu.org; Thu, 10 Dec 2026 03:45:19 -0500
Received: from mail-ot1-x32c.google.com ([2607:f8b0:4864:20::32c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <anyashprasad.work@gmail.com>)
 id 1xbZmA-0002W1-0u
 for grub-devel@gnu.org; Thu, 10 Dec 2026 03:45:19 -0500
Received: by mail-ot1-x32c.google.com with SMTP id
 46e09a7af769-8643c9b8a28so251204a34.2
 for <grub-devel@gnu.org>; Thu, 10 Dec 2026 00:45:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796892317; cv=none;
 d=google.com; s=arc-20260327;
 b=dhINVD1A7RbYmtwp3nHJJG8go5vGvBxwYh3fNHG0Lf9SFTepS7Z3ydU1DTNEeizT0k
 Lttfxc86O2gCIVEbt2WNkfIx3YoDT32zI4D/R3no+2FLMVng/6vheydVoMeQ3Wpo/rJL
 b12hVQ8ePPFsWkorGWWvrcCWNIOxskWVT9EXcPRrUvd5DgsbZgr8Wr1FBGajxztU02f8
 /PTurIzCbGNLTuRh0L08tj94OUCoh0+HDCNfXTFrwIJYtWgIpxYcFaAmeC7NJDUjKjLb
 jxCq4BL03XLpFq6CgLGkBXgPatchJSsQsHIseW8kvb+QIViv5nZrIgQnl2f882wKXT4F
 D8/Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
 bh=amvOSG0qtEOVPRN+HCJMht+HEPAZyR3XTvFxnlt8fBE=;
 fh=X249dKTdZbEvvo71tf45CgQzUx7ufgmj0YGsOlNF5HY=;
 b=AefMlTclj8N1oDblFt70mw5VXcM3hGBXKdAuOzu90zinCo/A9SSuEMElVhOFmOmlm9
 R2/8bEUSmEG8oxU8JrVqsn32Zxv1pmlo/u9DuJORhWYA5HkGfnb70bz7LECOl0DOGWHn
 Rn0d6ufRuQX8Sf/8oCIrnVw+8TO2FS/iX4XeEAB1G5DoubpSOU7FxAqB7k7iDyZtxB1R
 iQsy49bTlNmKTMiM7aMfD9kOJnDts4yu5jajz9IhFNJ9GwhQRApPWmJUW1+7e+hes7RN
 WWA2L99aQJCkHBiBdjXQtYwpPffzAUgf4faynvIKYqIeEV1E/0fhIBxnMn2nxzZeQ63c
 XXDA==; darn=gnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796892317; x=1797497117; darn=gnu.org;
 h=content-type:cc:to:subject:message-id:date:mime-version:from:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=amvOSG0qtEOVPRN+HCJMht+HEPAZyR3XTvFxnlt8fBE=;
 b=KnJNwEN2j6m5OoopgnHIymVgjtQlX94yQmcMk6g+FDghMmbC52tbjZXshsFLJ6mq4a
 Jo06Pc2MpRkTA/PdSN0BZ1xEzcnoha5oyHjKn/AX4M1hcAwpDk3ACEfqZ7khmmynLJru
 QPmVh0NL0BYbQH8IwwqnlDvMRajamZnuL5G/rfIeO0xtcVxJZGICa9ud5xv5Gxha/kCh
 rYv4GaSzemvZ+7OdL72pEH5CqY3mG+KfZCIcHXm9/TYSi5yQOiq3usdaSmjbqFBVGJxX
 9barmhU9KT3leLSU0JEZRkw61GxPlWqsxfq9nWogpXtgaufCSJsB9+tLLLAlXkObc5Q5
 caQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796892317; x=1797497117;
 h=content-type:cc:to:subject:message-id:date:mime-version:from
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=amvOSG0qtEOVPRN+HCJMht+HEPAZyR3XTvFxnlt8fBE=;
 b=ypSPWomo6A24XRvbHRMJ39pXaQ8RxzvSr+EUFT0DcbBIvhIWhFQgci2MljRabUzZh7
 1jYNc0o5Q7UicNFp+hDG+/t2kDabmJg+Hiwnx6JvDawPbU66ONrQcKd+BPLNkN2UUFm2
 lCGj52a6yQt1KswdtpnII+ak4VdaTKrzd06JyBbGp9ZdCpucBDimu21SHNH1h+MJZ083
 QguGvsMhmrzZbGAmOqh10Ufd534TK+VAAA5oG0rD6yhuMaywJfGU0prwrOUZy9SJ+nZG
 xVGaF6Er/HNZwqqK+sQExHcNwsIKqPvpfhZ/iZ8dBsiPNl5Gi+mMOF3rckWasvY02Wl+
 q4OQ==
X-Gm-Message-State: APuU4Z8KzeXSc6E933DrSVFnGXRXbpE+XCNmx927IzuVQcEgaBuIvNt8
 WGiJEvoYgAVulLep6MAoHSpRxF0gOAsKOrICgfmnn6lciAqVfjrhDjdlAc8xqkARBEpOjeUWXIO
 Kgh5IsQy6yw8WfaKjXccbsCM3Me8O14ODRQLh
X-Gm-Gg: AZFdTZecm8jPU9ku0NxMXC0BoQZJd6pr1HLZPL0kID9qpjIxgFLvhfQdxK7ZC8+4nZf
 QQGxvAQ+DsNI73okIojbnqi8pSb0XN6Y3pVy/YQkzhuff8wW+exxK3vXJKzUE+cSPYGhS8AlkCR
 tfnYhdrQebgvsdzXbORL4cS++CwZs0DtAysVfDr7WhbJ0dHNc4o4A2IGmT/pHDn2r2Qgqhj7Aad
 gYwTXj12VlcRrpPtO4g0FqYt4kt50eV7E7oaNGlEYf5UgZZDUEMeFZls9LY8I490c2USe1pL605
 4rZ03c16DBvyiayQ97u1DqlNdg0CXEk3IvWeW/beCm1imHdwLHrAEoqvNGkUeqBWkHbuykCuwBu
 wcCuTDtVbFiQBKaNm5xitzxAhuIvWCKqZMPmL
X-Received: by 2002:a9d:60f6:0:b0:862:b558:4c04 with SMTP id
 46e09a7af769-86444195301mr4210406a34.0.1796892316855; Thu, 10 Dec 2026
 00:45:16 -0800 (PST)
Received: from 511566560828 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 10 Dec 2026 00:45:16 -0800
From: anyashprasad.work@gmail.com
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 00:45:16 -0800
X-Gm-Features: Aa3M54qvIZZqd4PjZaGKN--4WhDwfRYEp1tJAomlT2_RKty_WlImxglL3_Ig8YQ
Message-ID: <CAPbPpgMMa18mM2dpdJyvJRwGrBOxHXxUjJcQUOOsqg2_hHV8LA@mail.gmail.com>
Subject: [PATCH 6/7] fs/affs: Avoid dangling dir->parent pointer in
 iterate_dir ()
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
X-Mailman-Approved-At: Thu, 10 Dec 2026 08:17:42 -0500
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
X-Spam-Status: No, score=-9.8 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_INVALID,DKIM_SIGNED,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Z3J1Yl9hZmZzX2NyZWF0ZV9ub2RlKCkgc3RvcmVkIGEgcmF3IHBvaW50ZXIgdG8gdGhlIHBhcmVu
dCBkaXJlY3RvcnkKbm9kZSBpbiAoKm5vZGUpLT5wYXJlbnQuIFdoZW4gZ3J1Yl9hZmZzX2Rpcigp
IHJlc29sdmVzIGEgcGF0aCBhdCBkZXB0aAo+PSAyIChlLmcuIC9hL2IpLCBncnViX2ZzaGVscF9m
aW5kX2ZpbGUoKSBmcmVlcyB0aGUgaW50ZXJtZWRpYXRlCnBhcmVudCBub2RlIChhKSBpbnNpZGUg
ZnJlZV9zdGFjaygpIGJlZm9yZSByZXR1cm5pbmcgYi4gQ2FsbGluZwpncnViX2FmZnNfaXRlcmF0
ZV9kaXIoYiwgLi4uKSB0aGVuIGRlcmVmZXJlbmNlZCB0aGUgZnJlZWQgcGFyZW50IG5vZGUKdmlh
ICpub2RlID0gKmRpci0+cGFyZW50LCBjYXVzaW5nIGEgaGVhcCB1c2UtYWZ0ZXItZnJlZS4KClN0
b3JlIHRoZSBwYXJlbnQgbWV0YWRhdGEgbmVlZGVkIGZvciAiLi4iIChoYXNfcGFyZW50LCBwYXJl
bnRfYmxvY2ssCmFuZCBwYXJlbnRfbXRpbWUpIGJ5IHZhbHVlIG9uIHN0cnVjdCBncnViX2ZzaGVs
cF9ub2RlIGluc3RlYWQgb2YKa2VlcGluZyBhIGJvcnJvd2VkIHBvaW50ZXIgdG8gYSBub2RlIG93
bmVkIGJ5IGZzaGVscC4KCkFzc2lzdGVkLWJ5OiBNdXNlIEFJLCBHb29nbGUgQW50aWdyYXZpdHkK
U2lnbmVkLW9mZi1ieTogQW55YXNoIFByYXNhZCA8YW55YXNocHJhc2FkLndvcmtAZ21haWwuY29t
PgotLS0KIGdydWItY29yZS9mcy9hZmZzLmMgfCAxNiArKysrKysrKysrKy0tLS0tCiAxIGZpbGUg
Y2hhbmdlZCwgMTEgaW5zZXJ0aW9ucygrKSwgNSBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQgYS9n
cnViLWNvcmUvZnMvYWZmcy5jIGIvZ3J1Yi1jb3JlL2ZzL2FmZnMuYwppbmRleCBiZWY5NzA1Li5l
ODEwMTUyIDEwMDY0NAotLS0gYS9ncnViLWNvcmUvZnMvYWZmcy5jCisrKyBiL2dydWItY29yZS9m
cy9hZmZzLmMKQEAgLTEwNiw3ICsxMDYsOSBAQCBzdHJ1Y3QgZ3J1Yl9mc2hlbHBfbm9kZQogewog
ICBzdHJ1Y3QgZ3J1Yl9hZmZzX2RhdGEgKmRhdGE7CiAgIGdydWJfdWludDMyX3QgYmxvY2s7Ci0g
IHN0cnVjdCBncnViX2ZzaGVscF9ub2RlICpwYXJlbnQ7CisgIGludCBoYXNfcGFyZW50OworICBn
cnViX3VpbnQzMl90IHBhcmVudF9ibG9jazsKKyAgc3RydWN0IGdydWJfYWZmc190aW1lIHBhcmVu
dF9tdGltZTsKICAgc3RydWN0IGdydWJfYWZmc19maWxlIGRpOwogICBncnViX3VpbnQzMl90ICpi
bG9ja19jYWNoZTsKICAgZ3J1Yl91aW50MzJfdCBsYXN0X2Jsb2NrX2NhY2hlOwpAQCAtMjYwLDcg
KzI2Miw3IEBAIGdydWJfYWZmc19tb3VudCAoZ3J1Yl9kaXNrX3QgZGlzaykKIAkgICAgICBkYXRh
LT5odHNpemUgPSBncnViX2JlX3RvX2NwdTMyIChyYmxvY2stPmh0c2l6ZSk7CiAJICAgICAgZGF0
YS0+ZGlyb3Blbi5kYXRhID0gZGF0YTsKIAkgICAgICBkYXRhLT5kaXJvcGVuLmJsb2NrID0gZ3J1
Yl9iZV90b19jcHUzMiAoZGF0YS0+YmJsb2NrLnJvb3RibG9jayk7Ci0JICAgICAgZGF0YS0+ZGly
b3Blbi5wYXJlbnQgPSBOVUxMOworCSAgICAgIGRhdGEtPmRpcm9wZW4uaGFzX3BhcmVudCA9IDA7
CiAJICAgICAgZ3J1Yl9tZW1jcHkgKCZkYXRhLT5kaXJvcGVuLmRpLCByb290YmxvY2ssCiAJCQkg
ICBzaXplb2YgKGRhdGEtPmRpcm9wZW4uZGkpKTsKIAkgICAgICBncnViX2ZyZWUgKHJvb3RibG9j
ayk7CkBAIC0zMzYsNyArMzM4LDkgQEAgZ3J1Yl9hZmZzX2NyZWF0ZV9ub2RlIChncnViX2ZzaGVs
cF9ub2RlX3QgZGlyLAoKICAgKCpub2RlKS0+ZGF0YSA9IGRhdGE7CiAgICgqbm9kZSktPmJsb2Nr
ID0gYmxvY2s7Ci0gICgqbm9kZSktPnBhcmVudCA9IGRpcjsKKyAgKCpub2RlKS0+aGFzX3BhcmVu
dCA9IDE7CisgICgqbm9kZSktPnBhcmVudF9ibG9jayA9IGRpci0+YmxvY2s7CisgICgqbm9kZSkt
PnBhcmVudF9tdGltZSA9IGRpci0+ZGkubXRpbWU7CgogICBsZW4gPSBmaWwtPm5hbWVsZW47CiAg
IGlmIChsZW4gPiBzaXplb2YgKGZpbC0+bmFtZSkpCkBAIC00MTcsMTIgKzQyMSwxNCBAQCBncnVi
X2FmZnNfaXRlcmF0ZV9kaXIgKGdydWJfZnNoZWxwX25vZGVfdCBkaXIsCiAgICpub2RlID0gKmRp
cjsKICAgaWYgKGhvb2sgKCIuIiwgR1JVQl9GU0hFTFBfRElSLCBub2RlLCBob29rX2RhdGEpKQog
ICAgIHJldHVybiAxOwotICBpZiAoZGlyLT5wYXJlbnQpCisgIGlmIChkaXItPmhhc19wYXJlbnQp
CiAgICAgewogICAgICAgbm9kZSA9IGdydWJfemFsbG9jIChzaXplb2YgKCpub2RlKSk7CiAgICAg
ICBpZiAoIW5vZGUpCiAJcmV0dXJuIDE7Ci0gICAgICAqbm9kZSA9ICpkaXItPnBhcmVudDsKKyAg
ICAgIG5vZGUtPmRhdGEgPSBkYXRhOworICAgICAgbm9kZS0+YmxvY2sgPSBkaXItPnBhcmVudF9i
bG9jazsKKyAgICAgIG5vZGUtPmRpLm10aW1lID0gZGlyLT5wYXJlbnRfbXRpbWU7CiAgICAgICBp
ZiAoaG9vayAoIi4uIiwgR1JVQl9GU0hFTFBfRElSLCBub2RlLCBob29rX2RhdGEpKQogCXJldHVy
biAxOwogICAgIH0KLS0gCjIuNTYuMQoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3Jn
Cmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
