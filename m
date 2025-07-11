Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 18C6CC83F17
	for <grub-devel@archiver.kernel.org>; Fri, 11 Jul 2025 02:21:19 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1ua3Nj-000160-Qw; Thu, 10 Jul 2025 22:21:00 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1ua3NW-00014D-Ci
 for grub-devel@gnu.org; Thu, 10 Jul 2025 22:20:49 -0400
Received: from mail-wm1-x332.google.com ([2a00:1450:4864:20::332])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1ua3NU-0008WK-17
 for grub-devel@gnu.org; Thu, 10 Jul 2025 22:20:46 -0400
Received: by mail-wm1-x332.google.com with SMTP id
 5b1f17b1804b1-453634d8609so9810925e9.3
 for <grub-devel@gnu.org>; Thu, 10 Jul 2025 19:20:43 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1752200440; x=1752805240; darn=gnu.org;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :mime-version:references:message-id:subject:cc:to:from:date:from:to
 :cc:subject:date:message-id:reply-to;
 bh=56c2BvwuLcKYF3e0SPJHSpUCh3cQd5XrpQvpP+TOApA=;
 b=NhaHsbCU41DftCWNckJSZwudMtl14WQ8Yq9hGPH06mdK2qv48UFz7PMK2kcXOFLv2X
 QHZboXfkIazTNveiDLJppishahJTOEJ5tCvzZcC1wkvc89+qDokp5nS+l8tB4WDlbYbi
 Od7S7chGyaNsC+e178kgjOKPK4C3gir77Hve/6HhYbbAH1QO+ZbJRh7GABeulx5OTKAK
 3tPd1HslYlfMf9g8M1oYV91hrLDIoFXPBmrJqrK8U6ws442pyqZrEaby3NL/8jfhKhSH
 euSbl8obg/GGREK9K+38iXsrASg5z8vihE01mVB62PiAp6yzeOwCL4w64uutEcpoVI+M
 g7NQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1752200440; x=1752805240;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :mime-version:references:message-id:subject:cc:to:from:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=56c2BvwuLcKYF3e0SPJHSpUCh3cQd5XrpQvpP+TOApA=;
 b=Hq7CbD8zTulOUYfnhj3796o4AZJv9O2hiSyrFKFbfqSfLUAWaC6jRWz6HFPtUZegwQ
 gRhPahZEtdtLBWCXaItVCNEN3MtveUhYjVYeMf5mamNLCUQEEHw/OwN6SqK37R8UMeuC
 L8KTsRKQP0umxNtaCkQwbMeDLgm0AplPIJpF4cN28CkX0jN5Jqwat0VlY6XxVtB1tBtN
 fWz7i98J76v08SYGt9Q0G5azTsaL6g1hrCnx3WfUdnkgrRa2ZzomuzJzFEthDVeqTbhx
 yPJKijRo0YlTuu+/ZGwXJIpSqgOJcttANYKWcGPBpPWfT0PiJ5x4T2LtdNESFpKODHUV
 yOUg==
X-Gm-Message-State: AOJu0YxIfWPMqiPNcykBJYz4K3Nk7iEex01PEORFDEZPaCxs2nWjp8az
 c+kAyp/g5A3aeVipskKLpSbHluHuKydEwd9wtd8IxVjSA0QfTXDHX45POePUdikSkoY=
X-Gm-Gg: ASbGncsMvLA0LRcuV2D2Lmk5y8Q0vS6o9VnuhOSu+ugKReVowvIESUWHA/9kDemIiUz
 yiUYwwQIoW/UhbiBBoNF13JjvJPMQNwDqPhWmb8dO0/gdP7aKa2twUh0Lph8Ni2wD3629W6ZeNP
 ++5Kpqz4j+/RjkQsXPhjLtBEAIJ/brknDUrSKJgOVP45cdshNAdDb24mfLgj9wexdAYQT0NfEvW
 sXEAant/SnBuH3fM08ShPE/nmqAEXIrfo3cvSq84az4ndBD299zLLShngwBvarq5YcQGHmLKh0o
 78IbomVOImyiTHRR9tFmGeMlEt1ZiS1s2OKA09hZiT9fqws3Of8pvNEY+IyBSNVZM0xavN7H0u1
 2/QPYRRLdm+wmpbMfiq5kkuMtGD9nnuvjq15l5laTJglBbjVKVQ+MBg==
X-Google-Smtp-Source: AGHT+IHnad+qjiQYKwoWQ80EZ51hPGw6KK+MKyonnlnY35VYZoe1KLyk83QbwzNFxoai5oabSXMubg==
X-Received: by 2002:a5d:5f53:0:b0:3a8:3105:1d49 with SMTP id
 ffacd0b85a97d-3b5f358574fmr439494f8f.45.1752200440402; 
 Thu, 10 Jul 2025 19:20:40 -0700 (PDT)
Received: from GaryLaptop (111-240-155-109.dynamic-ip.hinet.net.
 [111.240.155.109]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-31c3e973e8dsm3743945a91.17.2025.07.10.19.20.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Jul 2025 19:20:39 -0700 (PDT)
Date: Fri, 11 Jul 2025 10:20:35 +0800
To: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
Subject: Re: [PATCH 2/7] tss2: Introduce grub_tcg2_cap_pcr()
Message-ID: <rvlsfpm22hqlxpvy3av6hs4l24m2tuo5bafxmwcrwbqx3aeult@fq776g5zfxdf>
References: <20250708083135.14809-1-glin@suse.com>
 <20250708083135.14809-3-glin@suse.com>
 <E73AE952-5E3C-4388-AB85-A136AE6D66B3@linux.ibm.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <E73AE952-5E3C-4388-AB85-A136AE6D66B3@linux.ibm.com>
Received-SPF: pass client-ip=2a00:1450:4864:20::332;
 envelope-from=glin@suse.com; helo=mail-wm1-x332.google.com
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
From: Gary Lin via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Gary Lin <glin@suse.com>, The development of GNU GRUB <grub-devel@gnu.org>,
 Daniel Kiper <daniel.kiper@oracle.com>, mchang@suse.com,
 patrick.colp@oracle.com, Stefan Berger <stefanb@linux.ibm.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gVGh1LCBKdWwgMTAsIDIwMjUgYXQgMDg6Mzk6MTFQTSArMDUzMCwgU3VkaGFrYXIgS3VwcHVz
YW15IHdyb3RlOgo+IAo+IAo+ID4gT24gOCBKdWwgMjAyNSwgYXQgMjowMeKAr1BNLCBHYXJ5IExp
biB2aWEgR3J1Yi1kZXZlbCA8Z3J1Yi1kZXZlbEBnbnUub3JnPiB3cm90ZToKPiA+IAo+ID4gVGhp
cyBjb21taXQgaW50cm9kdWNlcyB0aGUgZGVmaW5pdGlvbiBvZiBncnViX3RjZzJfY2FwX3Bjcigp
LCBhIG5ldwo+ID4gZnVuY3Rpb24gZGVzaWduZWQgdG8gZW5oYW5jZSB0aGUgc2VjdXJpdHkgb2Yg
c2VhbGVkIGtleXMuIEl0cyBwcmltYXJ5Cj4gPiBwdXJwb3NlIGlzIHRvICJjYXAiIGEgc3BlY2lm
aWMgUENSIGJ5IGV4dGVuZGluZyBpdCB3aXRoIGEgU0VQQVJBVE9SCj4gPiBldmVudC4gVGhpcyBh
Y3Rpb24gY3J5cHRvZ3JhcGhpY2FsbHkgYWx0ZXJzIHRoZSBQQ1IgdmFsdWUsIG1ha2luZyBpdAo+
ID4gaW1wb3NzaWJsZSB0byB1bnNlYWwgYW55IGtleSB0aGF0IHdhcyBwcmV2aW91c2x5IHNlYWxl
ZCB0byB0aGUgb3JpZ2luYWwKPiA+IFBDUiBzdGF0ZS4gQ29uc2VxdWVudGx5LCB0aGUgc2VhbGVk
IGtleSByZW1haW5zIHByb3RlY3RlZCBhZ2FpbnN0Cj4gPiB1bmF1dGhvcml6ZWQgdW5zZWFsaW5n
IGF0dGVtcHRzIHVudGlsIHRoZSBhc3NvY2lhdGVkIFBDUnMgYXJlIHJlc2V0IHRvCj4gPiB0aGVp
ciBpbml0aWFsIGNvbmZpZ3VyYXRpb24sIHR5cGljYWxseSBvY2N1cnJpbmcgZHVyaW5nIGEgc3Vi
c2VxdWVudAo+ID4gc3lzdGVtIGJvb3QuCj4gPiAKPiA+IFNpZ25lZC1vZmYtYnk6IEdhcnkgTGlu
IDxnbGluQHN1c2UuY29tPgo+ID4gLS0tCj4gPiBncnViLWNvcmUvbGliL3RzczIvdGNnMi5oIHwg
NSArKysrKwo+ID4gMSBmaWxlIGNoYW5nZWQsIDUgaW5zZXJ0aW9ucygrKQo+ID4gCj4gPiBkaWZm
IC0tZ2l0IGEvZ3J1Yi1jb3JlL2xpYi90c3MyL3RjZzIuaCBiL2dydWItY29yZS9saWIvdHNzMi90
Y2cyLmgKPiA+IGluZGV4IDNkMjYzNzNkZC4uYzdlODBkMzU1IDEwMDY0NAo+ID4gLS0tIGEvZ3J1
Yi1jb3JlL2xpYi90c3MyL3RjZzIuaAo+ID4gKysrIGIvZ3J1Yi1jb3JlL2xpYi90c3MyL3RjZzIu
aAo+ID4gQEAgLTIzLDYgKzIzLDggQEAKPiA+ICNpbmNsdWRlIDxncnViL2Vyci5oPgo+ID4gI2lu
Y2x1ZGUgPGdydWIvdHlwZXMuaD4KPiA+IAo+ID4gKyNkZWZpbmUgRVZfU0VQQVJBVE9SIDB4MDQK
PiA+ICsKPiA+IGV4dGVybiBncnViX2Vycl90Cj4gPiBncnViX3RjZzJfZ2V0X21heF9vdXRwdXRf
c2l6ZSAoZ3J1Yl9zaXplX3QgKnNpemUpOwo+ID4gCj4gPiBAQCAtMzIsNCArMzQsNyBAQCBncnVi
X3RjZzJfc3VibWl0X2NvbW1hbmQgKGdydWJfc2l6ZV90IGlucHV0X3NpemUsCj4gPiAJCQkgIGdy
dWJfc2l6ZV90IG91dHB1dF9zaXplLAo+ID4gCQkJICBncnViX3VpbnQ4X3QgKm91dHB1dCk7Cj4g
PiAKPiA+ICtleHRlcm4gZ3J1Yl9lcnJfdAo+ID4gK2dydWJfdGNnMl9jYXBfcGNyIChncnViX3Vp
bnQ4X3QgcGNyKTsKPiA+ICsKPiAKPiBJIHRoaW5rIHRoaXMgcGF0Y2ggc2hvdWxkIGJlIG1lcmdl
ZCB3aXRoIHBhdGNoIHdoaWNoIGRlZmluZSB0aGlzIGZ1bmN0aW9ucy4KPiAKSXQncyBwbGF0Zm9y
bS1zcGVjaWZpYyBhbmQgSSBwcmVmZXIgc2VwYXJhdGUgcGF0Y2hlcyB3aXRoIGltcGxlbWVudGF0
aW9uCmRldGFpbHMgZm9yIGVhY2ggcGxhdGZvcm0uCgpHYXJ5IExpbgoKPiBUaGFua3MsCj4gU3Vk
aGFrYXIKPiAKPiA+ICNlbmRpZiAvKiAhIEdSVUJfVFBNMl9UQ0cyX0hFQURFUiAqLwo+ID4gLS0g
Cj4gPiAyLjQzLjAKPiA+IAo+ID4gCj4gPiBfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fXwo+ID4gR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKPiA+IEdydWItZGV2
ZWxAZ251Lm9yZwo+ID4gaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1
Yi1kZXZlbAo+IAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlz
dHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
