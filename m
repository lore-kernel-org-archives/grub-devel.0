Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 88F95C54F30
	for <grub-devel@archiver.kernel.org>; Sat, 24 May 2025 20:26:04 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uIvQU-0007Iw-De; Sat, 24 May 2025 16:25:02 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1uIvQN-00076y-Ap
 for grub-devel@gnu.org; Sat, 24 May 2025 16:24:55 -0400
Received: from mail-lj1-x232.google.com ([2a00:1450:4864:20::232])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1uIvQL-0002Hz-5K
 for grub-devel@gnu.org; Sat, 24 May 2025 16:24:54 -0400
Received: by mail-lj1-x232.google.com with SMTP id
 38308e7fff4ca-32918fe5334so9352501fa.1
 for <grub-devel@gnu.org>; Sat, 24 May 2025 13:24:52 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1748118290; x=1748723090; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=Xq7ZYiJHeDA93eF2ZUIL+8/z5/2vO9wg0XGu+EhIuqU=;
 b=VRN0OYs5aebN/q3GLf08+gjbFeCQOdyD9gGIsF4ZJtHLSYm3Q8JLbgaNHMgJ516LYS
 WIO8p/AtJmfeLgvD/cx0flzVcGx0x63u/EvaeY3wRjxYnpy/VanUhsgPMVhx6PoJtcqE
 HCEv/wcA838CX71KjZZKw/i+3SaZWfVV+TuphN6gxv+88Uvh6m4qp9NNBYtPNG5qCEGz
 Pds2vC4EDYfv1woBUMsYnv9xXzw47DCkL3cXb7cLnPkHULD85ed8mnKV8eN3cOWOKsns
 zs+qsL7XV43VW7FYp6QPaVFKZA3x6swFf6r5Ka/9FH+v+0doYFeWY6I0uh+mISNM3bH6
 gnGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1748118290; x=1748723090;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=Xq7ZYiJHeDA93eF2ZUIL+8/z5/2vO9wg0XGu+EhIuqU=;
 b=ZwocHccsrVwkHfgviMHOm1HZX2hW0Lq0ejWpQZTtYiFomkjFGMWe4u2E5kgGxuFBug
 Y6qvX2zC24aHCHU/t+WLO7yL3fUjUL+4LhQR5XIvhpYBSehV2o5bk+0MRixDhFfsNzAy
 pdrBMMpyWnrtk8rbDUU/5cBSfRkIVwngHyXynj5wwjuDyz594JZuYiabyzRYZ1bpEN2W
 B9VYNCw/QG0aSkJva0BefkmgwR+AjSmSF3HXWyV2huHQFjJpO9F2b9+vkT35e8N+iWgK
 HPp8zYb0tlFThYcfEdEWo9Wxtg0jSgXC81gDgh7G+OfucSIo/MJj7PJ1uTODw6F1Hhwh
 CGiA==
X-Gm-Message-State: AOJu0Yy6+gJOnAwvo4b+h8qGWFtPZiBYvDdQG2ZezDGrAFK6Fx0NiIZ6
 xGdgJxv75/g2cB8ak+J1Z02xahv01z9Gn0R5zIkojqghZhjokCwOSOjVK/aJfQ==
X-Gm-Gg: ASbGncu8PDBWZ07jG3cZxu/sariMkMZDNqD81VZNntACuqI8Ac17cjpnOwrBkgk2eBa
 knoGPjPzDKve4adgi2Fi58DJocLxXlbfvVvE7A0VwBpGMLeT4l9GaucdpSSVWdhsi1WCOGBT0ta
 3ZwbIN66rR7zGVWMhMS4vUWZjoVCdMd/rncvYIJ/It5ucTHv1Js0Oal/EtW2nl4d6WpriS2CAdh
 QNvQ5w7bqods/gLH+yieIsUGl6Nio98zxjQE/5z9xg5KzMpQkBivHsv4uRtgT0HlU5CqABITntI
 po3PPstG0oVVbPp/xxtpgUfHbFsrGJ9yJWT0GkKfGH79APuXwXe96/Z9hPB3qx7qnA==
X-Google-Smtp-Source: AGHT+IGxgEm+rPFwXUfHnzcj4osMeuxMTaJnWJqZoxKdAwrS9SCd+yiM5P2WDGTKBTCoBSsoDbaSLQ==
X-Received: by 2002:a05:651c:2211:b0:30b:f283:5ef8 with SMTP id
 38308e7fff4ca-3295b9c7896mr7082821fa.18.1748118289914; 
 Sat, 24 May 2025 13:24:49 -0700 (PDT)
Received: from localhost (vds2213055.my-ihor.ru. [94.142.141.192])
 by smtp.gmail.com with ESMTPSA id
 38308e7fff4ca-328085cf9e9sm41875381fa.102.2025.05.24.13.24.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 24 May 2025 13:24:49 -0700 (PDT)
From: Vladimir Serbinenko <phcoder@gmail.com>
To: grub-devel@gnu.org
Cc: Vladimir Serbinenko <phcoder@gmail.com>
Subject: [PATCH v13 08/13] Remove now unneeded gcrypt compilation flag
Date: Sat, 24 May 2025 20:23:00 +0000
Message-ID: <20250524202424.840406-9-phcoder@gmail.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20250524202424.840406-1-phcoder@gmail.com>
References: <20250524202424.840406-1-phcoder@gmail.com>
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

SEFWRV9TVFJUT1VMIGlzIG5vdyBkZWZpbmVkIGluIHN0ZGxpYi5oLiBJbmNsdWRlIGl0IGluIGcx
MGxpYi5oIHJhdGhlciB0aGFuCmRlZmluaW5nIG9uIGNvbW1hbmQgbGluZQoKU2lnbmVkLW9mZi1i
eTogVmxhZGltaXIgU2VyYmluZW5rbyA8cGhjb2RlckBnbWFpbC5jb20+Ci0tLQogY29uZi9NYWtl
ZmlsZS5jb21tb24gfCAyICstCiB1dGlsL2ltcG9ydF9nY3J5LnB5ICB8IDEgKwogMiBmaWxlcyBj
aGFuZ2VkLCAyIGluc2VydGlvbnMoKyksIDEgZGVsZXRpb24oLSkKCmRpZmYgLS1naXQgYS9jb25m
L01ha2VmaWxlLmNvbW1vbiBiL2NvbmYvTWFrZWZpbGUuY29tbW9uCmluZGV4IDVjYWRhNDU2OC4u
MGRmNGQ2ZTdhIDEwMDY0NAotLS0gYS9jb25mL01ha2VmaWxlLmNvbW1vbgorKysgYi9jb25mL01h
a2VmaWxlLmNvbW1vbgpAQCAtODIsNyArODIsNyBAQCBDRkxBR1NfUE9TSVggPSAtZm5vLWJ1aWx0
aW4KIENQUEZMQUdTX1BPU0lYID0gLUkkKHRvcF9zcmNkaXIpL2dydWItY29yZS9saWIvcG9zaXhf
d3JhcAogCiBDRkxBR1NfR0NSWSA9IC1Xbm8tZXJyb3I9c2lnbi1jb21wYXJlIC1Xbm8tbWlzc2lu
Zy1maWVsZC1pbml0aWFsaXplcnMgLVduby1yZWR1bmRhbnQtZGVjbHMgLVduby11bmRlZiAkKENG
TEFHU19QT1NJWCkKLUNQUEZMQUdTX0dDUlkgPSAtSSQodG9wX3NyY2RpcikvZ3J1Yi1jb3JlL2xp
Yi9saWJnY3J5cHRfd3JhcCAkKENQUEZMQUdTX1BPU0lYKSAtRF9HQ1JZUFRfSU5fTElCR0NSWVBU
PTEgLURfR0NSWVBUX0NPTkZJR19IX0lOQ0xVREVEPTEgLURIQVZFX1NUUlRPVUw9MSAtSSQodG9w
X3NyY2RpcikvaW5jbHVkZS9ncnViL2djcnlwdAorQ1BQRkxBR1NfR0NSWSA9IC1JJCh0b3Bfc3Jj
ZGlyKS9ncnViLWNvcmUvbGliL2xpYmdjcnlwdF93cmFwICQoQ1BQRkxBR1NfUE9TSVgpIC1EX0dD
UllQVF9JTl9MSUJHQ1JZUFQ9MSAtRF9HQ1JZUFRfQ09ORklHX0hfSU5DTFVERUQ9MSAtSSQodG9w
X3NyY2RpcikvaW5jbHVkZS9ncnViL2djcnlwdAogCiBDUFBGTEFHU19FRklFTVUgPSAtSSQodG9w
X3NyY2RpcikvZ3J1Yi1jb3JlL2VmaWVtdS9ydW50aW1lCiAKZGlmZiAtLWdpdCBhL3V0aWwvaW1w
b3J0X2djcnkucHkgYi91dGlsL2ltcG9ydF9nY3J5LnB5CmluZGV4IDQ4OTM1NmQzNy4uMWJlMThj
ZjkxIDEwMDY0NAotLS0gYS91dGlsL2ltcG9ydF9nY3J5LnB5CisrKyBiL3V0aWwvaW1wb3J0X2dj
cnkucHkKQEAgLTYxNyw2ICs2MTcsNyBAQCBmb3Igc3JjIGluIHNvcnRlZCAob3MubGlzdGRpciAo
b3MucGF0aC5qb2luIChpbmRpciwgInNyYyIpKSk6CiAgICAgaWYgc3JjID09ICJnMTBsaWIuaCI6
CiAgICAgICAgIGZ3LndyaXRlKCIjaW5jbHVkZSA8Y2lwaGVyX3dyYXAuaD5cbiIpCiAgICAgICAg
IGZ3LndyaXRlKCIjaW5jbHVkZSA8Z3J1Yi9jcnlwdG8uaD5cbiIpCisgICAgICAgIGZ3LndyaXRl
KCIjaW5jbHVkZSA8c3RkbGliLmg+XG4iKQogICAgICAgICBmdy53cml0ZSAoZi5yZWFkICgpLnJl
cGxhY2UgKCIocHJpbnRmLGYsYSkiLCAiKF9fcHJpbnRmX18sZixhKSIpLnJlcGxhY2UgKCIjaW5j
bHVkZSBcIi4uL2NvbXBhdC9saWJjb21wYXQuaFwiIiwgIiIpLnJlcGxhY2UoIiNkZWZpbmUgTl8o
YSkgKGEpIiwgIiIpKQogICAgICAgICBmLmNsb3NlICgpCiAgICAgICAgIGZ3LmNsb3NlICgpCi0t
IAoyLjQ5LjAKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
XwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0
cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
