Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 5FC98E7717F
	for <grub-devel@archiver.kernel.org>; Mon, 16 Dec 2024 08:04:49 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tN651-0002cu-C8; Mon, 16 Dec 2024 03:03:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1tN64y-0002bs-1K
 for grub-devel@gnu.org; Mon, 16 Dec 2024 03:03:48 -0500
Received: from mail-wm1-x32e.google.com ([2a00:1450:4864:20::32e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1tN64w-00008V-Fq
 for grub-devel@gnu.org; Mon, 16 Dec 2024 03:03:47 -0500
Received: by mail-wm1-x32e.google.com with SMTP id
 5b1f17b1804b1-436281c8a38so23572525e9.3
 for <grub-devel@gnu.org>; Mon, 16 Dec 2024 00:03:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1734336225; x=1734941025; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
 :reply-to; bh=x0pb/oOLl+GPC3y+losUihXjJMlTNcq1/MlD0U9rOGk=;
 b=fiZ0CzU9XigguXIOFF7na99xTgrSntoz+6QswAiKf696UvVw6FXV7q/Gf0fWaCSdeQ
 XXb6qd5tdVIOUxrEogy7etoEkZYQjinS42tp9YW4BqkuUVklYVMv6vmu/TeS2b58j06H
 XL49SjtNq6B9xANtFCvKJTW1gpliMy279yspOtGcXo6iw/M5cdtwmdKfxLl2iMZaMcsU
 Vttuzto1F50D4FGfCg1Kvrv2nEFSU1f1Q36+A7eII2/086lduV33hRyjLfb5uFU0030T
 CTs9W3lw8jtGZzN/64EiRdgXVLndiGS5FUZqltH6he8mt2zvcer46iq08xXuM4wlv3sC
 PleA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1734336225; x=1734941025;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=x0pb/oOLl+GPC3y+losUihXjJMlTNcq1/MlD0U9rOGk=;
 b=LC2LL6Y4TQUQazI27Zbid55EdO8/3KvVfX97yvJm3vUJ45iiVOCZtmu7yHu3WI8V+y
 rZJkexcEAo9VJM7mp3QlEDHtdYgFk9iphsl2TIrYmuGzr90oHy+BTQvtK2fysX0wSOC2
 4E/vquSD8WR/rumqa7GiA59kAuprHCk64Um3QSteA80qjI2GivT9wVEA706JrWAzL2UY
 cci87HY8h0efcsqP9yUdTOr9HXiwTby9af9CRpzRwWw/ygQb3kWLA4swXzBbX4ijQjRa
 r8uvuPfeRkTlibga2JPXofeewEPWjyvxjfeMC6IybR6afeKu/E2iEKyrIh1qJBidNWf9
 GsXw==
X-Gm-Message-State: AOJu0YwUNi3FOJ6dVo6oN/Pz/JmlirQWXw/LvMYt4YWjox+IWkoij9ef
 zkjRTvFURbWfHIcGJjQ5Nneprk5/rjZvbxhIpKN4Lp01gZN/eM/f3L+9aDe9AxTfuwi56M/cISJ
 zBJM=
X-Gm-Gg: ASbGnctL8l8hFSTCAMVU2GyISbCpuwWmJYmmOjHVRzLFC1GQhTO0otOhboWE2qBb5qF
 trvrznRWHd0qOi8xbL/Prs6ttEQ42fkBSqS2AmLstv6ZZqKWRfi/J14fUzgD4pcsJT8Fwri7OAc
 kah2DLtEw2e6KLaAk4jem9WWlJs8/lqCuM1rsjTDTJi6lGV7xWMpulj0CtqfTUljSODd+SZUAQ4
 SMQ+fLvQnqtRBVZuBqemwgcjp1Geb/EU5Z7ElSy6kjeV99l9rVpbtdzj6zF2JYhbSUEKvLxnceW
 qoPoO0lnrDd+aCe8ABeVeft5/MDPuItafQN0Fx1mpAsIloOC
X-Google-Smtp-Source: AGHT+IGPp1DAY+aXis3o4Kvdki6IUWU9Fb1IHXcY711t77fW/3OcSTHF4SA/ob0S0u9aWr8ZqWymGA==
X-Received: by 2002:a5d:64cb:0:b0:385:fb34:d585 with SMTP id
 ffacd0b85a97d-38880adb134mr7239180f8f.34.1734336224726; 
 Mon, 16 Dec 2024 00:03:44 -0800 (PST)
Received: from localhost
 (2001-b011-300c-1872-7e57-58ff-fec7-948b.dynamic-ip6.hinet.net.
 [2001:b011:300c:1872:7e57:58ff:fec7:948b])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-2f142fc2fcdsm7423967a91.43.2024.12.16.00.03.43
 for <grub-devel@gnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 16 Dec 2024 00:03:44 -0800 (PST)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH 01/10] net/http: Check result of grub_netbuff_put() in
 http_receive()
Date: Mon, 16 Dec 2024 16:03:30 +0800
Message-ID: <20241216080339.444308-2-mchang@suse.com>
X-Mailer: git-send-email 2.47.1
In-Reply-To: <20241216080339.444308-1-mchang@suse.com>
References: <20241216080339.444308-1-mchang@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::32e;
 envelope-from=mchang@suse.com; helo=mail-wm1-x32e.google.com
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

RnJvbTogUm9iYmllIEhhcndvb2QgPHJoYXJ3b29kQHJlZGhhdC5jb20+CgpDby1hdXRob3JlZC1i
eTogUGV0ZXIgSm9uZXMgPHBqb25lc0ByZWRoYXQuY29tPgpTaWduZWQtb2ZmLWJ5OiBQZXRlciBK
b25lcyA8cGpvbmVzQHJlZGhhdC5jb20+ClNpZ25lZC1vZmYtYnk6IFJvYmJpZSBIYXJ3b29kIDxy
aGFyd29vZEByZWRoYXQuY29tPgpTaWduZWQtb2ZmLWJ5OiBNaWNoYWVsIENoYW5nIDxtY2hhbmdA
c3VzZS5jb20+Ci0tLQogZ3J1Yi1jb3JlL25ldC9odHRwLmMgfCA0ICsrKy0KIDEgZmlsZSBjaGFu
Z2VkLCAzIGluc2VydGlvbnMoKyksIDEgZGVsZXRpb24oLSkKCmRpZmYgLS1naXQgYS9ncnViLWNv
cmUvbmV0L2h0dHAuYyBiL2dydWItY29yZS9uZXQvaHR0cC5jCmluZGV4IGYzODliZjAzZC4uNjli
NjI5Njk1IDEwMDY0NAotLS0gYS9ncnViLWNvcmUvbmV0L2h0dHAuYworKysgYi9ncnViLWNvcmUv
bmV0L2h0dHAuYwpAQCAtMjkxLDcgKzI5MSw5IEBAIGh0dHBfcmVjZWl2ZSAoZ3J1Yl9uZXRfdGNw
X3NvY2tldF90IHNvY2sgX19hdHRyaWJ1dGVfXyAoKHVudXNlZCkpLAogCSAgbmIyID0gZ3J1Yl9u
ZXRidWZmX2FsbG9jIChkYXRhLT5jaHVua19yZW0pOwogCSAgaWYgKCFuYjIpCiAJICAgIHJldHVy
biBncnViX2Vycm5vOwotCSAgZ3J1Yl9uZXRidWZmX3B1dCAobmIyLCBkYXRhLT5jaHVua19yZW0p
OworCSAgZXJyID0gZ3J1Yl9uZXRidWZmX3B1dCAobmIyLCBkYXRhLT5jaHVua19yZW0pOworCSAg
aWYgKGVycikKKwkgICAgcmV0dXJuIGdydWJfZXJybm87CiAJICBncnViX21lbWNweSAobmIyLT5k
YXRhLCBuYi0+ZGF0YSwgZGF0YS0+Y2h1bmtfcmVtKTsKIAkgIGlmIChmaWxlLT5kZXZpY2UtPm5l
dC0+cGFja3MuY291bnQgPj0gMjApCiAJICAgIHsKLS0gCjIuNDcuMQoKCl9fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0
CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5m
by9ncnViLWRldmVsCg==
