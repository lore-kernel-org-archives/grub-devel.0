Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E2B2ECCF9E3
	for <grub-devel@archiver.kernel.org>; Tue, 11 Nov 2025 07:15:10 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vIiZy-0000Pp-83; Tue, 11 Nov 2025 02:14:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1vIiZr-0000Jh-DP
 for grub-devel@gnu.org; Tue, 11 Nov 2025 02:14:07 -0500
Received: from mail-qt1-x82b.google.com ([2607:f8b0:4864:20::82b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1vIiZp-0001Vp-PW
 for grub-devel@gnu.org; Tue, 11 Nov 2025 02:14:07 -0500
Received: by mail-qt1-x82b.google.com with SMTP id
 d75a77b69052e-4edade7d5baso6767641cf.0
 for <grub-devel@gnu.org>; Mon, 10 Nov 2025 23:14:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1762845244;
 x=1763450044; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=s3D7w/heCSkyb2qeVYliybWqlGPB9LmDXqbI9vmQ1Hs=;
 b=RbDiJoDZ+oM7iMRIOMu7Vjn7qADQLK9fd75m5G9QY11GXteaKS4JI4WxlfYU2OLjYP
 +ZIy0xpwbQAwPYaINo2zehL5Q8N1YGcQJ0iI7B/e0ONCbRwb55kRuEEv5NLmV/pRVxOE
 EF2FbChMBJC2hhYvFC3cpv9II+2S05WmyWUohuRodXlD2OVU4n77XvuD1p6NnbnT3fvC
 qIwtX+ldlGYaayMbt5IRCE6mO8P+jewVd1iT3E03qMghzLQlSyKwHcuclb8AguoMf8fK
 HERU0RomD1egRfcpiHGQgOEwRLnV1rmkcb+LmUodJ+yhmW3q/T9vTbm2BtLmww2PBLZc
 8jTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1762845244; x=1763450044;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to;
 bh=s3D7w/heCSkyb2qeVYliybWqlGPB9LmDXqbI9vmQ1Hs=;
 b=GDT+N8Q89Ic0qUFpdh6aNhwgyq55AOk33G04Mjhlx5r2sIPMC7j69Qdg9j3WkcXdye
 gyYsfZxFZiP15sqcFZxtWO9wT0TU4v4rc6QHgfpuKejzZME0YqztyutsO6uWxh+GDFEJ
 ZL8wbJ51QX93Z9eETcoJ5H+2vNi1hS2TjjDQ4a0VzhfIsn6Z5kpmOmKhskOwo22kJTTE
 XEvkXJ/yxNyDvYfgPvxe0c/yo02Tz16Wtbc4q3L06awZzBXf/dJNbop2WKnmqMd5K/0l
 q3RIv9FToSHYA2AlHHTN1WN5RO8o2J4Chlm7ypoFJoWJ7eUSu0gr0M/bRKcaaKofUKeG
 X5lQ==
X-Gm-Message-State: AOJu0Ywn7tyQwoR3hIgYnzur3TmTwRaUVWydz7WwxxHKvi++Crt7YT1o
 Vkgcxk3WNgKgishccjFD/SS7DiV9nIUNremCYTfzlHEcpWjJ+uyM0ob1h1DKRGZ97ahFXhjO3AJ
 NqDJ5Uw==
X-Gm-Gg: ASbGncvXEg7O1G1fq2G/j9NQHfwY/PBM0uXHMQhwYSBDwcHgq+W8LbDFtalD4wff+nI
 k7Kf17bL57A6bKWsaqfa/oUPqfGW/q1X1xPWcvcdNNGhvJ/Slm81qHweTa16LuD6Sj/DYWEzQ5I
 15XgVkc8YfP70q7277og5g/g77BLUflhkWoBO1Had/k3ByVaqjd7oi2lE3J9llcjfy/06B66GSa
 +MSHIm4ztOYBNwElBHkBEOWBawrSvTSRVzg+WyfxXpQoRlo4PBUDwjserJLi1/tEvT07Ylt8Oaw
 1Iygc+kEm4Oyv7QDnMuVQyJQzAn3U4HJRn15+CIYiY0UsICoNOkR28W7gTW4VtyFezJXCuWBiFZ
 UqYB9pbtjY031YN/2+j5F9auI2eXLOn0K3hklMK2v0XiLnUriHyTV6l6t+mDIMp5GA8n+2PIlK3
 psZqZnOBZz666ADPfcaxwJJdh6d0zIYEE5iJ4=
X-Google-Smtp-Source: AGHT+IHubxwPya+b0ZCopKvETG9GxNHwpjeK9ZAqDvx1GrPMMqgq6VbQutL93woB9lWAjrqU8L+ldw==
X-Received: by 2002:ac8:5c8f:0:b0:4ed:b671:ead7 with SMTP id
 d75a77b69052e-4edcab39996mr26132151cf.31.1762845244396; 
 Mon, 10 Nov 2025 23:14:04 -0800 (PST)
Received: from crass-HP-ZBook-15-G2.lan ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-4eda7116927sm58893401cf.13.2025.11.10.23.14.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 10 Nov 2025 23:14:03 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org
Cc: Daniel Kiper <dkiper@net-space.pl>, Mike Gilbert <floppym@gentoo.org>,
 Glenn Washburn <development@efficientek.com>,
 Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
Subject: [PATCH v2 4/4] INSTALL: Fix a grammatical error
Date: Tue, 11 Nov 2025 01:13:29 -0600
Message-Id: <eb88d70454f470ad78b83825dbe58ffcaf136a75.1762844371.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1762844371.git.development@efficientek.com>
References: <cover.1762844371.git.development@efficientek.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::82b;
 envelope-from=development@efficientek.com; helo=mail-qt1-x82b.google.com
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

QWxzbywgYWRkIG1vcmUgZG9jdW1lbnRhdGlvbiBtZW50aW9uaW5nIHRoYXQgdGhlIHRlc3RzIHJl
cXVpcmUgYQoic3BlY2lhbGx5IGNyYWZ0ZWQgZW52aXJvbm1lbnQiIHRvIHJ1bi4gSnVzdCBydW5u
aW5nIGFzIHJvb3QgaXMgbm90CmVub3VnaC4KClNpZ25lZC1vZmYtYnk6IEdsZW5uIFdhc2hidXJu
IDxkZXZlbG9wbWVudEBlZmZpY2llbnRlay5jb20+ClJldmlld2VkLWJ5OiBTdWRoYWthciBLdXBw
dXNhbXkgPHN1ZGhha2FyQGxpbnV4LmlibS5jb20+Ci0tLQogSU5TVEFMTCB8IDggKysrKy0tLS0K
IDEgZmlsZSBjaGFuZ2VkLCA0IGluc2VydGlvbnMoKyksIDQgZGVsZXRpb25zKC0pCgpkaWZmIC0t
Z2l0IGEvSU5TVEFMTCBiL0lOU1RBTEwKaW5kZXggZjQ5YmZkZDJkMGM1Li44YjEwZTk1NDg3M2Yg
MTAwNjQ0Ci0tLSBhL0lOU1RBTEwKKysrIGIvSU5TVEFMTApAQCAtMTQyLDggKzE0Miw4IEBAIFRo
ZSBzaW1wbGVzdCB3YXkgdG8gY29tcGlsZSB0aGlzIHBhY2thZ2UgaXM6CiAKICAgMi4gVHlwZSBg
Li9ib290c3RyYXAnLgogCi0gICAgIFRoZSBhdXRvZ2VuLnNoIChjYWxsZWQgYnkgYm9vdHN0cmFw
KSB1c2VzIHB5dGhvbi4gQnkgZGVmYXVsdCBhdXRvZGV0ZWN0Ci0gICAgIGl0LCBidXQgaXQgY2Fu
IGJlIG92ZXJyaWRkZW4gYnkgc2V0dGluZyB0aGUgUFlUSE9OIHZhcmlhYmxlLgorICAgICBUaGUg
YXV0b2dlbi5zaCAoY2FsbGVkIGJ5IGJvb3RzdHJhcCkgdXNlcyBweXRob24uIEJ5IGRlZmF1bHQg
aXQgaXMKKyAgICAgYXV0b2RldGVjdGVkLCBidXQgaXQgY2FuIGJlIG92ZXJyaWRkZW4gYnkgc2V0
dGluZyB0aGUgUFlUSE9OIHZhcmlhYmxlLgogCiAgIDMuIFR5cGUgYC4vY29uZmlndXJlJyB0byBj
b25maWd1cmUgdGhlIHBhY2thZ2UgZm9yIHlvdXIgc3lzdGVtLgogICAgICBJZiB5b3UncmUgdXNp
bmcgYGNzaCcgb24gYW4gb2xkIHZlcnNpb24gb2YgU3lzdGVtIFYsIHlvdSBtaWdodApAQCAtMTU2
LDggKzE1Niw4IEBAIFRoZSBzaW1wbGVzdCB3YXkgdG8gY29tcGlsZSB0aGlzIHBhY2thZ2UgaXM6
CiAgIDQuIFR5cGUgYG1ha2UnIHRvIGNvbXBpbGUgdGhlIHBhY2thZ2UuCiAKICAgNS4gT3B0aW9u
YWxseSwgdHlwZSBgbWFrZSBjaGVjaycgdG8gcnVuIGFueSBzZWxmLXRlc3RzIHRoYXQgY29tZSB3
aXRoCi0gICAgIHRoZSBwYWNrYWdlLiBOb3RlIHRoYXQgbWFueSBvZiB0aGUgdGVzdHMgcmVxdWly
ZSByb290IHByaXZpbGVnZXMgaW4KLSAgICAgb3JkZXIgdG8gcnVuLgorICAgICB0aGUgcGFja2Fn
ZS4gTm90ZSB0aGF0IG1hbnkgb2YgdGhlIHRlc3RzIHJlcXVpcmUgcm9vdCBwcml2aWxlZ2VzIGFu
ZAorICAgICBhIHNwZWNpYWxseSBjcmFmdGVkIGVudmlyb25tZW50IGluIG9yZGVyIHRvIHJ1bi4K
IAogICA2LiBUeXBlIGBtYWtlIGluc3RhbGwnIHRvIGluc3RhbGwgdGhlIHByb2dyYW1zIGFuZCBh
bnkgZGF0YSBmaWxlcyBhbmQKICAgICAgZG9jdW1lbnRhdGlvbi4KLS0gCjIuMzQuMQoKCl9fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFp
bGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1h
bi9saXN0aW5mby9ncnViLWRldmVsCg==
