Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id EE1DAC369AB
	for <grub-devel@archiver.kernel.org>; Tue, 15 Apr 2025 10:39:16 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u4dgH-0000VL-OF; Tue, 15 Apr 2025 06:38:18 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1u4dfn-0008J7-DJ
 for grub-devel@gnu.org; Tue, 15 Apr 2025 06:37:47 -0400
Received: from mail-lj1-x232.google.com ([2a00:1450:4864:20::232])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1u4dfl-0002Zp-OP
 for grub-devel@gnu.org; Tue, 15 Apr 2025 06:37:47 -0400
Received: by mail-lj1-x232.google.com with SMTP id
 38308e7fff4ca-30bf3f3539dso56853561fa.1
 for <grub-devel@gnu.org>; Tue, 15 Apr 2025 03:37:45 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1744713463; x=1745318263; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=zN7MCjRXKIh2JDhN8+Oz4zr7qnOZVP0mpwlOmBFnBbA=;
 b=h703ISXwRpEE9D69jZHPJrK+wQr0u7UAup8vGo7D/8ZQb6tr5UNZOvnsfkbInalexf
 zacyVV1nn95Q/APr070Uzhv1D01GVxs2Txl7xxUtA2RCF0rezdZ4Er4Lux/q/KBgxKl1
 AZD8U+VXReuA+2nGo3oXQgQaA9VuVDFpcWOGm9CfwWO9vGZwdg6vzETat1p0056mydme
 HpOgDYoQvG4KdYIEkWR59HN3a6JtzmXGwUkCC6wna0jw+/aAmVCyRLig4n6giLtdWAyM
 NOURrOl4dnAy/NIxjDA9U7UR5S4yLO4SE1ZrzaTv2LjmhvfMuJJ5FLqzZZR1eAj+SZ2z
 B3eA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1744713463; x=1745318263;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=zN7MCjRXKIh2JDhN8+Oz4zr7qnOZVP0mpwlOmBFnBbA=;
 b=eDpFssX26fgtEM7Vaau2ozvysghJODasHq/qPpbcWt3m8+PSi5lpuHdThlA4O35gBk
 +FfHf1Pa/LvlZDthiQTNGuf6CcAfnc2oLDYqFK+YRVjqEnPYcmYClqlcLUG9xXJHVTx+
 tGt1uXjKjaLUMhWcNL2sROQ/B+RvdTqUk2bpdzLxAdfL14KjBU51O+kGE3PSEa0Qw6Le
 VRUrxvaDapouVfLkSd3v6DjtZC/LWXb9ioqNTu30/BEmO6m3GwzOn8vkXavfAleetWvk
 wPBL3YI2HDqSdTU0hzWK5kMnxL+2dH5gnnfRLderVrJsQILiG9QE///fNFdcZCLy8SWQ
 uPuw==
X-Gm-Message-State: AOJu0YyQFMboZ442vM3BlnGnXLBUuach1yiGfwdTiU8d0u1+n7x1subb
 9anjfW+OhkgJvBNPu0pIsUrTlXzGKRXXtoV9+zPwrdvZbcCk5wS2B5TFLlH/
X-Gm-Gg: ASbGncudQYSWEqQnOYMvrHTMrYQPLDFfzU4ZyhOIfDsVPvmZJsfKFI8bjWN0CHK/cUf
 INNoH/i3LlJI7FW/BXrDQ/kIFlYPT9df4YF0s8CcOINTnmIEpQ90NqbuhNgohQWzccSVa+AhyKY
 GHJUNve6J4z5Zrtlc8m22tWsyqminbgQzty1LpH3ZX0/rKm432OjATg0YYG47quyQtdMsnPsKeV
 DFREjxcHtCPy52T09O/MLvm+KvAtTWyHVJzomOOvgGXrXl3lysszLjYVyqHWx94LyBdmmNWaIIq
 h274wGAQ+bEe6DKtURXeeGD5tbW5Nys4XdPw6Onk8I4L1WmzQ6GPRStPgAsW8CcrcQ==
X-Google-Smtp-Source: AGHT+IEvkYykhMzrT52us5DVelygNmmGxTjEKGNtiCgw1eGXDDngYPjpLcUurFcMgKDD2VLCcvcJdw==
X-Received: by 2002:a2e:8788:0:b0:30b:f0fd:5136 with SMTP id
 38308e7fff4ca-31071d2a9c3mr8180441fa.18.1744713462697; 
 Tue, 15 Apr 2025 03:37:42 -0700 (PDT)
Received: from localhost (vds2213055.my-ihor.ru. [94.142.141.192])
 by smtp.gmail.com with ESMTPSA id
 38308e7fff4ca-30f465f84f1sm20074581fa.102.2025.04.15.03.37.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Apr 2025 03:37:41 -0700 (PDT)
From: Vladimir Serbinenko <phcoder@gmail.com>
To: grub-devel@gnu.org
Cc: Vladimir Serbinenko <phcoder@gmail.com>
Subject: [PATCH v11 13/14] import_gcry: Make compatible with python 3.4
Date: Tue, 15 Apr 2025 10:35:47 +0000
Message-ID: <20250415103710.116109-14-phcoder@gmail.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20250415103710.116109-1-phcoder@gmail.com>
References: <20250415103710.116109-1-phcoder@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::232;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x232.google.com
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

U2lnbmVkLW9mZi1ieTogVmxhZGltaXIgU2VyYmluZW5rbyA8cGhjb2RlckBnbWFpbC5jb20+Ci0t
LQogdXRpbC9pbXBvcnRfZ2NyeS5weSB8IDEwICsrKysrLS0tLS0KIDEgZmlsZSBjaGFuZ2VkLCA1
IGluc2VydGlvbnMoKyksIDUgZGVsZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEvdXRpbC9pbXBvcnRf
Z2NyeS5weSBiL3V0aWwvaW1wb3J0X2djcnkucHkKaW5kZXggYjZkZGRlOWNkLi4zOTZjZTBmNjgg
MTAwNjQ0Ci0tLSBhL3V0aWwvaW1wb3J0X2djcnkucHkKKysrIGIvdXRpbC9pbXBvcnRfZ2NyeS5w
eQpAQCAtMjQ5LDE1ICsyNDksMTUgQEAgZm9yIGNpcGhlcl9maWxlIGluIGNpcGhlcl9maWxlczoK
ICAgICAgICAgICAgICAgICBpZiBub3QgcmUuc2VhcmNoICgiICp9OyIsIGxpbmUpIGlzIE5vbmU6
CiAgICAgICAgICAgICAgICAgICAgIGVzY2FwZW5sID0gIiBcXCIgaWYgaXNtZGRlZmluZSBlbHNl
ICIiCiAgICAgICAgICAgICAgICAgICAgIGlmIG5vdCBpc2NvbW1hOgotICAgICAgICAgICAgICAg
ICAgICAgICAgZncud3JpdGUgKGYiICAgICx7ZXNjYXBlbmx9XG4iKQotICAgICAgICAgICAgICAg
ICAgICBmdy53cml0ZSAoZiIgICAgR1JVQl9VVElMX01PRE5BTUUoXCIlc1wiKXtlc2NhcGVubH1c
biIgJSBtb2RuYW1lKTsKKyAgICAgICAgICAgICAgICAgICAgICAgIGZ3LndyaXRlICgiICAgICwl
c1xuIiAlIGVzY2FwZW5sKQorICAgICAgICAgICAgICAgICAgICBmdy53cml0ZSAoIiAgICBHUlVC
X1VUSUxfTU9ETkFNRShcIiVzXCIpJXNcbiIgJSAobW9kbmFtZSwgZXNjYXBlbmwpKQogICAgICAg
ICAgICAgICAgICAgICBpZiBpc21kOgogICAgICAgICAgICAgICAgICAgICAgICAgaWYgbm90ICht
ZG5hbWUgaW4gbWRibG9ja3NpemVzKToKICAgICAgICAgICAgICAgICAgICAgICAgICAgICBwcmlu
dCAoIkVSUk9SOiBVbmtub3duIGRpZ2VzdCBibG9ja3NpemU6ICVzXG4iCiAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICUgbWRuYW1lKQogICAgICAgICAgICAgICAgICAgICAgICAg
ICAgIGV4aXQgKDEpCi0gICAgICAgICAgICAgICAgICAgICAgICBmdy53cml0ZSAoZiIgICAgLmJs
b2Nrc2l6ZSA9ICVze2VzY2FwZW5sfVxuIgotICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICUgbWRibG9ja3NpemVzIFttZG5hbWVdKQorICAgICAgICAgICAgICAgICAgICAgICAgZncu
d3JpdGUgKCIgICAgLmJsb2Nrc2l6ZSA9ICVzJXNcbiIKKyAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAlIChtZGJsb2Nrc2l6ZXMgW21kbmFtZV0sIGVzY2FwZW5sKSkKICAgICAgICAg
ICAgICAgICAgICAgaXNtZCA9IEZhbHNlCiAgICAgICAgICAgICAgICAgICAgIGlzbWRkZWZpbmUg
PSBGYWxzZQogICAgICAgICAgICAgICAgICAgICBtZGFyZyA9IDAKQEAgLTM2MSw3ICszNjEsNyBA
QCBmb3IgY2lwaGVyX2ZpbGUgaW4gY2lwaGVyX2ZpbGVzOgogICAgICAgICAgICAgaWYgaXNjIGFu
ZCBub3QgbSBpcyBOb25lOgogICAgICAgICAgICAgICAgIGJzID0gbS5ncm91cHMoKVswXQogICAg
ICAgICAgICAgICAgIGJpdHMgPSBtLmdyb3VwcygpWzJdCi0gICAgICAgICAgICAgICAgbWRuYW1l
ID0gZiJfZ2NyeV9kaWdlc3Rfc3BlY19ibGFrZTJ7YnN9X3tiaXRzfSIKKyAgICAgICAgICAgICAg
ICBtZG5hbWUgPSAiX2djcnlfZGlnZXN0X3NwZWNfYmxha2UyJXNfJXMiICUgKGJzLCBiaXRzKQog
ICAgICAgICAgICAgICAgIG1kbmFtZXMuYXBwZW5kIChtZG5hbWUpCiAKICAgICAgICAgICAgIG0g
PSByZS5tYXRjaCAoIihjb25zdCApP2djcnlfbWRfc3BlY190IiwgbGluZSkKLS0gCjIuNDkuMAoK
Cl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2
ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcv
bWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
