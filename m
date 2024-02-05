Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 3830AC48292
	for <grub-devel@archiver.kernel.org>; Mon,  5 Feb 2024 07:42:06 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rWtaZ-0003ps-86; Mon, 05 Feb 2024 02:40:23 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1rWtaU-0003oJ-Aw
 for grub-devel@gnu.org; Mon, 05 Feb 2024 02:40:18 -0500
Received: from mail-lj1-x22f.google.com ([2a00:1450:4864:20::22f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1rWtaP-0004EE-6E
 for grub-devel@gnu.org; Mon, 05 Feb 2024 02:40:18 -0500
Received: by mail-lj1-x22f.google.com with SMTP id
 38308e7fff4ca-2d0a236dae7so12584511fa.2
 for <grub-devel@gnu.org>; Sun, 04 Feb 2024 23:40:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1707118811; x=1707723611; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=uvh2g6k6Ad51ThLRoQExkNqquXoVd9F+k3nsujhOvT0=;
 b=EgXPQTz1fFbOof9jjS47Rr/P7AKvL0R4eBdM89vhhTUGcpVT2QqQkvFI/pUZ1tbLot
 GQWSl1PucCzbndCFBnCA/B3nqOBwJlceTmho99sluj3/4O8tKvRh2spmEG4oAT+B95vS
 ecXmOgtzKPl7ZUcr7AIsvi00lpHJMJhhDNb31jxLHWhYBUgvxqj+iZvohmu6CDPHKVXa
 +KtMbCWav2XFvMTLEblDK2yQV3rg29P0fIjMkYArw655Xi/wPCbe/E4wmiOcNfAZAk7b
 nIzb6jHqTrvwMz1bK90gEwxx6GL0hpZiMfHX+DIRC3PKXoEI7801csWatRNLlKKi0Q56
 f29A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1707118811; x=1707723611;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=uvh2g6k6Ad51ThLRoQExkNqquXoVd9F+k3nsujhOvT0=;
 b=tmMlau7F/ZXHT8x9cR4qg6MZP6oI/Q/eE5ePD0NuXm9MoMF786UhKjYdr2tQgOJSjJ
 WyGCqDhXQxBlY90GpWbj0xb+LMbJRWjh6PLI5qtezoWXqjNzuEer8oFBKbXLhlsJRBYm
 mJdJ9VYY19rKHPz9HUgmdtVHfjePG/LEm7OmM2sWlAuKyI+jfME5Z0ap/phsWQKrGbi/
 XdOS2y9tPUAWGeKie32302ZPxFZhg5ftMdhTuWWtVPaWS0QP4zxewAApUuCJhmNaST+x
 UwOpzo5MZKd6LCgVSL1l7AyqgQdS4aDELR84aPJ6B3I+TYFRG+ngx6NoCxolD9GwsCrc
 G++Q==
X-Gm-Message-State: AOJu0YwrmWrFtdCmWqJHUGyNXrjIHY95AQ18utW8Wh/C7KkitPn7qd/T
 D5XDHETquKRRqEVrqCls/qx10ndYXk+wIM0wcX/s7+6UjJaFXoJ3tKKeCJo3CqkpAGnuGT12rev
 w
X-Google-Smtp-Source: AGHT+IG2DX0TVWk0GvqB2CAi7GDhapXlsden8WL+BRNmlMBm/PF55eAkzocRy5ZNC3/r88WXs1nwYA==
X-Received: by 2002:a2e:9d0c:0:b0:2cf:4f79:9b4e with SMTP id
 t12-20020a2e9d0c000000b002cf4f799b4emr9295487lji.41.1707118811118; 
 Sun, 04 Feb 2024 23:40:11 -0800 (PST)
X-Forwarded-Encrypted: i=0;
 AJvYcCVotOWxcKtJFbdrgC+PZeu4lq3A+KsGq+Ej3co1RDPv2kGjEtk2Kia42r+i0oQo7fMwherIQqb9ArcMaLyr1iK2x1TDCbJgmPBG+A1wnKotD/Xjvq5ftO/Blz2ydy28O1Igl8oned86qqn0KNN3IIqQ72ZDiPBOql30th6+ZoE4SmlpNz3FCAmIKdGrJL+/LXPC56pxg7nctYGcIbIw+U7iW0v3ec0UAvyCCT+kh+wJeR/PiOkvWphCgO6FE+t6MHSmdt0nKFfGCYsTDp6S0cojRrhl1CsW+UUjj8wHd1VugJ0Fj25+1VkfsItEoVyuvFYML5I8Yx5mQlJ3sk95M5UTNpVKbQNlBn4dnE9O82x1+nhFNv7uACcv9Sb+dBddzUgLFeXRXBX7J/yIJ13S+b6MMQ==
Received: from localhost (111-240-133-12.dynamic-ip.hinet.net.
 [111.240.133.12]) by smtp.gmail.com with ESMTPSA id
 ks14-20020a170903084e00b001d963d963aasm5636246plb.308.2024.02.04.23.40.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 04 Feb 2024 23:40:10 -0800 (PST)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v9 04/22] libtasn1: changes for grub compatibility
Date: Mon,  5 Feb 2024 15:39:37 +0800
Message-Id: <20240205073955.1171-5-glin@suse.com>
X-Mailer: git-send-email 2.35.3
In-Reply-To: <20240205073955.1171-1-glin@suse.com>
References: <20240205073955.1171-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: permerror client-ip=2a00:1450:4864:20::22f;
 envelope-from=glin@suse.com; helo=mail-lj1-x22f.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
From: Gary Lin via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Gary Lin <glin@suse.com>, Hernan Gatta <hegatta@linux.microsoft.com>,
 Daniel Axtens <dja@axtens.net>, Daniel Kiper <daniel.kiper@oracle.com>,
 shkhisti@microsoft.com, jaskaran.khurana@microsoft.com,
 christopher.co@microsoft.com, daniel.mihai@microsoft.com, jaredz@redhat.com,
 development@efficientek.com, jejb@linux.ibm.com, mchang@suse.com,
 Vladimir Serbinenko <phcoder@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

RnJvbTogRGFuaWVsIEF4dGVucyA8ZGphQGF4dGVucy5uZXQ+CgpEbyBhIGZldyB0aGluZ3MgdG8g
bWFrZSBsaWJ0YXNuMSBjb21waWxlIGFzIHBhcnQgb2YgZ3J1YjoKCiAtIHJlbW92ZSBfYXNuMV9z
dHJjYXQgYW5kIHJlcGxhY2Ugc3RyY2F0IHdpdGggdGhlIGJvdW5kLWNoZWNrZWQKICAgX2FzbjFf
c3RyX2NhdCBleGNlcHQgdGhlIG9uZSBpbnNpZGUgX2FzbjFfc3RyX2NhdC4gVGhhdCBzdHJjYXQg
aXMKICAgcmVwbGFjZWQgd2l0aCBzdHJjcHkuCgogLSBhZGp1c3QgaGVhZGVyIHBhdGhzIGluIGxp
YnRhc24xLmgKCiAtIGFkanVzdCBoZWFkZXIgcGF0aHMgdG8gImdydWIvbGlidGFzbjEuaCIuCgog
LSByZXBsYWNlIGEgNjQgYml0IGRpdmlzaW9uIHdpdGggYSBjYWxsIHRvIGdydWJfZGl2bW9kNjQs
IHByZXZlbnRpbmcKICAgY3JlYXRpb24gb2YgX191ZGl2ZGkzIGNhbGxzIG9uIDMyIGJpdCBwbGF0
Zm9ybXMuCgpDYzogVmxhZGltaXIgU2VyYmluZW5rbyA8cGhjb2RlckBnbWFpbC5jb20+ClNpZ25l
ZC1vZmYtYnk6IERhbmllbCBBeHRlbnMgPGRqYUBheHRlbnMubmV0PgpTaWduZWQtb2ZmLWJ5OiBH
YXJ5IExpbiA8Z2xpbkBzdXNlLmNvbT4KLS0tCiBncnViLWNvcmUvbGliL2xpYnRhc24xL2xpYi9k
ZWNvZGluZy5jICAgfCA4ICsrKystLS0tCiBncnViLWNvcmUvbGliL2xpYnRhc24xL2xpYi9lbGVt
ZW50LmMgICAgfCAyICstCiBncnViLWNvcmUvbGliL2xpYnRhc24xL2xpYi9nc3RyLmMgICAgICAg
fCAyICstCiBncnViLWNvcmUvbGliL2xpYnRhc24xL2xpYi9pbnQuaCAgICAgICAgfCAzICstLQog
Z3J1Yi1jb3JlL2xpYi9saWJ0YXNuMS9saWIvcGFyc2VyX2F1eC5jIHwgMiArLQogaW5jbHVkZS9n
cnViL2xpYnRhc24xLmggICAgICAgICAgICAgICAgIHwgNSArKy0tLQogNiBmaWxlcyBjaGFuZ2Vk
LCAxMCBpbnNlcnRpb25zKCspLCAxMiBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQgYS9ncnViLWNv
cmUvbGliL2xpYnRhc24xL2xpYi9kZWNvZGluZy5jIGIvZ3J1Yi1jb3JlL2xpYi9saWJ0YXNuMS9s
aWIvZGVjb2RpbmcuYwppbmRleCBiZjljYjEzYWMuLjUxODU5ZmUzNiAxMDA2NDQKLS0tIGEvZ3J1
Yi1jb3JlL2xpYi9saWJ0YXNuMS9saWIvZGVjb2RpbmcuYworKysgYi9ncnViLWNvcmUvbGliL2xp
YnRhc24xL2xpYi9kZWNvZGluZy5jCkBAIC0yMDE2LDggKzIwMTYsOCBAQCBhc24xX2V4cGFuZF9v
Y3RldF9zdHJpbmcgKGFzbjFfbm9kZV9jb25zdCBkZWZpbml0aW9ucywgYXNuMV9ub2RlICogZWxl
bWVudCwKIAkgIChwMi0+dHlwZSAmIENPTlNUX0FTU0lHTikpCiAJewogCSAgc3RyY3B5IChuYW1l
LCBkZWZpbml0aW9ucy0+bmFtZSk7Ci0JICBzdHJjYXQgKG5hbWUsICIuIik7Ci0JICBzdHJjYXQg
KG5hbWUsIHAyLT5uYW1lKTsKKwkgIF9hc24xX3N0cl9jYXQgKG5hbWUsIHNpemVvZiAobmFtZSks
ICIuIik7CisJICBfYXNuMV9zdHJfY2F0IChuYW1lLCBzaXplb2YgKG5hbWUpLCBwMi0+bmFtZSk7
CiAKIAkgIGxlbiA9IHNpemVvZiAodmFsdWUpOwogCSAgcmVzdWx0ID0gYXNuMV9yZWFkX3ZhbHVl
IChkZWZpbml0aW9ucywgbmFtZSwgdmFsdWUsICZsZW4pOwpAQCAtMjAzNCw4ICsyMDM0LDggQEAg
YXNuMV9leHBhbmRfb2N0ZXRfc3RyaW5nIChhc24xX25vZGVfY29uc3QgZGVmaW5pdGlvbnMsIGFz
bjFfbm9kZSAqIGVsZW1lbnQsCiAJICAgICAgaWYgKHAyKQogCQl7CiAJCSAgc3RyY3B5IChuYW1l
LCBkZWZpbml0aW9ucy0+bmFtZSk7Ci0JCSAgc3RyY2F0IChuYW1lLCAiLiIpOwotCQkgIHN0cmNh
dCAobmFtZSwgcDItPm5hbWUpOworCQkgIF9hc24xX3N0cl9jYXQgKG5hbWUsIHNpemVvZiAobmFt
ZSksICIuIik7CisJCSAgX2FzbjFfc3RyX2NhdCAobmFtZSwgc2l6ZW9mIChuYW1lKSwgcDItPm5h
bWUpOwogCiAJCSAgcmVzdWx0ID0gYXNuMV9jcmVhdGVfZWxlbWVudCAoZGVmaW5pdGlvbnMsIG5h
bWUsICZhdXgpOwogCQkgIGlmIChyZXN1bHQgPT0gQVNOMV9TVUNDRVNTKQpkaWZmIC0tZ2l0IGEv
Z3J1Yi1jb3JlL2xpYi9saWJ0YXNuMS9saWIvZWxlbWVudC5jIGIvZ3J1Yi1jb3JlL2xpYi9saWJ0
YXNuMS9saWIvZWxlbWVudC5jCmluZGV4IGJjNGMzYzhkNy4uODY5NGZlY2I5IDEwMDY0NAotLS0g
YS9ncnViLWNvcmUvbGliL2xpYnRhc24xL2xpYi9lbGVtZW50LmMKKysrIGIvZ3J1Yi1jb3JlL2xp
Yi9saWJ0YXNuMS9saWIvZWxlbWVudC5jCkBAIC02ODgsNyArNjg4LDcgQEAgYXNuMV93cml0ZV92
YWx1ZSAoYXNuMV9ub2RlIG5vZGVfcm9vdCwgY29uc3QgY2hhciAqbmFtZSwKICAgICAgICAgICAg
ICAgICByZXR1cm4gQVNOMV9NRU1fRVJST1I7IFwKICAgICAgICAgfSBlbHNlIHsgXAogICAgICAg
ICAgICAgICAgIC8qIHRoaXMgc3RyY2F0IGlzIGNoZWNrZWQgKi8gXAotICAgICAgICAgICAgICAg
IGlmIChwdHIpIF9hc24xX3N0cmNhdCAocHRyLCBkYXRhKTsgXAorICAgICAgICAgICAgICAgIGlm
IChwdHIpIF9hc24xX3N0cl9jYXQgKChjaGFyICopcHRyLCBwdHJfc2l6ZSwgKGNvbnN0IGNoYXIg
KilkYXRhKTsgXAogICAgICAgICB9CiAKIC8qKgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2xpYi9s
aWJ0YXNuMS9saWIvZ3N0ci5jIGIvZ3J1Yi1jb3JlL2xpYi9saWJ0YXNuMS9saWIvZ3N0ci5jCmlu
ZGV4IGVlZjQxOTU1NC4uYTljMTZmNWQzIDEwMDY0NAotLS0gYS9ncnViLWNvcmUvbGliL2xpYnRh
c24xL2xpYi9nc3RyLmMKKysrIGIvZ3J1Yi1jb3JlL2xpYi9saWJ0YXNuMS9saWIvZ3N0ci5jCkBA
IC0zNiw3ICszNiw3IEBAIF9hc24xX3N0cl9jYXQgKGNoYXIgKmRlc3QsIHNpemVfdCBkZXN0X3Rv
dF9zaXplLCBjb25zdCBjaGFyICpzcmMpCiAKICAgaWYgKGRlc3RfdG90X3NpemUgLSBkZXN0X3Np
emUgPiBzdHJfc2l6ZSkKICAgICB7Ci0gICAgICBzdHJjYXQgKGRlc3QsIHNyYyk7CisgICAgICBz
dHJjcHkgKGRlc3QgKyBkZXN0X3NpemUsIHNyYyk7CiAgICAgfQogICBlbHNlCiAgICAgewpkaWZm
IC0tZ2l0IGEvZ3J1Yi1jb3JlL2xpYi9saWJ0YXNuMS9saWIvaW50LmggYi9ncnViLWNvcmUvbGli
L2xpYnRhc24xL2xpYi9pbnQuaAppbmRleCBkOTRkNTFjOGMuLjc0MDljNzY1NSAxMDA2NDQKLS0t
IGEvZ3J1Yi1jb3JlL2xpYi9saWJ0YXNuMS9saWIvaW50LmgKKysrIGIvZ3J1Yi1jb3JlL2xpYi9s
aWJ0YXNuMS9saWIvaW50LmgKQEAgLTM1LDcgKzM1LDcgQEAKICMgIGluY2x1ZGUgPHN5cy90eXBl
cy5oPgogIyBlbmRpZgogCi0jIGluY2x1ZGUgPGxpYnRhc24xLmg+CisjIGluY2x1ZGUgImdydWIv
bGlidGFzbjEuaCIKIAogIyBkZWZpbmUgQVNOMV9TTUFMTF9WQUxVRV9TSVpFIDE2CiAKQEAgLTEx
NSw3ICsxMTUsNiBAQCBleHRlcm4gY29uc3QgdGFnX2FuZF9jbGFzc19zdCBfYXNuMV90YWdzW107
CiAjIGRlZmluZSBfYXNuMV9zdHJ0b3VsKG4sZSxiKSBzdHJ0b3VsKChjb25zdCBjaGFyICopIG4s
IGUsIGIpCiAjIGRlZmluZSBfYXNuMV9zdHJjbXAoYSxiKSBzdHJjbXAoKGNvbnN0IGNoYXIgKilh
LCAoY29uc3QgY2hhciAqKWIpCiAjIGRlZmluZSBfYXNuMV9zdHJjcHkoYSxiKSBzdHJjcHkoKGNo
YXIgKilhLCAoY29uc3QgY2hhciAqKWIpCi0jIGRlZmluZSBfYXNuMV9zdHJjYXQoYSxiKSBzdHJj
YXQoKGNoYXIgKilhLCAoY29uc3QgY2hhciAqKWIpCiAKICMgaWYgU0laRU9GX1VOU0lHTkVEX0xP
TkdfSU5UID09IDgKICMgIGRlZmluZSBfYXNuMV9zdHJ0b3U2NChuLGUsYikgc3RydG91bCgoY29u
c3QgY2hhciAqKSBuLCBlLCBiKQpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2xpYi9saWJ0YXNuMS9s
aWIvcGFyc2VyX2F1eC5jIGIvZ3J1Yi1jb3JlL2xpYi9saWJ0YXNuMS9saWIvcGFyc2VyX2F1eC5j
CmluZGV4IGMwNWJkMjMzOS4uZTRlNGMwNTU2IDEwMDY0NAotLS0gYS9ncnViLWNvcmUvbGliL2xp
YnRhc24xL2xpYi9wYXJzZXJfYXV4LmMKKysrIGIvZ3J1Yi1jb3JlL2xpYi9saWJ0YXNuMS9saWIv
cGFyc2VyX2F1eC5jCkBAIC02MzIsNyArNjMyLDcgQEAgX2FzbjFfbHRvc3RyIChpbnQ2NF90IHYs
IGNoYXIgc3RyW0xUT1NUUl9NQVhfU0laRV0pCiAgIGNvdW50ID0gMDsKICAgZG8KICAgICB7Ci0g
ICAgICBkID0gdmFsIC8gMTA7CisgICAgICBkID0gZ3J1Yl9kaXZtb2Q2NCh2YWwsIDEwLCBOVUxM
KTsKICAgICAgIHIgPSB2YWwgLSBkICogMTA7CiAgICAgICB0ZW1wW3N0YXJ0ICsgY291bnRdID0g
JzAnICsgKGNoYXIpIHI7CiAgICAgICBjb3VudCsrOwpkaWZmIC0tZ2l0IGEvaW5jbHVkZS9ncnVi
L2xpYnRhc24xLmggYi9pbmNsdWRlL2dydWIvbGlidGFzbjEuaAppbmRleCAwNThhYjI3YjAuLjdk
NjRiNmFiNyAxMDA2NDQKLS0tIGEvaW5jbHVkZS9ncnViL2xpYnRhc24xLmgKKysrIGIvaW5jbHVk
ZS9ncnViL2xpYnRhc24xLmgKQEAgLTU0LDkgKzU0LDggQEAKICMgIGRlZmluZSBfX0xJQlRBU04x
X1BVUkVfXwogIyBlbmRpZgogCi0jIGluY2x1ZGUgPHN5cy90eXBlcy5oPgotIyBpbmNsdWRlIDx0
aW1lLmg+Ci0jIGluY2x1ZGUgPHN0ZGlvLmg+CQkvKiBmb3IgRklMRSogKi8KKyMgaW5jbHVkZSA8
Z3J1Yi90eXBlcy5oPgorIyBpbmNsdWRlIDxncnViL3RpbWUuaD4KIAogIyBpZmRlZiBfX2NwbHVz
cGx1cwogZXh0ZXJuICJDIgotLSAKMi4zNS4zCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBn
bnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
