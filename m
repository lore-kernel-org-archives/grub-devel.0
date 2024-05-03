Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id BEBBEC25B4F
	for <grub-devel@archiver.kernel.org>; Fri,  3 May 2024 06:49:50 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1s2mji-0007vJ-5O; Fri, 03 May 2024 02:49:38 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1s2mjM-0007se-68
 for grub-devel@gnu.org; Fri, 03 May 2024 02:49:19 -0400
Received: from mail-lj1-x22b.google.com ([2a00:1450:4864:20::22b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1s2mjK-0003ze-3r
 for grub-devel@gnu.org; Fri, 03 May 2024 02:49:15 -0400
Received: by mail-lj1-x22b.google.com with SMTP id
 38308e7fff4ca-2db7c6b5598so112874691fa.1
 for <grub-devel@gnu.org>; Thu, 02 May 2024 23:49:13 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1714718951; x=1715323751; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=XZeNRdBQHvQwItbanuU1ZE2X87ghyOZO3IoG+HpXz8Q=;
 b=LOGqGyc989+UltDS/ygR920wcZt8QLaOoD2r/phjqpnEzwTzfQMLl9SUf3O1GuAyYi
 Wbzd4TcZTb/TCXl5xJdsYZs13K9nDI8mpr65/8fS/M8ksxaaIRhUDl5s47Olkzv8IsYv
 qWoQXmhTHG5sLEsndWy6Tc7oSlWdtVd0RyuAOckZG1cZ0yotG/yRTbR7HZNTZtjqh9gC
 x//NbznrM4+1fD3z6c1AbEM0i7vWyAjaNIs3aKHW8gqWOJc0CjA+KwB8mCa8IZwWIcsG
 pKinADaZ8OQbFk275rILMjfA5yeSsFTi7lVdy3ax4IpF4Qg005AejfLXiIl5YZgvNZPR
 QgDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1714718951; x=1715323751;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=XZeNRdBQHvQwItbanuU1ZE2X87ghyOZO3IoG+HpXz8Q=;
 b=ZqawCXXN4UALd9FrgNWs+1qwptE3AdOMSsQl1rcBPqCvRkgve0aFMEyv40h/IWcs2r
 JrgKELxg6VGTbDq7/ZQErWoWKuJwlFsi0qqka9syJmtdJkuBQGRPBKOUY+PBwM3dNafD
 mEgGD17tT6ZgnqZw6+u9pwMxNck3eF6ASi1jmzl6JlPT3kSMrxm1GaaEWjyQY1I3WUeM
 eJMOtpzSmYcmJItQ+W7TG23yE532JdVHQACnDb8fi6mMPuvXJn8SdKc3conxlXpThDXT
 yw/Yrxrj8dYUfGL+1pYiDTgzZNofkG6GLsAJPGWZp4sFTQr+grkWnRdph/ut0mHkmre2
 ssjQ==
X-Gm-Message-State: AOJu0Yxbe5DSJCJZxF3+NecIS/1hZYnz5hHS+txSZzCh3U85Wx/QQ0d/
 BzCqk8eU5ir+d8fzBEbpdrbvHmX0ga1hirLjdajEWPMJh5IpIKx2Ct41GZrFsj7Yn3AzDwyQWZk
 6
X-Google-Smtp-Source: AGHT+IEYr6nSmO81EgQckj6qk01KyMyBMrNOenoUdpueyJo8AVAGd++D08U+Ng4wphnUbsL+8nXGJQ==
X-Received: by 2002:a05:651c:97:b0:2e2:b61:aa97 with SMTP id
 23-20020a05651c009700b002e20b61aa97mr1035509ljq.48.1714718951176; 
 Thu, 02 May 2024 23:49:11 -0700 (PDT)
Received: from localhost (111-240-150-218.dynamic-ip.hinet.net.
 [111.240.150.218]) by smtp.gmail.com with ESMTPSA id
 s11-20020a170902ea0b00b001e3e081d07esm2498508plg.179.2024.05.02.23.49.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 02 May 2024 23:49:10 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v14 04/20] libtasn1: changes for grub compatibility
Date: Fri,  3 May 2024 14:48:40 +0800
Message-Id: <20240503064856.840-5-glin@suse.com>
X-Mailer: git-send-email 2.35.3
In-Reply-To: <20240503064856.840-1-glin@suse.com>
References: <20240503064856.840-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: permerror client-ip=2a00:1450:4864:20::22b;
 envelope-from=glin@suse.com; helo=mail-lj1-x22b.google.com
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
YXJ5IExpbiA8Z2xpbkBzdXNlLmNvbT4KUmV2aWV3ZWQtYnk6IFN0ZWZhbiBCZXJnZXIgPHN0ZWZh
bmJAbGludXguaWJtLmNvbT4KLS0tCiBncnViLWNvcmUvbGliL2xpYnRhc24xL2xpYi9kZWNvZGlu
Zy5jICAgfCA4ICsrKystLS0tCiBncnViLWNvcmUvbGliL2xpYnRhc24xL2xpYi9lbGVtZW50LmMg
ICAgfCAyICstCiBncnViLWNvcmUvbGliL2xpYnRhc24xL2xpYi9nc3RyLmMgICAgICAgfCAyICst
CiBncnViLWNvcmUvbGliL2xpYnRhc24xL2xpYi9pbnQuaCAgICAgICAgfCAzICstLQogZ3J1Yi1j
b3JlL2xpYi9saWJ0YXNuMS9saWIvcGFyc2VyX2F1eC5jIHwgMiArLQogaW5jbHVkZS9ncnViL2xp
YnRhc24xLmggICAgICAgICAgICAgICAgIHwgNSArKy0tLQogNiBmaWxlcyBjaGFuZ2VkLCAxMCBp
bnNlcnRpb25zKCspLCAxMiBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQgYS9ncnViLWNvcmUvbGli
L2xpYnRhc24xL2xpYi9kZWNvZGluZy5jIGIvZ3J1Yi1jb3JlL2xpYi9saWJ0YXNuMS9saWIvZGVj
b2RpbmcuYwppbmRleCBiZjljYjEzYWMuLjUxODU5ZmUzNiAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3Jl
L2xpYi9saWJ0YXNuMS9saWIvZGVjb2RpbmcuYworKysgYi9ncnViLWNvcmUvbGliL2xpYnRhc24x
L2xpYi9kZWNvZGluZy5jCkBAIC0yMDE2LDggKzIwMTYsOCBAQCBhc24xX2V4cGFuZF9vY3RldF9z
dHJpbmcgKGFzbjFfbm9kZV9jb25zdCBkZWZpbml0aW9ucywgYXNuMV9ub2RlICogZWxlbWVudCwK
IAkgIChwMi0+dHlwZSAmIENPTlNUX0FTU0lHTikpCiAJewogCSAgc3RyY3B5IChuYW1lLCBkZWZp
bml0aW9ucy0+bmFtZSk7Ci0JICBzdHJjYXQgKG5hbWUsICIuIik7Ci0JICBzdHJjYXQgKG5hbWUs
IHAyLT5uYW1lKTsKKwkgIF9hc24xX3N0cl9jYXQgKG5hbWUsIHNpemVvZiAobmFtZSksICIuIik7
CisJICBfYXNuMV9zdHJfY2F0IChuYW1lLCBzaXplb2YgKG5hbWUpLCBwMi0+bmFtZSk7CiAKIAkg
IGxlbiA9IHNpemVvZiAodmFsdWUpOwogCSAgcmVzdWx0ID0gYXNuMV9yZWFkX3ZhbHVlIChkZWZp
bml0aW9ucywgbmFtZSwgdmFsdWUsICZsZW4pOwpAQCAtMjAzNCw4ICsyMDM0LDggQEAgYXNuMV9l
eHBhbmRfb2N0ZXRfc3RyaW5nIChhc24xX25vZGVfY29uc3QgZGVmaW5pdGlvbnMsIGFzbjFfbm9k
ZSAqIGVsZW1lbnQsCiAJICAgICAgaWYgKHAyKQogCQl7CiAJCSAgc3RyY3B5IChuYW1lLCBkZWZp
bml0aW9ucy0+bmFtZSk7Ci0JCSAgc3RyY2F0IChuYW1lLCAiLiIpOwotCQkgIHN0cmNhdCAobmFt
ZSwgcDItPm5hbWUpOworCQkgIF9hc24xX3N0cl9jYXQgKG5hbWUsIHNpemVvZiAobmFtZSksICIu
Iik7CisJCSAgX2FzbjFfc3RyX2NhdCAobmFtZSwgc2l6ZW9mIChuYW1lKSwgcDItPm5hbWUpOwog
CiAJCSAgcmVzdWx0ID0gYXNuMV9jcmVhdGVfZWxlbWVudCAoZGVmaW5pdGlvbnMsIG5hbWUsICZh
dXgpOwogCQkgIGlmIChyZXN1bHQgPT0gQVNOMV9TVUNDRVNTKQpkaWZmIC0tZ2l0IGEvZ3J1Yi1j
b3JlL2xpYi9saWJ0YXNuMS9saWIvZWxlbWVudC5jIGIvZ3J1Yi1jb3JlL2xpYi9saWJ0YXNuMS9s
aWIvZWxlbWVudC5jCmluZGV4IGJjNGMzYzhkNy4uODY5NGZlY2I5IDEwMDY0NAotLS0gYS9ncnVi
LWNvcmUvbGliL2xpYnRhc24xL2xpYi9lbGVtZW50LmMKKysrIGIvZ3J1Yi1jb3JlL2xpYi9saWJ0
YXNuMS9saWIvZWxlbWVudC5jCkBAIC02ODgsNyArNjg4LDcgQEAgYXNuMV93cml0ZV92YWx1ZSAo
YXNuMV9ub2RlIG5vZGVfcm9vdCwgY29uc3QgY2hhciAqbmFtZSwKICAgICAgICAgICAgICAgICBy
ZXR1cm4gQVNOMV9NRU1fRVJST1I7IFwKICAgICAgICAgfSBlbHNlIHsgXAogICAgICAgICAgICAg
ICAgIC8qIHRoaXMgc3RyY2F0IGlzIGNoZWNrZWQgKi8gXAotICAgICAgICAgICAgICAgIGlmIChw
dHIpIF9hc24xX3N0cmNhdCAocHRyLCBkYXRhKTsgXAorICAgICAgICAgICAgICAgIGlmIChwdHIp
IF9hc24xX3N0cl9jYXQgKChjaGFyICopcHRyLCBwdHJfc2l6ZSwgKGNvbnN0IGNoYXIgKilkYXRh
KTsgXAogICAgICAgICB9CiAKIC8qKgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2xpYi9saWJ0YXNu
MS9saWIvZ3N0ci5jIGIvZ3J1Yi1jb3JlL2xpYi9saWJ0YXNuMS9saWIvZ3N0ci5jCmluZGV4IGVl
ZjQxOTU1NC4uYTljMTZmNWQzIDEwMDY0NAotLS0gYS9ncnViLWNvcmUvbGliL2xpYnRhc24xL2xp
Yi9nc3RyLmMKKysrIGIvZ3J1Yi1jb3JlL2xpYi9saWJ0YXNuMS9saWIvZ3N0ci5jCkBAIC0zNiw3
ICszNiw3IEBAIF9hc24xX3N0cl9jYXQgKGNoYXIgKmRlc3QsIHNpemVfdCBkZXN0X3RvdF9zaXpl
LCBjb25zdCBjaGFyICpzcmMpCiAKICAgaWYgKGRlc3RfdG90X3NpemUgLSBkZXN0X3NpemUgPiBz
dHJfc2l6ZSkKICAgICB7Ci0gICAgICBzdHJjYXQgKGRlc3QsIHNyYyk7CisgICAgICBzdHJjcHkg
KGRlc3QgKyBkZXN0X3NpemUsIHNyYyk7CiAgICAgfQogICBlbHNlCiAgICAgewpkaWZmIC0tZ2l0
IGEvZ3J1Yi1jb3JlL2xpYi9saWJ0YXNuMS9saWIvaW50LmggYi9ncnViLWNvcmUvbGliL2xpYnRh
c24xL2xpYi9pbnQuaAppbmRleCBkOTRkNTFjOGMuLjc0MDljNzY1NSAxMDA2NDQKLS0tIGEvZ3J1
Yi1jb3JlL2xpYi9saWJ0YXNuMS9saWIvaW50LmgKKysrIGIvZ3J1Yi1jb3JlL2xpYi9saWJ0YXNu
MS9saWIvaW50LmgKQEAgLTM1LDcgKzM1LDcgQEAKICMgIGluY2x1ZGUgPHN5cy90eXBlcy5oPgog
IyBlbmRpZgogCi0jIGluY2x1ZGUgPGxpYnRhc24xLmg+CisjIGluY2x1ZGUgImdydWIvbGlidGFz
bjEuaCIKIAogIyBkZWZpbmUgQVNOMV9TTUFMTF9WQUxVRV9TSVpFIDE2CiAKQEAgLTExNSw3ICsx
MTUsNiBAQCBleHRlcm4gY29uc3QgdGFnX2FuZF9jbGFzc19zdCBfYXNuMV90YWdzW107CiAjIGRl
ZmluZSBfYXNuMV9zdHJ0b3VsKG4sZSxiKSBzdHJ0b3VsKChjb25zdCBjaGFyICopIG4sIGUsIGIp
CiAjIGRlZmluZSBfYXNuMV9zdHJjbXAoYSxiKSBzdHJjbXAoKGNvbnN0IGNoYXIgKilhLCAoY29u
c3QgY2hhciAqKWIpCiAjIGRlZmluZSBfYXNuMV9zdHJjcHkoYSxiKSBzdHJjcHkoKGNoYXIgKilh
LCAoY29uc3QgY2hhciAqKWIpCi0jIGRlZmluZSBfYXNuMV9zdHJjYXQoYSxiKSBzdHJjYXQoKGNo
YXIgKilhLCAoY29uc3QgY2hhciAqKWIpCiAKICMgaWYgU0laRU9GX1VOU0lHTkVEX0xPTkdfSU5U
ID09IDgKICMgIGRlZmluZSBfYXNuMV9zdHJ0b3U2NChuLGUsYikgc3RydG91bCgoY29uc3QgY2hh
ciAqKSBuLCBlLCBiKQpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2xpYi9saWJ0YXNuMS9saWIvcGFy
c2VyX2F1eC5jIGIvZ3J1Yi1jb3JlL2xpYi9saWJ0YXNuMS9saWIvcGFyc2VyX2F1eC5jCmluZGV4
IGMwNWJkMjMzOS4uZTRlNGMwNTU2IDEwMDY0NAotLS0gYS9ncnViLWNvcmUvbGliL2xpYnRhc24x
L2xpYi9wYXJzZXJfYXV4LmMKKysrIGIvZ3J1Yi1jb3JlL2xpYi9saWJ0YXNuMS9saWIvcGFyc2Vy
X2F1eC5jCkBAIC02MzIsNyArNjMyLDcgQEAgX2FzbjFfbHRvc3RyIChpbnQ2NF90IHYsIGNoYXIg
c3RyW0xUT1NUUl9NQVhfU0laRV0pCiAgIGNvdW50ID0gMDsKICAgZG8KICAgICB7Ci0gICAgICBk
ID0gdmFsIC8gMTA7CisgICAgICBkID0gZ3J1Yl9kaXZtb2Q2NCh2YWwsIDEwLCBOVUxMKTsKICAg
ICAgIHIgPSB2YWwgLSBkICogMTA7CiAgICAgICB0ZW1wW3N0YXJ0ICsgY291bnRdID0gJzAnICsg
KGNoYXIpIHI7CiAgICAgICBjb3VudCsrOwpkaWZmIC0tZ2l0IGEvaW5jbHVkZS9ncnViL2xpYnRh
c24xLmggYi9pbmNsdWRlL2dydWIvbGlidGFzbjEuaAppbmRleCAwNThhYjI3YjAuLjdkNjRiNmFi
NyAxMDA2NDQKLS0tIGEvaW5jbHVkZS9ncnViL2xpYnRhc24xLmgKKysrIGIvaW5jbHVkZS9ncnVi
L2xpYnRhc24xLmgKQEAgLTU0LDkgKzU0LDggQEAKICMgIGRlZmluZSBfX0xJQlRBU04xX1BVUkVf
XwogIyBlbmRpZgogCi0jIGluY2x1ZGUgPHN5cy90eXBlcy5oPgotIyBpbmNsdWRlIDx0aW1lLmg+
Ci0jIGluY2x1ZGUgPHN0ZGlvLmg+CQkvKiBmb3IgRklMRSogKi8KKyMgaW5jbHVkZSA8Z3J1Yi90
eXBlcy5oPgorIyBpbmNsdWRlIDxncnViL3RpbWUuaD4KIAogIyBpZmRlZiBfX2NwbHVzcGx1cwog
ZXh0ZXJuICJDIgotLSAKMi4zNS4zCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3Jn
Cmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
