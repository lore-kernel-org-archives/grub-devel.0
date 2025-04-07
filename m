Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 29576C36010
	for <grub-devel@archiver.kernel.org>; Mon,  7 Apr 2025 08:31:32 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u1hs8-0004Og-Cf; Mon, 07 Apr 2025 04:30:24 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1u1hrz-0004DI-D0
 for grub-devel@gnu.org; Mon, 07 Apr 2025 04:30:17 -0400
Received: from mail-wr1-x433.google.com ([2a00:1450:4864:20::433])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1u1hru-000337-9E
 for grub-devel@gnu.org; Mon, 07 Apr 2025 04:30:14 -0400
Received: by mail-wr1-x433.google.com with SMTP id
 ffacd0b85a97d-39c13fa05ebso2275912f8f.0
 for <grub-devel@gnu.org>; Mon, 07 Apr 2025 01:30:06 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1744014605; x=1744619405; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=qG6J9/1x8W3LJC6Tgnu2MQAbdk3AP29/uIOIFLmkMmc=;
 b=FCbwlviV8fo9fx2cgs+K06FpHPUAegYf9nzi2hyy40uetYNhujzfQHv6nR8UF1Vyje
 5PZkJ2ai7MWo+kTXX8VQ2uAiZPMQ/lcAMDmILApqaCjLFqWjsvodIdJ5RGIgbgZU4drh
 BLSPHdkCm3ojirdV79PJwt7jCDbpIPiBcsOx7Mgdo/cMgMBGHSLIzVOxvCNxPKq+jhXN
 A56J3/u7g3g8igVC/5zg/4FM+CDaPfOh3pzDXahcPbiBIK8hzbatZM4ql1rxdxEqqCYp
 TBh3i5isPLfVJjZw9pnjn8S2f1B7F/Brzmcrna5cDj3ddPAYotqiS16JgtTJq2oWozOr
 Jj1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1744014605; x=1744619405;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=qG6J9/1x8W3LJC6Tgnu2MQAbdk3AP29/uIOIFLmkMmc=;
 b=rcM6Pz7lsgfF0U/3Ycs/fcLoxnJm8ksOaPZu9fM3YyWRcOqGVzWUGrtwdH8Vl1r2Me
 jFnAin8kSUBwP6CKkvTZaKOtJj+bkRgHBuUqb0g4SC/xcQIWK5v9OHvudxk8wfTfuzKN
 ECwDMw8aK8awwCYo3fvNcNK0mFnGofS+UDPWkA30SnLMNpoHgQ7kbxd2PyJzy6JMaUWe
 VocOuDksrR9NtugO3xgf8vTPTzhsvB1ENJYusTrAm85W4lw6T3G/XeUF1QKBaxU7eFZ+
 TF2yLYZJg2h8W0Vg/5/Fbr3yNJeGINFh1RRFxhGWPPJlRgvsOrtunDqjxDG04LTQh/oe
 aYqA==
X-Gm-Message-State: AOJu0Yy7QGuvsCrqDzyyKY4hixbbD3Vnn5kWCjkGl7ZjWjga8v70uVDa
 ereo1xBl7zysOmYOow6DTjT+LNxsgBdXTSKwh8MJdo2slCxHwNNKA4eRxLM9tct2McGgjp5JUZN
 s
X-Gm-Gg: ASbGnctG9PvAWVV4xxj4LfJRz4GgiWhCL2mG3cqA0xFbLuFdnCWPTx7VXbGxovF+ohi
 ghSDgeQuWYLYaN5EzflfgGzifvkSO4xgGKGOSZ3zWbNKQP/bv5XS7kpQRbShYOmzrq6fNprn+Nb
 cgdJ/Oj0c1jemPoy5c+D3Y7WnFqDfrwhqfPALUBFv70jFIttcIoRozOrskgBtUhvjnImU9KF4ue
 IZd2UyCQddJzFjV5XtjubAabaktDOPV4qKaQlHzAd5wITBZlCb3F9FDdJ3FRHDouM8/LzzXsKRC
 sySvxUT3jBQyqlOPj4+hVZDYB2PM/qurCzdfqwhtDh7OVED3ODwrNP4DnR061s4g+7gxG0CUcfw
 =
X-Google-Smtp-Source: AGHT+IHqjnIU0aOdgTGVwX5/Pb+O7zBT+tZKSoXsJ/948btl6UZ5/q2xN1YC3CcsqLvjndF3DyUDpw==
X-Received: by 2002:a05:6000:40c9:b0:390:e7c1:59d3 with SMTP id
 ffacd0b85a97d-39cb357597cmr9753758f8f.2.1744014605258; 
 Mon, 07 Apr 2025 01:30:05 -0700 (PDT)
Received: from localhost (111-240-140-117.dynamic-ip.hinet.net.
 [111.240.140.117]) by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-af9bc34e91asm6835317a12.33.2025.04.07.01.30.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Apr 2025 01:30:04 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v5 08/13] tests/tpm2_key_protector_test: Simplify the NV index
 mode test
Date: Mon,  7 Apr 2025 16:29:22 +0800
Message-ID: <20250407082927.13697-9-glin@suse.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20250407082927.13697-1-glin@suse.com>
References: <20250407082927.13697-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::433;
 envelope-from=glin@suse.com; helo=mail-wr1-x433.google.com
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
 mchang@suse.com, patrick.colp@oracle.com,
 Stefan Berger <stefanb@linux.ibm.com>, jejb@linux.ibm.com,
 Glenn Washburn <development@efficientek.com>,
 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

U2luY2UgJ2dydWItcHJvdGVjdCcgYWxyZWFkeSBzdXBwb3J0cyBOViBpbmRleCBtb2RlLCB0cG0y
X3NlYWxfbnYoKSBpcwpyZXBsYWNlZCB3aXRoIG9uZSAnZ3J1Yi1wcm90ZWN0JyBjb21tYW5kIHRv
IHNpbXBsaWZ5IHRoZSB0ZXN0IHNjcmlwdC4KCid0cG0yX2V2aWN0Y29udHJvbCcgaXMgYWxzbyBy
ZXBsYWNlZCB3aXRoICdncnViLXByb3RlY3QgLS10cG0yLWV2aWN0Jy4KClNpZ25lZC1vZmYtYnk6
IEdhcnkgTGluIDxnbGluQHN1c2UuY29tPgpSZXZpZXdlZC1ieTogU3RlZmFuIEJlcmdlciA8c3Rl
ZmFuYkBsaW51eC5pYm0uY29tPgpSZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lw
ZXJAb3JhY2xlLmNvbT4KLS0tCiB0ZXN0cy90cG0yX2tleV9wcm90ZWN0b3JfdGVzdC5pbiB8IDEw
OCArKysrKy0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tCiAxIGZpbGUgY2hhbmdlZCwgMTUgaW5z
ZXJ0aW9ucygrKSwgOTMgZGVsZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEvdGVzdHMvdHBtMl9rZXlf
cHJvdGVjdG9yX3Rlc3QuaW4gYi90ZXN0cy90cG0yX2tleV9wcm90ZWN0b3JfdGVzdC5pbgppbmRl
eCBhOTJlNWY0OTguLjA3NDc3YmEyYSAxMDA2NDQKLS0tIGEvdGVzdHMvdHBtMl9rZXlfcHJvdGVj
dG9yX3Rlc3QuaW4KKysrIGIvdGVzdHMvdHBtMl9rZXlfcHJvdGVjdG9yX3Rlc3QuaW4KQEAgLTIy
NSwxMDUgKzIyNSwyMiBAQCBFT0YKICAgICBmaQogfQogCi10cG0yX3NlYWxfbnYgKCkgewotICAg
IGtleWZpbGU9IiQxIgotICAgIG52X2luZGV4PSIkMiIKLSAgICBwY3JfbGlzdD0iJDMiCi0KLSAg
ICBwcmltYXJ5X2ZpbGU9JHt0cG0ydGVzdGRpcn0vcHJpbWFyeS5jdHgKLSAgICBzZXNzaW9uX2Zp
bGU9JHt0cG0ydGVzdGRpcn0vc2Vzc2lvbi5kYXQKLSAgICBwb2xpY3lfZmlsZT0ke3RwbTJ0ZXN0
ZGlyfS9wb2xpY3kuZGF0Ci0gICAga2V5cHViX2ZpbGU9JHt0cG0ydGVzdGRpcn0va2V5LnB1Ygot
ICAgIGtleXByaXZfZmlsZT0ke3RwbTJ0ZXN0ZGlyfS9rZXkucHJpdgotICAgIG5hbWVfZmlsZT0k
e3RwbTJ0ZXN0ZGlyfS9zZWFsaW5nLm5hbWUKLSAgICBzZWFsaW5nX2N0eF9maWxlPSR7dHBtMnRl
c3RkaXJ9L3NlYWxpbmcuY3R4Ci0KLSAgICAjIFNpbmNlIHdlIGRvbid0IHJ1biBhIHJlc291cmNl
IG1hbmFnZXIgb24gb3VyIHN3dHBtIGluc3RhbmNlLCBpdCBoYXMKLSAgICAjIHRvIGZsdXNoIHRo
ZSB0cmFuc2llbnQgaGFuZGxlcyBhZnRlciB0cG0yX2NyZWF0ZXByaW1hcnksIHRwbTJfY3JlYXRl
Ci0gICAgIyBhbmQgdHBtMl9sb2FkIHRvIGF2b2lkIHRoZSBwb3RlbnRpYWwgb3V0LW9mLW1lbW9y
eSAoMHg5MDIpIGVycm9ycy4KLSAgICAjIFJlZjogaHR0cHM6Ly9naXRodWIuY29tL3RwbTItc29m
dHdhcmUvdHBtMi10b29scy9pc3N1ZXMvMTMzOCNpc3N1ZWNvbW1lbnQtNDY5Njg5Mzk4Ci0KLSAg
ICAjIENyZWF0ZSB0aGUgcHJpbWFyeSBvYmplY3QKLSAgICB0cG0yX2NyZWF0ZXByaW1hcnkgLVEg
LUMgbyAtZyBzaGEyNTYgLUcgZWNjIC1jICIke3ByaW1hcnlfZmlsZX0iIHx8IHJldD0kPwotICAg
IGlmIFsgIiR7cmV0fSIgLW5lIDAgXTsgdGhlbgotCWVjaG8gIkZhaWxlZCB0byBjcmVhdGUgdGhl
IHByaW1hcnkgb2JqZWN0OiAke3JldH0iID4mMgotCXJldHVybiAxCi0gICAgZmkKLSAgICB0cG0y
X2ZsdXNoY29udGV4dCAtdCB8fCByZXQ9JD8KLSAgICBpZiBbICIke3JldH0iIC1uZSAwIF07IHRo
ZW4KLQllY2hvICJGYWlsZWQgdG8gZmx1c2ggdGhlIHRyYW5zaWVudCBoYW5kbGVzOiAke3JldH0i
ID4mMgotCXJldHVybiAxCi0gICAgZmkKLQotICAgICMgQ3JlYXRlIHRoZSBwb2xpY3kgb2JqZWN0
Ci0gICAgdHBtMl9zdGFydGF1dGhzZXNzaW9uIC1TICIke3Nlc3Npb25fZmlsZX0iIHx8IHJldD0k
PwotICAgIGlmIFsgIiR7cmV0fSIgLW5lIDAgXTsgdGhlbgotCWVjaG8gIkZhaWxlZCB0byBzdGFy
dCBhdXRoIHNlc3Npb246ICR7cmV0fSIgPiYyCi0JcmV0dXJuIDEKLSAgICBmaQotICAgIHRwbTJf
cG9saWN5cGNyIC1RIC1TICIke3Nlc3Npb25fZmlsZX0iIC1sICIke3Bjcl9saXN0fSIgLUwgIiR7
cG9saWN5X2ZpbGV9IiB8fCByZXQ9JD8KLSAgICBpZiBbICIke3JldH0iIC1uZSAwIF07IHRoZW4K
LQllY2hvICJGYWlsZWQgdG8gY3JlYXRlIHRoZSBwb2xpY3kgb2JqZWN0OiAke3JldH0iID4mMgot
CXJldHVybiAxCi0gICAgZmkKLSAgICB0cG0yX2ZsdXNoY29udGV4dCAiJHtzZXNzaW9uX2ZpbGV9
IiB8fCByZXQ9JD8KLSAgICBpZiBbICIke3JldH0iIC1uZSAwIF07IHRoZW4KLQllY2hvICJGYWls
ZWQgdG8gZmx1c2ggdGhlIHRyYW5zaWVudCBoYW5kbGVzOiAke3JldH0iID4mMgotCXJldHVybiAx
Ci0gICAgZmkKLQotICAgICMgU2VhbCB0aGUga2V5IGludG8gVFBNCi0gICAgdHBtMl9jcmVhdGUg
LVEgXAotCS1DICIke3ByaW1hcnlfZmlsZX0iIFwKLQktdSAiJHtrZXlwdWJfZmlsZX0iIFwKLQkt
ciAiJHtrZXlwcml2X2ZpbGV9IiBcCi0JLUwgIiR7cG9saWN5X2ZpbGV9IiBcCi0JLWkgIiR7a2V5
ZmlsZX0iIHx8IHJldD0kPwotICAgIGlmIFsgIiR7cmV0fSIgLW5lIDAgXTsgdGhlbgotCWVjaG8g
IkZhaWxlZCB0byBzZWFsIFwiJHtrZXlmaWxlfVwiOiAke3JldH0iID4mMgotCXJldHVybiAxCi0g
ICAgZmkKLSAgICB0cG0yX2ZsdXNoY29udGV4dCAtdCB8fCByZXQ9JD8KLSAgICBpZiBbICIke3Jl
dH0iIC1uZSAwIF07IHRoZW4KLQllY2hvICJGYWlsZWQgdG8gZmx1c2ggdGhlIHRyYW5zaWVudCBo
YW5kbGVzOiAke3JldH0iID4mMgotCXJldHVybiAxCi0gICAgZmkKLQotICAgIHRwbTJfbG9hZCAt
USBcCi0JLUMgIiR7cHJpbWFyeV9maWxlfSIgXAotCS11ICIke2tleXB1Yl9maWxlfSIgXAotCS1y
ICIke2tleXByaXZfZmlsZX0iIFwKLQktbiAiJHtuYW1lX2ZpbGV9IiBcCi0JLWMgIiR7c2VhbGlu
Z19jdHhfZmlsZX0iIHx8IHJldD0kPwotICAgIGlmIFsgIiR7cmV0fSIgLW5lIDAgXTsgdGhlbgot
CWVjaG8gIkZhaWxlZCB0byBsb2FkIHRoZSBzZWFsZWQga2V5IGludG8gVFBNOiAke3JldH0iID4m
MgotCXJldHVybiAxCi0gICAgZmkKLSAgICB0cG0yX2ZsdXNoY29udGV4dCAtdCB8fCByZXQ9JD8K
LSAgICBpZiBbICIke3JldH0iIC1uZSAwIF07IHRoZW4KLQllY2hvICJGYWlsZWQgdG8gZmx1c2gg
dGhlIHRyYW5zaWVudCBoYW5kbGVzOiAke3JldH0iID4mMgotCXJldHVybiAxCi0gICAgZmkKLQot
ICAgIHRwbTJfZXZpY3Rjb250cm9sIC1RIC1DIG8gLWMgIiR7c2VhbGluZ19jdHhfZmlsZX0iICR7
bnZfaW5kZXh9IHx8IHJldD0kPwotICAgIGlmIFsgIiR7cmV0fSIgLW5lIDAgXTsgdGhlbgotCWVj
aG8gIkZhaWxlZCB0byBzdG9yZSB0aGUgc2VhbGVkIGtleSBpbnRvICR7bnZfaW5kZXh9OiAke3Jl
dH0iID4mMgotCXJldHVybiAxCi0gICAgZmkKLQotICAgIHJldHVybiAwCi19Ci0KIHRwbTJfc2Vh
bF91bnNlYWxfbnYoKSB7CiAgICAgbnZfaW5kZXg9IjB4ODEwMDAwMDAiCi0gICAgcGNyX2xpc3Q9
InNoYTI1NjowLDEiCiAKICAgICBncnViX2NmZz0ke3RwbTJ0ZXN0ZGlyfS90ZXN0Y2FzZS5jZmcK
IAogICAgICMgU2VhbCB0aGUga2V5IGludG8gYSBOViBpbmRleCBndWFyZGVkIGJ5IFBDUiAwIGFu
ZCAxCi0gICAgdHBtMl9zZWFsX252ICIke2x1a3NrZXlmaWxlfSIgJHtudl9pbmRleH0gJHtwY3Jf
bGlzdH0gfHwgcmV0PSQ/CisgICAgZ3J1Yi1wcm90ZWN0ICR7ZXh0cmFfb3B0fSBcCisJLS10cG0y
LWRldmljZT0iJHt0cG0yZGV2fSIgXAorCS0tYWN0aW9uPWFkZCBcCisJLS1wcm90ZWN0b3I9dHBt
MiBcCisJLS10cG0yLWJhbms9c2hhMjU2IFwKKwktLXRwbTItcGNycz0wLDEgXAorCS0tdHBtMi1r
ZXlmaWxlPSIke2x1a3NrZXlmaWxlfSIgXAorCS0tdHBtMi1udmluZGV4PSIke252X2luZGV4fSIg
fHwgcmV0PSQ/CiAgICAgaWYgWyAiJHtyZXR9IiAtbmUgMCBdOyB0aGVuCi0JZWNobyAiRmFpbGVk
IHRvIHNlYWwgdGhlIHNlY3JldCBrZXkgaW50byAke252X2luZGV4fSIgPiYyCisJZWNobyAiRmFp
bGVkIHRvIHNlYWwgdGhlIHNlY3JldCBrZXkgaW50byAke252X2luZGV4fTogJHtyZXR9IiA+JjIK
IAlyZXR1cm4gOTkKICAgICBmaQogCkBAIC0zNDAsNyArMjU3LDEyIEBAIEVPRgogICAgICR7Z3J1
YnNoZWxsfSAtLXRpbWVvdXQ9JHt0aW1lb3V0fSAtLWVtdS1vcHRzPSItdCAke3RwbTJkZXZ9IiA8
ICIke2dydWJfY2ZnfSIgPiAiJHt0ZXN0b3V0cHV0fSIgfHwgcmV0PSQ/CiAKICAgICAjIFJlbW92
ZSB0aGUgb2JqZWN0IGZyb20gdGhlIE5WIGluZGV4Ci0gICAgdHBtMl9ldmljdGNvbnRyb2wgLVEg
LUMgbyAtYyAiJHtudl9pbmRleH0iIHx8IDoKKyAgICBncnViLXByb3RlY3QgXAorCS0tdHBtMi1k
ZXZpY2U9IiR7dHBtMmRldn0iIFwKKwktLXByb3RlY3Rvcj10cG0yIFwKKwktLWFjdGlvbj1yZW1v
dmUgXAorCS0tdHBtMi1udmluZGV4PSR7bnZfaW5kZXh9IFwKKwktLXRwbTItZXZpY3QgfHwgOgog
CiAgICAgaWYgWyAiJHtyZXR9IiAtZXEgMCBdOyB0aGVuCiAJaWYgISBncmVwIC1xICJeJHt2dGV4
dH0kIiAiJHt0ZXN0b3V0cHV0fSI7IHRoZW4KLS0gCjIuNDMuMAoKCl9fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0Ckdy
dWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9n
cnViLWRldmVsCg==
