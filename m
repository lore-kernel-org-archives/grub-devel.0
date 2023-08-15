Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E814CEB64DD
	for <grub-devel@archiver.kernel.org>; Tue, 15 Aug 2023 03:34:36 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qVkoz-0006xs-KW; Mon, 14 Aug 2023 23:34:17 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qVkow-0006wt-Lm
 for grub-devel@gnu.org; Mon, 14 Aug 2023 23:34:14 -0400
Received: from mail-vk1-xa36.google.com ([2607:f8b0:4864:20::a36])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qVkou-0002W8-DF
 for grub-devel@gnu.org; Mon, 14 Aug 2023 23:34:13 -0400
Received: by mail-vk1-xa36.google.com with SMTP id
 71dfb90a1353d-48716a02895so2120346e0c.3
 for <grub-devel@gnu.org>; Mon, 14 Aug 2023 20:34:11 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20221208.gappssmtp.com; s=20221208; t=1692070450;
 x=1692675250; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=4GXCHO24mQ8f9UQrQYR5JN18XxZa6uN8qlD2cilzIBw=;
 b=IhAi61G7EJJyeUxlt2+lkYqqVzTQIJME0uriYyoPQPOOGbG3IVNZI5wZULtpwyf44s
 mqsGtMuiHkhXV5ej3Pv/JMJqClCilgPZ0w8TfNJ/ZOgz5d0o/4Uwu5I8xPnZ+6mjnDBV
 iDyLxZhUuyQcpQf0GYTh3M0r+nLU/Fj3EQKp96MuH2elqohFRKehbbhzwDHlcURB8iQj
 R4n3iOtRZAAtLV8vvJJLptQoOXlcI1V6/KjTMzWefFwch1e3wf0SSg7m0J5e11ZxJTqw
 TwAFJwylYgAuEpUFg8elo8DGPJMxm4q7jnszpbSehnD7EcvyfSguI5HsgJlLbS4MFIQb
 FJcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1692070450; x=1692675250;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=4GXCHO24mQ8f9UQrQYR5JN18XxZa6uN8qlD2cilzIBw=;
 b=F75op8wvcn67bxsuWOZJY+eve2Hr4hz7oElcIg4ILQ/QsZvVAoHrJy+7bL412h/FRh
 7/p9AONiN/8ela483CkLKfZblh2VYU89yffmVnlCXIozSYix4yhpN1iUboaAEIlB6Wes
 gaDLM4EvfMcRzFYbn7QTag/cGnlRwL8f9YwiPLvHcPsjpUeGTcJNgyesbCC3J01BExm+
 BvfyBgQ0mjLl1ESo13Sl620vdmNzPhw/ZaOM8keUpdSMYNiYgN6niqVLzm02vhMpcxHH
 15J4j7P/XvJ2j5vMrJpB1iwmUF3sPly2S7bTyZfKyBJbhdKfNDe/l/zJwGuxE888pXD4
 qVJQ==
X-Gm-Message-State: AOJu0YwJPvA7COQn396Q6jJSCQo3KiuhRzbifJVkPe1obvO/eSFKg+8q
 oSOVN6SdxKMqUmNXn8fUMjxEQnwt7b+Cd/PslLE=
X-Google-Smtp-Source: AGHT+IFVHlNsQ3QuMD59rpyXdHKY+U6Ff+hIf26kr3BREO6Pp6fO3kN81CeHG9piFfB9jqtlj4ZMYg==
X-Received: by 2002:a1f:4148:0:b0:488:1c2e:234f with SMTP id
 o69-20020a1f4148000000b004881c2e234fmr309175vka.1.1692070450258; 
 Mon, 14 Aug 2023 20:34:10 -0700 (PDT)
Received: from localhost.localdomain ([37.218.244.249])
 by smtp.gmail.com with ESMTPSA id
 r3-20020a056122014300b0048782d3691dsm1775940vko.41.2023.08.14.20.34.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Aug 2023 20:34:09 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <dkiper@net-space.pl>
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PATCH 2/2] tests: Add serial_test
Date: Mon, 14 Aug 2023 22:33:52 -0500
Message-Id: <8f5a3fb38a75b3753fcb3999f55515bab487162c.1692070122.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1692070122.git.development@efficientek.com>
References: <cover.1692070122.git.development@efficientek.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::a36;
 envelope-from=development@efficientek.com; helo=mail-vk1-xa36.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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

VGhpcyB0ZXN0IGlzIG1lYW50IHRvIHRlc3Qgb3V0cHV0IHZpYSB2YXJpb3VzIHNlcmlhbCBkZXZp
Y2VzLiBDdXJyZW50bHksCm9ubHkgdGhlIFBDSSBzZXJpYWwgZGV2aWNlIGlzIHRlc3RlZC4KClNp
Z25lZC1vZmYtYnk6IEdsZW5uIFdhc2hidXJuIDxkZXZlbG9wbWVudEBlZmZpY2llbnRlay5jb20+
Ci0tLQogTWFrZWZpbGUudXRpbC5kZWYgICAgfCAgNiArKysrKwogdGVzdHMvc2VyaWFsX3Rlc3Qu
aW4gfCA1NSArKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKwogMiBm
aWxlcyBjaGFuZ2VkLCA2MSBpbnNlcnRpb25zKCspCiBjcmVhdGUgbW9kZSAxMDA2NDQgdGVzdHMv
c2VyaWFsX3Rlc3QuaW4KCmRpZmYgLS1naXQgYS9NYWtlZmlsZS51dGlsLmRlZiBiL01ha2VmaWxl
LnV0aWwuZGVmCmluZGV4IGE3Y2Y1MzExMTIyMS4uNDJiNjI4OGRjODA5IDEwMDY0NAotLS0gYS9N
YWtlZmlsZS51dGlsLmRlZgorKysgYi9NYWtlZmlsZS51dGlsLmRlZgpAQCAtMTEzMCw2ICsxMTMw
LDEyIEBAIHNjcmlwdCA9IHsKICAgY29tbW9uID0gdGVzdHMvbmV0Ym9vdF90ZXN0LmluOwogfTsK
IAorc2NyaXB0ID0geworICB0ZXN0Y2FzZSA9IG5vbm5hdGl2ZTsKKyAgbmFtZSA9IHNlcmlhbF90
ZXN0OworICBjb21tb24gPSB0ZXN0cy9zZXJpYWxfdGVzdC5pbjsKK307CisKIHNjcmlwdCA9IHsK
ICAgdGVzdGNhc2UgPSBub25uYXRpdmU7CiAgIG5hbWUgPSBwc2VyaWVzX3Rlc3Q7CmRpZmYgLS1n
aXQgYS90ZXN0cy9zZXJpYWxfdGVzdC5pbiBiL3Rlc3RzL3NlcmlhbF90ZXN0LmluCm5ldyBmaWxl
IG1vZGUgMTAwNjQ0CmluZGV4IDAwMDAwMDAwMDAwMC4uYjIzMzJmOTA0ZGYwCi0tLSAvZGV2L251
bGwKKysrIGIvdGVzdHMvc2VyaWFsX3Rlc3QuaW4KQEAgLTAsMCArMSw1NSBAQAorIyEgQEJVSUxE
X1NIRUJBTkdACisjIENvcHlyaWdodCAoQykgMjAyMyAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9u
LCBJbmMuCisjCisjIEdSVUIgaXMgZnJlZSBzb2Z0d2FyZTogeW91IGNhbiByZWRpc3RyaWJ1dGUg
aXQgYW5kL29yIG1vZGlmeQorIyBpdCB1bmRlciB0aGUgdGVybXMgb2YgdGhlIEdOVSBHZW5lcmFs
IFB1YmxpYyBMaWNlbnNlIGFzIHB1Ymxpc2hlZCBieQorIyB0aGUgRnJlZSBTb2Z0d2FyZSBGb3Vu
ZGF0aW9uLCBlaXRoZXIgdmVyc2lvbiAzIG9mIHRoZSBMaWNlbnNlLCBvcgorIyAoYXQgeW91ciBv
cHRpb24pIGFueSBsYXRlciB2ZXJzaW9uLgorIworIyBHUlVCIGlzIGRpc3RyaWJ1dGVkIGluIHRo
ZSBob3BlIHRoYXQgaXQgd2lsbCBiZSB1c2VmdWwsCisjIGJ1dCBXSVRIT1VUIEFOWSBXQVJSQU5U
WTsgd2l0aG91dCBldmVuIHRoZSBpbXBsaWVkIHdhcnJhbnR5IG9mCisjIE1FUkNIQU5UQUJJTElU
WSBvciBGSVRORVNTIEZPUiBBIFBBUlRJQ1VMQVIgUFVSUE9TRS4gIFNlZSB0aGUKKyMgR05VIEdl
bmVyYWwgUHVibGljIExpY2Vuc2UgZm9yIG1vcmUgZGV0YWlscy4KKyMKKyMgWW91IHNob3VsZCBo
YXZlIHJlY2VpdmVkIGEgY29weSBvZiB0aGUgR05VIEdlbmVyYWwgUHVibGljIExpY2Vuc2UKKyMg
YWxvbmcgd2l0aCBHUlVCLiAgSWYgbm90LCBzZWUgPGh0dHA6Ly93d3cuZ251Lm9yZy9saWNlbnNl
cy8+LgorCitzZXQgLWUKK2dydWJzaGVsbD1AYnVpbGRkaXJAL2dydWItc2hlbGwKKworLiAiQGJ1
aWxkZGlyQC9ncnViLWNvcmUvbW9kaW5mby5zaCIKKworY2FzZSAiJHtncnViX21vZGluZm9fdGFy
Z2V0X2NwdX0tJHtncnViX21vZGluZm9fcGxhdGZvcm19IiBpbgorICAgICMgUExBVEZPUk06IGVt
dSBpcyBkaWZmZXJlbnQKKyAgICAqLWVtdSkKKwlleGl0IDc3OzsKKyAgICAjIFBMQVRGT1JNOiBG
bGFzaCB0YXJnZXRzCisgICAgaTM4Ni1xZW11IHwgaTM4Ni1jb3JlYm9vdCB8IG1pcHMtcWVtdV9t
aXBzIHwgbWlwc2VsLXFlbXVfbWlwcykKKwlleGl0IDc3OzsKKyAgICAjIEZJWE1FOiBjdXJyZW50
bHkgZ3J1Yi1zaGVsbCB1c2VzIG9ubHkgLWtlcm5lbCBmb3IgbG9vbmdzb24KKyAgICBtaXBzZWwt
bG9vbmdzb24pCisJZXhpdCA3Nzs7CisgICAgIyBGSVhNRTogSG93IGRvIHdlIHNldHVwIHNlcmlh
bCBwb3J0cyBpbiBRRU1VIGZvciB0aGVzZSBwbGF0Zm9ybXM/CisgICAgKi1pZWVlMTI3NSkKKwll
eGl0IDc3OzsKK2VzYWMKKworIyBGaWd1cmUgb3V0IHRoZSBQQ0kgZGV2aWNlIElEIHRoYXQgdGhl
IHNlcmlhbCBkZXZpY2Ugd2lsbCBiZSBvbgorb3V0cHV0PSQoZWNobyB0ZXJtaW5hbF9vdXRwdXQg
fCAiJHtncnVic2hlbGx9IiAtLXFlbXUtb3B0cz0iLWRldmljZSBwY2ktc2VyaWFsIikKK1BDSUlE
PSQoZWNobyAiJG91dHB1dCIgfCBncmVwIC1vICJzZXJpYWxfcGNpLC4uOi4uXC4uIiB8IGN1dCAt
ZCwgLWYyKQorCitpZiBbIC16ICIkUENJSUQiIF07IHRoZW4KKyAgZWNobyAiRmFpbGVkIHRvIGZp
bmQgUUVNVSBzZXJpYWwgZGV2aWNlLiIgPiYyCisgIGVjaG8gIiR7b3V0cHV0fSIgPiYyCisgIGV4
aXQgOTkKK2ZpCisKKyMgVGVzdCBzZXJpYWwgb3V0cHV0IHZpYSBhbiBlbXVsYXRlZCBQQ0kgc2Vy
aWFsIGNhcmQuCitvdXRwdXQ9JChlY2hvICJ0ZXJtaW5hbF9vdXRwdXQ7IGhlbGxvIiB8IFwKKyAg
IiR7Z3J1YnNoZWxsfSIgLS1zZXJpYWw9InBjaSwke1BDSUlEfSIgXAorICAgIC0tcWVtdS1vcHRz
PSItY2hhcmRldiBmaWxlLHBhdGg9L2Rldi9zdGRvdXQsaWQ9c2VyMSAtZGV2aWNlIHBjaS1zZXJp
YWwsY2hhcmRldj1zZXIxIikKKwordj0kKGVjaG8gLWUgIiRvdXRwdXQiIHwgdGFpbCAtbjEpCitp
ZiBbICIkdiIgIT0gIkhlbGxvIFdvcmxkIiBdOyB0aGVuCisgICBleGl0IDEKK2ZpCi0tIAoyLjM0
LjEKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnVi
LWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUu
b3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
