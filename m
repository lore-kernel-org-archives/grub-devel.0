Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 9E13BCD4F3A
	for <grub-devel@archiver.kernel.org>; Thu, 13 Nov 2025 02:14:30 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vJMqY-0005jp-25; Wed, 12 Nov 2025 21:14:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1vJMqV-0005dn-IO
 for grub-devel@gnu.org; Wed, 12 Nov 2025 21:13:59 -0500
Received: from mail-vk1-xa30.google.com ([2607:f8b0:4864:20::a30])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1vJMqT-0004VG-9U
 for grub-devel@gnu.org; Wed, 12 Nov 2025 21:13:59 -0500
Received: by mail-vk1-xa30.google.com with SMTP id
 71dfb90a1353d-55982d04792so225377e0c.1
 for <grub-devel@gnu.org>; Wed, 12 Nov 2025 18:13:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1763000035;
 x=1763604835; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to;
 bh=EMs06XfOd/e6TpyQmeSCu06ZkVOj8FvDrJQ5oF0eAGo=;
 b=OBqskaKNqx/b0JYLhFwDV80ZDskQ0zEjLH0l34y4SZjIVMZdi8lQ2Dna1kpk77+i6F
 JJVQUvUJxOI/xJ+dgbY/dmVPOa11jAsqIAYaUiVjBj36B07nB+1izUoVgMUwo8eN2YCB
 ERRLpwJxeFIDhiUxaFeJRE5uG3JOG28q7cIsypopp/sfLMGIezAbGx8IZn/eTytfvpTp
 P9ghuAJc4fi7JJ++pDqERpDBxRro/BpmLqfmicbZtcaz56wZUdR8qoiXGJD3HECvIOAC
 Eod1gc697W/RUpnVTpUz+vrbfBp/OmGI5WdsvqcL33CC1PPZCW0ibEQLQKcay5bIoj77
 vWbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1763000035; x=1763604835;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=EMs06XfOd/e6TpyQmeSCu06ZkVOj8FvDrJQ5oF0eAGo=;
 b=emSqg2+mZJ73tELCaayCjHMnJvoJE1npXirM+idFqNSGCJh3NeDB3ouCMfaAOdrduh
 VAlTU+kn+VuLz4RoowN1/btyqhBylZAtsjEBu9V/WlX17iyzNEp5uT40OnF4/HR+bWHL
 l6hUYx1InWrFLOMe4J5IlnhDcEFuSkfHPUtfI3vQVjXxeYRvkjhqhjBgTx1HWlRii5C+
 jY0PUUZDTna26p20wxPdUEtX9PvwZ3Kk3dR+CntJPFVlah7dLZIvXlrKBWFZYPa18xgc
 jJ9KjVYiEec29Ydg7L+kXUqAencxgDs5pO/Gro79j4n3Ko1t6LNbK47/xytDwFu0nEX8
 /iDg==
X-Forwarded-Encrypted: i=1;
 AJvYcCV2TAkqmhVo7U888fIpSL3jZCnRtK2IJgwBYwxv0JCbctEfpvv4M2eBWTGzc6WRxT34ed2QCnAU85Xm@gnu.org
X-Gm-Message-State: AOJu0Ywxp8vejY+wXczzFCkVfyCky8NUUJcEbuyBGfr/TzObQ0W2R+I5
 w4jsFLa3EbrheBeIJRtZXnWddc3N6U/l4zH0eBKKjTcO3MLNpv/xY9GjeKaKLElUMAI4MVohlZa
 5UoQ=
X-Gm-Gg: ASbGnctDo+LQV4/qn90iaeRojKEkdsCuGNQ1SEf+dej6gEvrC7fANKBaTYghqToXwdo
 RNJI+7mmeMz0TSPoaGEOfQAL5DTwXcCxlcNEH6X01Ekw+n6ZzdmsWXR1TRFlA7xkMD05q1uoaOS
 wyd3WzJ9c56P6tEAr2ZjU19+vfISwfd0XX7bnA6DXECsNkB5Rb32akL1PmGaX/wY0p0lKVRqJ9l
 SiIGR2GxYZeZgrQjvODvNbEh2+dCa7uXRR5sqdPafHqc6F8p6Bm7j+abRXeVhYuKwLYB7rB2qr2
 +Rx60pWywOzrWRbdK1rSt/RGfA9tr75OAhBYPPLSWphiykPeiR124O/LvradgVXVNemZrpwiwHy
 6HfvBXPjzpMyCwuqA4uWgapqMiehonNleM3KlH1BuZXNeNt5fsXt0k/1YHSLL0dZ3fTCqJB8aH3
 JV+CNub92j6pKxqdMH7k/gsIAn4gaQ6Q==
X-Google-Smtp-Source: AGHT+IGNXkzVlPIjulNxRYuSNyELNj4H41DwsP3RDzU9dscR6uOJoZ5D5D4AnbRdfc/rm48q4GI3yQ==
X-Received: by 2002:a05:620a:170c:b0:8b1:2fab:30a8 with SMTP id
 af79cd13be357-8b29b7f08a5mr677934885a.74.1762999695847; 
 Wed, 12 Nov 2025 18:08:15 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-8b2aee9e676sm40031985a.7.2025.11.12.18.08.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 12 Nov 2025 18:08:15 -0800 (PST)
Date: Wed, 12 Nov 2025 20:07:58 -0600
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <daniel.kiper@oracle.com>
Cc: Andrew Hamilton <adhamilt@gmail.com>, The development of GNU GRUB
 <grub-devel@gnu.org>, lsandova@redhat.com
Subject: Re: [PATCH v5 1/3] tests: Split ZFS ZSTD Test Into New File
Message-ID: <20251112200758.58a0fc02@crass-HP-ZBook-15-G2>
In-Reply-To: <aRTlhw3Nh0JxriSH@tomti.i.net-space.pl>
References: <20251107034141.578535-1-adhamilt@gmail.com>
 <20251107034141.578535-2-adhamilt@gmail.com>
 <20251108205548.0886f2a9@crass-HP-ZBook-15-G2>
 <aRTlhw3Nh0JxriSH@tomti.i.net-space.pl>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.41; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::a30;
 envelope-from=development@efficientek.com; helo=mail-vk1-xa30.google.com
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

T24gV2VkLCAxMiBOb3YgMjAyNSAyMDo1MjozOSArMDEwMApEYW5pZWwgS2lwZXIgPGRhbmllbC5r
aXBlckBvcmFjbGUuY29tPiB3cm90ZToKCj4gT24gU2F0LCBOb3YgMDgsIDIwMjUgYXQgMDg6NTU6
NDhQTSAtMDYwMCwgR2xlbm4gV2FzaGJ1cm4gd3JvdGU6Cj4gPiBPbiBUaHUsICA2IE5vdiAyMDI1
IDIxOjQxOjM3IC0wNjAwIEFuZHJldyBIYW1pbHRvbiA8YWRoYW1pbHRAZ21haWwuY29tPiB3cm90
ZToKPiA+ID4gU3BsaXQgWkZTIFpTVEQgdGVzdCBpbnRvIGl0cyBvd24gdGVzdCBzY3JpcHQuIEFk
ZCBhIGNoZWNrCj4gPiA+IHRvIHRoZSBuZXcgdGVzdCBzY3JpcHQgdG8gc2VlIGlmIHRoZSB6ZnMg
dXRpbGl0eSBpbnN0YWxsZWQKPiA+ID4gb24gdGhlIGhvc3Qgc3VwcG9ydHMgInpzdGQiIGNvbXBy
ZXNzaW9uIGJlZm9yZSBydW5uaW5nIHRoZQo+ID4gPiB0ZXN0IGFuZCBza2lwIHRoZSB0ZXN0IGlm
IG5vdC4gSXQgc2VlbXMgYXQgbGVhc3Qgc29tZQo+ID4gPiB6ZnMtZnVzZSBiaW5hcmllcyBkbyBu
b3Qgc3VwcG9ydCB6c3RkIGNvbXByZXNzaW9uIGFuZCB0aGUgY3VycmVudAo+ID4gPiB0ZXN0IHdp
bGwgZmFpbCBpbiB0aGF0IGNhc2UuIFNwbGl0dGluZyBpbnRvIGEgbmV3IGZpbGUgd2lsbCBhdm9p
ZAo+ID4gPiBtYXNraW5nIG90aGVyIHRlc3QgZmFpbHVyZXMgZHVlIHRvIG1pc3NpbmcgenN0ZCBz
dXBwb3J0Lgo+ID4gPgo+ID4gPiBTaWduZWQtb2ZmLWJ5OiBBbmRyZXcgSGFtaWx0b24gPGFkaGFt
aWx0QGdtYWlsLmNvbT4KPiA+ID4gUmV2aWV3ZWQtYnk6IERhbmllbCBLaXBlciA8ZGFuaWVsLmtp
cGVyQG9yYWNsZS5jb20+Cj4gPiA+IC0tLQo+ID4gPiAgLmdpdGlnbm9yZSAgICAgICAgICAgICB8
ICAxICsKPiA+ID4gIE1ha2VmaWxlLnV0aWwuZGVmICAgICAgfCAgNiArKysrKysKPiA+ID4gIHRl
c3RzL3pmc190ZXN0LmluICAgICAgfCAgMSAtCj4gPiA+ICB0ZXN0cy96ZnNfenN0ZF90ZXN0Lmlu
IHwgMzAgKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrCj4gPiA+ICA0IGZpbGVzIGNoYW5n
ZWQsIDM3IGluc2VydGlvbnMoKyksIDEgZGVsZXRpb24oLSkKPiA+ID4gIGNyZWF0ZSBtb2RlIDEw
MDY0NCB0ZXN0cy96ZnNfenN0ZF90ZXN0LmluCj4gPiA+Cj4gPiA+IGRpZmYgLS1naXQgYS8uZ2l0
aWdub3JlIGIvLmdpdGlnbm9yZQo+ID4gPiBpbmRleCA1MjRmMmU2ZDAuLjY3YWQyZDI2ZCAxMDA2
NDQKPiA+ID4gLS0tIGEvLmdpdGlnbm9yZQo+ID4gPiArKysgYi8uZ2l0aWdub3JlCj4gPiA+IEBA
IC0yODMsMyArMjgzLDQgQEAgd2lkdGhzcGVjLmJpbgo+ID4gPiAgL3hmc190ZXN0Cj4gPiA+ICAv
eHpjb21wcmVzc190ZXN0Cj4gPiA+ICAvemZzX3Rlc3QKPiA+ID4gKy96ZnNfenN0ZF90ZXN0Cj4g
PiA+IGRpZmYgLS1naXQgYS9NYWtlZmlsZS51dGlsLmRlZiBiL01ha2VmaWxlLnV0aWwuZGVmCj4g
PiA+IGluZGV4IDkxNzIwZTYyNy4uN2I5MWMwYjYxIDEwMDY0NAo+ID4gPiAtLS0gYS9NYWtlZmls
ZS51dGlsLmRlZgo+ID4gPiArKysgYi9NYWtlZmlsZS51dGlsLmRlZgo+ID4gPiBAQCAtOTE0LDYg
KzkxNCwxMiBAQCBzY3JpcHQgPSB7Cj4gPiA+ICAgIGNvbW1vbiA9IHRlc3RzL3pmc190ZXN0Lmlu
Owo+ID4gPiAgfTsKPiA+ID4KPiA+ID4gK3NjcmlwdCA9IHsKPiA+ID4gKyAgdGVzdGNhc2UgPSBu
YXRpdmU7Cj4gPiA+ICsgIG5hbWUgPSB6ZnNfenN0ZF90ZXN0Owo+ID4gPiArICBjb21tb24gPSB0
ZXN0cy96ZnNfenN0ZF90ZXN0LmluOwo+ID4gPiArfTsKPiA+ID4gKwo+ID4gPiAgc2NyaXB0ID0g
ewo+ID4gPiAgICB0ZXN0Y2FzZSA9IG5hdGl2ZTsKPiA+ID4gICAgbmFtZSA9IGNwaW9fdGVzdDsK
PiA+ID4gZGlmZiAtLWdpdCBhL3Rlc3RzL3pmc190ZXN0LmluIGIvdGVzdHMvemZzX3Rlc3QuaW4K
PiA+ID4gaW5kZXggZTFjYjc2NmE1Li5jZDU0N2I0ZDIgMTAwNjQ0Cj4gPiA+IC0tLSBhL3Rlc3Rz
L3pmc190ZXN0LmluCj4gPiA+ICsrKyBiL3Rlc3RzL3pmc190ZXN0LmluCj4gPiA+IEBAIC0xOSw3
ICsxOSw2IEBAIGZpCj4gPiA+ICAiQGJ1aWxkZGlyQC9ncnViLWZzLXRlc3RlciIgemZzX2x6amIK
PiA+ID4gICJAYnVpbGRkaXJAL2dydWItZnMtdGVzdGVyIiB6ZnNfZ3ppcAo+ID4gPiAgIkBidWls
ZGRpckAvZ3J1Yi1mcy10ZXN0ZXIiIHpmc196bGUKPiA+ID4gLSJAYnVpbGRkaXJAL2dydWItZnMt
dGVzdGVyIiB6ZnNfenN0ZAo+ID4gPiAgIkBidWlsZGRpckAvZ3J1Yi1mcy10ZXN0ZXIiIHpmc19y
YWlkejMKPiA+ID4gICJAYnVpbGRkaXJAL2dydWItZnMtdGVzdGVyIiB6ZnNfcmFpZHoyCj4gPiA+
ICAiQGJ1aWxkZGlyQC9ncnViLWZzLXRlc3RlciIgemZzX3JhaWR6Cj4gPiA+IGRpZmYgLS1naXQg
YS90ZXN0cy96ZnNfenN0ZF90ZXN0LmluIGIvdGVzdHMvemZzX3pzdGRfdGVzdC5pbgo+ID4gPiBu
ZXcgZmlsZSBtb2RlIDEwMDY0NAo+ID4gPiBpbmRleCAwMDAwMDAwMDAuLjFiOGEyMDIxMgo+ID4g
PiAtLS0gL2Rldi9udWxsCj4gPiA+ICsrKyBiL3Rlc3RzL3pmc196c3RkX3Rlc3QuaW4KPiA+ID4g
QEAgLTAsMCArMSwzMCBAQAo+ID4gPiArIyFAQlVJTERfU0hFQkFOR0AKPiA+ID4gKwo+ID4gPiAr
c2V0IC1lCj4gPiA+ICsKPiA+ID4gK2lmIFsgIngkRVVJRCIgPSAieCIgXSA7IHRoZW4KPiA+ID4g
KyAgRVVJRD1gaWQgLXVgCj4gPiA+ICtmaQo+ID4gPiArCj4gPiA+ICtpZiBbICIkRVVJRCIgIT0g
MCBdIDsgdGhlbgo+ID4gPiArICAgZXhpdCA5OQo+ID4gPiArZmkKPiA+ID4gKwo+ID4gPiAraWYg
ISB3aGljaCB6cG9vbCA+L2Rldi9udWxsIDI+JjE7IHRoZW4KPiA+ID4gKyAgIGVjaG8gInpwb29s
IG5vdCBpbnN0YWxsZWQ7IGNhbm5vdCB0ZXN0IHpmcy4iCj4gPiA+ICsgICBleGl0IDc3Cj4gPiA+
ICtmaQo+ID4gPiArCj4gPiA+ICtpZiAhIHdoaWNoIHpmcyA+L2Rldi9udWxsIDI+JjE7IHRoZW4K
PiA+ID4gKyAgIGVjaG8gInpmcyBub3QgaW5zdGFsbGVkOyBjYW5ub3QgdGVzdCB6ZnMuIgo+ID4g
PiArICAgZXhpdCA3Nwo+ID4gPiArZmkKPiA+ID4gKwo+ID4gPiArIyBJZiBPcGVuWkZTIGlzIG5v
dCBpbnN0YWxsZWQgKG9ubHkgemZzLWZ1c2UgZm9yIGV4YW1wbGUpIHRoZW4KPiA+ID4gKyMgc2tp
cCBaU1REIGNvbXByZXNzaW9uIHRlc3RpbmcuCj4gPgo+ID4gVGhpcyBpcyBraW5kIG9mIG1pc2xl
YWRpbmcgYXMgYSBjb21tZW50LiBJdHMgcmVhbGx5LCAiSWYgdGhlIFpGUwo+ID4gaW1wbGVtZW50
YXRpb24gZG9lcyBub3Qgc3VwcG9ydCBaU1REIGNvbXByZXNzaW9uLCBmb3IgZXhhbXBsZSB6ZnMt
ZnVzZSwKPiA+IHRoZW4gZmFpbCBlYXJseS4iIE9wZW5aRlMganVzdCBoYXBwZW5zIHRvIGJlIHRo
ZSBvbmx5IFpGUwo+ID4gaW1wbGVtZW50YXRpb24gdGhhdCBjdXJyZW50bHkgc3VwcG9ydHMgWlNU
RCBjb21wcmVzc2lvbi4gQW5kIHRoaXMgbWlnaHQKPiA+IG5vdCBldmVuIGJlIHRydWUsIGRvIFNv
bGFyaXMgaW1wbGVtZW50YXRpb25zIHN1cHBvcnQgWlNURD8gQSBxdWljawo+ID4gc2VhcmNoIHN1
Z2dlc3RzIHllcy4gTm93IHJ1bm5pbmcgdGVzdHMgaXMgb25seSBvZmZpY2lhbGx5IG9uIERlYmlh
biAoYXMKPiA+IG9mIG5vdyksIGJ1dCBJIGRvbid0IHRoaW5rIHRoaXMgY29tbWVudCBuZWVkcyB0
byB0YWtlIHRoYXQgYXMgYW4KPiA+IGFzc3VtcHRpb24uCj4gCj4gQW5kcmV3LCBjb3VsZCB5b3Ug
Zml4IHRoaXM/Cj4gCj4gPiA+ICtpZiAhIHpmcyBnZXQgMj4mMSB8IGdyZXAgLUYgImNvbXByZXNz
aW9uIiB8IGdyZXAgLUYgInpzdGQiOyB0aGVuCj4gPiA+ICsgICBlY2hvICJ6ZnMgenN0ZCBjb21w
cmVzc2lvbiBub3Qgc3VwcG9ydGVkOyBjYW5ub3QgdGVzdCB6ZnMgenN0ZC4iCj4gPiA+ICsgICBl
eGl0IDc3Cj4gPgo+ID4gVGhlc2Ugc2hvdWxkIGJlIHJldmVydGVkIHRvIHJldHVybiA5OS4gSSBl
eHBsYWluZWQgaW4gYSByZXBseSB0byB0aGUgdjQKPiA+IHBhdGNoLiBBcG9sb2dpemUgZm9yIG5v
dCBjYXRjaGluZyB0aGlzIHNvb25lci4KPiAKPiBHbGVubiwgT0ssIHNvLCBBSVVJIHlvdSBhcmUg
T0sgd2l0aCBlYXJsaWVyIHR3byA3NydzIGJ1dCB0aGlzIG9uZSBzaG91bGQKPiBiZSByZXZlcnRl
ZCB0byA5OS4gUmlnaHQ/CgpUaGV5IHJlYWxseSBzaG91bGQgYWxsIGJlIDk5LCB3aGljaCBtZWFu
cyB0aGUgdGVzdCBmYWlsZWQgZm9yIGEgcmVhc29uCm90aGVyIHRoYW4gIkdSVUIgaGFzIGEgYnVn
IHRoYXQgbmVlZHMgdG8gYmUgZml4ZWQiLiBUaGlzIHR5cGljYWxseSBpcwpiZWNhdXNlIG9mIGEg
bWlzY29uZmlndXJlZCBlbnZpcm9ubWVudCwgd2hpY2ggaXMgd2hhdCBhbGwgdGhlIGFib3ZlCnRl
c3RzIGNoZWNrIGZvci4gQSA3NyBtZWFucywgc2tpcCB0aGlzIHRlc3QgYmVjYXVzZSBpdCB0ZXN0
cyBmb3IKc29tZXRoaW5nIG5vdCByZWxldmFudCB0byB0aGlzIHRhcmdldC4KCkdsZW5uCgo+IAo+
IERhbmllbAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18K
R3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMu
Z251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
