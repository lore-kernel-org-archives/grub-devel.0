Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 266F9E92729
	for <grub-devel@archiver.kernel.org>; Thu,  5 Oct 2023 19:11:45 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qoTkw-0000mr-50; Thu, 05 Oct 2023 15:11:30 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qoTks-0000eN-8q
 for grub-devel@gnu.org; Thu, 05 Oct 2023 15:11:26 -0400
Received: from mail-qk1-x729.google.com ([2607:f8b0:4864:20::729])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qoTkl-0005FQ-K2
 for grub-devel@gnu.org; Thu, 05 Oct 2023 15:11:24 -0400
Received: by mail-qk1-x729.google.com with SMTP id
 af79cd13be357-7740cedd4baso89879285a.2
 for <grub-devel@gnu.org>; Thu, 05 Oct 2023 12:11:19 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1696533078;
 x=1697137878; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to;
 bh=Zj6gKUBIL9vnUg3HjBtFMueQVXFx91/5oWL1M0Pqoek=;
 b=ntEc/KZSXiTIu4Gdoh5IWJNEtUwqqV7j3DWbqpLPVG35Y1oU8PdOvr35t1h3IOVOHU
 Z7g2W+/vdFfxhBFjTCUWkOw+6CGZSXjJmkid6qyB4D5V1eqpgWkWn2x9XsSny08CsDG7
 LTt5gNogS8fk4N8jl4Hb+YnKXMMvUwXnVVYOUfracT7SI7zDJ6WpqNiT7WNjjAlj3ipt
 LEIaotCmnTt+d5CsGO5ZIIazRNZTmeJSQ0f8EB/of1rnrahZ5iMwsGgOGlnHy2hNKRPI
 VJIaQKs/T07jY0knOy2k08WKiXwsiSRBKsWFyHRtI4YSLF7KR2IDSrWKFSebJlD1JGLO
 pCvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1696533078; x=1697137878;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=Zj6gKUBIL9vnUg3HjBtFMueQVXFx91/5oWL1M0Pqoek=;
 b=pWi4zmHCX2MLp9hjSnwG7zqHWuKSsEbaGdFBGjNcdlSbuF7TVVXkplfvuidZFdAV4u
 gTqa7Qbz9kFUZM/EfTwqr2UksRjoIHCdIbULpYlmbHE9m4/+RG8zXeIgPIB4PknulNS8
 Ny03eoHzPuKo9h3JOEa3E7kQqNMVjxUF9jmwhpopz5ZUX30GjBMnTTDjCXOKoXBPJQsq
 6144vTr/iz25EYStaRdIHJaBoUWzTt+8QSD60ecc9b88EMxQOfPX5RfFlLuZwcQQ2Kdk
 NA7H4yR4Df58TDGo1U4XDMczZiK25feGc/6+EdjFDgKO0jotsldQsKVE+bpesbY8G1JX
 DaHQ==
X-Gm-Message-State: AOJu0YxktKe+1+KKOXYTsPD1KaCQZKjAeHNJ7lW34oylMx97rERJWg9R
 EXoj78jmkGJuHTwSJmrV/zYU6ENlHg18K3B8Wgc=
X-Google-Smtp-Source: AGHT+IHpm2XyW88MlD1rHKCCWhOacdnPqsVpdiMzLbg5hrJtHyoTVuGnObuErEdgOgByZY55qr/Epg==
X-Received: by 2002:ae9:c10a:0:b0:773:b1a0:c124 with SMTP id
 z10-20020ae9c10a000000b00773b1a0c124mr6186616qki.45.1696533078241; 
 Thu, 05 Oct 2023 12:11:18 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.249])
 by smtp.gmail.com with ESMTPSA id
 z7-20020a05620a100700b0076f19b9e96fsm691524qkj.107.2023.10.05.12.11.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 05 Oct 2023 12:11:18 -0700 (PDT)
Date: Thu, 5 Oct 2023 14:11:11 -0500
From: Glenn Washburn <development@efficientek.com>
To: ValdikSS via Grub-devel <grub-devel@gnu.org>
Cc: ValdikSS <iam@valdikss.org.ru>
Subject: Re: [PATCH 2/2] disk: increase sector size up to 127 for LBA reads
Message-ID: <20231005141111.1827bf01@crass-HP-ZBook-15-G2>
In-Reply-To: <20230706214750.74065-3-iam@valdikss.org.ru>
References: <20230706214750.74065-1-iam@valdikss.org.ru>
 <20230706214750.74065-3-iam@valdikss.org.ru>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.37; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::729;
 envelope-from=development@efficientek.com; helo=mail-qk1-x729.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gRnJpLCAgNyBKdWwgMjAyMyAwMDozOTo0OCArMDMwMApWYWxkaWtTUyB2aWEgR3J1Yi1kZXZl
bCA8Z3J1Yi1kZXZlbEBnbnUub3JnPiB3cm90ZToKCj4gQWNjb3JkaW5nIHRvIFdpa2lwZWRpYSBh
bmQgdmFyaW91cyBzb3VyY2VzLCB0aGUgcmVjb21tZW5kZWQKPiB2YWx1ZSBmb3IgTEJBIHJlYWQg
dXNpbmcgSUJNL01TIElOVDEzIEV4dGVuc2lvbnMgaXMgMTI3IHNlY3RvcnMuCgpQbGVhc2UgY2l0
ZSByZWZlcmVuY2VzLiBJJ20gbm90IHNlZWluZyB0aGF0IG9uIFdpa2lwZWRpYSBvciBvc2Rldi5v
cmcuCkkgZG8gc2VlIHdoZXJlIFdpa2lwZWRpYSBzYXlzIHRoYXQgc29tZSBQaG9lbml4IGJpb3Nl
cyBhcmUgbGltaXRlZCB0byBhCm1heGltdW0gb2YgMTI3IHNlY3RvcnMsIGJ1dCBJJ20gbm90IHN1
cmUgdGhhdCdzIGEgcmVjb21tZW5kYXRpb24uCgo+IC0tLQo+ICBpbmNsdWRlL2dydWIvZGlzay5o
IHwgNiArKystLS0KPiAgMSBmaWxlIGNoYW5nZWQsIDMgaW5zZXJ0aW9ucygrKSwgMyBkZWxldGlv
bnMoLSkKPiAKPiBkaWZmIC0tZ2l0IGEvaW5jbHVkZS9ncnViL2Rpc2suaCBiL2luY2x1ZGUvZ3J1
Yi9kaXNrLmgKPiBpbmRleCBiZTAzMmE3MmMuLjYwOGRlYjAzNCAxMDA2NDQKPiAtLS0gYS9pbmNs
dWRlL2dydWIvZGlzay5oCj4gKysrIGIvaW5jbHVkZS9ncnViL2Rpc2suaAo+IEBAIC0xODQsMTQg
KzE4NCwxNCBAQCB0eXBlZGVmIHN0cnVjdCBncnViX2Rpc2tfbWVtYmVybGlzdCAqZ3J1Yl9kaXNr
X21lbWJlcmxpc3RfdDsKPiAgI2RlZmluZSBHUlVCX01EUkFJRF9NQVhfRElTS1MJNDA5Ngo+ICAK
PiAgLyogVGhlIHNpemUgb2YgYSBkaXNrIGNhY2hlIGluIDUxMkIgdW5pdHMuIE11c3QgYmUgYXQg
bGVhc3QgYXMgYmlnIGFzIHRoZQo+IC0gICBsYXJnZXN0IHN1cHBvcnRlZCBzZWN0b3Igc2l6ZSwg
Y3VycmVudGx5IDE2Sy4gICovCj4gLSNkZWZpbmUgR1JVQl9ESVNLX0NBQ0hFX0JJVFMJNgo+ICsg
ICBsYXJnZXN0IHN1cHBvcnRlZCBzZWN0b3Igc2l6ZSwgY3VycmVudGx5IDY0Sy4gICovCj4gKyNk
ZWZpbmUgR1JVQl9ESVNLX0NBQ0hFX0JJVFMJNwoKVGhpcyBjaGFuZ2UgaXMgbm90IHJlZmxlY3Rl
ZCBpbiB0aGUgY29tbWl0IG1lc3NhZ2UgYW5kIGlzIG5vdCBvYnZpb3VzCndoeSB0aGlzIGlzIGNo
YW5nZWQuIElzIGl0IG5lY2Vzc2FyeSBkdWUgdG8gdGhlIGNoYW5nZSBiZWxvdyBvcgphZGRpdGlv
bmFsIHBlcmZvcm1hbmNlIGltcHJvdmVtZW50PwoKR2xlbm4KCj4gICNkZWZpbmUgR1JVQl9ESVNL
X0NBQ0hFX1NJWkUJKDEgPDwgR1JVQl9ESVNLX0NBQ0hFX0JJVFMpCj4gIAo+ICAjZGVmaW5lIEdS
VUJfRElTS19NQVhfTUFYX0FHR0xPTUVSQVRFICgoMSA8PCAoMzAgLSBHUlVCX0RJU0tfQ0FDSEVf
QklUUyAtIEdSVUJfRElTS19TRUNUT1JfQklUUykpIC0gMSkKPiAgCj4gIC8qIE1heGltdW0gbnVt
YmVyIG9mIHNlY3RvcnMgdG8gcmVhZCBpbiBMQkEgbW9kZSBhdCBvbmNlICovCj4gLSNkZWZpbmUg
R1JVQl9ESVNLX01BWF9MQkFfU0VDVE9SUyA2Mwo+ICsjZGVmaW5lIEdSVUJfRElTS19NQVhfTEJB
X1NFQ1RPUlMgMTI3Cj4gIAo+ICAvKiBSZXR1cm4gdmFsdWUgb2YgZ3J1Yl9kaXNrX25hdGl2ZV9z
ZWN0b3JzKCkgaW4gY2FzZSBkaXNrIHNpemUgaXMgdW5rbm93bi4gKi8KPiAgI2RlZmluZSBHUlVC
X0RJU0tfU0laRV9VTktOT1dOCSAweGZmZmZmZmZmZmZmZmZmZmZVTEwKCl9fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0
CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5m
by9ncnViLWRldmVsCg==
