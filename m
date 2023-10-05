Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C6D32E92729
	for <grub-devel@archiver.kernel.org>; Thu,  5 Oct 2023 19:11:11 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qoTkI-0007ap-PY; Thu, 05 Oct 2023 15:10:50 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qoTkG-0007VH-Sv
 for grub-devel@gnu.org; Thu, 05 Oct 2023 15:10:48 -0400
Received: from mail-qk1-x734.google.com ([2607:f8b0:4864:20::734])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qoTkC-000593-0k
 for grub-devel@gnu.org; Thu, 05 Oct 2023 15:10:48 -0400
Received: by mail-qk1-x734.google.com with SMTP id
 af79cd13be357-7743448d88eso85022485a.2
 for <grub-devel@gnu.org>; Thu, 05 Oct 2023 12:10:43 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1696533043;
 x=1697137843; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to;
 bh=veXCwkVuPkw1QOKqxEpUnGE+FHaqgXeHNWPKbTJY56E=;
 b=X+zHP2lN7O5kwO+05L8qBgnaPPj498XGLLZvxNAx8IHKo1oSqqe8g0i03g0xmXgHyf
 d1PLnf3fY/w7lwrehaZ19EkiXjXfXj3+E1fTbbUSSVd4Ta9xb23G8E3kTh/I5A/apuxa
 aC1VeL7Rvp0eqjsao4cBiS2w6iTkOAHp078loMbNw1n97Ut/Ge8K47Vc8yUveTn8losh
 07DofK4U9q7sbmYt0t7d53ndCJ1Js27UMvNfN6gFk+tgD/bIqCUXsiKg9vyiYhePkUXF
 YP2Ow1UAr7GNDIjuliougOQjYOq98y1uaQcKwLZUXdLcTZCtGWX8sh2CM5qR1tHft+Dh
 u4GA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1696533043; x=1697137843;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=veXCwkVuPkw1QOKqxEpUnGE+FHaqgXeHNWPKbTJY56E=;
 b=lR/inyG8lpEhEp9lksv92LjZtcsu2LD8BI5GrQbm+umFXsy/24RyZTHTJFIbyrg0Dp
 SIepYGZRnGlwE7eG0Jzs12okmE9e2iYsehJ8Crg/JbXEXAtCiSbbF1YfgOv3/0vmj3E4
 CLia08WNg04baGTxhYUk8e/MuL71tLKZ2inYzyhJkomoCDY8bAn5k5azpYO/6Y388aiM
 ncyXxbqZqIQ7P3KkovQ8e5o+Yi9B75uiVH041QmB5+EoOsd8McmjfgpCunM36Rr/Hgkp
 L4+7f5zMIrWup5q06+MY7KkjQMIPXfOpJH+oMRydS8bLYLWe8neO5m4cPgJInEeQDwpw
 zz3w==
X-Gm-Message-State: AOJu0Ywv/bNLsKY24p4C22eF0vUsfsIxJcsiB8Uqrp1ON+yyp9rdX2EA
 ba7NBn5yaX1iInp2ycGsAMtdGlLbUe03MYtKmAI=
X-Google-Smtp-Source: AGHT+IGhy1x8J805zJtpwsXAh+Pdi+1cATyoIU23Mx6bU2mJU80oblOcJVIs8Hrz/9WUN44fpxNHUw==
X-Received: by 2002:a05:620a:1922:b0:775:9c23:1da9 with SMTP id
 bj34-20020a05620a192200b007759c231da9mr7734817qkb.49.1696533042739; 
 Thu, 05 Oct 2023 12:10:42 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.249])
 by smtp.gmail.com with ESMTPSA id
 d4-20020a05620a136400b00774292e636dsm698253qkl.63.2023.10.05.12.10.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 05 Oct 2023 12:10:42 -0700 (PDT)
Date: Thu, 5 Oct 2023 14:10:34 -0500
From: Glenn Washburn <development@efficientek.com>
To: ValdikSS via Grub-devel <grub-devel@gnu.org>
Cc: ValdikSS <iam@valdikss.org.ru>
Subject: Re: [PATCH 1/2] disk: read up to 63 sectors in LBA mode
Message-ID: <20231005141034.21514b8f@crass-HP-ZBook-15-G2>
In-Reply-To: <20230706214750.74065-2-iam@valdikss.org.ru>
References: <20230706214750.74065-1-iam@valdikss.org.ru>
 <20230706214750.74065-2-iam@valdikss.org.ru>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.37; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::734;
 envelope-from=development@efficientek.com; helo=mail-qk1-x734.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 T_SPF_TEMPERROR=0.01 autolearn=ham autolearn_force=no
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

T24gRnJpLCAgNyBKdWwgMjAyMyAwMDozOTo0NyArMDMwMApWYWxkaWtTUyB2aWEgR3J1Yi1kZXZl
bCA8Z3J1Yi1kZXZlbEBnbnUub3JnPiB3cm90ZToKCj4gVGhlcmUncyBubyBuZWVkIHRvIG9iZXkg
Q0hTIGxheW91dCByZXN0cmljdGlvbnMgZm9yIExCQSByZWFkcwo+IG9uIExCQSBkaXNrcywgaXQg
b25seSBzbG93cyBkb3duIGJvb3RpbmcgcHJvY2Vzcy4KPiAKPiBTZWU6IGh0dHBzOi8vbGlzdHMu
Z251Lm9yZy9hcmNoaXZlL2h0bWwvZ3J1Yi1kZXZlbC8yMDIzLTA3L21zZzAwMDAxLmh0bWwKCkkn
ZCBzdWdnZXN0IHVzaW5nIHRoaXMgbGluazoKICBodHRwczovL2xvcmUua2VybmVsLm9yZy9ncnVi
LWRldmVsL2Q0MmExMWZhLTJhNTktYjVlNy0wOGIxLWQyYzYwNDQ0YmI5OUB2YWxkaWtzcy5vcmcu
cnUvCgpUaGlzIGFsbG93cyBtb3JlIGZlYXR1cmVzIGZvciB0aG9zZSB0aGF0IG1pZ2h0IHllYXJz
IGxhdGVyIGJlIHZpZXdpbmcKdGhpcyBsaW5rLgoKPiAtLS0KPiAgZ3J1Yi1jb3JlL2Rpc2svaTM4
Ni9wYy9iaW9zZGlzay5jIHwgNSArKysrLQo+ICBpbmNsdWRlL2dydWIvZGlzay5oICAgICAgICAg
ICAgICAgfCAzICsrKwo+ICAyIGZpbGVzIGNoYW5nZWQsIDcgaW5zZXJ0aW9ucygrKSwgMSBkZWxl
dGlvbigtKQo+IAo+IGRpZmYgLS1naXQgYS9ncnViLWNvcmUvZGlzay9pMzg2L3BjL2Jpb3NkaXNr
LmMgYi9ncnViLWNvcmUvZGlzay9pMzg2L3BjL2Jpb3NkaXNrLmMKPiBpbmRleCBmOTM2MmQxN2Mu
LjFkNjc4ODk1MCAxMDA2NDQKPiAtLS0gYS9ncnViLWNvcmUvZGlzay9pMzg2L3BjL2Jpb3NkaXNr
LmMKPiArKysgYi9ncnViLWNvcmUvZGlzay9pMzg2L3BjL2Jpb3NkaXNrLmMKPiBAQCAtNDcxLDcg
KzQ3MSw3IEBAIGdydWJfYmlvc2Rpc2tfcncgKGludCBjbWQsIGdydWJfZGlza190IGRpc2ssCj4g
ICAgICAgIHN0cnVjdCBncnViX2Jpb3NkaXNrX2RhcCAqZGFwOwo+ICAKPiAgICAgICAgZGFwID0g
KHN0cnVjdCBncnViX2Jpb3NkaXNrX2RhcCAqKSAoR1JVQl9NRU1PUllfTUFDSElORV9TQ1JBVENI
X0FERFIKPiAtCQkJCQkgICsgKGRhdGEtPnNlY3RvcnMKPiArCQkJCQkgICsgKEdSVUJfRElTS19N
QVhfTEJBX1NFQ1RPUlMKPiAgCQkJCQkgICAgIDw8IGRpc2stPmxvZ19zZWN0b3Jfc2l6ZSkpOwo+
ICAgICAgICBkYXAtPmxlbmd0aCA9IHNpemVvZiAoKmRhcCk7Cj4gICAgICAgIGRhcC0+cmVzZXJ2
ZWQgPSAwOwo+IEBAIC01NjEsNiArNTYxLDkgQEAgZ2V0X3NhZmVfc2VjdG9ycyAoZ3J1Yl9kaXNr
X3QgZGlzaywgZ3J1Yl9kaXNrX2FkZHJfdCBzZWN0b3IpCj4gICAgc3RydWN0IGdydWJfYmlvc2Rp
c2tfZGF0YSAqZGF0YSA9IGRpc2stPmRhdGE7Cj4gICAgZ3J1Yl91aW50MzJfdCBzZWN0b3JzID0g
ZGF0YS0+c2VjdG9yczsKPiAgCj4gKyAgaWYgKGRhdGEtPmZsYWdzICYgR1JVQl9CSU9TRElTS19G
TEFHX0xCQSkKPiArICAgIHNlY3RvcnMgPSBHUlVCX0RJU0tfTUFYX0xCQV9TRUNUT1JTOwo+ICsK
PiAgICAvKiBPRkZTRVQgPSBTRUNUT1IgJSBTRUNUT1JTICovCj4gICAgZ3J1Yl9kaXZtb2Q2NCAo
c2VjdG9yLCBzZWN0b3JzLCAmb2Zmc2V0KTsKPiAgCj4gZGlmZiAtLWdpdCBhL2luY2x1ZGUvZ3J1
Yi9kaXNrLmggYi9pbmNsdWRlL2dydWIvZGlzay5oCj4gaW5kZXggYTRiNWQxM2YzLi5iZTAzMmE3
MmMgMTAwNjQ0Cj4gLS0tIGEvaW5jbHVkZS9ncnViL2Rpc2suaAo+ICsrKyBiL2luY2x1ZGUvZ3J1
Yi9kaXNrLmgKPiBAQCAtMTkwLDYgKzE5MCw5IEBAIHR5cGVkZWYgc3RydWN0IGdydWJfZGlza19t
ZW1iZXJsaXN0ICpncnViX2Rpc2tfbWVtYmVybGlzdF90Owo+ICAKPiAgI2RlZmluZSBHUlVCX0RJ
U0tfTUFYX01BWF9BR0dMT01FUkFURSAoKDEgPDwgKDMwIC0gR1JVQl9ESVNLX0NBQ0hFX0JJVFMg
LSBHUlVCX0RJU0tfU0VDVE9SX0JJVFMpKSAtIDEpCj4gIAo+ICsvKiBNYXhpbXVtIG51bWJlciBv
ZiBzZWN0b3JzIHRvIHJlYWQgaW4gTEJBIG1vZGUgYXQgb25jZSAqLwo+ICsjZGVmaW5lIEdSVUJf
RElTS19NQVhfTEJBX1NFQ1RPUlMgNjMKCldoeSBpcyB0aGlzIHNldCB0byA2MyBpZiB3ZSdyZSBu
b3Qgb2JleWluZyBDSFMgcmVzdHJpY3Rpb25zIGFueSB3YXk/CgpHbGVubgoKPiArCj4gIC8qIFJl
dHVybiB2YWx1ZSBvZiBncnViX2Rpc2tfbmF0aXZlX3NlY3RvcnMoKSBpbiBjYXNlIGRpc2sgc2l6
ZSBpcyB1bmtub3duLiAqLwo+ICAjZGVmaW5lIEdSVUJfRElTS19TSVpFX1VOS05PV04JIDB4ZmZm
ZmZmZmZmZmZmZmZmZlVMTAo+ICAKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpo
dHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
