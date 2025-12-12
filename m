Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 24AB0D4417D
	for <grub-devel@archiver.kernel.org>; Fri, 12 Dec 2025 11:11:50 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vU13O-0004Ix-NR; Fri, 12 Dec 2025 06:11:18 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ngompa13@gmail.com>)
 id 1vU13M-0004IV-Ja
 for grub-devel@gnu.org; Fri, 12 Dec 2025 06:11:16 -0500
Received: from mail-ot1-x32e.google.com ([2607:f8b0:4864:20::32e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <ngompa13@gmail.com>)
 id 1vU13K-0001DC-Sy
 for grub-devel@gnu.org; Fri, 12 Dec 2025 06:11:16 -0500
Received: by mail-ot1-x32e.google.com with SMTP id
 46e09a7af769-7c75178c05fso413358a34.0
 for <grub-devel@gnu.org>; Fri, 12 Dec 2025 03:11:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1765537872; x=1766142672; darn=gnu.org;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=S7CzCSY+xJ1J6ecIBd+aG0M22yVTkMeK2ckW1qVP3U4=;
 b=UDCM8FzFPOx7Y5wtubvuAbxhYWjGtCV2X1VFIrVJ9FJeUWyWUaKAhbnt2BFiaEiP36
 CrabPaq8lBk3GXXmqV3CwA0eJ4eG0ajgd1uwH+OQsqoiygUpqjLF49aNKH3jsxsJgEbQ
 +zAwCQ89kTwqIx34dz13oA7NGr5aHlALvwALH/xHPG4/8JzbqaURBdktUmpST+Ei4Dfr
 sbeFg84ZMohNtFYOICZtLmX1yTM8lZgR2hbPMEVHknZfOnvK4xNzJPaandKKuyGFb6tr
 a1oDjPoFwHqPcA7b2PNacBDJi6xBNg6lMkf1TQd0LquMSxWFaR2ShStVZHEMoexz1u4Y
 hNYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1765537872; x=1766142672;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to;
 bh=S7CzCSY+xJ1J6ecIBd+aG0M22yVTkMeK2ckW1qVP3U4=;
 b=QLOVwecgLKQZnjReown3qmkHfEwRfJdbr0pKgKBoalp314M/H0VUhSZcKgYt94kqEf
 kl+3qggJQXFyepi3xPk7iWi3k3FM6njyTnNAJPBA37yoVM378RIfyB7dO1mXbVWOCeDf
 y6lksrq80dL/kTS0t3hJicGwcHOR8FckDle7mwMldi80fqF0D0P+xeelXd3OL+cztvgK
 WuYCDiJkMp7MIv2KRHtrZL/lbO+5xLmTcJxTB0u3ALTCzAmpxc/3KSxw/nxrqmkE/NxU
 L6FDf+jQETm1ztyfDdp6XXNHdxq5XyR1x+5A09UZIw+xJ69eMhNP1nRxhbBQfjByvQ1Q
 Er4g==
X-Gm-Message-State: AOJu0YyCDk7g/gGHBhg0Dbe3Wc11v5R/pSQAJRZ2scwnDQMkBNLAHpxc
 kLObKsCM2Oy42K/4xRpxLXE9uF3AvkkrQKi06RrvlBJAXXEFPepIWu7ZIR7PyeA1y2KsG+rodNW
 iPBJYzGrZnOFiVsvd7O1tO+0G8b8D0UGlrNczV28=
X-Gm-Gg: AY/fxX5IgC2ZKVZw7hiviyJqkS4tAQMlSl9oRiK4JoaAHaynnE+PrshC2Qcz41s5MD7
 mHzqWE3vZIOFIdpUYmMIO6zPRgemqzq1Acl5m+Dj7koIO/AlNmfcrrLkRZn0IL5RWPPCPUH8nAn
 nhfYa9mhQdNPu8eoGAZfw+rKH+2PcnVy+qHkwbyfI515RvFJs3IZu2g3ux2zpw/RkxGcQCa4BEH
 M/00fLIXIQEiMz5LQd8QKLBjP9SRS1YuqbPH2b3Ziz0FYjtDyc68bLcib0BASPC22T/Vjy6QaJm
 BUK6ayOiy3LBjCIbMIwIKKP+7VA=
X-Google-Smtp-Source: AGHT+IGHicKaqHsiwDWwyIgKmxNb3DHrjvwudvhpRaF51+FQq4JRYlFFLfZA4q8S69k82eyN956DcX6q+O+Cw+cY7ac=
X-Received: by 2002:a05:6830:4491:b0:7c7:63b6:89d3 with SMTP id
 46e09a7af769-7cae8362d1fmr934546a34.19.1765537872604; Fri, 12 Dec 2025
 03:11:12 -0800 (PST)
MIME-Version: 1.0
References: <20251212090050.2893967-1-radoslav.kolev@suse.com>
In-Reply-To: <20251212090050.2893967-1-radoslav.kolev@suse.com>
From: Neal Gompa <ngompa13@gmail.com>
Date: Fri, 12 Dec 2025 06:10:35 -0500
X-Gm-Features: AQt7F2oFkOJmZ59WjFbVCZN7A8y4eVtKfawCaDUqElbR3ONE5FBkTcFjs84kEIQ
Message-ID: <CAEg-Je9bRsksXFtXg7_dD-uJaR0TnBT_udvmNZpJuLp3PSgRrg@mail.gmail.com>
Subject: Re: [PATCH 0/2] blsuki: Add support for the XBOOTLDR partition
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Radoslav Kolev <radoslav.kolev@suse.com>, alec.r.brown@oracle.com,
 pjones@redhat.com, 
 93sam@debian.org, mlewando@redhat.com, lsandova@redhat.com, bluca@debian.org, 
 mate.kukri@canonical.com, julian.klode@canonical.com
Received-SPF: pass client-ip=2607:f8b0:4864:20::32e;
 envelope-from=ngompa13@gmail.com; helo=mail-ot1-x32e.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gRnJpLCBEZWMgMTIsIDIwMjUgYXQgNDowMuKAr0FNIFJhZG9zbGF2IEtvbGV2IHZpYSBHcnVi
LWRldmVsCjxncnViLWRldmVsQGdudS5vcmc+IHdyb3RlOgo+Cj4gVGhlIGRlZmF1bHQgRVNQIHBh
cnRpdGlvbiBvbiBzb21lIHN5c3RlbXMgaXMgbGltaXRlZCBpbgo+IHNwYWNlIGFuZCBzdG9yaW5n
IGEgbnVtYmVyIG9mIGtlcm5lbCBhbmQgaW5pdHJkIGltYWdlcwo+IGNhbiBmaWxsIGl0IHVwIHF1
aWNrbHkuCj4KPiBJdCdzIG5vdCBhbHdheXMgcHJhY3RpY2FsIHRvIGluY3JlYXNlIHRoZSBzaXpl
IG9mIHRoZQo+IGV4aXN0aW5nIEVTUCwgc28gdGhlIEJvb3QgTG9hZGVyIFNwZWMgZGVmaW5lcyBh
IG5ldyBFeHRlbmRlZAo+IEJvb3QgTG9hZGVyIFBhcnRpdGlvbiAoWEJPT1RMRFIpIHdpdGggR1BU
IHR5cGUgR1VJRCBvZgo+IGJjMTNjMmZmLTU5ZTYtNDI2Mi1hMzUyLWIyNzVmZDZmNzE3MiB0byBi
ZSBzZWFyY2hlZCBmb3IgQkxTCj4gZW50aWVzIGFuZCBVS0lzIGluIGFkZGl0aW9uIHRvIHRoZSBF
U1AuCj4KPiBDdXJyZW50bHkgc2VhcmNoaW5nIGZvciB0aGlzIHBhcnRpdGlvbiBpcyBiYXNlZCBv
biB0aGUgJHJvb3QKPiB2YXJpYWJsZSwgYnV0IHRoZSBzcGVjIHJlcXVpcmVzIGZvciB0aGlzIHBh
cnRpdGlvbiB0byBiZSBvbiB0aGUgc2FtZQo+IGRldmljZSBhcyB0aGUgRVNQLiBJbiBtYW55IGNh
c2VzIHRoYXQgd291bGQgYmUgdGhlIGNhc2UgZm9yICRyb290LCBidXQKPiB0aGVyZSBtYXkgYmUg
ZXhjZXB0aW9ucy4gQWZ0ZXIgbG9va2luZyBpbnRvIGl0IGEgYml0IEknbSB0aGlua2luZyBpdCBt
YXkgYmUKPiBiZXR0ZXIgaW4gdGhpcyBjYXNlIHRvIHNlbGVjdCB0aGUgZGV2aWNlIHRvIHNlYXJj
aCBiYXNlZCBvbiAkY21kcGF0aCBpbnN0ZWFkCj4gUGxlYXNlIGxldCBtZSBrbm93IHlvdXIgb3Bw
aW5pb24gb24gdGhpcy4KPgo+IE1vcmUgZGF0YWlscyBjYW4gYmUgZm91bmQgYXQgIGh0dHBzOi8v
dWFwaS1ncm91cC5vcmcvc3BlY2lmaWNhdGlvbnMvc3BlY3MvYm9vdF9sb2FkZXJfc3BlY2lmaWNh
dGlvbi8KPgo+IFJhZG9zbGF2IEtvbGV2ICgyKToKPiAgIGJsc3VraTogc2NhbiBYQk9PVExEUiBw
YXJ0aXRpb24gZm9yIEJMUy9VS0lzIGlmIGl0IGV4aXN0cwo+ICAgYmxzdWtpOiBzZWFyY2ggZGVm
YXVsdCBsb2NhdGlvbiBvbiBYQk9PVExEUiBwYXJ0aXRpb24sIGV2ZW4gaWYgZW50cmllcwo+ICAg
ICBmb3VuZCBvbiBFU1AKPgo+ICBncnViLWNvcmUvY29tbWFuZHMvYmxzdWtpLmMgIHwgOTUgKysr
KysrKysrKysrKysrKysrKysrKysrKysrKysrKystLS0tCj4gIGluY2x1ZGUvZ3J1Yi9ncHRfcGFy
dGl0aW9uLmggfCAgNyArKysKPiAgMiBmaWxlcyBjaGFuZ2VkLCA5MyBpbnNlcnRpb25zKCspLCA5
IGRlbGV0aW9ucygtKQo+Cj4gLS0KPiAyLjUxLjEKPgoKV291bGQgaXQgYmUgd29ydGggaXQgdG8g
Y29uc2lkZXIgYWxzbyBzZWFyY2hpbmcgdGhlIFJPT1Qgdm9sdW1lIHRvbwooaW4gL2Jvb3QvbG9h
ZGVyL2VudHJpZXMpIHNpbWlsYXJseSB0byBYQk9PVExEUiwgZXNwZWNpYWxseSBpbiB0aGUKY2Fz
ZSB3aGVyZSAvYm9vdCBpcyBwYXJ0IG9mIHRoZSBtYWluIGRpc2sgdm9sdW1lPyBUaGlzIGNhc2Ug
ZXhpc3RzIGluCkZlZG9yYSBDbG91ZCAoRjQ0KyBhcyBhIEJ0cmZzIHN1YnZvbHVtZVsxXSksIFJI
RUwgKFJIRUwxMCsgYXMgYSBmb2xkZXIKaW4gdGhlIHJvb3QgWEZTIHZvbHVtZVsyXSksIGFuZCBT
VVNFIGRpc3RyaWJ1dGlvbnMgKHdoZXJlIC9ib290IGlzIGEKZm9sZGVyIGluIHRoZSByb290IHN1
YnZvbHVtZSBhbmQgY29udGVudHMgb2YgaXQgYXJlIHN1YnZvbHVtZXNbM10pLgoKSXQncyBub3cg
Y29tbW9uIGVub3VnaCB0aGF0IGJhc2ljIGF1dG9kaXNjb3Zlcnkgb2YgdGhvc2UgY2FzZXMgbWFr
ZXMKc2Vuc2UgdG8gYmUgYWJsZSB0byBjb25zaWRlci4KClsxXTogaHR0cHM6Ly9mZWRvcmFwcm9q
ZWN0Lm9yZy93aWtpL0NoYW5nZXMvQnRyZnNCb290Rm9yQ2xvdWQKWzJdOiBodHRwczovL2RvY3Mu
cmVkaGF0LmNvbS9lbi9kb2N1bWVudGF0aW9uL3JlZF9oYXRfZW50ZXJwcmlzZV9saW51eC8xMC9o
dG1sLzEwLjBfcmVsZWFzZV9ub3Rlcy9uZXctZmVhdHVyZXMtYW5kLWVuaGFuY2VtZW50cyNKaXJh
LVJIRUxET0NTLTE4OTAyClszXTogaHR0cHM6Ly9yb290Y28uZGUvMjAxOC0wMS0xOS1vcGVuc3Vz
ZS1idHJmcy1zdWJ2b2x1bWVzLwoKCi0tIArnnJ/lrp/jga/jgYTjgaTjgoLkuIDjgaTvvIEvIEFs
d2F5cywgdGhlcmUncyBvbmx5IG9uZSB0cnV0aCEKCl9fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxA
Z251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVs
Cg==
