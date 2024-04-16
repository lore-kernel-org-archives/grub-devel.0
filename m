Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 6E92CC4345F
	for <grub-devel@archiver.kernel.org>; Tue, 16 Apr 2024 02:28:57 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rwYYi-0001tV-04; Mon, 15 Apr 2024 22:28:32 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1rwYYb-0001sU-Ix
 for grub-devel@gnu.org; Mon, 15 Apr 2024 22:28:25 -0400
Received: from mail-wr1-x431.google.com ([2a00:1450:4864:20::431])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1rwYYZ-0000GH-Cf
 for grub-devel@gnu.org; Mon, 15 Apr 2024 22:28:25 -0400
Received: by mail-wr1-x431.google.com with SMTP id
 ffacd0b85a97d-343f1957ffcso2230336f8f.0
 for <grub-devel@gnu.org>; Mon, 15 Apr 2024 19:28:21 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1713234500; x=1713839300; darn=gnu.org;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to;
 bh=+Q9Mknqz2AUwMMGnZzAmZOAJ4dH7fFkXTy/qOppopXI=;
 b=Owl/bpgwMPkolZHpo/Kl9seruepsh+ZAEP4M4hx/N1Ulg8Uw2Cju7dkbTehBjQzX7Z
 eQjhpLh6bViFLPMH1TlWKMwq7z6OivOwVHv7xsiTrfv5NmIRK3G/p38YdMJ2XqOS1CYj
 KpDsmEU951hvYZ5jHi9vlmW8X5L3CaC5wgRkVsJqfodX1XC/8VAS2kN8rxWdikDvUZlQ
 KBZVqHUiquLa59IMoLbZFuWGHaK+XIg0Oslv1BRfTgrSI6rVTEIq7J6FkDuVCOdc6CgD
 25PC6QA4K/NnPnl7d+Prg6yHSgpaKT+Hi0W7Kh9d/gxVeC1eUb7s8z4ePMraDc9XHio2
 C1jg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1713234500; x=1713839300;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=+Q9Mknqz2AUwMMGnZzAmZOAJ4dH7fFkXTy/qOppopXI=;
 b=RUeugV5hz/NnfPjwjQE2SnE4uadTp7LAU4XI4jTC3Xk4RZihzk2CS2p9oSZIHatsrN
 nKmD1rqqQnjtKcFyiA8bD2DdSB9TMC3dUPc0z2uSollnRH71xiFXn5NiVtI9g0/H00ZG
 nyWSEhemdHa+C9Ycix8acYZ7hDKOCmtiriYwF1591rjKMRaRVouDbzJxmMfjMxilVD8Q
 mkXrDN0sj2czVhFPG364hqm4hpLsyYBPbUhY6z/+231wV0y4xCaF0ExW7DQwvvcuVi4L
 ZO5O8hfChMbOZNVMhGv1qq/yJh4Gpsnr6JqWpq+6qPvNmd/GXiF0JIOjbXLB8C4xLAf3
 COYg==
X-Gm-Message-State: AOJu0YzsPAKcBgnSLWIehK/kkPfOsCaB+AEtBn+rE62Hn912loifF2ya
 Wh0tIvXoRgngDsXI1GAi40ODN2Y+ovDTbKcPEHudEraocxvEH+XW1GWYnV4DB+s=
X-Google-Smtp-Source: AGHT+IGzBAlTAmIju9bpVBiPvDqhDxECbDY2HN2XE2JNlPE51SOwqjcFsuHWs5isrnw0lm6S7PB/Eg==
X-Received: by 2002:adf:e443:0:b0:343:8bd6:97cf with SMTP id
 t3-20020adfe443000000b003438bd697cfmr920199wrm.35.1713234500235; 
 Mon, 15 Apr 2024 19:28:20 -0700 (PDT)
Received: from GaryLaptop (111-240-141-175.dynamic-ip.hinet.net.
 [111.240.141.175]) by smtp.gmail.com with ESMTPSA id
 x11-20020a656aab000000b005dcc8a3b26esm6502461pgu.16.2024.04.15.19.28.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 15 Apr 2024 19:28:19 -0700 (PDT)
Date: Tue, 16 Apr 2024 10:28:14 +0800
To: Stefan Berger <stefanb@linux.ibm.com>
Subject: Re: [PATCH v11 00/20] Automatic Disk Unlock with TPM2
Message-ID: <20240416022814.fr4r7gmx7rrkgkof@GaryLaptop>
References: <20240412084000.4864-1-glin@suse.com>
 <42b4e232-a08b-46fd-8ee1-13448b1c7660@linux.ibm.com>
 <20240415094524.csybbn4ojci44k4f@GaryLaptop>
 <48b96885-e080-4c49-91d0-ea5b426a04dc@linux.ibm.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <48b96885-e080-4c49-91d0-ea5b426a04dc@linux.ibm.com>
Received-SPF: permerror client-ip=2a00:1450:4864:20::431;
 envelope-from=glin@suse.com; helo=mail-wr1-x431.google.com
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
 Hernan Gatta <hegatta@linux.microsoft.com>, Daniel Axtens <dja@axtens.net>,
 Daniel Kiper <daniel.kiper@oracle.com>, shkhisti@microsoft.com,
 jaskaran.khurana@microsoft.com, christopher.co@microsoft.com,
 daniel.mihai@microsoft.com, jaredz@redhat.com, development@efficientek.com,
 jejb@linux.ibm.com, mchang@suse.com, patrick.colp@oracle.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gTW9uLCBBcHIgMTUsIDIwMjQgYXQgMTA6MjY6MzJBTSAtMDQwMCwgU3RlZmFuIEJlcmdlciB3
cm90ZToKPiAKPiAKPiBPbiA0LzE1LzI0IDA1OjQ1LCBHYXJ5IExpbiB3cm90ZToKPiA+IE9uIEZy
aSwgQXByIDEyLCAyMDI0IGF0IDEyOjI0OjM2UE0gLTA0MDAsIFN0ZWZhbiBCZXJnZXIgd3JvdGU6
Cj4gPiA+IAo+ID4gPiAKPiA+ID4gT24gNC8xMi8yNCAwNDozOSwgR2FyeSBMaW4gdmlhIEdydWIt
ZGV2ZWwgd3JvdGU6Cj4gPiA+ID4gR0lUIHJlcG8gZm9yIHYxMTogaHR0cHM6Ly9naXRodWIuY29t
L2xjcC9ncnViMi90cmVlL3RwbTItdW5sb2NrLXYxMQo+ID4gPiA+IAo+ID4gPiA+IFRoaXMgcGF0
Y2ggc2VyaWVzIGlzIGJhc2VkIG9uICJBdXRvbWF0aWMgVFBNIERpc2sgVW5sb2NrIigqMSkgcG9z
dGVkIGJ5Cj4gPiA+ID4gSGVybmFuIEdhdHRhIHRvIGludHJvZHVjZSB0aGUga2V5IHByb3RlY3Rv
ciBmcmFtZXdvcmsgYW5kIFRQTTIgc3RhY2sKPiA+ID4gPiB0byBHUlVCMiwgYW5kIHRoaXMgY291
bGQgYmUgYSB1c2VmdWwgZmVhdHVyZSBmb3IgdGhlIHN5c3RlbXMgdG8KPiA+ID4gPiBpbXBsZW1l
bnQgZnVsbCBkaXNrIGVuY3J5cHRpb24uCj4gPiA+IAo+ID4gPiBZb3UgYWxzbyBuZWVkIHRvIGV4
dGVuZCB0aGUgZG9jdW1lbnRhdGlvbiB3aXRoIHRoZSBjb21tYW5kIGxpbmUgc3RlcHMgYW5kIGEK
PiA+ID4gSU1PIHRoZXJlIGhhcyB0byBiZSBhIHdhcm5pbmcgZm9yIFZNIHVzZXJzIHRoYXQgc2Vh
bGluZyB0byBQQ1JzIGluc2lkZSBhIFZNCj4gPiA+IGlzIGRhbmdlcm91cyBzaW5jZSB0aGUgbmV4
dCBwYWNrYWdlcyB1cGRhdGUgbWF5IGJyaW5nIGFuIHVwZGF0ZSB0byBUaWFub0NvcmUKPiA+ID4g
VUVGSS9TZWFCSU9TL1NMT0YvLi4uIHNob3dpbmcgZGlmZmVyZW50IFBDUiB2YWx1ZXMgYW5kIHVu
c2VhbGluZyB3aWxsIG5vdAo+ID4gPiB3b3JrIHRoZW4uCj4gPiA+IAo+ID4gRm9yIGJhcmVtZXRh
bCB1c2VycywgaXQgc3RpbGwgY291bGQgaGFwcGVuIGFmdGVyIHVwZ3JhZGluZyB0aGUgZmlybXdh
cmUuCj4gCj4gUmlnaHQgYnV0IHRoaXMgaXMgbXVjaCByYXJlci4KPiAKPiA+IFdlIHN1cmVseSBu
ZWVkIGEgcGxhY2UgdG8gbm90aWNlIHVzZXJzIHRoaXMgc2l0dWF0aW9uIHdoZW4gdXNpbmcgUENS
Cj4gPiAwfjcuCj4gCj4gUENScyA4LTkgcHJvYmFibHkgaGF2ZSB0byBiZSBhbGwgemVyb3MgYXQg
dGhlIHRpbWUgb2Ygc2VhbGluZyAocnVubmluZyB0aGUKPiB1c2VyIHNwYWNlIGFwcGxpY2F0aW9u
IGZvciBzZXRpbmcgdGhpcyB1cCkgc28gdGhleSBoYXZlIHRoZSB2YWx1ZXMgYXQgdGhlCj4gdGlt
ZSBiZWZvcmUgZ3J1YiBtZWFzdXJlcyBrZXJuZWwgYW5kIGluaXRyYW1mcywgcmlnaHQ/Cj4gCkZv
ciBncnViLXByb3RlY3QsIHllcy4gT24gdGhlIG90aGVyIGhhbmQsIHBjci1vcmFjbGUgY2FuIHBy
ZWRpY3QgUENSIDkKYmFzZWQgb24gdGhlIGN1cnJlbnQgZ3J1Yi5jZmcgYW5kIHRoZSBldmVudGxv
Zy4gUENSIDggaXMgdHJpY2t5IGJlY2F1c2UKZ3J1YiBtZWFzdXJlcyB0aGUgY29tbWFuZCB3aXRo
IHRoZSBleHBhbmRlZCB2YXJpYWJsZXMsIGFuZCBwY3Itb3JhY2xlIGhhcwp0byBiZSBpbXByb3Zl
ZCB0byBwYXJzZSBhbGwgZ3J1YiBjb25maWcgZmlsZXMgdG8gbWFrZSB0aGUgcHJlZGljdGlvbi4K
CkdhcnkgTGluCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
XwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0
cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
