Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 95A29C3ABC8
	for <grub-devel@archiver.kernel.org>; Mon, 16 Sep 2024 02:24:46 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sq1PV-0003KF-EV; Sun, 15 Sep 2024 22:24:17 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1sq1PT-0003K7-8Z
 for grub-devel@gnu.org; Sun, 15 Sep 2024 22:24:15 -0400
Received: from mail-wm1-x341.google.com ([2a00:1450:4864:20::341])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1sq1PR-0007X4-EM
 for grub-devel@gnu.org; Sun, 15 Sep 2024 22:24:15 -0400
Received: by mail-wm1-x341.google.com with SMTP id
 5b1f17b1804b1-42cd74c0d16so38934885e9.1
 for <grub-devel@gnu.org>; Sun, 15 Sep 2024 19:24:12 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1726453451; x=1727058251; darn=gnu.org;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to;
 bh=/SNnVryuWNMfhXi//7CSITCziiZXlthZG2JMURXgfAo=;
 b=AdV9IFD/yKCklODcP4HGBh7LqqD2ly25fw6LoGiFiz9VKlRrZp/oKNoDU0fZ62A5hS
 58O88bc52luC5XlvWw9QPgL2Sl9Pm5//A4PaYvnqBAQqk14y6AZmdCjsDBWfRBTeuIVd
 KOpF0UlJoVYid8y9QX+VOB0DU6pZpuLSY48RR30/bfAjtEpJNfVse/5msdPDkyBTVDuC
 ysuFrnW7CkYMtoklDtBs3fCBd29PkvYg9rP9Vkiltdw6q2Q/bemsUHlaKUbaVfXmE6x1
 kHx0oVji9NlOaZ+PvcyD28FpjSCxlXZ12KOGilt07XMybQ4LEFZfk91DETgI0qMBYZXr
 b+lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1726453451; x=1727058251;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=/SNnVryuWNMfhXi//7CSITCziiZXlthZG2JMURXgfAo=;
 b=F7LzVlxkIVLVM2zSZ2yxuV1eF+kJgRE8p+XWliza+LDz3mQm7H11dRZprD0l7B6RLN
 SOtq9tdc19Sp7NYkUMcCE09bbnMe5MINjkiJwQWoLN0/HTSl+o4S5vw63FbucdKZUTpB
 tJBhLIUJoJUt3P6x8k3qkxg83boTcbEGFT5jKlxxPUlO22rpH/q4qLHUfldQyw3WF2l0
 f6u/1I1gUHAs1YaVfAvD7sVfdWCfdjHYXuvADNe+SRmvIuPBT+bUOLw1a7Cjeym0gACZ
 GscLVcklfHx/ji8x71aQQiVeVn+AggcI/S79DmyRxcAid29te6pXgvWfD/lDmeVomAIK
 lHmA==
X-Gm-Message-State: AOJu0YyH0RDf06zEUI6Ok2vphvclOX1Dj3AfsOMPuByHEtTGwnydVIrC
 x6pK3LKm08KO5Up4dj5jZPYHCwErEg+f8EWVoMJp2tvZJBoO64ZjAg3p3+x4zt0=
X-Google-Smtp-Source: AGHT+IH7tXuxqi5pz5poRmdkAjIPxSC3NFg86v7MbQyzZoMmzMcz12igIOgAFOnOlZQtEJRX5fqSpA==
X-Received: by 2002:a05:600c:45cf:b0:42c:a802:540a with SMTP id
 5b1f17b1804b1-42cdb511f33mr111636205e9.7.1726453449649; 
 Sun, 15 Sep 2024 19:24:09 -0700 (PDT)
Received: from GaryLaptop (111-240-129-159.dynamic-ip.hinet.net.
 [111.240.129.159]) by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-7db4992ca6csm3301501a12.55.2024.09.15.19.24.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 15 Sep 2024 19:24:09 -0700 (PDT)
Date: Mon, 16 Sep 2024 10:24:03 +0800
To: Stefan Berger <stefanb@linux.ibm.com>
Subject: Re: [PATCH v19 00/33] Automatic Disk Unlock with TPM2
Message-ID: <20240916022403.xkvmltkbtdxgkujn@GaryLaptop>
References: <20240906091125.11570-1-glin@suse.com>
 <8ba5075b-2089-43ff-bb19-9c2d8a7af873@linux.ibm.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <8ba5075b-2089-43ff-bb19-9c2d8a7af873@linux.ibm.com>
Received-SPF: pass client-ip=2a00:1450:4864:20::341;
 envelope-from=glin@suse.com; helo=mail-wm1-x341.google.com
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

T24gRnJpLCBTZXAgMTMsIDIwMjQgYXQgMTA6MzI6MzlBTSAtMDQwMCwgU3RlZmFuIEJlcmdlciB3
cm90ZToKPiAKPiAKPiBPbiA5LzYvMjQgNToxMCBBTSwgR2FyeSBMaW4gd3JvdGU6Cj4gPiBHSVQg
cmVwbyBmb3IgdjE5OiBodHRwczovL2dpdGh1Yi5jb20vbGNwL2dydWIyL3RyZWUvdHBtMi11bmxv
Y2stdjE5Cj4gPiAKPiA+IFRoaXMgcGF0Y2ggc2VyaWVzIGlzIGJhc2VkIG9uICJBdXRvbWF0aWMg
VFBNIERpc2sgVW5sb2NrIigqMSkgcG9zdGVkIGJ5Cj4gPiBIZXJuYW4gR2F0dGEgdG8gaW50cm9k
dWNlIHRoZSBrZXkgcHJvdGVjdG9yIGZyYW1ld29yayBhbmQgVFBNMiBzdGFjawo+ID4gdG8gR1JV
QjIsIGFuZCB0aGlzIGNvdWxkIGJlIGEgdXNlZnVsIGZlYXR1cmUgZm9yIHRoZSBzeXN0ZW1zIHRv
Cj4gPiBpbXBsZW1lbnQgZnVsbCBkaXNrIGVuY3J5cHRpb24uCj4gPiAKPiA+IFRvIHN1cHBvcnQg
VFBNIDIuMCBLZXkgRmlsZSBmb3JtYXQoKjIpLCBwYXRjaCAxfjcsOS0xNiBhcmUgZ3JhYmJlZCBm
cm9tCj4gPiBEYW5pZWwgQXh0ZW5zJ3MgImFwcGVuZGVkIHNpZ25hdHVyZSBzZWN1cmUgYm9vdCBz
dXBwb3J0IiAoKjMpIHRvIGltcG9ydAo+ID4gbGlidGFzbjEgaW50byBncnViMi4gQmVzaWRlcywg
dGhlIGxpYnRhc24xIHZlcnNpb24gaXMgdXBncmFkZWQgdG8KPiA+IDQuMTkuMCBpbnN0ZWFkIG9m
IDQuMTYuMCBpbiB0aGUgb3JpZ2luYWwgcGF0Y2guCj4gCj4gCj4gSSB3YXMgZ29pbmcgdG8gdHJ5
IGl0IG91dCBub3cgKG9uIGEgcHBjNjQgbWFjaGluZSkgYnV0IGZhaWwgdG8gY29uZmlndXJlIGl0
Lgo+IFRoZSBjb25maWd1cmUgYW5kIGJ1aWxkIHdvcmsgb24gdGlwIG9mIG1hc3Rlci4KPiAKPiA+
IGdpdCBjbGVhbiAteGRmIDsgLi9ib290c3RyYXAgJiYgLi9jb25maWd1cmUgLS1wcmVmaXg9L3Vz
cgo+IFsuLi5dCj4gVXNpbmcgcHl0aG9uMy4uLgo+IEltcG9ydGluZyB1bmljb2RlLi4uCj4gSW1w
b3J0aW5nIGxpYmdjcnlwdC4uLgo+IEltcG9ydGluZyBsaWJ0YXNuMS4uLgo+IGNwOiBjYW5ub3Qg
c3RhdCAnZ3J1Yi1jb3JlL2xpYi9saWJ0YXNuMS9saWIvKi5bY2hdJzogTm8gc3VjaCBmaWxlIG9y
Cj4gZGlyZWN0b3J5ClRoYXQncyB3ZWlyZC4gVGhlIHNlY29uZCBwYXRjaCwgImxpYnRhc24xOiBp
bXBvcnQgbGlidGFzbjEtNC4xOS4wIiwKaW1wb3J0cyB0aGUgbGlidGFzbjEgZmlsZXMgaW50byBn
cnViLWNvcmUvbGliL2xpYnRhc24xLywgYW5kIHRob3NlCnNvdXJjZSBmaWxlcyBhcmUgc3VwcG9z
ZWQgdG8gZXhpc3Qgd2hlbiBhcHBseWluZyB0aGUgcGF0Y2ggbWVudGlvbmVkCmJlbG93LgoKSSds
bCBkbyBhIHRob3JvdWdoIGNoZWNrIGZvciB0aGF0Li4uCgpHYXJ5IExpbgoKPiBydW5uaW5nOiBB
VVRPUE9JTlQ9dHJ1ZSBMSUJUT09MSVpFPXRydWUgYXV0b3JlY29uZiAtLXZlcmJvc2UgLS1pbnN0
YWxsCj4gLS1mb3JjZSAtSSBtNCAgLS1uby1yZWN1cnNpdmUKPiBhdXRvcmVjb25mOiBFbnRlcmlu
ZyBkaXJlY3RvcnkgYC4nCj4gYXV0b3JlY29uZjogcnVubmluZzogdHJ1ZSAtLWZvcmNlCj4gYXV0
b3JlY29uZjogcnVubmluZzogYWNsb2NhbCAtSSBtNCAtLWZvcmNlIC1JIG00Cj4gYXV0b3JlY29u
ZjogY29uZmlndXJlLmFjOiB0cmFjaW5nCj4gYXV0b3JlY29uZjogY29uZmlndXJlLmFjOiBub3Qg
dXNpbmcgTGlidG9vbAo+IGF1dG9yZWNvbmY6IHJ1bm5pbmc6IC91c3IvYmluL2F1dG9jb25mIC0t
aW5jbHVkZT1tNCAtLWZvcmNlCj4gYXV0b3JlY29uZjogcnVubmluZzogL3Vzci9iaW4vYXV0b2hl
YWRlciAtLWluY2x1ZGU9bTQgLS1mb3JjZQo+IGF1dG9yZWNvbmY6IHJ1bm5pbmc6IGF1dG9tYWtl
IC0tYWRkLW1pc3NpbmcgLS1jb3B5IC0tZm9yY2UtbWlzc2luZwo+IGNvbmZpZ3VyZS5hYzo1MDog
aW5zdGFsbGluZyAnYnVpbGQtYXV4L2NvbmZpZy5ndWVzcycKPiBjb25maWd1cmUuYWM6NTA6IGlu
c3RhbGxpbmcgJ2J1aWxkLWF1eC9jb25maWcuc3ViJwo+IGNvbmZpZ3VyZS5hYzo1NjogaW5zdGFs
bGluZyAnYnVpbGQtYXV4L2luc3RhbGwtc2gnCj4gY29uZmlndXJlLmFjOjU2OiBpbnN0YWxsaW5n
ICdidWlsZC1hdXgvbWlzc2luZycKPiBhdXRvbWFrZTogZXJyb3I6IGNhbm5vdCBvcGVuIDwgTWFr
ZWZpbGUudXRpbC5hbTogTm8gc3VjaCBmaWxlIG9yIGRpcmVjdG9yeQo+IGF1dG9yZWNvbmY6IGF1
dG9tYWtlIGZhaWxlZCB3aXRoIGV4aXQgc3RhdHVzOiAxCj4gLi9ib290c3RyYXA6IGF1dG9yZWNv
bmYgZmFpbGVkCj4gCj4gCj4gCj4gQmlzZWN0aW5nIHRoZSBzZXJpZXMgb2YgcGF0Y2hlcyB3aXRo
IHRoZSBhYm92ZSBjb21tYW5kIGxpbmUgcnVuIGF0IGVhY2ggc3RlcAo+IGxlYWRzIHRvOgo+IAo+
IDcwZmZmMWYwZDA0ZjU3NjkyMTYxOWZkZGFmMDY2ZDFmMmM3MzI1NWMgaXMgdGhlIGZpcnN0IGJh
ZCBjb21taXQKPiBjb21taXQgNzBmZmYxZjBkMDRmNTc2OTIxNjE5ZmRkYWYwNjZkMWYyYzczMjU1
Ywo+IEF1dGhvcjogRGFuaWVsIEF4dGVucyA8ZGphQGF4dGVucy5uZXQ+Cj4gRGF0ZTogICBGcmkg
U2VwIDYgMTc6MTE6MDcgMjAyNCArMDgwMAo+IAo+ICAgICBsaWJ0YXNuMTogY29tcGlsZSBpbnRv
IGFzbjEgbW9kdWxlCj4gCj4gICAgIENyZWF0ZSBhIHdyYXBwZXIgZmlsZSB0aGF0IHNwZWNpZmll
cyB0aGUgbW9kdWxlIGxpY2Vuc2UuCj4gICAgIFNldCB1cCB0aGUgbWFrZWZpbGUgc28gaXQgaXMg
YnVpbHQuCj4gCj4gICAgIFNpZ25lZC1vZmYtYnk6IERhbmllbCBBeHRlbnMgPGRqYUBheHRlbnMu
bmV0Pgo+ICAgICBTaWduZWQtb2ZmLWJ5OiBHYXJ5IExpbiA8Z2xpbkBzdXNlLmNvbT4KPiAgICAg
UmV2aWV3ZWQtYnk6IERhbmllbCBLaXBlciA8ZGFuaWVsLmtpcGVyQG9yYWNsZS5jb20+Cj4gCj4g
IGF1dG9nZW4uc2ggICAgICAgICAgICAgICAgICAgICAgICAgfCAxOSArKysrKysrKysrKysrKysr
KysrCj4gIGdydWItY29yZS9NYWtlZmlsZS5jb3JlLmRlZiAgICAgICAgfCAxNSArKysrKysrKysr
KysrKysKPiAgZ3J1Yi1jb3JlL2xpYi9saWJ0YXNuMV93cmFwL3dyYXAuYyB8IDI3ICsrKysrKysr
KysrKysrKysrKysrKysrKysrKwo+ICAzIGZpbGVzIGNoYW5nZWQsIDYxIGluc2VydGlvbnMoKykK
PiAgY3JlYXRlIG1vZGUgMTAwNjQ0IGdydWItY29yZS9saWIvbGlidGFzbjFfd3JhcC93cmFwLmMK
PiAKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWIt
ZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5v
cmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
