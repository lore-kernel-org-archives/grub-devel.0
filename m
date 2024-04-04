Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 8D41ACD1292
	for <grub-devel@archiver.kernel.org>; Thu,  4 Apr 2024 07:51:45 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rsHsR-0003Ce-CX; Thu, 04 Apr 2024 03:51:15 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1rsHsM-0003C8-2C
 for grub-devel@gnu.org; Thu, 04 Apr 2024 03:51:11 -0400
Received: from mail-qt1-x82d.google.com ([2607:f8b0:4864:20::82d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1rsHsI-0002ro-1t
 for grub-devel@gnu.org; Thu, 04 Apr 2024 03:51:09 -0400
Received: by mail-qt1-x82d.google.com with SMTP id
 d75a77b69052e-430bf84977dso4148041cf.1
 for <grub-devel@gnu.org>; Thu, 04 Apr 2024 00:51:04 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1712217064;
 x=1712821864; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to;
 bh=jIr6Sq+XYahuUVyeumefl4UlanuM2kZF2s9KBS7re3o=;
 b=sj2Tt90vZWXZha7qhsqF3v+TPk5RhNgvUcrYO2Ze/vyvkuf/aZF0cNoMVCk+DmsulW
 /2GGwIn1VFa5QDKA03YZtSuK0y7Czf9bxxF+FPsMZ/VlKEjVevBxyAQcRWtL219BrcN9
 C6g05jlsF4s3iiP+2zwLSi/RnI+RJMqIlYKIzx3V7u5x/l7233V7/iqNvKPqEp8rz5DK
 jOTGsejbosSs5Zywc/e4VQRxe/QJ5HO2KhiuoZ5ETv4on7PeUhh87twI13ZatoYvT08A
 PhFuO2RDq/5R2pfw4eOxYn+FqbwipMqeNkmGskN3FTkcdOIuRBYvJcnZvH6+5KQ9+8pp
 pbfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1712217064; x=1712821864;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=jIr6Sq+XYahuUVyeumefl4UlanuM2kZF2s9KBS7re3o=;
 b=c5awsk6Tqk/vG7Mz3FyZfVTDOddOiR64jsrDBEHoxqfbeY36lrUvJjtcv+Na5lxbDd
 kBUE7yNOQ/3HB5OJwup+QY4x6oU09qoMCgqW8AC1uFcWKllDgzNJHK4tiRbnxD6uRU/T
 UbsLtW3P1UUCL3oto0U4sfqh8vIh9t7K0UnszYM9HoPydxh24GGtRnT+ZHGZ7CpytjkQ
 RJJsdmMY6LnNZLrDfpJb6mfXBaQfA1FxK2FlfJMSyp64xwzEq/sjBxzh1nZlNrcPVvww
 ZQWrq7XrYZgXyu9qpSiRe4aEKvm6cBzN0qYkg2u4qhEF1pfHWZqYT4ofJkjCDwB+Ecn+
 vlhw==
X-Gm-Message-State: AOJu0YydhfpiuU0pPHqhvX+14jQDc9MtfNEZ4hDaTIGDJtMae3pSe/cV
 iZH4xF0y3VyqyzDHHSw8Fc07bs/D+/VN/GuPBYPfiykR5kJ/nv2GIwab7U5Im6B1lFRPkP9ZmQw
 =
X-Google-Smtp-Source: AGHT+IEsV2K+ZIB2+OU3yi3r5qysk1+awRMKYmGu0kuikwkXJeV/PQzKSKNfPpFpExAxaXqaZ216Kw==
X-Received: by 2002:ac8:5dd0:0:b0:432:d304:25bd with SMTP id
 e16-20020ac85dd0000000b00432d30425bdmr1645184qtx.18.1712217064183; 
 Thu, 04 Apr 2024 00:51:04 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([199.58.83.10])
 by smtp.gmail.com with ESMTPSA id
 fj10-20020a05622a550a00b00432ba01f939sm6974950qtb.88.2024.04.04.00.51.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 04 Apr 2024 00:51:03 -0700 (PDT)
Date: Thu, 4 Apr 2024 02:50:54 -0500
From: Glenn Washburn <development@efficientek.com>
To: Forest <forestix@nom.one>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] cryptodisk: allow the user to retry failed passphrases
Message-ID: <20240404025054.641d13a6@crass-HP-ZBook-15-G2>
In-Reply-To: <27df0jtgqhlnloor3pm9q89uhnnqlach4n@sonic.net>
References: <27df0jtgqhlnloor3pm9q89uhnnqlach4n@sonic.net>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.37; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::82d;
 envelope-from=development@efficientek.com; helo=mail-qt1-x82d.google.com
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

T24gRnJpLCAyOSBNYXIgMjAyNCAyMzo0ODowMCAtMDcwMApGb3Jlc3QgPGZvcmVzdGl4QG5vbS5v
bmU+IHdyb3RlOgoKPiBIaSwgZm9sa3MuCj4gCj4gSSBoYXZlIGxvbmcgd2lzaGVkIHRoYXQgR1JV
QiB3b3VsZCBnaXZlIG1lIGEgY2hhbmNlIHRvIHJldHJ5IHdoZW5ldmVyIEkKPiBtYWtlIGEgdHlw
byBpbiBhIExVS1MgcGFzc3BocmFzZSwgcmF0aGVyIHRoYW4gaW1tZWRpYXRlbHkgZHVtcGluZyBt
ZSBpbnRvCj4gdGhlIHJlc2N1ZSBzaGVsbCwgc28gSSBmaW5hbGx5IHRvb2sgYSBjcmFjayBhdCBp
dCBteXNlbGYuCgpBcmUgeW91IGdldHRpbmcgZHVtcGVkIGludG8gdGhlIHJlc2N1ZSBzaGVsbCBv
ciB0aGUgbm9ybWFsIHNoZWxsPyBJZiBpbgpub3JtYWwsIHlvdSBjYW4gdXNlIGdydWIgc2NyaXB0
IHRvIGRvIGVmZmVjdGl2ZWx5IHRoZSBzYW1lIHRoaW5nIGJ5Cmxvb3BpbmcgdGhlIGRlc2lyZWQg
bnVtYmVyIG9mIHRpbWVzIGFuZCBjaGVja2luZyB0aGUgcmV0dXJuIGNvZGUgb2YgdGhlCmNyeXB0
bW91bnQgY29tbWFuZC4KCj4gV291bGQgdGhpcyBiZSBhIHdlbGNvbWUgYWRkaXRpb24/CgpJIHRo
aW5rIHRoaXMgaXMgYSByZWFzb25hYmxlIGFkZGl0aW9uIGFuZCBzb21ldGhpbmcgSSdkIGNvbnNp
ZGVyZWQKYWRkaW5nIHRvby4KCj4gVGhlIHBhdGNoIGlzIGEgYml0IGVhc2llciB0byByZWFkIGlu
IGEgdmlld2VyIHRoYXQgaWdub3JlcyB3aGl0ZXNwYWNlLAo+IHNpbmNlIGEgZ29vZCBjaHVuayBv
ZiB0aGUgY2hhbmdlZCBsaW5lcyBhcmUgZnJvbSByZW9yZGVyaW5nIGFuZCBpbmRlbnRpbmcKPiBl
eGlzdGluZyBjb2RlLgo+IAo+IFNpZ25lZC1vZmYtYnk6IEZvcmVzdCA8Zm9yZXN0aXhAbm9tLm9u
ZT4KPiAtLS0gYS9ncnViLWNvcmUvZGlzay9jcnlwdG9kaXNrLmMKPiArKysgYi9ncnViLWNvcmUv
ZGlzay9jcnlwdG9kaXNrLmMKPiBAQCAtMTA2Myw2ICsxMDYzLDcgQEAKPiAgICBncnViX2NyeXB0
b2Rpc2tfZGV2X3QgY3I7Cj4gICAgc3RydWN0IGNyeXB0b2Rpc2tfcmVhZF9ob29rX2N0eCByZWFk
X2hvb2tfZGF0YSA9IHswfTsKPiAgICBpbnQgYXNrcGFzcyA9IDA7Cj4gKyAgaW50IHRyaWVzOwo+
ICAgIGNoYXIgKnBhcnQgPSBOVUxMOwo+ICAKPiAgICBkZXYgPSBncnViX2NyeXB0b2Rpc2tfZ2V0
X2J5X3NvdXJjZV9kaXNrIChzb3VyY2UpOwo+IEBAIC0xMTE0LDMzICsxMTE1LDQ4IEBACj4gICAg
ICBpZiAoIWRldikKPiAgICAgICAgY29udGludWU7Cj4gIAo+IC0gICAgaWYgKCFjYXJncy0+a2V5
X2xlbikKPiArICAgIGlmIChjYXJncy0+a2V5X2xlbikKPiArICAgICAgewo+ICsJcmV0ID0gY3It
PnJlY292ZXJfa2V5IChzb3VyY2UsIGRldiwgY2FyZ3MpOwo+ICsJaWYgKHJldCAhPSBHUlVCX0VS
Ul9OT05FKQo+ICsJICBnb3RvIGVycm9yOwo+ICsgICAgICB9Cj4gKyAgICBlbHNlCj4gICAgICAg
IHsKPiAgCS8qIEdldCB0aGUgcGFzc3BocmFzZSBmcm9tIHRoZSB1c2VyLCBpZiBubyBrZXkgZGF0
YS4gKi8KPiAgCWFza3Bhc3MgPSAxOwo+IC0JcGFydCA9IGdydWJfcGFydGl0aW9uX2dldF9uYW1l
IChzb3VyY2UtPnBhcnRpdGlvbik7Cj4gLQlncnViX3ByaW50Zl8gKE5fKCJFbnRlciBwYXNzcGhy
YXNlIGZvciAlcyVzJXMgKCVzKTogIiksIHNvdXJjZS0+bmFtZSwKPiAtCQkgICAgIHNvdXJjZS0+
cGFydGl0aW9uICE9IE5VTEwgPyAiLCIgOiAiIiwKPiAtCQkgICAgIHBhcnQgIT0gTlVMTCA/IHBh
cnQgOiBOXygiVU5LTk9XTiIpLAo+IC0JCSAgICAgZGV2LT51dWlkKTsKPiAtCWdydWJfZnJlZSAo
cGFydCk7Cj4gLQo+ICAJY2FyZ3MtPmtleV9kYXRhID0gZ3J1Yl9tYWxsb2MgKEdSVUJfQ1JZUFRP
RElTS19NQVhfUEFTU1BIUkFTRSk7Cj4gIAlpZiAoY2FyZ3MtPmtleV9kYXRhID09IE5VTEwpCj4g
IAkgIGdvdG8gZXJyb3Jfbm9fY2xvc2U7Cj4gIAo+IC0JaWYgKCFncnViX3Bhc3N3b3JkX2dldCAo
KGNoYXIgKikgY2FyZ3MtPmtleV9kYXRhLCBHUlVCX0NSWVBUT0RJU0tfTUFYX1BBU1NQSFJBU0Up
KQo+ICsJZm9yICh0cmllcyA9IEdSVUJfQ1JZUFRPRElTS19QQVNTUEhSQVNFX1RSSUVTOyB0cmll
cyA+IDA7IHRyaWVzLS0pCj4gIAkgIHsKPiAtCSAgICBncnViX2Vycm9yIChHUlVCX0VSUl9CQURf
QVJHVU1FTlQsICJwYXNzcGhyYXNlIG5vdCBzdXBwbGllZCIpOwo+IC0JICAgIGdvdG8gZXJyb3I7
Cj4gKwkgICAgcGFydCA9IGdydWJfcGFydGl0aW9uX2dldF9uYW1lIChzb3VyY2UtPnBhcnRpdGlv
bik7Cj4gKwkgICAgZ3J1Yl9wcmludGZfIChOXygiRW50ZXIgcGFzc3BocmFzZSBmb3IgJXMlcyVz
ICglcyk6ICIpLCBzb3VyY2UtPm5hbWUsCj4gKwkJCSBzb3VyY2UtPnBhcnRpdGlvbiAhPSBOVUxM
ID8gIiwiIDogIiIsCj4gKwkJCSBwYXJ0ICE9IE5VTEwgPyBwYXJ0IDogTl8oIlVOS05PV04iKSwK
PiArCQkJIGRldi0+dXVpZCk7Cj4gKwkgICAgZ3J1Yl9mcmVlIChwYXJ0KTsKPiArCj4gKwkgICAg
aWYgKCFncnViX3Bhc3N3b3JkX2dldCAoKGNoYXIgKikgY2FyZ3MtPmtleV9kYXRhLCBHUlVCX0NS
WVBUT0RJU0tfTUFYX1BBU1NQSFJBU0UpKQo+ICsJICAgICAgewo+ICsJICAgICAgICBncnViX2Vy
cm9yIChHUlVCX0VSUl9CQURfQVJHVU1FTlQsICJwYXNzcGhyYXNlIG5vdCBzdXBwbGllZCIpOwo+
ICsJICAgICAgICBnb3RvIGVycm9yOwo+ICsJICAgICAgfQo+ICsJICAgIGNhcmdzLT5rZXlfbGVu
ID0gZ3J1Yl9zdHJsZW4gKChjaGFyICopIGNhcmdzLT5rZXlfZGF0YSk7Cj4gKwo+ICsgICAgICAg
ICAgICByZXQgPSBjci0+cmVjb3Zlcl9rZXkgKHNvdXJjZSwgZGV2LCBjYXJncyk7CgpUaGVyZSdz
IGEgc3BhY2luZyBpc3N1ZSBoZXJlLgoKPiArCSAgICBpZiAocmV0ID09IEdSVUJfRVJSX05PTkUp
Cj4gKwkgICAgICBicmVhazsKPiArCSAgICBpZiAocmV0ICE9IEdSVUJfRVJSX0FDQ0VTU19ERU5J
RUQgfHwgdHJpZXMgPT0gMSkKPiArCSAgICAgIGdvdG8gZXJyb3I7Cj4gKwkgICAgZ3J1Yl9wdXRz
XyAoTl8oIkludmFsaWQgcGFzc3BocmFzZS4iKSk7Cj4gKwo+ICsJICAgIC8qIENsZWFyIHRoZSBs
YXN0IGVycm9yIHRvIGF2b2lkIHJlY292ZXJfa2V5KCkgcmV0cnkgZmFpbHVyZS4gKi8KPiArCSAg
ICBncnViX2Vycm5vID0gR1JVQl9FUlJfTk9ORTsKCkNhbiB5b3UgZWxhYm9yYXRlIG9uIHdoYXQg
dGhlICJyZWNvdmVyX2tleSgpIHJldHJ5IGZhaWx1cmUuIiBpcz8KCj4gIAkgIH0KPiAtCWNhcmdz
LT5rZXlfbGVuID0gZ3J1Yl9zdHJsZW4gKChjaGFyICopIGNhcmdzLT5rZXlfZGF0YSk7Cj4gICAg
ICAgIH0KPiAgCj4gLSAgICByZXQgPSBjci0+cmVjb3Zlcl9rZXkgKHNvdXJjZSwgZGV2LCBjYXJn
cyk7Cj4gLSAgICBpZiAocmV0ICE9IEdSVUJfRVJSX05PTkUpCj4gLSAgICAgIGdvdG8gZXJyb3I7
Cj4gLQo+ICAgICAgcmV0ID0gZ3J1Yl9jcnlwdG9kaXNrX2luc2VydCAoZGV2LCBuYW1lLCBzb3Vy
Y2UpOwo+ICAgICAgaWYgKHJldCAhPSBHUlVCX0VSUl9OT05FKQo+ICAgICAgICBnb3RvIGVycm9y
Owo+IC0tLSBhL2luY2x1ZGUvZ3J1Yi9jcnlwdG9kaXNrLmgKPiArKysgYi9pbmNsdWRlL2dydWIv
Y3J5cHRvZGlzay5oCj4gQEAgLTY0LDYgKzY0LDkgQEAKPiAgCj4gICNkZWZpbmUgR1JVQl9DUllQ
VE9ESVNLX01BWF9LRVlGSUxFX1NJWkUgODE5Mgo+ICAKPiArLyogTnVtYmVyIG9mIHBhc3NwaHJh
c2UgYXR0ZW1wdHMgdGhlIHVzZXIgaXMgYWxsb3dlZC4gTXVzdCBiZSA+IDAuICovCj4gKyNkZWZp
bmUgR1JVQl9DUllQVE9ESVNLX1BBU1NQSFJBU0VfVFJJRVMgMwoKSSdkIHN1Z2dlc3QgaW5zdGVh
ZCBvZiBoYXZpbmcgdGhpcyBoYXJkIGNvZGVkLCB0byBpbnN0ZWFkIHJlYWQgdGhpcwp2YWx1ZSBm
cm9tIGEgR1JVQiBlbnZpcm9ubWVudCB2YXJpYWJsZSAobWF5YmUgbmFtZWQKZ3J1Yl9jcnlwdG9k
aXNrX3Bhc3NwaHJhc2VfdHJpZXMpLiBUaGlzIGFsbG93cyBlYXN5IGNvbmZpZ3VyYXRpb24gZnJv
bQovZXRjL2dydWIuZCBzY3JpcHRzLgoKT3ZlciBhbGwsIGxvb2tzIHByZXR0eSBnb29kIHRob3Vn
aC4KCkdsZW5uCgo+ICsKPiAgc3RydWN0IGdydWJfY3J5cHRvZGlzazsKPiAgCj4gIHR5cGVkZWYg
Z2NyeV9lcnJfY29kZV90Cj4gCj4gX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX18KPiBHcnViLWRldmVsIG1haWxpbmcgbGlzdAo+IEdydWItZGV2ZWxAZ251Lm9y
Zwo+IGh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwKCl9f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwg
bWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFp
bG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
