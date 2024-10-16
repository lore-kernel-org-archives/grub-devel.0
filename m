Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 88003D2A536
	for <grub-devel@archiver.kernel.org>; Wed, 16 Oct 2024 17:10:09 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t17Wl-0005YS-Ut; Wed, 16 Oct 2024 13:09:39 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <awilliam@redhat.com>)
 id 1t17Wl-0005YJ-7i
 for grub-devel@gnu.org; Wed, 16 Oct 2024 13:09:39 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <awilliam@redhat.com>)
 id 1t17Wj-0003lC-Cx
 for grub-devel@gnu.org; Wed, 16 Oct 2024 13:09:38 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1729098576;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=Yr0aJuGy7926b2iyAuVgEumxu9lTB80sI30QdE89Yv4=;
 b=S6slZD6Lm7GFDi0vyUltWcwaLnxyhLM3tF54/FmFzsoVrXuarEb9os9UH5CdJlwCl+DyVw
 A4XbrWjtLpyZPZsNCQD/obFg1W/Pdv0EB8kcCYahWuk64mBLbU4ekNMHzcLMW2lAJalBsX
 xNx1xDu681qWy3ydNziQxefYCQcig+s=
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com
 [209.85.214.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-373-LySuXa0DOueQjWeQum-LiA-1; Wed, 16 Oct 2024 13:09:35 -0400
X-MC-Unique: LySuXa0DOueQjWeQum-LiA-1
Received: by mail-pl1-f198.google.com with SMTP id
 d9443c01a7336-205425b7e27so345705ad.0
 for <grub-devel@gnu.org>; Wed, 16 Oct 2024 10:09:34 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1729098572; x=1729703372;
 h=mime-version:user-agent:content-transfer-encoding:date:cc:to:from
 :subject:message-id:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=Yr0aJuGy7926b2iyAuVgEumxu9lTB80sI30QdE89Yv4=;
 b=MDBphd0I+Jh4EkEUnn4+5/gvoYL+Psr1PMX2RoYahtrJKS4q/3EsfY7HRSUo2qxmZZ
 T+DpHTkUu8OW0pkLVKks+0qka7YA9WjOBaxPox7eW+v7CKdMGKnSC/kIR+JJbJQK8bbg
 f5lgIJ4t1MpUOSZ44Al/0ttNgA3zWAkze6Buem6ItCYJDCVdkGxtUZSKvIF0eaCOKSKD
 sRb7yvdM7bhTICSZrEE10mKTAmBlnyAe4pUz26tS5l8q+4kynvLZ/w9w/VNDdZ1pk3iU
 Z0spjUw6eoUIYOPcAE+XcHozGcprfhgg/2hc+PPLVh39I/dR0JI7C5cFwlOjn25Tlbx6
 3qSA==
X-Gm-Message-State: AOJu0YwLGnIMGTl9Bi7qqdoeuM5gcEER+XzSpFxViAV4n4K6o0/fxdHg
 5MnQX8vjGe5GLA0Gkd3boiZ4274dJICUvTtmwG+h677snA8tcVf6lflqtjow7uSfh4CcmdiSa1f
 N4IqqmzqmNuC2tojyJhssjiXNqjk1RLaBHIU/dNpZ/jgfrKr3lk/Y4A6O15hNQ34txOJxmrXytV
 DSYNF873w6D/hjbVj74PlzZGvQBoA++Ec=
X-Received: by 2002:a17:902:dacf:b0:20c:b090:c87 with SMTP id
 d9443c01a7336-20cbb1a9856mr204718975ad.29.1729098572171; 
 Wed, 16 Oct 2024 10:09:32 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IH1hcJaPL9BPgKJlo7ZdTO6eBARKJ4iQTCS+s4DHxKMybjUrmFsXfcYz7Xu9Bf8A915785tKA==
X-Received: by 2002:a17:902:dacf:b0:20c:b090:c87 with SMTP id
 d9443c01a7336-20cbb1a9856mr204718575ad.29.1729098571680; 
 Wed, 16 Oct 2024 10:09:31 -0700 (PDT)
Received: from xps13a.happyassassin.net
 ([2001:569:5047:5b00:18cf:83e:e5b7:f45b])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-20d1805b088sm31009095ad.251.2024.10.16.10.09.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Oct 2024 10:09:31 -0700 (PDT)
Message-ID: <7b48fa69551a4819c2e174dd5a8da532c70399fe.camel@redhat.com>
Subject: [PATCH v2] Re-order grub_serial_find to fix default to com0 on some
 platforms
From: Adam Williamson <awilliam@redhat.com>
To: grub-devel@gnu.org
Cc: benh@kernel.crashing.org, nfrayer@redhat.com
Date: Wed, 16 Oct 2024 10:09:30 -0700
User-Agent: Evolution 3.54.0 (3.54.0-1.fc41)
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Received-SPF: pass client-ip=170.10.129.124; envelope-from=awilliam@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.038,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

N2IxOTJlYzRjIHJlamlnZ2VkIHRoZSBzZXJpYWwgcG9ydCBkZXRlY3Rpb24gY29kZSB3aGVuIG5v
IHBvcnQKaXMgZXhwbGljaXRseSBzcGVjaWZpZWQuIEJlZm9yZSA3YjE5MmVjNGMgd2UgZGlkCmdy
dWJfc2VyaWFsX2ZpbmQgKCJjb20wIikgaW4gdGhpcyBjYXNlLCB3aGljaCBvbiAqYW55KiBwbGF0
Zm9ybQp3b3VsZCByZXR1cm4gYSBwb3J0IGNhbGxlZCAiY29tMCIgaWYgb25lIHdhcyBmb3VuZC4g
N2IxOTJlYzRjCmNoYW5nZWQgdGhpcyBzbyB3ZSBkbyBncnViX3NlcmlhbF9maW5kICgiYXV0byIp
LCBhbmQgYWRkZWQgYQpibG9jayB0byBoYW5kbGUgdGhlICJhdXRvIiBzdHJpbmcgd2hpY2ggdHJp
ZXMgdG8gZGV0ZWN0IGEgcG9ydApmcm9tIHRoZSBTUENSIGJ5IGNhbGxpbmcgZ3J1Yl9uczgyNTBf
c3Bjcl9pbml0ICgpLCB0aGVuIGZhbGxzCnRocm91Z2ggdG8gY29tMCBpZiB0aGF0IGRvZXNuJ3Qg
d29yay4KCkhvd2V2ZXIsIHRoYXQgYmxvY2sgd2FzIHBsYWNlZCBzdWNoIHRoYXQgaXQgd2FzIHdy
YXBwZWQgaW4gdHdvCmlmZGVmcyB0aGF0IGxpbWl0IGl0cyBzY29wZS4gVGhpcyBtZWFucyB0aGF0
IHdlIHdvdWxkIG5vIGxvbmdlcgpkZWZhdWx0IHRvIGNvbTAgdW5sZXNzIHRoZSByZXF1aXJlbWVu
dHMgb2YgKmJvdGgqIGlmZGVmcyBhcmUgbWV0LgoKVG8gZml4IHRoaXMsIG1vdmUgdGhlIGhhbmRs
aW5nIG9mICJhdXRvIiB1cCB0byBoYXBwZW4gZmlyc3QsCmJlZm9yZSB0aGUgaWZkZWYgYXJvdW5k
ICJwb3J0IiBoYW5kbGluZyBraWNrcyBpbi4gSWYgd2UgZG9uJ3QKZmluZCBhbiBTUENSLCBjaGFu
Z2UgdGhlIG5hbWUgdG8gImNvbTAiLCBzbyBpdCB3aWxsIGJlIGhhbmRsZWQKYnkgdGhlIGV4aXN0
aW5nICJleGFjdCBtYXRjaCBieSBuYW1lIiBibG9jayB0aGF0IGNvbWVzIG5leHQsCmp1c3QgYXMg
aXQgd2FzIGJlZm9yZSA3YjE5MmVjNGMuIEluIHRoZSBoYW5kbGluZyBvZiAiYXV0byIsIGhhdmUK
dGhlIGlmZGVmIHRoYXQgaXMgbWVhbnQgdG8gYmxvY2sgZ3J1Yl9uczgyNTBfc3Bjcl9pbml0IG9u
CmluYXBwcm9wcmlhdGUgcGxhdGZvcm1zICpvbmx5KiB3cmFwIHRoYXQgY2FsbCwgbm90ICphbHNv
KiB3cmFwCnRoZSBmYWxsYmFjayB0byBjb20wLgoKU2lnbmVkLW9mZi1ieTogQWRhbSBXaWxsaWFt
c29uIDxhd2lsbGlhbUByZWRoYXQuY29tPgoKZGlmZiAtLWdpdCBhL2dydWItY29yZS90ZXJtL3Nl
cmlhbC5jIGIvZ3J1Yi1jb3JlL3Rlcm0vc2VyaWFsLmMKaW5kZXggODI2MGRjYjdhLi44ZjM3YWZk
NWMgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS90ZXJtL3NlcmlhbC5jCisrKyBiL2dydWItY29yZS90
ZXJtL3NlcmlhbC5jCkBAIC0xNDUsOCArMTQ1LDIwIEBAIGdydWJfc2VyaWFsX2ZpbmQgKGNvbnN0
IGNoYXIgKm5hbWUpCiB7CiAgIHN0cnVjdCBncnViX3NlcmlhbF9wb3J0ICpwb3J0OwogCisgIGlm
IChncnViX3N0cmNtcCAobmFtZSwgImF1dG8iKSA9PSAwKQorICAgIHsKKyNpZiAoZGVmaW5lZChf
X2kzODZfXykgfHwgZGVmaW5lZChfX3g4Nl82NF9fKSkgJiYgIWRlZmluZWQoR1JVQl9NQUNISU5F
X0lFRUUxMjc1KSAmJiAhZGVmaW5lZChHUlVCX01BQ0hJTkVfUUVNVSkKKyAgICAgIC8qIExvb2sg
Zm9yIGFuIFNQQ1IgaWYgYW55LiBJZiBub3QsIGRlZmF1bHQgdG8gY29tMC4gKi8KKyAgICAgIHBv
cnQgPSBncnViX25zODI1MF9zcGNyX2luaXQgKCk7CisgICAgICBpZiAocG9ydCAhPSBOVUxMKQor
ICAgICAgICByZXR1cm4gcG9ydDsKKyNlbmRpZgorICAgICAgLyogTGVnYWN5IGRlZmF1bHQsIHdp
bGwgYmUgaGFuZGxlZCBieSBuZXh0IHN0ZXAgKi8KKyAgICAgIG5hbWUgPSAiY29tMCI7CisgICAg
fQorCiAgIC8qCi0gICAqIEZpcnN0IGxvb2sgZm9yIGFuIGV4YWN0IG1hdGNoIGJ5IG5hbWUsIHRo
aXMgd2lsbCB0YWtlIGNhcmUgb2YKKyAgICogTG9vayBmb3IgYW4gZXhhY3QgbWF0Y2ggYnkgbmFt
ZSwgdGhpcyB3aWxsIHRha2UgY2FyZSBvZgogICAgKiB0aGluZ3MgbGlrZSAiY29tMCIgd2hpY2gg
aGF2ZSBhbHJlYWR5IGJlZW4gY3JlYXRlZCBhbmQgdGhhdAogICAgKiB0aGlzIGZ1bmN0aW9uIGNh
bm5vdCByZS1jcmVhdGUuCiAgICAqLwpAQCAtMjA5LDE5ICsyMjEsNiBAQCBncnViX3NlcmlhbF9m
aW5kIChjb25zdCBjaGFyICpuYW1lKQogICAgICAgaWYgKHBvcnQgIT0gTlVMTCkKICAgICAgICAg
cmV0dXJuIHBvcnQ7CiAgICAgfQotCi0jaWYgKGRlZmluZWQoX19pMzg2X18pIHx8IGRlZmluZWQo
X194ODZfNjRfXykpICYmICFkZWZpbmVkKEdSVUJfTUFDSElORV9JRUVFMTI3NSkgJiYgIWRlZmlu
ZWQoR1JVQl9NQUNISU5FX1FFTVUpCi0gIGlmIChncnViX3N0cmNtcCAobmFtZSwgImF1dG8iKSA9
PSAwKQotICAgIHsKLSAgICAgIC8qIExvb2sgZm9yIGFuIFNQQ1IgaWYgYW55LiBJZiBub3QsIGRl
ZmF1bHQgdG8gY29tMC4gKi8KLSAgICAgIHBvcnQgPSBncnViX25zODI1MF9zcGNyX2luaXQgKCk7
Ci0gICAgICBpZiAocG9ydCAhPSBOVUxMKQotICAgICAgICByZXR1cm4gcG9ydDsKLSAgICAgIEZP
Ul9TRVJJQUxfUE9SVFMgKHBvcnQpCi0gICAgICAgIGlmIChncnViX3N0cmNtcCAocG9ydC0+bmFt
ZSwgImNvbTAiKSA9PSAwKQotICAgICAgICAgIHJldHVybiBwb3J0OwotICAgIH0KLSNlbmRpZgog
I2VuZGlmCiAKICNpZmRlZiBHUlVCX01BQ0hJTkVfSUVFRTEyNzUKLS0gCkFkYW0gV2lsbGlhbXNv
biAoaGUvaGltL2hpcykKRmVkb3JhIFFBCkZlZG9yYSBDaGF0OiBAYWRhbXdpbGw6ZmVkb3JhLmlt
IHwgTWFzdG9kb246IEBhZGFtd0Bmb3NzdG9kb24ub3JnCmh0dHBzOi8vd3d3LmhhcHB5YXNzYXNz
aW4ubmV0CgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18K
R3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMu
Z251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
