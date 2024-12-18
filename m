Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 7903EE77187
	for <grub-devel@archiver.kernel.org>; Wed, 18 Dec 2024 10:13:45 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tNr3I-00017G-2F; Wed, 18 Dec 2024 05:13:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zdenek.kabelac@gmail.com>)
 id 1tNr3F-00016o-QO
 for grub-devel@gnu.org; Wed, 18 Dec 2024 05:13:09 -0500
Received: from mail-wm1-x335.google.com ([2a00:1450:4864:20::335])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <zdenek.kabelac@gmail.com>)
 id 1tNr3A-0004YD-Ve
 for grub-devel@gnu.org; Wed, 18 Dec 2024 05:13:09 -0500
Received: by mail-wm1-x335.google.com with SMTP id
 5b1f17b1804b1-43626213fffso3394085e9.1
 for <grub-devel@gnu.org>; Wed, 18 Dec 2024 02:13:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1734516781; x=1735121581; darn=gnu.org;
 h=content-transfer-encoding:in-reply-to:from:content-language
 :references:cc:to:subject:user-agent:mime-version:date:message-id
 :from:to:cc:subject:date:message-id:reply-to;
 bh=mgrtqXBin1iT6QaRljR5QkgSdE3ZFkLvNO0/qisTma8=;
 b=fsAhnFsc2p69EisRS9n4Y4Mm+TsxHjIlMhyP7DW8QF3IywETHqjRbWtCMli18vd3nP
 tbR7Yu6eBJ/LLV9lItspqgVZEJVVGOzzqD2dQ3OT5YIyoz/6FIxh3zVDVhjBfA8TMh6K
 9jTesbIrl6/pVNHl6xgBNyCeWLo6pru10M4suawHnQbxwQ52StBQrhU4zEVAL/4fzq4c
 1GDFiaG8TmscTW96sae5eP09lWufNE8abqzXQLhJGKWg8owchDv/ShgdrzyG+cCsTy8N
 y7oF59qKhlMCG6vVoCLdUbtHO9bx58y5cnvkx3P//8IaH8ETjHJe0WpmcuTXeUc2rRAX
 13xA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1734516781; x=1735121581;
 h=content-transfer-encoding:in-reply-to:from:content-language
 :references:cc:to:subject:user-agent:mime-version:date:message-id
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=mgrtqXBin1iT6QaRljR5QkgSdE3ZFkLvNO0/qisTma8=;
 b=Gsko+fzEIPnjD7Dlc155uLWhrIUfr6cfkKGcwDc0AnNUlNqzbu0n9KXwEuRF6KFKzP
 TDsTTGmVd7S6siRFshS8wgb2mbZBwD8CtJd7gjzLduIlLou6jKOAVHHEbyH209GDzSnJ
 lmuXpmqwT5hFQhDZFHFEhm9bzRcla34fgUOl2VwN3lO936CI/aQYLsSe8O35y26KOb7/
 rMKgBOgrDoO7RxLoXuG9kBLryJfnnge2uQpnUWl5Iu5SPCg0RNZ+IyI/w3uOTN7cFy3V
 kOroOC+xetHNhOKc1sGSetCz29NUelG3lct+clhQr+bjNCTcgDgXIbI8e5xhadAOqoH9
 NgjA==
X-Forwarded-Encrypted: i=1;
 AJvYcCVe4gCGEbP85MwIHhYqjUX8zbQN6kZp85H8oaDr15VQMZ23MZXGSHVtNIVtpQt2S5cLLnz9To61g8qN@gnu.org
X-Gm-Message-State: AOJu0Yz7TGhU/WYCu9Z8mEKJJWj1AVUW/fie5DxhdN0vNoTGMZx5INCO
 /j7emCR3aEKgfdTlBIZDRkWG6yJeBy0Fhj6/WJg4rs6WK4GxrBbn9HXoufm+REM=
X-Gm-Gg: ASbGncthxdkE4loUbp04S5yPgMuIVnltC7xBotqLDHcBdThEwJGLhLXtW7qMiwCj0Vb
 ciVoNdMPOYASgBOIOAQoEI1AesLTMvnus/lbIE6JtNMQE4tur9Sy8ysspgw0fBU/kur1TmRMP7i
 LatY4ckGxSy+NJ2yNnleykXDb86U6qvtZXso8IiMG8nNgUxkjg3Vy5s0y2dDVcsxGxPTNYBVlal
 JBMp21I1eNj4xEMNATftukzOcooTMypB8Wzpu+PZ7gFLKK9umAoWX/HymX0ix/y/JHKUIwtq2VY
 ufWVdXCYSmtP4FYiIJeZFa/9/JnJEIwfULg=
X-Google-Smtp-Source: AGHT+IGXXMkXd57gXVc9n8sSX0uU0Nvp1CRk7tizXOXcewE2vqXBKoAVzbggRbGBkWeD6m2GW0uMeg==
X-Received: by 2002:a05:600c:1d19:b0:434:fb8b:deee with SMTP id
 5b1f17b1804b1-436553f2d16mr17004065e9.16.1734516781240; 
 Wed, 18 Dec 2024 02:13:01 -0800 (PST)
Received: from ?IPV6:2a03:a900:1000:7e9:403e:7c8b:351b:f333?
 ([2a03:a900:1000:7e9:403e:7c8b:351b:f333])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-43656b01b15sm15371375e9.11.2024.12.18.02.13.00
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 18 Dec 2024 02:13:00 -0800 (PST)
Message-ID: <dbc7728b-352b-4982-a171-d8f177388a19@gmail.com>
Date: Wed, 18 Dec 2024 11:12:59 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: is it possible to add a new filter to detect unusable partition
 types
To: Michael Chang <mchang@suse.com>
Cc: Glass Su <glass.su@suse.com>, Heming Zhao <heming.zhao@suse.com>,
 "linux-lvm@lists.linux.dev" <linux-lvm@lists.linux.dev>, grub-devel@gnu.org,
 util-linux@vger.kernel.org
References: <826b5136-7ee1-4664-98d6-a3441883f53e@suse.com>
 <43D73CB9-32E4-405E-93A9-E985C94F4A9E__33327.0934455626$1734427189$gmane$org@suse.com>
 <ec0d03c0-40b0-4719-a020-9bae7a3241ec@gmail.com>
 <yjiu3c3e4aknayawhw7lw52kev6fvp4wm6n6wte4t27hx3fr4u__21682.4523567752$1734439545$gmane$org@cc5bu2ij2ia3>
Content-Language: en-US, cs
From: Zdenek Kabelac <zdenek.kabelac@gmail.com>
In-Reply-To: <yjiu3c3e4aknayawhw7lw52kev6fvp4wm6n6wte4t27hx3fr4u__21682.4523567752$1734439545$gmane$org@cc5bu2ij2ia3>
Received-SPF: pass client-ip=2a00:1450:4864:20::335;
 envelope-from=zdenek.kabelac@gmail.com; helo=mail-wm1-x335.google.com
X-Spam_score_int: -16
X-Spam_score: -1.7
X-Spam_bar: -
X-Spam_report: (-1.7 / 5.0 requ) BAYES_00=-1.9, DKIM_INVALID=0.1,
 DKIM_SIGNED=0.1, FREEMAIL_FROM=0.001, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

RG5lIDE3LiAxMi4gMjQgdiAxMzo0NSBNaWNoYWVsIENoYW5nIG5hcHNhbChhKToKPiBPbiBUdWUs
IERlYyAxNywgMjAyNCBhdCAxMToyMToyNkFNICswMTAwLCBaZGVuZWsgS2FiZWxhYyB3cm90ZToK
Pj4gRG5lIDE3LiAxMi4gMjQgdiAxMDoxMyBHbGFzcyBTdSBuYXBzYWwoYSk6Cj4+Pgo+Pj4+IE9u
IERlYyAxNywgMjAyNCwgYXQgMTY6MzQsIEhlbWluZyBaaGFvIDxoZW1pbmcuemhhb0BzdXNlLmNv
bT4gd3JvdGU6Cj4+Pj4KPj4+PiBIaSBMVk0yIG1haW50YWluZXJzLAo+Pj4+Cj4+Pj4gT25lIG9m
IFNVU0UncyBjdXN0b21lcnMgZW5jb3VudGVyZWQgYW4gaXNzdWUgd2l0aCBMVk0yLiBUaGUgdXNl
ciBjcmVhdGVkIHNldmVyYWwgcGFydGl0aW9ucywgb25lIG9mIHdoaWNoIHdhcyBtYXJrZWQgYXMg
IkJJT1MgYm9vdCIgKDQpIGluc3RlYWQgb2YgIkxJTlVYIExWTSIgKDhFKS4gU3Vic2VxdWVudGx5
LCB0aGUgdXNlciByYW4gcHZjcmVhdGUvdmdjcmVhdGUvbHZjcmVhdGUgb24gdGhpcyBwYXJ0aXRp
b24uIER1cmluZyBhIHN5c3RlbSB1cGRhdGUsIGdydWIyLWluc3RhbGwgaW5zdGFsbGVkIEdSVUIy
IGluIHRoZSAiQklPUyBib290IiBwYXJ0aXRpb24sIHJlc3VsdGluZyBpbiBMVk0yIG1ldGFkYXRh
IGNvcnJ1cHRpb24uCj4+Pj4KPj4+PiBUaGUgcm9vdCBjYXVzZSBvZiB0aGlzIGlzc3VlIGlzIHRo
YXQgZ3J1YjItaW5zdGFsbCB0YXJnZXRzIHRoZSAiQklPUyBib290IiBwYXJ0aXRpb24gd2hlbiB0
aGlzIGx2bTIgZGV2aWNlIGlzIHNwZWNpZmllZCBmb3IgaW5zdGFsbGF0aW9uLiBJZiB0aGUgdXNl
ciBoYWQgaW5pdGlhbGx5IG1hcmtlZCB0aGUgcGFydGl0aW9uIGFzICJMSU5VWCBMVk0iLCBncnVi
Mi1pbnN0YWxsIHdvdWxkIG5vdCBoYXZlIGNob3NlbiB0aGlzIHBhcnRpdGlvbi4KPj4+Pgo+Pj4+
IE9uIHRoZSBvdGhlciBoYW5kLCBpdCB3b3VsZCBiZSBiZW5lZmljaWFsIGlmIExWTTIgY291bGQg
aW1wbGVtZW50IGEgbmV3IGZpbHRlciBvciBhIGZpbHRlciBmdW5jdGlvbiB0byBkZXRlY3QgYW5k
IGV4Y2x1ZGUgdGhlICJCSU9TIGJvb3QiIHBhcnRpdGlvbiBmcm9tIGJlaW5nIGNvbnNpZGVyZWQg
YSB2YWxpZCB0YXJnZXQgZm9yIExWTTIgZGV2aWNlIGNyZWF0aW9uLiBUaGlzIGNvdWxkIGludm9s
dmUgaXNzdWluZyBhIHdhcm5pbmcgb3IgZXJyb3IgbWVzc2FnZSB0byBhbGVydCB0aGUgdXNlciBv
ZiB0aGUgcG90ZW50aWFsIGNvbmZsaWN0LiBUaGlzIG1heSBhbHNvIGhlbHAgdXNlciB0byBub3Rp
Y2UgdGhlIGlzc3VlIG1vcmUgZWFzaWx5Lgo+Pgo+PiBIaQo+Pgo+PiBsdm0yIGlzIHVzaW5nICBi
bGtpZCB0byBkZXRlY3QgJ3ByZXNlbnQnIHNpZ25hdHVyZSBvbiBhIGJsb2NrIGRldmljZSAtIGFu
ZAo+PiBub3JtYWxseSBwcm9tcHQgdG8gY29uZmlybSB3aXBpbmcgc3VjaCBzaWduYXR1cmUuCj4+
Cj4+IFdlIG1heSBwb3NzaWJseSBhZGQgc2ltaWxhciBsb2dpYyBmb3IgJ3BhcnRpdGlvbiBzaWdu
YXR1cmVzJy4KPj4KPj4gSG93ZXZlciB0aGVyZSBpcyBzdGlsbCB0aGUgcGxhaW4gZmFjdCB0aGF0
IGx2bTIgIHdpdGggIC0tZm9yY2UgIG9yIGV2ZW4ganVzdAo+PiAnLS15ZXMnIG9wdGlvbiBpcyBh
c3N1bWVkIHRvIHNpbXBseSBwcm9jZWVkICBhbmQgY2xlYW4mY2xlYXIgc3VjaAo+PiBjb25mbGlj
dGluZyBzaWduYXR1cmVzIGFuZCBzaW1wbHkgbWFrZXMgdGhlIGJsb2NrIGRldmljZSB0byBiZSBh
IFBWLgo+Pgo+PiBBbGwgdGhhdCBzYWlkIElNSE8gcHJpbWFyeSBidWcgaGVyZSBpcyB3aXRoaW4g
ICdncnViMi1pbnN0YWxsJyAgd2hpY2ggc2ltcGx5Cj4+IHNob3VsZCBub3QgYmUgYmxpbmRpbmds
eSBvdmVyd3JpdGluZyAgYmxvY2sgZGV2aWNlIHdoaWNoIGlzIGluIHVzZSAtIHRoaXMKPj4gc2hv
dWxkIGJlIGZpeGVkIEFTQVAgYXMgdGhlcmUgaXMgdGhlIGJpZ2dlc3QgcmlzayBvZiBkYXRhIGxv
c3MsIGFsdGhvdWdoIEkKPj4gZ3Vlc3MgZXZlcnlvbmUgaXMgdXNpbmcgICdncnViMi1pbnN0YWxs
IC0tZm9yY2UnICAtIGFzIHdpdGhvdXQgdGhpcyBvcHRpb24KPj4gKGV2ZW4gaW4gbXkgcGVyc29u
YWwgZXhwZXJpZW5jZSkgaXMgdHlwaWNhbGx5IHJlZnVzaW5nIHRvIGRvIGFueSB3b3JrLi4uLgo+
IAo+IElNSE8sIHRoZSBCSU9TIEJvb3QgcGFydGl0aW9uIGlzIGRlZGljYXRlZCB0byBncnViIGJv
b3QgY29kZSBhbmQgY2Fubm90Cj4gYmUgc2hhcmVkIHdpdGggb3RoZXIgc29mdHdhcmUuIEFueSBh
dHRlbXB0IG90aGVyIHRoYW4gZ3J1YiB3cml0aW5nIHRvCgpIaQoKU29ycnkgdG8gc2F5IHRoaXMs
IGJ1dCB0aGUgZmFjdCB0aGUgJ3NvbWVvbmUnIGhhcyBjcmVhdGVkICdHVUlEJyBmb3IgR1BUIHdp
dGggCnRoZSBuYW1lICdCSU9TIGJvb3QnIGRvZXNuJ3QgcmVhbGx5IG1ha2UgYW55dGhpbmcgaW4g
dGhlIExpbnV4IHdvcmxkIC0gc28gZmFyIApJIHdhcyBub3QgZXZlbiBhd2FyZSBzdWNoIHBhcnRp
dGlvbiB0eXBlIGV4aXN0cyAobm90IHVzaW5nIHRoaXMgbXlzZWxmKS4KCkl0J3MgbmV2ZXIgZXZl
biBiZWVuIHN1Ym1pdHRlZCB0byBsdm0yIGFzIHNvbWV0aGluZyB0byBiZSB1bmRlcnN0b29kIGJ5
IHRvb2wgCnRpbGwgdGhpcyB0aHJlYWQuCgpUaGVyZSBhcmUgb3ZlciAyMjAgdHlwZXMgc2hvd24g
YnkgJ2NmZGlzaycganVzdCBmb3IgR1BUIGFuZCB0aGVyZSBpcyBhIApjb21wbGV0ZWx5IGRpZmZl
cmVudCBzZXQgZm9yIERPUyBwYXJ0aXRpb24gdHlwZXMuLi4KClNvIGhvdyBzaG91bGQgd2Uga25v
dyB3aGljaCB0eXBlIGlzIGx2bTIgYWxsb3dlZCB0byAndXNlJyBmcmVlbHkgPwoKU2hvdWxkIHdl
IG5vdyBzdG9yZSBzb21ld2hlcmUgdGhvc2UgJ2h1bmRyZWRzJyBHVUlEIHdoZXJlIHRoZXJlIGlz
IHNvbWV0aGluZyAKd2l0aCBMaW51eCBpbiBpdHMgbmFtZSA/CgpJIGRvbid0IHRoaW5rIHRoaXMg
aXMgYSBwcmFjdGljYWwgdGhpbmcgdG8gZG8gaW4gbHZtMiBub3IgaW4gbWFueSBvdGhlciAKdXNl
cmxhbmQgdG9vbHMgdGhhdCBhcmUgZG9pbmcgc29tZXRoaW5nIHdpdGggYmxvY2sgZGV2aWNlcy4K
ClRoZXJlIHNob3VsZCBsaWtlbHkgYmUgc29tZXRoaW5nIGluIGJsa2lkIHRlbGxpbmcgb3RoZXIg
TGludXggdG9vbHMgICdkb24ndCAKdG91Y2ggdGhpcyBkZXZpY2UgdW5sZXNzIHlvdSBhcmUgWFla
JyBldmVudHVhbGx5IHlvdSB1c2Ugc29tZSAtLWZvcmNlIG92ZXJyaWRlIApvcHRpb24uCgoKPiBG
b3IgTFZNIHJvb3Qgd2l0aCBsZWdhY3kgQklPUyBib290LCBoYXZpbmcgYSBCSU9TIEJvb3QgcGFy
dGl0aW9uIGlzCj4gbWFuZGF0b3J5LCBvdGhlcndpc2UgZ3J1YiB3b24ndCBoYXZlIHVzYWJsZSBz
cGFjZSB0byBlbWJlZCB0aGUgYm9vdCBjb2RlCj4gaW4gdGhlIEdQVCBwYXJ0aXRpb24gbGF5b3V0
LCBhbmQgeW91IHdvbid0IGJlIGFibGUgdG8gYm9vdCBvciBhY2Nlc3MgYQo+IGZ1bmN0aW9uYWwg
c3lzdGVtIGluIHRoZSBmaXJzdCBwbGFjZS4gVGhhdCBzYWlkLCB0aGUgQklPUyBCb290IHBhcnRp
dGlvbgo+IGlzIGluIHVzZSBieSBncnViIGJlZm9yZSBpdCBpcyBtaXN0YWtlbmx5IHVzZWQgdG8g
Y3JlYXRlIGEgUFYgYW5kIGV4dGVuZAo+IHRoZSBMVk0gcm9vdCBvbnRvIGl0LiBJdCBpcyB1bmxp
a2VseSB0aGF0IEdSVUIgaXMgb3ZlcndyaXRpbmcgaXQuIEluCj4gc3VjaCBjYXNlcywgaXQncyBt
b3JlIGxpa2VseSB0aGUgb3RoZXIgd2F5IGFyb3VuZC4KCldlbGwgcHJvdGVjdGlvbiBuZWVkcyB0
byBiZSBmcm9tIGFsbCBzaWRlcyBoZXJlIC0gb3RoZXJ3aXNlIGl0IG1ha2VzIG5vIHNlbnNlLiAK
ICBXaGVuIHRoZSBncnViIHNlZXMgc29tZSBzaWduYXR1cmUsIGl0IG11c3QgYmUgdGVsbGluZyB0
byBhIHVzZXIgYW5kIG5vdCBqdXN0IApsZXQgdXNlciB0byBsb29zZSBoaXMgZGF0YSBibGluZGx5
LgoKQW5kIGluIHRoZSBzYW1lIHdheSBibGtpZCBzaG91bGQgZXhwb3NlIGluc3RhbGxlZCBncnVi
IGxvYWRlciAtIGN1cnJlbnRseSB0aGUgCnBhcnRpdGlvbiB3aXRoIGluc3RhbGxlZCBncnViIGxv
b2tzICdlbXB0eScgd2l0aCBibGtpZC4uLi4KCgpSZWdhcmRzCgpaZGVuZWsKCl9fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBs
aXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0
aW5mby9ncnViLWRldmVsCg==
