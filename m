Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id F2278CCD187
	for <grub-devel@archiver.kernel.org>; Fri, 10 Oct 2025 22:11:18 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v7LK3-0000Wc-PG; Fri, 10 Oct 2025 18:10:47 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ngompa13@gmail.com>)
 id 1v7LK1-0000WJ-Ui
 for grub-devel@gnu.org; Fri, 10 Oct 2025 18:10:45 -0400
Received: from mail-ot1-x32e.google.com ([2607:f8b0:4864:20::32e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <ngompa13@gmail.com>)
 id 1v7LJz-0000hm-SX
 for grub-devel@gnu.org; Fri, 10 Oct 2025 18:10:45 -0400
Received: by mail-ot1-x32e.google.com with SMTP id
 46e09a7af769-7b97ce4fc60so812262a34.0
 for <grub-devel@gnu.org>; Fri, 10 Oct 2025 15:10:43 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1760134242; x=1760739042; darn=gnu.org;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=notHGWQN3o0vQehLypbVGBT0vOyIu464rMB1ncjPELs=;
 b=ecCu1w7A4Qyba7I5FvBOIFdjqesA787RjRA31gSGudJie4otJ6c4RER/UFt+79Qv0R
 HflXqtSAKBD/fhPTMLEB3yWILE8OwaN0XEf4Q/aKTw1kyoaJnQcx1BlLWxBskMQeuyP0
 9s2/9JcageCBNTUDH7iLPYVC/Q5a23XiW8kz31IVcDoL4WUE9a7fObiQo1F8qItZGiRA
 EbH+OdTXUOZVZhpkFEKuUV+ofltFkLU13DWIkDxruGqdulJqs06B9Z9hDsMF/AzNk/Po
 KpuZSNJP8lHRK+Ns3GXpo9PUElgYS3FassVQdnTzb+VFJ4yUyYlk2bhirZExnfG9zCJE
 qV/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1760134242; x=1760739042;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=notHGWQN3o0vQehLypbVGBT0vOyIu464rMB1ncjPELs=;
 b=szT5foiJqvw3j0Ewed9/WOu1nsACVyfRAghBWA0nt4DjQ9I8hefO3LEosXCUV7qF0h
 PY3BXZI76oxta6VfBoTw476qGWRRKfnHqbzXVCtTczVOT7mfF0XnqRja8ND16abA53sB
 UxLA3fZ/tZgzIIAekNnZGZAG+QKsmh11T1bfiFnkNN0uhdC4CsAohF5z18EO0yP1fe7w
 JK2fDocpJzQ+qxz6wMxn/1n53MBC6Q0B5TRr/HuukQvmHiqSWjMUyvaYxIwAiYWpRAv9
 KeKD2eDfAPHV8dGkjq5ye9n6CfqTN6GNrZaoEMksrQV5VEHH+YhEEn0Muzbls2a8ozqR
 aBHg==
X-Gm-Message-State: AOJu0YxcuE1pBcnRZKdY73nu6wqzQ9NLJNZu6v/m9TXgvNJkef67UN/v
 yC4dzOj0ymSDAcknRkH/QFGOKelXaFosU8rZFRj6IOlzRDUz1tP7kPmBJMqWzuy820k7CQkqE0R
 fCJqVGBWkzDRi+KTs949Iy0svH6sYngI=
X-Gm-Gg: ASbGncvb+gXbKfY5byyXfIjekZIn8/garl7lc0dSDcCtGgmjmWQz0AGqehWToZ0FqLz
 9/ub7JhqtWgOP24XEw7TklUWBYWtwdhXkn51QZ2oH8+BLwSw4CCaF7Xutq621mwwD2GbPllL2D/
 Ay7Z6lJwdY7Q/TH/bwMNn4Os8q0sLW7f0p5KiQVw/hPqAsp3LXoauqwgUxpDjy/k+lsrs//wlCU
 M2a3x9XMSsuwBOitvbzYd3V8rKI+xDf+390KT2lg+LV3HKyoBuISiIk4NZjbQkqK1RH6cqKI5nk
 IhoPuQ==
X-Google-Smtp-Source: AGHT+IFpbVqzVhD/nfe1If2jcIHw1IyetU+Zs6bmLiYb4/x9+LVZoxi0Z14ESqECZlRd81we3qf2hxZsyRPvKTqlBCM=
X-Received: by 2002:a05:6830:6481:b0:7ad:739e:446e with SMTP id
 46e09a7af769-7c0df7f5fe8mr6702077a34.29.1760134241660; Fri, 10 Oct 2025
 15:10:41 -0700 (PDT)
MIME-Version: 1.0
References: <20251009071845.318828-1-mchang@suse.com>
 <20251009071845.318828-13-mchang@suse.com>
In-Reply-To: <20251009071845.318828-13-mchang@suse.com>
From: Neal Gompa <ngompa13@gmail.com>
Date: Fri, 10 Oct 2025 18:10:04 -0400
X-Gm-Features: AS18NWBxQ6__cvOhDsKxGYzkc2o4u9izw2IlbKnoQ_2HuQaGcq9CqsXIYj0dGWc
Message-ID: <CAEg-Je-h0Lpm-g3vqf+ruRbwFEWFhS88Oj+zfjttx072FkwHRw@mail.gmail.com>
Subject: Re: [PATCH v4 12/12] btrfs: update doc link for bootloader support
To: Michael Chang <mchang@suse.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
 Marta Lewandowska <mlewando@redhat.com>
Received-SPF: pass client-ip=2607:f8b0:4864:20::32e;
 envelope-from=ngompa13@gmail.com; helo=mail-ot1-x32e.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gVGh1LCBPY3QgOSwgMjAyNSBhdCAzOjE54oCvQU0gTWljaGFlbCBDaGFuZyA8bWNoYW5nQHN1
c2UuY29tPiB3cm90ZToKPgo+IFRoZSBvbGQgd2lraSBsaW5rIGlzIG9ic29sZXRlIGFuZCBubyBs
b25nZXIgdXBkYXRlZCwgY2hhbmdlIGl0IHRvIHRoZQo+IGN1cnJlbnQgZG9jdW1lbnRhdGlvbi4K
Pgo+IFNpZ25lZC1vZmYtYnk6IE1pY2hhZWwgQ2hhbmcgPG1jaGFuZ0BzdXNlLmNvbT4KPiAtLS0K
PiAgZ3J1Yi1jb3JlL2ZzL2J0cmZzLmMgfCAyICstCj4gIDEgZmlsZSBjaGFuZ2VkLCAxIGluc2Vy
dGlvbigrKSwgMSBkZWxldGlvbigtKQo+CgpNYWtlcyBzZW5zZSwgdGhvdWdoIEkgd291bGQgYWxz
byBiZSBva2F5IHdpdGgganVzdCByZWZlcmVuY2luZyBpdCBieQp0aGUgbWFuIHBhZ2UgYXMgImJ0
cmZzKDUpIiBpbnN0ZWFkLgoKU2luY2UgdGhpcyBpcyBhIG1vcmUgYWNjdXJhdGUgbGluaywgaXQn
cyBmaW5lIHdpdGggbWUuCgpSZXZpZXdlZC1ieTogTmVhbCBHb21wYSA8bmdvbXBhMTNAZ21haWwu
Y29tPgoKCgotLSAK55yf5a6f44Gv44GE44Gk44KC5LiA44Gk77yBLyBBbHdheXMsIHRoZXJlJ3Mg
b25seSBvbmUgdHJ1dGghCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6
Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
