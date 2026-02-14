Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 3DF32EF99FF
	for <grub-devel@archiver.kernel.org>; Sat, 14 Feb 2026 12:16:16 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vrEZ2-0006BF-4t; Sat, 14 Feb 2026 07:15:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nvinson234@gmail.com>)
 id 1vrEZ0-0006Az-Tq
 for grub-devel@gnu.org; Sat, 14 Feb 2026 07:15:55 -0500
Received: from mail-qt1-x836.google.com ([2607:f8b0:4864:20::836])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <nvinson234@gmail.com>)
 id 1vrEYz-0000Ve-6B
 for grub-devel@gnu.org; Sat, 14 Feb 2026 07:15:54 -0500
Received: by mail-qt1-x836.google.com with SMTP id
 d75a77b69052e-501488a12cbso20687811cf.3
 for <grub-devel@gnu.org>; Sat, 14 Feb 2026 04:15:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1771071352; x=1771676152; darn=gnu.org;
 h=content-transfer-encoding:in-reply-to:from:content-language
 :references:to:subject:user-agent:mime-version:date:message-id:from
 :to:cc:subject:date:message-id:reply-to;
 bh=p6AurRzIBJO+pjCRudVcGDy0EG3JY2QyCpQT/VTdyTM=;
 b=kuF5MT9s1BwBycf0avIszKKcf0RU7Xb5pz2gJ/K3ER096khI31zbVtHvoyxBEKtMRc
 lkilSjVbJfgCIMSn8tWmyYRLr4v9Z3xHJ66uJTgJxS37Cy5mbD5dR/hVpUjARaq/CaL/
 DQY11XDInMrw2M1t/YuSf5OrJX99ySTTLT6Oiaov48TqybPdjwVL3QCmoxvp4RnrSVpZ
 IBITfVDtjaq2VHNJYvUc6KDwYrq3b44GaySWt3zPwDohIMTCQ+FhffCSXZCSpYTPT9KU
 5F1Km4Aq2zWkbD+QdJT8Y+phBP65WDHoRHSo+4MKN+ETcteQ+3Kli7iLiP/gnng+Ag4U
 1WDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1771071352; x=1771676152;
 h=content-transfer-encoding:in-reply-to:from:content-language
 :references:to:subject:user-agent:mime-version:date:message-id
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=p6AurRzIBJO+pjCRudVcGDy0EG3JY2QyCpQT/VTdyTM=;
 b=ILv5j4KcOQioPnuRL7+Kv55AVOm4oENJQqAVv/EWwwgutqQy6X+w3wPfJK5zuYZTkB
 obOfCYN7sAHmQ67nIP6b6ZIuEb6cH5u1RAb62fqwI33XZV76VXqtVGV26M7SeKHaHaOH
 d7bgYkD8zFLN+DQu8fhbmKIEstKgGtdBvFnbevG4LmF4UlG94oie7UvOw8VOFDC70DwR
 FGjQe0U/nQav3CWn/ycyLUDVmuhiNf6mHyPj2gXU63tg5hZswv/x0/Y+KHMCkjI4NkiR
 JgP/Tm8GHLSFgqvFax2Uv6s2qohudqxQYKhDBskK+vl1ADAR5J8xK/PCP67jUEU4swSr
 NQ0g==
X-Gm-Message-State: AOJu0YwY2eamKIKWmjy/XKoPT2uhhLrGJPPvZFgW6y0dX1zEgPvmcz7j
 XMNCMOxLzsp/BMjt7UIcjr0aAdZxskc+oHXYmLLFGtr0Ze+0VxtOQFb2KDU1Sg==
X-Gm-Gg: AZuq6aIJ9wyk4FEA0PGZ21mg34FgLuj80Tczu9YWLKZupYax0n/Ry/apwU9QdZbL16D
 uqAgrrgFKvns61o6+9YmyrvSzjCGE19KZGEneGsjKiuFdzpIWVvmOmFmkKdIc/G3PMgPtYLAmMe
 4pugBLFkBRNwtqlbNUyAQArVzGEXzL26tvULNT9vCA1GSxP4t24P+wF4ZSmQveX0z7GgCUpMMcS
 w8ly4Qi8YjuBcpZoezCO/YcIboe4ontq0L1Jn8nW3LxS1CaNFb+S5r1Szb5N28HOyVJhGHzuSuW
 jEHZyfZlG6S+X3SdKpzwSJ/JCz0FA+kRyfRDls7yscilPN+Qsdfgu2F+cvhDaquqRMmKCovTgsV
 xvJ1DWzi06YLAWwCUbWV3k1yHBYMa+CO2VTur9MFOQEy3nuyWlN5zWKoSxAjqjCHcug8FgDVow9
 1D9QxAJMPh/W62WDkVzFkQ0lgUCFMN5lYZ5/40tY1W3MiPSWg7NeppSpk3iGwiF2+9HFA=
X-Received: by 2002:a05:622a:288:b0:4e7:2dac:95b7 with SMTP id
 d75a77b69052e-506a82c0314mr61358321cf.37.1771071351581; 
 Sat, 14 Feb 2026 04:15:51 -0800 (PST)
Received: from ?IPV6:2602:47:d950:ab00:7395:c63b:4643:1b91?
 ([2602:47:d950:ab00:7395:c63b:4643:1b91])
 by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-50684b94f33sm80817801cf.25.2026.02.14.04.15.50
 for <grub-devel@gnu.org>
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Sat, 14 Feb 2026 04:15:51 -0800 (PST)
Message-ID: <51a56d9b-2f47-4c44-9891-bf31597bfabc@gmail.com>
Date: Sat, 14 Feb 2026 07:15:50 -0500
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 4/9] Revert "configure: Print a more helpful error if
 autoconf-archive is not installed"
To: grub-devel@gnu.org
References: <cover.1771028573.git.nvinson234@gmail.com>
 <e85cb1d01ad73140919894a7163edf02cb29137e.1771028573.git.nvinson234@gmail.com>
 <CAEaD8JPyUgb9+=MwFF_m4eoRx5K9kFCxtNPEbScT9773TjCHqg@mail.gmail.com>
Content-Language: en-US
From: Nicholas Vinson <nvinson234@gmail.com>
In-Reply-To: <CAEaD8JPyUgb9+=MwFF_m4eoRx5K9kFCxtNPEbScT9773TjCHqg@mail.gmail.com>
Received-SPF: pass client-ip=2607:f8b0:4864:20::836;
 envelope-from=nvinson234@gmail.com; helo=mail-qt1-x836.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gMi8xNC8yNiAwMjoyMSwgVmxhZGltaXIgJ3BoY29kZXInIFNlcmJpbmVua28gd3JvdGU6Cj4g
Q2FuIHlvdSBleHBsYWluIHdoeT8KCkluIG15IG9yaWdpbmFsIGF0dGVtcHQgdG8gZml4IHRoZSBw
cm9ibGVtLCBJIGFkZGVkIHRoZSAKQVhfQ0hFQ0tfTElOS19GTEFHIG1hY3JvIHRvIGNvbmZpZ3Vy
ZS5hYy4KCkluIHRoaXMgcGF0Y2ggc2VyaWVzLCB0aGUgZmlyc3QgdGhpbmcgSSBkbyBpcyB1bmRv
IHRoZSBjb21taXRzIEkgYWRkZWQgCndpdGggbXkgb3JpZ2luYWwgYXR0ZW1wdC4gSSBhbHNvIHVu
ZG8gY29tbWl0cyB0aGF0IHdlcmUgYWRkZWQgYXMgYSAKcmVzdWx0IG9mIHRoYXQgYXR0ZW1wdCAo
c3VjaCBhcyB0aGlzIG9uZSkuCgpUaGUgcm9vdCBjYXVzZSBpcyB0aGUgc2FtZTsgdGhlIG1hY3Jv
IGdydWJfUFJPR19PQkpDT1BZX0FCU09MVVRFIGlzIHJ1biAKdW5jb25kaXRpb25hbGx5LCBhbmQg
aXQgdHJpZXMgdG8gcGxhY2UgLnRleHQgYXQgbG93IGFkZHJlc3Nlcy4gbGQubGxkLTIxIApkb2Vz
IG5vdCBhbGxvdyB0aGF0IGJ5IGRlZmF1bHQsIHNvIGl0IGZhaWxzIHRvIGxpbmsuCgpJIGFkZCBh
IG1vZGlmaWVkIHZlcnNpb24gb2YgdGhlIG9yaWdpbmFsIHNvbHV0aW9uIGJhY2sgd2l0aCBwYXRj
aCA4IG9mIAp0aGlzIHNlcmllcyB0byBtYWtlIGdydWJfUFJPR19PQkpDT1BZX0FCU09MVVRFIGhh
cHB5LiBJZGVhbGx5LCBJIHdvdWxkIApvbmx5IGV4ZWN1dGUgdGhhdCBtYWNybyBmb3Igc2NlbmFy
aW9zIHRoYXQgbmVlZCBvYmpjb3B5LiBUaGF0IHNhaWQsIEkgCmRvbid0IGtub3cgd2hhdCB0aG9z
ZSBzY2VuYXJpb3Mgd291bGQgYmUgb3RoZXIgdGhhbiBpMzg2LXBjLgoKTW9yZW92ZXIsIHRoaXMg
Y29tbWl0IGhpZGVzIHRoZSByZWFsIGVycm9yIG1lc3NhZ2UgZm9yIG9uZSB0aGF0IGNhbiBlbmQg
CnVwIGJlaW5nIGp1c3QgYXMgY29uZnVzaW5nLiBUbyBhdm9pZCByZS1hZGRpbmcgdGhpcyBwb3Rl
bnRpYWxseSAKcHJvYmxlbWF0aWMgZXJyb3IgbWVzc2FnZSwgSSBvcHRlZCB0byBhZGQgdGhlIG1h
Y3JvIGRpcmVjdGx5IHRvIEdSVUIncyAKc291cmNlcyBpbnN0ZWFkIG9mIHJlaW50cm9kdWNpbmcg
dGhlIGF1dG9jb25mLWFyY2hpdmUgZGVwZW5kZW5jeS4KClRoYW5rcywKTmljaG9sYXMgVmluc29u
Cgo+IAo+IFJlZ2FyZHMKPiBWbGFkaW1pciAncGhjb2RlcicgU2VyYmluZW5rbwo+IAo+IExlIHNh
bS4gMTQgZsOpdnIuIDIwMjYsIDA0OjA2LCBOaWNob2xhcyBWaW5zb24gPG52aW5zb24yMzRAZ21h
aWwuY29tIAo+IDxtYWlsdG86bnZpbnNvbjIzNEBnbWFpbC5jb20+PiBhIMOpY3JpdMKgOgo+IAo+
ICAgICBUaGlzIHJldmVydHMgY29tbWl0IGFjMDQyZjNmNThkMzNjZTljZDVmZjYxNzUwZjA2ZGEx
YTFkN2IwZWIuCj4gCj4gICAgIFNpZ25lZC1vZmYtYnk6IE5pY2hvbGFzIFZpbnNvbiA8bnZpbnNv
bjIzNEBnbWFpbC5jb20KPiAgICAgPG1haWx0bzpudmluc29uMjM0QGdtYWlsLmNvbT4+Cj4gICAg
IC0tLQo+ICAgICBjb25maWd1cmUuYWMgPGh0dHA6Ly9jb25maWd1cmUuYWM+IHwgNSAtLS0tLQo+
ICAgICAgwqAxIGZpbGUgY2hhbmdlZCwgNSBkZWxldGlvbnMoLSkKPiAKPiAgICAgZGlmZiAtLWdp
dCBhL2NvbmZpZ3VyZS5hYyA8aHR0cDovL2NvbmZpZ3VyZS5hYz4gYi9jb25maWd1cmUuYWMKPiAg
ICAgPGh0dHA6Ly9jb25maWd1cmUuYWM+Cj4gICAgIGluZGV4IDI4MjdhZTJjMS4uZGZlZjJlMjc4
IDEwMDY0NAo+ICAgICAtLS0gYS9jb25maWd1cmUuYWMgPGh0dHA6Ly9jb25maWd1cmUuYWM+Cj4g
ICAgICsrKyBiL2NvbmZpZ3VyZS5hYyA8aHR0cDovL2NvbmZpZ3VyZS5hYz4KPiAgICAgQEAgLTE3
OTIsMTEgKzE3OTIsNiBAQCBMSUJTPSIiCj4gICAgICDCoCMgRGVmaW5lZCBpbiBhY2luY2x1ZGUu
bTQuCj4gICAgICDCoGdydWJfQVNNX1VTQ09SRQo+ICAgICAgwqBncnViX1BST0dfVEFSR0VUX0ND
Cj4gICAgIC0KPiAgICAgLSMgVGhlIGVycm9yIG1lc3NhZ2UgcHJvZHVjZWQgYnkgYXV0b2NvbmYg
aWYgYXV0b2NvbmYtYXJjaGl2ZSBpcyBub3QKPiAgICAgaW5zdGFsbGVkIGlzCj4gICAgIC0jIHF1
aXRlIG1pc2xlYWRpbmcgYW5kIG5vdCB2ZXJ5IGhlbHBmdWwuIFNvLCB0cnkgcG9pbnQgcGVvcGxl
IGluCj4gICAgIHRoZSByaWdodCBkaXJlY3Rpb24uCj4gICAgIC1tNF9pZm5kZWYoW0FYX0NIRUNL
X0xJTktfRkxBR10sIFttNF9mYXRhbChbYXV0b2NvbmYtYXJjaGl2ZSBpcwo+ICAgICBtaXNzaW5n
LiBZb3UgbXVzdCBpbnN0YWxsIGl0IHRvIGdlbmVyYXRlIHRoZSBjb25maWd1cmUgc2NyaXB0Ll0p
XSkKPiAgICAgLQo+ICAgICAgwqBpZiB0ZXN0ICJ4JFRBUkdFVF9BUFBMRV9MSU5LRVIiICE9IHgx
IDsgdGhlbgo+ICAgICAgwqBBWF9DSEVDS19MSU5LX0ZMQUcoWy1XbCwtLWltYWdlLWJhc2UsMHg0
MDAwMDBdLAo+ICAgICAgwqAgwqAgwqBbVEFSR0VUX0lNR19CQVNFX0xET1BUPSItV2wsLS1pbWFn
ZS1iYXNlIl0sCj4gICAgIC0tIAo+ICAgICAyLjUzLjAKPiAKPiAKPiAgICAgX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KPiAgICAgR3J1Yi1kZXZlbCBtYWls
aW5nIGxpc3QKPiAgICAgR3J1Yi1kZXZlbEBnbnUub3JnIDxtYWlsdG86R3J1Yi1kZXZlbEBnbnUu
b3JnPgo+ICAgICBodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRl
dmVsIDxodHRwczovLwo+ICAgICBsaXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1k
ZXZlbD4KPiAKPiAKPiBfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fXwo+IEdydWItZGV2ZWwgbWFpbGluZyBsaXN0Cj4gR3J1Yi1kZXZlbEBnbnUub3JnCj4gaHR0
cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAoKCl9fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGlu
ZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9s
aXN0aW5mby9ncnViLWRldmVsCg==
