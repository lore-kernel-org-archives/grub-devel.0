Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 8D073C3600B
	for <grub-devel@archiver.kernel.org>; Thu, 27 Mar 2025 19:50:35 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1txtF2-0007e6-Fp; Thu, 27 Mar 2025 15:50:18 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sandeen@redhat.com>)
 id 1txtEu-0007ax-9n
 for grub-devel@gnu.org; Thu, 27 Mar 2025 15:50:08 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sandeen@redhat.com>)
 id 1txtEr-0006Hp-0g
 for grub-devel@gnu.org; Thu, 27 Mar 2025 15:50:07 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1743105003;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=t8in9XTDiS1T5+D3V4IV9TmAj6q98zp/LnP64cTAWaQ=;
 b=EsS/nUBkZIbHOdbpcJm/AZCte+2FE1I2cRC1Vm9Z6VxigHKlRAH1wa/4m54pb2J1q/fBwY
 ZvWWxcfs7HmP+ngdhY4p2v8Ga5Fp2cLVt1kUw5eQ3G+qgq0MP1dXk7UQZO2H/CwSk8Wgw4
 KMEmshX87Q4i4ShIyG8sR41JlSa/r3Y=
Received: from mail-il1-f199.google.com (mail-il1-f199.google.com
 [209.85.166.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-662-ygvpQeQkNwCzwpt0_K4k_A-1; Thu, 27 Mar 2025 15:48:16 -0400
X-MC-Unique: ygvpQeQkNwCzwpt0_K4k_A-1
X-Mimecast-MFC-AGG-ID: ygvpQeQkNwCzwpt0_K4k_A_1743104895
Received: by mail-il1-f199.google.com with SMTP id
 e9e14a558f8ab-3d2b3a2f2d4so21986245ab.0
 for <grub-devel@gnu.org>; Thu, 27 Mar 2025 12:48:15 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1743104895; x=1743709695;
 h=content-transfer-encoding:in-reply-to:content-language:references
 :cc:to:from:subject:user-agent:mime-version:date:message-id
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=t8in9XTDiS1T5+D3V4IV9TmAj6q98zp/LnP64cTAWaQ=;
 b=TBmgfFw9Ouek664D1GcXg8+0MYSAcJaesJqYHTzNHnMI4u1+tDLQKRyfJOi08Y/Gc6
 EEq6zXl5xsiORjiW+3v2zULNE4AGhu34BJr1TtHSdvcO6QTlFynXVxBSeeYq1kZj9+wi
 XGmkSJ7jdRbvtdJHTr4+rbe7K52O3MTe8S2S4d2HjcYbIr0iAHWxWVYb2vheKbCYBDIj
 HMFFoPjictR3SOrMOjabe6a5bxkhTryoRP2k/5kO18eWAwJfeHXxOweregz8UX2S5C5K
 sP7fMSn019pspUf/Cq31s9qzBluOETRxFjgeNxJSZe2jPwFyLe2wcUmmGhTKS9UwoLCQ
 15Ow==
X-Gm-Message-State: AOJu0Yy+alW4RtJwbmzksk0KMoSFLa+i3x7jXi2XYw7VSWqbhZIkm8CW
 GLAMqQT9pAAl0G69P7YiPOQo1JYsSjanSD1f2so8VZljHCUD7WbK1BH75kNmolMcbzGFDSa47n/
 Goyg41jzFuW1DbVwy4i3np3B9Pz3z91BiLb65eD16tZBKNBMt/ql1P49Ar+PuyCcmstaPkJpcXw
 CDASC2VtfsLTJ+iIh/jivrNkWfErKcmhv/0A==
X-Gm-Gg: ASbGncu+yE1ArAvgAOaj2ldzNaslSigytLVnx48INcZsZeFMDfgAJtkNHdhEsNiTmHK
 EuLfAgG2uTQDvq0PS1lkG6UAFxno0uJ3H3ImUl+RvdiF2e6uu0sb5B3eTmhFfMLkYLRD/KxHJM7
 iIJCiPC8g1yATzfej5NcUKXlkxImQWQf5qq1YZFeqdBBzD9+knYSAQRhaUyMh/lsRP6IJpZhpdV
 +kZMXGKfySSYc/r6rDLuYF6VfYczY2d1m61DfWbHtWCoDtXzLf9aqA/kNHua75Erq4ed1ZneWlU
 beetQk1MugjUlDbXhjznB4Xt
X-Received: by 2002:a05:6e02:380a:b0:3d4:6e2f:b487 with SMTP id
 e9e14a558f8ab-3d5cccea2e4mr52709335ab.0.1743104895025; 
 Thu, 27 Mar 2025 12:48:15 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IEoHcB3M7o2YCDQGN2iIeFZYbtSDZ4kHmP2SUJhtwrCAxd9qWOlChrZ2r66oBxRyBZrLkDA+w==
X-Received: by 2002:a05:6e02:380a:b0:3d4:6e2f:b487 with SMTP id
 e9e14a558f8ab-3d5cccea2e4mr52709185ab.0.1743104894540; 
 Thu, 27 Mar 2025 12:48:14 -0700 (PDT)
Received: from [10.0.0.176] ([65.128.108.16]) by smtp.gmail.com with ESMTPSA id
 e9e14a558f8ab-3d5d5ae9eb0sm860535ab.57.2025.03.27.12.48.12
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 27 Mar 2025 12:48:14 -0700 (PDT)
Message-ID: <0e47cb04-542c-460a-a5b9-e9b0f3ef6c1f@redhat.com>
Date: Thu, 27 Mar 2025 14:48:11 -0500
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH GRUB] fs/xfs: fix large extent counters incompat feature
 support
To: grub-devel@gnu.org
References: <985816b8-35e6-4083-994f-ec9138bd35d2@redhat.com>
In-Reply-To: <985816b8-35e6-4083-994f-ec9138bd35d2@redhat.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: vsBiJJ0FbHY3ZtHLpDINu-d6vctLfBSXvyQ3134i3JM_1743104895
X-Mimecast-Originator: redhat.com
Content-Language: en-US
Received-SPF: pass client-ip=170.10.129.124; envelope-from=sandeen@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
From: Eric Sandeen via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Eric Sandeen <sandeen@redhat.com>,
 "linux-xfs@vger.kernel.org" <linux-xfs@vger.kernel.org>,
 Anthony Iliopoulos <ailiop@suse.com>, Marta Lewandowska <mlewando@redhat.com>,
 Jon DeVree <nuxi@vault24.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

R3J1YiBmb2xrcywgcGluZyBvbiB0aGlzPyBJdCBoYXMgMiByZXZpZXdzIGFuZCB0ZXN0aW5nIGJ1
dCBJIGRvbid0IHNlZSBpdAptZXJnZWQgeWV0LgoKVGhhbmtzLAotRXJpYwoKT24gMTIvNC8yNCA3
OjUwIEFNLCBFcmljIFNhbmRlZW4gd3JvdGU6Cj4gV2hlbiBsYXJnZSBleHRlbnQgY291bnRlciAv
IE5SRVhUNjQgc3VwcG9ydCB3YXMgYWRkZWQgdG8gZ3J1YiwgaXQgbWlzc2VkCj4gYSBjb3VwbGUg
b2YgZGlyZWN0IHJlYWRzIG9mIG5leHRlbnRzIHdoaWNoIG5lZWQgdG8gYmUgY2hhbmdlZCB0byB0
aGUgbmV3Cj4gTlJFWFQ2NC1hd2FyZSBoZWxwZXIgYXMgd2VsbC4gV2l0aG91dCB0aGlzLCB3ZSds
bCBoYXZlIG1pcy1yZWFkcyBvZiBzb21lCj4gZGlyZWN0b3JpZXMgd2l0aCB0aGlzIGZlYXR1cmUg
ZW5hYmxlZC4KPiAKPiAoVGhlIGxhcmdlIGV4dGVudCBjb3VudGVyIGZpeCBsaWtlbHkgcmFjZWQg
b24gbWVyZ2Ugd2l0aAo+IDA3MzE4ZWU3ZSAoImZzL3hmczogRml4IFhGUyBkaXJlY3RvcnkgZXh0
ZW50IHBhcnNpbmciKSB3aGljaCBhZGRlZCB0aGUgbmV3Cj4gZGlyZWN0IG5leHRlbnRzIHJlYWRz
IGp1c3QgcHJpb3IsIGNhdXNpbmcgdGhpcyBpc3N1ZS4pCj4gCj4gRml4ZXM6IGFhN2MxMzIyNjcx
ZSAoImZzL3hmczogQWRkIGxhcmdlIGV4dGVudCBjb3VudGVycyBpbmNvbXBhdCBmZWF0dXJlIHN1
cHBvcnQiKQo+IFNpZ25lZC1vZmYtYnk6IEVyaWMgU2FuZGVlbiA8c2FuZGVlbkByZWRoYXQuY29t
Pgo+IC0tLQo+IAo+IGRpZmYgLS1naXQgYS9ncnViLWNvcmUvZnMveGZzLmMgYi9ncnViLWNvcmUv
ZnMveGZzLmMKPiBpbmRleCA4ZTAyYWI0YTMuLjkyMDQ2ZjliZCAxMDA2NDQKPiAtLS0gYS9ncnVi
LWNvcmUvZnMveGZzLmMKPiArKysgYi9ncnViLWNvcmUvZnMveGZzLmMKPiBAQCAtOTI2LDcgKzky
Niw3IEBAIGdydWJfeGZzX2l0ZXJhdGVfZGlyIChncnViX2ZzaGVscF9ub2RlX3QgZGlyLAo+ICAJ
ICAgICAqIExlYWYgYW5kIHRhaWwgaW5mb3JtYXRpb24gYXJlIG9ubHkgaW4gdGhlIGRhdGEgYmxv
Y2sgaWYgdGhlIG51bWJlcgo+ICAJICAgICAqIG9mIGV4dGVudHMgaXMgMS4KPiAgCSAgICAgKi8K
PiAtCSAgICBpZiAoZGlyLT5pbm9kZS5uZXh0ZW50cyA9PSBncnViX2NwdV90b19iZTMyX2NvbXBp
bGVfdGltZSAoMSkpCj4gKwkgICAgaWYgKGdydWJfeGZzX2dldF9pbm9kZV9uZXh0ZW50cygmZGly
LT5pbm9kZSkgPT0gMSkKPiAgCSAgICAgIHsKPiAgCQlzdHJ1Y3QgZ3J1Yl94ZnNfZGlyYmxvY2tf
dGFpbCAqdGFpbCA9IGdydWJfeGZzX2Rpcl90YWlsIChkaXItPmRhdGEsIGRpcmJsb2NrKTsKPiAg
Cj4gQEAgLTk4MCw3ICs5ODAsNyBAQCBncnViX3hmc19pdGVyYXRlX2RpciAoZ3J1Yl9mc2hlbHBf
bm9kZV90IGRpciwKPiAgCQkgKiBUaGUgZXhwZWN0ZWQgbnVtYmVyIG9mIGRpcmVjdG9yeSBlbnRy
aWVzIGlzIG9ubHkgdHJhY2tlZCBmb3IgdGhlCj4gIAkJICogc2luZ2xlIGV4dGVudCBjYXNlLgo+
ICAJCSAqLwo+IC0JCWlmIChkaXItPmlub2RlLm5leHRlbnRzID09IGdydWJfY3B1X3RvX2JlMzJf
Y29tcGlsZV90aW1lICgxKSkKPiArCQlpZiAoZ3J1Yl94ZnNfZ2V0X2lub2RlX25leHRlbnRzKCZk
aXItPmlub2RlKSA9PSAxKQo+ICAJCSAgewo+ICAJCSAgICAvKiBDaGVjayBpZiBsYXN0IGRpcmVu
dHJ5IGluIHRoaXMgYmxvY2sgaXMgcmVhY2hlZC4gKi8KPiAgCQkgICAgZW50cmllcy0tOwo+IAo+
IAoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWIt
ZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5v
cmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
