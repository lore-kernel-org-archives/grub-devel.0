Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A2F96CF58CC
	for <grub-devel@archiver.kernel.org>; Wed, 19 Nov 2025 19:12:41 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vLnbT-0004na-Ks; Wed, 19 Nov 2025 14:12:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1vLnb9-0004gs-3M
 for grub-devel@gnu.org; Wed, 19 Nov 2025 14:12:12 -0500
Received: from mail-ed1-x529.google.com ([2a00:1450:4864:20::529])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1vLnb6-0003XK-TA
 for grub-devel@gnu.org; Wed, 19 Nov 2025 14:12:10 -0500
Received: by mail-ed1-x529.google.com with SMTP id
 4fb4d7f45d1cf-6418b55f86dso51741a12.1
 for <grub-devel@gnu.org>; Wed, 19 Nov 2025 11:12:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1763579525;
 x=1764184325; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=fap3Cx0bLOPPGlgvpTHuZe00EpiXLhKTd17vXZxpB5c=;
 b=ptJo1qmHOYn1lYyfYqzS2gcnBctGR4I61ar4rLK8Ea/f8YcHRRSrpvv7SqOwbukorT
 PgqXXzF6LwVmi861nnnt37+mdctd4L7r6HdoKY1oaM2ODmz4ro/h/Tr96jiK+NnANE3N
 WrJn/Ihnx6VxwCl/u5+FHPgYzZukpYhXtH41YOuqZLp+wex2FYG3m8p5g7hWgHeUiWpY
 EUMFsQ4yvR5OrnJRrDvLWsfg0eZaZnmv1ANDdEJROXWdb8ZvFaacWv3/jR5GnvzNxIIe
 l7UT7bGDVeC4hx05+1OC/BOqUiaWX+tvqMEpDG21EPVA8cnXYVrGGboRFxxV7TPxOkKG
 17dA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1763579525; x=1764184325;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to;
 bh=fap3Cx0bLOPPGlgvpTHuZe00EpiXLhKTd17vXZxpB5c=;
 b=kuUEPxp6DOpdn/peBzW4iXzFCYt2+NH2lflNxrNimpRiGlCnd2pW0Bxa791w4Hdr78
 Lb4HC4r0fWc6L0EtLIwKXHHmuteypLQDInlsLi2iHLp71TVv3lArcOcS/wkNMTdcJC4B
 osAexomb5yi2h3q+1GtfWVWW9eTkLyJBqwU+IIFX/C2bIiOZBPnmuQAjPZqCVWMq1zHU
 UNVsKTZW09l6OUJvSgNR1xPgrA+bJN2JcLhNg44c+O+0aCXRkVsKIQTtoVBZmtzeLeWs
 I9Pn65sAcwjIAwaYm5nFuin57urUr14pH3a/Fry/EYdjmGe4umZGNuzpzfRuQKOR7lCX
 mrow==
X-Gm-Message-State: AOJu0YynO/VWGj29PY45pZ0BQMpamTXAtZqgNJ04E3TcTRI7k6zVabq+
 YzI1hgwdgcf8U/o0DWPLJpBF+iK+Fdc6nANZzYp3TnhiPUIhnPF9nUoHPgNt/l0fvY0nXs2Fl5N
 J3VeXgA==
X-Gm-Gg: ASbGncsIIO2sfk2VLA0UTcJflWJqdpgvR9neNYcKXtgu5pEKQ5D0sce2F18q6Elyzrs
 VSZX6R8lmdN1slKnYjJkknNu6nZmHHLlvTA74hRn6m7AAndBfyQpmwYOGuf2kkRaxZi39pYr51B
 01RAJnAGoFLmGNa2c9PRMAqLPh9sV2WegXDjde26eWp97DIsd24tPq63+HDAkAinVn/FD2zmnFT
 fm2pj5OM50xxZhj90plxddktTRVh5344JbgrdK0lQU/bui0+FoT+sOq/u9QA9ZZBQdRCwoZvfNj
 dz/FELXfxa4xHgGEHWmqyP+6idHMhhTiatwvit6JCwaWtYBVK5Sy48QaTOFuOqWvFlwTLPAuRIz
 EwSHkxVq30jzSS0g4DZ9iu+G7UmIovj8Lc8pcm3Np/WI7egDSN32DH3UkxHIA5b+20g1hlU+WVZ
 toCcz5UCdk3dggxsE5eBDCabg1E6GkD+by0Lk=
X-Google-Smtp-Source: AGHT+IHKkh0cs29l4qtTdgRAkw8S36/3NYRjkemENb0UXHv7HRg6JCGinTZtkqQaYAXX9cJZTx/65A==
X-Received: by 2002:a05:6402:1472:b0:640:af04:d71d with SMTP id
 4fb4d7f45d1cf-64536440a17mr367295a12.22.1763579523801; 
 Wed, 19 Nov 2025 11:12:03 -0800 (PST)
Received: from crass-HP-ZBook-15-G2.lan ([199.58.83.10])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-645363b5fe9sm253247a12.11.2025.11.19.11.12.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 19 Nov 2025 11:12:03 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org
Cc: Daniel Kiper <dkiper@net-space.pl>, Leo Sandoval <lsandova@redhat.com>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH 2/2] Revert "tests: Remove -w param from mkfs.hfsplus command"
Date: Wed, 19 Nov 2025 13:11:35 -0600
Message-Id: <562d1bd861aa5f551851693f0c1fa1acbc257382.1763574369.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1763574369.git.development@efficientek.com>
References: <cover.1763574369.git.development@efficientek.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::529;
 envelope-from=development@efficientek.com; helo=mail-ed1-x529.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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

VGhlIG9yaWdpbmFsIGNvbW1pdCByZW1vdmVzIHRlc3Rpbmcgb2YgR1JVQidzIHN1cHBvcnQgZm9y
IEhGUysKd3JhcHBpbmcgYW5kIHJlcGxhY2VzIGl0IHdpdGggdGVzdGluZyB0aGF0IGlzIGFuIGV4
YWN0IGR1cGxpY2F0ZSBvZgphbm90aGVyIHRlc3QsIG5hbWVseSBIRlMrIHdpdGhvdXQgd3JhcHBp
bmcuIFRvIHN0YXJ0LCB0aGUgY2hhbmdlIGlzCm1pc2xlYWRpbmcgaW4gdGhhdCBpdCBzdWdnZXN0
cyB0aGF0IHRoZSB0ZXN0aW5nIG9mIEhGUysgd3JhcHBpbmcgaXMKc3RpbGwgdGFraW5nIHBsYWNl
LCB3aGVuIGl0IGlzIG5vdC4gSWYgaXQgd2FzIGRlc2lyZWQgdG8gcmVtb3ZlIHN1cHBvcnQKZm9y
IHRlc3RpbmcgdGhlIEhGUysgd3JhcHBpbmcsIHRoZW4gdGhlIHRlc3Qgc2hvdWxkIGhhdmUgYmVl
biByZW1vdmVkCmVudGlyZWx5LiBTZWNvbmQsIGhhdmluZyBhIHNlcmllcyBvZiB0ZXN0cyB0aGF0
IGFyZSBleGFjdGx5IHRoZSBzYW1lIGlzCmp1c3QgYSB3YXN0ZSBvZiB0ZXN0aW5nIHJlc291cmNl
cy4gQW5kIHRoaXJkLCB0aGUganVzdGlmaWNhdGlvbiBmb3IgdGhlCmNoYW5nZSBpcyBub25zZW5z
aWNhbC4gSnVzdCBiZWNhdXNlIGEgcmVxdWlyZWQgcHJvZ3JhbSBtYXkgbm90IGhhdmUKYSByZXF1
aXJlZCBmZWF0dXJlIG9uIGEgcGFydGljdWxhciBkaXN0cm8gaXMgbm90IGEgcmVhc29uIHRoYXQg
YSB0ZXN0CnNob3VsZCBiZSByZW1vdmVkLiBSZWR1Y2luZyB0ZXN0IGNvdmVyYWdlIGJlY2F1c2Ug
c29tZSBkaXN0cm9zIGRvIG5vdApoYXZlIHRoZSB0b29scyBHUlVCIG5lZWRzIHRvIHJ1biBjZXJ0
YWluIHRlc3RzIGdvZXMgYWdhaW5zdCB0aGUgdGVzdGluZwpwcmlvcml0eSB0byBoYXZlIHRlc3Qg
Y292ZXJhZ2UgYmUgYXMgYnJvYWQgYXMgcG9zc2libGUuIFRoZSBmYWN0IGlzCnRoYXQgRGViaWFu
LCB0aGUgb2ZmaWNpYWxseSBzdXBwb3J0ZWQgZGlzdHJvIGZvciBydW5uaW5nIHRoZSB0ZXN0cywg
ZG9lcwpoYXZlIGEgbWtmcy5oZnNwbHVzIHRoYXQgc3VwcG9ydHMgdGhlIC13IHBhcmFtZXRlci4K
ClRoaXMgcmV2ZXJ0cyBjb21taXQgMmJjMDkyOWEyICh0ZXN0czogUmVtb3ZlIC13IHBhcmFtIGZy
b20gbWtmcy5oZnNwbHVzIGNvbW1hbmQpLgoKU2lnbmVkLW9mZi1ieTogR2xlbm4gV2FzaGJ1cm4g
PGRldmVsb3BtZW50QGVmZmljaWVudGVrLmNvbT4KLS0tCiB0ZXN0cy91dGlsL2dydWItZnMtdGVz
dGVyLmluIHwgMiArLQogMSBmaWxlIGNoYW5nZWQsIDEgaW5zZXJ0aW9uKCspLCAxIGRlbGV0aW9u
KC0pCgpkaWZmIC0tZ2l0IGEvdGVzdHMvdXRpbC9ncnViLWZzLXRlc3Rlci5pbiBiL3Rlc3RzL3V0
aWwvZ3J1Yi1mcy10ZXN0ZXIuaW4KaW5kZXggYmZiN2IwNTUzNmY3Li43MTk5MzIyYzYxZDUgMTAw
NjQ0Ci0tLSBhL3Rlc3RzL3V0aWwvZ3J1Yi1mcy10ZXN0ZXIuaW4KKysrIGIvdGVzdHMvdXRpbC9n
cnViLWZzLXRlc3Rlci5pbgpAQCAtNzM1LDcgKzczNSw3IEBAIGZvciBMT0dTRUNTSVpFIGluICQo
cmFuZ2UgIiRNSU5MT0dTRUNTSVpFIiAiJE1BWExPR1NFQ1NJWkUiIDEpOyBkbwogCQkgICAgIm1r
ZnMuaGZzcGx1cyIgLWIgJEJMS1NJWkUgLXYgIiRGU0xBQkVMIiAiJHtNT1VOVERFVklDRX0iCiAJ
CSAgICBkZCBpZj0vZGV2L3VyYW5kb20gb2Y9IiR7TU9VTlRERVZJQ0V9IiBicz0xIHNlZWs9JCgo
MHg0NjgpKSBjb252PW5vdHJ1bmMgY291bnQ9OCA7OwogCQl4Imhmc3BsdXNfd3JhcCIpCi0JCSAg
ICAibWtmcy5oZnNwbHVzIiAtYiAkQkxLU0laRSAtdiAiJEZTTEFCRUwiICIke01PVU5UREVWSUNF
fSIKKwkJICAgICJta2ZzLmhmc3BsdXMiIC13IC1iICRCTEtTSVpFIC12ICIkRlNMQUJFTCIgIiR7
TU9VTlRERVZJQ0V9IgogCQkgICAgZGQgaWY9L2Rldi91cmFuZG9tIG9mPSIke01PVU5UREVWSUNF
fSIgYnM9MSBzZWVrPSQoKDB4NDY4KSkgY29udj1ub3RydW5jIGNvdW50PTgKIAkJICAgIE1PVU5U
RlM9Imhmc3BsdXMiOzsKIAkJeCJoZnNwbHVzX2Nhc2VzZW5zIikKLS0gCjIuMzQuMQoKCl9fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFp
bGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1h
bi9saXN0aW5mby9ncnViLWRldmVsCg==
