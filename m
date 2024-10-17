Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id F0C00D2F7E1
	for <grub-devel@archiver.kernel.org>; Thu, 17 Oct 2024 02:55:28 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t1Gf0-0000Jg-Pa; Wed, 16 Oct 2024 22:54:46 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1t1Gey-0000JC-LS
 for grub-devel@gnu.org; Wed, 16 Oct 2024 22:54:44 -0400
Received: from mail-wr1-x42c.google.com ([2a00:1450:4864:20::42c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1t1Gex-0002Sf-3k
 for grub-devel@gnu.org; Wed, 16 Oct 2024 22:54:44 -0400
Received: by mail-wr1-x42c.google.com with SMTP id
 ffacd0b85a97d-37d5689eea8so284502f8f.1
 for <grub-devel@gnu.org>; Wed, 16 Oct 2024 19:54:42 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1729133681; x=1729738481; darn=gnu.org;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to;
 bh=ws/hz8HpayvgbpEvm1NGLjLdIEcRI1/vJ3SFsezVTek=;
 b=cceQARidTBWTWbcarPczITf0zrDhbDA5KyXst6++lrXCv7wxMQ4RjiZkZtNLO703va
 G4+A7Vje5Itro4X15bZ2FodFImOiEZSKmXG3ScLNEfsA1PiPs+X1Ma8oIkDNDTtPoE7A
 gubLUxq2PdrA0SaPMglyEQBk8sYZYI2uDyS5/Igl8hfE7Nzqg2TGs5ta7VvDSNpl1rIp
 pukEGZF03hUAgMvJP/+4xu7ukv4jTBVblHHiJLhd7fBoWjwjtyaSM3KgwQ7eY83c+SEo
 8f+aYY9hh/GjREGpfoJSoswC12kcUEVPq0syEXe3UAlR/xht1jtEd+MfXWdORlQH/JrW
 kxpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1729133681; x=1729738481;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=ws/hz8HpayvgbpEvm1NGLjLdIEcRI1/vJ3SFsezVTek=;
 b=Ssjstw63bI6IbjW5GQiYBG6BIlz0Pptdq5Flu4k8/FB+3kFXVlZYXvjWtd+PPMlABy
 FY1w8Rqul9T36TP7njTDI1juTjXZk77OZrvfdNUlqitpqw6C0V8z4zrsjvxEUYEIHoWy
 5DrEZLV8Di8BUY0r4pE9YCvbjIL0pULzQu6lGPNqCKGWo6bnMOqpKEY/uAps4mFiqIcb
 b8ZkZZrpwS3fPBwIMWIYXg+pB8dJ+v/ybbO8Ukr+S7Peciwzqb1pCuFyVe+JeK5lnIwR
 JUJLcKw8ZM2hBchJFIzfBi34JypoMBs8x8dpACK9h3ygRQQZm3xNcY6UtDCxG0DTYN1c
 ObPQ==
X-Gm-Message-State: AOJu0YzrOZKDqvV3XzVQU+nXrVX3P2l9iwBYT6sOOvo0YtcbQM842qaH
 up1IGNx1ntc49uDQs+frG2qus5vRfeJQI4Bs2Rn8rNhqfuKpzMU2iT68jffgUYo=
X-Google-Smtp-Source: AGHT+IF73j7eODotCX+KWGkWUgoMAJWJjtr+JVbZX0xXdYCe5H6ZfaxmKestUru08eG5COd8ezRk+w==
X-Received: by 2002:a05:6000:1789:b0:37d:4fe9:b6a6 with SMTP id
 ffacd0b85a97d-37d86be0b7cmr4322858f8f.29.1729133681207; 
 Wed, 16 Oct 2024 19:54:41 -0700 (PDT)
Received: from GaryLaptop (111-240-137-26.dynamic-ip.hinet.net.
 [111.240.137.26]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-20d1806afc7sm35260785ad.292.2024.10.16.19.54.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Oct 2024 19:54:40 -0700 (PDT)
Date: Thu, 17 Oct 2024 10:54:35 +0800
To: Daniel Kiper <dkiper@net-space.pl>
Subject: Re: [PATCH v19 26/33] tpm2_key_protector: Implement NV index
Message-ID: <zwlyzypmh37n76qyzshcaq5z2xwjmlmqoe2opdghriwgsumnr4@suyymm24mavs>
References: <20240906091125.11570-1-glin@suse.com>
 <20240906091125.11570-27-glin@suse.com>
 <20241016161149.rx7vtyt4zp3lnyyc@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20241016161149.rx7vtyt4zp3lnyyc@tomti.i.net-space.pl>
Received-SPF: pass client-ip=2a00:1450:4864:20::42c;
 envelope-from=glin@suse.com; helo=mail-wr1-x42c.google.com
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
Cc: Gary Lin <glin@suse.com>, grub-devel@gnu.org,
 Hernan Gatta <hegatta@linux.microsoft.com>, Daniel Axtens <dja@axtens.net>,
 shkhisti@microsoft.com, jaskaran.khurana@microsoft.com,
 christopher.co@microsoft.com, daniel.mihai@microsoft.com, jaredz@redhat.com,
 development@efficientek.com, jejb@linux.ibm.com, mchang@suse.com,
 patrick.colp@oracle.com, Stefan Berger <stefanb@linux.ibm.com>,
 Vladimir Serbinenko <phcoder@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gV2VkLCBPY3QgMTYsIDIwMjQgYXQgMDY6MTE6NDlQTSArMDIwMCwgRGFuaWVsIEtpcGVyIHdy
b3RlOgo+IE9uIEZyaSwgU2VwIDA2LCAyMDI0IGF0IDA1OjExOjE4UE0gKzA4MDAsIEdhcnkgTGlu
IHZpYSBHcnViLWRldmVsIHdyb3RlOgo+ID4gRnJvbTogUGF0cmljayBDb2xwIDxwYXRyaWNrLmNv
bHBAb3JhY2xlLmNvbT4KPiA+Cj4gPiBDdXJyZW50bHkgd2l0aCB0aGUgVFBNMiBwcm90ZWN0b3Is
IG9ubHkgU1JLIG1vZGUgaXMgc3VwcG9ydGVkIGFuZAo+ID4gTlYgaW5kZXggc3VwcG9ydCBpcyBq
dXN0IGEgc3R1Yi4gSW1wbGVtZW50IHRoZSBOViBpbmRleCBvcHRpb24uCj4gPgo+ID4gTm90ZTog
VGhpcyBvbmx5IGV4dGVuZHMgc3VwcG9ydCBvbiB0aGUgdW5zZWFsIHBhdGguIGdydWIyX3Byb3Rl
Y3QKPiAKPiBzL2dydWIyX3Byb3RlY3QvZ3J1Yi1wcm90ZWN0Lz8KPiAKWWVzLCBpdCdzIGdydWIt
cHJvdGVjdC4gV2lsbCBmaXggaXQgaW4gdGhlIG5leHQgdmVyc2lvbi4KCkdhcnkgTGluCgo+ID4g
aGFzIG5vdCBiZWVuIHVwZGF0ZWQuIHRwbTItdG9vbHMgY2FuIGJlIHVzZWQgdG8gaW5zZXJ0IGEg
a2V5IGludG8KPiA+IHRoZSBOViBpbmRleC4KPiA+Cj4gPiBBbiBleGFtcGxlIG9mIGluc2VydGlu
ZyBhIGtleSB1c2luZyB0cG0yLXRvb2xzOgo+ID4KPiA+ICAgIyBHZXQgcmFuZG9tIGtleS4KPiA+
ICAgdHBtMl9nZXRyYW5kb20gMzIgPiBrZXkuZGF0Cj4gPgo+ID4gICAjIENyZWF0ZSBwcmltYXJ5
IG9iamVjdC4KPiA+ICAgdHBtMl9jcmVhdGVwcmltYXJ5IC1DIG8gLWcgc2hhMjU2IC1HIGVjYyAt
YyBwcmltYXJ5LmN0eAo+ID4KPiA+ICAgIyBDcmVhdGUgcG9saWN5IG9iamVjdC4gYHBjcnMuZGF0
YCBjb250YWlucyB0aGUgUENSIHZhbHVlcyB0byBzZWFsIGFnYWluc3QuCj4gPiAgIHRwbTJfc3Rh
cnRhdXRoc2Vzc2lvbiAtUyBzZXNzaW9uLmRhdAo+ID4gICB0cG0yX3BvbGljeXBjciAtUyBzZXNz
aW9uLmRhdCAtbCBzaGEyNTY6NywxMSAtZiBwY3JzLmRhdCAtTCBwb2xpY3kuZGF0Cj4gPiAgIHRw
bTJfZmx1c2hjb250ZXh0IHNlc3Npb24uZGF0Cj4gPgo+ID4gICAjIFNlYWwga2V5IGludG8gVFBN
Lgo+ID4gICBjYXQga2V5LmRhdCB8IHRwbTJfY3JlYXRlIC1DIHByaW1hcnkuY3R4IC11IGtleS5w
dWIgLXIga2V5LnByaXYgLUwgcG9saWN5LmRhdCAtaS0KPiA+ICAgdHBtMl9sb2FkIC1DIHByaW1h
cnkuY3R4IC11IGtleS5wdWIgLXIga2V5LnByaXYgLW4gc2VhbGluZy5uYW1lIC1jIHNlYWxpbmcu
Y3R4Cj4gPiAgIHRwbTJfZXZpY3Rjb250cm9sIC1DIG8gLWMgc2VhbGluZy5jdHggMHg4MTAwMDAw
MAo+ID4KPiA+IFRoZW4gdG8gdW5zZWFsIHRoZSBrZXkgaW4gZ3J1YiwgYWRkIHRoaXMgdG8gZ3J1
Yi5jZmc6Cj4gPgo+ID4gICB0cG0yX2tleV9wcm90ZWN0b3JfaW5pdCAtLW1vZGU9bnYgLS1udmlu
ZGV4PTB4ODEwMDAwMDAgLS1wY3JzPTcsMTEKPiA+ICAgY3J5cHRvbW91bnQgLXUgPFVVSUQ+IC0t
cHJvdGVjdG9yIHRwbTIKPiA+Cj4gPiBTaWduZWQtb2ZmLWJ5OiBQYXRyaWNrIENvbHAgPHBhdHJp
Y2suY29scEBvcmFjbGUuY29tPgo+ID4gU2lnbmVkLW9mZi1ieTogR2FyeSBMaW4gPGdsaW5Ac3Vz
ZS5jb20+Cj4gPiBSZXZpZXdlZC1ieTogU3RlZmFuIEJlcmdlciA8c3RlZmFuYkBsaW51eC5pYm0u
Y29tPgo+IAo+IE90aGVyd2lzZSBSZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lw
ZXJAb3JhY2xlLmNvbT4uLi4KPiAKPiBEYW5pZWwKCl9fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxA
Z251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVs
Cg==
