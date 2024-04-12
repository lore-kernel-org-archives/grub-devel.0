Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D472BC4345F
	for <grub-devel@archiver.kernel.org>; Fri, 12 Apr 2024 06:35:53 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rvAVW-0003qk-Eu; Fri, 12 Apr 2024 02:35:30 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1rvAVT-0003qV-JL
 for grub-devel@gnu.org; Fri, 12 Apr 2024 02:35:27 -0400
Received: from mail-lj1-x22f.google.com ([2a00:1450:4864:20::22f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1rvAVN-0006RT-6k
 for grub-devel@gnu.org; Fri, 12 Apr 2024 02:35:26 -0400
Received: by mail-lj1-x22f.google.com with SMTP id
 38308e7fff4ca-2d48d75ab70so7600461fa.0
 for <grub-devel@gnu.org>; Thu, 11 Apr 2024 23:35:19 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1712903717; x=1713508517; darn=gnu.org;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to;
 bh=PFyqnawNmay94X9Ti1YnjUPgBryEbB/TJgtISYi0Phc=;
 b=f8PaYc7NFjy5Ohie6vziduLLk7AZXWwjA05RWzqk8u1WIJ0p+5NxUaQAYBJpQV3pHx
 PFCU46VdnuJe5EueuLEqSAYGBwgfyAgu1nwxy8/bsH9pNB1WbxZRPTWETsIhZP0Sc/gV
 xgvtHByuQaOCZsFY/qJ1WzpPGJCefaMU/wneilBOL2pMb5gHPDlHPKfxRYuSCJKt31m3
 Z5oODQoPWtku68RiZAcWjH+kHndixNrT441Nbc7QV8eRY2kYnURV6bWqyEdqVQRzQOAT
 gxTBhnMaUiDs9CQ/thsKfiumMoKWjjRuk6Cu21FR6/CBSWDSYWaaZ+/RuxXL5mRQVGO9
 omQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1712903717; x=1713508517;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=PFyqnawNmay94X9Ti1YnjUPgBryEbB/TJgtISYi0Phc=;
 b=NfDrZ/RgbAkKUcHmo+qXhFoypX2tU9JqXNcxhX4Nq18t8LQ4AB7aE/BPYPPEkgOxeD
 /rMH7MMHqNf2uWIo8MHO/LcePO1sBWWXy1fOtAac3P7OwyyuZqVIStb9N44T8Hzog9ua
 /QQqvD20C08jSPjubwKOF1yxnzokGxpqHgO4RmqkcZlPQ7ST/OaLToCB92hcOWufXbmc
 hMf2J1lpb5dhpupZSViQ2+x8vHWn0ZgPfPKy/Jbx8oCV/E2yAskxds/XTbxmdJMahAoH
 Hm0StNSxC1NsUmgsQeVS50EzJdUN0TxmVdUJacs5M8n5ZsNuQv2UKVnwbT06/DNwt0go
 XujA==
X-Gm-Message-State: AOJu0YwnJLgzq0wJ1CP4eqgaOy2ix9rxRsodxe7ieruU3Co+cllXBqlE
 AS+W6dowS70prDWwjlodios7A35LRgYApbsMbZYS1AftqhBOFXQscVlBoP2V4xUHdIX6jxDx1Ov
 I
X-Google-Smtp-Source: AGHT+IFv2Uudh639pddgrhemEXFYuJ866hCmOJK1lSpp7LB90m8oPl8GIqjYDRU4rvoO5bMsLwScbw==
X-Received: by 2002:a2e:9b15:0:b0:2d8:8441:f645 with SMTP id
 u21-20020a2e9b15000000b002d88441f645mr992247lji.32.1712903717394; 
 Thu, 11 Apr 2024 23:35:17 -0700 (PDT)
Received: from GaryLaptop (111-240-138-204.dynamic-ip.hinet.net.
 [111.240.138.204]) by smtp.gmail.com with ESMTPSA id
 b14-20020a170902650e00b001e20be11688sm2260619plk.229.2024.04.11.23.35.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 11 Apr 2024 23:35:16 -0700 (PDT)
Date: Fri, 12 Apr 2024 14:35:07 +0800
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH v10 00/20] Automatic Disk Unlock with TPM2
Message-ID: <20240412063507.lyye7rtykqvu5mwo@GaryLaptop>
References: <20240409083052.27390-1-glin@suse.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20240409083052.27390-1-glin@suse.com>
Received-SPF: permerror client-ip=2a00:1450:4864:20::22f;
 envelope-from=glin@suse.com; helo=mail-lj1-x22f.google.com
X-Spam_score_int: -16
X-Spam_score: -1.7
X-Spam_bar: -
X-Spam_report: (-1.7 / 5.0 requ) BAYES_00=-1.9, DKIM_INVALID=0.1,
 DKIM_SIGNED=0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
From: Gary Lin via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Gary Lin <glin@suse.com>, Hernan Gatta <hegatta@linux.microsoft.com>,
 Daniel Axtens <dja@axtens.net>, Daniel Kiper <daniel.kiper@oracle.com>,
 shkhisti@microsoft.com, jaskaran.khurana@microsoft.com,
 christopher.co@microsoft.com, daniel.mihai@microsoft.com, jaredz@redhat.com,
 development@efficientek.com, jejb@linux.ibm.com, mchang@suse.com,
 patrick.colp@oracle.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gVHVlLCBBcHIgMDksIDIwMjQgYXQgMDQ6MzA6MzJQTSArMDgwMCwgR2FyeSBMaW4gd3JvdGU6
Cj4gR0lUIHJlcG8gZm9yIHYxMDogaHR0cHM6Ly9naXRodWIuY29tL2xjcC9ncnViMi90cmVlL3Rw
bTItdW5sb2NrLXYxMAo+IAo+IFRoaXMgcGF0Y2ggc2VyaWVzIGlzIGJhc2VkIG9uICJBdXRvbWF0
aWMgVFBNIERpc2sgVW5sb2NrIigqMSkgcG9zdGVkIGJ5Cj4gSGVybmFuIEdhdHRhIHRvIGludHJv
ZHVjZSB0aGUga2V5IHByb3RlY3RvciBmcmFtZXdvcmsgYW5kIFRQTTIgc3RhY2sKPiB0byBHUlVC
MiwgYW5kIHRoaXMgY291bGQgYmUgYSB1c2VmdWwgZmVhdHVyZSBmb3IgdGhlIHN5c3RlbXMgdG8K
PiBpbXBsZW1lbnQgZnVsbCBkaXNrIGVuY3J5cHRpb24uCj4gCi0tPjgtLQo+IAo+IHYxMDoKPiAt
IEZpeGluZyB0aGUgY292ZXJpdHkgaXNzdWVzOiBDSUQgNDM1Nzc1LCBDSUQgNDM1NzcxLCBDSUQg
NDM1NzcwLCBDSUQKPiAgIDQzNTc2OSwgQ0lEIDQzNTc2NywgQ0lEIDQzNTc2MQo+ICAgaHR0cHM6
Ly9saXN0cy5nbnUub3JnL2FyY2hpdmUvaHRtbC9ncnViLWRldmVsLzIwMjQtMDIvdHh0S0l1VWI1
bGYzTy50eHQKPiAgIC0gRml4aW5nIHRoZSBwb3RlbnRpYWwgbWVtb3J5IGxlYWsgKENJRCA0MzU3
NzUpCj4gICAtIFJlbW92aW5nIHRoZSB1bm5lY2Vzc2FyeSBncnViX3Byb3RlY3RfZ2V0X2dydWJf
ZHJpdmVfZm9yX2ZpbGUoKSBmcm9tCj4gICAgIHV0aWwvZ3J1Yi1wcm90ZWN0LmMgKENJRCA0MzU3
NzEpCj4gICAtIFVzaW5nIHRoZSBncnViX3RwbTJfbXVfVFBNMkJfKl9Vbm1hcnNoYWwgZnVuY3Rp
b25zIHRvIHVubWFyc2hhbCB0aGUKPiAgICAgVFBNMkIgc3RydWN0cyBpbnN0ZWFkIG9mIGEgZ2Vu
ZXJpYyBncnViX3RwbTJfbXVfVFBNMkJfVW5tYXJzaGFsCj4gICAgIChDSUQgNDM1NzcwKQo+ICAg
LSBGaXhpbmcgTnVsbCBwb2ludGVyIGRlcmVmZXJlbmNlIChDSUQgNDM1NzY5KQo+ICAgLSBBZGRp
bmcgYm91bmQgY2hlY2tzIHRvIGdydWJfdHBtMl9tdV9UUE1MX0RJR0VTVF9Vbm1hcnNoYWwoKQo+
ICAgICAoQ0lEIDQzNTc2NykKPiAgIC0gSW1wcm92aW5nIHRoZSBjaGVjayBmb3IgdGhlIHJldHVy
biB2YWx1ZSBvZiBmdGVsbCgpIChDSUQgNDM1NzYxKQo+IC0gQWRkaW5nIGEgcXVpY2sgZml4IGZv
ciBDSUQgNDM1NzYyCj4gLSBSZW1vdmluZyB0aGUgZW1wdHkgZW5kaW5nIGxpbmUgaW4gdGVzdHMv
YXNuMV90ZXN0LmluCj4gLSBGaXhpbmcgZG9jcy9ncnViLWRldi50ZXhpIGFuZCB1cGRhdGluZyB0
aGUgbGlidGFzbjEgcGF0Y2hlcyBpbgo+ICAgZ3J1Yi1jb3JlL2xpYi9saWJ0YXNuMS1wYXRjaGVz
Lwo+IC0gTWVyZ2luZyBhbGwgdGhlIFRQTTIgVFNTIHN0YWNrIHBhdGNoZXMgaW50byBvbmUgdG8g
cmVkdWNlIHRoZSB0b3RhbAo+ICAgcGF0Y2ggbnVtYmVyCj4gLSBTd2l0Y2hpbmcgdGhlIGRlZmF1
bHQgYXN5bW1ldHJpYyBhbGdvcml0aG0gZnJvbSBSU0EyMDQ4IHRvCj4gICBUUE1fRUNDX05JU1Rf
UDI1NiBmb3IgdGhlIGZhc3RlciBrZXkgZ2VuZXJhdGlvbgpJIGZvcmdvdCB0byB1cGRhdGUgdGhl
IGhlbHAgbWVzc2FnZXMgdG8gcmVmbGVjdCB0aGUgY2hhbmdlLgpXaWxsIGZpeCB0aGUgaGVscCBp
biB2MTEuLi4KCj4gLSBBZGRpbmcgdGhlIGZhbGxiYWNrIFNSSyB0ZW1wbGF0ZXMgdG8gdHJ5IGEg
ZmV3IG1vcmUgU1JLIHR5cGVzIGluIGNhc2UKPiAgIGdydWIyIGZhaWxlZCB0byBhc3NvY2lhdGUg
dGhlIHNlYWxlZCBrZXkgd2l0aCB0aGUgU1JLIGluIHRoZSBwZXJzaXN0ZW50Cj4gICBoYW5kbGUg
b3IgdGhlIGRlZmF1bHQgU1JLCj4gLSBJbXByb3ZpbmcgdGhlIHRlc3Qgc2NyaXB0IHRvIGFkZCB0
ZXN0cyBmb3IgdGhlIHBlcnNpc3RlbnQgaGFuZGxlIGFuZAo+ICAgdGhlIGZhbGxiYWNrIFNSS3MK
CkdhcnkgTGluCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
XwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0
cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
