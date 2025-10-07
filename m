Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C47CACAC5B0
	for <grub-devel@archiver.kernel.org>; Tue,  7 Oct 2025 04:53:31 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v5zh7-0006w8-Fq; Tue, 07 Oct 2025 00:53:01 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1v5zh5-0006w0-KH
 for grub-devel@gnu.org; Tue, 07 Oct 2025 00:53:00 -0400
Received: from mail-wr1-x433.google.com ([2a00:1450:4864:20::433])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1v5zh3-0006P6-QO
 for grub-devel@gnu.org; Tue, 07 Oct 2025 00:52:59 -0400
Received: by mail-wr1-x433.google.com with SMTP id
 ffacd0b85a97d-3ee15b5435bso3324773f8f.0
 for <grub-devel@gnu.org>; Mon, 06 Oct 2025 21:52:56 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1759812775; x=1760417575; darn=gnu.org;
 h=in-reply-to:content-disposition:mime-version:references
 :mail-followup-to:message-id:subject:cc:to:from:date:from:to:cc
 :subject:date:message-id:reply-to;
 bh=RFMo+eMmlEiyiTb2KVzOjyVfXB9M0Bc9UCmkbx15p4Q=;
 b=QEYHgzbB9lXamsPG0EnCoK/B0QJv1J31ac26rmaHlQ78hy5u99hWo/oBJTcenUTMaf
 t/iwRx3RnpL5zLDUlrA3SfrOYeqInD6o+u2/YBrVKDJNs6US5oNU1Jky2OQ9P/VWWC6D
 vhvT+l45NO9XxPNNUjXYivhQiIJ+H/lh9msdVkT8zfGDErb6UqTr8H3RfswHAIvTxRDL
 vlr/MAUca6hh2LBx2RnxBzW10PPR0f3p7qAL63wI6n++YNS2KUtx5AmklOqrtk7fjop1
 +1L5N3Vp2tr1h/D91m5nUyWxPYCVf6L22VdnjeuUUg0WPc+3zA59g383WoJH+gpxUQ7M
 Y+Ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1759812775; x=1760417575;
 h=in-reply-to:content-disposition:mime-version:references
 :mail-followup-to:message-id:subject:cc:to:from:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=RFMo+eMmlEiyiTb2KVzOjyVfXB9M0Bc9UCmkbx15p4Q=;
 b=UgS9WU7akt6ymBbUb0LKeVXwTXduYpxTpP5Wp6YikJ82K/ppWwlzKew2n8tL8JZnCJ
 f/d4uUQ9HSmumvYI4oFV8tqaZTcXpYfGbEpIpZaiLjsOvnuHEvLssyvFp+izeanqiAT2
 tXN1ifE/HxJ2i381MX+x58n17zrp8kY28LgtRR3mIN0Sd/6V69SKdjwnR9vNqt37af7c
 tlXc+VwE41HYxowhzihP2H8t6ZFuebyE3r8ZcUs8l3XtnWvSx3E1AU5WgvkknNMb/D/e
 3Xpfvp7X6ZeNuInsx8YFEUelQ+xfEkojn+dHVDcMoohkGYMFy7ySscslNU7Bj4dMsDK4
 ORGw==
X-Gm-Message-State: AOJu0Yy7kPU/Rcythmm9/mHTWm4QEy2NCGmkQv5Leln47edJ9TnyewfH
 bvBD1gmOidXWEKeoMrYWa1ewKum4aRYKUvI07DUTgCBx3BYHP71R9Ew4BzCrteZqHMI=
X-Gm-Gg: ASbGncsGjIiv5jFi8mXzumR1x5s9xFDm5tT7YaLSWmW+AlDwb2Ja9X7UcPfsB4JIwnu
 2Vkz7YrIllG6wCxmhvSsjlJX8lj6q4lluiNZUDjiUMrrezVS4Qx9yXWdplvaTqhbuMKnEJio2d8
 W18v+D6MAj4hH5WwIffKWpFM5MQEQfp+wVDv65yrPwfMyJINxSXbIQuNW7QMTWfnkKNusjq6ylR
 QVHIt4L9bRe2nKdzwAehEacDZYoxn7KM2DJGRU+pvO9Da2tvd8478Rp9fDLSlwemcz/nn4OvYHd
 quak+HLyvyIgLuHbc5rUNejTVbvx8aZQ7k6wZlliq30zicdT2uV4gKlWu0DTJU1WhyZq4fUZZy0
 MKfn0WCI3y5vCaDS+A4hmrYRUzQnQT8G1Jry+2wDux1NDRX8G5SCqsM2lQYdaz4DFp79RENPAIc
 pz0leZF0mzr9uxk2WoP08l1hBNo8QOGazpRjeV1xB9aTton5dUKQ==
X-Google-Smtp-Source: AGHT+IEqzJtgvMkGpnaueD4xdHkTp6JLTs+PHqKshGSz4nkyhsdB+EtQOvGeQm0IhF9oZdWEI4ASAw==
X-Received: by 2002:a05:6000:290b:b0:3f9:6657:cdd with SMTP id
 ffacd0b85a97d-4256719e413mr10056953f8f.38.1759812775384; 
 Mon, 06 Oct 2025 21:52:55 -0700 (PDT)
Received: from localhost
 (2001-b011-300c-b34f-7e57-58ff-fec7-948b.dynamic-ip6.hinet.net.
 [2001:b011:300c:b34f:7e57:58ff:fec7:948b])
 by smtp.gmail.com with UTF8SMTPSA id
 41be03b00d2f7-b6099f58ac2sm13627313a12.35.2025.10.06.21.52.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 06 Oct 2025 21:52:54 -0700 (PDT)
Date: Tue, 7 Oct 2025 12:52:51 +0800
To: Daniel Kiper <dkiper@net-space.pl>
Subject: Re: [PATCH v3 4/9] util/grub-editenv: wire set_variables to optional
 fs_envblk
Message-ID: <tj4tqxfiffpkgnah2l4gvvs5f63bruhmg6n7uc6y72zi77oouh@jtk5ghqqipnl>
Mail-Followup-To: Daniel Kiper <dkiper@net-space.pl>, grub-devel@gnu.org, 
 Neal Gompa <ngompa13@gmail.com>, Marta Lewandowska <mlewando@redhat.com>
References: <20251002064622.154952-1-mchang@suse.com>
 <20251002064622.154952-5-mchang@suse.com>
 <20251002154759.d3tbgk22kjtijuyc@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20251002154759.d3tbgk22kjtijuyc@tomti.i.net-space.pl>
Received-SPF: pass client-ip=2a00:1450:4864:20::433;
 envelope-from=mchang@suse.com; helo=mail-wr1-x433.google.com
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
Cc: Michael Chang <mchang@suse.com>, grub-devel@gnu.org,
 Neal Gompa <ngompa13@gmail.com>, Marta Lewandowska <mlewando@redhat.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gVGh1LCBPY3QgMDIsIDIwMjUgYXQgMDU6NDc6NTlQTSArMDIwMCwgRGFuaWVsIEtpcGVyIHdy
b3RlOgo+IE9uIFRodSwgT2N0IDAyLCAyMDI1IGF0IDAyOjQ2OjE3UE0gKzA4MDAsIE1pY2hhZWwg
Q2hhbmcgdmlhIEdydWItZGV2ZWwgd3JvdGU6Cj4gPiBUaGlzIHBhdGNoIGNoYW5nZXMgc2V0X3Zh
cmlhYmxlcyBzbyB0aGF0IGl0IGNhbiB1c2UgYW4gZXh0ZXJuYWwKPiAKPiBzL3NldF92YXJpYWJs
ZXMvc2V0X3ZhcmlhYmxlcygpLwoKT0suCgo+IAo+IEluIGdlbmVyYWwgcGxlYXNlIG1hcmsgZnVu
Y3Rpb24gbmFtZXMgaW4gdGhlIGNvbW1pdCBtZXNzYWdlcyBhbmQKPiBjb21tZW50cyB3aXRoICIo
KSIuCgpPaywgd2lsbCB0YWtlIGFub3RoZXIgbG9vayB0byBtYWtlIHN1cmUgdGhleSBhcmUgYWxs
IGNvcnJlY3RlZC4KCj4gCj4gPiBlbnZpcm9ubWVudCBibG9jayB3aGVuIG9uZSBpcyBwcmVzZW50
LiBUaGUgdmFyaWFibGUgbmV4dF9lbnRyeSBpcwo+ID4gd3JpdHRlbiBpbnRvIHRoZSBleHRlcm5h
bCBibG9jaywgZW52X2Jsb2NrIGlzIHRyZWF0ZWQgYXMgcmVhZCBvbmx5LCBhbmQKPiA+IGFsbCBv
dGhlciB2YXJpYWJsZXMgYXJlIHdyaXR0ZW4gaW50byB0aGUgbm9ybWFsIGZpbGUgYmFzZWQgZW52
YmxrLgo+ID4KPiA+IEEgY2xlYW51cCBzdGVwIGlzIGFkZGVkIHRvIGhhbmRsZSBjYXNlcyB3aGVy
ZSBHUlVCIGF0IHJ1bnRpbWUgd3JpdGVzCj4gPiB2YXJpYWJsZXMgaW50byB0aGUgZXh0ZXJuYWwg
YmxvY2sgYmVjYXVzZSBmaWxlIGJhc2VkIHVwZGF0ZXMgYXJlIG5vdAo+ID4gc2FmZSBvbiBhIGNv
cHkgb24gd3JpdGUgZmlsZXN5c3RlbSBzdWNoIGFzIEJ0cmZzLiBGb3IgZXhhbXBsZSwgdGhlCj4g
PiBzYXZlZGVmYXVsdCBjb21tYW5kIGNhbiB1cGRhdGUgc2F2ZWRfZW50cnksIGFuZCBvbiBCdHJm
cyBHUlVCIHdpbGwgcGxhY2UKPiA+IHRoYXQgdXBkYXRlIGluIHRoZSBleHRlcm5hbCBibG9jayBp
bnN0ZWFkIG9mIHRoZSBmaWxlIGVudmJsay4gSWYgYW4KPiA+IG9sZGVyIGNvcHkgcmVtYWlucyBp
biB0aGUgZXh0ZXJuYWwgYmxvY2ssIGl0IHdvdWxkIG92ZXJyaWRlIHRoZSBuZXdlcgo+ID4gdmFs
dWUgZnJvbSB0aGUgZmlsZSBlbnZibGsgd2hlbiBHUlVCIGZpcnN0IGxvYWRzIHRoZSBmaWxlIGFu
ZCB0aGVuCj4gPiBhcHBsaWVzIHRoZSBleHRlcm5hbCBibG9jayBvbiB0b3Agb2YgaXQuIFRvIGF2
b2lkIHRoaXMsIHdoZW5ldmVyIGEKPiA+IHZhcmlhYmxlIGlzIHVwZGF0ZWQgaW4gdGhlIGZpbGUg
ZW52YmxrLCBhbnkgc2FtZSBuYW1lZCBrZXkgaW4gdGhlCj4gPiBleHRlcm5hbCBibG9jayBpcyBk
ZWxldGVkLgo+ID4KPiA+IFNpZ25lZC1vZmYtYnk6IE1pY2hhZWwgQ2hhbmcgPG1jaGFuZ0BzdXNl
LmNvbT4KPiA+IFJldmlld2VkLWJ5OiBOZWFsIEdvbXBhIDxuZ29tcGExM0BnbWFpbC5jb20+Cj4g
PiAtLS0KPiA+ICB1dGlsL2dydWItZWRpdGVudi5jIHwgNTUgKysrKysrKysrKysrKysrKysrKysr
KysrKysrKysrKysrKysrKysrKysrKy0tCj4gPiAgMSBmaWxlIGNoYW5nZWQsIDUzIGluc2VydGlv
bnMoKyksIDIgZGVsZXRpb25zKC0pCj4gPgo+ID4gZGlmZiAtLWdpdCBhL3V0aWwvZ3J1Yi1lZGl0
ZW52LmMgYi91dGlsL2dydWItZWRpdGVudi5jCj4gPiBpbmRleCA0NTBiYjAwYTUuLmVmYzZlYzVm
MiAxMDA2NDQKPiA+IC0tLSBhL3V0aWwvZ3J1Yi1lZGl0ZW52LmMKPiA+ICsrKyBiL3V0aWwvZ3J1
Yi1lZGl0ZW52LmMKPiA+IEBAIC0zOTQsMTIgKzM5NCwzMyBAQCBmc19lbnZibGtfd3JpdGUgKGdy
dWJfZW52YmxrX3QgZW52YmxrKQo+ID4gICAgZmNsb3NlIChmcCk7Cj4gPiAgfQo+ID4KPiA+ICtz
dHJ1Y3QgdmFyX2xvb2t1cF9jdHggewo+ID4gKyAgY29uc3QgY2hhciAqdmFybmFtZTsKPiA+ICsg
IGJvb2wgZm91bmQ7Cj4gPiArfTsKPiAKPiB0eXBlZGVmIHN0cnVjdCB2YXJfbG9va3VwX2N0eCB2
YXJfbG9va3VwX2N0eF90OwoKT0ssIHdpbGwgZml4IG5leHQgdmVyc2lvbi4KCj4gCj4gPiArc3Rh
dGljIGludAo+ID4gK3Zhcl9sb29rdXBfaXRlciAoY29uc3QgY2hhciAqdmFybmFtZSwgY29uc3Qg
Y2hhciAqdmFsdWUgX19hdHRyaWJ1dGVfXyAoKHVudXNlZCkpLCB2b2lkICpob29rX2RhdGEpCj4g
PiArewo+ID4gKyAgc3RydWN0IHZhcl9sb29rdXBfY3R4ICpjdHggPSAoc3RydWN0IHZhcl9sb29r
dXBfY3R4ICopIGhvb2tfZGF0YTsKPiAKPiBNaXNzaW5nIGVtcHR5IGxpbmUuLi4KCk9LLCB3aWxs
IGZpeCBuZXh0IHZlcnNpb24uCgo+IAo+ID4gKyAgaWYgKGdydWJfc3RyY21wIChjdHgtPnZhcm5h
bWUsIHZhcm5hbWUpID09IDApCj4gPiArICAgIHsKPiA+ICsgICAgICBjdHgtPmZvdW5kID0gdHJ1
ZTsKPiA+ICsgICAgICByZXR1cm4gMTsKPiA+ICsgICAgfQo+ID4gKyAgcmV0dXJuIDA7Cj4gPiAr
fQo+ID4gKwo+ID4gIHN0YXRpYyB2b2lkCj4gPiAgc2V0X3ZhcmlhYmxlcyAoY29uc3QgY2hhciAq
bmFtZSwgaW50IGFyZ2MsIGNoYXIgKmFyZ3ZbXSkKPiA+ICB7Cj4gPiAgICBncnViX2VudmJsa190
IGVudmJsazsKPiA+ICsgIGdydWJfZW52YmxrX3QgZW52YmxrX2ZzID0gTlVMTDsKPiAKPiBJIGFt
IG5vdCBoYXBweSB3aXRoIHR3byBhbG1vc3QgdGhlIHNhbWUgbmFtZXMuIENvdWxkIHlvdSBjb21l
IHVwIHdpdGgKPiBtb3JlIG1lYW5pbmdmdWwgdmFyaWFibGUgbmFtZXMgaGVyZT8KCk9LLCBJIGRv
bid0IGxpa2UgdGhpcyBuYW1lIEkgY2FtZSB1cCB3aXRoIGVpdGhlci4gSSdsbCBzd2l0Y2ggdG8K
ImVudmJsa19vbl9ibG9jayIgeW91IHByb3Bvc2VkIGxhdGVyIGluIHRoZSBzZXJpZXMgLSBtdWNo
IGJldHRlci4KCj4gCj4gPiAgICBlbnZibGsgPSBvcGVuX2VudmJsa19maWxlIChuYW1lKTsKPiA+
ICsgIGlmIChmc19lbnZibGsgIT0gTlVMTCkKPiA+ICsgICAgZW52YmxrX2ZzID0gZnNfZW52Ymxr
LT5vcHMtPm9wZW4gKGVudmJsayk7Cj4gPiArCj4gPiAgICB3aGlsZSAoYXJnYykKPiA+ICAgICAg
ewo+ID4gICAgICAgIGNoYXIgKnA7Cj4gPiBAQCAtNDEwLDggKzQzMSwzMiBAQCBzZXRfdmFyaWFi
bGVzIChjb25zdCBjaGFyICpuYW1lLCBpbnQgYXJnYywgY2hhciAqYXJndltdKQo+ID4KPiA+ICAg
ICAgICAqKHArKykgPSAwOwo+ID4KPiA+IC0gICAgICBpZiAoISBncnViX2VudmJsa19zZXQgKGVu
dmJsaywgYXJndlswXSwgcCkpCj4gPiAtICAgICAgICBncnViX3V0aWxfZXJyb3IgKCIlcyIsIF8o
ImVudmlyb25tZW50IGJsb2NrIHRvbyBzbWFsbCIpKTsKPiA+ICsgICAgICBpZiAoKHN0cmNtcCAo
YXJndlswXSwgIm5leHRfZW50cnkiKSA9PSAwKSAmJiBlbnZibGtfZnMpCj4gPiArCXsKPiA+ICsJ
ICBpZiAoISBncnViX2VudmJsa19zZXQgKGVudmJsa19mcywgYXJndlswXSwgcCkpCj4gPiArCSAg
ICBncnViX3V0aWxfZXJyb3IgKCIlcyIsIF8oImVudmlyb25tZW50IGJsb2NrIHRvbyBzbWFsbCIp
KTsKPiA+ICsJfQo+ID4gKyAgICAgIGVsc2UgaWYgKHN0cmNtcCAoYXJndlswXSwgImVudl9ibG9j
ayIpID09IDApCj4gPiArCXsKPiA+ICsJICBncnViX3V0aWxfd2FybiAoXygiY2FuJ3Qgc2V0IGVu
dl9ibG9jayBhcyBpdCdzIHJlYWQtb25seSIpKTsKPiA+ICsJfQo+IAo+IFBsZWFzZSBkcm9wIHJl
ZHVuZGFudCBjdXJseSBicmFjZXMuLi4KCk9LLCB3aWxsIGZpeCBuZXh0IHZlcnNpb24uCgpUaGFu
a3MsCk1pY2hhZWwKCj4gCj4gRGFuaWVsCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5v
cmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
