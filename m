Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 6A87ECF3973
	for <grub-devel@archiver.kernel.org>; Thu, 19 Sep 2024 21:59:02 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1srPAm-0001NR-O9; Thu, 19 Sep 2024 17:58:48 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1srPAk-0001NG-IO
 for grub-devel@gnu.org; Thu, 19 Sep 2024 17:58:46 -0400
Received: from mail-qv1-xf29.google.com ([2607:f8b0:4864:20::f29])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1srPAi-0005kZ-Ss
 for grub-devel@gnu.org; Thu, 19 Sep 2024 17:58:46 -0400
Received: by mail-qv1-xf29.google.com with SMTP id
 6a1803df08f44-6c3552ce7faso11169766d6.1
 for <grub-devel@gnu.org>; Thu, 19 Sep 2024 14:58:44 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1726783124;
 x=1727387924; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to;
 bh=onUTve2I2lRTQ5xe2R5MQp73y540VNInTJ6NBEhaVjU=;
 b=OCSNnHTYUs/JLtQoiR2R18wmwg4TPxbki9x8WAuUTRtCAwmjxjj2Kfa6AK7UbcDJmb
 a7NIinKCyuycVIFHAx00nD5SgX9uXlXI8o1g6A808oBOARFusnlzHBMgnQ1v25YWQNhT
 k7FshwXGk1mKCxN6ymTyfNmW9efKMKiiAaL3cmYQZaowuNYSSAAruXy8SUREsTUxrR0e
 Iivq4R4LA/JKKM2Il3diwWzbQsSwWWPpbHrUlHUbjmrIGSi30RIo8UQ2XulY95E7UvIX
 CEKcKhTwZ8CFQU2OnfQRdheeKkAMs43msf3HDPWrY7KUuL/oLdJTPKwTPd9YymRVn403
 J6BA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1726783124; x=1727387924;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=onUTve2I2lRTQ5xe2R5MQp73y540VNInTJ6NBEhaVjU=;
 b=sC2EXOwCWN/5TdeKUo/ZkzsFxzA6Nq8uEhRARw7Viyvtn6Cvpv+El9ydlBxhscKb0/
 dgWPY7AWawlqqwCQeE78eX2rtyrsA0SvLaxg4eozozl1JoRvz2v3TXHNecK9kkVlaINF
 xxLT7/8+TDKKHmhAbvQAYAuNGH2JaYTsRWzgkKZLM1ZPc21bVp6Ev2Iu3e1c4rSLBk9E
 1FKbBftmHvz0/2y/yKaxWgF/KTi+JBPTyP+DZI0cwKiH1sUM6J4jfk6a3DXrEiDBlMsf
 v6TLOriL+WLh6l87c7x+sZY6Jqa4ya4I70EC1rFqFvzAJuImY1EvxSsDU5qk86Xrpg61
 uC0Q==
X-Gm-Message-State: AOJu0YxuSba55G8GqRrJEfh05zcA/NDpb96UrAAKfJO5/Gwc0DAmFZP7
 JTWVMcfApyfre3ZQbjnh0dplCKBlhYKiICWbWzsi1tv2xcf/xzPGXqNaDUTfkv/4DAjF0vwYpy0
 =
X-Google-Smtp-Source: AGHT+IHrr1zCe1gqj97FMeLr2L5/pz+OYccwREOha6Kv1rU84WJufnr6iHhIPJrUC7WGt9Hs9Aa0Aw==
X-Received: by 2002:a05:6214:1cce:b0:6c3:575a:a975 with SMTP id
 6a1803df08f44-6c679975661mr80200276d6.2.1726783123672; 
 Thu, 19 Sep 2024 14:58:43 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-6c75e44c0d4sm11250136d6.26.2024.09.19.14.58.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 19 Sep 2024 14:58:42 -0700 (PDT)
Date: Thu, 19 Sep 2024 16:58:35 -0500
From: Glenn Washburn <development@efficientek.com>
To: Vladimir Serbinenko <phcoder@gmail.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH 6/9] cmd_set_date: Ignore garbage line at shutdown
Message-ID: <20240919165835.6bc1316a@crass-HP-ZBook-15-G2>
In-Reply-To: <20240911093735.1701-6-phcoder@gmail.com>
References: <20240911093735.1701-1-phcoder@gmail.com>
 <20240911093735.1701-6-phcoder@gmail.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.41; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::f29;
 envelope-from=development@efficientek.com; helo=mail-qv1-xf29.google.com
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

T24gV2VkLCAxMSBTZXAgMjAyNCAxMjozNzozMiArMDMwMApWbGFkaW1pciBTZXJiaW5lbmtvIDxw
aGNvZGVyQGdtYWlsLmNvbT4gd3JvdGU6Cgo+IEZlZG9yYSBhcm0tZWZpIGFuZCByaXNjdjY0LWVm
aSBhcmUgdmVyYm9zZSBhbmQgYWRkIGEgZ2FyYmFnZSBsaW5lCj4gd2hlbiBzaHV0dGluZyBkb3du
LiBJZ25vcmUgaXQKClNob3VsZG4ndCB0aGUgdHJpbV90YWlsIG1vZGlmaWNhdGlvbnMgaW4gcGF0
Y2ggMSBhbmQgNSBvYnZpYXRlIHRoZSBuZWVkCmZvciB0aGlzPyBBbmQgd2h5IGlzIHRoZSB0ZXh0
IGJlaW5nIHRlc3RlZCBjaGFuZ2VkPyBJIHByZXN1bWUgYmVjYXVzZQpvZiB0aW1lIGRpc2NyZXBl
bmNpZXMsIGJ1dCBpZiBzbyBjYW4ndCB3ZSBqdXN0IGNoZWNrIGEgbGVzcyBwcmVjaXNlCmRhdGU/
CgpHbGVubgoKPiAKPiBTaWduZWQtb2ZmLWJ5OiBWbGFkaW1pciBTZXJiaW5lbmtvIDxwaGNvZGVy
QGdtYWlsLmNvbT4KPiAtLS0KPiAgdGVzdHMvZ3J1Yl9jbWRfc2V0X2RhdGUuaW4gfCA0ICsrLS0K
PiAgMSBmaWxlIGNoYW5nZWQsIDIgaW5zZXJ0aW9ucygrKSwgMiBkZWxldGlvbnMoLSkKPiAKPiBk
aWZmIC0tZ2l0IGEvdGVzdHMvZ3J1Yl9jbWRfc2V0X2RhdGUuaW4gYi90ZXN0cy9ncnViX2NtZF9z
ZXRfZGF0ZS5pbgo+IGluZGV4IDE3NjczY2Q4YS4uMTUzNjA5Mzk5IDEwMDY0NAo+IC0tLSBhL3Rl
c3RzL2dydWJfY21kX3NldF9kYXRlLmluCj4gKysrIGIvdGVzdHMvZ3J1Yl9jbWRfc2V0X2RhdGUu
aW4KPiBAQCAtMjEsNyArMjEsNyBAQCBvdXQ9JChjYXQgPDxFT0YgfCBAYnVpbGRkaXJAL2dydWIt
c2hlbGwKPiAgaW5zbW9kIGRhdGVob29rCj4gIGRhdGUKPiAgaWYgWyBcJFlFQVIgPSAyMDA0IC1h
IFwkTU9OVEggPSA0IC1hIFwkREFZID0gNCAtYSBcJEhPVVIgPSAyMCAtYSBcJE1JTlVURSA9IDQ3
IF07IHRoZW4KPiAtICBoZWxsbwo+ICsgIGVjaG8gQmFjayB0byAyMDA0Cj4gICAgaGFsdAo+ICBm
aQo+ICBkYXRlIDIwMDQtMDQtMDQgMjA6NDc6MDAKPiBAQCAtMjksNyArMjksNyBAQCByZWJvb3QK
PiAgRU9GCj4gICkKPiAgCj4gLWlmIFsgIiQoZWNobyAiJG91dCIgfCB0YWlsIC1uIDEpIiAhPSAi
SGVsbG8gV29ybGQiIF07IHRoZW4KPiAraWYgWyAiJChlY2hvICIkb3V0IiB8IHRhaWwgLW4gM3xn
cmVwICJCYWNrIHRvIDIwMDQiKSIgIT0gIkJhY2sgdG8gMjAwNCIgXTsgdGhlbgo+ICAgIGVjaG8g
IlRlc3QgZmFpbGVkOiAkb3V0Igo+ICAgIGV4aXQgMQo+ICBmaQoKX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1
Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dy
dWItZGV2ZWwK
