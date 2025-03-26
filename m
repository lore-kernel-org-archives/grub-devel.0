Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 41E52C3600D
	for <grub-devel@archiver.kernel.org>; Wed, 26 Mar 2025 01:47:17 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1txFr9-00033Z-0e; Tue, 25 Mar 2025 21:46:59 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1txFr6-00033I-Oc
 for grub-devel@gnu.org; Tue, 25 Mar 2025 21:46:56 -0400
Received: from mail-wr1-x431.google.com ([2a00:1450:4864:20::431])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1txFr3-0002Yo-Nc
 for grub-devel@gnu.org; Tue, 25 Mar 2025 21:46:56 -0400
Received: by mail-wr1-x431.google.com with SMTP id
 ffacd0b85a97d-3913fdd003bso209571f8f.1
 for <grub-devel@gnu.org>; Tue, 25 Mar 2025 18:46:52 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1742953611; x=1743558411; darn=gnu.org;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to;
 bh=98iE5CFAVwfXbmYdRXQGKq8yEHX8mDEuhFG9vXRBQM0=;
 b=Zj1TWWtGfTApZOYBkvyjZLvS0TaeVv9fawCYXrCIvaBT+tevSL1gb620q0jINdr+Os
 6Hi0z338CJ9vTwMuNfa/IwDrBOoA52bvxBYH0is20xWaSR1ztUC24ItxbO2xz/RXBOxt
 8oATxY4qG16qprdPhGW1HToWzT90kaNArvUIcN57tMh3xt6aRtMWdBHyo/GbkdYmQSK5
 aO+iftnu9INE+vhvXWFF1vicq3lOzCwnU+xDIm62Iv/LZ4MYn3LZzj0T2fGiX0ROu+T8
 pt3uCslGhmkYyi51wL7HzPopzmErbRegim/5NTSai1BPA80pkmR+zOVNtRUJ3pin9XJ9
 O7rg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1742953611; x=1743558411;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=98iE5CFAVwfXbmYdRXQGKq8yEHX8mDEuhFG9vXRBQM0=;
 b=SkCG5Ks3jb8Q5QC0eGAeUjRLmuLAPFPHFKJizOWpVQd1TX5xiTbH3Fgg/Hb2qn8xje
 LHxnJOJfDtfjcoqkciTLMzYre//sXS0u4T233iVeA7IywiUvA4E7rOZiWvCL+tT+kgB+
 3GEx6my+UFSL/Flthef3QZ0v/JYfwEY42pT+Xadd/qCXh5PsvDkXVbZZy0I0NAK53/ip
 5V794pdGRDVbifS5FifPzdGm4ZIyFtvL7I12M78UBK0B6AzXMNE3iDlSdQ7GNtbUC8Xo
 NePgaAasXLIH6JZyDdjRmXFXJpoD/BTfcyUFEeCR+L39dbfDXCQHyDz2fKIHRFOQA019
 OEXQ==
X-Gm-Message-State: AOJu0YwDtJtxKFMP3lj4yt8/otrNKkZkMlNFcsaylrYnx7/4VQTih+9Y
 gWzKdOUIRg4iyCqvIpEY6oUEiZP+0NiIAFAzv8hP3m5g55wQeuHLapafX+XR4B0=
X-Gm-Gg: ASbGncvPRhq8aXhxe5kdUTUk4JmpbX8P5FfnAWGOPKcmqvI3yCdXSlqZ4XApiSJIc8T
 UR1bvpayP3qU0jxcEwF8fyPxjp81UYPZF0NwERkmoeX0UIe3DCNHVKjrOA9xeZ+v3LbxUNED69d
 905U2VhPuDzKcqx2D38KPmi1E7VPjDKqyMJxqusEs4HFE7HswGgzNOol6fItRb8EVnqP0QStPBv
 0lWkgCRIJTu6Slc8qz2igc32JkYUYUjEn4dzSxUXRsJNQvWOIOV7JTP4sALl/bvM19GTFbPl8p0
 eBOk+5HFoyfX/jsE8PE4AT+HsOTMqzryvJWTnZMPHdtw9hbPBOzVB/SjVh+6y2q7XdPLEHeRIbd
 6TtnFzwRL
X-Google-Smtp-Source: AGHT+IHvEOomHNBdINUPevJ3zkkMvsP9WFYy1CTI62WHQmW58pjnqbalG3qwd+RSpeXNFKqG0opFEA==
X-Received: by 2002:a05:6000:2a8:b0:390:f0ff:2c10 with SMTP id
 ffacd0b85a97d-39acc46dc9dmr1412437f8f.19.1742953611479; 
 Tue, 25 Mar 2025 18:46:51 -0700 (PDT)
Received: from GaryLaptop (111-240-132-80.dynamic-ip.hinet.net.
 [111.240.132.80]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-227811bd195sm97604895ad.132.2025.03.25.18.46.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 25 Mar 2025 18:46:50 -0700 (PDT)
Date: Wed, 26 Mar 2025 09:46:45 +0800
To: Daniel Kiper <daniel.kiper@oracle.com>
Subject: Re: [PATCH v3 05/10] tss2: Add TPM 2.0 NV index commands
Message-ID: <3gysafzzrkqs5dr6fxa4e745vyt6o2yat6bv22dyaxvo2nhzmk@2z64nveu7a5y>
References: <20250113030713.2119-1-glin@suse.com>
 <20250113030713.2119-6-glin@suse.com>
 <Z+LNx6k6hl28bPyq@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <Z+LNx6k6hl28bPyq@tomti.i.net-space.pl>
Received-SPF: pass client-ip=2a00:1450:4864:20::431;
 envelope-from=glin@suse.com; helo=mail-wr1-x431.google.com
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
 mchang@suse.com, patrick.colp@oracle.com,
 Stefan Berger <stefanb@linux.ibm.com>, jejb@linux.ibm.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gVHVlLCBNYXIgMjUsIDIwMjUgYXQgMDQ6Mzc6NDNQTSArMDEwMCwgRGFuaWVsIEtpcGVyIHdy
b3RlOgo+IE9uIE1vbiwgSmFuIDEzLCAyMDI1IGF0IDExOjA3OjA4QU0gKzA4MDAsIEdhcnkgTGlu
IHdyb3RlOgo+ID4gVGhlIGZvbGxvd2luZyBUUE0gMi4wIGNvbW1hbmRzIGFyZSBpbnRyb2R1Y2Vk
IHRvIHRzczIgdG8gYWNjZXNzIHRoZQo+ID4gVFBNIG5vbi12b2xhdGlsZSBtZW1vcnkgYXNzb2Np
YXRlZCB3aXRoIHRoZSBOViBpbmRleCBoYW5kbGVzLgo+ID4KPiA+IC0gVFBNMl9OVl9EZWZpbmVT
cGFjZQo+ID4gLSBUUE0yX05WX1VuZGVmaW5lU3BhY2UKPiA+IC0gVFBNMl9OVl9SZWFkUHVibGlj
Cj4gPiAtIFRQTTJfTlZfUmVhZAo+ID4gLSBUUE0yX05WX1dyaXRlCj4gPgo+ID4gVGhlIHJlbGF0
ZWQgbWFyc2hhbC91bm1hcnNoYWwgZnVuY3Rpb25zIGFyZSBhbHNvIGludHJvZHVjZWQuCj4gPgo+
ID4gU2lnbmVkLW9mZi1ieTogR2FyeSBMaW4gPGdsaW5Ac3VzZS5jb20+Cj4gPiBSZXZpZXdlZC1i
eTogU3RlZmFuIEJlcmdlciA8c3RlZmFuYkBsaW51eC5pYm0uY29tPgo+IAo+IFJldmlld2VkLWJ5
OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5raXBlckBvcmFjbGUuY29tPiBleGNlcHQgb25lIG5pdCBi
ZWxvdy4uLgo+IAo+ID4gZGlmZiAtLWdpdCBhL2dydWItY29yZS9saWIvdHNzMi90c3MyX211LmMg
Yi9ncnViLWNvcmUvbGliL3RzczIvdHNzMl9tdS5jCj4gPiBpbmRleCA4NjEzNGNjMGEuLjgxNmU1
YjM3ZiAxMDA2NDQKPiA+IC0tLSBhL2dydWItY29yZS9saWIvdHNzMi90c3MyX211LmMKPiA+ICsr
KyBiL2dydWItY29yZS9saWIvdHNzMi90c3MyX211LmMKPiA+IEBAIC0xNyw2ICsxNyw3IEBACj4g
PiAgICogIGFsb25nIHdpdGggR1JVQi4gIElmIG5vdCwgc2VlIDxodHRwOi8vd3d3LmdudS5vcmcv
bGljZW5zZXMvPi4KPiA+ICAgKi8KPiA+Cj4gPiArI2luY2x1ZGUgPGdydWIvbW0uaD4KPiAKPiBJ
IGFtIG5vdCBzdXJlIHdoeSB5b3UgaW5jbHVkZSBncnViL21tLmguLi4KPiAKSXQncyBiZWNhdXNl
ICdOVUxMJyBpcyBkZWZpbmVkIGluIGdydWIvbW0uaCBvciB0aGUgY29tcGlsZXIgd291bGQKY29t
cGxhaW4gdGhhdCAnTlVMTCcgaXMgbm90IGRlY2xhcmVkLgoKR2FyeSBMaW4KCj4gPiAgI2luY2x1
ZGUgPGdydWIvbWlzYy5oPgo+ID4KPiA+ICAjaW5jbHVkZSA8dHNzMl9tdS5oPgo+IAo+IERhbmll
bAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1k
ZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9y
Zy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
