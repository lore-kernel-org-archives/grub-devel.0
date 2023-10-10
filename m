Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 0F849CD8CAC
	for <grub-devel@archiver.kernel.org>; Tue, 10 Oct 2023 18:01:26 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qqH2N-0007Xy-O4; Tue, 10 Oct 2023 14:00:55 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qqH2L-0007XR-BI
 for grub-devel@gnu.org; Tue, 10 Oct 2023 14:00:53 -0400
Received: from mail-vs1-xe2f.google.com ([2607:f8b0:4864:20::e2f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qqH2J-0004KW-Ff
 for grub-devel@gnu.org; Tue, 10 Oct 2023 14:00:53 -0400
Received: by mail-vs1-xe2f.google.com with SMTP id
 ada2fe7eead31-45271a44cc4so2288827137.2
 for <grub-devel@gnu.org>; Tue, 10 Oct 2023 11:00:50 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1696960849;
 x=1697565649; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to;
 bh=IiQHmFjyN9+mYL0IqwnhJbEhD0lhfQq9a9ObNgIFsng=;
 b=trEUYsP4TP0B/izmbQ6N5m27uawo0ey0IHx/6XAEtS7114uB1ChGTQgu0lmnSMm84v
 pHhM2TIIu8ezFRDVraQ2T7bAYfx3czWLId3gd+T2OThBE+mndn0hNCWyjPjknYo4pQXV
 zOL7n/nskMOag/QtcgyrFv5aQIAP2wJxQzxboQV2/wVv5EB2YyZhKS9Q4X6s2WMe8oG+
 pJzILCRUUcXlJa4Ou4jziE23YM1PEEldBkrxRuIu1zdBgCrHlj4etcUGIlO46ut8Hxef
 8fvXSOgFLF29tgLVzGGS7q4KQks3L5VncynsrfC6QHt3S5Y4DqMm/2wJwIGhFCPLn877
 Fktg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1696960850; x=1697565650;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=IiQHmFjyN9+mYL0IqwnhJbEhD0lhfQq9a9ObNgIFsng=;
 b=FE62aeea3QzyzrjvO2QLqyhj56xXSeps6uybI2AGdUlYwb24KxpSfwU4WolGZYqq1E
 1U7qdh8ftyOrHwz9TKsWMfLl/LHbOiP3Ci0Jr2CfeeokgV1rfxVSbDda3HH6tnnd/MBk
 Hl7cgjh565qUK0vJ8CKt8BjtNF5jFPxjJBUteptfXdNFwnnCquigfDngPK6W+ffda/Br
 jkRfUkzqrfso5WSdLNBsm+66LTxW9LkQqK2OQr6xhHefchEmsER9tadA0POeLrtzP+Uc
 8K6QmD7PkB9D6W6anczAA4ekFWgaDn65evoWr4V5WwTqljf826fnrBepJom3w5C6+Sq6
 MfvQ==
X-Gm-Message-State: AOJu0Yw0PQ+BRbLMJyY3QLoBQ6Gi9Nu3csiZbe2bfjSlWZbzAEUz3KNu
 DaC6ZyAcrG0ntJG21VFrU5Wr2ZY40LVKWIc+cZA=
X-Google-Smtp-Source: AGHT+IFw7GzKtKFhfx+v/xmu533gwtwXNSBdeQyXENGwlRHCAyAoGwDMCM5UrScuBwpLxHaxS6hRmg==
X-Received: by 2002:a67:fd4b:0:b0:452:8452:8a90 with SMTP id
 g11-20020a67fd4b000000b0045284528a90mr17799429vsr.0.1696960849652; 
 Tue, 10 Oct 2023 11:00:49 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.249])
 by smtp.gmail.com with ESMTPSA id
 m21-20020a05610206d500b0045765b2ec50sm1566407vsg.20.2023.10.10.11.00.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 10 Oct 2023 11:00:49 -0700 (PDT)
Date: Tue, 10 Oct 2023 13:00:41 -0500
From: Glenn Washburn <development@efficientek.com>
To: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH 0/13] Fix compilation on various *BSD
Message-ID: <20231010130041.7b8211a4@crass-HP-ZBook-15-G2>
In-Reply-To: <CAEaD8JO6MEgrDc-8m72VHjsbG=EJ-EFuQ=e+r77zaspehmJosQ@mail.gmail.com>
References: <CAEaD8JO6MEgrDc-8m72VHjsbG=EJ-EFuQ=e+r77zaspehmJosQ@mail.gmail.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.37; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::e2f;
 envelope-from=development@efficientek.com; helo=mail-vs1-xe2f.google.com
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

T24gU3VuLCA4IE9jdCAyMDIzIDE1OjU0OjE3ICswMjAwCiJWbGFkaW1pciAncGhjb2RlcicgU2Vy
YmluZW5rbyIgPHBoY29kZXJAZ21haWwuY29tPiB3cm90ZToKCj4gSSBleHBlcmllbmNlZCBzZXZl
cmFsIGJ1aWxkIGZhaWx1cmVzIGFuZCBwcm9ibGVtcyBvbiAqQlNELiBIZXJlIGFyZSB0aGUKPiBw
YXRjaGVzIHRvIGZpeCB0aGVtCgpJdCB3b3VsZCBiZSBuaWNlIGlmIHlvdSB3b3VsZCBzZW5kIHlv
dXIgcGF0Y2ggc2VyaWVzIHRocmVhZGVkIGFuZCBoYXZlCnRoZSBwYXRjaCBpbiB0aGUgYm9keSwg
bm90IGFzIGFuIGF0dGFjaG1lbnQuIFlvdSd2ZSBzZW50IHNldmVyYWwgc2VyaWVzCnRvIHRoZSBs
aXN0IGFuZCBpdHMgaGFyZCB0byBkaXNlbnRhbmdsZSB0aGVtLiBJdCdsbCBnZXQgd29yc2UgaWYK
cGF0Y2hlcyBpbiBhIHNlcmllcyBnZXQgcmVwbGllZCB0byAod2hlbiB0aHJlYWRzIGFyZSBzb3J0
ZWQgYnkgZGF0ZSBvZgpsYXN0IHJlcGx5IGluIHRocmVhZCBhcyBlYWNoIHBhdGNoIHdpbGwgYmUg
aXRzIG93biB0aHJlYWQpLgoKR2xlbm4KCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9y
ZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
