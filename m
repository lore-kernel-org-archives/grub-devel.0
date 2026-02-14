Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 50BB1EF99EA
	for <grub-devel@archiver.kernel.org>; Sat, 14 Feb 2026 00:19:34 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vr3N3-0000I5-Pp; Fri, 13 Feb 2026 19:18:49 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nvinson234@gmail.com>)
 id 1vr3N1-0000HF-Em
 for grub-devel@gnu.org; Fri, 13 Feb 2026 19:18:47 -0500
Received: from mail-qk1-x732.google.com ([2607:f8b0:4864:20::732])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <nvinson234@gmail.com>)
 id 1vr3Mz-000153-U9
 for grub-devel@gnu.org; Fri, 13 Feb 2026 19:18:47 -0500
Received: by mail-qk1-x732.google.com with SMTP id
 af79cd13be357-8c6a7638f42so207117185a.2
 for <grub-devel@gnu.org>; Fri, 13 Feb 2026 16:18:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1771028325; x=1771633125; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=XLlRl4P/C/MU99pm0EZKPxn4UzZZ2DPBonaAQOfQOhE=;
 b=Eo3n1k5LQxzT+cJo3e8MRrXdEWBdkhzOAipGGFO8WJMBZ/hoKNAC0FapXu/cvLwuC1
 IREs0iRFzlsI3T1vuPLGhMx255uvOCfjs64uLOCQ69bkbfAUm9aewpOr1iHEYqGaogce
 mCgYGRJIpxII7OY2q6DrVuh8HKPqZPEchBGvwPJ3EUDt/9b8kkTdWDNqWVfmEQk0YJ0v
 ehM3EwCs0+lE8UFvXuzolE9AURAU+2cjslCbZ6KVw4mfoWu7tnr6KaPdr9zJrSLEgXFO
 vbX56LGMXoZh9Z595rZOa88CSxJ8kOeNV9BvAuBb+5wINitbVkZVkSRFY9GriPyoGEDJ
 alxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1771028325; x=1771633125;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to;
 bh=XLlRl4P/C/MU99pm0EZKPxn4UzZZ2DPBonaAQOfQOhE=;
 b=a6n8VJ/Ou+CTe3ma2ZpUXb/rLxLWXeiKeduo8/S5ngXcuC5NcYRfh4drd9gYIx6b2x
 4aB9hR6bXo7kDOWq81UviqnLcYc3Bactq6Lh5zACv0OpzIk5RwopYYaU98ORROkL9Q5/
 +WfomJSbbP0w/DDo+eJ9gzc3s8PFbSYLjy3RNg4FIXXymFcW/d8HUWmvWxsvcsNIG+1V
 pM2ttgSweHu4it4SqeFPNf1v/vhPlRl6omechan9Hmu/WLHC5X7F797wUyuJ9Esu2TLx
 dys6K4xYvH/RMLxUq98LhybKkTzvYnPuAfteEr4kffpqYRjxO9yHP4oidNnae2WrVxGy
 6luQ==
X-Gm-Message-State: AOJu0YxAnX8irYq3OvHDRFAKE00mNmhJAFKv/THVtzKzvn6kDx0OCjYq
 qND5ks/p4Tbs+8ln1PZP16fgOwhHdidOeVgyJZu0n2dYIel88z/uFBj2A60cFQ==
X-Gm-Gg: AZuq6aIDW0zExstKt2B3AkkcAYOVg4Fo83MtOFq7xolxCZ+zpq7qJgZ6hr16iqL2BzB
 TKRec500k4jlzNWsKCrxS6OrRys6gZNVEuyWgDinl+xR4/7jcjNlt29W2etUEFfoqyhns2781ZH
 VUNhCJyH+He5WHYrNL9KKV4YT4NO8Nwx01MqPyD/q62CVw96lZ3ioStHvQooAgzngpfsZuLfV6G
 N3T4+0R8AkntagDIQtHA50Mm5pLMjhQx8fcxR5gsBue8OjUKLQU+OXAmdP8qALbUc+svN27aK4B
 koUPBRRg0TWj1ZPpErrBvuipUDs7hVzqMesKlUwB78wMfj3cpWhppDjCiHCkLYvoxPgXwOjG9T0
 Lzj/J7WCB83qTehl8kYWoD2szgzg+SLSvJWvFUAQxzUo1eYv41S/R7otKbb6Tg0dJ10we6FJHKQ
 FvRDs9N68jyt7bFkl+X0Jfh/uCKyPQkb8ozQM=
X-Received: by 2002:a05:620a:4481:b0:8cb:4059:a90d with SMTP id
 af79cd13be357-8cb4bfd5be6mr183119885a.38.1771028324674; 
 Fri, 13 Feb 2026 16:18:44 -0800 (PST)
Received: from localhost.localdomain ([2602:47:d950:ab00:9e6b:ff:fe52:2d0a])
 by smtp.googlemail.com with ESMTPSA id
 af79cd13be357-8cb3d7650c3sm402545285a.43.2026.02.13.16.18.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 13 Feb 2026 16:18:43 -0800 (PST)
From: Nicholas Vinson <nvinson234@gmail.com>
To: grub-devel@gnu.org,
	dkiper@net-space.pl
Cc: Nicholas Vinson <nvinson234@gmail.com>
Subject: [PATCH 1/3] grub-core/osdep/linux/ofpath.c: Update strstr() calls
Date: Fri, 13 Feb 2026 19:18:35 -0500
Message-ID: <490edb8c04047df325b2667087f67bcb10592b1d.1771026876.git.nvinson234@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1771026876.git.nvinson234@gmail.com>
References: <cover.1771026876.git.nvinson234@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::732;
 envelope-from=nvinson234@gmail.com; helo=mail-qk1-x732.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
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

V2l0aCBDMjMsIHN0cnN0cigpIHJldHVybnMgYSAnY29uc3QgY2hhciAqJyBpZiBpdHMgZmlyc3Qg
YWdydW1lbnQgaXMKJ2NvbnN0IGNoYXIgKicsIGFuZCB0aGVzZSBjaGFuZ2VzIGFyZSBpbXBsZW1l
bnRlZCBpbiBnbGliYy0yLjQzLgoKQXMgYSByZXN1bHQsIHRoZSBmaXJzdCBzdHJzdHIoKSBjYWxs
IGluIGNoZWNrX3NhcygpIG5vdyByZXR1cm5zIGEgJ2NvbnN0CmNoYXIgKicgaW5zdGVhZCBvZiAn
Y2hhciAqJyBiZWNhdXNlIHN5c2ZzX3BhdGggaXMgYSAnY29uc3QgY2hhciAqJy4gVGhpcwp0cmln
Z2VycyBhICJkaXNjYXJkcyBxdWFsaWZpZXJzIiB3YXJuaW5nLCB0aGF0IGlzIGxhdGVyIHByb21v
dGVkIHRvIGFuCmVycm9yIGFuZCB1bHRpbWF0ZWx5IGNhdXNlcyB0aGUgYnVpbGQgdG8gZmFpbC4K
ClRvIGZpeCB0aGUgaXNzdWUsIHRoaXMgcGF0Y2ggY29udmVydHMgJ2VkJywgdGhlIHBvaW50ZXIg
dGhhdCBzdG9yZXMKc3Ryc3RyKCkncyByZXR1cm4gdmFsdWUsIHRvIGEgJ2NvbnN0IGNoYXIgKicu
IFJlbW92ZXMgdGhlIHhzdHJkdXAoKQpjYWxsIGFuZCBjbGVhbnMgdXAgdGhlIHJlc3Qgb2YgdGhl
IGZ1bmN0aW9uIGJ5IHVwZGF0aW5nIHRoZSAqcHJpbnRmKCkKY2FsbHMgYW5kIHVzaW5nIHBvaW50
ZXIgYXJ0aGltZXRpYyB0byBjb21wdXRlIGxlbmd0aHMgaW5zdGVhZCBvZgpzdHJsZW4oKS4KClNp
Z25lZC1vZmYtYnk6IE5pY2hvbGFzIFZpbnNvbiA8bnZpbnNvbjIzNEBnbWFpbC5jb20+Ci0tLQog
Z3J1Yi1jb3JlL29zZGVwL2xpbnV4L29mcGF0aC5jIHwgMjUgKysrKysrKysrKysrLS0tLS0tLS0t
LS0tLQogMSBmaWxlIGNoYW5nZWQsIDEyIGluc2VydGlvbnMoKyksIDEzIGRlbGV0aW9ucygtKQoK
ZGlmZiAtLWdpdCBhL2dydWItY29yZS9vc2RlcC9saW51eC9vZnBhdGguYyBiL2dydWItY29yZS9v
c2RlcC9saW51eC9vZnBhdGguYwppbmRleCAyNGE0ZDVjOGQuLjhkZDMxMTY1MSAxMDA2NDQKLS0t
IGEvZ3J1Yi1jb3JlL29zZGVwL2xpbnV4L29mcGF0aC5jCisrKyBiL2dydWItY29yZS9vc2RlcC9s
aW51eC9vZnBhdGguYwpAQCAtNDg4LDggKzQ4OCwxMSBAQCBjaGVja19oYmFfaWRlbnRpZmllcnMg
KGNvbnN0IGNoYXIgKnN5c2ZzX3BhdGgsIGludCAqdmVuZG9yLCBpbnQgKmRldmljZV9pZCkKIHN0
YXRpYyB2b2lkCiBjaGVja19zYXMgKGNvbnN0IGNoYXIgKnN5c2ZzX3BhdGgsIGludCAqdGd0LCB1
bnNpZ25lZCBsb25nIGludCAqc2FzX2FkZHJlc3MpCiB7Ci0gIGNoYXIgKmVkID0gc3Ryc3RyIChz
eXNmc19wYXRoLCAiZW5kX2RldmljZSIpOwotICBjaGFyICpwLCAqcSwgKnBhdGg7CisgIGNvbnN0
IGNoYXIgKmVkID0gc3Ryc3RyIChzeXNmc19wYXRoLCAiZW5kX2RldmljZSIpOworICBpbnQgcF9s
ZW47CisgIGludCBlZF9sZW47CisgIGNvbnN0IGNoYXIgKnE7CisgIGNoYXIgKnBhdGg7CiAgIGNo
YXIgcGh5WzIxXTsKICAgaW50IGZkOwogICBzaXplX3QgcGF0aF9zaXplOwpAQCAtNDk4LDIwICs1
MDEsMTYgQEAgY2hlY2tfc2FzIChjb25zdCBjaGFyICpzeXNmc19wYXRoLCBpbnQgKnRndCwgdW5z
aWduZWQgbG9uZyBpbnQgKnNhc19hZGRyZXNzKQogICAgIHJldHVybjsKIAogICAvKiBTQVMgZGV2
aWNlcyBhcmUgaWRlbnRpZmllZCB1c2luZyBkaXNrQCRQSFlfSUQgKi8KLSAgcCA9IHhzdHJkdXAg
KHN5c2ZzX3BhdGgpOwotICBlZCA9IHN0cnN0cihwLCAiZW5kX2RldmljZSIpOwotICBpZiAoIWVk
KQotICAgIHJldHVybjsKLQogICBxID0gZWQ7CiAgIHdoaWxlICgqcSAmJiAqcSAhPSAnLycpCiAg
ICAgcSsrOwotICAqcSA9ICdcMCc7CisgIHBfbGVuID0gKGludCkocSAtIHN5c2ZzX3BhdGgpOwor
ICBlZF9sZW4gPSAoaW50KShxIC0gZWQpOwogCi0gIHBhdGhfc2l6ZSA9IChzdHJsZW4gKHApICsg
c3RybGVuIChlZCkKLQkgICAgICAgKyBzaXplb2YgKCIlcy9zYXNfZGV2aWNlLyVzL3BoeV9pZGVu
dGlmaWVyIikpOworICBwYXRoX3NpemUgPSAocF9sZW4gKyBlZF9sZW4gKyBzaXplb2YgKCIvc2Fz
X2RldmljZS8vcGh5X2lkZW50aWZpZXIiKSk7CiAgIHBhdGggPSB4bWFsbG9jIChwYXRoX3NpemUp
OwotICBzbnByaW50ZiAocGF0aCwgcGF0aF9zaXplLCAiJXMvc2FzX2RldmljZS8lcy9waHlfaWRl
bnRpZmllciIsIHAsIGVkKTsKKyAgc25wcmludGYgKHBhdGgsIHBhdGhfc2l6ZSwgIiUuKnMvc2Fz
X2RldmljZS8lLipzL3BoeV9pZGVudGlmaWVyIiwgcF9sZW4sCisJICAgIHN5c2ZzX3BhdGgsIGVk
X2xlbiwgZWQpOwogICBmZCA9IG9wZW4gKHBhdGgsIE9fUkRPTkxZKTsKICAgaWYgKGZkIDwgMCkK
ICAgICBncnViX3V0aWxfZXJyb3IgKF8oImNhbm5vdCBvcGVuIGAlcyc6ICVzIiksIHBhdGgsIHN0
cmVycm9yIChlcnJubykpOwpAQCAtNTI0LDcgKzUyMyw4IEBAIGNoZWNrX3NhcyAoY29uc3QgY2hh
ciAqc3lzZnNfcGF0aCwgaW50ICp0Z3QsIHVuc2lnbmVkIGxvbmcgaW50ICpzYXNfYWRkcmVzcykK
IAogICBzc2NhbmYgKHBoeSwgIiVkIiwgdGd0KTsKIAotICBzbnByaW50ZiAocGF0aCwgcGF0aF9z
aXplLCAiJXMvc2FzX2RldmljZS8lcy9zYXNfYWRkcmVzcyIsIHAsIGVkKTsKKyAgc25wcmludGYg
KHBhdGgsIHBhdGhfc2l6ZSwgIiUuKnMvc2FzX2RldmljZS8lLipzL3Nhc19hZGRyZXNzIiwgcF9s
ZW4sCisJICAgIHN5c2ZzX3BhdGgsIGVkX2xlbiwgZWQpOwogICBmZCA9IG9wZW4gKHBhdGgsIE9f
UkRPTkxZKTsKICAgaWYgKGZkIDwgMCkKICAgICBncnViX3V0aWxfZXJyb3IgKF8oImNhbm5vdCBv
cGVuIGAlcyc6ICVzIiksIHBhdGgsIHN0cmVycm9yIChlcnJubykpOwpAQCAtNTM1LDcgKzUzNSw2
IEBAIGNoZWNrX3NhcyAoY29uc3QgY2hhciAqc3lzZnNfcGF0aCwgaW50ICp0Z3QsIHVuc2lnbmVk
IGxvbmcgaW50ICpzYXNfYWRkcmVzcykKICAgc3NjYW5mIChwaHksICIlbHgiLCBzYXNfYWRkcmVz
cyk7CiAKICAgZnJlZSAocGF0aCk7Ci0gIGZyZWUgKHApOwogICBjbG9zZSAoZmQpOwogfQogCi0t
IAoyLjUzLjAKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
XwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0
cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
