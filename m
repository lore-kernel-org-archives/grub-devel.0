Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 79154CA1002
	for <grub-devel@archiver.kernel.org>; Thu,  4 Sep 2025 09:58:32 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uu6iz-0000DN-Nb; Thu, 04 Sep 2025 05:57:49 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1uu6iv-0000BE-0f
 for grub-devel@gnu.org; Thu, 04 Sep 2025 05:57:46 -0400
Received: from smtp-relay-internal-0.canonical.com ([185.125.188.122])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1uu6il-0002tB-7I
 for grub-devel@gnu.org; Thu, 04 Sep 2025 05:57:40 -0400
Received: from mail-ej1-f70.google.com (mail-ej1-f70.google.com
 [209.85.218.70])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id EABD63F66E
 for <grub-devel@gnu.org>; Thu,  4 Sep 2025 09:57:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1756979848;
 bh=hgzDq7pu6EzhKbZ5XXHrwhFH7yryd4CMk+FPv3jqLzo=;
 h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
 To:Cc:Content-Type;
 b=rmYrwrnm9tadOF8CsJsBkogW0YAsCz1b/GBJVfG0EfXIayTCiLDZe+SdQSW7wGqS7
 n8DGFbbyzB9shDiFPSICFUgpN4blLKLbhLXWFhfVUdszNHyV6k3fjGGJmzwgojW7Zd
 ERmFr6qVK3+BTe14u6GfR+UfxmYLU9sCa8x/auZ69ehLlWl8TV+rbsx8pJwhIaLH9h
 i8LO5lzt6iLub9ye454Lb087UnbfgvMJtDCCo6/EhzMfV0JueluiaL+ykzThzrPxdK
 yru4HsLSlW71RdI57hCjLZBwo9L8zVCoP8LJ+XygNkbWCaBwLj49iBlbMHUCL/0olC
 IYrzDyrh/kyNw==
Received: by mail-ej1-f70.google.com with SMTP id
 a640c23a62f3a-b03e76a4538so69534466b.2
 for <grub-devel@gnu.org>; Thu, 04 Sep 2025 02:57:28 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1756979848; x=1757584648;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=hgzDq7pu6EzhKbZ5XXHrwhFH7yryd4CMk+FPv3jqLzo=;
 b=WKs8sQFIgucsxD+fvGOQOMZcAm1/Ndn82OaWYlXtiDS7jlvqWschjSoowYVC4qSiDk
 nagVDbn3onSjK6rImSzQRR4Ed0cEpry3DGb3WEIBWm1ZjSIJa7xGGXY6zkJIBd532Dr3
 n2CyGe8hvkamHyxQ9XBhGn+3qTCtbMwidAvHrNiwd7NAlP/xodePTY8ll7wEoHbzdXlU
 Fw441sYaBHa2IsX/zwWEJJHEIp4fzKRtroMrpbDRUzrIcfIiUxYE1qfffnDE0I1sGBEn
 rwyclqv23OIVLLNtKMQ3nDzf6Xnq5i++XEFMP76xOMC5rmZipAFqyJ+tEMAbqWZ5/4ei
 6QRw==
X-Gm-Message-State: AOJu0YwxB1+1Ene73xEeEq0B/Fbisg3oMqq/CWBHR6uZRlEAnlTYKxvN
 A3RfTQjIcsm6X0BP7J2LaV8dmPT0TMmx12dysGSwkf62mC+X5ssEJ+T4xXSvQiOG3pc5t4ndm2t
 s/7G6w+SDg1VF4DyGGBPFsHRxnxz+414xtPoouy82/DfoVbJrDHvoEjRBFTgofH+dP89nEP6H8a
 b+uLcO5f9a2cE0SZW4ffZquGXTEZw4+xHjGogTjzcDQi0xpK9JFJFhqQ==
X-Gm-Gg: ASbGncsdosxLONdLyYfOLWXcv7TP+YMIOeLmjEiluLTwV29GwFb6THoKn4XbMfdE7eB
 zvt7GiJNNcSmepZE9ESgTSZ3QfxM12RACrVH/GQd5myjHeR9r4ti+9KmBLnh9ylCTvKZ21XOF/0
 CJppWdsfJ+CIzC1A+DH34=
X-Received: by 2002:a17:907:2d27:b0:b04:27a9:cfe1 with SMTP id
 a640c23a62f3a-b0427a9df6dmr1206583666b.47.1756979848333; 
 Thu, 04 Sep 2025 02:57:28 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IG2YH/71xhhCghnaNWVQiVtKC1lqNrkVsT2Lm6FzNaWVjs59geNjN1cO8TfNWdEIWBhrOZOBUVLNCUkeauQBP8=
X-Received: by 2002:a17:907:2d27:b0:b04:27a9:cfe1 with SMTP id
 a640c23a62f3a-b0427a9df6dmr1206582066b.47.1756979847904; Thu, 04 Sep 2025
 02:57:27 -0700 (PDT)
MIME-Version: 1.0
References: <05f4c4e7-6d2e-4c91-b7ba-80ff21b16fdd@googlemail.com>
 <b6fb1de4-1b8e-4e48-a099-67b885813d67@googlemail.com>
 <20250902235516.779ab31a@crass-HP-ZBook-15-G2>
 <98b4d1c4-1927-450b-a3a8-044819fb1a34@googlemail.com>
In-Reply-To: <98b4d1c4-1927-450b-a3a8-044819fb1a34@googlemail.com>
From: Mate Kukri <mate.kukri@canonical.com>
Date: Thu, 4 Sep 2025 10:57:15 +0100
X-Gm-Features: Ac12FXwn9dYMOSK7ev49ri3CkHmFwm-WR2wjrFe54_j875IG842GEJpGGcYoUbU
Message-ID: <CAAfJHto7_tA-eJzzSUOcYt=to5PGZU19p-k-q107ceTs25g3LQ@mail.gmail.com>
Subject: Re: BUG: Bisection finished: Re: Cannot boot from IA32 system a 64bit
 x86_64 kernel.
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Tobias Powalowski <tobias.powalowski@googlemail.com>
Received-SPF: pass client-ip=185.125.188.122;
 envelope-from=mate.kukri@canonical.com;
 helo=smtp-relay-internal-0.canonical.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001, SPF_HELO_NONE=0.001,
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

QXJlIHlvdSByZWFsbHkgcnVubmluZyBvbiAzMi1iaXQgSUEzMiBVRUZJPyBCZWNhdXNlIHRoYXQg
aXMgbGVnYWN5IGFuZApkZXByZWNhdGVkIGFuZCBydW5zIHdpdGggcGFnaW5nIGRpc2FibGVkIGFu
ZCBuZXZlciBoYWQgbm9yIGV2ZXIgd2lsbApoYXZlIE5YIHN1cHBvcnQuCgpTbyBpdCBzaG91bGQg
cHJvYmFibHkgaGF2ZSBOWCBjb21waWxlZCBvdXQgaW4gR1JVQiBhbnl3YXlzLCBJIGRvbid0CnRo
aW5rIGFueSBVRUZJIGdydWIgbWFpbnRhaW5lcnMgdGVzdCAzMi1iaXQgSUEzMiBVRUZJIHRoZXNl
IGRheXMKYmVjYXVzZSBpdCBpcyBhIGRlYWQgcGxhdGZvcm0uCgpPbiBUaHUsIFNlcCA0LCAyMDI1
IGF0IDEwOjE14oCvQU0gVG9iaWFzIFBvd2Fsb3dza2kgdmlhIEdydWItZGV2ZWwKPGdydWItZGV2
ZWxAZ251Lm9yZz4gd3JvdGU6Cj4KPiBIaSwKPgo+IE9rIG5vZXhlYz1vZmYgaXMgbm90IGF2YWls
YWJsZSBhbnltb3JlIHNpbmNlIDIwMjIgaW4gbGludXgga2VybmVsLgo+Cj4gTXkgd29ya2luZyB3
b3JrYXJvdW5kIGZvciBub3cgaXMgYWRkaW5nIG1lbT00RyB0byBrZXJuZWwgY29tbWFuZGxpbmUu
Cj4KPiBBbnkgdmFsdWUgaGlnaGVyIHRoYW4gNEcgZG9lcyBub3Qgd29yayBhdCB0aGUgbW9tZW50
Lgo+Cj4gU28gc2VlbXMgZGVmaW5pdGx5IG1vcmUgYSBxZW11IGlzc3VlIGFuZCBncnViIGlzIG5v
dCB0byBibGFtZSBoZXJlLgo+Cj4gQmVzdCByZWdhcmRzCj4KPiBUb2JpYXMKPgo+IC0tCj4gVG9i
aWFzIFBvd2Fsb3dza2kKPiBBcmNoIExpbnV4IERldmVsb3BlciAodHBvd2EpCj4gaHR0cHM6Ly93
d3cuYXJjaGxpbnV4Lm9yZwo+IHRwb3dhQGFyY2hsaW51eC5vcmcKPgo+IEFyY2hib290IERldmVs
b3Blcgo+IGh0dHBzOi8vYXJjaGJvb3QuY29tCj4KPiBTdC4gTWFydGluLUFwb3RoZWtlCj4gSGVy
em9nLUdlb3JnLVN0ci4gMjUKPiA4OTQxNSBMYXVpbmdlbgo+IGh0dHBzOi8vd3d3LnN0LW1hcnRp
bi1hcG8uZGUKPiBpbmZvQHN0LW1hcnRpbi1hcG8uZGUKPgo+Cj4gX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX18KPiBHcnViLWRldmVsIG1haWxpbmcgbGlzdAo+
IEdydWItZGV2ZWxAZ251Lm9yZwo+IGh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3Rp
bmZvL2dydWItZGV2ZWwKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczov
L2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
