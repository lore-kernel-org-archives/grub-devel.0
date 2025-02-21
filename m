Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A5AAFC021B3
	for <grub-devel@archiver.kernel.org>; Fri, 21 Feb 2025 01:06:56 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tlHUv-0007Ie-91; Thu, 20 Feb 2025 20:06:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1tlHUj-0007ID-Kq
 for grub-devel@gnu.org; Thu, 20 Feb 2025 20:06:21 -0500
Received: from mail-wr1-x434.google.com ([2a00:1450:4864:20::434])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1tlHUh-0006u7-DZ
 for grub-devel@gnu.org; Thu, 20 Feb 2025 20:06:21 -0500
Received: by mail-wr1-x434.google.com with SMTP id
 ffacd0b85a97d-38f2b7ce319so1298226f8f.2
 for <grub-devel@gnu.org>; Thu, 20 Feb 2025 17:06:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1740099976; x=1740704776; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:from:to:cc:subject:date:message-id:reply-to;
 bh=BbGF4v4vtAHC0WnaUbM9ZPmnr6V8MDnZpRdFnb8xlQA=;
 b=Z/weZCcbXNVE0ublApp8/egsG9EdpnFO6AO31f6YiARPvrHnI8SI/ep8lR1mTi8T/Q
 CCwIJB1BAmTSlUqOjM6D0reMQ0McSkoqppYOUOkCi/fBgrS5hxXdVO8tVAq/FJGq/u8l
 Ii7dulgsPqOs9V9Ype+7ttHcsk9hLvSq5khCA6GH1SBWqiqh3eR/iQxz15KaZr0BVbGi
 5TuCub09FTpoeaLFL9OlzoccYgnVBpiU8uYxuudmQiJ9V8uPgO9VuSHzdPnJirkO1wxp
 8rCETS2AP2LPCV8Do6gzL24gRIsPqoSME77lcBd4YpsI1J6sorgTURxwbyI5v4l0OECr
 X43A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1740099976; x=1740704776;
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=BbGF4v4vtAHC0WnaUbM9ZPmnr6V8MDnZpRdFnb8xlQA=;
 b=kGblvzjvZLWecwW+9cq/F5cP3zui3hKOwnFe5GknUOn5uuAjVg79grfjL5QsXW58QS
 iYSR+45llNFX4p64sZ8AnG7f7MDknbfTWy6GtwCiMVR8SMdzlcNGZoATIDEYIYlRDHNZ
 Vwqbw5Ph/K902D5V73+Owau9isk7929b84oa0j2W0lcNbM/Ba1fYd1xhkCAbkS0y2jW+
 qUpjm+xjxbToHKWzrG2Iq4S3DNXQKzfJBL4LgQOvMmvX18dLB5KL70hVROAdiOZdTske
 GndHyJa+6gL4cakBG4uoGxuOs8dlZjfcjuBgA3Q/TI14d8KM1DTOp2F8dkzdVcyD674d
 G04g==
X-Gm-Message-State: AOJu0Yxv1mJrSzvDJph6/MFT08F9HPEjjCHtdbLMb4OqtXIpEr9NLCRZ
 TifdiZpPxWtngxgnakeFlPlnDnjagMmV51aDvuG1UsYySv/zbdXLyQxQ5pIIC2KOKdVjklfmjwD
 1
X-Gm-Gg: ASbGncs38460OADIW9CPWa1E9KIWHWz5CweZgZyTVvi5orsACM97oNZqIFanzB62wm+
 iEXyW9c3unzXM9F0n2mwd1vqTqwIdV2leEEyW5wNyNqHn4PcSFmj9okGUBM/2Yh71ypdQ303EQC
 U0uYCLyFcNNC4vpU77OS5W9sszIWQzedK+HUUgDKHGBGJO//QrRbhWNe2YgMMABFdYq9sJZSKDJ
 94s5KeTvWCo90EceTvCzHza7jiCLJMGJfHLjhdwYGHULOTGYXWctEZhK34/8Cr0aQf5SiGKnYan
 NH/veqdll5Q31S9F6FVCoymGe6KY+tAHMsIcNNw5ZdPh6wn81+kyMRXtmvcAlhNOx8HwnLqImzK
 5aLr6LV8=
X-Google-Smtp-Source: AGHT+IE710ldhng7uhjxclyRrKJ502RlEAgUYU0SVPSfRm78culs1Z84UJbRx7GWmcwXhlnGFHEpUQ==
X-Received: by 2002:a5d:47a1:0:b0:38d:e481:c680 with SMTP id
 ffacd0b85a97d-38f6e95fe53mr1204051f8f.18.1740099975867; 
 Thu, 20 Feb 2025 17:06:15 -0800 (PST)
Received: from localhost
 (2001-b011-300c-18bf-7e57-58ff-fec7-948b.dynamic-ip6.hinet.net.
 [2001:b011:300c:18bf:7e57:58ff:fec7:948b])
 by smtp.gmail.com with UTF8SMTPSA id
 d9443c01a7336-220d558fe3asm126167615ad.234.2025.02.20.17.06.14
 for <grub-devel@gnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 20 Feb 2025 17:06:15 -0800 (PST)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH] fs/ext2: Rework out-of-bounds read for inline and external
 extents
Date: Fri, 21 Feb 2025 09:06:12 +0800
Message-ID: <20250221010613.1179224-1-mchang@suse.com>
X-Mailer: git-send-email 2.48.1
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::434;
 envelope-from=mchang@suse.com; helo=mail-wr1-x434.google.com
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
From: Michael Chang via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Michael Chang <mchang@suse.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

UHJldmlvdXNseSwgdGhlIG51bWJlciBvZiBleHRlbnQgZW50cmllcyB3YXMgbm90IHByb3Blcmx5
IGNhcHBlZCBiYXNlZApvbiB0aGUgYWN0dWFsIGF2YWlsYWJsZSBzcGFjZS4gVGhpcyBjb3VsZCBs
ZWFkIHRvIGluc3VmZmljaWVudCByZWFkcyBmb3IKZXh0ZXJuYWwgZXh0ZW50cywgc2luY2UgdGhl
IGNvbXB1dGF0aW9uIHdhcyBiYXNlZCBzb2xlbHkgb24gdGhlIGlubGluZQpleHRlbnQgbGF5b3V0
LgoKSW4gdGhpcyBwYXRjaCwgd2hlbiBwcm9jZXNzaW5nIHRoZSBleHRlbnQgaGVhZGVyLCB3ZSBk
ZXRlcm1pbmUgd2hldGhlcgp0aGUgaGVhZGVyIGlzIHN0b3JlZCBpbmxpbmUgKGkuZS4sIGF0IGlu
b2RlLT5ibG9ja3MuZGlyX2Jsb2Nrcykgb3IgaW4gYW4KZXh0ZXJuYWwgZXh0ZW50IGJsb2NrLiBX
ZSB0aGVuIGNsYW1wIHRoZSBudW1iZXIgb2YgZW50cmllcyBhY2NvcmRpbmdseQoodXNpbmcgbWF4
X2lubGluZV9leHQgZm9yIGlubGluZSBleHRlbnRzIGFuZCBtYXhfZXh0ZXJuYWxfZXh0IGZvcgpl
eHRlcm5hbCBleHRlbnQgYmxvY2tzKS4KClRoaXMgY2hhbmdlIGVuc3VyZXMgdGhhdCBvbmx5IHRo
ZSB2YWxpZCBudW1iZXIgb2YgZXh0ZW50IGVudHJpZXMgaXMKcHJvY2Vzc2VkLCBwcmV2ZW50aW5n
IG91dC1vZi1ib3VuZCByZWFkcyBhbmQgcG90ZW50aWFsIGZpbGVzeXN0ZW0KY29ycnVwdGlvbi4K
CkZpeGVzOiA3ZTJmNzUwZjBhIChmcy9leHQyOiBGaXggb3V0LW9mLWJvdW5kcyByZWFkIGZvciBp
bmxpbmUgZXh0ZW50cykKClNpZ25lZC1vZmYtYnk6IE1pY2hhZWwgQ2hhbmcgPG1jaGFuZ0BzdXNl
LmNvbT4KLS0tCiBncnViLWNvcmUvZnMvZXh0Mi5jIHwgMTUgKysrKysrKysrKysrKystCiAxIGZp
bGUgY2hhbmdlZCwgMTQgaW5zZXJ0aW9ucygrKSwgMSBkZWxldGlvbigtKQoKZGlmZiAtLWdpdCBh
L2dydWItY29yZS9mcy9leHQyLmMgYi9ncnViLWNvcmUvZnMvZXh0Mi5jCmluZGV4IGMzMDU4Zjdl
NzEuLmE1NjUwYzM0Y2YgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9mcy9leHQyLmMKKysrIGIvZ3J1
Yi1jb3JlL2ZzL2V4dDIuYwpAQCAtNDk2LDcgKzQ5NiwxMCBAQCBncnViX2V4dDJfcmVhZF9ibG9j
ayAoZ3J1Yl9mc2hlbHBfbm9kZV90IG5vZGUsIGdydWJfZGlza19hZGRyX3QgZmlsZWJsb2NrKQog
ICAgICAgaW50IGk7CiAgICAgICBncnViX2Rpc2tfYWRkcl90IHJldDsKICAgICAgIGdydWJfdWlu
dDE2X3QgbmVudDsKKyAgICAgIC8qIG1heGltdW0gbnVtYmVyIG9mIGV4dGVudCBlbnRyaWVzIGlu
IHRoZSBpbm9kZSdzIGlubGluZSBleHRlbnQgYXJlYSAqLwogICAgICAgY29uc3QgZ3J1Yl91aW50
MTZfdCBtYXhfaW5saW5lX2V4dCA9IHNpemVvZiAoaW5vZGUtPmJsb2NrcykgLyBzaXplb2YgKCpl
eHQpIC0gMTsgLyogTWludXMgMSBleHRlbnQgaGVhZGVyLiAqLworICAgICAgLyogbWF4aW11bSBu
dW1iZXIgb2YgZXh0ZW50IGVudHJpZXMgaW4gdGhlIGV4dGVybmFsIGV4dGVudCBibG9jayAqLwor
ICAgICAgY29uc3QgZ3J1Yl91aW50MTZfdCBtYXhfZXh0ZXJuYWxfZXh0ID0gRVhUMl9CTE9DS19T
SVpFKGRhdGEpIC8gc2l6ZW9mICgqZXh0KSAtIDE7IC8qIE1pbnVzIDEgZXh0ZW50IGhlYWRlci4g
Ki8KIAogICAgICAgaWYgKGdydWJfZXh0NF9maW5kX2xlYWYgKGRhdGEsIChzdHJ1Y3QgZ3J1Yl9l
eHQ0X2V4dGVudF9oZWFkZXIgKikgaW5vZGUtPmJsb2Nrcy5kaXJfYmxvY2tzLAogCQkJICAgICAg
IGZpbGVibG9jaywgJmxlYWYpICE9IEdSVUJfRVJSX05PTkUpCkBAIC01MTMsOCArNTE2LDE4IEBA
IGdydWJfZXh0Ml9yZWFkX2Jsb2NrIChncnViX2ZzaGVscF9ub2RlX3Qgbm9kZSwgZ3J1Yl9kaXNr
X2FkZHJfdCBmaWxlYmxvY2spCiAKICAgICAgIG5lbnQgPSBncnViX2xlX3RvX2NwdTE2IChsZWFm
LT5lbnRyaWVzKTsKIAotICAgICAgaWYgKGxlYWYtPmRlcHRoID09IDApCisgICAgICAvKgorICAg
ICAgICogRGV0ZXJtaW5lIHRoZSBlZmZlY3RpdmUgbnVtYmVyIG9mIGV4dGVudCBlbnRyaWVzIChu
ZW50KSB0byBwcm9jZXNzOgorICAgICAgICogSWYgdGhlIGV4dGVudCBoZWFkZXIgKGxlYWYpIGlz
IHN0b3JlZCBpbmxpbmUgaW4gdGhlIGlub2Rl4oCZcyBibG9jaworICAgICAgICogYXJlYSAoaS5l
LiBhdCBpbm9kZS0+YmxvY2tzLmRpcl9ibG9ja3MpLCB0aGVuIG9ubHkgbWF4X2lubGluZV9leHQK
KyAgICAgICAqIGVudHJpZXMgY2FuIGZpdC4KKyAgICAgICAqIE90aGVyd2lzZSwgaWYgdGhlIGhl
YWRlciB3YXMgcmVhZCBmcm9tIGFuIGV4dGVybmFsIGV4dGVudCBibG9jaywgdXNlCisgICAgICAg
KiB0aGUgbGFyZ2VyIGxpbWl0LCBtYXhfZXh0ZXJuYWxfZXh0LCBiYXNlZCBvbiB0aGUgZnVsbCBi
bG9jayBzaXplLgorICAgICAgICovCisgICAgICBpZiAobGVhZiA9PSAoc3RydWN0IGdydWJfZXh0
NF9leHRlbnRfaGVhZGVyICopIGlub2RlLT5ibG9ja3MuZGlyX2Jsb2NrcykKIAluZW50ID0gZ3J1
Yl9taW4gKG5lbnQsIG1heF9pbmxpbmVfZXh0KTsKKyAgICAgIGVsc2UKKwluZW50ID0gZ3J1Yl9t
aW4gKG5lbnQsIG1heF9leHRlcm5hbF9leHQpOwogCiAgICAgICBmb3IgKGkgPSAwOyBpIDwgbmVu
dDsgaSsrKQogICAgICAgICB7Ci0tIAoyLjQ4LjEKCgpfX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVs
QGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZl
bAo=
