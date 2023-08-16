Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id CA071C001B0
	for <grub-devel@archiver.kernel.org>; Wed, 16 Aug 2023 05:30:21 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qW96F-0003ZU-N7; Wed, 16 Aug 2023 01:29:43 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qW96C-0003Xa-Ul
 for grub-devel@gnu.org; Wed, 16 Aug 2023 01:29:41 -0400
Received: from mail-pf1-x42a.google.com ([2607:f8b0:4864:20::42a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qW96A-0002AC-9w
 for grub-devel@gnu.org; Wed, 16 Aug 2023 01:29:40 -0400
Received: by mail-pf1-x42a.google.com with SMTP id
 d2e1a72fcca58-686be3cbea0so4801404b3a.0
 for <grub-devel@gnu.org>; Tue, 15 Aug 2023 22:29:37 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20221208.gappssmtp.com; s=20221208; t=1692163776;
 x=1692768576; 
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to;
 bh=3oAbxIobCBLmvw6yaXLhpHp8ZIL2NroHku8/eLDOQpQ=;
 b=gxhxLUBCQM9cU+7bkEtSUcICciHu7GgqhdFfF4J+S9cARBeQnwZgxlnOMu3/3RhwMU
 8OAA/+fhfS/ApMWbrvVRrRUi2zRAvk4DZn9E2c7tEB+BihW7TCQCLgMLS8HSuNBAoElA
 nS296wWdz5SBwBH3snomxSCffjlaCrboLOoe1kFuLmZxYMIWCEh8DO6jauZruY2NfpCx
 mTzD63cYjqE5ninVd8JzJpINehY8rvZJVZqBevIQvqaxkzi00GJ2iHC6C2qlvYvx/jbV
 5KVBCNpS9OTugVZ5KUl/p/ArLOAY9q1ZRRpZj8vCaDvH72m959NfG2DeJ2eyUCdYnmYR
 Z+nQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1692163776; x=1692768576;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=3oAbxIobCBLmvw6yaXLhpHp8ZIL2NroHku8/eLDOQpQ=;
 b=DVs7T46UrKLug6fZA9jWrkN94EwTKjHA9qduzfMss5p392qz5krk0U6TH6ve5jOghD
 W8jDIY8qpWhNFjAwJuwTIOA7X5N6DEmjdfQJJ+epFRCJ27oqq4k7H29qsjwDw+0l5zie
 2NS3JHxtbgmYiQh7CFJpnbjk5FYrIMNQr2RFzes1a6wgKMHWLTTZwcwHbpfWtUmiCD4T
 F2r7Z39qj7Tq0Pos2qd/u7YCwgSfgxxDUZeiFKy6690i+I2dtmhgx8aEC3hkLLQREBYl
 M3LzrpQCtkvzgL7ljcT0UZCq19hEMGk6k8aLHfpqbgs+2yzZfxiblOnriYJCXGdv9IkF
 A7sQ==
X-Gm-Message-State: AOJu0YxzXl6nA3evnB0IHrkPOnDScNrZBz2dPub+UThZ3UPrtTwgxbej
 iFhQEszmglb79Jto5G+Z98gy30PieMTZvgMjrWBVdQ==
X-Google-Smtp-Source: AGHT+IHnhdwA4Ckk67pAfFbAb8ayqqJlBkNtBRTgAgE7Ehb9IrEZ7nNOCAqICf7CtBQqx3WH2fMGvA==
X-Received: by 2002:a05:6a20:3944:b0:133:5da8:2fa7 with SMTP id
 r4-20020a056a20394400b001335da82fa7mr5109703pzg.25.1692163775857; 
 Tue, 15 Aug 2023 22:29:35 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([199.254.238.56])
 by smtp.gmail.com with ESMTPSA id
 n21-20020a637215000000b0056420d3cd20sm11105876pgc.71.2023.08.15.22.29.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Aug 2023 22:29:35 -0700 (PDT)
Date: Wed, 16 Aug 2023 00:29:28 -0500
From: Glenn Washburn <development@efficientek.com>
To: Olaf Hering <olaf@aepfle.de>
Cc: Daniel Kiper <dkiper@net-space.pl>, The development of GNU GRUB
 <grub-devel@gnu.org>, xxc3ncoredxx@gmail.com
Subject: Re: [PATCH v3] docs: Add debugging chapter to development
 documentation
Message-ID: <20230816002928.2035689d@crass-HP-ZBook-15-G2>
In-Reply-To: <20230815223708.779e712d.olaf@aepfle.de>
References: <20230606054839.212197-1-development@efficientek.com>
 <ZIquBbQsf53q6NYb@dj3ntoo>
 <20230615110609.63hpjjf3kzfp3nye@tomti.i.net-space.pl>
 <20230815101407.6123b042.olaf@aepfle.de>
 <20230815123129.57bc8207@crass-HP-ZBook-15-G2>
 <20230815223708.779e712d.olaf@aepfle.de>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.37; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::42a;
 envelope-from=development@efficientek.com; helo=mail-pf1-x42a.google.com
X-Spam_score_int: 14
X-Spam_score: 1.4
X-Spam_bar: +
X-Spam_report: (1.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1, DKIM_VALID=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_SBL_CSS=3.335, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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

T24gVHVlLCAxNSBBdWcgMjAyMyAyMjozNzowOCArMDIwMApPbGFmIEhlcmluZyA8b2xhZkBhZXBm
bGUuZGU+IHdyb3RlOgoKPiBUdWUsIDE1IEF1ZyAyMDIzIDEyOjMxOjI5IC0wNTAwIEdsZW5uIFdh
c2hidXJuIDxkZXZlbG9wbWVudEBlZmZpY2llbnRlay5jb20+Ogo+IAo+ID4gSSdtIG5vdCBzZWVp
bmcgdGhpcyBpc3N1ZSB3aGVuIGJ1aWxkaW5nIG9uIERlYmlhbiAxMS4gSSdtIHN1Y2Nlc3NmdWxs
eQo+ID4gYnVpbGRpbmcgdGhlIGluZm8sIGh0bWwsIGFuZCBwZGYgZG9jdW1lbnRhdGlvbiBmcm9t
IHRoZSB0ZXhpIGZpbGVzCj4gPiB1c2luZyBkZWJpYW5zIHRleGluZm8gcGFja2FnZSBhdCB2ZXJz
aW9uIDYuNy4wLmRmc2cuMi02LiBBcmUgeW91IHN1cmUKPiA+IHlvdSBhcmUgYnVpbGRpbmcgZnJv
bSBjbGVhbiBzb3VyY2VzPyBXaGF0IHZlcnNpb24gb2YgdGV4aW5mbyBhcmUgeW91IGF0Pwo+IAo+
IFRoZSBzb3VyY2VzIGFyZSBjbGVhbiwgbWFrZWluZm8gNC4xM2EgaXMgdXNlZC4KCklzIHRoYXQg
YSA2KyB5ZWFyIG9sZCB2ZXJzaW9uWzFdPwoKIEhlcmUncyBteSBvdXRwdXQ6CgokIG1ha2VpbmZv
IC0tdmVyc2lvbgp0ZXhpMmFueSAoR05VIHRleGluZm8pIDYuNwoKQW55d2F5LCBzaW5jZSB5b3Un
cmUgdGhlIGZpcnN0IGFuZCAqc28gZmFyKiBvbmx5IHBlcnNvbiBzZWVpbmcgdGhpcywKY291bGQg
eW91IHN1Ym1pdCBhIHBhdGNoIHRoYXQgZml4ZXMgdGhpcyBmb3IgeW91PyBJdCB3b3VsZCBiZSBn
cmVhdCB0bwpzdXBwb3J0IG9sZGVyIG1ha2VpbmZvcyAoaWYgdGhhdCBpcyBpbmRlZWQgdGhlIGlz
c3VlKSBpbiB0aGUgdXBjb21pbmcKcmVsZWFzZS4KCkdsZW5uCgpbMV0gaHR0cHM6Ly9saXN0cy5n
bnUub3JnL2FyY2hpdmUvaHRtbC9idWctZ251bGliLzIwMTYtMDYvbXNnMDAwMTcuaHRtbAoKX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBt
YWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWls
bWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
