Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 5C024CCD187
	for <grub-devel@archiver.kernel.org>; Tue, 14 Oct 2025 04:38:25 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v8WnV-0002cl-M6; Tue, 14 Oct 2025 00:38:05 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1v8WnU-0002cc-2G
 for grub-devel@gnu.org; Tue, 14 Oct 2025 00:38:04 -0400
Received: from mail-wr1-x436.google.com ([2a00:1450:4864:20::436])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1v8WnS-0000GL-48
 for grub-devel@gnu.org; Tue, 14 Oct 2025 00:38:03 -0400
Received: by mail-wr1-x436.google.com with SMTP id
 ffacd0b85a97d-3f2cf786abeso4153427f8f.3
 for <grub-devel@gnu.org>; Mon, 13 Oct 2025 21:38:01 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1760416680; x=1761021480; darn=gnu.org;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :mime-version:references:mail-followup-to:message-id:subject:cc:to
 :from:date:from:to:cc:subject:date:message-id:reply-to;
 bh=0NJJcEZ4mjmRgyfvPgld6nKuk85M/C7/XvH7IE5afoE=;
 b=aBVgKs8dX6KgFe4x4C0vhy58im5ZE36lxIseWJHobL27TwfcT/c5XjEVabDqNKfRBL
 qa95GiVzTwobmJj9jIwhyigSEMkZmPJJGXzvVnyGI2i27UdqXbgoMIPaflKFFKuxQwMp
 UeA+u54xxjQFnrx5Wqhpchf6cohPpr4cDKNhcVT6wdEGgX8Z0l8vBP6wlcz+in24YckN
 aZFFMR/9HrknOQDokHMXAvAOCKexWmOADx1RW3peJZdIFbd3m1/G5diSf4FjFYOMQ3ss
 pTRwxpNbSpzr40nax4Iu6YApZAHCpRo2uyGe4RA1EYZViuHNEO8OPGsgnB7JXmivgz1J
 vTFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1760416680; x=1761021480;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :mime-version:references:mail-followup-to:message-id:subject:cc:to
 :from:date:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=0NJJcEZ4mjmRgyfvPgld6nKuk85M/C7/XvH7IE5afoE=;
 b=pNdsFJL+8WTyvzzFf4uLNx3SviOffCbFNa1PYNifBT5JROXGpJMVdvik/OuMkgZQSu
 okUSBrTn4++O7uZ0SvZDcGCsdWUb1/Z1ue9dPpmjhZIQolcQHzUsjTDn8L0l96TeXrRC
 YQoNTrv99g/yE9Rknd4IFuwEhw++xPHModJPWF+RG5SIUa/r8CUExiKNTRM1JMMT5nRO
 dAjFfJz5tNIip+gqSogvXXpjnEzNhD8wQhA08pzQvUz3GttKk2ylQOfpvVONqs+Ftx2f
 vYGWjHG9LAc6Sns7Kg6Pjb8YE8/qRY2r7PH/vbeOCQVnpYvCC4AujY6WjBoIfrEjsPw+
 fNlw==
X-Gm-Message-State: AOJu0Ywjw5+yAg8t1kKXuF3NBfgKm1vNMh9DrjgMx+6ha4vops9tUHAa
 hvJmWoBp8sQZ9fKMOUgSIpL9c38g9glqt4oSgdgoRyub3rGnEMfUgRebY6v5ZQSAy8g=
X-Gm-Gg: ASbGncsNazEtyuecIVGxnFj4EW14rlnhXrs1FKjQ3XEIt/xpcG08VZILcJma178P5cY
 8ppwwcmvdbmshm4kTjRdsjiUKWn22E5ZUWJVPSnQIBtC69/PCDymMDocFZ6ckIC4iXnywI8gYU8
 IdDMvX5oUq2BuoQoGlz1mZA2pVyYg3WveqmFL8FbYbSCinn0gGaIUsh9yMjJGo6hzqUg78nSIwR
 GopEuZc5v0DvpjIHGAblSs2xQecHVa8qjrUoNT4HN7htpdgmyq5VVfJ18PzqiQ0n74Xkgmse02P
 /HOsHTb9xKf/sZVFhxY6VqwzHvAOgQuykvwev/TlibbT458wZD1TeKpu8t0KYGstQO1SFD9OFII
 Jj9r7cOMtgUOzbN1g/pJ//qGQerq4dxk5JVqy0XHqVYZNaipm7HZ2jaLyedm02e3QfpF1Hvldal
 w3qUzgRSeiMqnvn9g44/QNz2RMVDYpwa5yCBNOzXnFJpXO
X-Google-Smtp-Source: AGHT+IGpKK2wqGkbuvsYHNxq+3d6JitjrJfGlxiwwjsfJY+jTCY1o+llximZYwKcsZCv5TFF+ilHFw==
X-Received: by 2002:a05:6000:2501:b0:3ec:dd12:54d3 with SMTP id
 ffacd0b85a97d-4266e8d8bfdmr14088268f8f.35.1760416680302; 
 Mon, 13 Oct 2025 21:38:00 -0700 (PDT)
Received: from localhost
 (2001-b011-300c-f1c3-7e57-58ff-fec7-948b.dynamic-ip6.hinet.net.
 [2001:b011:300c:f1c3:7e57:58ff:fec7:948b])
 by smtp.gmail.com with UTF8SMTPSA id
 d2e1a72fcca58-7992b060962sm13675292b3a.1.2025.10.13.21.37.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 13 Oct 2025 21:37:59 -0700 (PDT)
Date: Tue, 14 Oct 2025 12:37:57 +0800
To: Avnish Chouhan <avnish@linux.ibm.com>
Subject: Re: [PATCH v4 07/12] util/grub-editenv: wire set_variables to
 optional fs_envblk
Message-ID: <3ym5vbpdgjqcz5bksayzlnkn5jfcs6v6xfr3m7nl6n6hk5y3fa@3vskjyn2m3a7>
Mail-Followup-To: Avnish Chouhan <avnish@linux.ibm.com>, 
 grub-devel@gnu.org, ngompa13@gmail.com, mlewando@redhat.com, 
 Daniel Kiper <daniel.kiper@oracle.com>
References: <mailman.8809.1759994405.1112.grub-devel@gnu.org>
 <639bbddae08445cb8960abe5a14b93e9@linux.ibm.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <639bbddae08445cb8960abe5a14b93e9@linux.ibm.com>
Received-SPF: pass client-ip=2a00:1450:4864:20::436;
 envelope-from=mchang@suse.com; helo=mail-wr1-x436.google.com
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
Cc: Michael Chang <mchang@suse.com>, grub-devel@gnu.org, ngompa13@gmail.com,
 mlewando@redhat.com, Daniel Kiper <daniel.kiper@oracle.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

SGkgQXZuaXNoLAoKT24gVGh1LCBPY3QgMDksIDIwMjUgYXQgMDI6MTM6MDBQTSArMDUzMCwgQXZu
aXNoIENob3VoYW4gd3JvdGU6Cj4gT24gMjAyNS0xMC0wOSAxMjo1MCwgZ3J1Yi1kZXZlbC1yZXF1
ZXN0QGdudS5vcmcgd3JvdGU6Cj4gCj4gUmV2aWV3ZWQtYnk6wqBBdm5pc2jCoENob3VoYW7CoDxh
dm5pc2hAbGludXguaWJtLmNvbT4KCk1hbnkgdGhhbmtzIGZvciB5b3VyIGhlbHAgaW4gcmV2aWV3
aW5nIHRoZSBwYXRjaGVzLiBJJ2xsIGFkZCB5b3VyClJldmlld2VkLWJ5IHRhZyBpbiBuZXh0IHZl
cnNpb24uCgpSZWdhcmRzLApNaWNoYWVsCgo+IAo+ID4gTWVzc2FnZTogMwo+ID4gRGF0ZTogVGh1
LCAgOSBPY3QgMjAyNSAxNToxODo0MCArMDgwMAo+ID4gRnJvbTogTWljaGFlbCBDaGFuZyA8bWNo
YW5nQHN1c2UuY29tPgo+ID4gVG86IFRoZSBkZXZlbG9wbWVudCBvZiBHTlUgR1JVQiA8Z3J1Yi1k
ZXZlbEBnbnUub3JnPgo+ID4gQ2M6IE5lYWwgR29tcGEgPG5nb21wYTEzQGdtYWlsLmNvbT4sCU1h
cnRhIExld2FuZG93c2thCj4gPiAJPG1sZXdhbmRvQHJlZGhhdC5jb20+Cj4gPiBTdWJqZWN0OiBb
UEFUQ0ggdjQgMDcvMTJdIHV0aWwvZ3J1Yi1lZGl0ZW52OiB3aXJlIHNldF92YXJpYWJsZXMgdG8K
PiA+IAlvcHRpb25hbCBmc19lbnZibGsKPiA+IE1lc3NhZ2UtSUQ6IDwyMDI1MTAwOTA3MTg0NS4z
MTg4MjgtOC1tY2hhbmdAc3VzZS5jb20+Cj4gPiAKPiA+IFRoaXMgcGF0Y2ggY2hhbmdlcyBzZXRf
dmFyaWFibGVzKCkgc28gdGhhdCBpdCBjYW4gdXNlIGFuIGV4dGVybmFsCj4gPiBlbnZpcm9ubWVu
dCBibG9jayB3aGVuIG9uZSBpcyBwcmVzZW50LiBUaGUgdmFyaWFibGUgbmV4dF9lbnRyeSBpcwo+
ID4gd3JpdHRlbiBpbnRvIHRoZSBleHRlcm5hbCBibG9jaywgZW52X2Jsb2NrIGlzIHRyZWF0ZWQg
YXMgcmVhZCBvbmx5LCBhbmQKPiA+IGFsbCBvdGhlciB2YXJpYWJsZXMgYXJlIHdyaXR0ZW4gaW50
byB0aGUgbm9ybWFsIGZpbGUgYmFzZWQgZW52YmxrLgo+ID4gCj4gPiBBIGNsZWFudXAgc3RlcCBp
cyBhZGRlZCB0byBoYW5kbGUgY2FzZXMgd2hlcmUgR1JVQiBhdCBydW50aW1lIHdyaXRlcwo+ID4g
dmFyaWFibGVzIGludG8gdGhlIGV4dGVybmFsIGJsb2NrIGJlY2F1c2UgZmlsZSBiYXNlZCB1cGRh
dGVzIGFyZSBub3QKPiA+IHNhZmUgb24gYSBjb3B5IG9uIHdyaXRlIGZpbGVzeXN0ZW0gc3VjaCBh
cyBCdHJmcy4gRm9yIGV4YW1wbGUsIHRoZQo+ID4gc2F2ZWRlZmF1bHQgY29tbWFuZCBjYW4gdXBk
YXRlIHNhdmVkX2VudHJ5LCBhbmQgb24gQnRyZnMgR1JVQiB3aWxsIHBsYWNlCj4gPiB0aGF0IHVw
ZGF0ZSBpbiB0aGUgZXh0ZXJuYWwgYmxvY2sgaW5zdGVhZCBvZiB0aGUgZmlsZSBlbnZibGsuIElm
IGFuCj4gPiBvbGRlciBjb3B5IHJlbWFpbnMgaW4gdGhlIGV4dGVybmFsIGJsb2NrLCBpdCB3b3Vs
ZCBvdmVycmlkZSB0aGUgbmV3ZXIKPiA+IHZhbHVlIGZyb20gdGhlIGZpbGUgZW52YmxrIHdoZW4g
R1JVQiBmaXJzdCBsb2FkcyB0aGUgZmlsZSBhbmQgdGhlbgo+ID4gYXBwbGllcyB0aGUgZXh0ZXJu
YWwgYmxvY2sgb24gdG9wIG9mIGl0LiBUbyBhdm9pZCB0aGlzLCB3aGVuZXZlciBhCj4gPiB2YXJp
YWJsZSBpcyB1cGRhdGVkIGluIHRoZSBmaWxlIGVudmJsaywgYW55IHNhbWUgbmFtZWQga2V5IGlu
IHRoZQo+ID4gZXh0ZXJuYWwgYmxvY2sgaXMgZGVsZXRlZC4KPiA+IAo+ID4gU2lnbmVkLW9mZi1i
eTogTWljaGFlbCBDaGFuZyA8bWNoYW5nQHN1c2UuY29tPgo+ID4gUmV2aWV3ZWQtYnk6IE5lYWwg
R29tcGEgPG5nb21wYTEzQGdtYWlsLmNvbT4KPiA+IC0tLQo+ID4gIHV0aWwvZ3J1Yi1lZGl0ZW52
LmMgfCA1OCArKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrLS0KPiA+
ICAxIGZpbGUgY2hhbmdlZCwgNTYgaW5zZXJ0aW9ucygrKSwgMiBkZWxldGlvbnMoLSkKPiA+IAo+
ID4gZGlmZiAtLWdpdCBhL3V0aWwvZ3J1Yi1lZGl0ZW52LmMgYi91dGlsL2dydWItZWRpdGVudi5j
Cj4gPiBpbmRleCA0MmEwYzYzZjguLmJlYjJkZDRmYyAxMDA2NDQKPiA+IC0tLSBhL3V0aWwvZ3J1
Yi1lZGl0ZW52LmMKPiA+ICsrKyBiL3V0aWwvZ3J1Yi1lZGl0ZW52LmMKPiA+IEBAIC00MDIsMTIg
KzQwMiwzNSBAQCBmc19lbnZibGtfd3JpdGUgKGdydWJfZW52YmxrX3QgZW52YmxrKQo+ID4gICAg
ZmNsb3NlIChmcCk7Cj4gPiAgfQo+ID4gCj4gPiArc3RydWN0IHZhcl9sb29rdXBfY3R4IHsKPiA+
ICsgIGNvbnN0IGNoYXIgKnZhcm5hbWU7Cj4gPiArICBib29sIGZvdW5kOwo+ID4gK307Cj4gPiAr
dHlwZWRlZiBzdHJ1Y3QgdmFyX2xvb2t1cF9jdHggdmFyX2xvb2t1cF9jdHhfdDsKPiA+ICsKPiA+
ICtzdGF0aWMgaW50Cj4gPiArdmFyX2xvb2t1cF9pdGVyIChjb25zdCBjaGFyICp2YXJuYW1lLCBj
b25zdCBjaGFyICp2YWx1ZSBfX2F0dHJpYnV0ZV9fCj4gPiAoKHVudXNlZCkpLCB2b2lkICpob29r
X2RhdGEpCj4gPiArewo+ID4gKyAgdmFyX2xvb2t1cF9jdHhfdCAqY3R4ID0gKHZhcl9sb29rdXBf
Y3R4X3QgKikgaG9va19kYXRhOwo+ID4gKwo+ID4gKyAgaWYgKGdydWJfc3RyY21wIChjdHgtPnZh
cm5hbWUsIHZhcm5hbWUpID09IDApCj4gPiArICAgIHsKPiA+ICsgICAgICBjdHgtPmZvdW5kID0g
dHJ1ZTsKPiA+ICsgICAgICByZXR1cm4gMTsKPiA+ICsgICAgfQo+ID4gKyAgcmV0dXJuIDA7Cj4g
PiArfQo+ID4gKwo+ID4gIHN0YXRpYyB2b2lkCj4gPiAgc2V0X3ZhcmlhYmxlcyAoY29uc3QgY2hh
ciAqbmFtZSwgaW50IGFyZ2MsIGNoYXIgKmFyZ3ZbXSkKPiA+ICB7Cj4gPiAgICBncnViX2VudmJs
a190IGVudmJsazsKPiA+ICsgIGdydWJfZW52YmxrX3QgZW52YmxrX29uX2Jsb2NrID0gTlVMTDsK
PiA+IAo+ID4gICAgZW52YmxrID0gb3Blbl9lbnZibGtfZmlsZSAobmFtZSk7Cj4gPiArICBpZiAo
ZnNfZW52YmxrICE9IE5VTEwpCj4gPiArICAgIGVudmJsa19vbl9ibG9jayA9IGZzX2VudmJsay0+
b3BzLT5vcGVuIChlbnZibGspOwo+ID4gKwo+ID4gICAgd2hpbGUgKGFyZ2MpCj4gPiAgICAgIHsK
PiA+ICAgICAgICBjaGFyICpwOwo+ID4gQEAgLTQxOCwxNSArNDQxLDQ2IEBAIHNldF92YXJpYWJs
ZXMgKGNvbnN0IGNoYXIgKm5hbWUsIGludCBhcmdjLCBjaGFyCj4gPiAqYXJndltdKQo+ID4gCj4g
PiAgICAgICAgKihwKyspID0gMDsKPiA+IAo+ID4gLSAgICAgIGlmICghIGdydWJfZW52YmxrX3Nl
dCAoZW52YmxrLCBhcmd2WzBdLCBwKSkKPiA+IC0gICAgICAgIGdydWJfdXRpbF9lcnJvciAoIiVz
IiwgXygiZW52aXJvbm1lbnQgYmxvY2sgdG9vIHNtYWxsIikpOwo+ID4gKyAgICAgIGlmICgoc3Ry
Y21wIChhcmd2WzBdLCAibmV4dF9lbnRyeSIpID09IDApICYmIGVudmJsa19vbl9ibG9jayAhPQo+
ID4gTlVMTCkKPiA+ICsJewo+ID4gKwkgIGlmIChncnViX2VudmJsa19zZXQgKGVudmJsa19vbl9i
bG9jaywgYXJndlswXSwgcCkgPT0gMCkKPiA+ICsJICAgIGdydWJfdXRpbF9lcnJvciAoIiVzIiwg
XygiZW52aXJvbm1lbnQgYmxvY2sgdG9vIHNtYWxsIikpOwo+ID4gKwkgIGdvdG8gbmV4dDsKPiA+
ICsJfQo+ID4gKwo+ID4gKyAgICAgIGlmIChzdHJjbXAgKGFyZ3ZbMF0sICJlbnZfYmxvY2siKSA9
PSAwKQo+ID4gKwl7Cj4gPiArCSAgZ3J1Yl91dGlsX3dhcm4gKF8oImNhbid0IHNldCBlbnZfYmxv
Y2sgYXMgaXQncyByZWFkLW9ubHkiKSk7Cj4gPiArCSAgZ290byBuZXh0Owo+ID4gKwl9Cj4gPiAr
Cj4gPiArICAgICAgaWYgKGdydWJfZW52YmxrX3NldCAoZW52YmxrLCBhcmd2WzBdLCBwKSA9PSAw
KQo+ID4gKwlncnViX3V0aWxfZXJyb3IgKCIlcyIsIF8oImVudmlyb25tZW50IGJsb2NrIHRvbyBz
bWFsbCIpKTsKPiA+IAo+ID4gKyAgICAgIGlmIChlbnZibGtfb25fYmxvY2sgIT0gTlVMTCkKPiA+
ICsJewo+ID4gKwkgIHZhcl9sb29rdXBfY3R4X3QgY3R4ID0gewo+ID4gKwkgICAgLnZhcm5hbWUg
PSBhcmd2WzBdLAo+ID4gKwkgICAgLmZvdW5kID0gZmFsc2UKPiA+ICsJICB9Owo+ID4gKwo+ID4g
KwkgIGdydWJfZW52YmxrX2l0ZXJhdGUgKGVudmJsa19vbl9ibG9jaywgJmN0eCwgdmFyX2xvb2t1
cF9pdGVyKTsKPiA+ICsJICBpZiAoY3R4LmZvdW5kID09IHRydWUpCj4gPiArCSAgICBncnViX2Vu
dmJsa19kZWxldGUgKGVudmJsa19vbl9ibG9jaywgYXJndlswXSk7Cj4gPiArCX0KPiA+ICsgbmV4
dDoKPiA+ICAgICAgICBhcmdjLS07Cj4gPiAgICAgICAgYXJndisrOwo+ID4gICAgICB9Cj4gPiAK
PiA+ICAgIHdyaXRlX2VudmJsayAobmFtZSwgZW52YmxrKTsKPiA+ICAgIGdydWJfZW52YmxrX2Ns
b3NlIChlbnZibGspOwo+ID4gKwo+ID4gKyAgaWYgKGVudmJsa19vbl9ibG9jayAhPSBOVUxMKQo+
ID4gKyAgICB7Cj4gPiArICAgICAgZnNfZW52YmxrLT5vcHMtPndyaXRlIChlbnZibGtfb25fYmxv
Y2spOwo+ID4gKyAgICAgIGdydWJfZW52YmxrX2Nsb3NlIChlbnZibGtfb25fYmxvY2spOwo+ID4g
KyAgICB9Cj4gPiAgfQo+ID4gCj4gPiAgc3RhdGljIHZvaWQKPiA+IC0tCj4gPiAyLjUxLjAKCl9f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwg
bWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFp
bG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
