Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id BE820CAC5B0
	for <grub-devel@archiver.kernel.org>; Tue,  7 Oct 2025 04:59:35 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v5znJ-0008JB-Ib; Tue, 07 Oct 2025 00:59:25 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1v5znI-0008Iw-7b
 for grub-devel@gnu.org; Tue, 07 Oct 2025 00:59:24 -0400
Received: from mail-wr1-x429.google.com ([2a00:1450:4864:20::429])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1v5znE-0006yk-Lf
 for grub-devel@gnu.org; Tue, 07 Oct 2025 00:59:23 -0400
Received: by mail-wr1-x429.google.com with SMTP id
 ffacd0b85a97d-3ee64bc6b85so4313320f8f.3
 for <grub-devel@gnu.org>; Mon, 06 Oct 2025 21:59:18 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1759813157; x=1760417957; darn=gnu.org;
 h=in-reply-to:content-disposition:mime-version:references
 :mail-followup-to:message-id:subject:cc:to:from:date:from:to:cc
 :subject:date:message-id:reply-to;
 bh=qVQgZEVMPtkhp4txwERPTTB2MZX9IJnMZL6ssO1umSM=;
 b=J3iFV+OAmfrA8BfNDN891miOT25Jy3spO5FI7zEqqbr6oOsto9dBQWMkXjLYG3RFoa
 NFROp2GTfMe3O8z92KIsO0h9B2r/h1JfPOJe42B0P1b0sMMqozwtZ6Mx3oZO+3GG+Wkx
 K2IWa6RcX19yKz29o3B+eSXES6S5dSoMYxnpAr+/G61O5f9xmZLuVeqlBk57+o3NFJIi
 WuIbPoWelPUczMytYWV0bjpdKHaRv6utVj2V3YxTBDMFGtzVyHa60bbd6swayEfk0Rr5
 l3JdzX8LdQ9TAc54olp8uLML1lQa3L+jGEMhm0IFcS1294aLULCeFhFYjt+ZbMwgTiTb
 sMbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1759813157; x=1760417957;
 h=in-reply-to:content-disposition:mime-version:references
 :mail-followup-to:message-id:subject:cc:to:from:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=qVQgZEVMPtkhp4txwERPTTB2MZX9IJnMZL6ssO1umSM=;
 b=HMUy7R8uiXn8VFlUfOKpsTsvoaHxVHKTB42d1ju2GyUhfV+QlncqQVA7qZqPmJX3jZ
 kfm0iZMIlnDM/y1+2a5NFk+LPXpYjeWJC03zvwnwUAeQCuAR348d0eihZ/af57VGAGLF
 GfnlH+OcPtNw4Htz9BIStR/sEHYnAimra8mbdxrmyWXOf+irzjbffXeGpEBty6pFjHnQ
 uw/ALxzhGvXt0EfMfn95rZawH8FuKoe7U84QOr3b/4TpJMbVm/+cnigV/vtGbYj+XwI2
 SsybdxjHAUbj80e+355m57syzh7udb8IbsXu85gHe2njthQ2FPmtOwogA3BH45Tptlo5
 nV4A==
X-Gm-Message-State: AOJu0YyiicAnkUyWaQsgMWB+z0t4mHfLaz1xoo+ZGLiFglx8KIzHky3e
 RvVJ97a9/pblV95sqTxCiME/i66jFz3FKpGLbR1wcgzOESeZe9YllTLg3E+DbzZQ1PsMxE0ECco
 +mI5V
X-Gm-Gg: ASbGncuH2bGqXKJ2kHC7Khvs8aREMlpGTGiohsdIlIJ0kP7XBigqaDfaMelXUn4iuFF
 LWydTqmRykSzLdBdLOuZqe9Pvp4AchdwCeBuODfP5lqhf2FF3+P644DbF7X9XUrn7zRh0Vbz8BQ
 dBwI3I3GNGwtH6Cpqxb5zqPdK53ccQnmSVJbmgK4B2gzvSTeXiwa9lonob6V5b9ojeN0mkmfXSB
 h5TvELRlBTR9Qso/ub5gOwB/GzFT9pvp6dIpeH1trjcSq/Tn/7C786alB9S8kS8diczsRwGTGi3
 6rixhaBme2zJ0kS7tSY27HDkIfxw06OEBxvuaois1G8qgxbo8FZNmmJJPKrw1znLk5W04FKhkan
 4eXy0BXoczMKsdZYmBkUSU6AoCrVC/B/yE2I+E27o1AkjKmLNJMypY+18hxKY1U+qeo0AwK9/X7
 /9CM2ZpdxlE085q1iZ5o5EwFazebq5tgP2memsxHQ=
X-Google-Smtp-Source: AGHT+IHxcui1hjSQlaDv5LjcsRLmOH60+WxcYgSnFZAqm5Km6lYH37fzgD6jz2sQv/amtC5dnXOr2Q==
X-Received: by 2002:a05:6000:2c11:b0:3ec:3cac:7dfd with SMTP id
 ffacd0b85a97d-4256714e46emr11867964f8f.26.1759813157234; 
 Mon, 06 Oct 2025 21:59:17 -0700 (PDT)
Received: from localhost
 (2001-b011-300c-b34f-7e57-58ff-fec7-948b.dynamic-ip6.hinet.net.
 [2001:b011:300c:b34f:7e57:58ff:fec7:948b])
 by smtp.gmail.com with UTF8SMTPSA id
 d9443c01a7336-28e8d125de3sm151153715ad.39.2025.10.06.21.59.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 06 Oct 2025 21:59:16 -0700 (PDT)
Date: Tue, 7 Oct 2025 12:59:14 +0800
To: Daniel Kiper <dkiper@net-space.pl>
Subject: Re: [PATCH v3 7/9] btrfs: add environment block to reserved header
 area
Message-ID: <pyqnnmf2iqal4gu4hi3d2k4bkhafov6rsqfwsbr3bahgd6hj57@vvxifiivfwe5>
Mail-Followup-To: Daniel Kiper <dkiper@net-space.pl>, grub-devel@gnu.org, 
 Neal Gompa <ngompa13@gmail.com>, Marta Lewandowska <mlewando@redhat.com>
References: <20251002064622.154952-1-mchang@suse.com>
 <20251002064622.154952-8-mchang@suse.com>
 <20251002160407.cd3taai2i5hejh6f@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20251002160407.cd3taai2i5hejh6f@tomti.i.net-space.pl>
Received-SPF: pass client-ip=2a00:1450:4864:20::429;
 envelope-from=mchang@suse.com; helo=mail-wr1-x429.google.com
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

T24gVGh1LCBPY3QgMDIsIDIwMjUgYXQgMDY6MDQ6MDdQTSArMDIwMCwgRGFuaWVsIEtpcGVyIHdy
b3RlOgo+IE9uIFRodSwgT2N0IDAyLCAyMDI1IGF0IDAyOjQ2OjIwUE0gKzA4MDAsIE1pY2hhZWwg
Q2hhbmcgdmlhIEdydWItZGV2ZWwgd3JvdGU6Cj4gPiBUaGlzIHBhdGNoIHJlc2VydmVzIHNwYWNl
IGZvciB0aGUgR1JVQiBlbnZpcm9ubWVudCBibG9jayBpbnNpZGUgdGhlCj4gPiBCdHJmcyBoZWFk
ZXIuIFRoZSBibG9jayBpcyBwbGFjZWQgYXQgYW4gb2Zmc2V0IG9mIDI1NiBLaUIgZnJvbSB0aGUg
c3RhcnQKPiA+IG9mIHRoZSBkZXZpY2UgYW5kIG9jY3VwaWVzIG9uZSBzZWN0b3IuIFRvIHByb3Rl
Y3QgdGhlIHNwYWNlLCBvdmVyZmxvdwo+ID4gZ3VhcmQgc2VjdG9ycyBhcmUgcGxhY2VkIGJlZm9y
ZSBhbmQgYWZ0ZXIgdGhlIHJlc2VydmVkIGJsb2NrLgo+ID4KPiA+IFRoZSBCdHJmcyBoZWFkZXIg
YWxyZWFkeSBkZWZpbmVzIHJlZ2lvbnMgZm9yIGJvb3Rsb2FkZXIgdXNlLiBCeSBhZGRpbmcKPiA+
IHRoaXMgZW50cnksIEdSVUIgZ2FpbnMgYSBmaXhlZCBhbmQgc2FmZSBsb2NhdGlvbiB0byBzdG9y
ZSB0aGUKPiA+IGVudmlyb25tZW50IGJsb2NrIHdpdGhvdXQgY29uZmxpY3Rpbmcgd2l0aCBvdGhl
ciBzdHJ1Y3R1cmVzIGluIHRoZQo+ID4gaGVhZGVyLgo+ID4KPiA+IFNpZ25lZC1vZmYtYnk6IE1p
Y2hhZWwgQ2hhbmcgPG1jaGFuZ0BzdXNlLmNvbT4KPiA+IFJldmlld2VkLWJ5OiBOZWFsIEdvbXBh
IDxuZ29tcGExM0BnbWFpbC5jb20+Cj4gPiAtLS0KPiA+ICBncnViLWNvcmUvZnMvYnRyZnMuYyB8
IDMgKystCj4gPiAgMSBmaWxlIGNoYW5nZWQsIDIgaW5zZXJ0aW9ucygrKSwgMSBkZWxldGlvbigt
KQo+ID4KPiA+IGRpZmYgLS1naXQgYS9ncnViLWNvcmUvZnMvYnRyZnMuYyBiL2dydWItY29yZS9m
cy9idHJmcy5jCj4gPiBpbmRleCA3YmY4ZDkyMmYuLmQzNWZmNWZhNSAxMDA2NDQKPiA+IC0tLSBh
L2dydWItY29yZS9mcy9idHJmcy5jCj4gPiArKysgYi9ncnViLWNvcmUvZnMvYnRyZnMuYwo+ID4g
QEAgLTIzNDEsNyArMjM0MSw3IEBAIHN0cnVjdCBlbWJlZF9yZWdpb24gewo+ID4KPiA+ICBzdGF0
aWMgY29uc3Qgc3RydWN0IHsKPiA+ICAgIHN0cnVjdCBlbWJlZF9yZWdpb24gYXZhaWxhYmxlOwo+
ID4gLSAgc3RydWN0IGVtYmVkX3JlZ2lvbiB1c2VkWzZdOwo+ID4gKyAgc3RydWN0IGVtYmVkX3Jl
Z2lvbiB1c2VkWzddOwo+ID4gIH0gYnRyZnNfaGVhZCA9IHsKPiA+ICAgIC5hdmFpbGFibGUgPSB7
MCwgR1JVQl9ESVNLX0tpQl9UT19TRUNUT1JTICgxMDI0KX0sIC8qIFRoZSBmaXJzdCAxIE1pQi4g
Ki8KPiA+ICAgIC51c2VkID0gewo+ID4gQEAgLTIzNDksNiArMjM0OSw3IEBAIHN0YXRpYyBjb25z
dCBzdHJ1Y3Qgewo+ID4gICAgICB7R1JVQl9ESVNLX0tpQl9UT19TRUNUT1JTICg2NCkgLSAxLCAx
fSwgICAgICAgICAgICAgICAgICAgICAgICAvKiBPdmVyZmxvdyBndWFyZC4gKi8KPiA+ICAgICAg
e0dSVUJfRElTS19LaUJfVE9fU0VDVE9SUyAoNjQpLCBHUlVCX0RJU0tfS2lCX1RPX1NFQ1RPUlMg
KDQpfSwgLyogNCBLaUIgc3VwZXJibG9jay4gKi8KPiA+ICAgICAge0dSVUJfRElTS19LaUJfVE9f
U0VDVE9SUyAoNjgpLCAxfSwgICAgICAgICAgICAgICAgICAgICAgICAgICAgLyogT3ZlcmZsb3cg
Z3VhcmQuICovCj4gPiArICAgIHsoRU5WX0JUUkZTX09GRlNFVCA+PiBHUlVCX0RJU0tfU0VDVE9S
X0JJVFMpIC0gMSwgM30sICAgICAgICAgIC8qIEVudmlyb25tZW50IEJsb2NrLiAqLwo+IAo+IHso
RU5WX0JUUkZTX09GRlNFVCA+PiBHUlVCX0RJU0tfU0VDVE9SX0JJVFMpIC0gMSwgMX0sICAvKiBP
dmVyZmxvdyBndWFyZC4gKi8KPiB7KEVOVl9CVFJGU19PRkZTRVQgPj4gR1JVQl9ESVNLX1NFQ1RP
Ul9CSVRTKSwgMX0sICAgICAgLyogRW52aXJvbm1lbnQgYmxvY2suICovCj4geyhFTlZfQlRSRlNf
T0ZGU0VUID4+IEdSVUJfRElTS19TRUNUT1JfQklUUykgKyAxLCAxfSwgIC8qIE92ZXJmbG93IGd1
YXJkLiAqLwoKWWVzLCB0aGF0IG1ha2VzIGl0IGNsZWFyZXIuIFdpbGwgZG8gdGhlIGNoYW5nZS4K
Cj4gCj4gPiAgICAgIHtHUlVCX0RJU0tfS2lCX1RPX1NFQ1RPUlMgKDEwMjQpIC0gMSwgMX0sICAg
ICAgICAgICAgICAgICAgICAgIC8qIE92ZXJmbG93IGd1YXJkLiAqLwo+ID4gICAgICB7MCwgMH0g
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAv
KiBBcnJheSB0ZXJtaW5hdG9yLiAqLwo+IAo+IFBsdXMgY29tbWVudHMgZnJvbSBwYXRjaCAjMS4u
LgoKU3VyZSwgbm8gcHJvYmxlbS4KCj4gCj4gQW5kIGNvdWxkIHlvdSBhZGQgYSBwYXRjaCB3aGlj
aCB1cGRhdGVzIG91dGRhdGVkIGxpbmsgdG8gdGhlIEJ0cmZzCj4gZG9jdW1lbnRhdGlvbiBqdXN0
IGJlZm9yZSBidHJmc19oZWFkIHZhcmlhYmxlPwoKVGhhbmtzIGZvciBzcG90dGluZyB0aGF0LiBP
ZiBjb3Vyc2UgSSBjYW4gZG8gaXQuCgpUaGFua3MsCk1pY2hhZWwKCj4gCj4gRGFuaWVsCgpfX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1h
aWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxt
YW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
