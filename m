Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id DCF7BCCD183
	for <grub-devel@archiver.kernel.org>; Thu,  9 Oct 2025 07:19:31 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v6kvb-0007gp-94; Thu, 09 Oct 2025 03:19:07 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1v6kvZ-0007gS-A9
 for grub-devel@gnu.org; Thu, 09 Oct 2025 03:19:06 -0400
Received: from mail-ed1-x535.google.com ([2a00:1450:4864:20::535])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1v6kvT-0000Kz-2l
 for grub-devel@gnu.org; Thu, 09 Oct 2025 03:19:05 -0400
Received: by mail-ed1-x535.google.com with SMTP id
 4fb4d7f45d1cf-62fc28843ecso844343a12.1
 for <grub-devel@gnu.org>; Thu, 09 Oct 2025 00:18:56 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1759994333; x=1760599133; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=Zz7Lt1i0qEYGpWBexIPsm6mrbh1DBsRA8aO0zq7ZDxw=;
 b=DFJjeLmIpRxHXbs58zBebMPmZajXx//sOAXBZXNSqfdgqEABSsONFcohKZNJ8cjWrW
 LRsr+j/NF/9vvfaHi53wJ6viDyCzMliCf2jX7nupAPUUenwGYnLtwcTQEzjyHACliIVj
 vn4utz1OC2ogflKIpa0GkM8EUG3PBoTYNaeDjh817A6xZxGE0lQMSD6r1VVU7v8EwnYb
 u/EUN/UGNwYMBfaSSRNOOtogoe6BxEQuKPE56APuX5t/Qe3fPyltECjfYSW+QsW8KVKb
 Wlzda2OxmV9K1+yxDvGb8NuI1agadVOS8BLN6cqmHgm3ei4eO536LBXkrwe9ZAi9uAi5
 C3oQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1759994333; x=1760599133;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=Zz7Lt1i0qEYGpWBexIPsm6mrbh1DBsRA8aO0zq7ZDxw=;
 b=q3o6EOcZ6zr8OvC+u0bE6cGNiOWMTyLrVp/lwn4UYbuKqMLzRWy3KIpxh0K3AkSK1P
 0u0+8Mqb7I80e+6wkrtNH+lZV7n3izQDv03kyBdHejmyV+qANn7o6+6fe/1GyQFRj0Ql
 SBxr1KZtZ6QDZlSEUw6t9iuDJcCxKIEMRINsM1S1aqxgocLBYeLqwNq6do4T59o/MV9B
 FP5W3PvhGdIAMvOZkUZkAvAFWSduGP/hTRBYDLK/voYw9Qst+Pwz/iZdIvc8TlnGrv50
 llXJ5/6cONL2tQvDFevwXCphuMv0XJys1TOiCjnJT90yuq21oLFv9tNrtVMa1FVclUJe
 yPIg==
X-Gm-Message-State: AOJu0YxuVA8BFNVtc4MgnqBfJ+LpjjpsH+jNG19lHP7Z5l51k16V7uBq
 Gc/0FNy4w+m2aIfzhyfV4xedwirSTZv5mkhuEen+TeM/ScwHTlb4TQzHDdLlctICaEWHd+f2rML
 EqObQ
X-Gm-Gg: ASbGncs5+PAJH8NHW/VSNvRyOSFI4aRVjuKTtcLNXEtUXjWfNGfwC6YVDSD3sdjCLyX
 vpov/VHhwbjfCsw065fW5DGQ6GzEp0c5DKRxxeSmBcqEtSNv4GwgWwIbtzzRDO6uod2OH2VQYML
 wd44Hga0UPr95+unGohbpNgSP2jvvJRDP5Eo21U5t/KuLpHnEESOsNKfvt/yiT869aLh8+n8A1O
 qsDS4b+v5I7k9zBdfCJejpNWBR0DjuOH9AwNVAff2r/ajw8H3xsJQLiT9xHkOlAmnG0x5dHRsTc
 p1giv00bnvnkgJ1lmRB1EMhcBODMwM0O08QRPfnafiASKHfBKZrg+eFIZtzthomBT2qs6rWqAxn
 lDgm2lAhpH5XPS7lPTo66hDRFGJDw5ZWrw4PIEo97c/Cmt/9RpMry7Zsr5xassEMVIFAJg6C7yd
 rRNS1CCfVQWTRejQsiyRV+uUxHNKd4jrQ2fkAaXCI=
X-Google-Smtp-Source: AGHT+IEmiFW0b7yhrMx3VBpDAawsS6IIIBxNwvKCc/NhuqJWorFTZGnA587KukJ67REiwdWWWG7rCw==
X-Received: by 2002:a17:907:3f13:b0:b40:5752:169a with SMTP id
 a640c23a62f3a-b50acc1a94amr715242066b.58.1759994332987; 
 Thu, 09 Oct 2025 00:18:52 -0700 (PDT)
Received: from localhost
 (2001-b011-300c-b341-7e57-58ff-fec7-948b.dynamic-ip6.hinet.net.
 [2001:b011:300c:b341:7e57:58ff:fec7:948b])
 by smtp.gmail.com with UTF8SMTPSA id
 a640c23a62f3a-b5007639379sm546879766b.48.2025.10.09.00.18.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 09 Oct 2025 00:18:52 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v4 00/12] Add support for external environment block on Btrfs
Date: Thu,  9 Oct 2025 15:18:33 +0800
Message-ID: <20251009071845.318828-1-mchang@suse.com>
X-Mailer: git-send-email 2.51.0
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::535;
 envelope-from=mchang@suse.com; helo=mail-ed1-x535.google.com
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
From: Michael Chang via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Michael Chang <mchang@suse.com>, Neal Gompa <ngompa13@gmail.com>,
 Marta Lewandowska <mlewando@redhat.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

VGhpcyBwYXRjaCBzZXJpZXMgYWRkcyBzdXBwb3J0IGZvciBzdG9yaW5nIHRoZSBHUlVCIGVudmly
b25tZW50IGJsb2NrIGluCmEgcmVzZXJ2ZWQgYXJlYSBvZiB0aGUgQnRyZnMgaGVhZGVyLiBPbiBj
b3B5IG9uIHdyaXRlIGZpbGVzeXN0ZW1zIHN1Y2gKYXMgQnRyZnMsIHRoZSBub3JtYWwgZmlsZSBi
YXNlZCBlbnZibGsgY2Fubm90IGJlIHVwZGF0ZWQgc2FmZWx5IGF0CnJ1bnRpbWUgYmVjYXVzZSBi
bG9jayBhZGRyZXNzZXMgYXJlIG5vdCBzdGFibGUuIFRoZSByZXNlcnZlZCBhcmVhCnByb3ZpZGVz
IGEgZml4ZWQgbG9jYXRpb24gdGhhdCBHUlVCIGNhbiB3cml0ZSBkaXJlY3RseSwgYWxsb3dpbmcK
Y29tbWFuZHMgc3VjaCBhcyBncnViLXJlYm9vdCBhbmQgc2F2ZWRlZmF1bHQgdG8gd29yayBvbiBC
dHJmcyB2b2x1bWVzLgoKVGhlIHNlcmllcyBwcm9jZWVkcyBpbiBzbWFsbCBjaHVua3MgdG8ga2Vl
cCBlYWNoIGNoYW5nZSBidWlsZGFibGUgYW5kCmVhc2llciB0byByZXZpZXcuIFRoZSBmaXJzdCBw
YXRjaGVzIGFkZCBuZXcgZGF0YSBzdHJ1Y3R1cmVzIGFuZCBoZWxwZXJzCmZvciBjcmVhdGluZywg
b3BlbmluZywgYW5kIHdyaXRpbmcgYW4gZW52aXJvbm1lbnQgYmxvY2sgaW4gdGhlIHJlc2VydmVk
CmFyZWEuIExhdGVyIHBhdGNoZXMgdXBkYXRlIHNldF92YXJpYWJsZXMsIHVuc2V0X3ZhcmlhYmxl
cywgYW5kCmxpc3RfdmFyaWFibGVzIHNvIHRoZXkgY2FuIHVzZSB0aGUgZXh0ZXJuYWwgYmxvY2sg
d2hlbiBpdCBpcyBwcmVzZW50LiBBbgplbnRyeSBpcyBhZGRlZCB0byB0aGUgQnRyZnMgaGVhZGVy
IHRvIHJlc2VydmUgc3BhY2UgYXQgMjU2IEtpQiBmb3IgdGhlCmVudmlyb25tZW50IGJsb2NrLiBG
aW5hbGx5LCBncnViLmNmZyBpcyBtb2RpZmllZCBzbyB0aGF0IGxvYWRfZW52IGFuZApzYXZlX2Vu
diB1c2UgdGhlIGV4dGVybmFsIGJsb2NrIGF1dG9tYXRpY2FsbHkgd2hlbiBlbnZfYmxvY2sgaXMg
ZGVmaW5lZC4KClRoZSBmaXJzdCB0d28gcGF0Y2hlcyBhcmUgbmV3IGluIHRoaXMgc2VyaWVzIGFz
IGZlZWRiYWNrIGZyb20gdGhlIHJldmlldwp0byB1c2UgYSBwb3J0YWJsZSBzdHJpbmcgc3BlY2lm
aWVyIGZvciBzaXplX3QuIFVuZm9ydHVuYXRlbHkgdGhlIHoKbGVuZ3RoIG1vZGlmaWVyIGlzIG1p
c3NpbmcgaW4gR1JVQiBwcmludGYgcm91dGluZSdzIGZvcm1hdCBzcGVjaWZpZXIuClRoZSBuZXcg
cGF0Y2hlcyBhZGQgc3VwcG9ydCBhbmQgdGVzdCBjYXNlIGZvciB0aGF0LiBJbiB0aGVvcnkgdGhl
eSBjYW4KYmUgcmV2aWV3ZWQgc2VwYXJhdGVseS4KCkFuZCBhbHNvIHlldCBhbm90aGVyIG5ldyBw
YXRjaCAiYnRyZnM6IHVwZGF0ZSBkb2MgbGluayBmb3IgYm9vdGxvYWRlcgpzdXBwb3J0IiBhZGRl
ZCBhdCB0aGUgZW5kIHRvIGFkZHJlc3MgdjMgcmV2aWV3IGZlZWRiYWNrLgoKdjI6Ci0gRGVmaW5l
IEVOVl9CVFJGU19PRkZTRVQgYXMgMjU2KjEwMjQKLSBEbyBub3QgY29uZmxhdGUgdHlwZSBhbmQg
dmFyaWFibGUgZGVmaW5pdGlvbnMKLSBBbGlnbiB0eXBlZGVmIHdpdGggc3RydWN0IGRlY2xhcmF0
aW9uIHRvIGZvbGxvdyBjb2Rpbmcgc3R5bGUKLSBVc2UgYm9vbCBhcyB0aGUgcmV0dXJuIHR5cGUg
b2YgaXNfYWJzdHJhY3Rpb24oKQotIEFkZCAiaWYgKGRldi0+ZGlzayAhPSBOVUxMKSIgY2hlY2sg
aW4gaXNfYWJzdHJhY3Rpb24oKQotIFJlZmluZSB0aGUgbG9vcCBsb2dpYyBpbiBpc19hYnN0cmFj
dGlvbigpIHRlc3RzCi0gUmVtb3ZlIGV4dHJhIGluZGVudGF0aW9uIGFuZCByZWR1bmRhbnQgbGlu
ZXMgaW4gcmVhZF9lbnZibGtfZnMKLSBVc2Ugb2ZmX3QgYW5kIHNpemVfdCBmb3Igb2Zmc2V0IGFu
ZCBzaXplIHZhcmlhYmxlcywgZml4IHNpbWlsYXIgY2FzZXMKICB0aHJvdWdob3V0Ci0gVXNlIGV4
cGxpY2l0IGNoZWNrICIoZnAgPT0gTlVMTCkiIGluc3RlYWQgb2YgIighIGZwKSIsIGZpeCBzaW1p
bGFyCiAgY2FzZXMgdGhyb3VnaG91dAotIFVzZSBib29sIGZvciB0aGUgImZvdW5kIiBmaWVsZCBp
biB2YXJfbG9va3VwX2N0eAotIEFkZCBkb2N1bWVudGF0aW9uIGRlc2NyaWJpbmcgdGhlIEJ0cmZz
IGVudmlyb25tZW50IGJsb2NrIGFuZCBzcGVjaWFsCiAgZW52aXJvbm1lbnQgYmxvY2sgdmFyaWFi
bGVzCnYzOgotIFJlcGxhY2UgIWZwIHdpdGggZXhwbGljaXQgKGZwID09IE5VTEwpIGZvciBjbGFy
aXR5Ci0gRml4IG1pc3NpbmcgYmxhbmsgbGluZSBiZWZvcmUgcmV0dXJuIHN0YXRlbWVudAotIEZp
eCBtaXNzaW5nIHNwYWNlIGFmdGVyIGNhc3Qgb3BlcmF0b3IKdjQ6Ci0gUmVuYW1lIEVOVl9CVFJG
U19PRkZTRVQgdG8gR1JVQl9FTlZfQlRSRlNfT0ZGU0VUCi0gTW92ZSBHUlVCX0VOVl9CVFJGU19P
RkZTRVQgaW50byAiYnRyZnM6IGFkZCBlbnZpcm9ubWVudCBibG9jayB0bwogIHJlc2VydmVkIGhl
YWRlciBhcmVhIgotIEFkanVzdCBwYXRjaCBvcmRlciB0byByZXNvbHZlIHJlbG9jYXRlZCBHUlVC
X0VOVl9CVFJGU19PRkZTRVQKLSBBZGQgcGF0Y2ggImJ0cmZzOiB1cGRhdGUgZG9jIGxpbmsgZm9y
IGJvb3Rsb2FkZXIgc3VwcG9ydCIKLSBEbyBiZXR0ZXIgdHlwZWRlZgotIEFkZCBoZWFkcy11cCBj
b21tZW50cyB0byBib3RoIGZzX2VudmJsa19zcGVjIGFuZCBidHJmc19oZWFkIHRoYXQgdGhleQog
IGhhdmUgdG8gc3RheSBpbiBzeW5jCi0gRml4IGEgZmV3IHBsYWNlcyB0byB1c2UgZXhwbGljaXQg
Y2hlY2tzIGZvciBOVUxMLCB0cnVlL2ZhbHNlIGV0YwotIFVzZSBnb3RvIGxhYmVscyB0byBjbGVh
bnVwIGNvbnNpc3RlbnRseQotIE1hcmsgZnVuY3Rpb24gbmFtZXMgd2l0aCB0cmFpbGluZyAiKCki
IGluIGNvbW1pdHMgYW5kIGNvbW1lbnRzCi0gUmVuYW1lIGVudmJsa19mcyB0byBlbnZibGtfb25f
YmxvY2sgZm9yIGJldHRlciBjbGFyaXR5Ci0gQXZvaWQgcmVkdW5kYW50IGN1cmx5IGJyYWNlcyBp
biBpZiAuLiBlbHNlIGlmIGNsYXVzZQotIEhpZ2hsaWdodCBvdmVyZmxvdyBndWFyZCBhcm91bmQg
ZW52aW9yb25tZW50IGJsb2NrIGluIGVtYmVkX3JlZ2lvbgotIFJlbmFtZSBhIGZldyBmdW5jdGlv
bnMgZm9yIGNsYXJpdHkKLSBVc2UgcG9ydGFibGUgcHJpbnRmIGZvcm1hdHMgZm9yIG9mZl90IGFu
ZCBzaXplX3QKLSBTdXBwb3J0IHogbGVuZ3RoIG1vZGlmaWVyIGluIEdSVUIgcHJpbnRmIGZvcm1h
dCBzdHJpbmcKLSBBZGQgeiBtb2RpZmllciB0byBwcmludGYgdW5pdCB0ZXN0CgpNaWNoYWVsIENo
YW5nICgxMik6CiAgbWlzYzogYWRkIHogbGVuZ3RoIG1vZGlmaWVyIHN1cHBvcnQKICB0ZXN0czog
YWRkIHogbW9kaWZpZXIgcHJpbnRmIHRlc3RzCiAgYnRyZnM6IGFkZCBlbnZpcm9ubWVudCBibG9j
ayB0byByZXNlcnZlZCBoZWFkZXIgYXJlYQogIHV0aWwvZ3J1Yi1lZGl0ZW52OiBhZGQgYmFzaWMg
c3RydWN0dXJlcyBhbmQgcHJvYmUgY2FsbCBmb3IgZXh0ZXJuYWwKICAgIGVudmJsawogIHV0aWwv
Z3J1Yi1lZGl0ZW52OiBhZGQgZnNfZW52YmxrIG9wZW4gaGVscGVyCiAgdXRpbC9ncnViLWVkaXRl
bnY6IGFkZCBmc19lbnZibGsgd3JpdGUgaGVscGVyCiAgdXRpbC9ncnViLWVkaXRlbnY6IHdpcmUg
c2V0X3ZhcmlhYmxlcyB0byBvcHRpb25hbCBmc19lbnZibGsKICB1dGlsL2dydWItZWRpdGVudjog
d2lyZSB1bnNldF92YXJpYWJsZXMgdG8gb3B0aW9uYWwgZnNfZW52YmxrCiAgdXRpbC9ncnViLWVk
aXRlbnY6IHdpcmUgbGlzdF92YXJpYWJsZXMgdG8gb3B0aW9uYWwgZnNfZW52YmxrCiAgMDBfaGVh
ZGVyLmluOiB3aXJlIGdydWIuY2ZnIHRvIHVzZSBlbnZfYmxvY2sgd2hlbiBwcmVzZW50CiAgZG9j
czogYWRkIEJ0cmZzIGVudiBibG9jayBhbmQgc3BlY2lhbCBlbnYgdmFycwogIGJ0cmZzOiB1cGRh
dGUgZG9jIGxpbmsgZm9yIGJvb3Rsb2FkZXIgc3VwcG9ydAoKIGRvY3MvZ3J1Yi50ZXhpICAgICAg
ICAgICB8ICA2MCArKysrKysKIGdydWItY29yZS9mcy9idHJmcy5jICAgICB8ICAxMiArLQogZ3J1
Yi1jb3JlL2tlcm4vbWlzYy5jICAgIHwgIDIwICsrCiBpbmNsdWRlL2dydWIvZnMuaCAgICAgICAg
fCAgIDIgKwogdGVzdHMvcHJpbnRmX3VuaXRfdGVzdC5jIHwgIDEwICsKIHV0aWwvZ3J1Yi1lZGl0
ZW52LmMgICAgICB8IDQwNyArKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKy0K
IHV0aWwvZ3J1Yi5kLzAwX2hlYWRlci5pbiB8ICAyNiArKy0KIDcgZmlsZXMgY2hhbmdlZCwgNTI4
IGluc2VydGlvbnMoKyksIDkgZGVsZXRpb25zKC0pCgotLSAKMi41MS4wCgoKX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxp
c3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3Rp
bmZvL2dydWItZGV2ZWwK
