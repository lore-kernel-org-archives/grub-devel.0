Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C70CDC27C4F
	for <grub-devel@archiver.kernel.org>; Tue, 11 Jun 2024 03:10:06 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sGrtC-00067x-1H; Mon, 10 Jun 2024 23:09:38 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1sGrtA-00067c-VY
 for grub-devel@gnu.org; Mon, 10 Jun 2024 23:09:37 -0400
Received: from mail-qv1-xf30.google.com ([2607:f8b0:4864:20::f30])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1sGrt9-0004AU-4c
 for grub-devel@gnu.org; Mon, 10 Jun 2024 23:09:36 -0400
Received: by mail-qv1-xf30.google.com with SMTP id
 6a1803df08f44-6b064c4857dso15263916d6.2
 for <grub-devel@gnu.org>; Mon, 10 Jun 2024 20:09:34 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1718075373;
 x=1718680173; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to;
 bh=yBIU1i7BsLBVkfdEv0GmLQM7/HpkwPDAi6CXpft7oZs=;
 b=dtl8acy36WcQTWtE5ZFCKTbwXZVONt25XXAs8zkWYTDusCVcomXEHBPrUp3qzueV//
 TGyr6bcfYcuN4RRiclmPBakOsSO/cv4BAvlHAH2IY+4gVxRAYmu6qEhou6KSlZkSHyEp
 ijS4FvDPhC7RtRIvZdXgLgBhaQJ1Ioe7wC+hI5pxzpC0Q908Zo1bSc0BQWKka/yYdbhj
 e/MP79gtQm2Pm8aqkGkpjUkU2MQJNbbT4QjNuIVgasq032kmf8OuGN7pG0oZslB8Y3j5
 r27eRAG5DgyOomy5ICTI6S9bvRJ0AWkAwFZF3yd9CKkHO89UWV26hmxyMHB2vTjx2/2d
 +JUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1718075373; x=1718680173;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=yBIU1i7BsLBVkfdEv0GmLQM7/HpkwPDAi6CXpft7oZs=;
 b=S6EZfaLTjoNMqWmwvkS1FvBF9AclXW9bp6UF74a2V9TY5ftzjhZFnbsh36dNv3sMVo
 sBmGjcdLevCGDsZ+uqp4HrXVvFUNDAjAA0H2lII0XYi7DS3AAFQisej3zQCLoMhCuW8y
 ysYZ2AwskDlqX+vrDr595ZplR6fkShCagyw6yX23JrW2lY5Z3OeINhp2bsqK7lZlI5iq
 sMvtFFp8grT2kefcFLyrQN4za7ToLuJw64dQMU6Q3v4+w74rzBrL6yfbkDpBCPmA4wpy
 Afua2qA5WuLuQpXhJHgqqLb1RulR+aEFdAAld1Oqix1EOc2BN92AuqPkNfE4EClMzswZ
 zEvg==
X-Forwarded-Encrypted: i=1;
 AJvYcCXvDdo5LT8tNaz7HTskScZzWzOuNQDUMMEVu7oY2SaG8YXqSnAXoT/cLJqk5egcwqJ9O3Tpu3P4Nf6L+0vxVvKh5nA=
X-Gm-Message-State: AOJu0YyDCGtTfIOjswx9e9BFE3/QAH9oGsq5dr+FrpBfrn3jL4pxFAFE
 5kBM0it5p4DEuNRNRKYl+9sBy4/ECSSe+DPLdCfjt7OfaXyqdoXXMN1G+6ArBA==
X-Google-Smtp-Source: AGHT+IGnGMBSkvoOtbLWX7yq6mebkOCzrnUrwjJyWHXkTOtwuHfTXsJlD/Lkw/PxXkEC9B/OyAh6BQ==
X-Received: by 2002:a05:6214:5a08:b0:6b0:8f42:2435 with SMTP id
 6a1803df08f44-6b08f422499mr1024996d6.51.1718075373394; 
 Mon, 10 Jun 2024 20:09:33 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-6b04f9c824dsm51671886d6.108.2024.06.10.20.09.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 10 Jun 2024 20:09:33 -0700 (PDT)
Date: Mon, 10 Jun 2024 22:09:25 -0500
From: Glenn Washburn <development@efficientek.com>
To: Yifan Zhao <zhaoyifan@sjtu.edu.cn>
Cc: Gao Xiang <hsiangkao@linux.alibaba.com>, Daniel Kiper
 <dkiper@net-space.pl>, Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>,
 Daniel Axtens <dja@axtens.net>, Zhang Boyang <zhangboyang.id@gmail.com>,
 Daniel Kiper <daniel.kiper@oracle.com>, grub-devel@gnu.org
Subject: Re: [PATCH v15 3/3] fs/erofs: Add tests for EROFS in grub-fs-tester
Message-ID: <20240610220925.0bbfdebc@crass-HP-ZBook-15-G2>
In-Reply-To: <f2c4e463-4adf-42a9-b0d4-2ef67bc15f15@sjtu.edu.cn>
References: <20240520172059.3388710-1-hsiangkao@linux.alibaba.com>
 <20240520172059.3388710-4-hsiangkao@linux.alibaba.com>
 <20240609143339.23c83ce9@crass-HP-ZBook-15-G2>
 <f2c4e463-4adf-42a9-b0d4-2ef67bc15f15@sjtu.edu.cn>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.41; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::f30;
 envelope-from=development@efficientek.com; helo=mail-qv1-xf30.google.com
X-Spam_score_int: 14
X-Spam_score: 1.4
X-Spam_bar: +
X-Spam_report: (1.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1, DKIM_VALID=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_SBL_CSS=3.335, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=no autolearn_force=no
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

T24gTW9uLCAxMCBKdW4gMjAyNCAxMDozMzoxNiArMDgwMApZaWZhbiBaaGFvIDx6aGFveWlmYW5A
c2p0dS5lZHUuY24+IHdyb3RlOgoKPiBIaSBHbGVubiwKPiAKPiAKPiBlcm9mcy11dGlscyBzdXBw
b3J0cyB0aGlzIC1MIGZsYWcgc2luY2UgdmVyc2lvbiAxLjYuCj4gCj4gRG8geW91IHRoaW5rIHJl
bW92aW5nIHRoZSBsYWJlbC1yZWxhdGVkIHRlc3RzIHRvIG1haW50YWluIGNvbXBhdGliaWxpdHkg
Cj4gd2l0aCB0aGUgb2xkZXIgdmVyc2lvbnMgb2YgZXJvZnMtdXRpbHMgaXMgYSBnb29kIGlkZWE/
CgpJIHRob3VnaHQgYWxzbyBhYm91dCBqdXN0IGRpc2FibGluZyB0aGUgbGFiZWwgdGVzdHMsIGJ1
dCBJIHdvdWxkIHJhdGhlcgpub3QuIEkgdGhpbmsgdGhlIHZlcnNpb24gb2YgbWtmcy5lcm9mcyBz
aG91bGQgYmUgY2hlY2tlZCBhbmQgb25seSBydW4KdGhlIGxhYmVsIHRlc3RzIGlmIHRoZSB2ZXJz
aW9uIGlzID49IDEuNi4KCkdsZW5uCgo+IAo+IAo+IFRoYW5rcywKPiAKPiBZaWZhbiBaaGFvCj4g
Cj4gCj4gT24gMjAyNC82LzEwIDM6MzMsIEdsZW5uIFdhc2hidXJuIHdyb3RlOgo+ID4gSSBhbSBu
b3QgcnVubmluZyB0aGlzIHRlc3QgYW5kIGl0IGlzIGZhaWxpbmcgYmVjYXVzZSBta2ZzLmVyb2Zz
IGhhcyBubwo+ID4gIi1MIiBvcHRpb24uIEknbSBvbiBEZWJpYW4ncyBlcm9mcy11dGlscyB2ZXJz
aW9uIDEuNS4gQWNjb3JkaW5nIHRvIHRoYXQKPiA+IHZlcnNpb25zIGhlbHAsIEkgZG9uJ3Qgc2Vl
IGEgd2F5IHRvIHNldCB0aGUgbGFiZWwsIG9ubHkgdGhlIHV1aWQuIEFyZQo+ID4geW91IHVzaW5n
IGEgZGlmZmVyZW50IHZlcnNpb24gb2YgZXJvZnMtdXRpbHMgdG8gcnVuIHRoZXNlIHRlc3RzPwoK
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
