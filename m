Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 24CA4C4167B
	for <grub-devel@archiver.kernel.org>; Wed, 29 Nov 2023 12:43:32 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1r8JuM-0004Oo-NR; Wed, 29 Nov 2023 07:43:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <julian.klode@canonical.com>)
 id 1r8JuL-0004OW-Im
 for grub-devel@gnu.org; Wed, 29 Nov 2023 07:43:13 -0500
Received: from smtp-relay-internal-1.canonical.com ([185.125.188.123])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <julian.klode@canonical.com>)
 id 1r8JuJ-0004Yw-EW
 for grub-devel@gnu.org; Wed, 29 Nov 2023 07:43:13 -0500
Received: from mail-ej1-f72.google.com (mail-ej1-f72.google.com
 [209.85.218.72])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id 1A06440332
 for <grub-devel@gnu.org>; Wed, 29 Nov 2023 12:43:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1701261788;
 bh=dMz8oDRlzX1+S/X9ki2vtS0tr9hRdQL0qXXOrWd7OW8=;
 h=From:To:Cc:Subject:Date:Message-Id:MIME-Version;
 b=JzClCV8lvR8TDSs1TIM7466UkSlg5EzSK1vY8el+pZ6bdYSvdl5qL2TNWRN4EWbvY
 5HJG0XvDW9p/2Tlz9Ds7LTvVa3ixIiiKdZncJA/WvlW95eET7Zf8UbycVMautTJzYy
 urcw8aHTSxK4Bq+pOCjcFGrHwBggiCu/dnGFouITiW1DMRFfuNLHRoXaVOpcfkvk/F
 9Jwf49zQVIO9Qv/lYSs841bSLOhP3d5qOOvLneMBwfrqttx5akSc9SAzl+5oVknbx+
 lcm9jvh7C+yEDw5nndkDN6PymkGdwfi8ffWCmXDJy4O17wYu0m48TwR7Y+3r75TCin
 mlW2ZvteQWlNQ==
Received: by mail-ej1-f72.google.com with SMTP id
 a640c23a62f3a-a0bdc9cefedso129269666b.1
 for <grub-devel@gnu.org>; Wed, 29 Nov 2023 04:43:08 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1701261787; x=1701866587;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=dMz8oDRlzX1+S/X9ki2vtS0tr9hRdQL0qXXOrWd7OW8=;
 b=KHagEmJMtznmSnCvI3H/GN+BKd6URHmxKNpMt9Ses7F2/dbS/7tdK2O1n5IH0iTzaK
 o5tiN3G8/nUVn7r64Blmg8Kkk2/iyYuv5GocFjWEyY2MTJk0jU88q8vj7UT/Yi5A8uW6
 ynO0Z0LHy7msVqVrDKduw3nedVFuGz6GFSHPTYrPIA1sFPL1xyRjsM62spWQFGw5hei3
 t8QlFnUbozxkUak+g0QmH7QerMNgIMOpQBtoI0n9zcHgexxGlZ6tRGlOvZ7t1e5b8by1
 XR92NoUu3GMXNppItntF1tVYSDTxZh8xOev4GsKEsPJKkZSWfhB1VKvxQlOHDYS3jH4O
 pfFw==
X-Gm-Message-State: AOJu0YymvER9eAO+xCeL9nJ1UOU7GrNKbCa92A6ui47lROBii8W5Nwe+
 +UUCNrGzrIzqFralnu6NpvRc9TcGUQSjDP8SHyHNP/mYmvaLLd4Szy+XTUc8iG6WJv6BDeqVa6r
 8/sT1An/WPr07Xnt5/Irrxlg0mit6nzTY2xfC
X-Received: by 2002:a17:906:74dc:b0:a17:89f4:72b2 with SMTP id
 z28-20020a17090674dc00b00a1789f472b2mr1232931ejl.25.1701261787208; 
 Wed, 29 Nov 2023 04:43:07 -0800 (PST)
X-Google-Smtp-Source: AGHT+IEO8vyyqN9H6EXh6GzDpZS+SsHGAie+DeXP2AhjAYfkUZlAFQnWcUCTx9alNMN7Knb82W1/pw==
X-Received: by 2002:a17:906:74dc:b0:a17:89f4:72b2 with SMTP id
 z28-20020a17090674dc00b00a1789f472b2mr1232913ejl.25.1701261786902; 
 Wed, 29 Nov 2023 04:43:06 -0800 (PST)
Received: from jak-t14-g3.. ([2a02:908:2812:7d20::ca91])
 by smtp.gmail.com with ESMTPSA id
 v10-20020a170906292a00b009be14e5cd54sm7847462ejd.57.2023.11.29.04.43.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 29 Nov 2023 04:43:06 -0800 (PST)
From: Julian Andres Klode <julian.klode@canonical.com>
To: grub-devel@gnu.org
Cc: Julian Andres Klode <julian.klode@canonical.com>,
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 Daniel Kiper <daniel.kiper@oracle.com>
Subject: [PATCH] templates: Reinstate unused version comparison functions w/
 warning
Date: Wed, 29 Nov 2023 13:42:55 +0100
Message-Id: <20231129124255.3819125-1-julian.klode@canonical.com>
X-Mailer: git-send-email 2.40.1
MIME-Version: 1.0
Received-SPF: pass client-ip=185.125.188.123;
 envelope-from=julian.klode@canonical.com;
 helo=smtp-relay-internal-1.canonical.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

UmV2ZXJ0ICJ0ZW1wbGF0ZXM6IFJlbW92ZSB1bnVzZWQgdmVyc2lvbiBjb21wYXJpc29uIGZ1bmN0
aW9ucyIKYW5kIGFkZCBhIHdhcm5pbmcgdG8gdGhlIGZ1bmN0aW9ucyB0aGF0IHRoZXkgYXJlIGRl
cHJlY2F0ZWQuCgpSZW1vdmluZyB0aGUgZnVuY3Rpb25zIGRpcmVjdGx5IGNhdXNlZCBhIGxvdCBv
ZiB1cGdyYWRlIGlzc3Vlcwp3LyBjdXN0b20gdXNlciBzY3JpcHRzIHRoYXQgY2FsbGVkIHRoZSBm
dW5jdGlvbnMuIEluIERlYmlhbiBhbmQKVWJ1bnR1LCBncnViLW1rY29uZmlnIGlzIGludm9rZWQg
YXMgYSBwb3N0LWluc3RhbGxhdGlvbiBzY3JpcHQKYW5kIHdvdWxkIGZhaWwsIGNhdXNpbmcgdXBn
cmFkZXMgdG8gZmFpbCBoYWxmd2F5IHRocm91Z2ggYW5kCnB1dHRpbmcgdGhlIHBhY2thZ2UgbWFu
YWdlciBpbnRvIGFuIGluY29uc2lzdGVudCBzdGF0ZS4KClRoaXMgcmV2ZXJ0cyBjb21taXQgYTc5
YzU2N2Y2YjU4MjBhODc5NWMyNzNhOWVhYWJkMDZhMWY5MmIyOS4KCkNjOiBNYXRoaWV1IERlc25v
eWVycyA8bWF0aGlldS5kZXNub3llcnNAZWZmaWNpb3MuY29tPgpDYzogRGFuaWVsIEtpcGVyIDxk
YW5pZWwua2lwZXJAb3JhY2xlLmNvbT4KLS0tCiB1dGlsL2dydWItbWtjb25maWdfbGliLmluIHwg
NTQgKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrCiAxIGZpbGUgY2hhbmdl
ZCwgNTQgaW5zZXJ0aW9ucygrKQoKZGlmZiAtLWdpdCBhL3V0aWwvZ3J1Yi1ta2NvbmZpZ19saWIu
aW4gYi91dGlsL2dydWItbWtjb25maWdfbGliLmluCmluZGV4IDA4OTUzMjg3Yy4uNDk0M2ZmNjM1
IDEwMDY0NAotLS0gYS91dGlsL2dydWItbWtjb25maWdfbGliLmluCisrKyBiL3V0aWwvZ3J1Yi1t
a2NvbmZpZ19saWIuaW4KQEAgLTI0NCw2ICsyNDQsNjAgQEAgZ3J1Yl9tb3ZlX3RvX2Zyb250ICgp
CiAgIGRvbmUKIH0KIAordmVyc2lvbl90ZXN0X251bWVyaWMgKCkKK3sKKyAgZ3J1Yl93YXJuICJ2
ZXJzaW9uX3Rlc3RfbnVtZXJpYygpIGlzIGRlcHJlY2F0ZWQuICBVc2UgdmVyc2lvbl9zb3J0KCkg
aW5zdGVhZC4iCisgIHZlcnNpb25fdGVzdF9udW1lcmljX2E9IiQxIgorICB2ZXJzaW9uX3Rlc3Rf
bnVtZXJpY19jbXA9IiQyIgorICB2ZXJzaW9uX3Rlc3RfbnVtZXJpY19iPSIkMyIKKyAgaWYgWyAi
JHZlcnNpb25fdGVzdF9udW1lcmljX2EiID0gIiR2ZXJzaW9uX3Rlc3RfbnVtZXJpY19iIiBdIDsg
dGhlbgorICAgIGNhc2UgIiR2ZXJzaW9uX3Rlc3RfbnVtZXJpY19jbXAiIGluCisgICAgICBnZXxl
cXxsZSkgcmV0dXJuIDAgOzsKKyAgICAgIGd0fGx0KSByZXR1cm4gMSA7OworICAgIGVzYWMKKyAg
ZmkKKyAgaWYgWyAiJHZlcnNpb25fdGVzdF9udW1lcmljX2NtcCIgPSAibHQiIF0gOyB0aGVuCisg
ICAgdmVyc2lvbl90ZXN0X251bWVyaWNfYz0iJHZlcnNpb25fdGVzdF9udW1lcmljX2EiCisgICAg
dmVyc2lvbl90ZXN0X251bWVyaWNfYT0iJHZlcnNpb25fdGVzdF9udW1lcmljX2IiCisgICAgdmVy
c2lvbl90ZXN0X251bWVyaWNfYj0iJHZlcnNpb25fdGVzdF9udW1lcmljX2MiCisgIGZpCisgIGlm
IChlY2hvICIkdmVyc2lvbl90ZXN0X251bWVyaWNfYSIgOyBlY2hvICIkdmVyc2lvbl90ZXN0X251
bWVyaWNfYiIpIHwgdmVyc2lvbl9zb3J0IHwgaGVhZCAtbiAxIHwgZ3JlcCAtcXggIiR2ZXJzaW9u
X3Rlc3RfbnVtZXJpY19iIiA7IHRoZW4KKyAgICByZXR1cm4gMAorICBlbHNlCisgICAgcmV0dXJu
IDEKKyAgZmkKK30KKwordmVyc2lvbl90ZXN0X2d0ICgpCit7CisgIGdydWJfd2FybiAidmVyc2lv
bl90ZXN0X2d0KCkgaXMgZGVwcmVjYXRlZC4gIFVzZSB2ZXJzaW9uX3NvcnQoKSBpbnN0ZWFkLiIK
KyAgdmVyc2lvbl90ZXN0X2d0X2E9ImBlY2hvICIkMSIgfCBzZWQgLWUgInMvW14tXSotLy8iYCIK
KyAgdmVyc2lvbl90ZXN0X2d0X2I9ImBlY2hvICIkMiIgfCBzZWQgLWUgInMvW14tXSotLy8iYCIK
KyAgdmVyc2lvbl90ZXN0X2d0X2NtcD1ndAorICBpZiBbICJ4JHZlcnNpb25fdGVzdF9ndF9iIiA9
ICJ4IiBdIDsgdGhlbgorICAgIHJldHVybiAwCisgIGZpCisgIGNhc2UgIiR2ZXJzaW9uX3Rlc3Rf
Z3RfYTokdmVyc2lvbl90ZXN0X2d0X2IiIGluCisgICAgKi5vbGQ6Ki5vbGQpIDs7CisgICAgKi5v
bGQ6KikgdmVyc2lvbl90ZXN0X2d0X2E9ImBlY2hvICIkdmVyc2lvbl90ZXN0X2d0X2EiIHwgc2Vk
IC1lICdzL1wub2xkJC8vJ2AiIDsgdmVyc2lvbl90ZXN0X2d0X2NtcD1ndCA7OworICAgICo6Ki5v
bGQpIHZlcnNpb25fdGVzdF9ndF9iPSJgZWNobyAiJHZlcnNpb25fdGVzdF9ndF9iIiB8IHNlZCAt
ZSAncy9cLm9sZCQvLydgIiA7IHZlcnNpb25fdGVzdF9ndF9jbXA9Z2UgOzsKKyAgZXNhYworICB2
ZXJzaW9uX3Rlc3RfbnVtZXJpYyAiJHZlcnNpb25fdGVzdF9ndF9hIiAiJHZlcnNpb25fdGVzdF9n
dF9jbXAiICIkdmVyc2lvbl90ZXN0X2d0X2IiCisgIHJldHVybiAiJD8iCit9CisKK3ZlcnNpb25f
ZmluZF9sYXRlc3QgKCkKK3sKKyAgZ3J1Yl93YXJuICJ2ZXJzaW9uX2ZpbmRfbGF0ZXN0KCkgaXMg
ZGVwcmVjYXRlZC4gIFVzZSB2ZXJzaW9uX3NvcnQoKSBpbnN0ZWFkLiIKKyAgdmVyc2lvbl9maW5k
X2xhdGVzdF9hPSIiCisgIGZvciBpIGluICIkQCIgOyBkbworICAgIGlmIHZlcnNpb25fdGVzdF9n
dCAiJGkiICIkdmVyc2lvbl9maW5kX2xhdGVzdF9hIiA7IHRoZW4KKyAgICAgIHZlcnNpb25fZmlu
ZF9sYXRlc3RfYT0iJGkiCisgICAgZmkKKyAgZG9uZQorICBlY2hvICIkdmVyc2lvbl9maW5kX2xh
dGVzdF9hIgorfQorCiAjIE9uZSBsYXllciBvZiBxdW90YXRpb24gaXMgZWF0ZW4gYnkgIiIgYW5k
IHRoZSBzZWNvbmQgYnkgc2VkOyBzbyB0aGlzIHR1cm5zCiAjICcgaW50byBcJy4KIGdydWJfcXVv
dGUgKCkgewotLSAKMi40MC4xCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0
dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
