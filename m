Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 609CCC25B10
	for <grub-devel@archiver.kernel.org>; Fri, 10 May 2024 08:40:40 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1s5Lnc-0002sP-Tx; Fri, 10 May 2024 04:40:16 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1s5LnV-0002rw-C7
 for grub-devel@gnu.org; Fri, 10 May 2024 04:40:09 -0400
Received: from mail-lj1-x230.google.com ([2a00:1450:4864:20::230])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1s5LnS-0007ce-Rv
 for grub-devel@gnu.org; Fri, 10 May 2024 04:40:09 -0400
Received: by mail-lj1-x230.google.com with SMTP id
 38308e7fff4ca-2e22a1bed91so22618041fa.0
 for <grub-devel@gnu.org>; Fri, 10 May 2024 01:40:05 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1715330403; x=1715935203; darn=gnu.org;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to;
 bh=oh/uEJAbCPNrV7xWiyLiextyZU3+qDhEbsUzhJTo+m0=;
 b=RQ90yTML4ah2sK3TrrKwK6g/ixETt9vHJDkF/3LiDc/ejlhnDh3HOVA5WYJLUOxxJ2
 vLKpQkcu8rBO6qEPX1jT3jH3dEoY2BOW56w1g6HX56bKAAHH3qBn5r9rxVFH2vdFZYw3
 RJSnN8tVlAR45jarzj0C+hOM6BjMghfcBdWhgo3hZohgaioeFCWmPg84G1Bke66BXXxQ
 kFN28XS8Uk2RsQ6V6dK5y6wnoxAtvS9HATCy9PmncofPiT8Mq3zGiC/ZbVI9cep9KL5t
 4hMyTW35KkEaEuk2GRzaU+v5zK9YfTV4kwE9jTuSq9VKGWgdld0WrTHA4HZM6LdxeDCh
 kCOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1715330403; x=1715935203;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=oh/uEJAbCPNrV7xWiyLiextyZU3+qDhEbsUzhJTo+m0=;
 b=sUGIgKXLCpfZoCzdXQyw7hR+9L/OtQS43DXTE5nQ2m7uZAj1n19ebOaY9wqJIeiO4v
 ZCfzf3AKGLvGwPEIG5teFyU8lsgtZ/6aTSqa8mrw/3juugaK82Ng1+lJhc3K3Dux40WI
 yWRR3tzRHc1BGdtP2gbWsQ9+1AldBr+4lxIrNb7rGVAjeu0nZE7fKLXDphvkCmA0RPU/
 lP6QnTQfEdeOuibljJoM70zfyKBVN7GOFXOnIidxzdV2CrBMy9QNJLR5yRRfupVogo7L
 fkKJhzj82E4/2qUTAmyWi8RGBQVlOTdEQFFQpFDwf3ProoAImWoYpsTFx2qZXFU5gnbI
 MR1g==
X-Gm-Message-State: AOJu0Yx92fyjgnmEH+Jern4LqhjR4Or29yO7gmJJ/o6XdKobgeQvaLBd
 CYrEE3hRUB0vZ15qNkCMMZY8I7WdlYeHruFsdP3stDjLlVrb7V1xuxbhtyRQn32dqpurLwXneic
 f
X-Google-Smtp-Source: AGHT+IHTJD6PC29fYCqd1yPnPpouQr4H3BE5+nSsPwFSBGWLYHYXFaDIDjua+Qj8bsxEmPxNHkMlAA==
X-Received: by 2002:a2e:9054:0:b0:2e1:e0cc:e4e1 with SMTP id
 38308e7fff4ca-2e5203a25b1mr10210671fa.50.1715330403024; 
 Fri, 10 May 2024 01:40:03 -0700 (PDT)
Received: from localhost (118-168-139-77.dynamic-ip.hinet.net.
 [118.168.139.77]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-2b62886b5cesm4623550a91.26.2024.05.10.01.40.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 10 May 2024 01:40:02 -0700 (PDT)
Date: Fri, 10 May 2024 16:39:58 +0800
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH v0 0/2] Secure Boot Advanced Targeting (SBAT) support on
 powerpc
Message-ID: <pm4elmgxveaoosgeogf37ax2hzhsaai2uuxjoqj4dbyedva3jn@padx3wonlmpl>
References: <20240416195704.3963889-1-sudhakar@linux.ibm.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20240416195704.3963889-1-sudhakar@linux.ibm.com>
Received-SPF: permerror client-ip=2a00:1450:4864:20::230;
 envelope-from=mchang@suse.com; helo=mail-lj1-x230.google.com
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
Cc: Michael Chang <mchang@suse.com>, dja@axtens.net, jan.setjeeilers@oracle.com,
 julian.klode@canonical.com, mate.kukri@canonical.com, pjones@redhat.com,
 Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gV2VkLCBBcHIgMTcsIDIwMjQgYXQgMDE6Mjc6MDJBTSBHTVQsIFN1ZGhha2FyIEt1cHB1c2Ft
eSB3cm90ZToKPiBUaGlzIHBhdGNoIHNldCBjb250YWlucyB0aGUgdjAgZm9yIFNlY3VyZSBCb290
IEFkdmFuY2VkIFRhcmdldGluZyAoU0JBVCkgc3VwcG9ydCBvbiBwb3dlcnBjIHNlY3VyZSBib290
LiAKCkhpIFN1ZGhha2FyLAoKVGhpcyBwYXRjaCBzZXJpZXMgY2Fubm90IGJlIGFwcGxpZWQgdG8g
dGhlIHVwc3RyZWFtIG1hc3RlciBiZWNhdXNlIHRoZQpwcmVyZXF1aXNpdGVzIHBhdGNoIHNlcmll
cyBmb3IgcG93ZXJwYyBzZWN1cmUgYm9vdCBzdXBwb3J0IGhhdmUgbm90IGJlZW4KbWVyZ2VkLiBZ
b3Ugc2hvdWxkIHByb2JhYmx5IGNvbnNpZGVyIGFkZGluZyBzYmF0IHRvIHRoZSBwb3dlcnBjIHNl
Y3VyZQpib290IHBhdGNoZXMgYW5kIHJlcG9zdCBoZXJlIGZvciByZXZpZXcuCgpUaGFua3MsCk1p
Y2hhZWwKCj4gCj4gSW4gcG93ZXJwYywgIFBFIGZvcm1hdCBCaW5hcnkgYXJlIG5vdCBzdXBwb3J0
ZWQgYW5kIGNhbid0IHVzZSBzaGltIChodHRwczovL2dpdGh1Yi5jb20vcmhib290L3NoaW0vYmxv
Yi9tYWluL1NCQVQubWQpLgo+IEhvd2V2ZXIsIEVMRiBiaW5hcnkgYXJlIHN1cHBvcnRlZC4gU28s
IHdlIGNyZWF0ZWQgbmV3IEVMRiBub3RlIGZvciBTQkFUIGluIEVMRiBiaW5hcnkgd2hpY2ggc3Rv
cmUgdGhlIFNCQVQgZGF0YSBhbmQKPiBTQkFUIHZlcmlmaWVyIHdpbGwgYmUgdGhlcmUgaW4gZmly
bXdhcmUgdG8gcmVhZCBTQkFUIGRhdGEgZnJvbSBFTEYgbm90ZSBhbmQgdmFsaWRhdGUgaXQuCj4g
Cj4gdGhpcyBwYXRjaCBzZXJpZXMgY29uc2lzdHMgb2YgMiBwYXJ0czoKPiAKPiAgMSkgUGF0Y2gg
MTogY3JlYXRlIG5ldyBFTEYgTm90ZSBmb3IgU0JBVAo+ICAgICAKPiAgICAgd2UgYWRkIGEgbmV3
IEVMRiBub3RlIGZvciBTQkFUIHdoaWNoIHN0b3JlIHRoZSBTQkFUIGRhdGEuCj4gICAgIFRoZSBu
YW1lIGZpZWxkIG9mIHNoYWxsIGJlIHRoZSBzdHJpbmcgIlNlY3VyZS1Cb290LUFkdmFuY2VkLVRh
cmdldGluZyIsIHplcm8tcGFkZGVkCj4gICAgIHRvIDQgYnl0ZSBhbGlnbm1lbnQuIFRoZSB0eXBl
IGZpZWxkIHNoYWxsIGJlIDB4NDE1MzY5NjcgKHRoZSBBU0NJSSB2YWx1ZXMKPiAgICAgZm9yIHRo
ZSBzdHJpbmcgInNiYXQiKS4KPiAKPiAgMikgUGF0Y2ggMjogYWRkaW5nIHNiYXQgZGF0YSBpbnRv
IHNiYXQgRUxGIE5vdGUKPiAgICAgCj4gICAgIGl0IHJlYWRzIHRoZSBTQkFUIGRhdGEgZnJvbSBz
YmF0LmNzdiBhbmQgY3JlYXRlIHRoZSBFTEYgTm90ZSBmb3IgaXQgdGhlbgo+ICAgICBzdG9yZSB0
aGUgU0JBVCBkYXRhIG9uIGl0IHdoaWxlIGdlbmVyYXRlIGltYWdlIHdpdGggLXMgb3B0aW9uCj4g
Cj4gU3VkaGFrYXIgS3VwcHVzYW15IGFuZCBEYW5pZWwgQXh0ZW5zICgyKToKPiAgIG1raW1hZ2U6
IGNyZWF0ZSBuZXcgRUxGIE5vdGUgZm9yIFNCQVQKPiAgIG1raW1hZ2U6IGFkZGluZyBzYmF0IGRh
dGEgaW50byBzYmF0IEVMRiBOb3RlIG9uIHBvd2VycGMKPiAKPiAgaW5jbHVkZS9ncnViL3V0aWwv
bWtpbWFnZS5oIHwgIDQgKy0tCj4gIHV0aWwvZ3J1Yi1ta2ltYWdleHguYyAgICAgICB8IDYxICsr
KysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKystLS0KPiAgdXRpbC9ta2ltYWdlLmMgICAg
ICAgICAgICAgIHwgMjEgKysrKysrKysrKy0tLQo+ICAzIGZpbGVzIGNoYW5nZWQsIDc0IGluc2Vy
dGlvbnMoKyksIDEyIGRlbGV0aW9ucygtKQo+IAo+IC0tIAo+IDIuMzkuMwo+IAo+IAo+IF9fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCj4gR3J1Yi1kZXZlbCBt
YWlsaW5nIGxpc3QKPiBHcnViLWRldmVsQGdudS5vcmcKPiBodHRwczovL2xpc3RzLmdudS5vcmcv
bWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdu
dS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
