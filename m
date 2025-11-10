Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 485DDCCF9E3
	for <grub-devel@archiver.kernel.org>; Mon, 10 Nov 2025 03:58:10 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vIJ1a-0006Sv-Ck; Sun, 09 Nov 2025 22:57:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1vIJ1V-0006Q0-7v
 for grub-devel@gnu.org; Sun, 09 Nov 2025 22:56:57 -0500
Received: from mail-ed1-x52e.google.com ([2a00:1450:4864:20::52e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1vIJ1T-0003Ll-C4
 for grub-devel@gnu.org; Sun, 09 Nov 2025 22:56:56 -0500
Received: by mail-ed1-x52e.google.com with SMTP id
 4fb4d7f45d1cf-6408f9cb1dcso4348216a12.3
 for <grub-devel@gnu.org>; Sun, 09 Nov 2025 19:56:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1762747012;
 x=1763351812; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=K/2WIKj8n7cQ6/hTDCQOebzFY2dUWhFIBg4578pHI8U=;
 b=fNQMLwqebCg5zqDsBzsvJfkjGcIXbBN4+bIm/JzcxjrQxgMTr7v54+aip+fgRtDsnZ
 8TXURApiDNdyXDJiVdFlAsf0ffLde28hwnHZyoTvMXxPhqpTqDmcj3y1zsSLkNFygHun
 strohLb/EHf9FyH7ap/bYjrNrbOcLgWD9IevjKklMivAZ6oRf1mIXSj42W756w3x8a9L
 iUJzARmmMgisI+JKh2G8a1OYKsK8cYXl+O5gB55D0A35ZfWPG6yyDtC9ndqbB3ennUnE
 adUttCA0rrv8Z+tKw3S6noFzbOM6/+Q41ATEC/o96Y2WFA8OhQRls71Iu92VxZBqbhmn
 bIrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1762747012; x=1763351812;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to;
 bh=K/2WIKj8n7cQ6/hTDCQOebzFY2dUWhFIBg4578pHI8U=;
 b=kRWHwTU+wiabgjD/cD6Gy9DSJS5nO11/3rj5TWFM53o2YdEMFLk+r4sSyIB+1pC/RV
 H/yM3RjmUSPzwlcrz6WCz7AnC+DFiiqVGXbq2NJmFuHBhvyh14RbxywFM9PuKbIb8ipS
 O/obkMNdgOxh/G5DAE6oBS3+DRSDGtRB+m9D0fC/67+F+KSzFgACc2A14R5y2NT1V/DO
 H9YBMqMjRmi6MDvR9LATUpkAYQjr2vHgjEAe4xiCduhT+fe7dj3TkNbgQeqYNw3KfP9d
 mdYgfv/rrcgXigGdT9XD07tGsGaEoK+SfJhS3CWcEbHeX8sgtt2K/27Dzs/JkTCOHVis
 +NOQ==
X-Gm-Message-State: AOJu0YyY3eTTtoiK/OuX+LNAztip4Y9pM8V0dNrnSfXCwLmvCK0rD8fr
 k5dkbM4w9u+MJa9V/XhGLTaGzATjjpD44itZIJqhi/mhUSgNa1U2076NZBnjvMHMUJTzkHsz7yb
 ZNjY=
X-Gm-Gg: ASbGncvqf41Zcf7l2tSWKy5PnBxmuz9SXAx+Mz2vaIwEpenfhrxYq8Huf6//hX7c98U
 +PoMkptlnXDniGqjUsWrkRESK9RSpTgpJBcrd94ghcRGqFeZgsOYtqrES24eNtmGgQORqKCeiW9
 RZE10XoMEO/J/l4ORkli6It/AjCnyN4DYBLdx7QKakWpqhR8dYK6DKLFypzHHvQTP5L7oo7wT8e
 aKONi9/MR/DFUUyhJ4TNlYZi5cWDsOfIfIgEKr4W+PIMmgDI7HchqFoX9exAAFCakXeG4K55RF2
 EO1SY3daWpq4IuFIT82yM+WR/+u5zf1DRf7WBaGLnKxu8IebYq+0hwccmqcew3p7L6i8q3E4d1I
 3WzJdn+7SXHly3QK5rOHpCCMGcuYSIEt5ByyzNXV71RwtFp8g22SSeoPy8o43Zbh7d5WEUeaRSq
 Ch2sr1Q5aOXuD9vSJrriAj2rSK
X-Google-Smtp-Source: AGHT+IFl0J+n02HVaswumD8jDMOOEPZ3QDpJ3iiA9Cz5XZD6+H49v3CwqboWwPqh8OwSD2ggecvpBw==
X-Received: by 2002:a05:6402:13c8:b0:640:c8b8:d40 with SMTP id
 4fb4d7f45d1cf-6415dc0043emr6392693a12.3.1762747011784; 
 Sun, 09 Nov 2025 19:56:51 -0800 (PST)
Received: from crass-HP-ZBook-15-G2.lan ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6411f862bd0sm10496080a12.26.2025.11.09.19.56.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 09 Nov 2025 19:56:51 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org
Cc: Daniel Kiper <dkiper@net-space.pl>, Leo Sandoval <lsandova@redhat.com>,
 Andrew Hamilton <adhamilt@gmail.com>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH v2 3/4] tests/erofs_test: Disable filetime check for
 erofs_compact
Date: Sun,  9 Nov 2025 21:56:31 -0600
Message-Id: <6d38a2dc6fb707f2018f260537cfb4cd4ed8b4d0.1762746714.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1762746714.git.development@efficientek.com>
References: <cover.1762746714.git.development@efficientek.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::52e;
 envelope-from=development@efficientek.com; helo=mail-ed1-x52e.google.com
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

Q29tcGFjdCBFUk9GUyBpbm9kZXMgZG8gbm90IGFsbG93IGZvciBtb2RpZmljYXRpb24gdGltZXMg
dGhhdCBhcmUKZGlmZmVyZW50IGZyb20gRlMgY3JlYXRpb24gdGltZXMuIFRoZSBmaWxlIG1vZGlm
aWNhdGlvbiB0aW1lIGNoZWNrIGlzCmRvbmUgYmV0d2VlbiB0aGUgRVJPRlMgaW1hZ2UgYW5kIHRo
ZSBmaWxlIHN5c3RlbSB3aGVyZSB0ZXN0IHRlbXBvcmFyeQpmaWxlcyBhcmUgd3JpdHRlbiB0bywg
bm90IHRoZSBmaWxlcyBhcyBzZWVuIGZyb20gdGhlIG1vdW50ZWQgRVJPRlMgaW1hZ2UuClNvIGl0
cyBsaWtlbHkgdGhhdCB0aGUgZmlsZSBtb2RpZmljYXRpb24gdGltZSB3aWxsIGJlIGRpZmZlcmVu
dCwgbW9yZQpzbyB3aGVuIHJ1biBvbiBzbG93ZXIgc3lzdGVtcy4KClNpZ25lZC1vZmYtYnk6IEds
ZW5uIFdhc2hidXJuIDxkZXZlbG9wbWVudEBlZmZpY2llbnRlay5jb20+Ci0tLQogdGVzdHMvdXRp
bC9ncnViLWZzLXRlc3Rlci5pbiB8IDQgKysrKwogMSBmaWxlIGNoYW5nZWQsIDQgaW5zZXJ0aW9u
cygrKQoKZGlmZiAtLWdpdCBhL3Rlc3RzL3V0aWwvZ3J1Yi1mcy10ZXN0ZXIuaW4gYi90ZXN0cy91
dGlsL2dydWItZnMtdGVzdGVyLmluCmluZGV4IDEwNmVkZmE4YTBmNC4uMzI1ZTAyNTQ2MDA2IDEw
MDY0NAotLS0gYS90ZXN0cy91dGlsL2dydWItZnMtdGVzdGVyLmluCisrKyBiL3Rlc3RzL3V0aWwv
Z3J1Yi1mcy10ZXN0ZXIuaW4KQEAgLTU4Nyw2ICs1ODcsMTAgQEAgZm9yIExPR1NFQ1NJWkUgaW4g
JChyYW5nZSAiJE1JTkxPR1NFQ1NJWkUiICIkTUFYTE9HU0VDU0laRSIgMSk7IGRvCiAJCSMgRlMg
TElNSVRBVElPTjogcm9tZnMgaGFzIG5vIHRpbWVzdGFtcHMuCiAJCXgicm9tZnMiKQogCQkgICAg
Tk9GSUxFVElNRT15OyBOT0ZTVElNRT15OzsKKwkJIyBGUyBMSU1JVEFUSU9OOiBDb21wYWN0IGlu
b2RlcyBkbyBub3QgYWxsb3cgZm9yIG1vZGlmaWNhdGlvbgorCQkjICAgdGltZXMgdGhhdCBhcmUg
ZGlmZmVyZW50IGZyb20gRlMgY3JlYXRpb24gdGltZXMuCisJCXgiZXJvZnNfY29tcGFjdCIpCisJ
CSAgICBOT0ZJTEVUSU1FPXk7OwogCSAgICBlc2FjCiAKIAkgICAgTk9GU0xBQkVMPW4KLS0gCjIu
MzQuMQoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdy
dWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdu
dS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
