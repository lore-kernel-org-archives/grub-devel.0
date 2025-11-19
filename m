Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D458BCF2566
	for <grub-devel@archiver.kernel.org>; Wed, 19 Nov 2025 00:39:19 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vLWDb-0006dm-6q; Tue, 18 Nov 2025 19:38:43 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nvinson234@gmail.com>)
 id 1vLWDZ-0006dA-13
 for grub-devel@gnu.org; Tue, 18 Nov 2025 19:38:41 -0500
Received: from mail-yw1-x112b.google.com ([2607:f8b0:4864:20::112b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <nvinson234@gmail.com>)
 id 1vLWDX-0001N1-EP
 for grub-devel@gnu.org; Tue, 18 Nov 2025 19:38:40 -0500
Received: by mail-yw1-x112b.google.com with SMTP id
 00721157ae682-787e84ceaf7so68908827b3.2
 for <grub-devel@gnu.org>; Tue, 18 Nov 2025 16:38:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1763512718; x=1764117518; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=kC0A390DvJiI/OXnFtUeRNWdGkR0V1P7geufwE69l1w=;
 b=Wpo1y5eMNeM4gF0DdrT+r7Sm2AsETSkq9R2ipUkKEV3p4FWyIMaI95OdRz/RPViT3u
 abMYOXi4l2TIDNMl6vf2iCAru6z00qPiOD3nLFKNz1UR6ifJBAuxKVmvph+oiiwRh2V+
 ARH/EvLMM1DhAsIqm/OpoSjio0/HfWg3kI2guz0UjojE94zHsjUN3lEqobDd9+vOJRwz
 EFUOCs0IXeouQR109KGBmXJgYfotPXzIB4EkoCOPIuJbx5mNF/fS0G6D9yIx9os9wcu0
 gbUI0bZv2ai80fwVMZ8TwC8MdwfPenN8s5kyjmTvPqvXtWHIeVy5yUDO3dmLbuVWsxQx
 oQPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1763512718; x=1764117518;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to;
 bh=kC0A390DvJiI/OXnFtUeRNWdGkR0V1P7geufwE69l1w=;
 b=J98VCL8GB+Viv4qGDMN9IY4/Kp5v88cY9wOJiul7VU4jAGTWQVC9+opZOTarj/7oyL
 aaF1+OuSIt3DCiGI/1Xhg7LPHWwaYbe4uxAvxlW1uuClIOatx1601lN9NaSx/cEnGr1A
 sUyvnAmHPh023q3D2GfVgnaOhTpU/6APvzb7k/1h5htHWPKRFe20EPiOf2U0aA+fwAtl
 iqJPtb6Kt+y7LPD2bNQeu1cFGWXIFP7rkLxPcPTMx80+9l8wsWB4xrG+PwQ5ram/uBcA
 awZAsUvgBWpIAkuB/vOnkqPrxzQCM+vtFmXtRp6oHGFsTCs+JIk3eaOWM3zOtZBuJcEI
 Y+ig==
X-Gm-Message-State: AOJu0YzksZQdo8AaDVh0iyfd6+S1wiENZc4fwP3f2dg9cpbBGteQACEE
 XFkfLonW13K/sXBTZgfM/xoTJ1jGc4YUkElqoF4dM9v/bvGmJ5+ZJN+3QdtFAg==
X-Gm-Gg: ASbGncs6KjWZ11Yv7cxXk4JL+xNfxjxAo6B27h+CvTr95mhY++flSxw/DGr24PJ16kd
 QtMhRXiTXOtbGREOe1KEh262185OINRi35Vec2iLDEJSIj25dWy8YomqgIUAds3WDD4d+bRT0RJ
 8GrzgV4T4xS6lqbeNE8NkHEQfgp4GidOLuowf6DxujGvkZweBB8Fts4vg3CSz4QY4+uoRCknDyZ
 6qRhM88OHbY/UFYl+cvSx3fzNeXfUa2RSG5vSS7FEVRoS/1Y1FzDdk3qTeTWGWWs4FAUB+ZiZQu
 PYyuczHY22NtdFcHcQbOr44xBVoO2ZJ0K/rTtDCOUGjy7fAtLa3lHtwjjdVKIu5xRFyqH7Viex1
 +0r5aRGLUCX135TCw7vXOLUjobiG5N8Zrm2fb/0BJ57H/nB0r/2uiJL9dIpaah8Lf/Pv98wAjO5
 BcWQIAkQaBdWi8sgt+9d9Ju2I=
X-Google-Smtp-Source: AGHT+IG0VxTUlRGld0wzD3hfWXnsA2h9g66TgrR9F0IUYD07fK9tknK4asPOCm0DJIbrNdMwdggpwg==
X-Received: by 2002:a05:690e:248f:b0:641:f5bc:6995 with SMTP id
 956f58d0204a3-641f5bc703emr9023863d50.81.1763512718044; 
 Tue, 18 Nov 2025 16:38:38 -0800 (PST)
Received: from localhost.localdomain ([2602:47:d950:ab00:9e6b:ff:fe52:2d0a])
 by smtp.googlemail.com with ESMTPSA id
 00721157ae682-7882214c4d3sm58029627b3.44.2025.11.18.16.38.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 18 Nov 2025 16:38:37 -0800 (PST)
From: Nicholas Vinson <nvinson234@gmail.com>
To: grub-devel@gnu.org
Cc: Nicholas Vinson <nvinson234@gmail.com>
Subject: [PATCH v2 1/1] Check linker for --image-base support
Date: Tue, 18 Nov 2025 19:38:07 -0500
Message-ID: <cfd9b0f95bfcc91fb4e27059b2768468948068a1.1763512485.git.nvinson234@gmail.com>
X-Mailer: git-send-email 2.51.2
In-Reply-To: <cover.1763512485.git.nvinson234@gmail.com>
References: <cover.1763512485.git.nvinson234@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::112b;
 envelope-from=nvinson234@gmail.com; helo=mail-yw1-x112b.google.com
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

SW4gc2V2ZXJhbCBzY2VuYXJpb3MsIGNvbmZpZ3VyZSB0ZXN0cyBhc3N1bWUgaXQncyBzYWZlIHRv
IHVzZQonLVdsLC1UdGV4dCw8YWRkcmVzcz4nLCBidXQgc3RhcnRpbmcgd2l0aCBsZC5sbGQtMjEs
IGJsaW5kbHkgdXNpbmcgdGhhdApmbGFnIG1heSByZXN1bHQgaW4gY29uZmlndXJlLXRlc3QgZmFp
bHVyZXMgZHVlIHRvIGxkLmxsZCBmYWlsaW5nIHRvCmxpbmsuIFRoZSBmYWlsdXJlIGlzIGJlY2F1
c2UgbGQubGxkLTIxIG5vIGxvbmdlciBhbGxvd3MgdGhlIHNwZWNpZmllZAphZGRyZXNzIGlzIGxl
c3MgdGhhbiB0aGUgYmFzZSBhZGRyZXNzLgoKSG93ZXZlciwgbGQubGxkLTIxKyBhbmQgbGQuYmZk
LTIuNDQrIGJvdGggcHJvdmlkZSBzdXBwb3J0IGZvciB0aGUKLS1pbWFnZS1iYXNlIGZsYWcgbWFr
aW5nIGl0IHByZWZlcmFibGUgb3ZlciB0aGUgb2xkZXIgYC1UdGV4dGAgZmxhZy4KCkZpeGVzOiA2
NzY2MgpTaWduZWQtb2ZmLWJ5OiBOaWNob2xhcyBWaW5zb24gPG52aW5zb24yMzRAZ21haWwuY29t
PgotLS0KIGFjaW5jbHVkZS5tNCB8ICA1ICsrKysrCiBjb25maWd1cmUuYWMgfCAxNCArKysrKysr
KysrKystLQogMiBmaWxlcyBjaGFuZ2VkLCAxNyBpbnNlcnRpb25zKCspLCAyIGRlbGV0aW9ucygt
KQoKZGlmZiAtLWdpdCBhL2FjaW5jbHVkZS5tNCBiL2FjaW5jbHVkZS5tNAppbmRleCBmYTc4NDBm
MDkuLjcwYzE5MTJmOCAxMDA2NDQKLS0tIGEvYWNpbmNsdWRlLm00CisrKyBiL2FjaW5jbHVkZS5t
NApAQCAtNzksNiArNzksMTEgQEAgQUNfREVGVU4oW2dydWJfUFJPR19PQkpDT1BZX0FCU09MVVRF
XSwKIFtBQ19NU0dfQ0hFQ0tJTkcoW3doZXRoZXIgJHtUQVJHRVRfT0JKQ09QWX0gd29ya3MgZm9y
IGFic29sdXRlIGFkZHJlc3Nlc10pCiBBQ19DQUNIRV9WQUwoZ3J1Yl9jdl9wcm9nX29iamNvcHlf
YWJzb2x1dGUsCiBbY2F0ID4gY29uZnRlc3QuYyA8PFxFT0YKK2FzbSAoCisgICAgIi5nbG9ibCBz
dGFydCwgX3N0YXJ0LCBfX3N0YXJ0XG4iCisgICAgIi5pZmRlZiBjbWFpbjsgLnNldCBzdGFydCA9
IF9zdGFydCA9IF9fc3RhcnQgPSBjbWFpblxuLmVuZGlmXG4iCisgICAgIi5pZmRlZiBfY21haW47
IC5zZXQgc3RhcnQgPSBfc3RhcnQgPSBfX3N0YXJ0ID0gX2NtYWluXG4uZW5kaWZcbiIKKyk7CiB2
b2lkIGNtYWluICh2b2lkKTsKIHZvaWQKIGNtYWluICh2b2lkKQpkaWZmIC0tZ2l0IGEvY29uZmln
dXJlLmFjIGIvY29uZmlndXJlLmFjCmluZGV4IDE3OTM3YmFmNC4uYTI4MmJmN2JmIDEwMDY0NAot
LS0gYS9jb25maWd1cmUuYWMKKysrIGIvY29uZmlndXJlLmFjCkBAIC0xNDYxLDcgKzE0NjEsNiBA
QCBlbGlmIHRlc3QgeCRncnViX2N2X3RhcmdldF9jY19saW5rX2Zvcm1hdCA9IHgtbWkzODZwZSB8
fCB0ZXN0IHgkZ3J1Yl9jdl90YXJnZXRfYwogICBUQVJHRVRfSU1HX0xEU0NSSVBUPSckKHRvcF9z
cmNkaXIpJyIvY29uZi9pMzg2LWN5Z3dpbi1pbWctbGQuc2MiCiAgIFRBUkdFVF9JTUdfTERGTEFH
Uz0iLVdsLC1UJHtUQVJHRVRfSU1HX0xEU0NSSVBUfSIKICAgVEFSR0VUX0lNR19MREZMQUdTX0FD
PSItV2wsLVQke3NyY2Rpcn0vY29uZi9pMzg2LWN5Z3dpbi1pbWctbGQuc2MiCi0gIFRBUkdFVF9J
TUdfQkFTRV9MRE9QVD0iLVdsLC1UdGV4dCIKICAgVEFSR0VUX0lNR19DRkxBR1M9CiBlbHNlCiAg
IFRBUkdFVF9BUFBMRV9MSU5LRVI9MApAQCAtMTQ2OSw3ICsxNDY4LDYgQEAgZWxzZQogICBUQVJH
RVRfSU1HX0xEU0NSSVBUPQogICBUQVJHRVRfSU1HX0xERkxBR1M9Jy1XbCwtTicKICAgVEFSR0VU
X0lNR19MREZMQUdTX0FDPSctV2wsLU4nCi0gIFRBUkdFVF9JTUdfQkFTRV9MRE9QVD0iLVdsLC1U
dGV4dCIKICAgVEFSR0VUX0lNR19DRkxBR1M9CiBmaQogCkBAIC0xNzk1LDYgKzE3OTMsMTggQEAg
TElCUz0iIgogZ3J1Yl9BU01fVVNDT1JFCiBncnViX1BST0dfVEFSR0VUX0NDCiBpZiB0ZXN0ICJ4
JFRBUkdFVF9BUFBMRV9MSU5LRVIiICE9IHgxIDsgdGhlbgorQVhfQ0hFQ0tfTElOS19GTEFHKFst
V2wsLS1pbWFnZS1iYXNlLDB4NDAwMDAwXSwKKyAgICBbVEFSR0VUX0lNR19CQVNFX0xET1BUPSIt
V2wsLS1pbWFnZS1iYXNlIl0sCisgICAgW1RBUkdFVF9JTUdfQkFTRV9MRE9QVD0iLVdsLC1UdGV4
dCJdLAorICAgIFtdLAorICAgIFtBQ19MQU5HX1NPVVJDRShbCithc20gKCIuZ2xvYmwgc3RhcnQ7
IHN0YXJ0OiIpOworYXNtICgiLmdsb2JsIF9zdGFydDsgX3N0YXJ0OiIpOworYXNtICgiLmdsb2Js
IF9fc3RhcnQ7IF9fc3RhcnQ6Iik7Cit2b2lkIF9fbWFpbiAodm9pZCk7Cit2b2lkIF9fbWFpbiAo
dm9pZCkge30KK2ludCBtYWluICh2b2lkKTsKKyAgICBdKV0pCiBncnViX1BST0dfT0JKQ09QWV9B
QlNPTFVURQogZmkKIGdydWJfUFJPR19MRF9CVUlMRF9JRF9OT05FCi0tIAoyLjUxLjIKCgpfX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1h
aWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxt
YW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
