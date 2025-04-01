Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 9CB93C36017
	for <grub-devel@archiver.kernel.org>; Tue,  1 Apr 2025 10:43:00 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tzZ4u-0002Zf-Nx; Tue, 01 Apr 2025 06:42:44 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1tzZ4r-0002Z7-I9
 for grub-devel@gnu.org; Tue, 01 Apr 2025 06:42:41 -0400
Received: from smtp-relay-internal-1.canonical.com ([185.125.188.123])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1tzZ4o-0005EX-Sq
 for grub-devel@gnu.org; Tue, 01 Apr 2025 06:42:40 -0400
Received: from mail-ej1-f70.google.com (mail-ej1-f70.google.com
 [209.85.218.70])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id 4A89B3F181
 for <grub-devel@gnu.org>; Tue,  1 Apr 2025 10:42:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1743504154;
 bh=F55YzQBzHEVFsq5tJ20SsfWZhbKjQ6QNeMHVfHk8GIE=;
 h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
 To:Content-Type;
 b=LJDQwjB1O2l0D0HF1lKsLSCO10DsJfqsqKEUQDwGJjghuYLSlggTZt1C213/xkFw2
 D85pNODLaJg3z7nFKUFDwDbFFpMOpilnFUYqmrJduiBAViEsrCJKRxL4aDPcy8nrgW
 R/uVO/kvquNdVWBJzJSzWUTFviLxq32/LBjOubv6vgWm/yA+IVFCISTT4nPwppkuqj
 NihiuZCpTm1LavQzRbEOpOGI7DDNWOHEhS+f3wj4KtQRsYFnZbyWSeScMrwaxzIdPs
 Ge4ESQiziv2Cem0l+/Y2MRux/uXq2M/rZL+s0QJsQpjbmoB3B3evpeYfyXjTf/SpSS
 vaF7xc0fHDilw==
Received: by mail-ej1-f70.google.com with SMTP id
 a640c23a62f3a-ac28a2c7c48so443374666b.3
 for <grub-devel@gnu.org>; Tue, 01 Apr 2025 03:42:34 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1743504154; x=1744108954;
 h=content-transfer-encoding:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=F55YzQBzHEVFsq5tJ20SsfWZhbKjQ6QNeMHVfHk8GIE=;
 b=C7XrTA9XDKkNdzFFZKQzI8V1JTWbykG0SdZv1IHHH7FkfiayjwSroP/IVbNSeoPKi0
 z4oHekCui00YrAZtFl4GKroSJyiQFu+iNEa+w2rCaJKmBlj1RRKcm3LiLHleE57U0+jf
 l9Bcdq/khvO2aIYBAn4EqBxljH2gruBNkJCjSE3byJ9EJjYmGP/RYN0JbfPK1y5Ew/Kw
 NbFb9YjoOD4EashdWU7HkTR8TGFCB3Hy6+yagoHRMWcCYIXbcBhlcznZXY+ZmRsMPOh1
 BivbvRnCjXwibS8U/336Y2xMR8IZHIqgYgiueD7f21Rva7+6n3Yr+VJGfY+YClTGG9YK
 hJFw==
X-Gm-Message-State: AOJu0YxfERvN5vVSr3pXy2SjiroZja8HDjjMsYFWWwJaIlTA0jAGystx
 yu6Rf5PDaU3HDHvafNC7KUS84GHNRQ6aM0BmOzFq5DrU2CjrFzokXlxwQI2UlPGmu1w8Bmp9Qmt
 75M9MJmlYkiFL/YM6y4nywaQ66a56oHuUbRt42+Nehg7AKHZLik5/STiuxGmrwTO0KuuVJpDrdU
 Cwx5PAXQZBIAW6aJByEXFR0uWvVE2qha6qSVSkv7FwVfRK95mJlQ==
X-Gm-Gg: ASbGncuXhmaU77DXXP3VPOgIDsnSZ1woYxbsQPm0JZcCtJlkwdm/uE2ignBS5HHO06O
 9QlpSWp4pcbFwtaobsqqrkLR6QW3AKh5HwXKfrVRW5femoHUwh37j8W6Q+6XC1tpYzpYXXgGsLb
 BVrWPQ
X-Received: by 2002:a17:906:7955:b0:ac3:b372:6d10 with SMTP id
 a640c23a62f3a-ac738975daamr1252067366b.4.1743504153766; 
 Tue, 01 Apr 2025 03:42:33 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IGeH9R70sMMkkGvXIdIgj7XFxDJQSLyZTgZ+AL0cfDgnmNB7gPK0XIDRIhoBndAoOH4au1rF7zNhHnJsNjhrZc=
X-Received: by 2002:a17:906:7955:b0:ac3:b372:6d10 with SMTP id
 a640c23a62f3a-ac738975daamr1252065266b.4.1743504153235; Tue, 01 Apr 2025
 03:42:33 -0700 (PDT)
MIME-Version: 1.0
References: <20250401102645.126390-1-mate.kukri@canonical.com>
In-Reply-To: <20250401102645.126390-1-mate.kukri@canonical.com>
From: Mate Kukri <mate.kukri@canonical.com>
Date: Tue, 1 Apr 2025 11:42:21 +0100
X-Gm-Features: AQ5f1JoPZYhN-bCdwAakF-sCNkIryk0sw42ELz11x3unJ-J5DfveXxy588006sk
Message-ID: <CAAfJHtqsFSavTs_f8G_AN6Fg0Jhmdwupq2RkTbWBWgx41mW_bQ@mail.gmail.com>
Subject: Re: [PATCH v3 0/5] shim loader protocol changes
To: grub-devel@gnu.org
Received-SPF: pass client-ip=185.125.188.123;
 envelope-from=mate.kukri@canonical.com;
 helo=smtp-relay-internal-1.canonical.com
X-Spam_score_int: -55
X-Spam_score: -5.6
X-Spam_bar: -----
X-Spam_report: (-5.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.198,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, SPF_HELO_NONE=0.001,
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

Tk9URSB0aGF0IGxlYXZpbmcgaW4gdGhlIHNoaW0gbG9jayBmYWxsYmFjayBoYXMgYSBkb3duc2lk
ZSwgd2hpY2ggaXMKdGhhdCB0aGUgZm9sbG93aW5nIGNvbnRyaXZlZCBzY2VuYXJpbyB3aWxsIGxl
dCBhbGwgY2hlY2tzIHBhc3MsIGFuZApjcmVhdGUgdW5hdm9pZGFibGUgY3Jhc2hlczoKMS4geW91
IGFyZSBydW5uaW5nIGEgc3lzdGVtIHdpdGggYSByZWFsIE5YIG1vZGUKMi4geW91IGhhdmUgc2ln
bmVkIGFuIE5YX0NPTVBBVCArIE5YX1JFUVVJUkUgKG5vIG9uZSBzaG91bGQgX2V2ZXJfCnNpZ24g
TlhfQ09NUEFUIHdpdGhvdXQgTlhfUkVRVUlSRSkgc2hpbSAxNS44ICh0aGlzIHdpbGwgc3dpdGNo
IE5YIG1vZGUKb24gaW4gdGhlIGZpcm13YXJlKQozLiB5b3UgaGF2ZSBzaWduZWQgYW4gTlhfQ09N
UEFUIEdSVUIgKHNoaW0gd2lsbCBsZXQgdGhlIEdSVUIgcGFzcyBhbmQKdGhlIEdSVUIgd2lsbCBy
dW4pCjQuIHlvdSBoYXZlIHNpZ25lZCBhIE5YX0NPTVBBVCBrZXJuZWwgKHNoaW1fbG9jay0+dmVy
aWZ5KCkgd2lsbCBhbGxvdwp0aGUga2VybmVsLCBidXQgR1JVQiB3aWxsIHVzZSB0aGUgbGVnYWN5
IGxvYWRlciBkdWUgdG8gdGhlIHByZXNlbmNlIG9mCm9ubHkgc2hpbSAxNS44KQoKVGhlIHJlYXNv
bnMgSSBhbSBjYWxsaW5nIHNhaWQgY3Jhc2hlcyB1bmF2b2lkYWJsZSBpcyBkdWUgdG86Ci0gZm9y
IDEuIG5vIGFwaSB0byBxdWVyeSB0aGUgZmlybXdhcmUgTlggbW9kZSBiZWluZyBvbiBvciBub3QK
LSBmb3IgMi4sIG5vIGFwaSB0byBxdWVyeSBzaGltIE5YX0NPTVBBVCBvciBOWF9SRVFVSVJFOgog
IE5YX0NPTVBBVCBpcyBvbmx5IGF2YWlsYWJsZSB2aWEgZ3Jvc3MgaGFja3MgdGhhdCBwYXJzZSB0
aGUgc2hpbSBQRQpoZWFkZXIgaW4gbWVtb3J5LAogIGFuZCB0aGUgTW9rUG9saWN5IHZhcmlhYmxl
IChhbmQgTlhfUkVRVUlSRSkgaXMgb25seSBleHBvc2VkIHZpYSBFRkkKdmFycyBvciBjb25maWcg
dGFibGVzIGlmCiAgdXNpbmcgbm9uLWRlZmF1bHQgdmFsdWUuCi0gc28gZ3J1YiBpbiAzLiBoYXMg
bm8gcmVsaWFibGUgd2F5IHRvIHRlbGwgaWYgaXQgY2FuIGV2ZXIgYWxsb3cgdGhlCmxlZ2FjeSBs
b2FkZXIgZmFsbGJhY2ssIGhlbmNlIHdoeSBJIGluaXRpYWxseSByZW1vdmVkIGl0LgoKT24gVHVl
LCBBcHIgMSwgMjAyNSBhdCAxMToyNuKAr0FNIE1hdGUgS3VrcmkgPG1hdGUua3VrcmlAY2Fub25p
Y2FsLmNvbT4gd3JvdGU6Cj4KPiBKdWxpYW4gQW5kcmVzIEtsb2RlICgxKToKPiAgIGVmaTogUHJv
dmlkZSB3cmFwcGVycyBmb3IgbG9hZF9pbWFnZSwgc3RhcnRfaW1hZ2UsIHVubG9hZF9pbWFnZQo+
Cj4gTWF0ZSBLdWtyaSAoNCk6Cj4gICBlZmkvc2I6IEFkZCBzdXBwb3J0IGZvciB0aGUgc2hpbSBs
b2FkZXIgcHJvdG9jb2wKPiAgIGVmaS9zYjogQWRkIEFQSSBmb3IgcmV0cmlldmluZyBzaGltIGxv
YWRlciBpbWFnZSBoYW5kbGVzCj4gICBsb2FkZXIvZWZpL2NoYWlubG9hZGVyOiBVc2Ugc2hpbSBs
b2FkZXIgaW1hZ2UgaGFuZGxlIHdoZXJlIGF2YWlsYWJsZQo+ICAgbG9hZGVyL2VmaS9saW51eDog
VXNlIHNoaW0gbG9hZGVyIGltYWdlIGhhbmRsZSB3aGVyZSBhdmFpbGFibGUKPgo+ICBncnViLWNv
cmUva2Vybi9lZmkvZWZpLmMgICAgICAgICAgIHwgNTcgKysrKysrKysrKysrKysrKysrKysrKysK
PiAgZ3J1Yi1jb3JlL2tlcm4vZWZpL3NiLmMgICAgICAgICAgICB8IDc0ICsrKysrKysrKysrKysr
KysrKystLS0tLS0tLS0tLQo+ICBncnViLWNvcmUvbG9hZGVyL2VmaS9jaGFpbmxvYWRlci5jIHwg
MzAgKysrKysrLS0tLS0tCj4gIGdydWItY29yZS9sb2FkZXIvZWZpL2xpbnV4LmMgICAgICAgfCAy
NiArKysrKystLS0tLQo+ICBpbmNsdWRlL2dydWIvZWZpL2FwaS5oICAgICAgICAgICAgIHwgIDUg
KysKPiAgaW5jbHVkZS9ncnViL2VmaS9lZmkuaCAgICAgICAgICAgICB8IDQyICsrKysrKysrKysr
KysrKysrCj4gIGluY2x1ZGUvZ3J1Yi9lZmkvc2IuaCAgICAgICAgICAgICAgfCAgNiArKy0KPiAg
NyBmaWxlcyBjaGFuZ2VkLCAxODcgaW5zZXJ0aW9ucygrKSwgNTMgZGVsZXRpb25zKC0pCj4KPiAt
LQo+IDIuMzkuNQo+CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9s
aXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
