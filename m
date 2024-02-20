Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 77B0AC54764
	for <grub-devel@archiver.kernel.org>; Tue, 20 Feb 2024 16:37:11 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rcT70-0004ae-1o; Tue, 20 Feb 2024 11:36:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nfrayer@redhat.com>)
 id 1rcT6y-0004aM-DU
 for grub-devel@gnu.org; Tue, 20 Feb 2024 11:36:52 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nfrayer@redhat.com>)
 id 1rcT6w-00028X-J0
 for grub-devel@gnu.org; Tue, 20 Feb 2024 11:36:52 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1708447009;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=GMmiRTTm0EG4xfIf/FLseXlnzlHWT3iOgE4lhDPrn7U=;
 b=OMHZ6CheKhLB+Nks8lTzt4CtKf+pSg4XduK9CViKJBNUuJ/mzgxatXADIggJN0pO3e1u5I
 SLbr/+u7/bvqhhFCDNGckmsIPxXZhk2whGySMnToKeXEcV4LWaaTpI98qSbUPmG9gtC24j
 L+bK9S6AmmAAcZhPp+gNKkt2w/5OHvE=
Received: from mail-lj1-f198.google.com (mail-lj1-f198.google.com
 [209.85.208.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-458-zbNnLVNbPOaHDmFMDTaFiw-1; Tue, 20 Feb 2024 11:36:47 -0500
X-MC-Unique: zbNnLVNbPOaHDmFMDTaFiw-1
Received: by mail-lj1-f198.google.com with SMTP id
 38308e7fff4ca-2d23b0ca7f7so20197751fa.3
 for <grub-devel@gnu.org>; Tue, 20 Feb 2024 08:36:47 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1708447006; x=1709051806;
 h=content-transfer-encoding:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=GMmiRTTm0EG4xfIf/FLseXlnzlHWT3iOgE4lhDPrn7U=;
 b=duFNhx/M6JmHlTHFQfe/c017eRuQNdJKcQTRriVivuQMNxlfPwepkboB2h7ZCIipuS
 O8eweCBSYesXF/mrjcHINApsVyFe2vzl+YEESXf0UW/lWF/3pu1bXzrVoigSbcuZBDca
 VavwD4dMEYvsnHRteoNsvwSUTl0Ctaxh4qFQzfmGgGaeLP9oi3Mvu6gWbz+74HjHunGy
 CNNkN3S5yAF6j9K7OinjhQkJbp1rSkBVXOFx5psadK6ZX7cy3tg5N090R3LXRfT0jG0x
 eg282BceL31DuOpayfixlldn17E2up+RKwqC6oEqz4YGmLDJqNqrhFI6VWccH0FLCOEC
 4qXQ==
X-Gm-Message-State: AOJu0YxVXzn53Rq+cnJwkRFMUVOFPM505E7yKfS/y+S1v8v3e7icGHUD
 GZqUBp/LG9n3o3BbfCl+WwQ9p6JhoA4FHtLJUTuMHPKYo7KBVb7iy8Ucc5EW8J62Z80B7JylF5k
 ketPiIQeAC3lUZ5w2oP/JEfQ+Ltuya3DL+RfnvhaN3UlEfaofoeRkEdYXyGJ4erxkXTSRRJ2qGU
 4FBv+hjLEENTsy+OyjJs5ZJboLsVR8L7Feuw==
X-Received: by 2002:a05:651c:211a:b0:2d2:4c8f:3d6 with SMTP id
 a26-20020a05651c211a00b002d24c8f03d6mr1624514ljq.40.1708447006216; 
 Tue, 20 Feb 2024 08:36:46 -0800 (PST)
X-Google-Smtp-Source: AGHT+IES1s8SUrdSpI+UXSM/0hpMR4fxt2rBoSBdczvYEvNnBHU2piozvjKKUJgPsMNCedDDcUnim3RU8222kkxes+I=
X-Received: by 2002:a05:651c:211a:b0:2d2:4c8f:3d6 with SMTP id
 a26-20020a05651c211a00b002d24c8f03d6mr1624505ljq.40.1708447005896; Tue, 20
 Feb 2024 08:36:45 -0800 (PST)
MIME-Version: 1.0
References: <mailman.55.1708189229.31297.grub-devel@gnu.org>
In-Reply-To: <mailman.55.1708189229.31297.grub-devel@gnu.org>
From: Nicolas Frayer <nfrayer@redhat.com>
Date: Tue, 20 Feb 2024 17:36:35 +0100
Message-ID: <CAFfXDkSfYmnCFRa+SS91WuF0PawFjTp-WggvLnvx6r3doF=w-g@mail.gmail.com>
Subject: Re: Grub-devel Digest, Vol 240, Issue 26
To: grub-devel@gnu.org
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Received-SPF: pass client-ip=170.10.133.124; envelope-from=nfrayer@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -21
X-Spam_score: -2.2
X-Spam_bar: --
X-Spam_report: (-2.2 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.05,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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

T24gU2F0LCBGZWIgMTcsIDIwMjQgYXQgNjowMeKAr1BNIDxncnViLWRldmVsLXJlcXVlc3RAZ251
Lm9yZz4gd3JvdGU6Cj4KPiBTZW5kIEdydWItZGV2ZWwgbWFpbGluZyBsaXN0IHN1Ym1pc3Npb25z
IHRvCj4gICAgICAgICBncnViLWRldmVsQGdudS5vcmcKPgo+IFRvIHN1YnNjcmliZSBvciB1bnN1
YnNjcmliZSB2aWEgdGhlIFdvcmxkIFdpZGUgV2ViLCB2aXNpdAo+ICAgICAgICAgaHR0cHM6Ly9s
aXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo+IG9yLCB2aWEgZW1haWws
IHNlbmQgYSBtZXNzYWdlIHdpdGggc3ViamVjdCBvciBib2R5ICdoZWxwJyB0bwo+ICAgICAgICAg
Z3J1Yi1kZXZlbC1yZXF1ZXN0QGdudS5vcmcKPgo+IFlvdSBjYW4gcmVhY2ggdGhlIHBlcnNvbiBt
YW5hZ2luZyB0aGUgbGlzdCBhdAo+ICAgICAgICAgZ3J1Yi1kZXZlbC1vd25lckBnbnUub3JnCj4K
PiBXaGVuIHJlcGx5aW5nLCBwbGVhc2UgZWRpdCB5b3VyIFN1YmplY3QgbGluZSBzbyBpdCBpcyBt
b3JlIHNwZWNpZmljCj4gdGhhbiAiUmU6IENvbnRlbnRzIG9mIEdydWItZGV2ZWwgZGlnZXN0Li4u
Igo+Cj4KPiBUb2RheSdzIFRvcGljczoKPgo+ICAgIDEuIFJlOiBbUEFUQ0hdIGZzL3hmczogSGFu
ZGxlIG5vbi1jb250aW51b3VzIGRhdGEgYmxvY2tzIGluCj4gICAgICAgZGlyZWN0b3J5IGV4dGVu
dHMgKEpvbiBEZVZyZWUpCj4KPgo+IC0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0t
LS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0KPgo+IE1lc3NhZ2U6IDEKPiBEYXRl
OiBGcmksIDE2IEZlYiAyMDI0IDE2OjM5OjQyIC0wNTAwCj4gRnJvbTogSm9uIERlVnJlZSA8bnV4
aUB2YXVsdDI0Lm9yZz4KPiBUbzogVmxhZGltaXIgJ3BoY29kZXInIFNlcmJpbmVua28gPHBoY29k
ZXJAZ21haWwuY29tPgo+IENjOiBUaGUgZGV2ZWxvcG1lbnQgb2YgR05VIEdSVUIgPGdydWItZGV2
ZWxAZ251Lm9yZz4KPiBTdWJqZWN0OiBSZTogW1BBVENIXSBmcy94ZnM6IEhhbmRsZSBub24tY29u
dGludW91cyBkYXRhIGJsb2NrcyBpbgo+ICAgICAgICAgZGlyZWN0b3J5IGV4dGVudHMKPiBNZXNz
YWdlLUlEOiA8WmNfV0hwc1duQmFFWkVSdEBmZXlubWFuLnZhdWx0MjQub3JnPgo+IENvbnRlbnQt
VHlwZTogdGV4dC9wbGFpbjsgY2hhcnNldD11dGYtOAo+Cj4gT24gVGh1LCBGZWIgMTUsIDIwMjQg
YXQgMjA6MzM6MTMgKzAzMDAsIFZsYWRpbWlyICdwaGNvZGVyJyBTZXJiaW5lbmtvIHdyb3RlOgo+
ID4gSXMgdGhlIHBvaW50ZXIgZ3VhcmFudGVlZCB0byBiZSBhbGlnbmVkPyBJZiBub3QgeW91IGhh
dmUgdG8gdXNlIHVuYWxpZ25lZAo+ID4gYWNjZXNzLgo+Cj4gSSBkb24ndCBrbm93IHdoYXQgYWxp
Z25tZW50IGd1YXJhbnRlZXMgZ3J1Yl9tYWxsb2MoKSBtYWtlcy4gQXMgbG9uZyBhcwo+IHRoZXkg
YXJlIGNsb3NlIHRvIHdoYXQgdGhlIHJlZ3VsYXIgQyBtYWxsb2MoKSBndWFyYW50ZWVzIHRoZW4g
aXQgc2hvdWxkCj4gYmUgZmluZS4KPgo+ID4gQW55IHJlYXNvbiBub3QgdG8gY2hlY2sgaXQgYWdh
aW5zdCBjb3JyZWN0IG1hZ2ljIGFuZCBub3QganVzdAo+ID4gemVyby1vdXQ/Cj4KPiBJIGZvdW5k
IGF0IGxlYXN0IDQgZGlmZmVyZW50IG1hZ2ljIG51bWJlcnMgaW4gdGhlIFhGUyBkb2N1bWVudGF0
aW9uIGFuZAo+IEkgd2Fzbid0IHN1cmUgaWYgdGhlcmUgd2VyZSBhbnkgbW9yZS4KPgpJIHRoaW5r
IHRoZXJlIGFyZSBtb3JlIHRoYW4gNCBtYWdpYyBudW1iZXJzIGFsc28gYXMgSSBoYWQgdG8gcHV0
IG15IGNvZGUgaW4gdGhlCmRpcmVudHJ5IGxvb3AgZm9yIGl0IHRvIGZpeCB0aGUgaXNzdWUuIEkg
dGhpbmsgaXQncyBiZWNhdXNlIG9mIHRoZQpmYWN0IHRoYXQgaWYgdGhlIGRpcmVjdG9yeQpsaXN0
IGZpdHMgaW4gYW4gaW5vZGUgaXQgd29uJ3QgY3JlYXRlIGV4dGVudCBoZW5jZSBubyBleHRlbnQg
bWFnaWMgbnVtYmVycy4KSGVyZSBpcyBhbiBleGNlcnB0IGZyb20gbXkgcGF0Y2ggZm9yIHJlZmVy
ZW5jZToKCkBAIC05NTEsNiArOTYwLDE3IEBAIGdydWJfeGZzX2l0ZXJhdGVfZGlyIChncnViX2Zz
aGVscF9ub2RlX3QgZGlyLAogICAgICAgICAgICAgICAgICAgIGNvbnRpbnVlOwogICAgICAgICAg
ICAgICAgICB9CgorICAgICAgICAgICAgICAgLyogSWYgdGhlIGRpcmJsb2NrIG1hZ2ljIG51bWJl
ciBkb2Vzbid0IG1hdGNoIGEgdmFsaWQKbnVtYmVyIHRoZW4gYnJlYWsgKi8KKyAgICAgICAgICAg
ICAgIGRpcmJsb2NrX21hZ2ljID0KZ3J1Yl9iZV90b19jcHUzMihncnViX2dldF91bmFsaWduZWQz
MihkaXJibG9jaykpOworCisgICAgICAgICAgICAgICBpZiAoKGRpcmJsb2NrX21hZ2ljICE9IFhG
U19ESVIyX0JMT0NLX01BR0lDKSAmJgorICAgICAgICAgICAgICAgKGRpcmJsb2NrX21hZ2ljICE9
IFhGU19ESVIyX0RBVEFfTUFHSUMpICAgICYmCisgICAgICAgICAgICAgICAoZGlyYmxvY2tfbWFn
aWMgIT0gWEZTX0RJUjNfQkxPQ0tfTUFHSUMpICAgJiYKKyAgICAgICAgICAgICAgIChkaXJibG9j
a19tYWdpYyAhPSBYRlNfRElSM19EQVRBX01BR0lDKSkKKyAgICAgICAgICAgICAgICAgeworICAg
ICAgICAgICAgICAgICAgIGJyZWFrOworICAgICAgICAgICAgICAgICB9CisKCj4gLS0KPiBKb24K
PiBEb2dlIFdyYW5nbGVyCj4gWCg3KTogQSBwcm9ncmFtIGZvciBtYW5hZ2luZyB0ZXJtaW5hbCB3
aW5kb3dzLiBTZWUgYWxzbyBzY3JlZW4oMSkgYW5kIHRtdXgoMSkuCj4KPgo+Cj4gLS0tLS0tLS0t
LS0tLS0tLS0tLS0tLS0tLS0tLS0tCj4KPiBTdWJqZWN0OiBEaWdlc3QgRm9vdGVyCj4KPiBfX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwo+IEdydWItZGV2ZWwg
bWFpbGluZyBsaXN0Cj4gR3J1Yi1kZXZlbEBnbnUub3JnCj4gaHR0cHM6Ly9saXN0cy5nbnUub3Jn
L21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo+Cj4KPiAtLS0tLS0tLS0tLS0tLS0tLS0tLS0t
LS0tLS0tLS0KPgo+IEVuZCBvZiBHcnViLWRldmVsIERpZ2VzdCwgVm9sIDI0MCwgSXNzdWUgMjYK
PiAqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqCgoKX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5n
IGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xp
c3RpbmZvL2dydWItZGV2ZWwK
