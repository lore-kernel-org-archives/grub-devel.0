Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id CB985E67493
	for <grub-devel@archiver.kernel.org>; Fri,  1 Nov 2024 02:04:03 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t6h0d-0005sB-28; Thu, 31 Oct 2024 22:03:31 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1t6h0b-0005s2-75
 for grub-devel@gnu.org; Thu, 31 Oct 2024 22:03:29 -0400
Received: from mail-wm1-x341.google.com ([2a00:1450:4864:20::341])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1t6h0V-00036W-4o
 for grub-devel@gnu.org; Thu, 31 Oct 2024 22:03:28 -0400
Received: by mail-wm1-x341.google.com with SMTP id
 5b1f17b1804b1-4315839a7c9so13377155e9.3
 for <grub-devel@gnu.org>; Thu, 31 Oct 2024 19:03:22 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1730426601; x=1731031401; darn=gnu.org;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :mime-version:references:message-id:subject:cc:to:from:date:from:to
 :cc:subject:date:message-id:reply-to;
 bh=c3HTpkK/6rOnBwK9rVHoVQnaRXDAI8C0H6Zj6Gx0gs0=;
 b=FrWOipKM1N75I+DB1YLNttSeSeiARBpswxnjsCqyqcEQCLdmuImul3vRDZmEKAa3b6
 xhOir7nlu3hK4P0vgXI9r7cAeCBNJwgEJK19hmSJP8YBazHODPVW4q6C0YFQSCgyeLRn
 MJ6/Tb7RfdTfuRjW4QV/MjH2phtdX96XE1hmfiZfLV9TQ2Dd/rsC2KzAtglssy7E6LRw
 Ezi/AWi+SXcLg9PJTH3h2in6qfF//Z+bjxAf+CyIXXlMUJ18+qMEBCxSAe7eZpan9ah2
 5ALM3KeUJd79RX5nf5bvVAQHtWFYlh0F97M5RNM0XpJ/pVLe9cQGTjL4+fjMiA+9Yu9r
 kdqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1730426601; x=1731031401;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :mime-version:references:message-id:subject:cc:to:from:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=c3HTpkK/6rOnBwK9rVHoVQnaRXDAI8C0H6Zj6Gx0gs0=;
 b=Np/rzYAbH/xnlG+rIrK1EZ4lt7iUhn9491g02Ezpfpvy0iWROsbT0q+afhO1V5/X32
 U8sHWgMaM/HSjxVInseAfHba3g4IiTRsKndQp3Bf96EvSrIIHMrxlBM4VIr75qta56SA
 MlF4f7X2hJNP2FVnaCw77CnEdNmvc0xWAEVZ+QwV05d7Ko76OPHbZ5ohnJ+1ltYTMcXf
 1T/HhDsD9MHAna5kwMfc7u5N1r9W62slqb7+4qeB69vkhsVDpHov41jY4i4lqOasfRVY
 afpgJcN3tJqfGNFKISa5kih+NloWqdRP0EV3zgSGWL5rTIvdyus/WpbdJ5WvST1mayVL
 FfGw==
X-Gm-Message-State: AOJu0Yx/Gc7xQXkUpbfGnIVWGQwhWhV++AI+YttvwNxDZHuvjboV9+/i
 RI7JO7ZeoOwGbG23IbqmaG6KBZyiWdsjJHq7wuw/DIMSuWJ7uz/GjvfruCnt/9AK3a7krmxK+4u
 gYf6aig==
X-Google-Smtp-Source: AGHT+IFR89OkHvE1YXv01JByoOfzn68TiShQkXwtMIf7DHs3ByuAUtHYHGxa4ReAw6W1xofwU1uTkg==
X-Received: by 2002:a05:6000:cc7:b0:37d:4e03:ff86 with SMTP id
 ffacd0b85a97d-380611fe549mr13300507f8f.49.1730426600715; 
 Thu, 31 Oct 2024 19:03:20 -0700 (PDT)
Received: from localhost
 (2001-b011-300c-131a-7e57-58ff-fec7-948b.dynamic-ip6.hinet.net.
 [2001:b011:300c:131a:7e57:58ff:fec7:948b])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-720bc1b9ca6sm1802665b3a.33.2024.10.31.19.03.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Oct 2024 19:03:20 -0700 (PDT)
Date: Fri, 1 Nov 2024 10:03:16 +0800
To: Daniel Kiper <dkiper@net-space.pl>
Subject: Re: [PATCH] kern/main: Fix cmdpath in root directory
Message-ID: <6pqm2zxntm7n5rnjfamwce2nwx2jlqmqzv4ar5qhcjst6vjlmm@vyhwhplr2ukm>
References: <20241029075718.377757-1-mchang@suse.com>
 <20241030161248.dw7x6i3qsy6pgxzc@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20241030161248.dw7x6i3qsy6pgxzc@tomti.i.net-space.pl>
Received-SPF: pass client-ip=2a00:1450:4864:20::341;
 envelope-from=mchang@suse.com; helo=mail-wm1-x341.google.com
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
Cc: Michael Chang <mchang@suse.com>, grub-devel@gnu.org, lsandova@redhat.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gV2VkLCBPY3QgMzAsIDIwMjQgYXQgMDU6MTI6NDhQTSBHTVQsIERhbmllbCBLaXBlciB3cm90
ZToKPiBBZGRpbmcgTGVvLi4uCj4gCj4gT24gVHVlLCBPY3QgMjksIDIwMjQgYXQgMDM6NTc6MThQ
TSArMDgwMCwgTWljaGFlbCBDaGFuZyB2aWEgR3J1Yi1kZXZlbCB3cm90ZToKPiA+IFRoZSAiY21k
cGF0aCIgZW52aXJvbm1lbnQgdmFyaWFibGUgaXMgc2V0IGF0IHN0YXJ0dXAgdG8gdGhlIGxvY2F0
aW9uCj4gPiBmcm9tIHdoaWNoIHRoZSBncnViIGltYWdlIGlzIGxvYWRlZC4gSXQgaW5jbHVkZXMg
YSBkZXZpY2UgcGFydCBhbmQsCj4gPiBvcHRpb25hbGx5LCBhbiBhYnNvbHV0ZSBkaXJlY3Rvcnkg
bmFtZSBpZiB0aGUgZ3J1YiBpbWFnZSBpcyBib290ZWQgYXMgYQo+ID4gZmlsZSBpbiBhIGxvY2Fs
IGZpbGUtc3lzdGVtIGRpcmVjdG9yeSwgb3IgaW4gYSByZW1vdGUgc2VydmVyIGRpcmVjdG9yeSwK
PiA+IGxpa2UgVEZUUC4KPiA+Cj4gPiBUaGlzIGVudGlyZSBwcm9jZXNzIHJlbGllcyBvbiBmaXJt
d2FyZSB0byBwcm92aWRlIHRoZSBjb3JyZWN0IGRldmljZQo+ID4gcGF0aCBvZiB0aGUgYm9vdGVk
IGltYWdlLgo+ID4KPiA+IFdlIGVuY291bnRlcmVkIGFuIGlzc3VlIHdoZW4gdGhlIGltYWdlIGlz
IGJvb3RlZCBmcm9tIHRoZSByb290Cj4gPiBkaXJlY3RvcnksIHdoZXJlIHRoZSBhYnNvbHV0ZSBk
aXJlY3RvcnkgbmFtZSAiLyIgaXMgZGlzY2FyZGVkLiBUaGlzCj4gPiBtYWtlcyBpdCB1bmNsZWFy
IHdoZXRoZXIgdGhlIHJvb3QgcGF0aCB3YXMgbWlzc2luZyBpbiB0aGUgZmlybXdhcmUKPiA+IHBy
b3ZpZGVkIGRldmljZSBwYXRoIG9yIGlmIGl0IGlzIHNpbXBseSB0aGUgcm9vdCBkaXJlY3Rvcnku
IFRoaXMKPiA+IGFtYmlndWl0eSBjYW4gY2F1c2UgY29uZnVzaW9uIGluIGN1c3RvbSBzY3JpcHRz
LCBwb3RlbnRpYWxseSBjYXVzaW5nCj4gPiB0aGVtIHRvIGludGVycHJldCBmaXJtd2FyZSBkYXRh
IGluY29ycmVjdGx5IGFuZCB0cmlnZ2VyIHVuaW50ZW5kZWQKPiA+IGZhbGxiYWNrIG1lYXN1cmVz
Lgo+ID4KPiA+IFRoaXMgcGF0Y2ggZml4ZXMgdGhlIHByb2JsZW0gYnkgcHJvcGVybHkgYXNzaWdu
aW5nIHRoZSAiZndwYXRoIiByZXR1cm5lZAo+ID4gYnkgImdydWJfbWFjaGluZV9nZXRfYm9vdGxv
Y2F0aW9uKCkiIHRvICJjbWRwYXRoIi4gVGhlIGZpeCBpcyBiYXNlZCBvbgo+ID4gdGhlIGZhY3Qg
dGhhdCBmd3BhdGggaXMgTlVMTCBpZiB0aGUgZmlybXdhcmUgZGlkbuKAmXQgcHJvdmlkZSBhIHBh
dGggcGFydAo+ID4gb3IgYW4gTlVMIGNoYXJhY3RlciwgIiIsIGlmIGl0IHJlcHJlc2VudHMgdGhl
IHJvb3QgZGlyZWN0b3J5LiBXaXRoIHRoaXMsCj4gPiBpdCBiZWNvbWVzIHBvc3NpYmxlIHRvIGNs
ZWFybHkgZGlzdGluZ3Vpc2g6Cj4gPgo+ID4gLSBjbWRwYXRoPShoZDAsMSkgLSBFaXRoZXIgdGhl
IGltYWdlIGlzIGJvb3RlZCBmcm9tIHRoZSBmaXJzdCAocmF3KQo+ID4gICBwYXJ0aXRpb24sIG9y
IHRoZSBmaXJtd2FyZSBmYWlsZWQgdG8gcHJvdmlkZSB0aGUgcGF0aCBwYXJ0Lgo+ID4gLSBjbWRw
YXRoPShoZDAsMSkvIC0gVGhlIGltYWdlIGlzIGJvb3RlZCBmcm9tIHRoZSByb290IGRpcmVjdG9y
eSBpbiB0aGUKPiA+ICAgZmlyc3QgcGFydGl0aW9uLgo+ID4KPiA+IEFzIGEgc2lkZSBub3RlLCB0
aGUgZml4IGlzIHNpbWlsYXIgdG8gWzFdLCBidXQgd2l0aG91dCB0aGUgcmVuYW1pbmcKPiA+IHBh
cnQuCj4gPgo+ID4gWzFdIGh0dHBzOi8vbWFpbC5nbnUub3JnL2FyY2hpdmUvaHRtbC9ncnViLWRl
dmVsLzIwMjQtMTAvbXNnMDAxNTUuaHRtbAo+ID4KPiA+IFNpZ25lZC1vZmYtYnk6IE1pY2hhZWwg
Q2hhbmcgPG1jaGFuZ0BzdXNlLmNvbT4KPiA+IC0tLQo+ID4gIGdydWItY29yZS9rZXJuL21haW4u
YyB8IDYgKysrKystCj4gPiAgMSBmaWxlIGNoYW5nZWQsIDUgaW5zZXJ0aW9ucygrKSwgMSBkZWxl
dGlvbigtKQoKPiA+IGluZGV4IGQyOTQ5NGQ1NC4uNjY0NTE3M2MxIDEwMDY0NAo+ID4gLS0tIGEv
Z3J1Yi1jb3JlL2tlcm4vbWFpbi5jCj4gPiArKysgYi9ncnViLWNvcmUva2Vybi9tYWluLmMKPiA+
IEBAIC0xMzYsNyArMTM2LDExIEBAIGdydWJfc2V0X3ByZWZpeF9hbmRfcm9vdCAodm9pZCkKPiA+
ICAgICAgewo+ID4gICAgICAgIGNoYXIgKmNtZHBhdGg7Cj4gPgo+ID4gLSAgICAgIGNtZHBhdGgg
PSBncnViX3hhc3ByaW50ZiAoIiglcyklcyIsIGZ3ZGV2aWNlLCBmd3BhdGggPyA6ICIiKTsKPiA+
ICsgICAgICBpZiAoZndwYXRoICYmICpmd3BhdGggPT0gJ1wwJykKPiA+ICsJY21kcGF0aCA9IGdy
dWJfeGFzcHJpbnRmICgiKCVzKS8iLCBmd2RldmljZSk7Cj4gPiArICAgICAgZWxzZQo+ID4gKwlj
bWRwYXRoID0gZ3J1Yl94YXNwcmludGYgKCIoJXMpJXMiLCBmd2RldmljZSwgZndwYXRoID8gOiAi
Iik7Cj4gCj4gV291bGQgbm90IHRoaXMgYmVsb3cgd29yaz8KPiAKPiAgIGNtZHBhdGggPSBncnVi
X3hhc3ByaW50ZiAoIiglcyklcyIsIGZ3ZGV2aWNlLCAoZndwYXRoID09IE5VTEwgfHwgKmZ3cGF0
aCA9PSAnXDAnKSA/ICIvIiA6IGZ3cGF0aCk7CgpJdCBsb29rcyB0byBtZSB0aGF0IHRoaXMgZXhw
cmVzc2lvbiBzZXRzIHRoZSBwYXRoIHBhcnQgb2YgY21kcGF0aCB0byAiLyIKd2hlbiBmd3BhdGgg
PT0gTlVMTC4gVGhpcyBpcyBub3QgZGVzaXJlZCwgYXMgaXQgY291bGQgbWlzbGVhZCBwZW9wbGUK
aW50byB0aGlua2luZyBncnViIGlzIGJvb3RlZCBmcm9tIGEgcm9vdCBkaXJlY3RvcnksIHdoZW4g
aW4gZmFjdCBpdAptaWdodCBiZSBhIHJhdyBwYXJ0aXRpb24gb3IgZGlzay4KCj4gCj4gQW5kIGlm
IHllcyBkb2VzIHRoaXMgKGNvbXBsZXRlbHkpIHJlcGxhY2UgdGhlIHBhdGNoIG1lbnRpb25lZCBi
eSB5b3UgYWJvdmU/CgpUaGUgbWVudGlvbmVkIHBhdGNoIGlzIGFjdHVhbGx5IG1vcmUgY29tcGxp
Y2F0ZWQuIEkgdGhpbmsgaXQgY291bGQgYmUKYnJva2VuIGRvd24gaW50byB0aHJlZSBwYXJ0czoK
CjEuIEZpeGluZyB0aGUgYm9vdCBmcm9tIHRoZSByb290IGRpcmVjdG9yeSBpc3N1ZSwgYXMgdGhp
cyBwYXRjaCBkb2VzLgoyLiBSZW5hbWluZyBjbWRwYXRoIHRvIGZ3X3BhdGguCjMuIFVzaW5nIHRo
ZSBuZXcgZndfcGF0aCB0byBsb29rIHVwIGdydWIuY2ZnLgoKTXkgY29uY2VybnMgd2l0aCByZXNw
ZWN0IHRvIHRoZXNlIHRocmVlIHBhcnRzIGFyZToKCjEuIEFsdGhvdWdoIGl0IGZpeGVzIHRoZSBy
b290IGRpcmVjdG9yeSBpc3N1ZSwgaXQgYWxzbyBpbnRlbnRpb25hbGx5Cmlnbm9yZXMgdGhlIGNh
c2Ugd2hlcmUgZndwYXRoIGlzIHNldCB0byBOVUxMLiBJTUhPIHRoaXMgaXMgcHJvYmxlbWF0aWMK
YmVjYXVzZSBib290aW5nIGZyb20gYSByYXcgcGFydGl0aW9uIG9yIGRpc2sgaXMgdmFsaWQsIG1h
bnkgc2V0dXBzIHN1Y2gKYXMgTUJSLCBHUFQgQklPUyBCb290LCBhbmQgUFBDIFBSZVAsIGFyZSBz
dGlsbCBhY3RpdmVseSB1c2VkIHRvZGF5LgoyLiBSZW5hbWluZyB0aGUgd2VsbC1rbm93biBjbWRw
YXRoIG1heSBicmVhayBjdXN0b20gKHRoaXJkLXBhcnR5KSBzY3JpcHRzLgozLiBUaGVyZSBpcyBh
bHJlYWR5IGEgbWVjaGFuaXNtIGZvciBsb29raW5nIHVwIGdydWIuY2ZnIHVzaW5nIHRoZSBwcmVm
aXgKdmFyaWFibGUuIElmIHByZWZpeCBpcyBub3Qgc2V0IChlLmcuLCB3aGVuIGdydWItbWtpbWFn
ZSBpcyB1c2VkIHdpdGhvdXQKc3BlY2lmeWluZyAtcCAuLiksIGl0cyB2YWx1ZSBpcyBkZXJpdmVk
IGF1dG9tYXRpY2FsbHkgZnJvbQpmd2RldmljZS9md3BhdGguIFRoaXMgbWFrZXMgdGhlIGNoYW5n
ZSBzZWVtIHJlZHVuZGFudCwgYXMgaXTigJlzIGFscmVhZHkKY292ZXJlZC4KClNvLCB1bmxlc3Mg
dGhlc2UgY29uY2VybnMgY2FuIGJlIGNsYXJpZmllZCwgSSB0aGluayB0aGlzIHNpbXBsZXIgcGF0
Y2gKbWFrZXMgc2Vuc2UsIGFzIGl0IGFkZHJlc3NlcyBvbmUgcHJvYmxlbSBhdCBhIHRpbWUgaW4g
YW4gb2J2aW91cyB3YXkuCgo+IAo+IExhc3QgYnV0IG5vdCBsZWFzdCwgcGxlYXNlIG5leHQgdGlt
ZSBDQyBvcmlnaW5hbCBhdXRob3Igb2YgdGhlIHBhdGNoIHlvdQo+IGFyZSByZWZlcnJpbmcgdG8u
CgpUaGFua3MgZm9yIHRoZSByZW1pbmRlci4gSSB3aWxsLgoKTWljaGFlbAoKPiAKPiBEYW5pZWwK
Cl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2
ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcv
bWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
