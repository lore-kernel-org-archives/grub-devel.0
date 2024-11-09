Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B0E18D5E123
	for <grub-devel@archiver.kernel.org>; Sat,  9 Nov 2024 07:51:52 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t9gFi-0006qf-5i; Sat, 09 Nov 2024 02:51:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1t9gFg-0006qW-4Q
 for grub-devel@gnu.org; Sat, 09 Nov 2024 02:51:24 -0500
Received: from smtp-relay-internal-1.canonical.com ([185.125.188.123])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1t9gFe-0000n7-3s
 for grub-devel@gnu.org; Sat, 09 Nov 2024 02:51:23 -0500
Received: from mail-oa1-f70.google.com (mail-oa1-f70.google.com
 [209.85.160.70])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id E6C943F2B5
 for <grub-devel@gnu.org>; Sat,  9 Nov 2024 07:51:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1731138661;
 bh=h4UBk9UIHllhX2SCCOXv6xlKLp1P8ZCEV8/Ibf3oU+U=;
 h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
 To:Cc:Content-Type;
 b=pfpfCOnrDYHftMRx0DyWQJy294BQ8KdDPVWfCYXHC0poE3b1Nb1wu46z7Ytrc8nHa
 42tzcQM+foM+UwAFYK3ifagkTHhDTuvl+U2u5M97PMqV+kqLdl+/Yhu3i1f9T2osMM
 VLKVKlw0FLG/irimlFUj05b8SuNJDOG3xVKJxNDAMQmEyeDUCHxVVb1VuNtXuxJYxv
 fEofIE9Xv3iTjjk7A+vYOmm10YZ4GKhDlMDoggI0eCeJuhIAmGNh5B+Gvt+cz/ejk8
 TGkq3LlFzOqStI2g7CNxaobY+3JBkq2Ex3qzRgs+LqdYtiKhsRuMGeYa4RpsafPykb
 2SieOSvw20J/w==
Received: by mail-oa1-f70.google.com with SMTP id
 586e51a60fabf-288543b7a16so4426475fac.3
 for <grub-devel@gnu.org>; Fri, 08 Nov 2024 23:51:01 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1731138661; x=1731743461;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=h4UBk9UIHllhX2SCCOXv6xlKLp1P8ZCEV8/Ibf3oU+U=;
 b=gu56/MsTiNLFHEtjS5fUzjlVGjbZIMR3Hg5OHfQmkh98f62tfVGwxHpkZHyYfuRbMg
 rEAvxoejqgigZQpuWp0XW/iUleR/+VoIMLsqiOLeMBfskwvNf8ChS7Sv85QxkahC6FbG
 tCxUYBXudVIHWZqwRhDdMQIMzbI9w7I1D5CIlytt/K4xwH7xTv5+k3eInRkfv5t5cN9w
 pEGtouixN4MN3L8AwJJNrlmve+0DXW3NdyTqKrScRpjTYfPXFNjeyOL6NegCxZwA1CHp
 blHbDWS3qO/soEPWBZKXEMX4Ewud/KXSUdAWPJi0Sbl3TT1Gxgg7Epb5ZPftBYAJKX39
 9ulg==
X-Gm-Message-State: AOJu0Yw4hmFxZYXYeinzhj372kiuanXdwN2KPQ33dfMBpro4YLU2Fm6t
 2cmCJsHE/+n3zeHpDSrcC0bfJNG0USVgrshbdCjFXeRXleM//8wC6xOIS8bnfvTx4aejiqfpfAL
 zrl6DVTYurmFSrfCy2LNQVqTS0H16linMYUz/pYAGQgiWtVL0Kp6JSj5/fBoapfbXoMAkMqxukO
 yHvC0bmpPVxVEuKXJpbLapk4qTvWOBtXMbEK6OnWk=
X-Received: by 2002:a05:6870:1699:b0:288:716b:142c with SMTP id
 586e51a60fabf-2956016b72emr5393781fac.18.1731138660590; 
 Fri, 08 Nov 2024 23:51:00 -0800 (PST)
X-Google-Smtp-Source: AGHT+IHEPMKMPUOnLxE17SxjfaRXLHbuQmVS92+iUBuH9sOQvIYgpJbnCa+07PRVBxZm8C6Un12urWtHbQcEQaYBnQc=
X-Received: by 2002:a05:6870:1699:b0:288:716b:142c with SMTP id
 586e51a60fabf-2956016b72emr5393775fac.18.1731138660234; Fri, 08 Nov 2024
 23:51:00 -0800 (PST)
MIME-Version: 1.0
References: <20241009081645.27489-1-mate.kukri@canonical.com>
 <20241009081645.27489-11-mate.kukri@canonical.com>
 <20241108124852.2bd0ddac@crass-HP-ZBook-15-G2>
In-Reply-To: <20241108124852.2bd0ddac@crass-HP-ZBook-15-G2>
From: Mate Kukri <mate.kukri@canonical.com>
Date: Sat, 9 Nov 2024 07:50:49 +0000
Message-ID: <CAAfJHtoi3H5ieCt0T5SzMzFBv7nmAV9kQ9YZN-6GeLCPLn-bCA@mail.gmail.com>
Subject: Re: [PATCH v8 10/10] efi: Disallow fallback to legacy Linux loader
 when shim says NX is required.
To: development@efficientek.com
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
 Daniel Kiper <dkiper@net-space.pl>
Received-SPF: pass client-ip=185.125.188.123;
 envelope-from=mate.kukri@canonical.com;
 helo=smtp-relay-internal-1.canonical.com
X-Spam_score_int: -46
X-Spam_score: -4.7
X-Spam_bar: ----
X-Spam_report: (-4.7 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.34,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, SPF_HELO_NONE=0.001,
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

SGkgR2xlbm4sCgo4IGFuZCA5IHdlcmUgc3BsaXQgYXMgdGhlIHNoaW0gbG9hZGVyIHNpdHVhdGlv
biBpc24ndCBzb3J0ZWQgdXBzdHJlYW0KeWV0LiAxMCBzaG91bGQgYmUgZHJvcHBlZC4KCk9uIEZy
aSwgTm92IDgsIDIwMjQgYXQgNjo0OeKAr1BNIEdsZW5uIFdhc2hidXJuCjxkZXZlbG9wbWVudEBl
ZmZpY2llbnRlay5jb20+IHdyb3RlOgo+Cj4gSGkgRGFuaWVsLAo+Cj4gTG9va3MgbGlrZSB0aGlz
IGFuZCB0aGUgdHdvIHBhdGNoZXMgcHJlY2VkaW5nIHRoaXMgd2VyZSBub3QgbWVyZ2VkCj4gaW50
byBnaXQsIG5vciBkbyBJIHNlZSBkaXNjdXNzaW9uIG9yIGhpbnRzIHRoYXQgdGhleSB3b3VsZCBi
ZSBkcm9wcGVkLgo+IElzIHRoaXMgaW50ZW50aW9uYWw/Cj4KPiBHbGVubgo+Cj4gT24gV2VkLCAg
OSBPY3QgMjAyNCAwOToxNjo0NSArMDEwMAo+IE1hdGUgS3VrcmkgPG1hdGUua3VrcmlAY2Fub25p
Y2FsLmNvbT4gd3JvdGU6Cj4KPiA+IFNpZ25lZC1vZmYtYnk6IE1hdGUgS3VrcmkgPG1hdGUua3Vr
cmlAY2Fub25pY2FsLmNvbT4KPiA+IC0tLQo+ID4gIGdydWItY29yZS9rZXJuL2VmaS9zYi5jICAg
ICAgfCAyOCArKysrKysrKysrKysrKysrKysrKysrKysrKysrCj4gPiAgZ3J1Yi1jb3JlL2xvYWRl
ci9lZmkvbGludXguYyB8IDEyICsrKysrKystLS0tLQo+ID4gIGluY2x1ZGUvZ3J1Yi9lZmkvYXBp
LmggICAgICAgfCAgMiArKwo+ID4gIGluY2x1ZGUvZ3J1Yi9lZmkvc2IuaCAgICAgICAgfCAgMiAr
Kwo+ID4gIDQgZmlsZXMgY2hhbmdlZCwgMzkgaW5zZXJ0aW9ucygrKSwgNSBkZWxldGlvbnMoLSkK
PiA+Cj4gPiBkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2tlcm4vZWZpL3NiLmMgYi9ncnViLWNvcmUv
a2Vybi9lZmkvc2IuYwo+ID4gaW5kZXggZDNkZTM5NTk5Li5jYmRiMjlhZTEgMTAwNjQ0Cj4gPiAt
LS0gYS9ncnViLWNvcmUva2Vybi9lZmkvc2IuYwo+ID4gKysrIGIvZ3J1Yi1jb3JlL2tlcm4vZWZp
L3NiLmMKPiA+IEBAIC0yMjUsMyArMjI1LDMxIEBAIGdydWJfc2hpbV9sb2NrX3ZlcmlmaWVyX3Nl
dHVwICh2b2lkKQo+ID4gICAgZ3J1Yl9lbnZfc2V0ICgic2hpbV9sb2NrIiwgInkiKTsKPiA+ICAg
IGdydWJfZW52X2V4cG9ydCAoInNoaW1fbG9jayIpOwo+ID4gIH0KPiA+ICsKPiA+ICtib29sCj4g
PiArZ3J1Yl9lZmlfY2hlY2tfbnhfcmVxdWlyZWQgKHZvaWQpCj4gPiArewo+ID4gKyAgaW50IG54
X3JlcXVpcmVkID0gMTsgLyogYXNzdW1lIHJlcXVpcmVkLCB1bmxlc3Mgd2UgY2FuIHByb3ZlIG90
aGVyd2lzZSAqLwo+ID4gKyAgZ3J1Yl9lZmlfc3RhdHVzX3Qgc3RhdHVzOwo+ID4gKyAgZ3J1Yl9z
aXplX3QgbW9rX3BvbGljeV9zeiA9IDA7Cj4gPiArICBjaGFyICptb2tfcG9saWN5ID0gTlVMTDsK
PiA+ICsgIGdydWJfdWludDMyX3QgbW9rX3BvbGljeV9hdHRycyA9IDA7Cj4gPiArCj4gPiArICBz
dGF0dXMgPSBncnViX2VmaV9nZXRfdmFyaWFibGVfd2l0aF9hdHRyaWJ1dGVzICgiTW9rUG9saWN5
IiwKPiA+ICsgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICYo
Z3J1Yl9ndWlkX3QpIEdSVUJfRUZJX1NISU1fTE9DS19HVUlELAo+ID4gKyAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgJm1va19wb2xpY3lfc3osCj4gPiArICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAodm9pZCAqKikmbW9r
X3BvbGljeSwKPiA+ICsgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICZtb2tfcG9saWN5X2F0dHJzKTsKPiA+ICsgIGlmIChzdGF0dXMgIT0gR1JVQl9FRklfU1VD
Q0VTUyB8fAo+ID4gKyAgICAgIG1va19wb2xpY3lfc3ogIT0gMSB8fAo+ID4gKyAgICAgIG1va19w
b2xpY3kgPT0gTlVMTCB8fAo+ID4gKyAgICAgIG1va19wb2xpY3lfYXR0cnMgIT0gR1JVQl9FRklf
VkFSSUFCTEVfQk9PVFNFUlZJQ0VfQUNDRVNTKQo+ID4gKyAgICBnb3RvIG91dDsKPiA+ICsKPiA+
ICsgIG54X3JlcXVpcmVkID0gISEobW9rX3BvbGljeVswXSAmIEdSVUJfTU9LX1BPTElDWV9OWF9S
RVFVSVJFRCk7Cj4gPiArCj4gPiArIG91dDoKPiA+ICsgIGdydWJfZnJlZSAobW9rX3BvbGljeSk7
Cj4gPiArCj4gPiArICByZXR1cm4gbnhfcmVxdWlyZWQ7Cj4gPiArfQo+ID4gZGlmZiAtLWdpdCBh
L2dydWItY29yZS9sb2FkZXIvZWZpL2xpbnV4LmMgYi9ncnViLWNvcmUvbG9hZGVyL2VmaS9saW51
eC5jCj4gPiBpbmRleCBkNjg2MGZkYmEuLjg3NjBmMmRhOSAxMDA2NDQKPiA+IC0tLSBhL2dydWIt
Y29yZS9sb2FkZXIvZWZpL2xpbnV4LmMKPiA+ICsrKyBiL2dydWItY29yZS9sb2FkZXIvZWZpL2xp
bnV4LmMKPiA+IEBAIC00NzMsMjEgKzQ3MywyMyBAQCBncnViX2NtZF9saW51eCAoZ3J1Yl9jb21t
YW5kX3QgY21kIF9fYXR0cmlidXRlX18gKCh1bnVzZWQpKSwKPiA+Cj4gPiAgICBrZXJuZWxfc2l6
ZSA9IGdydWJfZmlsZV9zaXplIChmaWxlKTsKPiA+Cj4gPiAtICBpZiAoZ3J1Yl9hcmNoX2VmaV9s
aW51eF9sb2FkX2ltYWdlX2hlYWRlciAoZmlsZSwgJmxoKSAhPSBHUlVCX0VSUl9OT05FKQo+ID4g
ICNpZiAhZGVmaW5lZChfX2kzODZfXykgJiYgIWRlZmluZWQoX194ODZfNjRfXykKPiA+ICsgIGlm
IChncnViX2FyY2hfZWZpX2xpbnV4X2xvYWRfaW1hZ2VfaGVhZGVyIChmaWxlLCAmbGgpICE9IEdS
VUJfRVJSX05PTkUpCj4gPiAgICAgIGdvdG8gZmFpbDsKPiA+ICAjZWxzZQo+ID4gLSAgICBnb3Rv
IGZhbGxiYWNrOwo+ID4gLQo+ID4gLSAgaWYgKCFpbml0cmRfdXNlX2xvYWRmaWxlMikKPiA+ICsg
IGlmIChncnViX2FyY2hfZWZpX2xpbnV4X2xvYWRfaW1hZ2VfaGVhZGVyIChmaWxlLCAmbGgpICE9
IEdSVUJfRVJSX05PTkUgfHwKPiA+ICsgICAgICAhaW5pdHJkX3VzZV9sb2FkZmlsZTIpCj4gPiAg
ICAgIHsKPiA+ICsgICAgICAvKiBXZSBjYW5ub3QgdXNlIHRoZSBsZWdhY3kgbG9hZGVyIHdoZW4g
TlggaXMgcmVxdWlyZWQgKi8KPiA+ICsgICAgICBpZiAoZ3J1Yl9lZmlfY2hlY2tfbnhfcmVxdWly
ZWQgKCkpCj4gPiArICAgICAgICBnb3RvIGZhaWw7Cj4gPiArCj4gPiAgICAgICAgLyoKPiA+ICAg
ICAgICAgKiBUaGlzIGlzIGEgRUZJIHN0dWIgaW1hZ2UgYnV0IGl0IGlzIHRvbyBvbGQgdG8gaW1w
bGVtZW50IHRoZSBMb2FkRmlsZTIKPiA+ICAgICAgICAgKiBiYXNlZCBpbml0cmQgbG9hZGluZyBz
Y2hlbWUsIGFuZCBMaW51eC94ODYgZG9lcyBub3Qgc3VwcG9ydCB0aGUgRFQKPiA+ICAgICAgICAg
KiBiYXNlZCBtZXRob2QgZWl0aGVyLiBTbyBmYWxsIGJhY2sgdG8gdGhlIHg4Ni1zcGVjaWZpYyBs
b2FkZXIgdGhhdAo+ID4gICAgICAgICAqIGVudGVycyBMaW51eCBpbiBFRkkgbW9kZSBidXQgd2l0
aG91dCBnb2luZyB0aHJvdWdoIGl0cyBFRkkgc3R1Yi4KPiA+ICAgICAgICAgKi8KPiA+IC1mYWxs
YmFjazoKPiA+ICAgICAgICBncnViX2ZpbGVfY2xvc2UgKGZpbGUpOwo+ID4gICAgICAgIHJldHVy
biBncnViX2NtZF9saW51eF94ODZfbGVnYWN5IChjbWQsIGFyZ2MsIGFyZ3YpOwo+ID4gICAgICB9
Cj4gPiBkaWZmIC0tZ2l0IGEvaW5jbHVkZS9ncnViL2VmaS9hcGkuaCBiL2luY2x1ZGUvZ3J1Yi9l
ZmkvYXBpLmgKPiA+IGluZGV4IDlhZTkwODcyOS4uNTc3MWQ5NmYyIDEwMDY0NAo+ID4gLS0tIGEv
aW5jbHVkZS9ncnViL2VmaS9hcGkuaAo+ID4gKysrIGIvaW5jbHVkZS9ncnViL2VmaS9hcGkuaAo+
ID4gQEAgLTE3ODUsNiArMTc4NSw4IEBAIHN0cnVjdCBncnViX2VmaV9ibG9ja19pbwo+ID4gIH07
Cj4gPiAgdHlwZWRlZiBzdHJ1Y3QgZ3J1Yl9lZmlfYmxvY2tfaW8gZ3J1Yl9lZmlfYmxvY2tfaW9f
dDsKPiA+Cj4gPiArI2RlZmluZSBHUlVCX01PS19QT0xJQ1lfTlhfUkVRVUlSRUQgIDB4MQo+ID4g
Kwo+ID4gIHN0cnVjdCBncnViX2VmaV9zaGltX2xvY2tfcHJvdG9jb2wKPiA+ICB7Cj4gPiAgICAv
Kgo+ID4gZGlmZiAtLWdpdCBhL2luY2x1ZGUvZ3J1Yi9lZmkvc2IuaCBiL2luY2x1ZGUvZ3J1Yi9l
Zmkvc2IuaAo+ID4gaW5kZXggYmY4ZDJkYjVmLi5iZTUxN2IxZGMgMTAwNjQ0Cj4gPiAtLS0gYS9p
bmNsdWRlL2dydWIvZWZpL3NiLmgKPiA+ICsrKyBiL2luY2x1ZGUvZ3J1Yi9lZmkvc2IuaAo+ID4g
QEAgLTMzLDYgKzMzLDggQEAgRVhQT1JUX0ZVTkMgKGdydWJfZWZpX2dldF9zZWN1cmVib290KSAo
dm9pZCk7Cj4gPgo+ID4gIGV4dGVybiB2b2lkCj4gPiAgZ3J1Yl9zaGltX2xvY2tfdmVyaWZpZXJf
c2V0dXAgKHZvaWQpOwo+ID4gK2V4dGVybiBib29sCj4gPiArRVhQT1JUX0ZVTkMgKGdydWJfZWZp
X2NoZWNrX254X3JlcXVpcmVkKSAodm9pZCk7Cj4gPiAgI2Vsc2UKPiA+ICBzdGF0aWMgaW5saW5l
IGdydWJfdWludDhfdAo+ID4gIGdydWJfZWZpX2dldF9zZWN1cmVib290ICh2b2lkKQoKX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWls
aW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFu
L2xpc3RpbmZvL2dydWItZGV2ZWwK
