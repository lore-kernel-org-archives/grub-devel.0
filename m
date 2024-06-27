Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 4A82BC41513
	for <grub-devel@archiver.kernel.org>; Thu, 27 Jun 2024 10:39:57 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sMmXE-0000ie-UT; Thu, 27 Jun 2024 06:39:24 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1sMmXC-0000iM-NR
 for grub-devel@gnu.org; Thu, 27 Jun 2024 06:39:22 -0400
Received: from smtp-relay-internal-1.canonical.com ([185.125.188.123])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1sMmXA-0001Ty-9g
 for grub-devel@gnu.org; Thu, 27 Jun 2024 06:39:22 -0400
Received: from mail-oo1-f72.google.com (mail-oo1-f72.google.com
 [209.85.161.72])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id EB6973FB68
 for <grub-devel@gnu.org>; Thu, 27 Jun 2024 10:39:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1719484755;
 bh=tu2K/OVuG47FaLcWqjEUWrK/6EKYoKEf5bVXWu+SFDQ=;
 h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
 To:Content-Type;
 b=t0FwdmFtv+wUK+YpOZ42iqyXq8MH7Lpo10m273vPOy6eCNhX8BTUst8KB6v/DNcIC
 nS78ycANj6zhoQfzpIzNxAOscWM7IuT+BPzK4/Hvs1ULmNMrje/55cPw0EIDMfuaF6
 zEttBSHYWM3pxy6BpV1hkkZW3LwXh3XD4G55rl8jeWYKc1BXrsbo2t4Hz4AWlNja7i
 wn659HKX1YalRKNqM2pU1zFjMI5ihvU70kAUCYqP668uOPLil5JiIfO8/rOhvA9ePA
 03/DHQ+G2T0BlD0esW/S7HpAAs9XtjUMKVpvEPS/87/WHLt31cKBBQySt2tgC6GooE
 DRstjunULVoww==
Received: by mail-oo1-f72.google.com with SMTP id
 006d021491bc7-5c1d89ba6f5so5920855eaf.1
 for <grub-devel@gnu.org>; Thu, 27 Jun 2024 03:39:15 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1719484754; x=1720089554;
 h=content-transfer-encoding:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=tu2K/OVuG47FaLcWqjEUWrK/6EKYoKEf5bVXWu+SFDQ=;
 b=MWKEc3VZYu0o7H3gkOBxxIpxZYV+Z1AqH22r6qzLyTVcs+gwlo+5xN57k+wCMAW/D9
 rLHWs/CP0Bh8qZz7M/J38DL4mpgO5fQZnI3F01R5zHTzjmBQlKl5/nmKf+gM6Uu/lz+2
 DG0S1IKfY6uD/fm1v+O+VkEaLNUicOCMWgxyYR3A+2Lhq5mDRsNsWSC42FFkTyWRmKuV
 oUOm/3cWde8RYqwkKzl8Z99T87GJrNlfau6sam8o6kHLT32M5nGvEYOo9oazRouPx+Hl
 MISqB+DDqCmGGCjWSXI54XanCUtWZ7yylVo5Zg2chpXocAVfoFhcqK4tk8VAIAa7PzfV
 Tkdw==
X-Gm-Message-State: AOJu0YyYabNVQiD9X+zqqVxBeiKANuzKBzkoSbVPCYoa5Dc/CXqBR1YW
 lTCj11o/90I6mRKgTo/UCNU3DXun6A2ggP81Ms/EVrCjb+cCc4f0NBdMRjmsQ2oT9GCvUlmJ+fk
 O81YPt8OUpCy7/ky7SQUXvWZjsxtw7HK4pt8bp2OSbvCyjWWa4HDep0XaxBIWwnkWYst/Ncc5ks
 64A26bTt9Os/K3DbEr8xCqisccidwqCDDzCXz0+4jXQCJ96jA=
X-Received: by 2002:a4a:858a:0:b0:5ba:f20c:3629 with SMTP id
 006d021491bc7-5c1ebb01cebmr13775336eaf.4.1719484754462; 
 Thu, 27 Jun 2024 03:39:14 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IGgFLbL4kE0IsCqroj10lQKlefJzRNFi69BVpYqUUcK5FySamlFDnaOBfCW2ewddw+Ev05Rcv3bDGM6FljzR2M=
X-Received: by 2002:a4a:858a:0:b0:5ba:f20c:3629 with SMTP id
 006d021491bc7-5c1ebb01cebmr13775320eaf.4.1719484754022; Thu, 27 Jun 2024
 03:39:14 -0700 (PDT)
MIME-Version: 1.0
References: <20230523153145.822782-1-ardb@kernel.org>
 <20230523153145.822782-6-ardb@kernel.org>
 <1f418572-0028-423f-a9fc-bc788d091e2a@sairon.cz>
 <CAMj1kXGkoWf-Q-wQWvY+s7bhr3j47VSY0U_KdxopHdmLCWYbzQ@mail.gmail.com>
 <53670c23-fcfd-430f-9b1b-079049801a5d@sairon.cz>
In-Reply-To: <53670c23-fcfd-430f-9b1b-079049801a5d@sairon.cz>
From: Mate Kukri <mate.kukri@canonical.com>
Date: Thu, 27 Jun 2024 11:39:03 +0100
Message-ID: <CAAfJHtqdTq2SK42SQ3zhyK0-UDg6ZwWeegzC=083Q-Z_2XkCQg@mail.gmail.com>
Subject: Re: [REGRESSION] Re: [PATCH v4 5/5] efi: Use generic EFI loader for
 x86_64 and i386
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=185.125.188.123;
 envelope-from=mate.kukri@canonical.com;
 helo=smtp-relay-internal-1.canonical.com
X-Spam_score_int: -45
X-Spam_score: -4.6
X-Spam_bar: ----
X-Spam_report: (-4.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.212,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_NONE=0.001,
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

VGhpcyBpcyBsaWtlbHkgYW4gaXNzdWUgc3RlbW1pbmcgZnJvbSBhIGJhZCBpbnRlcmFjdGlvbiBi
ZXR3ZWVuIHRoZQpmaXJtd2FyZSdzIFBFIGxvYWRlciBhbmQgdGhlIGtlcm5lbCdzIGVmaSBzdHVi
LgoKVGhlIHJlYXNvbiBwZWltYWdlIGNhbiBhcHBlYXIgdG8gZml4IHRoaXMgYXMgaXQgYnlwYXNz
ZXMgdGhlCmZpcm13YXJlJ3MgUEUgbG9hZGVyIGZvciBzZWN1cmUgYm9vdCByZWFzb25zLgoKSGlk
aW5nIGJ1Z3MgaW4gc2FpZCBQRSBsb2FkZXIgaXMgYSBjb2luY2lkZW50YWwgc2lkZSBiZW5lZml0
IGFuZCBub3QKYW4gaW50ZW50aW9uYWwgZml4LgoKT24gVGh1LCBKdW4gMjcsIDIwMjQgYXQgMTE6
MjfigK9BTSBKYW4gxIxlcm3DoWsgPHNhaXJvbkBzYWlyb24uY3o+IHdyb3RlOgo+Cj4gSGkgQXJk
LAo+Cj4gc29ycnksIEkgZmVlbCBhIGxpdHRsZSBhc2hhbWVkIGZvciByZXBseWluZyBhZnRlciBz
dWNoIGEgbG9uZyB0aW1lIGJ1dCBJCj4gd2FudGVkIHRvIGRvIHNvbWUgZHVlIGRpbGlnZW5jZSBm
aXJzdCBhbmQgZGlkbid0IGhhdmUgdGltZSAob3IgdGhlIEF0b20KPiBib2FyZCBhcm91bmQpIHVu
dGlsIG5vdy4KPgo+ID4gRG9lcyB5b3VyIEtjb25maWcgaGF2ZSBFRklfRElTQUJMRV9QQ0lfRE1B
IGVuYWJsZWQgYnkgYW55IGNoYW5jZT8gVGhhdAo+ID4gY291bGQgZGVmaW5pdGVseSBwcm9kdWNl
IHRoZSBpc3N1ZXMgeW91IGFyZSBvYnNlcnZpbmcuCj4KPiBObywgdGhpcyBvcHRpb24gaXMgbm90
IHNldCBpbiBvdXIga2VybmVsLgo+Cj4gPiBJbiBhbnkgY2FzZSwgZ2l2ZW4gdGhhdCB5b3UgbmV2
ZXIgcmVsaWVkIG9uIHRoZSBFRkkgc3R1YiBpbiB0aGUgcGFzdAo+ID4gb24geDg2XzY0IChhcyBH
UlVCIDIuMDYgZG9lcyBub3QgcmVseSBvbiBpdCksIHlvdSBjb3VsZCBqdXN0IGRpc2FibGUKPiA+
IHRoYXQgaW4geW91ciBLY29uZmlnLgo+ID4KPiA+IFRoYXQgb2YgY291cnNlIGRvZXMgbm90IHNv
bHZlIHRoZSBGdWppdHN1IGlzc3VlLCB3aGljaCBhcHBhcmVudGx5Cj4gPiByZXF1aXJlcyBib290
IHZpYSB0aGUgRUZJIHN0dWIsIGJ1dCBJIGRvbid0IGhhdmUgYSBzb2x1dGlvbiBmb3IgdGhhdCAt
Cj4gPiBJIHN1cHBvc2UgdGhhdCBzaW1wbHkgbmV2ZXIgd29ya2VkIHdpdGggdGhlIG9sZCAnd29y
a2luZycgdmVyc2lvbiBvZgo+ID4gdGhlIE9TPwo+Cj4gVGhlIGdvYWwgaXMgdG8gaGF2ZSBhIHNp
bmdsZSBjb25maWd1cmF0aW9uIHRoYXQgd29ya3MgZm9yIGJvdGggKG9yCj4gaWRlYWxseSAtIGFs
bCBhbWQ2NCkgdGFyZ2V0cyBzbyBkaXNhYmxpbmcgRUZJIHN0dWIgaXMgbm90IGFuIG9wdGlvbi4K
PiBXaXRoIG5vIGNoYW5nZXMgaW4gdGhlIGtlcm5lbCBpbiB0aGUgbWVhbnRpbWUsIGp1c3QgR1JV
QiAyLjA2IGxvYWRlZAo+IGtlcm5lbCB3aXRob3V0IGlzc3VlcyBvbiBib3RoIGRldmljZXMuCj4K
PiBBbnl3YXksIHdoYXQgaGVsZCBtZSB1cCBhIGJpdCBpcyB0aGF0IEkgd2FudGVkIHRvIHRyeSBh
bnkgb2YgdGhlIG1ham9yCj4gZGlzdHJpYnV0aW9ucyB0aGF0IGFscmVhZHkgYWRvcHRlciBHUlVC
IDIuMTIuIEkgdGVzdGVkIFVidW50dSAyNC4wNCBhbmQKPiBBcmNoJ3MgYnVpbGQgb2YgR1JVQi4g
V2hpbGUgQXJjaCdzIEdSVUIgYmVoYXZlcyBleGFjdGx5IHRoZSBzYW1lIHdheQo+IChlcnJvciBs
b2FkaW5nIGltYWdlKSBJIHdhcyBhIGJpdCBwdXp6bGVkIHRoYXQgaXQncyBub3QgdGhlIGNhc2Ug
b2YKPiBVYnVudHUuIEl0IHRvb2sgbWUgYSB3aGlsZSB0byBmaWd1cmUgb3V0IHdoeSBiZWNhdXNl
IHRoZXJlIGFyZSBxdWl0ZQo+IG1hbnkgcGF0Y2hlcyBhcHBsaWVkIGJ1dCBpbiB0aGUgZW5kIGl0
IGJvaWxlZCB1cCB0byB0aGUgZm9sbG93aW5nIHR3bwo+IGZyb20gdGhlIGdydWIgcGFja2FnZSBy
ZXBvIFsxXToKPgo+IC0gbG9hZGVyLWZyYW1ld29yay5wYXRjaAo+IC0gZWZpLXVzZS1wZWltYWdl
LXNoaW0ucGF0Y2gKPgo+IFZhbmlsbGEgR1JVQiB3aXRoIHRoZXNlIHR3byBwYXRjaGVzIEFORCB3
aXRoIHRoZSBpbnRyb2R1Y2VkIGBwZWltYWdlYAo+IG1vZHVsZSBhZGRlZCB0byB0aGUgR1JVQiBi
aW5hcnkgYm9vdHMgb3VyIGtlcm5lbCBjb3JyZWN0bHkuCj4KPiBBdCB0aGlzIHBvaW50IEkgZG9u
J3QgaGF2ZSB0aGUga25vd2xlZGdlIHRvIGZpZ3VyZSBvdXQgaWYgaXQncyBqdXN0IHNpZGUKPiBl
ZmZlY3Qgb2YgdGhhdCBjaGFuZ2VzIG9yIGlmIHRoZXkgaW5kZWVkIG1ha2UgYW55IGRpZmZlcmVu
Y2UuIEFuZCBJJ20KPiBub3Qgc3VyZSB3aGF0IGVmZmVjdCBpdCBoYXMgb24gdGhlIEZ1aml0c3Ug
Ym9hcmQgYnV0IEkgY2FuJ3QgZmluZCBhbnkKPiBtZW50aW9ucyBvZiBpdCBpbiBVYnVudHUncyBp
c3N1ZSB0cmFja2VyIG9yIGFueXdoZXJlIG9uIHRoZSBpbnRlcm5ldCBzbwo+IEkgKmd1ZXNzKiBp
dCdzIGZpbmUuCj4KPiBJIGRvbid0IGtub3cgd2hhdCBlbHNlIHRvIHRyeSBhdCB0aGlzIHBvaW50
LiBJZiB5b3UnZCBsaWtlIHRvIGxvb2sgaW50bwo+IHRoZSBpc3N1ZSB5b3Vyc2VsZiwgSSBjYW4g
Z2l2ZSB5b3UgdGhlIGJvYXJkIEkgaGF2ZSwgaW4gdGhlIGVuZCBpdCBoYXMKPiBubyBvdGhlciB1
c2UgZm9yIG1lIHRoYW4gbWFraW5nIHN1cmUgdGhhdCBvdXIgT1MgYm9vdHMgY29ycmVjdGx5IHRo
ZXJlLAo+IGFuZCBpZiB0aGUgaXNzdWUgZ2V0cyByZXNvbHZlZCwgaXQgd2lsbCBiZSBqdXN0IGdh
dGhlcmluZyBkdXN0LiBMZXQgbWUKPiBrbm93IGlmIHlvdSdyZSBpbnRlcmVzdGVkIC0gaWYgeW91
IGdpdmUgbWUgYW4gRVUgYWRkcmVzcyB0byBzaGlwIHRvLCBJCj4gY2FuIGFycmFuZ2UgdGhhdC4g
T3V0c2lkZSB0aGUgRVUgSSdtIGFmcmFpZCB0aGUgc2hpcHBpbmcgY29zdHMgYW5kCj4gZHV0aWVz
IHdvdWxkIGJlIGhpZ2hlciB0aGFuIHRoZSBjb3N0IG9mIHRoZSBoYXJkd2FyZSBpdHNlbGYgOikK
Pgo+IFRoYW5rcywKPiBKYW4KPgo+IFsxXQo+IGh0dHBzOi8vZ2l0LmxhdW5jaHBhZC5uZXQvfnVi
dW50dS1jb3JlLWRldi9ncnViLytnaXQvdWJ1bnR1L3RyZWUvZGViaWFuL3BhdGNoZXMvc2VjdXJl
LWJvb3QKPgo+IF9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
Cj4gR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKPiBHcnViLWRldmVsQGdudS5vcmcKPiBodHRwczov
L2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCgpfX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlz
dApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGlu
Zm8vZ3J1Yi1kZXZlbAo=
