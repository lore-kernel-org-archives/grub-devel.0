Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 1F083D4335B
	for <grub-devel@archiver.kernel.org>; Thu, 11 Dec 2025 22:14:03 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vTouw-00039F-QW; Thu, 11 Dec 2025 17:13:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <danielmr97@gmail.com>)
 id 1vTouu-00037k-EI
 for grub-devel@gnu.org; Thu, 11 Dec 2025 17:13:44 -0500
Received: from mail-yw1-x112c.google.com ([2607:f8b0:4864:20::112c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <danielmr97@gmail.com>)
 id 1vTous-0001c2-UQ
 for grub-devel@gnu.org; Thu, 11 Dec 2025 17:13:44 -0500
Received: by mail-yw1-x112c.google.com with SMTP id
 00721157ae682-78c64370309so6312607b3.2
 for <grub-devel@gnu.org>; Thu, 11 Dec 2025 14:13:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1765491221; x=1766096021; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=6RIEVlQmQT0WF8L3QJkSP5dWx3jfZkH1aKYnnKr4omA=;
 b=dpqS83sTo7ND3UIgt80jEjvaVElONL/1FLlWvNgrLFjTQ4CV7XK0S0M7hTHAVBTuiF
 Fvo3GrQ4Ue0teMHiUofRa7nHAkqZKUOIKwKt9OJke97GFSScMJAvg9I1BSrHUFZ55ojl
 EiDFW/4Fs1tkw6yJdUEtZlvIv29vBfzVVXnfwDoN9dv0VWCVkm8TbkNwQKGMzBWwJJms
 vsm/Z0hq/Cvt2PiUCQz/ILFVtw0RBEaTTft7YpmyyBhKg+vv7zOkbU5yD+9zgY4HtjHk
 9gypUBh8zXMDsz42E7cBJX3vT8hCbOGzP5xg5lsjf4dZanjUfTWXmPMzN+v6kPlHgwUj
 kgJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1765491221; x=1766096021;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=6RIEVlQmQT0WF8L3QJkSP5dWx3jfZkH1aKYnnKr4omA=;
 b=CQRCrAn7ysMxjsxKVJ7YfVc1lUpXhAViZlB5sAVROrZTGD1Cbw6pvaydRQqeS8zWja
 icMQjjXciYfKm7PVBuaKZcwz4/uw52TCZBJSmBbx4/IFSsf4vPX3qIOIcCwRyR293VeF
 lQyrzVjwR0aW0VxYUWEPgF3NiLOW5pTH2QSJlHU4ng7MEt3Cg7taG1l6ejZyxRYJ8WKj
 LsQ7OH+2TZAnFN9eJ9P3W1b1jbmmwiZvV50k2lylzkdzlwK0ui1Q7LH2aQURI63+g+oM
 qyd7KLoCqfF0X1o/YEDE6MJtWbu9RKi0KILd+w2gu+0jUh4hz2l/SRcisI8YBC0wLTA+
 Dl0w==
X-Gm-Message-State: AOJu0Yxzcd5IW9IZAPXv1qjOVKGJUQzbMMxrQBuDMwpnE6NhjeptrcLH
 DLF3zgPH/HzMIKKVsub1rB9iyi450a6fru0PSuZPH5zZ6idGoAFFsbtxpdqdUVWn
X-Gm-Gg: AY/fxX7nAsmlCralMdX2XO8i2RocozzCww8TKFZYmbHystTH3qdqcj2UIdjTAiIya1+
 r4euj3ftDsuk56+De0ZVNBHp1H+zzmNv2fkRj+bDndXOPKBJ/H9nQeZxH6QefFNzTfhAUESyMKh
 YaiVSpNcYx0k2ljlRXIvtUcIIK9WJppcS12c3nsHk9qRgzBOHo5NVuUfl44HyL+Na+LGrPDALEG
 /d7mwjhGbxkxth9u/pRJjYF7c1UjVtakXF5F39WYMvhqZAbIuYzRJoovRIlqtdpSIMzJJukcGvb
 u+8nzMwDdw17e0Dbm7JG0r8AjjRta5JYEpiOA83xoDtTh3tZm2hWWGduwbHoD/rTicRLQHI5517
 2V1luEGhihq+eAlZoclv9W3TVkOV2tjc/vUnJ3DTezl9AKNSIeueh1B8wkCUJsl0JDlVEPVAtsq
 5K/eU6Q7hcfSfZRViXrCjeB32+EeYQ2oWgMm3efcAHhZc4Y+Nru9H8WZozXNASHEYmKA==
X-Google-Smtp-Source: AGHT+IG9eRSPyI2x/FS58M2ltRrwWIPNVljMBTlTU6QeqFKKSaO4osNBKabj27eKYaPDgfeN7uSP5Q==
X-Received: by 2002:a05:690c:6f0b:b0:789:50f6:d943 with SMTP id
 00721157ae682-78e66e64123mr1188837b3.63.1765491221108; 
 Thu, 11 Dec 2025 14:13:41 -0800 (PST)
Received: from localhost.localdomain (dynamic-190-27-79-64.dynamic.etb.net.co.
 [190.27.79.64]) by smtp.gmail.com with ESMTPSA id
 00721157ae682-78d69c38eeasm13526087b3.10.2025.12.11.14.13.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 11 Dec 2025 14:13:40 -0800 (PST)
From: danielmr97@gmail.com
To: grub-devel@gnu.org
Cc: dkiper@net-space.pl,
	Daniel Murcia <danielmr97@gmail.com>
Subject: [PATCH] icon offset
Date: Thu, 11 Dec 2025 17:13:35 -0500
Message-ID: <20251211221335.10373-1-danielmr97@gmail.com>
X-Mailer: git-send-email 2.49.0
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::112c;
 envelope-from=danielmr97@gmail.com; helo=mail-yw1-x112c.google.com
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

RnJvbTogRGFuaWVsIE11cmNpYSA8ZGFuaWVsbXI5N0BnbWFpbC5jb20+CgpBZGQgc3VwcG9ydCBm
b3IgY29uZmlndXJpbmcgY3VzdG9tIGxlZnQgb2Zmc2V0IGZvciBpY29ucyBvbiBtZW51IGl0ZW1z
Ci0tLQogZG9jcy9ncnViLnRleGkgICAgICAgICAgICAgICB8IDIgKysKIGdydWItY29yZS9nZnht
ZW51L2d1aV9saXN0LmMgfCA5ICsrKysrKystLQogMiBmaWxlcyBjaGFuZ2VkLCA5IGluc2VydGlv
bnMoKyksIDIgZGVsZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEvZG9jcy9ncnViLnRleGkgYi9kb2Nz
L2dydWIudGV4aQppbmRleCA3MTgxMDA5YjYuLmQ1ZWI0ZDljNSAxMDA2NDQKLS0tIGEvZG9jcy9n
cnViLnRleGkKKysrIGIvZG9jcy9ncnViLnRleGkKQEAgLTI0MzYsNiArMjQzNiw4IEBAIFRoZSBm
b2xsb3dpbmcgaXMgYSBsaXN0IG9mIHRoZSBjb21wb25lbnRzIGFuZCB0aGUgcHJvcGVydGllcyB0
aGV5IHN1cHBvcnQuCiAgICBAaXRlbSBzZWxlY3RlZF9pdGVtX2NvbG9yCiAgICAgICBAdGFiIFRo
ZSBjb2xvciB0byB1c2UgZm9yIHRoZSBzZWxlY3RlZCBtZW51IGl0ZW0sIG9yIGBgaW5oZXJpdGBg
ICh0aGUgZGVmYXVsdCkKICAgICAgIHRvIHVzZSBgYGl0ZW1fY29sb3JgYCBmb3IgdGhlIHNlbGVj
dGVkIG1lbnUgaXRlbSBhcyB3ZWxsLgorICAgQGl0ZW0gaWNvbl9vZmZzZXQKKyAgICAgIEB0YWIg
VGhlIGxlZnQgb2Zmc2V0IG9mIG1lbnUgaXRlbSBpY29ucy4KICAgIEBpdGVtIGljb25fd2lkdGgK
ICAgICAgIEB0YWIgVGhlIHdpZHRoIG9mIG1lbnUgaXRlbSBpY29ucy4gIEljb25zIGFyZSBzY2Fs
ZWQgdG8gdGhlIHNwZWNpZmllZCBzaXplLgogICAgQGl0ZW0gaWNvbl9oZWlnaHQKZGlmZiAtLWdp
dCBhL2dydWItY29yZS9nZnhtZW51L2d1aV9saXN0LmMgYi9ncnViLWNvcmUvZ2Z4bWVudS9ndWlf
bGlzdC5jCmluZGV4IDJjY2Q0MzQ1Zi4uYzFmY2Y0MzAwIDEwMDY0NAotLS0gYS9ncnViLWNvcmUv
Z2Z4bWVudS9ndWlfbGlzdC5jCisrKyBiL2dydWItY29yZS9nZnhtZW51L2d1aV9saXN0LmMKQEAg
LTQwLDYgKzQwLDcgQEAgc3RydWN0IGdydWJfZ3VpX2xpc3RfaW1wbAogICBjaGFyICppZDsKICAg
aW50IHZpc2libGU7CiAKKyAgaW50IGljb25fb2Zmc2V0OwogICBpbnQgaWNvbl93aWR0aDsKICAg
aW50IGljb25faGVpZ2h0OwogICBpbnQgaXRlbV9oZWlnaHQ7CkBAIC0zNjUsNyArMzY2LDcgQEAg
ZHJhd19tZW51IChsaXN0X2ltcGxfdCBzZWxmLCBpbnQgbnVtX3Nob3duX2l0ZW1zKQogICBzZWxi
b3gtPnNldF9jb250ZW50X3NpemUgKHNlbGJveCwgY3dpZHRoIC0gc2VsX2JvcmRlcl93aWR0aCwK
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICB0ZXh0X2JveF9oZWlnaHQpOwogCi0gIGludCB0
ZXh0X2xlZnRfb2Zmc2V0ID0gc2VsZi0+aWNvbl93aWR0aCArIGljb25fdGV4dF9zcGFjZTsKKyAg
aW50IHRleHRfbGVmdF9vZmZzZXQgPSBzZWxmLT5pY29uX29mZnNldCArIHNlbGYtPmljb25fd2lk
dGggKyBpY29uX3RleHRfc3BhY2U7CiAgIGludCBpdGVtX3RleHRfdG9wX29mZnNldCA9ICh0ZXh0
X2JveF9oZWlnaHQgLSAoYXNjZW50ICsgZGVzY2VudCkpIC8gMiArIGFzY2VudDsKICAgaW50IHNl
bF90ZXh0X3RvcF9vZmZzZXQgPSAodGV4dF9ib3hfaGVpZ2h0IC0gKHNlbGVjdGVkX2FzY2VudAog
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgKyBzZWxlY3Rl
ZF9kZXNjZW50KSkgLyAyCkBAIC00MjYsNyArNDI3LDcgQEAgZHJhd19tZW51IChsaXN0X2ltcGxf
dCBzZWxmLCBpbnQgbnVtX3Nob3duX2l0ZW1zKQogICAgICAgaWNvbiA9IGdldF9pdGVtX2ljb24g
KHNlbGYsIG1lbnVfaW5kZXgpOwogICAgICAgaWYgKGljb24gIT0gMCkKICAgICAgICAgZ3J1Yl92
aWRlb19ibGl0X2JpdG1hcCAoaWNvbiwgR1JVQl9WSURFT19CTElUX0JMRU5ELAotICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICBtYXhfbGVmdHBhZCwKKyAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgbWF4X2xlZnRwYWQgKyBzZWxmLT5pY29uX29mZnNldCwKICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgaXRlbV90b3AgKyBpY29uX3RvcF9vZmZzZXQsCiAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgIDAsIDAsIHNlbGYtPmljb25fd2lkdGgsIHNlbGYtPmlj
b25faGVpZ2h0KTsKIApAQCAtNzA3LDYgKzcwOCwxMCBAQCBsaXN0X3NldF9wcm9wZXJ0eSAodm9p
ZCAqdnNlbGYsIGNvbnN0IGNoYXIgKm5hbWUsIGNvbnN0IGNoYXIgKnZhbHVlKQogICAgICAgICAg
ICAgfQogICAgICAgICB9CiAgICAgfQorICBlbHNlIGlmIChncnViX3N0cmNtcCAobmFtZSwgImlj
b25fb2Zmc2V0IikgPT0gMCkKKyAgICB7CisgICAgICBzZWxmLT5pY29uX29mZnNldCA9IGdydWJf
c3RydG9sICh2YWx1ZSwgMCwgMTApOworICAgIH0KICAgZWxzZSBpZiAoZ3J1Yl9zdHJjbXAgKG5h
bWUsICJpY29uX3dpZHRoIikgPT0gMCkKICAgICB7CiAgICAgICBzZWxmLT5pY29uX3dpZHRoID0g
Z3J1Yl9zdHJ0b2wgKHZhbHVlLCAwLCAxMCk7Ci0tIAoyLjQ5LjAKCgpfX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApH
cnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8v
Z3J1Yi1kZXZlbAo=
