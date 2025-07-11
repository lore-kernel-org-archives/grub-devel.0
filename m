Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 6EA13C8303C
	for <grub-devel@archiver.kernel.org>; Fri, 11 Jul 2025 09:17:12 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1ua9s1-0003It-UO; Fri, 11 Jul 2025 05:16:45 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1ua9ry-00039p-6o
 for grub-devel@gnu.org; Fri, 11 Jul 2025 05:16:38 -0400
Received: from mail-wm1-x32a.google.com ([2a00:1450:4864:20::32a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1ua9rq-0002bW-9u
 for grub-devel@gnu.org; Fri, 11 Jul 2025 05:16:34 -0400
Received: by mail-wm1-x32a.google.com with SMTP id
 5b1f17b1804b1-455b002833bso1295425e9.0
 for <grub-devel@gnu.org>; Fri, 11 Jul 2025 02:16:27 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1752225386; x=1752830186; darn=gnu.org;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :mime-version:references:mail-followup-to:message-id:subject:cc:to
 :from:date:from:to:cc:subject:date:message-id:reply-to;
 bh=0cKQXlG0BNX32YqwHkmBruEd2e267R0HpI6mxM5+UKQ=;
 b=Q0PUgmLgRvOFBQw0p3U3+ZCBw/VxNV0QS+k5qmeVhCWV6cZ4kYD/l0DEPxLQ4QwlUA
 zMZEwO2SosxmofdiDT3e3ZBVu1dPqp6FWmkEwNd8M5uei9iytd0Dvry1WQ19pulBo203
 RTq+TrIXvYVMxAtwes7bN2SdU/segdtoTDgrPSf0U8smHM1TJK0HcqrtQgvmsKa0D/a8
 2Tn+Fhb+h2WYMJRXSx5FQd2U+RsON/ezUehzzIikm8bkpYR875E9DEho3JHIVYVet3tq
 xE2gmB7X0JV0G3ZUxDmHsIfW9ASHij9pTnksuzwBb4nx3ntGqwJvXpdjTga4qLdSpgEu
 DqeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1752225386; x=1752830186;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :mime-version:references:mail-followup-to:message-id:subject:cc:to
 :from:date:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=0cKQXlG0BNX32YqwHkmBruEd2e267R0HpI6mxM5+UKQ=;
 b=Q43sZ3PPW8hFSpt2fKiov2gpL72wVAvTkX7JZCh+dLp8YhzOg05TkznBBaScQYZgiI
 +m+c/5NDoZV6BzpW2pPgnBhkyvBvgA2hZxz8rAjSDd5kY4J4BgJac7XRx7rXFqkacip5
 yK0aKJjpgY0k3uu4Nyz4djumO1OdwCsON9gTbIEQJ5eqZP4oRhkaGugeIvv/CL4dUkC+
 NLWVoJmQ3vkhP/5HKJTeXyqCSbFJyYjqZkicZgSF0OtxoMaB4WpnA2cYV7JfQY1Xjcpq
 jQ2UGCGM1rMPmsa7Q4dx9vqAjK9lGAeiAOQQ2Epd+f4iHIFM+eqBzW32QJGjBkLAU+ND
 aS9Q==
X-Gm-Message-State: AOJu0YzLENg8GliMG9iknnW6iSolCx+vvDD30E9SxzFWpLmSYIjutfqg
 oLAeXuKBiY7/hlD5OaMRd4Glj765X2Xv7vdCheCK1Wd7+upRA1rOicpTdWZmp1EZl1w=
X-Gm-Gg: ASbGnct30mHain1bEA9bwpgutzb8e7ZPhSfLMJ1zMi/+0hGU5KtijoIOxVk+rASxDwq
 tItqfvbFctBRAXTAKpkrBxJ/qr5cKAnKR1xLCeJaMcFERbeHsFaQ92+uVS2MVWv+W4O5NzZvxW2
 tCkyF315jxEnxqMiPcqr/4nETwLWbwBAxtUf3TuKAt9wVJCpf2lRkACkMx7WuyVekaIZdPGHBsE
 Jm3tKYki4hFJg06SxG9GSs5uiBGR5lo3uQF5CYwoSA0RdHdgExpL2AfeCVFF7OjxtQHKYEx+YWu
 n9QqOdoTc9Mh1+gWfgWKp/s3S2ZsGQ+nU4WZgsGFGPSEdocsyUZYqC66p75qicY0jJ8TCWk2OVY
 rC+E4ihQfs7n4lGhed3zOIKf2H8qtHC+n7CcTZsoQnsaV/6a/CfN+2oNosXUyXsAlMcE4gPDQeD
 MDY3cJ6FD8GUhATbNOdOl2O52D
X-Google-Smtp-Source: AGHT+IFz3K2UTacbNxsdVp5NQhvXnBwK08QdML/uqa9Y1pSHYgK7UYLUokvvovaoc5HRUdTXDL7D3g==
X-Received: by 2002:adf:9d8d:0:b0:3a5:1241:c1a3 with SMTP id
 ffacd0b85a97d-3b5f18a7eb2mr1969818f8f.50.1752225386024; 
 Fri, 11 Jul 2025 02:16:26 -0700 (PDT)
Received: from localhost
 (2001-b011-300c-9c0d-7e57-58ff-fec7-948b.dynamic-ip6.hinet.net.
 [2001:b011:300c:9c0d:7e57:58ff:fec7:948b])
 by smtp.gmail.com with UTF8SMTPSA id
 d2e1a72fcca58-74eb9f46a57sm4387737b3a.112.2025.07.11.02.16.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Jul 2025 02:16:25 -0700 (PDT)
Date: Fri, 11 Jul 2025 17:16:22 +0800
To: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
Subject: Re: [PATCH] tcp: Fix TCP port number reused on reboot
Message-ID: <i24udvykqaj2626atac5pl34q2zrlpiqn56jo2hvws55jolfob@uth54uhxolx5>
Mail-Followup-To: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>, 
 The development of GNU GRUB <grub-devel@gnu.org>,
 Enno Gotthold <egotthold@suse.com>, msuchanek@suse.de, 
 Avnish Chouhan <avnish@linux.ibm.com>
References: <20250711040701.283606-1-mchang@suse.com>
 <1516F585-6CF8-4AE7-9239-E18032E6090A@linux.ibm.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <1516F585-6CF8-4AE7-9239-E18032E6090A@linux.ibm.com>
Received-SPF: pass client-ip=2a00:1450:4864:20::32a;
 envelope-from=mchang@suse.com; helo=mail-wm1-x32a.google.com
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
Cc: Michael Chang <mchang@suse.com>,
 The development of GNU GRUB <grub-devel@gnu.org>,
 Enno Gotthold <egotthold@suse.com>, msuchanek@suse.de,
 Avnish Chouhan <avnish@linux.ibm.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

SGkgU3ViaGFrYXIsCgpUaGFua3MgZm9yIHRoZSByZXZpZXcuCgpPbiBGcmksIEp1bCAxMSwgMjAy
NSBhdCAxMToxNzowMEFNICswNTMwLCBTdWRoYWthciBLdXBwdXNhbXkgd3JvdGU6Cj4gCj4gCj4g
PiBPbiAxMSBKdWwgMjAyNSwgYXQgOTozN+KAr0FNLCBNaWNoYWVsIENoYW5nIHZpYSBHcnViLWRl
dmVsIDxncnViLWRldmVsQGdudS5vcmc+IHdyb3RlOgo+ID4gCj4gPiBHUlVCJ3MgVENQIHN0YWNr
IGFzc2lnbnMgc291cmNlIHBvcnRzIGZvciBvdXRnb2luZyBjb25uZWN0aW9ucyBzdGFydGluZwo+
ID4gYXQgMjE1NTAgYW5kIGluY3JlbWVudHMgc2VxdWVudGlhbGx5IGJ5IDEgKGUuZy4sIDIxNTUw
LCAyMTU1MSwgLi4uKS4KPiA+IFdoaWxlIHRoaXMgZ2VuZXJhbGx5IHdvcmtzLCBpdCBjYW4gbGVh
ZCB0byBmYWlsdXJlcyBpZiB0aGUgc3lzdGVtCj4gPiByZWJvb3RzIHJhcGlkbHkgYW5kIHJldXNl
cyB0aGUgc2FtZSBzb3VyY2UgcG9ydCB0b28gc29vbi4KPiA+IAo+ID4gVGhpcyBpc3N1ZSB3YXMg
b2JzZXJ2ZWQgb24gcG93ZXJwYy1pZWVlMTI3NSBwbGF0Zm9ybXMgdXNpbmcgQ0FTIChDbGllbnQK
PiA+IEFyY2hpdGVjdHVyZSBTdXBwb3J0KSByZWJvb3QuIEluIHN1Y2ggY2FzZXMsIGxvYWRpbmcg
dGhlIGluaXRyZCBvdmVyCj4gPiBIVFRQIG1heSBmYWlsIHdpdGggY29ubmVjdGlvbiB0aW1lb3V0
cy4gUGFja2V0IGNhcHR1cmVzIHNob3cgdGhlIGZhaWxlZAo+ID4gY29ubmVjdGlvbnMgYXJlIGZs
YWdnZWQgYXMgIlRDUCBQb3J0IE51bWJlciBSZXVzZWQiIGJ5IFdpcmVzaGFyay4KPiA+IAo+ID4g
VGhlIHJvb3QgY2F1c2UgaXMgdGhhdCBHUlVCIHJldXNlcyB0aGUgc2FtZSBwb3J0IHNob3J0bHkg
YWZ0ZXIgcmVib290LAo+ID4gd2hpbGUgdGhlIHNlcnZlciBtYXkgc3RpbGwgYmUgdHJhY2tpbmcg
dGhlIHByZXZpb3VzIGNvbm5lY3Rpb24gaW4KPiA+IFRJTUVfV0FJVC4gVGhpcyBjYW4gcmVzdWx0
IGluIHRoZSBzZXJ2ZXIgcmVqZWN0aW5nIHRoZSBjb25uZWN0aW9uCj4gPiBhdHRlbXB0IG9yIHJl
c3BvbmRpbmcgd2l0aCBhIHN0YWxlIEFDSyBvciBSU1QsIGxlYWRpbmcgdG8gaGFuZHNoYWtlCj4g
PiBmYWlsdXJlLgo+ID4gCj4gPiBUaGlzIHBhdGNoIGZpeGVzIHRoZSBpc3N1ZSBieSBpbnRyb2R1
Y2luZyBhIHRpbWUgYmFzZWQgc291cmNlIHBvcnQKPiA+IHNlbGVjdGlvbiBzdHJhdGVneS4gSW5z
dGVhZCBvZiBhbHdheXMgc3RhcnRpbmcgZnJvbSBwb3J0IDIxNTUwLCBHUlVCIG5vdwo+ID4gY29t
cHV0ZXMgYW4gaW5pdGlhbCBiYXNlIHBvcnQgYmFzZWQgb24gdGhlIGN1cnJlbnQgUlRDIHRpbWUs
IGRpdmlkZWQKPiA+IGludG8gNSBtaW51dGUgd2luZG93cy4gVGhlIHB1cnBvc2Ugb2YgdGhpcyB0
aW1lIGJhc2VkIHN0cmF0ZWd5IGlzIHRvCj4gPiBlbnN1cmUgdGhhdCBHUlVCIGF2b2lkcyByZXVz
aW5nIHRoZSBzYW1lIHNvdXJjZSBwb3J0IHdpdGhpbiBhIDUgbWludXRlCj4gPiB3aW5kb3csIHRo
ZXJlYnkgcHJldmVudGluZyBjb2xsaXNpb25zIHdpdGggc3RhbGUgc2VydmVyIHNpZGUgY29ubmVj
dGlvbgo+ID4gdHJhY2tpbmcgdGhhdCBjb3VsZCBpbnRlcmZlcmUgd2l0aCBhIG5ldyBUQ1AgaGFu
ZHNoYWtlLgo+ID4gCj4gPiBBIHN0ZXAgc2l6ZSBvZiA4IGVuc3VyZXMgdGhhdCB0aGUgc2FtZSBw
b3J0IHdpbGwgbm90IGJlIHJldXNlZCBhY3Jvc3MKPiA+IHJlYm9vdHMgdW5sZXNzIEdSVUIgb3Bl
bnMgbW9yZSB0aGFuIDggVENQIGNvbm5lY3Rpb25zIHBlciBzZWNvbmQgb24KPiA+IGF2ZXJhZ2Us
IHNvbWV0aGluZyB0aGF0IGlzIGhpZ2hseSB1bmxpa2VseS4gSW4gdHlwaWNhbCB1c2FnZSwgYSBH
UlVCCj4gPiBib290IGN5Y2xlIGxhc3RzIGFib3V0IDE1IHNlY29uZHMgYW5kIG1heSBvcGVuIGZl
d2VyIHRoYW4gMTAwCj4gPiBjb25uZWN0aW9ucyB0b3RhbCwgd2VsbCBiZWxvdyB0aGUgcmV1c2Ug
dGhyZXNob2xkLiBUaGlzIG1ha2VzIHRoZQo+ID4gYXBwcm9hY2ggcm9idXN0IGFnYWluc3Qgc2hv
cnQgcmVib290IGludGVydmFscyB3aGlsZSBrZWVwaW5nIHRoZSBsb2dpYwo+ID4gc2ltcGxlIGFu
ZCBkZXRlcm1pbmlzdGljLgo+ID4gCj4gPiBTaWduZWQtb2ZmLWJ5OiBNaWNoYWVsIENoYW5nIDxt
Y2hhbmdAc3VzZS5jb20+Cj4gPiAtLS0KPiA+IGdydWItY29yZS9uZXQvdGNwLmMgfCAzOSArKysr
KysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKy0KPiA+IDEgZmlsZSBjaGFuZ2VkLCAz
OCBpbnNlcnRpb25zKCspLCAxIGRlbGV0aW9uKC0pCj4gPiAKPiA+IGRpZmYgLS1naXQgYS9ncnVi
LWNvcmUvbmV0L3RjcC5jIGIvZ3J1Yi1jb3JlL25ldC90Y3AuYwo+ID4gaW5kZXggOTNkZWUwY2Fh
Li5kMDU4OWM0NTggMTAwNjQ0Cj4gPiAtLS0gYS9ncnViLWNvcmUvbmV0L3RjcC5jCj4gPiArKysg
Yi9ncnViLWNvcmUvbmV0L3RjcC5jCj4gPiBAQCAtMjIsNiArMjIsNyBAQAo+ID4gI2luY2x1ZGUg
PGdydWIvbmV0L25ldGJ1ZmYuaD4KPiA+ICNpbmNsdWRlIDxncnViL3RpbWUuaD4KPiA+ICNpbmNs
dWRlIDxncnViL3ByaW9yaXR5X3F1ZXVlLmg+Cj4gPiArI2luY2x1ZGUgPGdydWIvZGF0ZXRpbWUu
aD4KPiA+IAo+ID4gI2RlZmluZSBUQ1BfU1lOX1JFVFJBTlNNSVNTSU9OX1RJTUVPVVQgR1JVQl9O
RVRfSU5URVJWQUwKPiA+ICNkZWZpbmUgVENQX1NZTl9SRVRSQU5TTUlTU0lPTl9DT1VOVCBHUlVC
X05FVF9UUklFUwo+ID4gQEAgLTU1Miw2ICs1NTMsMzYgQEAgZ3J1Yl9uZXRfdGNwX2FjY2VwdCAo
Z3J1Yl9uZXRfdGNwX3NvY2tldF90IHNvY2ssCj4gPiAgIHJldHVybiBHUlVCX0VSUl9OT05FOwo+
ID4gfQo+ID4gCj4gPiArLyoKPiA+ICsgKiBEZXJpdmUgYSB0aW1lLWJhc2VkIHNvdXJjZSBwb3J0
IHRvIGF2b2lkIHJldXNpbmcgdGhlIHNhbWUgcG9ydCBhY3Jvc3MKPiA+ICsgKiByZWJvb3RzLiBU
aGlzIGhlbHBzIHByZXZlbnQgZmFpbHVyZXMgY2F1c2VkIGJ5IHNlcnZlciBzaWRlIFRDUCBzdGF0
ZSAoZS5nLgo+ID4gKyAqIFRJTUVfV0FJVCkgZnJvbSBpbnRlcmZlcmluZyB3aXRoIG5ldyBjb25u
ZWN0aW9ucyB1c2luZyB0aGUgc2FtZSBzb2NrZXQuCj4gPiArICoKPiA+ICsgKiBUaGUgYmFzZSBw
b3J0IHN0YXJ0cyBhdCAyMTU1MCBhbmQgaW5jcmVtZW50cyBldmVyeSBzZWNvbmQgYnkgOCBhY3Jv
c3MgYSA1Cj4gPiArICogbWludXRlIHdpbmRvdyAoMzAwIHNlY29uZHMpLCBnaXZpbmcgMjQwMCBw
b3NzaWJsZSBkaXN0aW5jdCBiYXNlIHBvcnRzIHBlcgo+ID4gKyAqIHdpbmRvdy4gSW4gdHlwaWNh
bCBHUlVCIHVzYWdlLCB0aGUgbnVtYmVyIG9mIGNvbm5lY3Rpb25zIHBlciBib290IGlzIHNtYWxs
LAo+ID4gKyAqIHNvIHJldXNlIGlzIGVmZmVjdGl2ZWx5IGF2b2lkZWQuCj4gPiArICovCj4gPiAr
c3RhdGljIGdydWJfdWludDE2X3QKPiA+ICtnZXRfaW5pdGlhbF9iYXNlX3BvcnQgKHZvaWQpCj4g
PiArewo+ID4gKyAgZ3J1Yl9lcnJfdCBlcnI7Cj4gPiArICBzdHJ1Y3QgZ3J1Yl9kYXRldGltZSBk
YXRlOwo+ID4gKyAgZ3J1Yl9pbnQ2NF90IHQgPSAwOwo+ID4gKyAgZ3J1Yl91aW50NjRfdCByID0g
MDsKPiA+ICsKPiA+ICsgIGVyciA9IGdydWJfZ2V0X2RhdGV0aW1lICgmZGF0ZSk7Cj4gPiArICBp
ZiAoZXJyIHx8ICFncnViX2RhdGV0aW1lMnVuaXh0aW1lICgmZGF0ZSwgJnQpKQo+IAo+IEkgd291
bGQgc3VnZ2VzdCB0byB1c2UgZW51bSB0byBjaGVjayBlcnIKPiAKPiBlcnIgIT0gR1JVQl9FUlJf
Tk9ORQoKT0suIEknbGwgY2hhbmdlIHRvIHlvdXIgc3VnZ2VzdGlvbi4KCj4gCj4gPiArICAgIHsK
PiA+ICsgICAgICBncnViX2Vycm5vID0gR1JVQl9FUlJfTk9ORTsKPiA+ICsgICAgICByZXR1cm4g
MjE1NTA7Cj4gPiArICAgIH0KPiA+ICsKPiA+ICsgIGdydWJfZGl2bW9kNjQgKHQsIDMwMCwgJnIp
Owo+ID4gKwo+ID4gKyAgcmV0dXJuIDIxNTUwICsgKHIgPDwgMyk7Cj4gPiArfQo+ID4gKwo+ID4g
Z3J1Yl9uZXRfdGNwX3NvY2tldF90Cj4gPiBncnViX25ldF90Y3Bfb3BlbiAoY2hhciAqc2VydmVy
LAo+ID4gCQkgICBncnViX3VpbnQxNl90IG91dF9wb3J0LAo+ID4gQEAgLTU2OSwxMyArNjAwLDE5
IEBAIGdydWJfbmV0X3RjcF9vcGVuIChjaGFyICpzZXJ2ZXIsCj4gPiAgIHN0cnVjdCBncnViX25l
dF9uZXR3b3JrX2xldmVsX2ludGVyZmFjZSAqaW5mOwo+ID4gICBncnViX25ldF9uZXR3b3JrX2xl
dmVsX2FkZHJlc3NfdCBnYXRld2F5Owo+ID4gICBncnViX25ldF90Y3Bfc29ja2V0X3Qgc29ja2V0
Owo+ID4gLSAgc3RhdGljIGdydWJfdWludDE2X3QgaW5fcG9ydCA9IDIxNTUwOwo+ID4gKyAgc3Rh
dGljIGdydWJfdWludDE2X3QgaW5fcG9ydDsKPiA+ICAgc3RydWN0IGdydWJfbmV0X2J1ZmYgKm5i
Owo+ID4gICBzdHJ1Y3QgdGNwaGRyICp0Y3BoOwo+ID4gICBpbnQgaTsKPiA+ICAgZ3J1Yl91aW50
OF90ICpuYmQ7Cj4gPiAgIGdydWJfbmV0X2xpbmtfbGV2ZWxfYWRkcmVzc190IGxsX3RhcmdldF9h
ZGRyOwo+ID4gCj4gPiArICBpZiAoIWluX3BvcnQpCj4gPiArICAgIHsKPiA+ICsgICAgICBpbl9w
b3J0ID0gZ2V0X2luaXRpYWxfYmFzZV9wb3J0ICgpOwo+ID4gKyAgICAgIGdydWJfZHByaW50ZiAo
Im5ldCIsICJiYXNlIHBvcnQ6ICVkXG4iLCBpbl9wb3J0KTsKPiA+ICsgICAgfQo+ID4gKwo+ID4g
ICBlcnIgPSBncnViX25ldF9yZXNvbHZlX2FkZHJlc3MgKHNlcnZlciwgJmFkZHIpOwo+ID4gICBp
ZiAoZXJyKQo+ID4gICAgIHJldHVybiBOVUxMOwo+ID4gLS0gCj4gPiAyLjUwLjAKPiA+IAo+ID4g
Cj4gCj4gUmV2aWV3ZWQtYnk6IFN1ZGhha2FyIEt1cHB1c2FteSA8c3VkaGFrYXJAbGludXguaWJt
LmNvbT4KCkknbGwgdXBkYXRlIG5leHQgdmVyc2lvbiBhbmQgYWRkIHlvdXIgUmV2aWV3ZWQtYnku
CgpUaGFua3MsCk1pY2hhZWwKCj4gCj4gPiBfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fXwo+ID4gR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKPiA+IEdydWItZGV2
ZWxAZ251Lm9yZwo+ID4gaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1
Yi1kZXZlbAo+IAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlz
dHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
