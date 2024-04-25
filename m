Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B56A3C10F15
	for <grub-devel@archiver.kernel.org>; Thu, 25 Apr 2024 08:03:38 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rzu3t-00054H-BG; Thu, 25 Apr 2024 04:02:33 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1rzu3p-000530-29
 for grub-devel@gnu.org; Thu, 25 Apr 2024 04:02:29 -0400
Received: from mail-lj1-x234.google.com ([2a00:1450:4864:20::234])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1rzu3l-0003Co-Pz
 for grub-devel@gnu.org; Thu, 25 Apr 2024 04:02:28 -0400
Received: by mail-lj1-x234.google.com with SMTP id
 38308e7fff4ca-2d87660d5c9so6939871fa.2
 for <grub-devel@gnu.org>; Thu, 25 Apr 2024 01:02:25 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1714032143; x=1714636943; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=uvh2g6k6Ad51ThLRoQExkNqquXoVd9F+k3nsujhOvT0=;
 b=aHdwQlZisREmk+6iET0tqnH8JsqGU5fBo91qS+pCf+KLow36gd2EJYcmGsxM0JPZ14
 GvbRM08pBUwjmrKx2+dBrw/1ISkvPLn9D0JU/IeF34g4KRD7kX/vJpwEtBbeR6fGOWfH
 k/0ewKz01Ka723cOvTrW/+YjwFXkRerQJR+56c1LA7zKgH9OveRMBpV8kPqfoN2k28/S
 yJbXQEzUCxvqvAXBPThOFS5P/qmCSduWwWXZLKcm7QRGf2O5B49r3xhnxrQhO0trq4Z0
 b9SnRsrUmVZJuJqp+QlZZbBCeq0L6lISmjxidoQHQE3jD2YZwoi38B6ftQdReDUmC8DM
 ZAUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1714032143; x=1714636943;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=uvh2g6k6Ad51ThLRoQExkNqquXoVd9F+k3nsujhOvT0=;
 b=EXMSdKyS0gUNSxm406SV5UbJTKTdxHNo/zdcEp3REBcxdyibBShpUh63WReeQSJ/eQ
 K36g5hrcfXdQYEu7c00MS8VS2bKyF8hb0EbPJwcKJJVBET61mo+xqZ2Mh4vWBq5dD2Dg
 f6XvN+rrIncqp3e3+tETaIcVRQrW3jiPR967BnSrmNA2/H690AG0MEb+vlBxlMZ0DEVQ
 79LAnNWtFHVHhb9ke4kmuth7Zz6R+vnn/la0RCd8ha1zVBW5UKU8anSKQDAV+lPXPkEK
 e77evmlzuLM6eQ9w+3RAWUID4lzuM9abPVOMV+RTPsdcJz4lpPDy/4I+CD5MlRIitMIK
 nR1w==
X-Gm-Message-State: AOJu0YwkkDJFCfAveOrUcVT3fMfeBkq1rw30hG+EHTufBhZyAUHqNrAo
 sdxTmzzdzDWbisKeVXtyWFD2R4YTtF+lmWN+ZOSKnUJioxoipQr0P5s5obkZKycTUJ5p2RaLcNT
 Z
X-Google-Smtp-Source: AGHT+IGnm6c8t6dd9AsNh+p6RvjlM8qIz7oY9g0SFEHnm6yEO5LfK+c+PfWaVEt5ac88SDd5UfmIkA==
X-Received: by 2002:a2e:a692:0:b0:2d6:c252:27fa with SMTP id
 q18-20020a2ea692000000b002d6c25227famr3710473lje.37.1714032142953; 
 Thu, 25 Apr 2024 01:02:22 -0700 (PDT)
Received: from localhost (111-240-145-108.dynamic-ip.hinet.net.
 [111.240.145.108]) by smtp.gmail.com with ESMTPSA id
 h3-20020a170902680300b001e26c4823d0sm13398440plk.52.2024.04.25.01.02.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 25 Apr 2024 01:02:22 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v13 04/20] libtasn1: changes for grub compatibility
Date: Thu, 25 Apr 2024 16:01:50 +0800
Message-Id: <20240425080206.23902-5-glin@suse.com>
X-Mailer: git-send-email 2.35.3
In-Reply-To: <20240425080206.23902-1-glin@suse.com>
References: <20240425080206.23902-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: permerror client-ip=2a00:1450:4864:20::234;
 envelope-from=glin@suse.com; helo=mail-lj1-x234.google.com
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
From: Gary Lin via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Gary Lin <glin@suse.com>, Hernan Gatta <hegatta@linux.microsoft.com>,
 Daniel Axtens <dja@axtens.net>, Daniel Kiper <daniel.kiper@oracle.com>,
 shkhisti@microsoft.com, jaskaran.khurana@microsoft.com,
 christopher.co@microsoft.com, daniel.mihai@microsoft.com, jaredz@redhat.com,
 development@efficientek.com, jejb@linux.ibm.com, mchang@suse.com,
 patrick.colp@oracle.com, Stefan Berger <stefanb@linux.ibm.com>,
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
