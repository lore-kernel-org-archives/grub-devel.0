Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 71B53D12663
	for <grub-devel@archiver.kernel.org>; Tue,  5 Nov 2024 08:34:04 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t8F0M-0005m9-IO; Tue, 05 Nov 2024 03:33:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1t8F0K-0005lY-3o
 for grub-devel@gnu.org; Tue, 05 Nov 2024 03:33:36 -0500
Received: from mail-lj1-x232.google.com ([2a00:1450:4864:20::232])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1t8F0H-0006u3-OQ
 for grub-devel@gnu.org; Tue, 05 Nov 2024 03:33:35 -0500
Received: by mail-lj1-x232.google.com with SMTP id
 38308e7fff4ca-2fb5a9c7420so49397081fa.3
 for <grub-devel@gnu.org>; Tue, 05 Nov 2024 00:33:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1730795611; x=1731400411; darn=gnu.org;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to;
 bh=QoAePGExFwsKkMDdjd66iUZGz+3TEA5nxT/DmfhjJc8=;
 b=Dcg1XbyD35tMYN7e3AFXIgdN3/YXaS3JFuckgY5XMWtIWAMF0HZ31H6BjjhUyxpTDD
 6lKblMCRBZMS5qudRCFIoFmTn0WpZE9NWgqO46oNpphXpYBeYo8DmnIGa9nABrchiKc6
 3JbAwuocJek51cqxUDcq6fjCNpHgl0/Ey1ebBe15UPj/hsOHaQ6ueISWnageIeMAq2dr
 9VO71V0ulRtSBMnyzMQfW2ppdV/C3YC8egiox/Dq3ySE7HrpQSI3ZM8pC5BXMJzU0Vgj
 CmnOUm87fu/HH6qHCW8ElD21H95kN8Jf2ayCLvC+LhuzMIpGD1nZcAEYovRh5GzgTZpA
 N9vA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1730795611; x=1731400411;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=QoAePGExFwsKkMDdjd66iUZGz+3TEA5nxT/DmfhjJc8=;
 b=krtkkhepwmPAAActxIHtWR7j4X1DDKMFmd4m+usIhfaQcww56iUMvOwdrmyXctWgWh
 53RwuHnLsAdRysSy37mhOsZikSBs+36BF/Jg8P67CxvYzcKiZjtg7JTu2iY44g0J0fZv
 icOEwVmVLhRMGOaDXet4zvzs4wqu4rU6il2Gf0mER2ZTZCJGuAJ/VtXLWn5V838fNlQE
 Ck5uF3KyNI+oUer8WeutD7zI+DabLyx43BneIsfFspPJYgQNsdg5rclnpJ8z8OrEBUyZ
 sqC+CSxalv5Lw/r1X6S3qt0Yl+/eavbv0Axfn4bQn8uJfujynvy4TmBAyC1BlNLJUHwH
 UFJQ==
X-Gm-Message-State: AOJu0Yxy+75biyWVIJv8xn7U31Vtz607UWgPqmAa/iyMszM3FrMyUBPY
 FICwWcwTmT5itkT7Js5r04Fpc+daf+TVF7HTmzYizfCnS4q90Lu5NtzzsqIYl9U=
X-Google-Smtp-Source: AGHT+IEwvRciZE3mFX/6fmQ56r/3uneAX00V8AoPgA7pStBGPVitqG6PxWmUA/IHZlxpt5iLOJZczA==
X-Received: by 2002:a05:651c:160f:b0:2f7:64b9:ff90 with SMTP id
 38308e7fff4ca-2fedb7964a1mr65057001fa.9.1730795611137; 
 Tue, 05 Nov 2024 00:33:31 -0800 (PST)
Received: from GaryLaptop (111-240-133-9.dynamic-ip.hinet.net. [111.240.133.9])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-720bc1ef741sm9084042b3a.82.2024.11.05.00.33.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 05 Nov 2024 00:33:30 -0800 (PST)
Date: Tue, 5 Nov 2024 16:33:25 +0800
To: Stefan Berger <stefanb@linux.ibm.com>
Subject: Re: [PATCH v21 21/33] tss2: Add TPM2 types and Marshal/Unmarshal
 functions
Message-ID: <4vusnxfmqllskza5cgphqsyci6m66eizyuk3ibmxvlphots6sz@7w6xhsqxy3qa>
References: <20241104073208.8692-1-glin@suse.com>
 <20241104073208.8692-22-glin@suse.com>
 <5935e470-6983-4f09-8c3a-921e3cdf25c0@linux.ibm.com>
 <mjv2dy5yn3z3z2hcp55axt65wz3mqt4ygoml7b7fin62y4mvan@dcpgsk4yvrwi>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <mjv2dy5yn3z3z2hcp55axt65wz3mqt4ygoml7b7fin62y4mvan@dcpgsk4yvrwi>
Received-SPF: pass client-ip=2a00:1450:4864:20::232;
 envelope-from=glin@suse.com; helo=mail-lj1-x232.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
From: Gary Lin via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Gary Lin <glin@suse.com>, The development of GNU GRUB <grub-devel@gnu.org>,
 Daniel Kiper <daniel.kiper@oracle.com>,
 Hernan Gatta <hegatta@linux.microsoft.com>, Daniel Axtens <dja@axtens.net>,
 shkhisti@microsoft.com, jaskaran.khurana@microsoft.com,
 christopher.co@microsoft.com, daniel.mihai@microsoft.com, jaredz@redhat.com,
 development@efficientek.com, jejb@linux.ibm.com, mchang@suse.com,
 patrick.colp@oracle.com, Vladimir Serbinenko <phcoder@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gVHVlLCBOb3YgMDUsIDIwMjQgYXQgMTA6NTg6NDdBTSArMDgwMCwgR2FyeSBMaW4gd3JvdGU6
Cj4gT24gTW9uLCBOb3YgMDQsIDIwMjQgYXQgMDE6MjA6NDVQTSAtMDUwMCwgU3RlZmFuIEJlcmdl
ciB3cm90ZToKPiA+IAo+ID4gCj4gPiBPbiAxMS80LzI0IDI6MzEgQU0sIEdhcnkgTGluIHZpYSBH
cnViLWRldmVsIHdyb3RlOgo+ID4gPiBUaGlzIGNvbW1pdCBhZGRzIHRoZSBuZWNlc3NhcnkgVFBN
MiB0eXBlcyBhbmQgc3RydWN0cyBhcyB0aGUgcHJlcGFyYXRpb24KPiA+ID4gZm9yIHRoZSBUUE0y
IFNvZnR3YXJlIFN0YWNrIChUU1MyKSBzdXBwb3J0LiBUaGUgTWFyc2hhbC9Vbm1hcnNoYWwKPiA+
ID4gZnVuY3Rpb25zIGFyZSBhbHNvIGFkZGVkIHRvIGhhbmRsZSB0aGUgZGF0YSBzdHJ1Y3R1cmUg
dG8gYmUgc3VibWl0dGVkIHRvCj4gPiA+IFRQTTIgY29tbWFuZHMgYW5kIHRvIGJlIHJlY2VpdmVk
IGZyb20gdGhlIHJlc3BvbnNlLgo+ID4gPiAKPiA+ID4gQ2M6IFN0ZWZhbiBCZXJnZXIgPHN0ZWZh
bmJAbGludXguaWJtLmNvbT4KPiA+ID4gU2lnbmVkLW9mZi1ieTogSGVybmFuIEdhdHRhIDxoZWdh
dHRhQGxpbnV4Lm1pY3Jvc29mdC5jb20+Cj4gPiA+IFNpZ25lZC1vZmYtYnk6IEdhcnkgTGluIDxn
bGluQHN1c2UuY29tPgo+ID4gPiBSZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lw
ZXJAb3JhY2xlLmNvbT4KPiA+ID4gLS0tCj4gPiA+ICAgZ3J1Yi1jb3JlL2xpYi90c3MyL3RzczJf
bXUuYyAgICAgIHwgMTE3NCArKysrKysrKysrKysrKysrKysrKysrKysrKysrKwo+ID4gPiAgIGdy
dWItY29yZS9saWIvdHNzMi90c3MyX211LmggICAgICB8ICAzOTcgKysrKysrKysrKwo+ID4gPiAg
IGdydWItY29yZS9saWIvdHNzMi90c3MyX3N0cnVjdHMuaCB8ICA3OTYgKysrKysrKysrKysrKysr
KysrKwo+ID4gPiAgIGdydWItY29yZS9saWIvdHNzMi90c3MyX3R5cGVzLmggICB8ICA0MDQgKysr
KysrKysrKwo+ID4gPiAgIDQgZmlsZXMgY2hhbmdlZCwgMjc3MSBpbnNlcnRpb25zKCspCj4gPiA+
ICAgY3JlYXRlIG1vZGUgMTAwNjQ0IGdydWItY29yZS9saWIvdHNzMi90c3MyX211LmMKPiA+ID4g
ICBjcmVhdGUgbW9kZSAxMDA2NDQgZ3J1Yi1jb3JlL2xpYi90c3MyL3RzczJfbXUuaAo+ID4gPiAg
IGNyZWF0ZSBtb2RlIDEwMDY0NCBncnViLWNvcmUvbGliL3RzczIvdHNzMl9zdHJ1Y3RzLmgKPiA+
ID4gICBjcmVhdGUgbW9kZSAxMDA2NDQgZ3J1Yi1jb3JlL2xpYi90c3MyL3RzczJfdHlwZXMuaAo+
ID4gPiAKPiA+IAo+ID4gPiArCj4gPiA+ICsvKiBCdWZmZXIgU2l6ZSBDb25zdGFudHMgKi8KPiA+
ID4gKyNkZWZpbmUgVFBNX01BWF9QQ1JTICAgICAgICAgICAgICAgICAgICAgIDMyCj4gPiAKPiA+
IFRoaXMgc2hvdWxkIGJlIDI0IGFuZCBpdCBzZWVtcyB0aGF0IGl0IGNhbiBiZSBjaGFuZ2VkIGVh
c2lseS4KPiA+IAo+IEl0IGlzIGZyb20gdHBtMi10c3M6Cj4gaHR0cHM6Ly9naXRodWIuY29tL3Rw
bTItc29mdHdhcmUvdHBtMi10c3MvYmxvYi9tYXN0ZXIvaW5jbHVkZS90c3MyL3RzczJfdHBtMl90
eXBlcy5oI0wyNQo+IAo+IEknbSBzdGlsbCB0cnlpbmcgdG8gZmluZCBvdXQgd2hlcmUgdGhlIG51
bWJlciBpcyBmcm9tLgo+IAp0cG0yLXRzcyBzZXQgdGhlIHZhbHVlIHdpdGhvdXQgYSBjbGVhciBl
eHBsYW5hdGlvbjoKaHR0cHM6Ly9naXRodWIuY29tL3RwbTItc29mdHdhcmUvdHBtMi10c3MvY29t
bWl0LzM1NzUwZGUxM2FmMGIyYWE0ZTgyZTI0MzA4YTk5YzdlMGYwNmM5NjEjZGlmZi0yNTQwZjVh
NzFhNDNlNjkwMzFjNGRjYjA5MWJjOTM1NmY1NGQwOTM2YTVmMzFiZGM4YjhkNGQwNzYxMmM0MTll
UjUwCgpUaGVyZSB3ZXJlIElNUExFTUVOVEFUSU9OX1BDUigyNCkgYW5kIFBMQVRGT1JNX1BDUigy
NCkgdG8gaW5kaWNhdGUgdGhlIG51bWJlcgpvZiBQQ1JzLiBUaG9zZSB0d28gY29uc3RhbnRzIHdl
cmUgcmVtb3ZlZCBhbmQgdGhlbiBNQVhfUENSUyB3YXMgc2V0IGFzIDMyIGluCnRoZSBjb21taXQu
CgpPbiB0aGUgb3RoZXIgaGFuZCwgdGhlIFRQTSAyLjAgbGlicmFyeSBzcGVjIG9ubHkgbWVudGlv
bnMgdGhhdCB0aGUgcGxhdGZvcm0Kc3BlY2lmaWMgc3BlYyBjYW4gZGVmaW5lIHRoZSBtaW5pbXVt
IG51bWJlciBvZiBQQ1IsIGFuZCAiMzIiIGlzIG9ubHkgdXNlZCBhcwphbiBleGFtcGxlIGZvciBU
UE1TX1BDUl9TRUxFQ1RJT04uCgogIEVYQU1QTEUgMwoKICBJZiB0aGUgYXBwbGljYWJsZSBwbGF0
Zm9ybS1zcGVjaWZpYyBzcGVjaWZpY2F0aW9uIHJlcXVpcmVzIHRoYXQgdGhlIFRQTQogIGhhdmUg
YSBtaW5pbXVtIG9mIDI0IFBDUiBidXQgdGhlIFRQTSBpbXBsZW1lbnRzIDMyLCB0aGVuIGEgUENS
IHNlbGVjdCBvZiAzCiAgb2N0ZXRzIHdvdWxkIGltcGx5IHRoYXQgUENSIDI0LTMxIGFyZSBub3Qg
c2VsZWN0ZWQuCgpJbiAiNC42IFBDUiBSZXF1aXJlbWVudCIgb2YgIlRDRyBQQyBDbGllbnQgUGxh
dGZvcm0gVFBNIFByb2ZpbGUgU3BlY2lmaWNhdGlvbgpmb3IgVFBNIDIuMCIsIGl0IGRlZmluZXMg
dGhlIG1pbmltdW0gbnVtYmVyIG9mIFBDUnMgaXMgMjQuCgogIEEgY29uZm9ybWFudCBUUE0gU0hB
TEwgYWxsb3cgYW4gYWxsb2NhdGlvbiBvZiBhIG1pbmltdW0gb2YgMjQgUENScywKICAwLTIzLCB3
aXRoaW4gYWxsIGFsbG9jYXRlZCBiYW5rLgoKSXQgc2VlbXMgdG8gbWUgdGhhdCB0aGVyZSBpcyBu
byBzdGF0aWMgbWF4aW11bSBudW1iZXIgb2YgUENScyBpcyBkZWZpbmVkLgoKQW55d2F5LCBJJ2xs
IGNoYW5nZSBUUE1fTUFYX1BDUlMgdG8gMjQuIEZvciBib290bG9hZGVycywgb25seSB0aGUgUENS
cwpmb3IgU1JUTSwgaS5lLiAwfjE1LCByZWFsbHkgbWF0dGVyLCBzbyBzdXBwb3J0aW5nIDI0IFBD
UnMgaXMgZW5vdWdoLgoKR2FyeSBMaW4KCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9y
ZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
