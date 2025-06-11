Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 14381C61DB2
	for <grub-devel@archiver.kernel.org>; Wed, 11 Jun 2025 02:05:11 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uPApa-0006f1-OO; Tue, 10 Jun 2025 22:04:46 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1uPApZ-0006em-8r
 for grub-devel@gnu.org; Tue, 10 Jun 2025 22:04:45 -0400
Received: from mail-wr1-x434.google.com ([2a00:1450:4864:20::434])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1uPApW-0003Br-2c
 for grub-devel@gnu.org; Tue, 10 Jun 2025 22:04:44 -0400
Received: by mail-wr1-x434.google.com with SMTP id
 ffacd0b85a97d-3a4ef2c2ef3so4967547f8f.2
 for <grub-devel@gnu.org>; Tue, 10 Jun 2025 19:04:39 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1749607478; x=1750212278; darn=gnu.org;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to;
 bh=LQAgrFrMFVQlokeQdTqZIXGjxrna7Gv/u3gVEyGFHGk=;
 b=QJ/w8RpRMqqiuRvSD4ouOW1RZKF0t44ONmjhyzGDjgCWXEfwbs5vCGPDaA6zO1J/FA
 mCGhJQ4S6uyamlHEy+X+85iYIGK46e/cBoGj1HSmlMlsmtSTsZZaIVWb/Ny65C3G7fxc
 mn0H63et8Bk9hLjeMlVYwmAfQ7iIRvYncVkGlLqzSvTmLbgATP04OYfTXn7fWR/QdpVP
 GHyu2wa1LsIN8yEI9CEH18AxwCzjZR7JH3Oaaop7jUE/bpYSydwDHmpZljGfkSoSuQcg
 Sa06JAyfastdSM7PRfhT1x9atxcTF2gOJ/QdV7xy7lvFkAkFcN2JUdCiWfWwj5JNnmil
 gp9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1749607478; x=1750212278;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=LQAgrFrMFVQlokeQdTqZIXGjxrna7Gv/u3gVEyGFHGk=;
 b=ngwu9ia1Z1kfhPa5ZVO8Mwh/HYkAKYsgG8ChZazMAExifPMjKQLgulkG88h8s2bLzz
 gB8IwJ5fA64mL8nHD7fh0lrr4WgUKNYvpXYQmAMyFBnHhOgC8g11EXrlZrmWud0t0Lqh
 mCIrp0bhBs3b68olIrwAfcoXHzy2O9vcGS4IET+6GrvJKAi3/gx72J9tWVMrG3bwCa4x
 amLgPNEBBKgXtnbmM+TABlnoyaoGqSZ6X1MRefpek/Tdda14wQHFjODM/ybjxzSRc1Ks
 g8O0cUhURHFtPnPni4CFDg0rK5V7uoAYKCfXRF0mcI+As0h24KVHphQzEKg3rbPYlKCj
 upTw==
X-Gm-Message-State: AOJu0Yw+KSbN0CUSg9s3O4rOhAOfontkb1hguWy4HvQzk2O4HhlQAc2K
 Ccz5BYFzNAQLCPgkFfDNck65HESlMfnf3iJtq1LBIyt3S6+LQqZ4Nr6fkAgfiVm7lOQ=
X-Gm-Gg: ASbGncvEaWGJfk6LEj+MUTLkGd2m8KJqs8g226f2NLkxwpSv0VYmJcFnV9AkK70UomT
 h4VUg4/myOoRappnn3oZU5FhHCL1zMjPAlduzB89Xq7SIpZD47MMntnwwLho8sayDHSl/a5emcK
 08QBu6ly/gKPVzpe1OfeT6+fuFn6mYcbNtnkq9k92cgKFceLmlI7z6rzIJlHR8eXArP5XQRVP0U
 IIHkfgjRZaTmKIgAQUagiIP7qlccubhLpqSNXojVRpiUhdekL9Cvf0yEi0DqSiPPCxI3AE0o2tv
 F5IZ2IV/thx4duFVgEJ0HjAgu8GV6qFhO5+/PzEtTXXehU3PxGjXInLPWmyvXGaTq4lyyCfCbCt
 qzxjj8dM2XA2f/d/wDg==
X-Google-Smtp-Source: AGHT+IGo2hdnh7+y5E/q5V9mpO08vxbF1nZsrUvbqVCBcEiiKp3CnTK8pC+p3CDhcn/IhhAaT4pH0Q==
X-Received: by 2002:a05:6000:25c5:b0:3a4:dfaa:df8c with SMTP id
 ffacd0b85a97d-3a5586db77dmr951562f8f.11.1749607478489; 
 Tue, 10 Jun 2025 19:04:38 -0700 (PDT)
Received: from GaryLaptop (111-240-133-122.dynamic-ip.hinet.net.
 [111.240.133.122]) by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-b2fb8ed04fcsm2225326a12.9.2025.06.10.19.04.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 10 Jun 2025 19:04:37 -0700 (PDT)
Date: Wed, 11 Jun 2025 10:04:33 +0800
To: Stefan Berger <stefanb@linux.ibm.com>
Subject: Re: [PATCH 3/3] tests/tpm2_key_protector_test: Add tests for SHA384
 PCR bank
Message-ID: <4jk4enaklkrmi5zw2ygrrferrbpwreexqi2jtmxgnbix5kjmde@rlnnaiiguk7y>
References: <20250609074620.10129-1-glin@suse.com>
 <20250609074620.10129-4-glin@suse.com>
 <3a387e91-2a53-47da-8ea7-0758edc93ca5@linux.ibm.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <3a387e91-2a53-47da-8ea7-0758edc93ca5@linux.ibm.com>
Received-SPF: pass client-ip=2a00:1450:4864:20::434;
 envelope-from=glin@suse.com; helo=mail-wr1-x434.google.com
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
Cc: Gary Lin <glin@suse.com>, The development of GNU GRUB <grub-devel@gnu.org>,
 Daniel Kiper <daniel.kiper@oracle.com>, mchang@suse.com,
 patrick.colp@oracle.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gVHVlLCBKdW4gMTAsIDIwMjUgYXQgMDM6MTE6MjdQTSAtMDQwMCwgU3RlZmFuIEJlcmdlciB3
cm90ZToKPiAKPiAKPiBPbiA2LzkvMjUgMzo0NiBBTSwgR2FyeSBMaW4gd3JvdGU6Cj4gPiBBZGQg
YSBmZXcgbW9yZSB0ZXN0cyB0byBzZWFsIGFuZCB1bnNlYWwgdGhlIGtleSB3aXRoIHRoZSBTSEEz
ODQgUENSCj4gPiBiYW5rIGluc3RlYWQgb2YgdGhlIGRlZmF1bHQgU0hBMjU2IFBDUiBiYW5rLgo+
ID4gCj4gPiBTaWduZWQtb2ZmLWJ5OiBHYXJ5IExpbiA8Z2xpbkBzdXNlLmNvbT4KPiA+IC0tLQo+
ID4gICB0ZXN0cy90cG0yX2tleV9wcm90ZWN0b3JfdGVzdC5pbiB8IDM0ICsrKysrKysrKysrKysr
KysrKysrKysrKysrKysrLS0tCj4gPiAgIDEgZmlsZSBjaGFuZ2VkLCAzMSBpbnNlcnRpb25zKCsp
LCAzIGRlbGV0aW9ucygtKQo+ID4gCj4gPiBkaWZmIC0tZ2l0IGEvdGVzdHMvdHBtMl9rZXlfcHJv
dGVjdG9yX3Rlc3QuaW4gYi90ZXN0cy90cG0yX2tleV9wcm90ZWN0b3JfdGVzdC5pbgo+ID4gaW5k
ZXggZmFlMjdmOWU0Li41Mjc1M2QxOTEgMTAwNjQ0Cj4gPiAtLS0gYS90ZXN0cy90cG0yX2tleV9w
cm90ZWN0b3JfdGVzdC5pbgo+ID4gKysrIGIvdGVzdHMvdHBtMl9rZXlfcHJvdGVjdG9yX3Rlc3Qu
aW4KPiA+IEBAIC0xMzYsMTYgKzEzNiwyOCBAQCBkb25lCj4gPiAgICMgRXhwb3J0IHRoZSBUQ1RJ
IHZhcmlhYmxlIGZvciB0cG0yLXRvb2xzCj4gPiAgIGV4cG9ydCBUUE0yVE9PTFNfVENUST0iZGV2
aWNlOiR7dHBtMmRldn0iCj4gPiArIyBDaGVjayBpZiB0aGUgc2hhMzg0IGJhbmsgaXMgYXZhaWxh
YmxlCj4gPiAraWYgWyAiJCh0cG0yX2dldGNhcCBwY3JzIHwgZ3JlcCBzaGEzODQpIiAhPSAiIiBd
OyB0aGVuCj4gPiArICAgIHdpdGhfc2hhMzg0PXRydWUKPiA+ICtmaQo+ID4gKwo+ID4gICAjIEV4
dGVuZCBQQ1IgMAo+ID4gICB0cG0yX3BjcmV4dGVuZCAwOnNoYTI1Nj0kKGVjaG8gInRlc3QwIiB8
IHNoYTI1NnN1bSB8IGN1dCAtZCAnICcgLWYgMSkgfHwgZXhpdCA5OQo+ID4gK2lmIFsgIiR7d2l0
aF9zaGEzODR9IiA9ICJ0cnVlIiBdOyB0aGVuCj4gPiArICAgIHRwbTJfcGNyZXh0ZW5kIDA6c2hh
Mzg0PSQoZWNobyAidGVzdDAiIHwgc2hhMzg0c3VtIHwgY3V0IC1kICcgJyAtZiAxKSB8fCBleGl0
IDk5Cj4gPiArZmkKPiA+ICAgIyBFeHRlbmQgUENSIDEKPiA+ICAgdHBtMl9wY3JleHRlbmQgMTpz
aGEyNTY9JChlY2hvICJ0ZXN0MSIgfCBzaGEyNTZzdW0gfCBjdXQgLWQgJyAnIC1mIDEpIHx8IGV4
aXQgOTkKPiA+ICtpZiBbICIke3dpdGhfc2hhMzg0fSIgPSAidHJ1ZSIgXTsgdGhlbgo+ID4gKyAg
ICB0cG0yX3BjcmV4dGVuZCAxOnNoYTM4ND0kKGVjaG8gInRlc3QxIiB8IHNoYTM4NHN1bSB8IGN1
dCAtZCAnICcgLWYgMSkgfHwgZXhpdCA5OQo+ID4gK2ZpCj4gPiAgIHRwbTJfc2VhbF91bnNlYWwo
KSB7Cj4gPiAgICAgICBzcmtfYWxnPSIkMSIKPiA+ICAgICAgIGhhbmRsZV90eXBlPSIkMiIKPiA+
ICAgICAgIHNya190ZXN0PSIkMyIKPiA+ICsgICAgcGNyX2Jhbms9IiQ0Igo+IAo+IEkgd291bGQg
bm93IGFkanVzdCBhbGwgZXhpc3RpbmcgY2FsbGVycyB0byBwYXNzIGEgNHRoIGFyZ3VtZW50ICIi
IHNvIHRoYXQKPiB0aGUgbnVtYmVyIG9mIGFyZ3VtZW50cyBtYXRjaC4KPiAKSSB3YXMgdGhpbmtp
bmcgYWJvdXQgbWluaW1pemluZyB0aGUgZGlmZiwgYnV0IGFkZGluZyB0aGUgNHRoIGFyZ3VtZW50
IGlzCmJldHRlciBpbiB0aGUgbG9uZyBydW4uCgpXaWxsIGZpeCB0aGF0IGluIHYyLgoKVGhhbmtz
LAoKR2FyeSBMaW4KCj4gPiAgICAgICBncnViX3Nya19hbGc9JHtzcmtfYWxnfQo+ID4gQEAgLTE2
NCwxMyArMTc2LDE3IEBAIHRwbTJfc2VhbF91bnNlYWwoKSB7Cj4gPiAgIAlleHRyYV9vcHQ9IiR7
ZXh0cmFfb3B0fSAtLXRwbTItYXN5bW1ldHJpYz0ke3Nya19hbGd9Igo+ID4gICAgICAgZmkKPiA+
ICsgICAgaWYgWyAiJHtwY3JfYmFua30iID0gIiIgXTsgdGhlbgo+ID4gKyAgICAgICAgcGNyX2Jh
bms9InNoYTI1NiIKPiA+ICsgICAgZmkKPiA+ICsKPiAKPiBUbyBhdm9pZCB0aGlzIHRoZSA0dGgg
YXJndW1lbnQgc2hvdWxkIHByb2JhYmx5IGJlICJzaGEyNTYiIGZvciBhbGwgZXhpc3RpbmcKPiBj
YWxsZXJzLgo+IAo+ID4gICAgICAgIyBTZWFsIHRoZSBwYXNzd29yZCB3aXRoIGdydWItcHJvdGVj
dAo+ID4gICAgICAgZ3J1Yi1wcm90ZWN0ICR7ZXh0cmFfb3B0fSBcCj4gPiAgIAktLXRwbTItZGV2
aWNlPSIke3RwbTJkZXZ9IiBcCj4gPiAgIAktLWFjdGlvbj1hZGQgXAo+ID4gICAJLS1wcm90ZWN0
b3I9dHBtMiBcCj4gPiAgIAktLXRwbTJrZXkgXAo+ID4gLQktLXRwbTItYmFuaz1zaGEyNTYgXAo+
ID4gKwktLXRwbTItYmFuaz0iJHtwY3JfYmFua30iIFwKPiA+ICAgCS0tdHBtMi1wY3JzPTAsMSBc
Cj4gPiAgIAktLXRwbTIta2V5ZmlsZT0iJHtsdWtza2V5ZmlsZX0iIFwKPiA+ICAgCS0tdHBtMi1v
dXRmaWxlPSIke3NlYWxlZGtleX0iIHx8IHJldD0kPwo+ID4gQEAgLTIyOCw2ICsyNDQsNyBAQCBF
T0YKPiA+ICAgdHBtMl9zZWFsX3Vuc2VhbF9udigpIHsKPiA+ICAgICAgIGhhbmRsZV90eXBlPSIk
MSIKPiA+ICAgICAgIGtleV90eXBlPSIkMiIKPiA+ICsgICAgcGNyX2Jhbms9IiQzIgo+IAo+IFNh
bWUgY29tbWVudHMgaGVyZS4uLgo+IAo+ID4gICAgICAgZXh0cmFfb3B0PSIiCj4gPiAgICAgICBl
eHRyYV9ncnViX29wdD0iIgo+ID4gQEAgLTIzOCwxMCArMjU1LDE0IEBAIHRwbTJfc2VhbF91bnNl
YWxfbnYoKSB7Cj4gPiAgIAludl9pbmRleD0iMHg4MTAwMDAwMCIKPiA+ICAgICAgIGZpCj4gPiAr
ICAgIGlmIFsgIiR7cGNyX2Jhbmt9IiA9ICIiIF07IHRoZW4KPiA+ICsgICAgICAgIHBjcl9iYW5r
PSJzaGEyNTYiCj4gPiArICAgIGZpCj4gPiArCj4gLi4uIGFuZCBoZXJlLgo+IAo+ID4gICAgICAg
aWYgWyAiJGtleV90eXBlIiA9ICJ0cG0ya2V5IiBdOyB0aGVuCj4gPiAgIAlleHRyYV9vcHQ9Ii0t
dHBtMmtleSIKPiA+ICAgICAgIGVsc2UKPiA+IC0JZXh0cmFfZ3J1Yl9vcHQ9Ii0tcGNycz0wLDEi
Cj4gPiArCWV4dHJhX2dydWJfb3B0PSItLXBjcnM9MCwxIC1iICR7cGNyX2Jhbmt9Igo+ID4gICAg
ICAgZmkKPiA+ICAgICAgIGdydWJfY2ZnPSR7dHBtMnRlc3RkaXJ9L3Rlc3RjYXNlLmNmZwo+ID4g
QEAgLTI1MSw3ICsyNzIsNyBAQCB0cG0yX3NlYWxfdW5zZWFsX252KCkgewo+ID4gICAJLS10cG0y
LWRldmljZT0iJHt0cG0yZGV2fSIgXAo+ID4gICAJLS1hY3Rpb249YWRkIFwKPiA+ICAgCS0tcHJv
dGVjdG9yPXRwbTIgXAo+ID4gLQktLXRwbTItYmFuaz1zaGEyNTYgXAo+ID4gKwktLXRwbTItYmFu
az0iJHtwY3JfYmFua30iIFwKPiA+ICAgCS0tdHBtMi1wY3JzPTAsMSBcCj4gPiAgIAktLXRwbTIt
a2V5ZmlsZT0iJHtsdWtza2V5ZmlsZX0iIFwKPiA+ICAgCS0tdHBtMi1udmluZGV4PSIke252X2lu
ZGV4fSIgfHwgcmV0PSQ/Cj4gPiBAQCAtMzAwLDYgKzMyMSw5IEBAIHNya3Rlc3RzKz0oIlJTQSBw
ZXJzaXN0ZW50IG5vX2ZhbGxiYWNrX3NyayIpCj4gPiAgIHNya3Rlc3RzKz0oIkVDQyBwZXJzaXN0
ZW50IG5vX2ZhbGxiYWNrX3NyayIpCj4gPiAgIHNya3Rlc3RzKz0oIlJTQSB0cmFuc2llbnQgZmFs
bGJhY2tfc3JrIikKPiA+ICAgc3JrdGVzdHMrPSgiRUNDIHRyYW5zaWVudCBmYWxsYmFja19zcmsi
KQo+ID4gK2lmIFsgIiR7d2l0aF9zaGEzODR9IiA9ICJ0cnVlIiBdOyB0aGVuCj4gPiArICAgIHNy
a3Rlc3RzKz0oImRlZmF1bHQgdHJhbnNpZW50IG5vX2ZhbGxiYWNrX3NyayBzaGEzODQiKQo+ID4g
K2ZpCj4gPiAgIGV4aXRfc3RhdHVzPTAKPiA+IEBAIC0zMjIsNiArMzQ2LDEwIEBAIGRlY2xhcmUg
LWEgbnZ0ZXN0cz0oKQo+ID4gICBudnRlc3RzKz0oInBlcnNpc3RlbnQgcmF3IikKPiA+ICAgbnZ0
ZXN0cys9KCJudmluZGV4IHJhdyIpCj4gPiAgIG52dGVzdHMrPSgibnZpbmRleCB0cG0ya2V5IikK
PiA+ICtpZiBbICIke3dpdGhfc2hhMzg0fSIgPSAidHJ1ZSIgXTsgdGhlbgo+ID4gKyAgICBudnRl
c3RzKz0oInBlcnNpc3RlbnQgcmF3IHNoYTM4NCIpCj4gPiArICAgIG52dGVzdHMrPSgibnZpbmRl
eCB0cG0ya2V5IHNoYTM4NCIpCj4gPiArZmkKPiA+ICAgZm9yIGkgaW4gIiR7IW52dGVzdHNbQF19
IjsgZG8KPiA+ICAgICAgIHRwbTJfc2VhbF91bnNlYWxfbnYgJHtudnRlc3RzWyRpXX0gfHwgcmV0
PSQ/Cj4gCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpH
cnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5n
bnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
