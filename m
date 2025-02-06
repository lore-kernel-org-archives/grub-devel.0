Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id BE717C02196
	for <grub-devel@archiver.kernel.org>; Thu,  6 Feb 2025 07:30:42 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tfwLB-0004CG-T0; Thu, 06 Feb 2025 02:30:25 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1tfwL0-00045y-AB
 for grub-devel@gnu.org; Thu, 06 Feb 2025 02:30:23 -0500
Received: from mail-wr1-x436.google.com ([2a00:1450:4864:20::436])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1tfwKy-0000tf-0j
 for grub-devel@gnu.org; Thu, 06 Feb 2025 02:30:14 -0500
Received: by mail-wr1-x436.google.com with SMTP id
 ffacd0b85a97d-38db2be2689so1019955f8f.1
 for <grub-devel@gnu.org>; Wed, 05 Feb 2025 23:30:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1738827006; x=1739431806; darn=gnu.org;
 h=in-reply-to:content-disposition:mime-version:references
 :mail-followup-to:message-id:subject:cc:to:from:date:from:to:cc
 :subject:date:message-id:reply-to;
 bh=BUv0mEH5f5K+iBl/KwHAYDSzp3OVKZEBoFYu6uajJec=;
 b=cH0K8H72k6vdJkj7LuI8rme1+CreYTUsJhdpk5yTCvqKes1fFJIe0+FjXknOBGishQ
 MpdmEAX15EnXuYEwR04bdBKrQUupXjFp1/bbqxR6LiQX3sA64417XekTW6nnkDIsOW4+
 0xM2yG/PmN1F9YKczH7nXTjAt/2Px5QBBOhoM1QEo7vDd/4Jf8GBN1gKrFRVavt6yntw
 +gfgIali5Y+iAomPVFkW1PaElAjkPyFKNxMdmY3zh9lGS3lI1raQYXXFfsprD4AycUin
 Yq5ATUs81oAiKBIuPTwY2QjSC8Pn01qoaabQQh0Du5DzzG/dV13nKgrZSR175IZ+C8pg
 j9yQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1738827006; x=1739431806;
 h=in-reply-to:content-disposition:mime-version:references
 :mail-followup-to:message-id:subject:cc:to:from:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=BUv0mEH5f5K+iBl/KwHAYDSzp3OVKZEBoFYu6uajJec=;
 b=UTTNS+RH+PGerghA7pH60DilKvYxoYGdQB0DiZE/q1OKP5EVebYL2GF3PlqKmQaWG4
 pwjH/aa2YnpttVWGuEPlZ4/bz73l6/oRBBsZhaZ0xIyZqAjTcvgfPiwzmHhOzfrrGXOa
 N07KB8C60qUzqsuqyrzDv4u+xfUgLFP/gt4I3b954A3nqP1Pfqlvfav7+OXmEWcS/b6j
 RH2oQyMcRUGBd3BW6TN70r+NWvAkURa3MKMlZu4EAYiPB3X3kZkQq0C2gdljQfUGD1Bj
 TvEsiWlGtRrC87YEMZpaFkVOsIK2ipcAaHcmVxt3lubWFKjSaNyUOGJPZpp34q+xLNMT
 GfCQ==
X-Gm-Message-State: AOJu0YzVSrDlRF7uB/ENZ1/JDY7dm4+F9y/v9MwSjMcWjYsCCXONQmpe
 MnWa8/JLWWRRr8TXdkV0BU6LF8mCYjF0O+F5YoHjQhaXRPj2YwaiKEeIA4WTIdIJZkOX/Njp+Iy
 o
X-Gm-Gg: ASbGncuJB2qke+n2HT5UQPjV8OqHXjg+Pjr5gxZef+0xngKqrigqtjn3YazuDXYtOFG
 oxbHsex6RB/bZG2yVnhwk1S6qBCTLCrt0wo3LIabGbx0vFfz5FqwOOm1JczmcipaB9FCfhCkLlt
 J4cXDaKjMGohjYBVxcqP5LisnvdHOJEmgpUNAGMrJu4bwF9jHMLOgderYkge6RR4BpIkQDL0rKo
 PFXjsiaZqQpV9A2WWuJOKaiOeg4cVbD1oqnGZFsDavNABrPET3q47F1vmpQs5WQ+oYNGoSAL7/b
 Jbr21vwynSnFxjgTX6w3qSjbZ20wiCDC+4a5k6WmmKPwZvli3mA54XHiMbzflaF1/9QlGkiz/z5
 FK3X0Ndo=
X-Google-Smtp-Source: AGHT+IFW0i+d+GlZ59fapMjr5zpeh5amU/PZR1D4iJpcXsbBiYa1lCGMSTmRMEmxyOVdVtHbMyBW1w==
X-Received: by 2002:a5d:588f:0:b0:385:f892:c8be with SMTP id
 ffacd0b85a97d-38dbb302147mr1427475f8f.23.1738827006299; 
 Wed, 05 Feb 2025 23:30:06 -0800 (PST)
Received: from localhost
 (2001-b011-300c-91d3-7e57-58ff-fec7-948b.dynamic-ip6.hinet.net.
 [2001:b011:300c:91d3:7e57:58ff:fec7:948b])
 by smtp.gmail.com with UTF8SMTPSA id
 d2e1a72fcca58-73048c16303sm614484b3a.127.2025.02.05.23.30.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 05 Feb 2025 23:30:05 -0800 (PST)
Date: Thu, 6 Feb 2025 15:30:02 +0800
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] powerpc: increase MIN RMA size for CAS negotiation
Message-ID: <36cocymvinoizwm4n46boy7xxz57nhieccoqtofofktudrzfcq@afnlblo26fkf>
Mail-Followup-To: The development of GNU GRUB <grub-devel@gnu.org>, 
 daniel.kiper@oracle.com, brking@linux.ibm.com, meghanaprakash@in.ibm.com, 
 mchauras@linux.ibm.com, mamatha4@linux.ibm.com,
 Avnish Chouhan <avnish@linux.ibm.com>
References: <20250115121605.56049-1-avnish@linux.ibm.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20250115121605.56049-1-avnish@linux.ibm.com>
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
Cc: Michael Chang <mchang@suse.com>, daniel.kiper@oracle.com,
 brking@linux.ibm.com, meghanaprakash@in.ibm.com, mchauras@linux.ibm.com,
 mamatha4@linux.ibm.com, Avnish Chouhan <avnish@linux.ibm.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gV2VkLCBKYW4gMTUsIDIwMjUgYXQgMDU6NDY6MDVQTSArMDUzMCwgQXZuaXNoIENob3VoYW4g
d3JvdGU6Cj4gQ2hhbmdlIFJNQSBzaXplIGZyb20gNTEyIE1CIHRvIDc2OCBNQiB3aGljaCB3aWxs
IHJlc3VsdAo+IGluIG1vcmUgbWVtb3J5IGF0IGJvb3QgdGltZSBmb3IgUG93ZXJQQy4gV2hlbiBQ
b3dlclBDIExQQVIgdXNlL3VzZXMgdlRQTSwKPiBTZWN1cmUgQm9vdCBvciBGQUR1bXAsIHRoZSA1
MTIgTUIgUk1BIG1lbW9yeSBpcyBub3Qgc3VmZmljaWVudCBmb3IKPiBib290aW5nLiBXaXRoIHRo
aXMgNTEyIE1CIFJNQSwgR1JVQjIgcnVuIG91dCBvZiBtZW1vcnkgYW5kIHVuYWJsZSB0bwo+IGxv
YWQgdGhlIG5lY2Vzc2FyeS4gU29tZXRpbWVzIGV2ZW4gdXNhZ2Ugb2YgQ0RST00gd2hpY2ggcmVx
dWlyZXMgbW9yZQo+IG1lbW9yeSBmb3IgaW5zdGFsbGF0aW9uIGFsb25nIHdpdGggdGhlIG9wdGlv
bnMgbWVudGlvbmVkIGFib3ZlIHRyb3VibGVzCj4gdGhlIGJvb3QgbWVtb3J5IGFuZCByZXN1bHQg
aW4gYm9vdCBmYWlsdXJlcy4gSW5jcmVhc2luZyB0aGUgUk1BIHNpemUKPiB3aWxsIHJlc29sdmVz
IG11bHRpcGxlIG91dCBvZiBtZW1vcnkgaXNzdWVzIG9ic2VydmVkIGluIFBvd2VyUEMuCgpIb3cg
b2Z0ZW4gZG9lcyB0aGUgQ0FTIHJlYm9vdCB0byBjbGFpbSBhZGRpdGlvbmFsIFJNQSBtZW1vcnk/
IERvZXMgdGhpcwpvY2N1ciBvbmx5IG9uY2UsIG9yIGR1cmluZyBldmVyeSBjb2xkIGJvb3QvcmVi
b290PwoKSSBob3BlIGl0IGhhcHBlbnMgb25seSBvbmNlLCBiZWNhdXNlIGRvaW5nIGl0IHJlcGVh
dGVkbHkgY291bGQKY29tcGxpY2F0ZSB0aGUgY29uZmlndXJhdGlvbiBvZiB0aGUgVFBNIFBDUiBw
b2xpY3kuCgpUaGFua3MsCk1pY2hhZWwKCj4gCj4gRmFpbHVyZSBkZXRhaWxzIChHUlVCMiBkZWJ1
Z3MpOgo+IAo+IGtlcm4vaWVlZTEyNzUvaW5pdC5jOjU1MDogbW0gcmVxdWVzdGVkIHJlZ2lvbiBv
ZiBzaXplIDg1MTMwMDAsIGZsYWdzIDEKPiBrZXJuL2llZWUxMjc1L2luaXQuYzo1NjM6IENhbm5v
dCBzYXRpc2Z5IGFsbG9jYXRpb24gYW5kIHJldGFpbiBtaW5pbXVtIHJ1bnRpbWUKPiBzcGFjZQo+
IGtlcm4vaWVlZTEyNzUvaW5pdC5jOjU1MDogbW0gcmVxdWVzdGVkIHJlZ2lvbiBvZiBzaXplIDg1
MTMwMDAsIGZsYWdzIDAKPiBrZXJuL2llZWUxMjc1L2luaXQuYzo1NjM6IENhbm5vdCBzYXRpc2Z5
IGFsbG9jYXRpb24gYW5kIHJldGFpbiBtaW5pbXVtIHJ1bnRpbWUKPiBzcGFjZQo+IGtlcm4vZmls
ZS5jOjIxNTogQ2xvc2luZyBgL3BwYy9wcGM2NC9pbml0cmQuaW1nJyAuLi4KPiBrZXJuL2Rpc2su
YzoyOTc6IENsb3NpbmcKPiBgaWVlZTEyNzUvL3ZkZXZpY2Uvdi1zY3NpCj4gQDMwMDAwMDY3L2Rp
c2tAODMwMDAwMDAwMDAwMDAwMCcuLi4KPiBrZXJuL2Rpc2suYzozMTE6IENsb3NpbmcKPiBgaWVl
ZTEyNzUvL3ZkZXZpY2Uvdi1zY3NpCj4gQDMwMDAwMDY3L2Rpc2tAODMwMDAwMDAwMDAwMDAwMCcg
c3VjY2VlZGVkLgo+IGtlcm4vZmlsZS5jOjIyNTogQ2xvc2luZyBgL3BwYy9wcGM2NC9pbml0cmQu
aW1nJyBmYWlsZWQgd2l0aCAzLgo+IGtlcm4vZmlsZS5jOjE0ODogT3BlbmluZyBgL3BwYy9wcGM2
NC9pbml0cmQuaW1nJyBzdWNjZWVkZWQuCj4gZXJyb3I6IC4uLy4uL2dydWItY29yZS9rZXJuL21t
LmM6NTUyOm91dCBvZiBtZW1vcnkuCj4gCj4gU2lnbmVkLW9mZi1ieTogQXZuaXNoIENob3VoYW4g
PGF2bmlzaEBsaW51eC5pYm0uY29tPgo+IC0tLQo+ICBncnViLWNvcmUva2Vybi9pZWVlMTI3NS9p
bml0LmMgfCAzMyArKysrKysrKysrKysrKysrKysrKysrKysrKysrKy0tLS0KPiAgMSBmaWxlIGNo
YW5nZWQsIDI5IGluc2VydGlvbnMoKyksIDQgZGVsZXRpb25zKC0pCj4gCj4gZGlmZiAtLWdpdCBh
L2dydWItY29yZS9rZXJuL2llZWUxMjc1L2luaXQuYyBiL2dydWItY29yZS9rZXJuL2llZWUxMjc1
L2luaXQuYwo+IGluZGV4IGRmYmQwYjguLjUwMmViZjEgMTAwNjQ0Cj4gLS0tIGEvZ3J1Yi1jb3Jl
L2tlcm4vaWVlZTEyNzUvaW5pdC5jCj4gKysrIGIvZ3J1Yi1jb3JlL2tlcm4vaWVlZTEyNzUvaW5p
dC5jCj4gQEAgLTg1Miw3ICs4NTIsNyBAQCBncnViX2llZWUxMjc1X2libV9jYXMgKHZvaWQpCj4g
ICAgICAudmVjMSA9IDB4ODAsIC8qIGlnbm9yZSAqLwo+ICAgICAgLnZlYzJfc2l6ZSA9IDEgKyBz
aXplb2YgKHN0cnVjdCBvcHRpb25fdmVjdG9yMikgLSAyLAo+ICAgICAgLnZlYzIgPSB7Cj4gLSAg
ICAgIDAsIDAsIC0xLCAtMSwgLTEsIC0xLCAtMSwgNTEyLCAtMSwgMCwgNDgKPiArICAgICAgMCwg
MCwgLTEsIC0xLCAtMSwgLTEsIC0xLCA3NjgsIC0xLCAwLCA0OAo+ICAgICAgfSwKPiAgICAgIC52
ZWMzX3NpemUgPSAyIC0gMSwKPiAgICAgIC52ZWMzID0gMHgwMGUwLCAvKiBhc2sgZm9yIEZQICsg
Vk1YICsgREZQIGJ1dCBkb24ndCBoYWx0IGlmIHVuc2F0aXNmaWVkICovCj4gQEAgLTg4OSw2ICs4
ODksMTAgQEAgZ3J1Yl9jbGFpbV9oZWFwICh2b2lkKQo+ICB7Cj4gICAgZ3J1Yl9lcnJfdCBlcnI7
Cj4gICAgZ3J1Yl91aW50MzJfdCB0b3RhbCA9IEhFQVBfTUFYX1NJWkU7Cj4gKyNpZiBkZWZpbmVk
KF9fcG93ZXJwY19fKQo+ICsgIGdydWJfdWludDMyX3QgaWJtX2NhX3N1cHBvcnRfcmVib290Owo+
ICsgIGdydWJfc3NpemVfdCBhY3R1YWw7Cj4gKyNlbmRpZgo+ICAKPiAgICBlcnIgPSBncnViX2ll
ZWUxMjc1X3RvdGFsX21lbSAoJnJtb190b3ApOwo+ICAKPiBAQCAtOTAxLDExICs5MDUsMzIgQEAg
Z3J1Yl9jbGFpbV9oZWFwICh2b2lkKQo+ICAgICAgZ3J1Yl9tbV9hZGRfcmVnaW9uX2ZuID0gZ3J1
Yl9pZWVlMTI3NV9tbV9hZGRfcmVnaW9uOwo+ICAKPiAgI2lmIGRlZmluZWQoX19wb3dlcnBjX18p
Cj4gKyAgLyogQ2hlY2sgaWYgaXQncyBhIENBUyByZWJvb3Qgd2l0aCBiZWxvdyBwcm9wZXJ0eS4g
SWYgc28sIHdlIHdpbGwgc2tpcCBDQVMgY2FsbCAqLwo+ICsgIGlibV9jYV9zdXBwb3J0X3JlYm9v
dCA9IDA7Cj4gKyAgaWYgKGdydWJfaWVlZTEyNzVfZ2V0X2ludGVnZXJfcHJvcGVydHkgKGdydWJf
aWVlZTEyNzVfY2hvc2VuLAo+ICsgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAiaWJtLGNsaWVudC1hcmNoaXRlY3R1cmUtc3VwcG9ydC1yZWJvb3QiLAo+ICsgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAmaWJtX2NhX3N1cHBvcnRfcmVib290
LAo+ICsgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBzaXplb2YgKGli
bV9jYV9zdXBwb3J0X3JlYm9vdCksCj4gKyAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICZhY3R1YWwpID49IDApCj4gKyAgICBncnViX2RwcmludGYgKCJpZWVlMTI3NSIs
ICJpYm0sY2xpZW50LWFyY2hpdGVjdHVyZS1zdXBwb3J0LXJlYm9vdDogJXVcbiIsCj4gKyAgICAg
ICAgICAgICAgICAgIGlibV9jYV9zdXBwb3J0X3JlYm9vdCk7Cj4gKwo+ICAgIGlmIChncnViX2ll
ZWUxMjc1X3Rlc3RfZmxhZyAoR1JVQl9JRUVFMTI3NV9GTEFHX0NBTl9UUllfQ0FTX0ZPUl9NT1JF
X01FTU9SWSkpCj4gICAgICB7Cj4gLSAgICAgIC8qIGlmIHdlIGhhdmUgYW4gZXJyb3IsIGRvbid0
IGNhbGwgQ0FTLCBqdXN0IGhvcGUgZm9yIHRoZSBiZXN0ICovCj4gLSAgICAgIGlmIChlcnIgPT0g
R1JVQl9FUlJfTk9ORSAmJiBybW9fdG9wIDwgKDUxMiAqIDEwMjQgKiAxMDI0KSkKPiAtCWdydWJf
aWVlZTEyNzVfaWJtX2NhcyAoKTsKPiArICAgICAgLyoKPiArICAgICAgICogSWYgd2UgaGF2ZSBh
biBlcnJvciBvciB0aGUgcmVib290IGlzIGRldGVjdGVkIGFzIENBUyByZWJvb3QsCj4gKyAgICAg
ICAqIGRvbid0IGNhbGwgQ0FTLCBqdXN0IGhvcGUgZm9yIHRoZSBiZXN0Lgo+ICsgICAgICAgKiBB
bG9uZyB3aXRoIHRoZSBhYm92ZSwgaWYgdGhlIHJtb190b3AgaXMgNTEyIE1CIG9yIGFib3ZlLiBX
ZQo+ICsgICAgICAgKiB3aWxsIHNraXAgdGhlIENBUyBjYWxsLiBUaG91Z2ggaWYgd2UgY2FsbCBD
QVMsIHRoZSBybW9fdG9wIHdpbGwKPiArICAgICAgICogYmUgc2V0IHRvIDc2OCBNQiB2aWEgQ0FT
IFZlY3RvcjIuIFRoaXMgY29uZGl0aW9uIGlzIHJlcXVpcmVkIHRvIGF2b2lkIHRoZQo+ICsgICAg
ICAgKiBpc3N1ZSB3aGVyZSB0aGUgb2xkZXIgTGludXgga2VybmVscyBhcmUgc3RpbGwgdXNpbmcg
cm1vX3RvcCBhcyA1MTIgTUIuCj4gKyAgICAgICAqIENhbGxpbmcgQ0FTIHdoZW4gcm1vX3RvcCBp
cyBsZXNzIHRoZW4gNzY4IE1CIHdpbGwgcmVzdWx0IGluIGEgaXNzdWUKPiArICAgICAgICogd2hl
cmUgd2Ugd29uJ3QgYmUgYWJsZSB0byBib290IHRvIGEgbmV3ZXIga2VybmVsIGFuZCBjb250aW51
ZSB0bwo+ICsgICAgICAgKiBib290IHdpdGggb2xkZXIga2VybmVsIGhhdmluZyBybW9fdG9wIGFz
IDUxMiBNQi4KPiArICAgICAgICovCj4gKyAgICAgIGlmICghaWJtX2NhX3N1cHBvcnRfcmVib290
ICYmIGVyciA9PSBHUlVCX0VSUl9OT05FCj4gKyAgICAgICAgICAmJiBybW9fdG9wIDwgKDUxMiAq
IDEwMjQgKiAxMDI0KSkKPiArICAgICAgICBncnViX2llZWUxMjc1X2libV9jYXMgKCk7Cj4gICAg
ICB9Cj4gICNlbmRpZgo+ICAKPiAtLSAKPiAyLjM5LjMKPiAKPiAKPiBfX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwo+IEdydWItZGV2ZWwgbWFpbGluZyBsaXN0
Cj4gR3J1Yi1kZXZlbEBnbnUub3JnCj4gaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlz
dGluZm8vZ3J1Yi1kZXZlbAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBz
Oi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
