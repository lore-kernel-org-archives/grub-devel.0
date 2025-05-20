Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 54AC8C54756
	for <grub-devel@archiver.kernel.org>; Tue, 20 May 2025 02:04:34 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uHCKO-0006h1-Pk; Mon, 19 May 2025 22:03:36 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1uHCKN-0006gR-EY
 for grub-devel@gnu.org; Mon, 19 May 2025 22:03:35 -0400
Received: from mail-io1-xd2b.google.com ([2607:f8b0:4864:20::d2b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1uHCKL-00069E-Sg
 for grub-devel@gnu.org; Mon, 19 May 2025 22:03:35 -0400
Received: by mail-io1-xd2b.google.com with SMTP id
 ca18e2360f4ac-861b1f04b99so161510239f.0
 for <grub-devel@gnu.org>; Mon, 19 May 2025 19:03:33 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1747706612; x=1748311412; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=aL+us0Oe7/WB+LAVAUdI/O7JHsPBkDKM8fnFY2H6h8E=;
 b=RbhAqH/PeM9iN933Vwlr5n6iVD8cWd1q2gvHFf4koW9YP0F0ynLVNSimKbYmYwB6NM
 WYMpYWpqptc7RZEAWIEaSAviilgN3fYdhzEPKJminqQpjkjsXX5wdOUOt1GhVeQogfHD
 kWpHO7DMRtWKLureSuSlg8Uo8XSmIRkqLTgnYbmEIczBSpLfNdr0ndxOYhiLKpiRtX1E
 0pVOVFuqLxvSRp/YArm+zF4XZzPX2hclPFNASBFGjA9hVqEeNBGJq5MokXNX+fHierM1
 sXLMVuGY1PRmLKeYy++DrStHgoPBt5iRaSQxWCu0aQP4DA0YFMbfBCEbKSJzlBp7fnvB
 VfIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1747706612; x=1748311412;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=aL+us0Oe7/WB+LAVAUdI/O7JHsPBkDKM8fnFY2H6h8E=;
 b=JxNqb/5NJySo5g2f69t7ZbIPpbzV6D7aHDbFs1kOrxCZqQBejA7AuxILz+mtDbOMgp
 7HLII1NB+nKK4PFmSxnI5TSuUUj41b3l1l15pnG+zCL8uB7teR4YOFP2pDUbc04C++bb
 lpYg4mboACGi892jTxQ/74RFg/7HtAKy/RIXIiuMt0bo2xIfvxqwpVFGIUyWHJNNkbxC
 0WCBZlwUQl/zv+gng91woF2ixzedRza3mv2vL0SKjuZ4xu1kWV2Ybks65H1R/hzDQwqC
 4xaKtCzdwWGcEfq+oASxmtp7vrOMFWj+xwbyks5+7hoImMjJcGOXLpC+9fes4C9rxuD7
 TwVg==
X-Gm-Message-State: AOJu0Yx5Mg5ctKtOrFxizD3T9VAe++FJ8eYUHKnGPkJKORlOEya8wTjI
 Zk6upJfhtKtEOIWoeJm/ppimhbaM+FRX8E4kls4WjmVfEaQR0S8SF+YeKpswtpnB
X-Gm-Gg: ASbGncuO46dbnDPZIMFOVmRtUb2qzXlfOmHwoq/oSqaYp4Usd8asjniaxdwGJmaRNPi
 efK0d0w+ecULUV8lqJaC2lrYzGH1no3uWeUtfan7tUJTbEAOJdonweB5ukPQ95z5U+KfFaeN3R9
 0St6Tp1oTOT77TQ4TpMo9pmKJvCN7IFyETV9f4RwTC9y7f8c0Pw/knc+ZIVo83tJDlRLN91fdCy
 pxM111ILgLH5Wr1iapr8VZQT7jmEDYvXj7yt3PJajatjjoVJv5AwyCW7w157EiRCXmVQIoxPX7/
 nVMOyvAlInfOumaLHq9h+nY+MIV/pjFWwQ0rMMqzYnZRb7X8wm2NtAXClNd3jf0M8LkOqHVeMG6
 251plE+wWEBBWS8VzNkC6HRgzaHVcpf9xkn65D0gOwJYXI1qZ5o4=
X-Google-Smtp-Source: AGHT+IHtSi1OTqCkyztTGq7cCg+CaATABtdaeLEhHVHPNrcYM4MY0hRC8GgT2kJSHozb7VhqXQqjiQ==
X-Received: by 2002:a05:6e02:1745:b0:3d9:65b6:d4db with SMTP id
 e9e14a558f8ab-3db8430484cmr168772785ab.12.1747706612175; 
 Mon, 19 May 2025 19:03:32 -0700 (PDT)
Received: from localhost.localdomain
 (204-144-197-247.cgn.imoncommunications.net. [204.144.197.247])
 by smtp.gmail.com with ESMTPSA id
 e9e14a558f8ab-3db84449204sm22324065ab.69.2025.05.19.19.03.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 19 May 2025 19:03:31 -0700 (PDT)
From: Andrew Hamilton <adhamilt@gmail.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, phcoder@gmail.com, development@efficientek.com,
 Andrew Hamilton <adhamilt@gmail.com>
Subject: [PATCH v2 3/4] fs/fshelp: Avoid possible NULL pointer deference
Date: Mon, 19 May 2025 21:03:17 -0500
Message-Id: <20250520020318.24602-4-adhamilt@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20250520020318.24602-1-adhamilt@gmail.com>
References: <20250520020318.24602-1-adhamilt@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::d2b;
 envelope-from=adhamilt@gmail.com; helo=mail-io1-xd2b.google.com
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

QXZvaWQgYXR0ZW1wdGluZyB0byBkZWZlcmVyZW5jZSBhIE5VTEwgcG9pbnRlciB0byBjYWxsIHJl
YWRfc3ltbGluayB3aGVuCnRoZSBnaXZlbiBmaWxlc3lzdGVtIGRvZXMgbm90IHByb3ZpZGUgYSBy
ZWFkX3N5bWxpbmsgZnVuY3Rpb24uIFRoaXMgY291bGQKYmUgdHJpZ2dlcmVkIGlmIHRoZSBjYWxs
aW5nIGZpbGVzeXN0ZW0gaGFkIGEgZmlsZSBtYXJrZWQgYXMgYSBzeW1saW5rLgpUaGlzIGFwcGVh
cnMgcG9zc2libGUgZm9yIEhGUyBhbmQgd2FzIG9ic2VydmVkIGR1cmluZyBmdXp6aW5nIG9mIE5U
RlMuCgpTaWduZWQtb2ZmLWJ5OiBBbmRyZXcgSGFtaWx0b24gPGFkaGFtaWx0QGdtYWlsLmNvbT4K
UmV2aWV3ZWQtYnk6IFZsYWRpbWlyIFNlcmJpbmVua28gPHBoY29kZXJAZ21haWwuY29tPgotLS0K
IGdydWItY29yZS9mcy9mc2hlbHAuYyB8IDUgKysrKy0KIDEgZmlsZSBjaGFuZ2VkLCA0IGluc2Vy
dGlvbnMoKyksIDEgZGVsZXRpb24oLSkKCmRpZmYgLS1naXQgYS9ncnViLWNvcmUvZnMvZnNoZWxw
LmMgYi9ncnViLWNvcmUvZnMvZnNoZWxwLmMKaW5kZXggY2I0MTkzNGI0Li4xNTI3OGZiODAgMTAw
NjQ0Ci0tLSBhL2dydWItY29yZS9mcy9mc2hlbHAuYworKysgYi9ncnViLWNvcmUvZnMvZnNoZWxw
LmMKQEAgLTIyNiw3ICsyMjYsMTAgQEAgZmluZF9maWxlIChjaGFyICpjdXJycGF0aCwKIAkgICAg
cmV0dXJuIGdydWJfZXJyb3IgKEdSVUJfRVJSX1NZTUxJTktfTE9PUCwKIAkJCSAgICAgICBOXygi
dG9vIGRlZXAgbmVzdGluZyBvZiBzeW1saW5rcyIpKTsKIAotCSAgc3ltbGluayA9IHJlYWRfc3lt
bGluayAoY3R4LT5jdXJybm9kZS0+bm9kZSk7CisJICBpZiAocmVhZF9zeW1saW5rICE9IE5VTEwp
CisJICAgIHN5bWxpbmsgPSByZWFkX3N5bWxpbmsgKGN0eC0+Y3Vycm5vZGUtPm5vZGUpOworCSAg
ZWxzZQorCSAgICByZXR1cm4gZ3J1Yl9lcnJvciAoR1JVQl9FUlJfQkFEX0ZTLCAicmVhZF9zeW1s
aW5rIGlzIE5VTEwiKTsKIAogCSAgaWYgKCFzeW1saW5rKQogCSAgICByZXR1cm4gZ3J1Yl9lcnJu
bzsKLS0gCjIuMzkuNQoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczov
L2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
