Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 42C64D12D7F
	for <grub-devel@archiver.kernel.org>; Mon, 11 Nov 2024 07:46:37 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tAP7k-0004uT-NC; Mon, 11 Nov 2024 02:46:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1tAP7j-0004ni-2A
 for grub-devel@gnu.org; Mon, 11 Nov 2024 02:46:11 -0500
Received: from mail-lf1-x135.google.com ([2a00:1450:4864:20::135])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1tAP7h-0006cO-4L
 for grub-devel@gnu.org; Mon, 11 Nov 2024 02:46:10 -0500
Received: by mail-lf1-x135.google.com with SMTP id
 2adb3069b0e04-539f72c8fc1so6992985e87.1
 for <grub-devel@gnu.org>; Sun, 10 Nov 2024 23:46:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1731311167; x=1731915967; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=EIFpfm6N2cRisxbaOva+PTN1NazvZQFql+L9khqaTW0=;
 b=G5asOxom+xNcnytfI1m3DUasZWQCPHZ/cfYCz/E8DvXaXEMS3p0FA7sncv1UVTFHNf
 OG3q/5wrHTo8VMThA/L4aiD6sNo8vUV1g9jI4rF3K0kcApW4Rlcnwtc7nJuK0TVfkmu4
 pwrEQ40a0FDe2W1RErxUs2Lp3wLL4JsohrTYzoPvebMWfRiXtaXgFZNto4CgSE8T7sYh
 xaDCxXIKHdaXXnGvlsrTlp69qXZZ3/k5AynUazt3EzM2tkxnLQf9ewfZYAojjO/wwbQc
 cSm+fXzN9c6T7UHFah6jCMlEwfH+UYAHrIHfmkgeWfqw/JK/AlF4L1TkW3qLfFKHDh1I
 +/sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1731311167; x=1731915967;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=EIFpfm6N2cRisxbaOva+PTN1NazvZQFql+L9khqaTW0=;
 b=ou9cSPrIl1FwZeTtXP+rFfoq1XjWnGnu8uZR9efkhty1rWpSdioJTilkas3LS2p8zl
 7RfZ7NnPF7GY8an8SHOm4KYvQprq9TxwTP0kLwx8QxC5WQBvweBUuKOWZhMw055YD01b
 3oqI6l1FPBVlT+QC/rjYziFOjzF79NTA2fPPUQTRnJvYh8ZIO1jbDGWQulVp7FgeC3dX
 Q7kjJmVbU4c/j0uhUSLmZppdYd52E9a3rpDZ696luelruZQThHoU8eUmmpEvPA8BgTVY
 C2oxg1JvyNFikO2+cxEs3QFiPdW6drrSp+ZO96hsFvMebzT21YapGAropCtR/aEtjes+
 5+ig==
X-Gm-Message-State: AOJu0YyVERIA2w5UtSM/VsmUdqmTcNVzy+SSDs8erdYQfUwEXXIgUUmg
 lxuXN1rM2GZCA0vIDYdzv/aw31YohF7ORfGG0Z/TRYymDf3vFsb4NFsP9GHWijCZTl9vqYOR5dZ
 g
X-Google-Smtp-Source: AGHT+IGYx3+0rXML7VpyDcLhOu0YAtd297tRaU3Atdl8zaN1yucjWOHdlNoXO1UHOZNpcYIhghcWnw==
X-Received: by 2002:a05:6512:3b08:b0:53a:125:8fa1 with SMTP id
 2adb3069b0e04-53d862302d5mr4877430e87.14.1731311167448; 
 Sun, 10 Nov 2024 23:46:07 -0800 (PST)
Received: from localhost (111-240-136-29.dynamic-ip.hinet.net.
 [111.240.136.29]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-2e9b4a9b958sm6457280a91.32.2024.11.10.23.46.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 10 Nov 2024 23:46:06 -0800 (PST)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v22 18/33] libtasn1: Add the documentation
Date: Mon, 11 Nov 2024 15:44:52 +0800
Message-ID: <20241111074508.32285-19-glin@suse.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20241111074508.32285-1-glin@suse.com>
References: <20241111074508.32285-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::135;
 envelope-from=glin@suse.com; helo=mail-lf1-x135.google.com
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
ZWJ1Z2dpbmcKIEBjaGFwdGVyIERlYnVnZ2luZwogCi0tIAoyLjQzLjAKCgpfX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlz
dApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGlu
Zm8vZ3J1Yi1kZXZlbAo=
