Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 0CBDAE81E1F
	for <grub-devel@archiver.kernel.org>; Fri,  6 Oct 2023 18:34:27 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qopeK-0003LK-Sm; Fri, 06 Oct 2023 14:34:09 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qopeJ-0003Ky-DL
 for grub-devel@gnu.org; Fri, 06 Oct 2023 14:34:07 -0400
Received: from mail-qk1-x732.google.com ([2607:f8b0:4864:20::732])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qopeE-0005UU-2b
 for grub-devel@gnu.org; Fri, 06 Oct 2023 14:34:07 -0400
Received: by mail-qk1-x732.google.com with SMTP id
 af79cd13be357-77409065623so154882585a.0
 for <grub-devel@gnu.org>; Fri, 06 Oct 2023 11:34:01 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1696617241;
 x=1697222041; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to;
 bh=z7H3MUMKO6AXYgF4wEUQX/S5AJ1HnLN//2X7SzAw218=;
 b=qTePC9v7tyWbW0865prxGslAT3jZkeEj72QBCb6bALQlRqjQBVBSBDjK7jL/Q6pIfr
 Bl169/omu2ab3XByBWQbl4xhOzZWgDSbjNW7esqW/ioYNgkgixwxQaNAK6teKDuQOM5M
 +JHykoW5PAFZH0zTLRBGuh/+8F4ZS5xP0JLewgvZ9dl9L0Wd3QehjOZMyY4JF5qEpSR1
 i9A+Sg39zoiGyG3+kyvrGzQmxnBXgXOo/TfWLU5O+b8qPiWqGp65PW6mXQg4v74A/L79
 ra/g2xNVL20f15H5g4pp2XM+z6Xp2IPV9fGSG3oFAjRZa3voZqOyRPCBdU+Sfdt6pS8K
 zTHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1696617241; x=1697222041;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=z7H3MUMKO6AXYgF4wEUQX/S5AJ1HnLN//2X7SzAw218=;
 b=c4wltf5c8YWttTb8UCum2e6UI0j1uqdVcvktx3mIELvV96WHN00IFMb13lhthVt1/P
 mrxJERoPUCrbHSv//ku1D4xB/27IQ07qvZcvf69GSHOoi6cMrJ+goMM7myDmi7u7FuDV
 IU7UV0PFhqK6icNd7MVxkMiayD/aCidjS8CuiZART+kbczY2cYr0dL90J0xKiphJwE8X
 xY4nYtmTiIEnL4j6sDBhYrNWYly28DfOcVuzsX7a9BmKafvE27GKrRBWjFr4F+jLAKdA
 iimX3xtBV5rTBQ7LCVCGJCdU/x8y0fXgS/0DrdV0gTjtTH3P+s3uS604BM/hqcmlrt1g
 FLMA==
X-Gm-Message-State: AOJu0YxWi4dEqGBDX4UrpRvGVuvpaknIRzcTPYh2bN9XDDHU3a4IeYH7
 hs+OwVCoxn3/U5yus834Zx6TcQ==
X-Google-Smtp-Source: AGHT+IH9joLazBRvyHdjmsnPoEgphtAN9MHGw+QErBWdCGoZKh1+LP3qUAOwL1vGFRyrtsGHYoUp6Q==
X-Received: by 2002:a05:620a:c0e:b0:775:6a05:80ed with SMTP id
 l14-20020a05620a0c0e00b007756a0580edmr7437317qki.48.1696617240779; 
 Fri, 06 Oct 2023 11:34:00 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.249])
 by smtp.gmail.com with ESMTPSA id
 cx26-20020a05620a51da00b007756736aee0sm1487017qkb.115.2023.10.06.11.33.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 06 Oct 2023 11:34:00 -0700 (PDT)
Date: Fri, 6 Oct 2023 13:33:51 -0500
From: Glenn Washburn <development@efficientek.com>
To: ValdikSS <iam@valdikss.org.ru>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH 0/2] disk: use maximum number of sectors for LBA
Message-ID: <20231006133351.5c796fe0@crass-HP-ZBook-15-G2>
In-Reply-To: <96635f88-3d2f-02af-1b81-b0d48b1970c2@valdikss.org.ru>
References: <20230706214750.74065-1-iam@valdikss.org.ru>
 <20231005140957.7633d2c8@crass-HP-ZBook-15-G2>
 <96635f88-3d2f-02af-1b81-b0d48b1970c2@valdikss.org.ru>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.37; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::732;
 envelope-from=development@efficientek.com; helo=mail-qk1-x732.google.com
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

T24gRnJpLCA2IE9jdCAyMDIzIDE5OjI0OjExICswMzAwClZhbGRpa1NTIDxpYW1AdmFsZGlrc3Mu
b3JnLnJ1PiB3cm90ZToKCj4gT24gMDUuMTAuMjAyMyAyMjowOSwgR2xlbm4gV2FzaGJ1cm4gd3Jv
dGU6Cj4gPj4gR1JVQjIgbGltaXRzIG51bWJlciBvZiBzZWN0b3JzIHJlYWQgYXQgb25jZSBpbiBM
QkEgbW9kZSB0byB0aGUKPiA+PiBudW1iZXIgcmVwb3J0ZWQgaW4gQ0hTIGRpc2sgZ2VvbWV0cnkg
YnkgQklPUy4KPiA+PiBUaGlzIGlzIHVubmVjZXNzYXJ5LCBhcyBJQk0vTVMgSU5UMTMgRXh0ZW5z
aW9ucyBhbGxvd3MgcmVhZGluZwo+ID4+IHVwIHRvIDEyNyBzZWN0b3JzIGluIGEgc2luZ2xlIGNh
bGwuCj4gPiAKPiA+IFBsZWFzZSBwcm92aWRlIG1vcmUgZG9jdW1lbnRhdGlvbiBmb3IgdGhpcy4g
V2lraXBlZGlhWzFdIHN1Z2dlc3RzIHRoYXQKPiA+IElCTS9NUyBJTlQxMyBFeHRlbnNpb25zIGFs
bG93cyByZWFkaW5nIHVwIHRvIDY0SyBzZWN0b3JzIGluIGEgc2luZ2xlCj4gPiBjYWxsLiBCdXQg
dGhhdCAic29tZSBQaG9lbml4IEJJT1NlcyBhcmUgbGltaXRlZCB0byBhIG1heGltdW0gb2YgMTI3
Cj4gPiBzZWN0b3JzIi4gU28gdGhlIGFib3ZlIHNlZW1zIG1pc2xlYWRpbmcuCj4gCj4gUmVwaHJh
c2VkIGFzICJ1cHBlciBzYWZlIHZhbHVlIGZvciBMQkEgcmVhZCIuIENoZWNrIHYyLgo+IAo+ID4+
Cj4gPj4gVGhpcyBmaXhlcyBncmVhdGx5IGluY3JlYXNlZCBib290IHRpbWVzIG9uIFdZU0UgQzEw
TEUgeDg2IHRoaW4KPiA+PiBjbGllbnQgd2l0aCBQaG9lbml4IGJpb3MuCj4gPj4KPiA+PiBTZWU6
IGh0dHBzOi8vbGlzdHMuZ251Lm9yZy9hcmNoaXZlL2h0bWwvZ3J1Yi1kZXZlbC8yMDIzLTA3L21z
ZzAwMDAxLmh0bWwKPiA+IAo+ID4gRmlyc3QsIHRoaXMgc2VlbXMgcmlza3kgdG8gbWUgdG8gYmUg
YWRkZWQgZm9yIHRoZSByZWxlYXNlLiAgV2h5IGRvIHdlCj4gPiBiZWxpZXZlIHRoYXQgc29tZSBv
dGhlciBiaW9zIGRvZXNuJ3QgaGF2ZSBhIGxpbWl0IGxlc3MgdGhhbiAxMjc/Cj4gCj4gSSd2ZSBj
aGVja2VkIFdpa2lwZWRpYSBhbmQgT1NEZXYsIGFzIHdlbGwgYXMgUnVzc2lhbiBmb3J1bSAoZG9u
J3QgCj4gcmVtZW1iZXIgd2hpY2gpLCBhbmQgdGVzdGVkIG9uIHR3byBvZiBteSBvbGQgbWFjaGlu
ZXMgd2l0aCBQaG9lbml4IGFuZCAKPiBBd2FyZCBCSU9TLgoKTXkgY29uY2VybiBpc24ndCB3aXRo
IFBob2VuaXggYnV0IHRlc3RpbmcgZm9yIG90aGVyIEJJT1MgbWFudWZhY3R1cmVycy4KSG93ZXZl
ci4uLgoKPiAKPiBzeXNsaW51eCBhbHNvIGxpbWl0cyB0byAxMjcgaWYgRUJJT1MgaXMgZGV0ZWN0
ZWQ6Cj4gCj4gICAgICAgICAgaGFyZF9tYXhfdHJhbnNmZXIgPSA2MzsKPiAgICAgICAgICAuLi4K
PiAgICAgICAgICBpZiAoIShvcmVnLmVmbGFncy5sICYgRUZMQUdTX0NGKSAmJgo+ICAgICAgICAg
ICAgICBvcmVnLmVieC53WzBdID09IDB4YWE1NSAmJiAob3JlZy5lY3guYlswXSAmIDEpKSB7Cj4g
ICAgICAgICAgICAgIGViaW9zID0gdHJ1ZTsKPiAgICAgICAgICAgICAgaGFyZF9tYXhfdHJhbnNm
ZXIgPSAxMjc7Cj4gCj4gaHR0cHM6Ly9naXRodWIuY29tL2dlbmVDL3N5c2xpbnV4L2Jsb2IvNWU0
MjY1MzIyMTBiYjgzMGQyZDc0MjZlYjhkOGMxNTRkOWRmY2JhNi9jb3JlL2ZzL2Rpc2tpb19iaW9z
LmMjTDM0OQo+IAo+IFRoYXQncyB3aHkgSSBhc3N1bWUgaXQgc2hvdWxkIGJlIHNhZmUgdG8gZW5h
YmxlLgoKVGhpcyBnaXZlcyBtZSBtb3JlIGNvbmZpZGVuY2UgaW4gdXNpbmcgMTI3LCBhbHRob3Vn
aCBpdHMgbm90IGNsZWFyIHRvCm1lIHdpdGhvdXQgZGlnZ2luZyBpbiB0aGUgc3lzbGludXggY29k
ZSB0aGF0IDEyNyBpcyBhY3R1YWxseSBiZWluZwp1c2VkIGFzIHRoZSB0cmFuc2ZlciBzaXplIChv
ciB3aGVuIGl0IGlzKS4gSXQgYXBwZWFycyB0byBiZSBhIGhhcmQgbWF4CnRyYW5zZmVyLCB3aGlj
aCBtZWFucyB0aGUgYWN0dWFsIHRyYW5zZmVyIHNpemUgY291bGQgYmUgbG93ZXIuIEluIHRoaXMK
c2VyaWVzLCB3ZSdyZSB1c2luZyAxMjcgYXMgdGhlIHRyYW5zZmVyIHNpemUgYWx3YXlzLiBTbyBx
dWVzdGlvbnMgdGhhdAp3b3VsZCBoZWxwIGNsZWFyIHRoYXQgdXAgYXJlOiB3aGVyZSBkb2VzIE1h
eFRyYW5zZmVyIHVsdGltYXRlbHkgY29tZQpmcm9tIGFuZCB3aGVuIGNhbiBpdCBiZSBsZXNzIHRo
YW4gMTI3PyBIb3cgaXMgZGlzay5tYXh0cmFuc2ZlciB1c2VkIGFuZAp3aGVuIGRvZXMgaXQgbm90
IHJlcHJlc2VudCB0aGUgYWN0dWFsIHRyYW5zZmVyIHNpemUuCgo+IAo+ID4gCj4gPiBBbHNvLCBi
YXNlZCBvbiByZWFkaW5nIHRoZSBlbWFpbCBpbiB0aGUgbGluayBhYm92ZSwgYW0gSSBjb3JyZWN0
IGluCj4gPiBjb25jbHVkaW5nIHRoYXQgeW91ciBiaW9zIHNldCB0aGUgQ0hTIHZhbHVlcyByZXR1
cm5lZCBpbgo+ID4gZ3J1Yl9iaW9zZGlza19yd19pbnQxM19leHRlbnNpb25zKCkgZnJvbSB0aGUg
dmFsdWVzIGluIHRoZSBNQlI/Cj4gCj4gWWVzLCB0aGlzIGlzIGNvcnJlY3QuCgpPaywgdGhpcyBs
ZW5kcyBtb3JlIHdlaWdodCB0byBub3QgdGFraW5nIHRob3NlIHZhbHVlcyB0b28gc2VyaW91c2x5
CnRoZW4uIERvIHlvdSBoYXZlIGFuIGV4cGxhbmF0aW9uIG9mIGhvdyB5b3UgZ290IGFuIE1CUiB3
aXRoIHNlY3RvcnMgPT0KMj8gSSB3b3VsZCBoYXZlIGEgaGFyZCB0aW1lIGJlbGlldmluZyB0aGF0
IGRlYmlhbiB3b3VsZCBwcm9kdWNlIHRoYXQuCgo+IAo+ID4gCj4gPiBHbGVubgo+ID4gCj4gPiBb
MV0KPiA+IGh0dHBzOi8vZW4ud2lraXBlZGlhLm9yZy93aWtpL0lOVF8xM0gjSU5UXzEzaF9BSD00
Mmg6X0V4dGVuZGVkX1JlYWRfU2VjdG9yc19Gcm9tX0RyaXZlCgpfX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnVi
LWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1
Yi1kZXZlbAo=
