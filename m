Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 1351ACE7AF4
	for <grub-devel@archiver.kernel.org>; Fri,  6 Sep 2024 09:13:13 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1smV10-0005S6-Jq; Fri, 06 Sep 2024 05:12:26 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1smV0z-0005Jv-1x
 for grub-devel@gnu.org; Fri, 06 Sep 2024 05:12:25 -0400
Received: from mail-wr1-x443.google.com ([2a00:1450:4864:20::443])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1smV0w-0002kI-Pe
 for grub-devel@gnu.org; Fri, 06 Sep 2024 05:12:24 -0400
Received: by mail-wr1-x443.google.com with SMTP id
 ffacd0b85a97d-374c1963cb6so987239f8f.3
 for <grub-devel@gnu.org>; Fri, 06 Sep 2024 02:12:22 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1725613941; x=1726218741; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=Lv3r7HopJn5xxX+huFhr63VaFetgskQc1D1sLSP5d8I=;
 b=K01qtRozYziBsyT0MavL1+Q+HZl02o7AhK0mW2U5B1AmWbTJXm5T/dzvR2laztQlUX
 izsEsSt9URPMyXFWekltNKEiKfIkVcY9CbkFkATPtdLrFhjxzWiHgqWFLVkM1FwTIIYD
 Galz0QNH9EmQZInLymdKtcH4gWLLrMwrYm9plMTNJEuj7kx04NOVVmUAfdPsXWilxNaj
 QsT5nHC7zJyGfgVCfwIt/YD0hgvSVWz0lzo48N68/NbMBLU5nHBLtvXCPQtB5LZ79FnZ
 OcPN5GfbcMcVlC1lnTUdnUmeQeKFGd2uFd0j13Li3hIA8mMqtXnM2sGoKFRoAuzyQQLs
 1CTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1725613941; x=1726218741;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=Lv3r7HopJn5xxX+huFhr63VaFetgskQc1D1sLSP5d8I=;
 b=bvebFl2hgfFEtTIPWpNza3+snXiTU5qoV5gWahdVuO+NDKGgCyx9Jiimu03ev8tOSU
 3rsap0a+fLMZ4xqBEU++cxOf5bUf4vjtOYyuMOkEasHT4aV1GnL4/M9PmK3NSXLbKHyr
 +n7g58XSaxNslF4Y4NxaS02GhTX9GrBjAY/cqM3X3/uzrjz8cjgA0KUFReJ8FM1Njd+G
 ZuSnu1GIclLfWMp/HVQ9CCwCgu4vLJ1UACoPq2HVy6dyX5m14EmdGRBk7xGB6i8KHiIE
 P0dZTkoczb1+/0Ngj/BVZ0AjB8CE/YH/hCMIkipQeIzvh1nSZVWUq6qVJ0W0CMolq8U3
 D0wA==
X-Gm-Message-State: AOJu0YyoeBdFZ7YpBU67VZFDAQNAdupAcj4l2HPGP6xJQTFCydgvRehp
 xcmb+HDO/rsZAaeiWhccBgJTwC01T7Y99hY1I+AR/4VXYB6safqznDvr48CvMziZET1Wz8ficOH
 n2ikjMQ==
X-Google-Smtp-Source: AGHT+IF+cl+VqUidKwhj9CHxD0AKACZvwRSac8HPcR14pbBrFpt+VwspMkFCz8kfn33bflFvn8Gxkw==
X-Received: by 2002:a5d:4b47:0:b0:374:c56c:fbb4 with SMTP id
 ffacd0b85a97d-378895c9ee0mr1196852f8f.22.1725613940919; 
 Fri, 06 Sep 2024 02:12:20 -0700 (PDT)
Received: from localhost (111-240-140-134.dynamic-ip.hinet.net.
 [111.240.140.134]) by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-71778599697sm4405138b3a.152.2024.09.06.02.12.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 06 Sep 2024 02:12:20 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v19 17/33] libtasn1: Add the documentation
Date: Fri,  6 Sep 2024 17:11:09 +0800
Message-Id: <20240906091125.11570-18-glin@suse.com>
X-Mailer: git-send-email 2.35.3
In-Reply-To: <20240906091125.11570-1-glin@suse.com>
References: <20240906091125.11570-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::443;
 envelope-from=glin@suse.com; helo=mail-wr1-x443.google.com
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
Cc: Gary Lin <glin@suse.com>, Daniel Kiper <daniel.kiper@oracle.com>,
 Hernan Gatta <hegatta@linux.microsoft.com>, Daniel Axtens <dja@axtens.net>,
 shkhisti@microsoft.com, jaskaran.khurana@microsoft.com,
 christopher.co@microsoft.com, daniel.mihai@microsoft.com, jaredz@redhat.com,
 development@efficientek.com, jejb@linux.ibm.com, mchang@suse.com,
 patrick.colp@oracle.com, Stefan Berger <stefanb@linux.ibm.com>,
 Vladimir Serbinenko <phcoder@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

RG9jdW1lbnQgbGlidGFzbjEgaW4gZG9jcy9ncnViLWRldi50ZXhpIGFuZCBhZGQgdGhlIHVwZ3Jh
ZGUgc3RlcHMuCkFsc28gYWRkIHRoZSBwYXRjaGVzIHRvIG1ha2UgbGlidGFzbjEgY29tcGF0aWJs
ZSB3aXRoIGdydWIgY29kZS4KClNpZ25lZC1vZmYtYnk6IEdhcnkgTGluIDxnbGluQHN1c2UuY29t
PgpSZXZpZXdlZC1ieTogVmxhZGltaXIgU2VyYmluZW5rbyA8cGhjb2RlckBnbWFpbC5jb20+ClJl
dmlld2VkLWJ5OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5raXBlckBvcmFjbGUuY29tPgotLS0KIGRv
Y3MvZ3J1Yi1kZXYudGV4aSB8IDM1ICsrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysr
CiAxIGZpbGUgY2hhbmdlZCwgMzUgaW5zZXJ0aW9ucygrKQoKZGlmZiAtLWdpdCBhL2RvY3MvZ3J1
Yi1kZXYudGV4aSBiL2RvY3MvZ3J1Yi1kZXYudGV4aQppbmRleCAxMjc2YzU5MzAuLjBlMTM2Nzkw
YiAxMDA2NDQKLS0tIGEvZG9jcy9ncnViLWRldi50ZXhpCisrKyBiL2RvY3MvZ3J1Yi1kZXYudGV4
aQpAQCAtNTA2LDYgKzUwNiw3IEBAIHRvIHVwZGF0ZSBpdC4KICogR251bGliOjoKICoganNtbjo6
CiAqIG1pbmlsem86OgorKiBsaWJ0YXNuMTo6CiBAZW5kIG1lbnUKIAogQG5vZGUgR251bGliCkBA
IC01OTYsNiArNTk3LDQwIEBAIGNwIG1pbmlsem8tMi4xMC8qLltoY10gZ3J1Yi1jb3JlL2xpYi9t
aW5pbHpvCiBybSAtciBtaW5pbHpvLTIuMTAqCiBAZW5kIGV4YW1wbGUKIAorQG5vZGUgbGlidGFz
bjEKK0BzZWN0aW9uIGxpYnRhc24xCisKK2xpYnRhc24xIGlzIGEgbGlicmFyeSBwcm92aWRpbmcg
QWJzdHJhY3QgU3ludGF4IE5vdGF0aW9uIE9uZSAoQVNOLjEsIGFzCitzcGVjaWZpZWQgYnkgdGhl
IFguNjgwIElUVS1UIHJlY29tbWVuZGF0aW9uKSBwYXJzaW5nIGFuZCBzdHJ1Y3R1cmVzIG1hbmFn
ZW1lbnQsCithbmQgRGlzdGluZ3Vpc2hlZCBFbmNvZGluZyBSdWxlcyAoREVSLCBhcyBwZXIgWC42
OTApIGVuY29kaW5nIGFuZCBkZWNvZGluZworZnVuY3Rpb25zLgorCitUbyB1cGdyYWRlIHRvIGEg
bmV3IHZlcnNpb24gb2YgdGhlIGxpYnRhc24xIGxpYnJhcnksIGRvd25sb2FkIHRoZSByZWxlYXNl
Cit0YXJiYWxsIGFuZCBjb3B5IHRoZSBmaWxlcyBpbnRvIHRoZSB0YXJnZXQgZGlyZWN0b3J5Ogor
CitAZXhhbXBsZQorY3VybCAtTCAtTyBodHRwczovL2Z0cC5nbnUub3JnL2dudS9saWJ0YXNuMS9s
aWJ0YXNuMS00LjE5LjAudGFyLmd6Cit0YXIgeGYgbGlidGFzbjEtNC4xOS4wLnRhci5negorcm0g
LXJmIGdydWItY29yZS9saWIvbGlidGFzbjEvCitta2RpciAtcCBncnViLWNvcmUvbGliL2xpYnRh
c24xL2xpYi8KK21rZGlyIC1wIGdydWItY29yZS9saWIvbGlidGFzbjEvdGVzdHMvCitjcCBsaWJ0
YXNuMS00LjE5LjAvQGxicmFjZWNoYXJ7fVJFQURNRS5tZCxDT1BZSU5HQHJicmFjZWNoYXJ7fSBn
cnViLWNvcmUvbGliL2xpYnRhc24xLworY3AgbGlidGFzbjEtNC4xOS4wL2xpYi9AbGJyYWNlY2hh
cnt9Y29kaW5nLmMsZGVjb2RpbmcuYyxlbGVtZW50LmMsZWxlbWVudC5oLGVycm9ycy5jLGdzdHIu
Yyxnc3RyLmgsaW50LmgscGFyc2VyX2F1eC5jLHBhcnNlcl9hdXguaCxzdHJ1Y3R1cmUuYyxzdHJ1
Y3R1cmUuaEByYnJhY2VjaGFye30gZ3J1Yi1jb3JlL2xpYi9saWJ0YXNuMS9saWIvCitjcCBsaWJ0
YXNuMS00LjE5LjAvbGliL2luY2x1ZGVzL2xpYnRhc24xLmggZ3J1Yi1jb3JlL2xpYi9saWJ0YXNu
MS8KK2NwIGxpYnRhc24xLTQuMTkuMC90ZXN0cy9AbGJyYWNlY2hhcnt9Q1ZFLTIwMTgtMTAwMDY1
NC0xX2FzbjFfdGFiLmgsQ1ZFLTIwMTgtMTAwMDY1NC0yX2FzbjFfdGFiLmgsQ1ZFLTIwMTgtMTAw
MDY1NC5jLG9iamVjdC1pZC1kZWNvZGluZy5jLG9iamVjdC1pZC1lbmNvZGluZy5jLG9jdGV0LXN0
cmluZy5jLHJlcHJvZHVjZXJzLmMsVGVzdF9vdmVyZmxvdy5jLFRlc3Rfc2ltcGxlLmMsVGVzdF9z
dHJpbmdzLmNAcmJyYWNlY2hhcnt9IGdydWItY29yZS9saWIvbGlidGFzbjEvdGVzdHMKK3JtIC1y
ZiBsaWJ0YXNuMS00LjE5LjAqCitAZW5kIGV4YW1wbGUKKworQWZ0ZXIgdXBncmFkaW5nIHRoZSBs
aWJyYXJ5LCBpdCBtYXkgYmUgbmVjZXNzYXJ5IHRvIGFwcGx5IHRoZSBwYXRjaGVzIGluCitAZmls
ZXtncnViLWNvcmUvbGliL2xpYnRhc24xLXBhdGNoZXMvfSB0byBhZGp1c3QgdGhlIGNvZGUgdG8g
YmUgY29tcGF0aWJsZSB3aXRoCitHUlVCLiBUaGVzZSBwYXRjaGVzIHdlcmUgbmVlZGVkIHRvIHVz
ZSB0aGUgY3VycmVudCB2ZXJzaW9uIG9mIGxpYnRhc24xLiBUaGUKK2V4aXN0aW5nIHBhdGNoZXMg
bWF5IG5vdCBhcHBseSBjbGVhbmx5LCBhcHBseSBhdCBhbGwsIG9yIGV2ZW4gYmUgbmVlZGVkIGZv
ciBhCituZXdlciB2ZXJzaW9uIG9mIHRoZSBsaWJyYXJ5LCBhbmQgb3RoZXIgcGF0Y2hlcyBtYXkg
YmUgbmVlZGVkIGR1ZSB0byBjaGFuZ2VzIGluCit0aGUgbmV3ZXIgdmVyc2lvbi4gSWYgZXhpc3Rp
bmcgcGF0Y2hlcyBuZWVkIHRvIGJlIHJlZnJlc2hlZCB0byBhcHBseSBjbGVhbmx5LAorcGxlYXNl
IGluY2x1ZGUgdXBkYXRlZCBwYXRjaGVzIGFzIHBhcnQgb2YgdGhlIGEgcGF0Y2ggc2V0IHNlbnQg
dG8gdGhlIGxpc3QuCitJZiBuZXcgcGF0Y2hlcyBhcmUgbmVlZGVkIG9yIGV4aXN0aW5nIHBhdGNo
ZXMgYXJlIG5vdCBuZWVkZWQsIGFsc28gcGxlYXNlIHNlbmQKK2FkZGl0aW9ucyBvciByZW1vdmFs
cyBhcyBwYXJ0IG9mIGFueSBwYXRjaCBzZXQgdXBncmFkaW5nIGxpYnRhc24xLgorCiBAbm9kZSBE
ZWJ1Z2dpbmcKIEBjaGFwdGVyIERlYnVnZ2luZwogCi0tIAoyLjM1LjMKCgpfX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlz
dApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGlu
Zm8vZ3J1Yi1kZXZlbAo=
