Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 13A72C001B0
	for <grub-devel@archiver.kernel.org>; Tue, 15 Aug 2023 17:32:17 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qVxtb-0002s2-8b; Tue, 15 Aug 2023 13:31:55 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qVxtZ-0002ru-IG
 for grub-devel@gnu.org; Tue, 15 Aug 2023 13:31:53 -0400
Received: from mail-qk1-x72d.google.com ([2607:f8b0:4864:20::72d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qVxtW-0001oC-MI
 for grub-devel@gnu.org; Tue, 15 Aug 2023 13:31:53 -0400
Received: by mail-qk1-x72d.google.com with SMTP id
 af79cd13be357-7679ea01e16so441901085a.2
 for <grub-devel@gnu.org>; Tue, 15 Aug 2023 10:31:49 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20221208.gappssmtp.com; s=20221208; t=1692120709;
 x=1692725509; 
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to;
 bh=qfsDk8xsnQm4gZAas78kOFdTkPaqC1RKrRmMXXKxbO4=;
 b=K83vl8gIP+J91h6Wc4mVwxTYahRTGv4AcQKPBBiaEnh7VW8tbdshE8VP10Hr0mhvVi
 HysWlG6nu5Esm0Bw3/xyXjWygZMBvfToPgGpHdOMeiathPC890ZOPXhCZcZAxNWbaB/J
 0IEl7GjRrRGtGWGHRDRNYQCSu1o0CslDc/JX7QtdWFR0pLs0JE0d3chBFWDeqIVb3gPT
 Z4aATmYgqt9zKtJJITR/9jN+RSI9Mrl86AQUq6PiXW3p5BPt5u0jXlHcZ/3kBTMjsvf9
 Z/3fs0B8PFhTpLor+EiqCwh7AOFpxAKKZ4ClDNOANHh9GNTMIXiFN1kdlVCzz6I5xTfo
 ++IA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1692120709; x=1692725509;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=qfsDk8xsnQm4gZAas78kOFdTkPaqC1RKrRmMXXKxbO4=;
 b=K+6PVydh1lrm+mGlNOLREo41OHQScDxRS8ELZvBn/IqbUBPHZlRpEAcM+tVbr7yYZv
 jlMQjmctit6UkJqDmTl+XZyWF5a4aW4CUujfM6Xvtgc/0NPThDSykB84BBbrmV+QHslQ
 qEFyJ3YhEgNYd4VNGYV/P7sp2xOUpvcouamP9pd7TECRh54Qu4Qt5TnAkNrEO247/k/9
 F4ckLRPV9OeAQE5EEpPipdsGAcV/EeDZT1e3OVY0MLlGWsdHYxS7t1DBhYrbiIf7KEeY
 E7rJbFsuXN0HEr8Rt0V8KAHY2/VYoJ2L66Tqmke+0cYBQqt9s/BbSuFW84mwGA2x6nPW
 Gv7w==
X-Gm-Message-State: AOJu0YwjDuIR16XmgXc20H/U9HqgOPoDBE6VgVpGVb8fOUNQ5Wzleikh
 r78hUzLErvBAhjzS8crIApqmXWknpCVNxhfEkB4=
X-Google-Smtp-Source: AGHT+IFnk7uOGmHm2quuKsyuIrpq371t0i27Y75fdGOns32DnCkdeVR11bxXmVTZ9mU8zVIuP4JfnQ==
X-Received: by 2002:a0c:f104:0:b0:641:b06b:a861 with SMTP id
 i4-20020a0cf104000000b00641b06ba861mr13980962qvl.16.1692120708848; 
 Tue, 15 Aug 2023 10:31:48 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.249])
 by smtp.gmail.com with ESMTPSA id
 z16-20020a0cda90000000b0063cf9478fddsm3156246qvj.128.2023.08.15.10.31.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Aug 2023 10:31:48 -0700 (PDT)
Date: Tue, 15 Aug 2023 12:31:29 -0500
From: Glenn Washburn <development@efficientek.com>
To: Olaf Hering <olaf@aepfle.de>
Cc: Daniel Kiper <dkiper@net-space.pl>, The development of GNU GRUB
 <grub-devel@gnu.org>, xxc3ncoredxx@gmail.com
Subject: Re: [PATCH v3] docs: Add debugging chapter to development
 documentation
Message-ID: <20230815123129.57bc8207@crass-HP-ZBook-15-G2>
In-Reply-To: <20230815101407.6123b042.olaf@aepfle.de>
References: <20230606054839.212197-1-development@efficientek.com>
 <ZIquBbQsf53q6NYb@dj3ntoo>
 <20230615110609.63hpjjf3kzfp3nye@tomti.i.net-space.pl>
 <20230815101407.6123b042.olaf@aepfle.de>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.37; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::72d;
 envelope-from=development@efficientek.com; helo=mail-qk1-x72d.google.com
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

T24gVHVlLCAxNSBBdWcgMjAyMyAxMDoxNDowNyArMDIwMApPbGFmIEhlcmluZyA8b2xhZkBhZXBm
bGUuZGU+IHdyb3RlOgoKPiBUaHUsIDE1IEp1biAyMDIzIDEzOjA2OjA5ICswMjAwIERhbmllbCBL
aXBlciA8ZGtpcGVyQG5ldC1zcGFjZS5wbD46Cj4gCj4gPiBSaWdodCBub3cgcGF0Y2ggaXMgaW4g
dGhlIGdpdCByZXBvLiBJZiB5b3Ugd2FudCB0byBpbXByb3ZlIHRoYXQgcGFydCBvZgo+ID4gZG9j
IHBsZWFzZSBzZW5kIGEgZml4IHRvIGdydWItZGV2ZWwgYW5kIENDIGludGVyZXN0ZWQgZm9sa3Mu
Cj4gCj4gWWVhaCwgdGhhdCBpcyB2ZXJ5IHVuZm9ydHVuYXRlLCBiZWNhdXNlIGl0IGJyZWFrcyB0
aGUgYnVpbGQ6Cj4gaHR0cHM6Ly9saXN0cy5nbnUub3JnL2FyY2hpdmUvaHRtbC9idWctZ3J1Yi8y
MDIzLTA2L21zZzAwMDA2Lmh0bWwKPiAKPiA1YTNkMmI0NzQyZGZlNGJmZTJiNTFmN2I3MTJiYzEw
N2Y3NWU4NGVkIGlzIHRoZSBmaXJzdCBiYWQgY29tbWl0Cj4gCj4gRm9yIHNvbWUgcmVhc29uIHRo
ZXJlIGlzIG5vIC0tZGlzYWJsZS1kb2NzIGZvciBjb25maWd1cmU/CgpJJ20gbm90IHNlZWluZyB0
aGlzIGlzc3VlIHdoZW4gYnVpbGRpbmcgb24gRGViaWFuIDExLiBJJ20gc3VjY2Vzc2Z1bGx5CmJ1
aWxkaW5nIHRoZSBpbmZvLCBodG1sLCBhbmQgcGRmIGRvY3VtZW50YXRpb24gZnJvbSB0aGUgdGV4
aSBmaWxlcwp1c2luZyBkZWJpYW5zIHRleGluZm8gcGFja2FnZSBhdCB2ZXJzaW9uIDYuNy4wLmRm
c2cuMi02LiBBcmUgeW91IHN1cmUKeW91IGFyZSBidWlsZGluZyBmcm9tIGNsZWFuIHNvdXJjZXM/
IFdoYXQgdmVyc2lvbiBvZiB0ZXhpbmZvIGFyZSB5b3UgYXQ/CgpHbGVubgoKCl9fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBs
aXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0
aW5mby9ncnViLWRldmVsCg==
