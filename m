Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id DD2A9CD4F48
	for <grub-devel@archiver.kernel.org>; Sat, 15 Nov 2025 04:35:33 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vK80C-0003Yj-7h; Fri, 14 Nov 2025 23:35:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1vK809-0003YE-9l
 for grub-devel@gnu.org; Fri, 14 Nov 2025 23:35:05 -0500
Received: from mail-qv1-xf35.google.com ([2607:f8b0:4864:20::f35])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1vK806-0001m3-Vg
 for grub-devel@gnu.org; Fri, 14 Nov 2025 23:35:04 -0500
Received: by mail-qv1-xf35.google.com with SMTP id
 6a1803df08f44-88267973e5cso15789166d6.3
 for <grub-devel@gnu.org>; Fri, 14 Nov 2025 20:35:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1763181301;
 x=1763786101; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to;
 bh=6/+O+S/aEPtlA/1I4d7dzQh7SGCwkEa9QLPF6sfokG4=;
 b=gDj9jAH8YnCJ6ghkkJ8PtCzLjIodMsa06Ib9s8+ehGzhJLa1cBjx9h7Mk3rE404frG
 zFG2tpCEsBXma/Zad6ym44oIHz1Fv3o5ZRjlwqewuX4m+QJHupJePAwBOkWSjOUfDCJk
 kTV8vtmtfG5/wscx5CncPCCpVdJJIOkoGMh6ziKdrtPy/6L2VyyrFqnf37S2La9bjepc
 AeYyjj7fICduHg7FL7Au/1UqqTzziSYHIP47Skqzw2gNAzriyp4QhOSpSp67YLaYCN5P
 UGw6vEENeaK+7mz5Y/pDJ/ANgmNm9Uf8CiRQ/vkvUb5ze8QmYi1KRKjq9JGdT3x1z+J2
 Y+gA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1763181301; x=1763786101;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=6/+O+S/aEPtlA/1I4d7dzQh7SGCwkEa9QLPF6sfokG4=;
 b=Xu7ZqyMyRvhBO6tuwHziyvb4Vi5Dyj8Rcn93OXjca0vHcf61yag4+uWcEfucYT3ijZ
 MokgLA3aeHXXlmk3cNxJK61D/svKaVVHCSdPSawrcMbDCWbDcNxIwv6j672/kPGzXLk5
 fMyYfSi5hmyyBWs5yx7s05FgNxWb/gJNWcblctP5PQLjDjEta+lCsG4ZzXaNWDc7DmO3
 ZlVZC+UqjkTEjsxY8s7rtBp8mPVG5rN0vd2lsyvL8YQhRsMUzwRxsAUE5oBsLEIqt+Kv
 +84CPjbmyKApV+4Oj8NrUV3IYO2OBc3s261Z4KJVlEHigV9B/9nRYZjfY6W4iKhd+Bbb
 He2A==
X-Gm-Message-State: AOJu0Ywbsda0NDC0Z139ERVoUlJQSXcXvx7HLA9eCtXW04bsWftodG4U
 vnv35hAQM/kr7F69GXTg1uzKtPDvDovXkGQM73bwLnWUb/uuxYfO0byq7xLMlvuD0Q==
X-Gm-Gg: ASbGnctRjlIgQiklzlmZWDRCbCl3w6BNbGlb6EhPV6d0UaJnNI0AUajuD2Yp3bGkQK4
 Hv8k4a2twMFxzZF1B+/g3eMBHOibX3CHX9/RXUxRAmlkC292CbFMAhKOG4NSXdjt/jcQy73GTpc
 tCHt0Zxycv79CzggnvoTGWnJe55/4ClzE/EHR1lLq6w5WAQyNlkrbGmoeUxye6QPyHKj+wZL5O8
 9NFFZVo44+IffCfYfG/yEDd6sAIlw+sUyds+WetAmx2o7JqOWGpul8JCXmXtcRKaHhyjma5wuxR
 Y+gJFRIXsKcMV5kvtxp99aV5Ysyr/NcS9mkiPpFupg1DHYW2gFHuccU3+bLBrhlYCOL+bCWLpy5
 VN3W8G0GHTz90oVAZp5WDOeHXa2Zkm9QHKbYT1WRTL3XkE6OWBSz01rgwyv/PA0kthJrcysPVu4
 6TNCV1gvTAeiOfiXLFrfSNHXRsqjbpbKCHFltWYTqJ
X-Google-Smtp-Source: AGHT+IEEERJT+t5hrSFbfcM4xzct6ElUAC4QBxF8lul5xcDt4FrFuQwqCi3qrrn5rXv04DZvwGIpsQ==
X-Received: by 2002:a05:6214:250e:b0:882:49b3:c696 with SMTP id
 6a1803df08f44-882926b3690mr85036336d6.50.1763181301291; 
 Fri, 14 Nov 2025 20:35:01 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-882865342c4sm44660216d6.28.2025.11.14.20.35.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 14 Nov 2025 20:35:01 -0800 (PST)
Date: Fri, 14 Nov 2025 22:34:47 -0600
From: Glenn Washburn <development@efficientek.com>
To: Andrew Hamilton <adhamilt@gmail.com>
Cc: grub-devel@gnu.org, daniel.kiper@oracle.com, lsandova@redhat.com
Subject: Re: [PATCH v6 1/3] tests: Split ZFS ZSTD Test Into New File
Message-ID: <20251114223447.25332890@crass-HP-ZBook-15-G2>
In-Reply-To: <CA+04=DasjCF37y3A_GSEoCB9AbOE9Uv79-QDhhw0jBx98y8cGw@mail.gmail.com>
References: <20251114010808.105002-1-adhamilt@gmail.com>
 <20251114010808.105002-2-adhamilt@gmail.com>
 <20251113233210.6afb597c@crass-HP-ZBook-15-G2>
 <CA+04=DasjCF37y3A_GSEoCB9AbOE9Uv79-QDhhw0jBx98y8cGw@mail.gmail.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.41; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::f35;
 envelope-from=development@efficientek.com; helo=mail-qv1-xf35.google.com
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

T24gRnJpLCAxNCBOb3YgMjAyNSAxNzoxOTozMSAtMDYwMApBbmRyZXcgSGFtaWx0b24gPGFkaGFt
aWx0QGdtYWlsLmNvbT4gd3JvdGU6Cgo+IE9uIFRodSwgTm92IDEzLCAyMDI1IGF0IDExOjMy4oCv
UE0gR2xlbm4gV2FzaGJ1cm4KPiA8ZGV2ZWxvcG1lbnRAZWZmaWNpZW50ZWsuY29tPiB3cm90ZToK
PiA+Cj4gPiBPbiBUaHUsIDEzIE5vdiAyMDI1IDE5OjA4OjA0IC0wNjAwCj4gPiBBbmRyZXcgSGFt
aWx0b24gPGFkaGFtaWx0QGdtYWlsLmNvbT4gd3JvdGU6Cj4gPgo+ID4gPiBTcGxpdCBaRlMgWlNU
RCB0ZXN0IGludG8gaXRzIG93biB0ZXN0IHNjcmlwdC4gQWRkIGEgY2hlY2sKPiA+ID4gdG8gdGhl
IG5ldyB0ZXN0IHNjcmlwdCB0byBzZWUgaWYgdGhlIHpmcyB1dGlsaXR5IGluc3RhbGxlZAo+ID4g
PiBvbiB0aGUgaG9zdCBzdXBwb3J0cyAienN0ZCIgY29tcHJlc3Npb24gYmVmb3JlIHJ1bm5pbmcg
dGhlCj4gPiA+IHRlc3QgYW5kIGZhaWwgdGhlIHRlc3QgaWYgbm90LiBJdCBzZWVtcyBhdCBsZWFz
dCBzb21lCj4gPiA+IHpmcy1mdXNlIGJpbmFyaWVzIGRvIG5vdCBzdXBwb3J0IHpzdGQgY29tcHJl
c3Npb24gYW5kIHRoZSBjdXJyZW50Cj4gPiA+IHRlc3Qgd2lsbCBmYWlsIGluIHRoYXQgY2FzZS4g
U3BsaXR0aW5nIGludG8gYSBuZXcgZmlsZSB3aWxsIGF2b2lkCj4gPiA+IG1hc2tpbmcgb3RoZXIg
dGVzdCBmYWlsdXJlcyBkdWUgdG8gbWlzc2luZyB6c3RkIHN1cHBvcnQuCj4gPiA+Cj4gPiA+IFNp
Z25lZC1vZmYtYnk6IEFuZHJldyBIYW1pbHRvbiA8YWRoYW1pbHRAZ21haWwuY29tPgo+ID4gPiBS
ZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJAb3JhY2xlLmNvbT4KPiA+ID4g
LS0tCj4gPiA+ICAuZ2l0aWdub3JlICAgICAgICAgICAgIHwgIDEgKwo+ID4gPiAgTWFrZWZpbGUu
dXRpbC5kZWYgICAgICB8ICA2ICsrKysrKwo+ID4gPiAgdGVzdHMvemZzX3Rlc3QuaW4gICAgICB8
ICAxIC0KPiA+ID4gIHRlc3RzL3pmc196c3RkX3Rlc3QuaW4gfCAzMCArKysrKysrKysrKysrKysr
KysrKysrKysrKysrKysKPiA+ID4gIDQgZmlsZXMgY2hhbmdlZCwgMzcgaW5zZXJ0aW9ucygrKSwg
MSBkZWxldGlvbigtKQo+ID4gPiAgY3JlYXRlIG1vZGUgMTAwNjQ0IHRlc3RzL3pmc196c3RkX3Rl
c3QuaW4KPiA+ID4KPiA+ID4gZGlmZiAtLWdpdCBhLy5naXRpZ25vcmUgYi8uZ2l0aWdub3JlCj4g
PiA+IGluZGV4IDUyNGYyZTZkMC4uNjdhZDJkMjZkIDEwMDY0NAo+ID4gPiAtLS0gYS8uZ2l0aWdu
b3JlCj4gPiA+ICsrKyBiLy5naXRpZ25vcmUKPiA+ID4gQEAgLTI4MywzICsyODMsNCBAQCB3aWR0
aHNwZWMuYmluCj4gPiA+ICAveGZzX3Rlc3QKPiA+ID4gIC94emNvbXByZXNzX3Rlc3QKPiA+ID4g
IC96ZnNfdGVzdAo+ID4gPiArL3pmc196c3RkX3Rlc3QKPiA+ID4gZGlmZiAtLWdpdCBhL01ha2Vm
aWxlLnV0aWwuZGVmIGIvTWFrZWZpbGUudXRpbC5kZWYKPiA+ID4gaW5kZXggOTE3MjBlNjI3Li43
YjkxYzBiNjEgMTAwNjQ0Cj4gPiA+IC0tLSBhL01ha2VmaWxlLnV0aWwuZGVmCj4gPiA+ICsrKyBi
L01ha2VmaWxlLnV0aWwuZGVmCj4gPiA+IEBAIC05MTQsNiArOTE0LDEyIEBAIHNjcmlwdCA9IHsK
PiA+ID4gICAgY29tbW9uID0gdGVzdHMvemZzX3Rlc3QuaW47Cj4gPiA+ICB9Owo+ID4gPgo+ID4g
PiArc2NyaXB0ID0gewo+ID4gPiArICB0ZXN0Y2FzZSA9IG5hdGl2ZTsKPiA+ID4gKyAgbmFtZSA9
IHpmc196c3RkX3Rlc3Q7Cj4gPiA+ICsgIGNvbW1vbiA9IHRlc3RzL3pmc196c3RkX3Rlc3QuaW47
Cj4gPiA+ICt9Owo+ID4gPiArCj4gPiA+ICBzY3JpcHQgPSB7Cj4gPiA+ICAgIHRlc3RjYXNlID0g
bmF0aXZlOwo+ID4gPiAgICBuYW1lID0gY3Bpb190ZXN0Owo+ID4gPiBkaWZmIC0tZ2l0IGEvdGVz
dHMvemZzX3Rlc3QuaW4gYi90ZXN0cy96ZnNfdGVzdC5pbgo+ID4gPiBpbmRleCBlMWNiNzY2YTUu
LmNkNTQ3YjRkMiAxMDA2NDQKPiA+ID4gLS0tIGEvdGVzdHMvemZzX3Rlc3QuaW4KPiA+ID4gKysr
IGIvdGVzdHMvemZzX3Rlc3QuaW4KPiA+ID4gQEAgLTE5LDcgKzE5LDYgQEAgZmkKPiA+ID4gICJA
YnVpbGRkaXJAL2dydWItZnMtdGVzdGVyIiB6ZnNfbHpqYgo+ID4gPiAgIkBidWlsZGRpckAvZ3J1
Yi1mcy10ZXN0ZXIiIHpmc19nemlwCj4gPiA+ICAiQGJ1aWxkZGlyQC9ncnViLWZzLXRlc3RlciIg
emZzX3psZQo+ID4gPiAtIkBidWlsZGRpckAvZ3J1Yi1mcy10ZXN0ZXIiIHpmc196c3RkCj4gPiA+
ICAiQGJ1aWxkZGlyQC9ncnViLWZzLXRlc3RlciIgemZzX3JhaWR6Mwo+ID4gPiAgIkBidWlsZGRp
ckAvZ3J1Yi1mcy10ZXN0ZXIiIHpmc19yYWlkejIKPiA+ID4gICJAYnVpbGRkaXJAL2dydWItZnMt
dGVzdGVyIiB6ZnNfcmFpZHoKPiA+ID4gZGlmZiAtLWdpdCBhL3Rlc3RzL3pmc196c3RkX3Rlc3Qu
aW4gYi90ZXN0cy96ZnNfenN0ZF90ZXN0LmluCj4gPiA+IG5ldyBmaWxlIG1vZGUgMTAwNjQ0Cj4g
PiA+IGluZGV4IDAwMDAwMDAwMC4uZDU2NTRkNzYwCj4gPiA+IC0tLSAvZGV2L251bGwKPiA+ID4g
KysrIGIvdGVzdHMvemZzX3pzdGRfdGVzdC5pbgo+ID4gPiBAQCAtMCwwICsxLDMwIEBACj4gPiA+
ICsjIUBCVUlMRF9TSEVCQU5HQAo+ID4gPiArCj4gPiA+ICtzZXQgLWUKPiA+ID4gKwo+ID4gPiAr
aWYgWyAieCRFVUlEIiA9ICJ4IiBdIDsgdGhlbgo+ID4gPiArICBFVUlEPWBpZCAtdWAKPiA+ID4g
K2ZpCj4gPiA+ICsKPiA+ID4gK2lmIFsgIiRFVUlEIiAhPSAwIF0gOyB0aGVuCj4gPiA+ICsgICBl
eGl0IDk5Cj4gPiA+ICtmaQo+ID4gPiArCj4gPiA+ICtpZiAhIHdoaWNoIHpwb29sID4vZGV2L251
bGwgMj4mMTsgdGhlbgo+ID4gPiArICAgZWNobyAienBvb2wgbm90IGluc3RhbGxlZDsgY2Fubm90
IHRlc3QgemZzLiIKPiA+ID4gKyAgIGV4aXQgOTkKPiA+ID4gK2ZpCj4gPiA+ICsKPiA+ID4gK2lm
ICEgd2hpY2ggemZzID4vZGV2L251bGwgMj4mMTsgdGhlbgo+ID4gPiArICAgZWNobyAiemZzIG5v
dCBpbnN0YWxsZWQ7IGNhbm5vdCB0ZXN0IHpmcy4iCj4gPiA+ICsgICBleGl0IDk5Cj4gPiA+ICtm
aQo+ID4gPiArCj4gPiA+ICsjIElmIFpGUyBaU1REIGNvbXByZXNzaW9uIGlzIG5vdCBzdXBwb3J0
ZWQgKGFzIGlzIHRoZSBjYXNlIHdpdGggemZzLWZ1c2UKPiA+ID4gKyMgZm9yIGV4YW1wbGUgYXQg
dGhlIHRpbWUgb2Ygd3JpdGluZykgdGhlbiBmYWlsIGVhcmx5IHRoZSBaU1REIGNvbXByZXNzaW9u
IHRlc3RpbmcuCj4gPiA+ICtpZiAhIHpmcyBnZXQgMj4mMSB8IGdyZXAgLUYgImNvbXByZXNzaW9u
IiB8IGdyZXAgLUYgInpzdGQiOyB0aGVuCj4gPgo+ID4gVGhlIGxhc3QgZ3JlcCBzaG91bGQgaGF2
ZSAtcSBvcHRpb24uIEFuZCB3aGlsZSB5b3UncmUgYXQgaXQgeW91IGNhbgo+ID4gY29tYmluZSB0
aGUgdHdvIGdyZXBzIGludG8gb25lLCBsaWtlIGdyZXAgLXEgLUYgLWUgY29tcHJlc3Npb24gLWUg
enN0ZC4KPiBJJ2xsIGFkZCB0aGUgIi1xIiBvcHRpb24gaW4gdjcuIEkgdGhpbmsgY29tYmluaW5n
IHR3byAnLWUnIGV4cHJlc3Npb25zCj4gaXMgYW4gIm9yIiBjb25kaXRpb24sIGJ1dCBJIHdpbGwg
Y2hhbmdlIGl0IHRvIHVzZSBhIHNpbmdsZSBncmVwIHdpdGgKPiByZWd1bGFyIGV4cHJlc3Npb24g
dG8gYWNoaWV2ZSB0aGUgImFuZCIgd2l0aG91dCBhIHBpcGUgb3BlcmF0aW9uLgoKWW91J3JlIHJp
Z2h0LiBJdCBpcyBhbiAib3IiLiBJIGRpZCBhIHF1aWNrIHRlc3QgdGhhdCBpbmNvcnJlY3RseSBs
ZWFkCm1lIHRvIGJlbGlldmUgdGhhdCBpdCB3b3VsZCB3b3JrLiBJIGFzc3VtZSB0aGF0IHRoZSAi
enN0ZCIgaXMgYWZ0ZXIKdGhlICJjb21wcmVzc2lvbiIsIGluIHdoaWNoIGNhc2UgaXQgY291bGQg
YmU6IGdyZXAgLXEgLUUKImNvbXByZXNzaW9uLip6c3RkIi4gU29ycnkgYWJvdXQgdGhlIG5vaXNl
LgoKR2xlbm4KCj4gPgo+ID4gPiArICAgZWNobyAiemZzIHpzdGQgY29tcHJlc3Npb24gbm90IHN1
cHBvcnRlZDsgY2Fubm90IHRlc3QgemZzIHpzdGQuIgo+ID4gPiArICAgZXhpdCA5OQo+ID4gPiAr
ZmkKPiA+ID4gKwo+ID4gPiArIkBidWlsZGRpckAvZ3J1Yi1mcy10ZXN0ZXIiIHpmc196c3RkCj4g
Pgo+ID4gVGhhbmtzIGZvciBjaGFuZ2luZyB0aGVzZSBiYWNrIHRvIDk5Lgo+ID4KPiA+IEdsZW5u
Cj4gCj4gVGhhbmtzLAo+IEFuZHJldwoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3Jn
Cmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
