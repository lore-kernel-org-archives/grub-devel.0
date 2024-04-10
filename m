Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id EEE3DCD1296
	for <grub-devel@archiver.kernel.org>; Wed, 10 Apr 2024 06:45:31 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1ruRhS-0005L1-GI; Wed, 10 Apr 2024 02:44:50 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1ruRhR-0005Kt-1Q
 for grub-devel@gnu.org; Wed, 10 Apr 2024 02:44:49 -0400
Received: from mail-lj1-x232.google.com ([2a00:1450:4864:20::232])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1ruRhO-0005fJ-EM
 for grub-devel@gnu.org; Wed, 10 Apr 2024 02:44:48 -0400
Received: by mail-lj1-x232.google.com with SMTP id
 38308e7fff4ca-2d6fd3cfaa6so79672301fa.2
 for <grub-devel@gnu.org>; Tue, 09 Apr 2024 23:44:45 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1712731484; x=1713336284; darn=gnu.org;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to;
 bh=jq6JVQ7Yyg894BGPL5XJF9DYG5jO6+qH6amARThIxUk=;
 b=HSb56MX+H6ePwY94J+Ws2ZhOJm+K4c80Gf6tGIpNK7JUtPhVu9LDOhZe2LbpaTcEMj
 ya8brZfyG4aaorYBm9l7ThDzgQ4I2WBDH8HhoQqf+LOJmZs+TmuxCPed6eMqe51YmGta
 DAwaA9QdordrCLjaoKx6btOnQjIXztU/1swwGieZP2W/dWprNzkMO5mNhHuAn52mN2B2
 4PpePixeuUduVDXDcmr9wiGupg/gMY5IJbIH+rJn31CTKCFhjVEAbJI9zQTgnnXxjFem
 ma0817leV2dduJClh+rvXFimOSB9RisD3iF2MuwUvia26Ebivn/regMbijax1MvkOurs
 HYvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1712731484; x=1713336284;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=jq6JVQ7Yyg894BGPL5XJF9DYG5jO6+qH6amARThIxUk=;
 b=bjTisfwctsPjBqJX1wzijVN8f1xr1S4XrzAxezo3jTnZJPEzBF7G1QCc7nb5ggk+F2
 CFLiq0oUAXGxKplzpkd/7xbE0YlGAhtkDRLu85loWvSbrwrGsyfBoGCjQbv1Y1yaz6bV
 FA8u399rjYkakzKovQCvcPSdI1rvtevJBugkYtqI6GL5DrRLRAXloTho26gslyUiwdMV
 mD4wSiOyQqolhJZaV78iA/0TuxV1R3+uLkourHqBrATvv609VaZux1MclcLbDWiRKeYy
 eSbBITsvZiHWh0BSO1xD7Lr7q/u38ypCyKjztjJzU7JTTG2TSmhM7FbCWwjPc3Lldq6g
 i8qw==
X-Gm-Message-State: AOJu0Yy/DwTcRznJ/b2mi7MBKjcT8iHS0lpmibRkU/3M6Hl5yAVv22Br
 +E470yceKBStxTlqGiLQKFyeIGme98k0J7z5Z+7XCFRKdh7qafPqfeVkgkBAY2Q=
X-Google-Smtp-Source: AGHT+IESfahOpKvX0rFKZ/IhxarDA9SqIAwStTH9flVcVTK8vgFT7uZeoFqnx2pfaOsIW0N9NM4Qog==
X-Received: by 2002:a2e:7807:0:b0:2d8:3a46:8ab6 with SMTP id
 t7-20020a2e7807000000b002d83a468ab6mr1017559ljc.17.1712731483985; 
 Tue, 09 Apr 2024 23:44:43 -0700 (PDT)
Received: from GaryLaptop (111-240-138-204.dynamic-ip.hinet.net.
 [111.240.138.204]) by smtp.gmail.com with ESMTPSA id
 m13-20020a17090aab0d00b002a54632931bsm689671pjq.23.2024.04.09.23.44.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 09 Apr 2024 23:44:32 -0700 (PDT)
Date: Wed, 10 Apr 2024 14:44:27 +0800
To: Stefan Berger <stefanb@linux.ibm.com>
Subject: Re: [PATCH v10 10/20] tpm2: Add TPM Software Stack (TSS)
Message-ID: <20240410064427.4jei6ydso5v5z2u2@GaryLaptop>
References: <20240409083052.27390-1-glin@suse.com>
 <20240409083052.27390-11-glin@suse.com>
 <d424756b-86a1-47d9-8064-dbcf904891ee@linux.ibm.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <d424756b-86a1-47d9-8064-dbcf904891ee@linux.ibm.com>
Received-SPF: permerror client-ip=2a00:1450:4864:20::232;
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
 Hernan Gatta <hegatta@linux.microsoft.com>, Daniel Axtens <dja@axtens.net>,
 Daniel Kiper <daniel.kiper@oracle.com>, shkhisti@microsoft.com,
 jaskaran.khurana@microsoft.com, christopher.co@microsoft.com,
 daniel.mihai@microsoft.com, jaredz@redhat.com, development@efficientek.com,
 jejb@linux.ibm.com, mchang@suse.com, patrick.colp@oracle.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gVHVlLCBBcHIgMDksIDIwMjQgYXQgMTE6MzI6NDRBTSAtMDQwMCwgU3RlZmFuIEJlcmdlciB3
cm90ZToKPiAKPiAKPiBPbiA0LzkvMjQgMDQ6MzAsIEdhcnkgTGluIHZpYSBHcnViLWRldmVsIHdy
b3RlOgo+ID4gRnJvbTogSGVybmFuIEdhdHRhIDxoZWdhdHRhQGxpbnV4Lm1pY3Jvc29mdC5jb20+
Cj4gPiAKPiA+IEEgVHJ1c3RlZCBQbGF0Zm9ybSBNb2R1bGUgKFRQTSkgU29mdHdhcmUgU3RhY2sg
KFRTUykgcHJvdmlkZXMgbG9naWMgdG8KPiA+IGNvbXBvc2UsIHN1Ym1pdCwgYW5kIHBhcnNlIFRQ
TSBjb21tYW5kcyBhbmQgcmVzcG9uc2VzLgo+ID4gCj4gPiBBIGxpbWl0ZWQgbnVtYmVyIG9mIFRQ
TSBjb21tYW5kcyBtYXkgYmUgYWNjZXNzZWQgdmlhIHRoZSBFRkkgVENHMgo+ID4gcHJvdG9jb2wu
IFRoaXMgcHJvdG9jb2wgZXhwb3NlcyBmdW5jdGlvbmFsaXR5IHRoYXQgaXMgcHJpbWFyaWx5IGdl
YXJlZAo+ID4gdG93YXJkIFRQTSB1c2FnZSB3aXRoaW4gdGhlIGNvbnRleHQgb2YgU2VjdXJlIEJv
b3QuIEZvciBhbGwgb3RoZXIgVFBNCj4gPiBjb21tYW5kcywgaG93ZXZlciwgc3VjaCBhcyBzZWFs
aW5nIGFuZCB1bnNlYWxpbmcsIHRoaXMgcHJvdG9jb2wgZG9lcyBub3QKPiA+IHByb3ZpZGUgYW55
IGhlbHAsIHdpdGggdGhlIGV4Y2VwdGlvbiBvZiBwYXNzdGhyb3VnaCBjb21tYW5kIHN1Ym1pc3Np
b24uCj4gPiAKPiA+IFRoZSBTdWJtaXRDb21tYW5kIG1ldGhvZCBhbGxvd3MgYSBjYWxsZXIgdG8g
c2VuZCByYXcgY29tbWFuZHMgdG8gdGhlCj4gPiBzeXN0ZW0ncyBUUE0gYW5kIHRvIHJlY2VpdmUg
dGhlIGNvcnJlc3BvbmRpbmcgcmVzcG9uc2UuIFRoZXNlCj4gPiBjb21tYW5kL3Jlc3BvbnNlIHBh
aXJzIGFyZSBmb3JtYXR0ZWQgdXNpbmcgdGhlIFRQTSB3aXJlIHByb3RvY29sLiBUbwo+ID4gY29u
c3RydWN0IGNvbW1hbmRzIGluIHRoaXMgd2F5LCBhbmQgdG8gcGFyc2UgdGhlIFRQTSdzIHJlc3Bv
bnNlLCBpdCBpcwo+ID4gbmVjZXNzYXJ5IHRvLCBmaXJzdCwgcG9zc2VzcyBrbm93bGVkZ2Ugb2Yg
dGhlIHZhcmlvdXMgVFBNIHN0cnVjdHVyZXMsIGFuZCwKPiA+IHNlY29uZCwgb2YgdGhlIFRQTSB3
aXJlIHByb3RvY29sIGl0c2VsZi4KPiA+IAo+ID4gQXMgc3VjaCwgdGhpcyBwYXRjaCBpbmNsdWRl
cyBhIHNldCBvZiBoZWFkZXIgZmlsZXMgdGhhdCBkZWZpbmUgdGhlCj4gPiBuZWNlc3NhcnkgVFBN
IHN0cnVjdHVyZXMgYW5kIFRTUyBmdW5jdGlvbnMsIGltcGxlbWVudGF0aW9ucyBvZiB2YXJpb3Vz
Cj4gPiBUUE0yXyogZnVuY3Rpb25zIChpbnZlbnRvcmllZCBiZWxvdyksIGFuZCBsb2dpYyB0byB3
cml0ZSBhbmQgcmVhZCBjb21tYW5kCj4gPiBhbmQgcmVzcG9uc2UgYnVmZmVycywgcmVzcGVjdGl2
ZWx5LCB1c2luZyB0aGUgVFBNIHdpcmUgcHJvdG9jb2wuCj4gPiAKPiA+IEZ1bmN0aW9uczogVFBN
Ml9DcmVhdGUsIFRQTTJfQ3JlYXRlUHJpbWFyeSwgVFBNMl9FdmljdENvbnRyb2wsCj4gPiBUUE0y
X0ZsdXNoQ29udGV4dCwgVFBNMl9Mb2FkLCBUUE0yX1BDUl9SZWFkLCBUUE0yX1BvbGljeUdldERp
Z2VzdCwKPiA+IFRQTTJfUG9saWN5UENSLCBUUE0yX1JlYWRQdWJsaWMsIFRQTTJfU3RhcnRBdXRo
U2Vzc2lvbiwgVFBNMl9VbnNlYWwsCj4gPiBUUE0yX0xvYWRFeHRlcm5hbCwgVFBNMl9IYXNoU2Vx
dWVuY2VTdGFydCwgVFBNMl9TZXF1ZW5jZVVwZGF0ZSwKPiA+IFRQTTJfU2VxdWVuY2VDb21wbGV0
ZSwgVFBNMl9IYXNoLCBUUE0yX1ZlcmlmeVNpZ25hdHVyZSwKPiA+IFRQTTJfUG9saWN5QXV0aG9y
aXplLCBUUE0yX1Rlc3RQYXJtcwo+ID4gCj4gPiBTaWduZWQtb2ZmLWJ5OiBIZXJuYW4gR2F0dGEg
PGhlZ2F0dGFAbGludXgubWljcm9zb2Z0LmNvbT4KPiA+IFNpZ25lZC1vZmYtYnk6IEdhcnkgTGlu
IDxnbGluQHN1c2UuY29tPgo+ID4gLS0tCj4gPiAgIGdydWItY29yZS90cG0yL2J1ZmZlci5jICAg
ICAgICAgICAgICAgIHwgIDE0NSArKysKPiA+ICAgZ3J1Yi1jb3JlL3RwbTIvbXUuYyAgICAgICAg
ICAgICAgICAgICAgfCAxMTUwICsrKysrKysrKysrKysrKysrKysrKysKPiA+ICAgZ3J1Yi1jb3Jl
L3RwbTIvdGNnMi5jICAgICAgICAgICAgICAgICAgfCAgMTQzICsrKwo+ID4gICBncnViLWNvcmUv
dHBtMi90cG0yLmMgICAgICAgICAgICAgICAgICB8IDEyMjEgKysrKysrKysrKysrKysrKysrKysr
KysrCj4gCj4gQXBhcnQgZnJvbSB0aGF0IHRoaXMgaXMgJ2EgbG90JyAoYW5kIG1heWJlIG1vcmUg
Y29tcGxldGUgdGhhbiBpdCBuZWVkcyB0bwo+IGJlKQpUaGVyZSBhcmUgc29tZSBjb21tYW5kcyBh
ZGRlZCBpbiB0aGUgZWFybHkgZGV2ZWxvcG1lbnQgc3RhZ2UgYnV0IGVuZGVkIHVwIG5vdAp1c2Vk
LiBJIGtlcHQgdGhvc2UgY29tbWFuZHMgc2luY2UgdGhleSBhcmUgYWxyZWFkeSB0aGVyZSBhbmQg
bWF5IGJlCnVzZWZ1bCBpbiBzb21lIGRheS4KCj4gdGhlIG9ubHkgdGhpbmcgdGhhdCBjb3VnaHQg
bXkgYXR0ZW50aW9uIHdhcyB0aGF0IG1vc3QgdGltZXMgeW91IGhhdmUgYQo+IGRlZmF1bHQ6IGhh
bmRsZXIgaW4gYSBjYXNlIHN0YXRlbWVudHMsIG9jY2FzaW9uYWxseSBpdCdzIG1pc3NpbmcuIE1h
eWJlIHlvdQo+IHNob3VsZCBhZGQgc29tZSBtaXNzaW5nIGRlZmF1bHQ6IGhhbmRsZXJzLgo+IApP
b3BzLCB0aGFua3MgZm9yIHNwb3R0aW5nIHRoYXQuIEknbGwgYWRkIHRob3NlIG1pc3NpbmcgZGVm
YXVsdDoKaGFuZGxlcnMuCgo+IEFsc28sIFN5bm9wc2lzIHNob3VsZCBleHRlbmQgQ292ZXJpdHkg
dG8gcHJvdmlkZSBSZXZpZXdlZC1ieSdzIDotKS4KPiAKVGhhdCBjb3VsZCBiZSBhIG5pY2UgZmVh
dHVyZSA6KQoKVGhhbmtzLAoKR2FyeSBMaW4KCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251
Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
