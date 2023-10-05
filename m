Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B3DDDE92729
	for <grub-devel@archiver.kernel.org>; Thu,  5 Oct 2023 19:10:49 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qoTk1-0005t9-9R; Thu, 05 Oct 2023 15:10:33 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qoTjt-00059O-C9
 for grub-devel@gnu.org; Thu, 05 Oct 2023 15:10:26 -0400
Received: from mail-qv1-xf32.google.com ([2607:f8b0:4864:20::f32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qoTjl-0004zt-Jw
 for grub-devel@gnu.org; Thu, 05 Oct 2023 15:10:23 -0400
Received: by mail-qv1-xf32.google.com with SMTP id
 6a1803df08f44-65b0ffbf36aso7080266d6.1
 for <grub-devel@gnu.org>; Thu, 05 Oct 2023 12:10:14 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1696533013;
 x=1697137813; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to;
 bh=ljkiSOGXkKPFmCXg38l3OjApQLdl4ACdeLPRjeTuxRo=;
 b=cdE8Df8v0nbBeK1nbo5HaiC07PZuDQaOhicKxLuI1hTziFKSGicgwEZ2V+9G+YKUeg
 /ltUledJzjBfIgwCO16w7Fi4bN3Rxf3x+Myo8hBWSYPtnelVB3JMgoC7w3H2FVlPMHAi
 oEN5PaARONafLKSRwZl/FR5dyvU2KUZfepwMaNRgLRxoWdczSh38C+wbCVry+wCTtY+E
 hLXQBInTPTY0ubdmhLCZ9sOxFghWDQCk4TyCLHDTrytS1vKF9hScaPmunDxdq5WtR1Os
 GFcJ9lfVyDJVp7GnSxP6iYYdGVq06olKhpEbCUgFH1KHmIU7fdnqiQ4tlVklHttkm1Ae
 Beow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1696533013; x=1697137813;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=ljkiSOGXkKPFmCXg38l3OjApQLdl4ACdeLPRjeTuxRo=;
 b=gIcEpG8M7011lGSnd+tOWIO6ZgAsR9HqVHbk2KQ+6ltqYQw8te44i0aFoFiu8dmmz6
 5jAyNlUNWzXSTiaskr3a8/3A4wq1O5xeLQeFbo/U7GlUp3YQNZwknPS/6oxiJDhPcaqX
 wNYop436dLBHqnqwHZeOg+Pw5pRs93Yl3ffgVXbSvPzu9q041zZNL7kQCZijU2NAlgXk
 /jsOPGe0IjR99ErQVqshk27FSAxA1cdFEVDtGtS8DdSJbgO2bFKyh9B4K2IGo+Qf1cbH
 vu+Tf3uj3EQJhANgEqNTIhTtIisS49FRKbSls+SId3ewv8GrLKSgbKCITOxnpIRYhaGi
 6/1g==
X-Gm-Message-State: AOJu0YwqnnNLRk8vrqNT/SW0watrw0LrgN7cyJG7vyJ+pDtFKPR0azKR
 Zn29TGtheB0/zsLoe0pJW+1IWsm6WJPZbit7QHw=
X-Google-Smtp-Source: AGHT+IE6QYhpD2EjNOfCpA9cF4m9LOEMcSCScFYj+GWH+UI1tkHJ6v/KqLBtH48EH9gtmhwy5RY5fg==
X-Received: by 2002:a0c:dd90:0:b0:658:31cd:aa60 with SMTP id
 v16-20020a0cdd90000000b0065831cdaa60mr6250810qvk.28.1696533013219; 
 Thu, 05 Oct 2023 12:10:13 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.249])
 by smtp.gmail.com with ESMTPSA id
 r6-20020a0c8d06000000b0065655bb349csm718495qvb.141.2023.10.05.12.10.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 05 Oct 2023 12:10:12 -0700 (PDT)
Date: Thu, 5 Oct 2023 14:09:57 -0500
From: Glenn Washburn <development@efficientek.com>
To: ValdikSS via Grub-devel <grub-devel@gnu.org>
Cc: ValdikSS <iam@valdikss.org.ru>
Subject: Re: [PATCH 0/2] disk: use maximum number of sectors for LBA
Message-ID: <20231005140957.7633d2c8@crass-HP-ZBook-15-G2>
In-Reply-To: <20230706214750.74065-1-iam@valdikss.org.ru>
References: <20230706214750.74065-1-iam@valdikss.org.ru>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.37; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::f32;
 envelope-from=development@efficientek.com; helo=mail-qv1-xf32.google.com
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

T24gRnJpLCAgNyBKdWwgMjAyMyAwMDozOTo0NiArMDMwMApWYWxkaWtTUyB2aWEgR3J1Yi1kZXZl
bCA8Z3J1Yi1kZXZlbEBnbnUub3JnPiB3cm90ZToKCj4gR1JVQjIgbGltaXRzIG51bWJlciBvZiBz
ZWN0b3JzIHJlYWQgYXQgb25jZSBpbiBMQkEgbW9kZSB0byB0aGUKPiBudW1iZXIgcmVwb3J0ZWQg
aW4gQ0hTIGRpc2sgZ2VvbWV0cnkgYnkgQklPUy4KPiBUaGlzIGlzIHVubmVjZXNzYXJ5LCBhcyBJ
Qk0vTVMgSU5UMTMgRXh0ZW5zaW9ucyBhbGxvd3MgcmVhZGluZwo+IHVwIHRvIDEyNyBzZWN0b3Jz
IGluIGEgc2luZ2xlIGNhbGwuCgpQbGVhc2UgcHJvdmlkZSBtb3JlIGRvY3VtZW50YXRpb24gZm9y
IHRoaXMuIFdpa2lwZWRpYVsxXSBzdWdnZXN0cyB0aGF0CklCTS9NUyBJTlQxMyBFeHRlbnNpb25z
IGFsbG93cyByZWFkaW5nIHVwIHRvIDY0SyBzZWN0b3JzIGluIGEgc2luZ2xlCmNhbGwuIEJ1dCB0
aGF0ICJzb21lIFBob2VuaXggQklPU2VzIGFyZSBsaW1pdGVkIHRvIGEgbWF4aW11bSBvZiAxMjcK
c2VjdG9ycyIuIFNvIHRoZSBhYm92ZSBzZWVtcyBtaXNsZWFkaW5nLgoKPiAKPiBUaGlzIGZpeGVz
IGdyZWF0bHkgaW5jcmVhc2VkIGJvb3QgdGltZXMgb24gV1lTRSBDMTBMRSB4ODYgdGhpbgo+IGNs
aWVudCB3aXRoIFBob2VuaXggYmlvcy4KPiAKPiBTZWU6IGh0dHBzOi8vbGlzdHMuZ251Lm9yZy9h
cmNoaXZlL2h0bWwvZ3J1Yi1kZXZlbC8yMDIzLTA3L21zZzAwMDAxLmh0bWwKCkZpcnN0LCB0aGlz
IHNlZW1zIHJpc2t5IHRvIG1lIHRvIGJlIGFkZGVkIGZvciB0aGUgcmVsZWFzZS4gIFdoeSBkbyB3
ZQpiZWxpZXZlIHRoYXQgc29tZSBvdGhlciBiaW9zIGRvZXNuJ3QgaGF2ZSBhIGxpbWl0IGxlc3Mg
dGhhbiAxMjc/CgpBbHNvLCBiYXNlZCBvbiByZWFkaW5nIHRoZSBlbWFpbCBpbiB0aGUgbGluayBh
Ym92ZSwgYW0gSSBjb3JyZWN0IGluCmNvbmNsdWRpbmcgdGhhdCB5b3VyIGJpb3Mgc2V0IHRoZSBD
SFMgdmFsdWVzIHJldHVybmVkIGluCmdydWJfYmlvc2Rpc2tfcndfaW50MTNfZXh0ZW5zaW9ucygp
IGZyb20gdGhlIHZhbHVlcyBpbiB0aGUgTUJSPwoKR2xlbm4KClsxXQpodHRwczovL2VuLndpa2lw
ZWRpYS5vcmcvd2lraS9JTlRfMTNII0lOVF8xM2hfQUg9NDJoOl9FeHRlbmRlZF9SZWFkX1NlY3Rv
cnNfRnJvbV9Ecml2ZQoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8v
bGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
