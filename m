Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 33416C282C5
	for <grub-devel@archiver.kernel.org>; Sat,  1 Mar 2025 02:55:08 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1toCzz-0000Vf-4Z; Fri, 28 Feb 2025 21:54:43 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1toCzq-0000Nh-EX
 for grub-devel@gnu.org; Fri, 28 Feb 2025 21:54:37 -0500
Received: from mail-qv1-xf33.google.com ([2607:f8b0:4864:20::f33])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1toCzo-00064N-7j
 for grub-devel@gnu.org; Fri, 28 Feb 2025 21:54:34 -0500
Received: by mail-qv1-xf33.google.com with SMTP id
 6a1803df08f44-6e892e0eb74so21999226d6.3
 for <grub-devel@gnu.org>; Fri, 28 Feb 2025 18:54:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1740797670;
 x=1741402470; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to;
 bh=rIAZDWH80mInFn0oox0lremrmJPBN8paYEds2aneyaY=;
 b=yxNhWYUWkPD6K1fBmvVmFm0BDelcxuXUXoOv2+CNBA3GaS+cvQjz4ZR0r3GE1e/tNR
 rTR3PzZ8H9s5o45L/cehKAiofp12aMbkyYxAn2RdwnC5oC7PuDMgvNWPEiH4qGZu0bK/
 Q6JlZ3xSrOegZd8sevRv1e3X2nJQ/cy/RiJSeuD2L4AdHJTbNfig9X0UgjurJSQlmjHN
 wkcW2yNjJhdbANqeuxaXgEtVL34R3NGEpzcT+gndquZz+JnJDyeeKJ06elBSSP+IEGj+
 XD6ugBVvSn85+RSFlTvso2mpeQPrFIZpBlTgsCCObDElMKsmlm0O/PuOG/MjoLzPi0so
 yTxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1740797670; x=1741402470;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=rIAZDWH80mInFn0oox0lremrmJPBN8paYEds2aneyaY=;
 b=qgmhqWkuOBy+xNX+qVkweT64cd+aWD+keWIo01CexZFEXJsyN/ErwPHr2ck1ADm6yv
 SjuSJFfFfKOYAVOmlTD0r+TMZHlSPKrtyZGb68/B3zdvbFikf5UcVIrgJOTBrkRqJJUJ
 EcJFNXRSipkNSWkBi6ics1EdNRnActCh71cd6CXFNuayWEPMkCYrU6OWmTDZ8aoyMRdD
 +Sfc2fHIve3jbBG3sy1cgJ0Gsl0cg25vj51cUKgERQc2fvs4zGrtAYNiRMc0UXcxRDJN
 r/ZgfTfZGnPppkD3BI/ZyrjYGNck/VNASFi/P+zQNzm6MdHhNcLdTFq5ItknsPUxUTLd
 T9ig==
X-Gm-Message-State: AOJu0Yx5fuHFKLgpW285rznG+uNThoevjKogaaKHQRtvRegMPEsQke5D
 kGdliq+d5ngGclIUvEraY3lUs02pHbHSmmOWANIa9gZ3YyqtToLZusBlkGiYirHeyZqNOvOON1M
 =
X-Gm-Gg: ASbGncspWJRKAmA6iSJzVxQjAu2PrTTcMiiIsHmdP6v51CENwEW7HRh8GrWUkVhbw2N
 2J2I8e8n0nN8nr30kV/Q4/1DduUhkadNtrinK1YM8qvFLZYlcZtD6jqk/TASfeJsl2o9E9k2aLn
 lDrakQPgJlTGINDmtLTT6U5F/TN6n6rqoJKbtGB+8oAJcUNTrDk+0Ewd8SzYkjG1nmeS0btCI+5
 UCqgmSxGIoUvY1nj4P3Gu3WvMYpW5OW8piVPtK9uvvwgbwaR4PuYRg8ylc/RXQuy2KNdqtw2DGn
 /uzLpEJDjQYr8TjhYsEoDKl132+ArGFbvORyLaPob9QDoSiFbyJg4lugy72BiBzV
X-Google-Smtp-Source: AGHT+IHGyv1z507BfmJe4EyVxl0rtm5b3WOC/Gh7YLdT8rMHMTmwiSeHaHx6oD2N4kvbKY9Fkf+xJQ==
X-Received: by 2002:a05:6214:da8:b0:6d8:a39e:32a4 with SMTP id
 6a1803df08f44-6e8a0d38c31mr99546436d6.25.1740797670278; 
 Fri, 28 Feb 2025 18:54:30 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-6e8976d9d47sm28623486d6.96.2025.02.28.18.54.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 28 Feb 2025 18:54:30 -0800 (PST)
Date: Fri, 28 Feb 2025 20:54:20 -0600
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v2] acpi: Use options enum to index command options
Message-ID: <20250228205420.5fba1b72@crass-HP-ZBook-15-G2>
In-Reply-To: <20250228143928.6bkec7hzsnef6ojm@tomti.i.net-space.pl>
References: <20250103061114.49291-1-development@efficientek.com>
 <20250228143928.6bkec7hzsnef6ojm@tomti.i.net-space.pl>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.41; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::f33;
 envelope-from=development@efficientek.com; helo=mail-qv1-xf33.google.com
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

T24gRnJpLCAyOCBGZWIgMjAyNSAxNTozOToyOCArMDEwMApEYW5pZWwgS2lwZXIgPGRraXBlckBu
ZXQtc3BhY2UucGw+IHdyb3RlOgoKPiBPbiBGcmksIEphbiAwMywgMjAyNSBhdCAxMjoxMToxNEFN
IC0wNjAwLCBHbGVubiBXYXNoYnVybiB3cm90ZToKPiA+IFNpZ25lZC1vZmYtYnk6IEdsZW5uIFdh
c2hidXJuIDxkZXZlbG9wbWVudEBlZmZpY2llbnRlay5jb20+Cj4gPiAtLS0KPiA+IFRoaXMgc2hv
dWxkIGJlIGEgcXVpY2sgcmV2aWV3Lgo+ID4KPiA+IHYyOiBSZWJhc2UgdG8gY3VycmVudCBtYXN0
ZXIKPiA+Cj4gPiBHbGVubgo+ID4gLS0tCj4gPiBSYW5nZS1kaWZmIGFnYWluc3QgdjE6Cj4gPiAx
OiAgZmJhZjJlYjE0MjMxICEgMTogIDhiMTRmY2Y2MmY4OCBhY3BpOiBVc2Ugb3B0aW9ucyBlbnVt
IHRvIGluZGV4IGNvbW1hbmQgb3B0aW9ucwo+ID4gICAgIEBAIGdydWItY29yZS9jb21tYW5kcy9h
Y3BpLmMKPiA+ICAgICAgICAgeyJleGNsdWRlIiwgJ3gnLCAwLAo+ID4gICAgICAgICAgTl8oIkRv
bid0IGxvYWQgaG9zdCB0YWJsZXMgc3BlY2lmaWVkIGJ5IGNvbW1hLXNlcGFyYXRlZCBsaXN0LiIp
LAo+ID4gICAgICBAQCBncnViLWNvcmUvY29tbWFuZHMvYWNwaS5jOiBncnViX2NtZF9hY3BpIChz
dHJ1Y3QgZ3J1Yl9leHRjbWRfY29udGV4dCAqY3R4dCwgaW50IGFyZ2MsIGNoYXIgKiphcmdzKQo+
ID4gICAgIC0gICAgICAgLyogUlNEVCBjb25zaXN0cyBvZiBoZWFkZXIgYW5kIGFuIGFycmF5IG9m
IDMyLWJpdCBwb2ludGVycy4gKi8KPiA+ICAgICAtICAgICAgIHN0cnVjdCBncnViX2FjcGlfdGFi
bGVfaGVhZGVyICpyc2R0Owo+ID4gICAgICsgICAgICAgZ3J1Yl9zaXplX3QgdGJsX2FkZHJfc2l6
ZTsKPiA+ICAgICArICAgICAgIHN0cnVjdCBncnViX2FjcGlfdGFibGVfaGVhZGVyICp0YWJsZV9o
ZWFkOwo+ID4KPiA+ICAgICAgLSAgICAgIGV4Y2x1ZGUgPSBzdGF0ZVswXS5zZXQgPyBncnViX3N0
cmR1cCAoc3RhdGVbMF0uYXJnKSA6IDA7Cj4gPiAgICAgICsgICAgICBleGNsdWRlID0gc3RhdGVb
T1BUSU9OX0VYQ0xVREVdLnNldCA/IGdydWJfc3RyZHVwIChzdGF0ZVtPUFRJT05fRVhDTFVERV0u
YXJnKSA6IDA7Cj4gPgo+ID4gIGdydWItY29yZS9jb21tYW5kcy9hY3BpLmMgfCA0NiArKysrKysr
KysrKysrKysrKysrKysrKysrLS0tLS0tLS0tLS0tLS0KPiA+ICAxIGZpbGUgY2hhbmdlZCwgMzAg
aW5zZXJ0aW9ucygrKSwgMTYgZGVsZXRpb25zKC0pCj4gPgo+ID4gZGlmZiAtLWdpdCBhL2dydWIt
Y29yZS9jb21tYW5kcy9hY3BpLmMgYi9ncnViLWNvcmUvY29tbWFuZHMvYWNwaS5jCj4gPiBpbmRl
eCA3N2JlOTlhNTg3OWMuLjQyOWVlNmYxNDgzNCAxMDA2NDQKPiA+IC0tLSBhL2dydWItY29yZS9j
b21tYW5kcy9hY3BpLmMKPiA+ICsrKyBiL2dydWItY29yZS9jb21tYW5kcy9hY3BpLmMKPiA+IEBA
IC0zOCw2ICszOCwyMCBAQAo+ID4KPiA+ICBHUlVCX01PRF9MSUNFTlNFICgiR1BMdjMrIik7Cj4g
Pgo+ID4gK2VudW0KPiA+ICsgIHsKPiA+ICsgICAgT1BUSU9OX0VYQ0xVREUsCj4gCj4gU2hvdWxk
IG5vdCB5b3UgZXhwbGljaXRseSBzZXQgT1BUSU9OX0VYQ0xVREUgdG8gMD8KClNlZW1zIHJlYXNv
bmFibGUuCgo+IAo+ID4gKyAgICBPUFRJT05fTE9BRF9PTkxZLAo+ID4gKyAgICBPUFRJT05fVjEs
Cj4gPiArICAgIE9QVElPTl9WMiwKPiA+ICsgICAgT1BUSU9OX09FTUlELAo+ID4gKyAgICBPUFRJ
T05fT0VNVEFCTEUsCj4gPiArICAgIE9QVElPTl9PRU1UQUJMRVJFViwKPiA+ICsgICAgT1BUSU9O
X09FTVRBQkxFQ1JFQVRPUiwKPiA+ICsgICAgT1BUSU9OX09FTVRBQkxFQ1JFQVRPUlJFViwKPiA+
ICsgICAgT1BUSU9OX05PX0VCREEKPiA+ICsgIH07Cj4gPiArCj4gPiAgc3RhdGljIGNvbnN0IHN0
cnVjdCBncnViX2FyZ19vcHRpb24gb3B0aW9uc1tdID0gewo+ID4gICAgeyJleGNsdWRlIiwgJ3gn
LCAwLAo+ID4gICAgIE5fKCJEb24ndCBsb2FkIGhvc3QgdGFibGVzIHNwZWNpZmllZCBieSBjb21t
YS1zZXBhcmF0ZWQgbGlzdC4iKSwKPiA+IEBAIC00OTcsMTQgKzUxMSwxNCBAQCBncnViX2NtZF9h
Y3BpIChzdHJ1Y3QgZ3J1Yl9leHRjbWRfY29udGV4dCAqY3R4dCwgaW50IGFyZ2MsIGNoYXIgKiph
cmdzKQo+ID4gICAgICAgIGdydWJfc2l6ZV90IHRibF9hZGRyX3NpemU7Cj4gPiAgICAgICAgc3Ry
dWN0IGdydWJfYWNwaV90YWJsZV9oZWFkZXIgKnRhYmxlX2hlYWQ7Cj4gPgo+ID4gLSAgICAgIGV4
Y2x1ZGUgPSBzdGF0ZVswXS5zZXQgPyBncnViX3N0cmR1cCAoc3RhdGVbMF0uYXJnKSA6IDA7Cj4g
PiArICAgICAgZXhjbHVkZSA9IHN0YXRlW09QVElPTl9FWENMVURFXS5zZXQgPyBncnViX3N0cmR1
cCAoc3RhdGVbT1BUSU9OX0VYQ0xVREVdLmFyZykgOiAwOwo+ID4gICAgICAgIGlmIChleGNsdWRl
KQo+ID4gIAl7Cj4gPiAgCSAgZm9yIChwdHIgPSBleGNsdWRlOyAqcHRyOyBwdHIrKykKPiA+ICAJ
ICAgICpwdHIgPSBncnViX3RvbG93ZXIgKCpwdHIpOwo+ID4gIAl9Cj4gPgo+ID4gLSAgICAgIGxv
YWRfb25seSA9IHN0YXRlWzFdLnNldCA/IGdydWJfc3RyZHVwIChzdGF0ZVsxXS5hcmcpIDogMDsK
PiA+ICsgICAgICBsb2FkX29ubHkgPSBzdGF0ZVtPUFRJT05fRVhDTFVERV0uc2V0ID8gZ3J1Yl9z
dHJkdXAgKHN0YXRlW09QVElPTl9FWENMVURFXS5hcmcpIDogMDsKPiAKPiBzL09QVElPTl9FWENM
VURFL09QVElPTl9MT0FEX09OTFkvCgpHb29kIGNhdGNoLiBJJ2xsIHNlbmQgYSB2MiBzaG9ydGx5
LgoKR2xlbm4KCj4gCj4gPiAgICAgICAgaWYgKGxvYWRfb25seSkKPiA+ICAJewo+ID4gIAkgIGZv
ciAocHRyID0gbG9hZF9vbmx5OyAqcHRyOyBwdHIrKykKPiA+IEBAIC02MjMsMjYgKzYzNywyNiBA
QCBncnViX2NtZF9hY3BpIChzdHJ1Y3QgZ3J1Yl9leHRjbWRfY29udGV4dCAqY3R4dCwgaW50IGFy
Z2MsIGNoYXIgKiphcmdzKQo+ID4gICAgICB9Cj4gPgo+ID4gICAgLyogRG9lcyB1c2VyIHNwZWNp
ZnkgdmVyc2lvbnMgdG8gZ2VuZXJhdGU/ICovCj4gPiAtICBpZiAoc3RhdGVbMl0uc2V0IHx8IHN0
YXRlWzNdLnNldCkKPiA+ICsgIGlmIChzdGF0ZVtPUFRJT05fVjFdLnNldCB8fCBzdGF0ZVtPUFRJ
T05fVjJdLnNldCkKPiA+ICAgICAgewo+ID4gLSAgICAgIHJldjEgPSBzdGF0ZVsyXS5zZXQ7Cj4g
PiAtICAgICAgaWYgKHN0YXRlWzNdLnNldCkKPiA+ICsgICAgICByZXYxID0gc3RhdGVbT1BUSU9O
X1YxXS5zZXQ7Cj4gPiArICAgICAgaWYgKHN0YXRlW09QVElPTl9WMl0uc2V0KQo+ID4gIAlyZXYy
ID0gcmV2MiA/IDogMjsKPiA+ICAgICAgICBlbHNlCj4gPiAgCXJldjIgPSAwOwo+ID4gICAgICB9
Cj4gPgo+ID4gICAgLyogRG9lcyB1c2VyIG92ZXJyaWRlIHJvb3QgaGVhZGVyIGluZm9ybWF0aW9u
PyAqLwo+ID4gLSAgaWYgKHN0YXRlWzRdLnNldCkKPiA+IC0gICAgZ3J1Yl9zdHJuY3B5IChyb290
X29lbWlkLCBzdGF0ZVs0XS5hcmcsIHNpemVvZiAocm9vdF9vZW1pZCkpOwo+ID4gLSAgaWYgKHN0
YXRlWzVdLnNldCkKPiA+IC0gICAgZ3J1Yl9zdHJuY3B5IChyb290X29lbXRhYmxlLCBzdGF0ZVs1
XS5hcmcsIHNpemVvZiAocm9vdF9vZW10YWJsZSkpOwo+ID4gLSAgaWYgKHN0YXRlWzZdLnNldCkK
PiA+IC0gICAgcm9vdF9vZW1yZXYgPSBncnViX3N0cnRvdWwgKHN0YXRlWzZdLmFyZywgMCwgMCk7
Cj4gPiAtICBpZiAoc3RhdGVbN10uc2V0KQo+ID4gLSAgICBncnViX3N0cm5jcHkgKHJvb3RfY3Jl
YXRvcl9pZCwgc3RhdGVbN10uYXJnLCBzaXplb2YgKHJvb3RfY3JlYXRvcl9pZCkpOwo+ID4gLSAg
aWYgKHN0YXRlWzhdLnNldCkKPiA+IC0gICAgcm9vdF9jcmVhdG9yX3JldiA9IGdydWJfc3RydG91
bCAoc3RhdGVbOF0uYXJnLCAwLCAwKTsKPiA+ICsgIGlmIChzdGF0ZVtPUFRJT05fT0VNSURdLnNl
dCkKPiA+ICsgICAgZ3J1Yl9zdHJuY3B5IChyb290X29lbWlkLCBzdGF0ZVtPUFRJT05fT0VNSURd
LmFyZywgc2l6ZW9mIChyb290X29lbWlkKSk7Cj4gPiArICBpZiAoc3RhdGVbT1BUSU9OX09FTVRB
QkxFXS5zZXQpCj4gPiArICAgIGdydWJfc3RybmNweSAocm9vdF9vZW10YWJsZSwgc3RhdGVbT1BU
SU9OX09FTVRBQkxFXS5hcmcsIHNpemVvZiAocm9vdF9vZW10YWJsZSkpOwo+ID4gKyAgaWYgKHN0
YXRlW09QVElPTl9PRU1UQUJMRVJFVl0uc2V0KQo+ID4gKyAgICByb290X29lbXJldiA9IGdydWJf
c3RydG91bCAoc3RhdGVbT1BUSU9OX09FTVRBQkxFUkVWXS5hcmcsIDAsIDApOwo+ID4gKyAgaWYg
KHN0YXRlW09QVElPTl9PRU1UQUJMRUNSRUFUT1JdLnNldCkKPiA+ICsgICAgZ3J1Yl9zdHJuY3B5
IChyb290X2NyZWF0b3JfaWQsIHN0YXRlW09QVElPTl9PRU1UQUJMRUNSRUFUT1JdLmFyZywgc2l6
ZW9mIChyb290X2NyZWF0b3JfaWQpKTsKPiA+ICsgIGlmIChzdGF0ZVtPUFRJT05fT0VNVEFCTEVD
UkVBVE9SUkVWXS5zZXQpCj4gPiArICAgIHJvb3RfY3JlYXRvcl9yZXYgPSBncnViX3N0cnRvdWwg
KHN0YXRlW09QVElPTl9PRU1UQUJMRUNSRUFUT1JSRVZdLmFyZywgMCwgMCk7Cj4gPgo+ID4gICAg
LyogTG9hZCB1c2VyIHRhYmxlcyAqLwo+ID4gICAgZm9yIChpID0gMDsgaSA8IGFyZ2M7IGkrKykK
PiA+IEBAIC03NTgsNyArNzcyLDcgQEAgZ3J1Yl9jbWRfYWNwaSAoc3RydWN0IGdydWJfZXh0Y21k
X2NvbnRleHQgKmN0eHQsIGludCBhcmdjLCBjaGFyICoqYXJncykKPiA+ICAgIGFjcGlfdGFibGVz
ID0gMDsKPiA+Cj4gPiAgI2lmIGRlZmluZWQgKF9faTM4Nl9fKSB8fCBkZWZpbmVkIChfX3g4Nl82
NF9fKQo+ID4gLSAgaWYgKCEgc3RhdGVbOV0uc2V0KQo+ID4gKyAgaWYgKCEgc3RhdGVbT1BUSU9O
X05PX0VCREFdLnNldCkKPiA+ICAgICAgewo+ID4gICAgICAgIGdydWJfZXJyX3QgZXJyOwo+ID4g
ICAgICAgIGVyciA9IGdydWJfYWNwaV9jcmVhdGVfZWJkYSAoKTsKPiAKPiBEYW5pZWwKCl9fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFp
bGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1h
bi9saXN0aW5mby9ncnViLWRldmVsCg==
