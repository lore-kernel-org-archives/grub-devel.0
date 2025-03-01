Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id DBA68C021B8
	for <grub-devel@archiver.kernel.org>; Sat,  1 Mar 2025 21:55:03 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1toUnB-0001NG-BQ; Sat, 01 Mar 2025 16:54:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1toUn6-0001Mo-ID
 for grub-devel@gnu.org; Sat, 01 Mar 2025 16:54:38 -0500
Received: from mail-qv1-xf2d.google.com ([2607:f8b0:4864:20::f2d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1toUn4-0001mw-30
 for grub-devel@gnu.org; Sat, 01 Mar 2025 16:54:36 -0500
Received: by mail-qv1-xf2d.google.com with SMTP id
 6a1803df08f44-6e89c11fd8fso37276386d6.0
 for <grub-devel@gnu.org>; Sat, 01 Mar 2025 13:54:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1740866072;
 x=1741470872; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to;
 bh=g0OqH5yIYw0XZRKqLITDJx7TSbqQCdNnzA6CE5uKPt4=;
 b=bxxozq5+aqam3UeivMCylZpP4YklHtDkIsdm4qpjFQ8jAK7RmWw/7uq4DD4xZONOyG
 RcKNpvGmPkUc7EKWFacHJcYKxNSqCbgzmXWwSSdgKmR/zkqpepunUtLfvzoteDH6m5pz
 4ysU1Jo28Wnnl64fSjNiFk+FCU2wjGhIECF/6T5oE70pQQ3L+efVh4Sdy5NoQ/spGK0u
 MV/pJWnEyUdu6LvHV9EkduofpXTL4JKWsCvA6Tpk9VHi6ON53ITvGnFbTAUfc++fO9Qi
 HQYhBU1GC+1VWqcOs4gytDJ87S/XFUAlUtPj06u3tYAeiR+VzweTYMkxUFUPN/QFT6YL
 VOmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1740866072; x=1741470872;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=g0OqH5yIYw0XZRKqLITDJx7TSbqQCdNnzA6CE5uKPt4=;
 b=OAebNfzH8Rp4M6378k8P/VF1Eunh0mPXFnDAXKO23zbI999+4eb7XawSnnTOHCxoe6
 RqvTffhstOR/rQON94jBfMqhUJ62ntk+1F/Zvgkqcc1+T4icrPu//qdKn+RFRJyWkO1a
 eHiQ98YBqTgJ8kNjtPXjPsqohuWce6mZfrVaaCgun+fpZglTJtBchd/i42/nP6ZEKgF+
 A44+Q+kd7GO3qB9rZc97QnSNgFJI3krn/OLNRskiZdWYbRzz2lmTJkSBtpaZwox65s+W
 Eq/N9qZ1WshJiZ2gqYitTcx8NcH0+ZyyHCEsKlFKMqxmwYJHGg0+p342kT7eS9aVcYYL
 vVXw==
X-Gm-Message-State: AOJu0YxnjI7zUbOMYkuLndzWavPcx1NCQyNUCxtfrbbihu8ek4wuSpWI
 pBMWSC+gEZVvym+vtDydTKQLxsG4sskU/iyOT2u4uq606GEEyLU5IO1n2KYtGg==
X-Gm-Gg: ASbGncuvkGHWEYSB0R4d1q05YclGyObzqZMmdsb0zJrwupPIqwPxDtf938hNGCXr+uQ
 atIiYyxyfcdaX8wBZrWyyTskgUEpmADRrbhPwL39n1mNCc7DTB0hR89syUOi4uUMoiTCJ3LAVl5
 slQl4cqFd0BxXp5F2+szc+voFWfPRg2szpcD+PabBGtkjbJcbCAMYfhJGdRxYYAXPAJGRBYnlAw
 1okB/L3mO9T5y9fXfRjhKJaursj976+Ps8BiGKln7P+uF2WONavtkx7FfqTKW7eCq5khK9rRclj
 0RHHaqFUaZiFUmVEUrTUMcPhjeHdKWLevWzVWR/38L4x1ICLbEbh34cUSoDzVWqW
X-Google-Smtp-Source: AGHT+IEkUFhu3kg0LF93sbSWp1wNvDS5BrG2+TfrG4Z72iwQtOqfWlxaPjm3rWClehjINsM9ng0HTQ==
X-Received: by 2002:a05:6214:21e7:b0:6e8:9224:483e with SMTP id
 6a1803df08f44-6e8a0c7fd20mr131849516d6.5.1740866072514; 
 Sat, 01 Mar 2025 13:54:32 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-6e8976ec3absm36480076d6.122.2025.03.01.13.54.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 01 Mar 2025 13:54:31 -0800 (PST)
Date: Sat, 1 Mar 2025 15:54:25 -0600
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org, Vladimir Serbinenko <phcoder@gmail.com>
Subject: Re: [PATCH v4 5/6] commands/ls: Print full paths for file args
Message-ID: <20250301155425.0d5c8ce0@crass-HP-ZBook-15-G2>
In-Reply-To: <20250227162729.npxhlilwvxidko3z@tomti.i.net-space.pl>
References: <cover.1736132547.git.development@efficientek.com>
 <39adcb21e32007a4fe61f469c5ca1cef4d025b13.1736132547.git.development@efficientek.com>
 <20250224171459.qublm3dahydsdehp@tomti.i.net-space.pl>
 <20250227002832.6855626e@crass-HP-ZBook-15-G2>
 <20250227162729.npxhlilwvxidko3z@tomti.i.net-space.pl>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.41; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::f2d;
 envelope-from=development@efficientek.com; helo=mail-qv1-xf2d.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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

T24gVGh1LCAyNyBGZWIgMjAyNSAxNzoyNzoyOSArMDEwMApEYW5pZWwgS2lwZXIgPGRraXBlckBu
ZXQtc3BhY2UucGw+IHdyb3RlOgoKPiBPbiBUaHUsIEZlYiAyNywgMjAyNSBhdCAxMjoyODozMUFN
IC0wNjAwLCBHbGVubiBXYXNoYnVybiB3cm90ZToKPiA+IE9uIE1vbiwgMjQgRmViIDIwMjUgMTg6
MTQ6NTkgKzAxMDAgRGFuaWVsIEtpcGVyIDxka2lwZXJAbmV0LXNwYWNlLnBsPiB3cm90ZToKPiA+
ID4gT24gTW9uLCBKYW4gMDYsIDIwMjUgYXQgMDE6MDI6NDNBTSAtMDYwMCwgR2xlbm4gV2FzaGJ1
cm4gd3JvdGU6Cj4gPiA+ID4gRm9yIGFyZ3VtZW50cyB0aGF0IGFyZSBwYXRocyB0byBmaWxlcywg
cHJpbnQgdGhlIGZ1bGwgcGF0aCBvZiB0aGUgZmlsZS4KPiA+ID4gPgo+ID4gPiA+IFNpZ25lZC1v
ZmYtYnk6IEdsZW5uIFdhc2hidXJuIDxkZXZlbG9wbWVudEBlZmZpY2llbnRlay5jb20+Cj4gPiA+
ID4gLS0tCj4gPiA+ID4gIGdydWItY29yZS9jb21tYW5kcy9scy5jIHwgOCArKysrKy0tLQo+ID4g
PiA+ICAxIGZpbGUgY2hhbmdlZCwgNSBpbnNlcnRpb25zKCspLCAzIGRlbGV0aW9ucygtKQo+ID4g
PiA+Cj4gPiA+ID4gZGlmZiAtLWdpdCBhL2dydWItY29yZS9jb21tYW5kcy9scy5jIGIvZ3J1Yi1j
b3JlL2NvbW1hbmRzL2xzLmMKPiA+ID4gPiBpbmRleCBlMzNjMTYxNThkNjMuLjM4NGQzZTNjZWRl
OCAxMDA2NDQKPiA+ID4gPiAtLS0gYS9ncnViLWNvcmUvY29tbWFuZHMvbHMuYwo+ID4gPiA+ICsr
KyBiL2dydWItY29yZS9jb21tYW5kcy9scy5jCj4gPiA+ID4gQEAgLTk4LDYgKzk4LDcgQEAgc3Rh
dGljIGludAo+ID4gPiA+ICBwcmludF9maWxlIChjb25zdCBjaGFyICpmaWxlbmFtZSwgY29uc3Qg
c3RydWN0IGdydWJfZGlyaG9va19pbmZvICppbmZvLAo+ID4gPiA+ICAJCSAgdm9pZCAqZGF0YSkK
PiA+ID4gPiAgewo+ID4gPiA+ICsgIGNoYXIgKnBhdGhuYW1lID0gTlVMTDsKPiA+ID4gPiAgICBz
dHJ1Y3QgZ3J1Yl9sc19saXN0X2ZpbGVzX2N0eCAqY3R4ID0gZGF0YTsKPiA+ID4gPgo+ID4gPiA+
ICAgIGlmICgoISBjdHgtPmFsbCkgJiYgKGZpbGVuYW1lWzBdID09ICcuJykpCj4gPiA+ID4gQEAg
LTExNyw3ICsxMTgsNiBAQCBwcmludF9maWxlIChjb25zdCBjaGFyICpmaWxlbmFtZSwgY29uc3Qg
c3RydWN0IGdydWJfZGlyaG9va19pbmZvICppbmZvLAo+ID4gPiA+ICAgIGlmICghIGluZm8tPmRp
cikKPiA+ID4gPiAgICAgIHsKPiA+ID4gPiAgICAgICAgZ3J1Yl9maWxlX3QgZmlsZTsKPiA+ID4g
PiAtICAgICAgY2hhciAqcGF0aG5hbWU7Cj4gPiA+ID4KPiA+ID4gPiAgICAgICAgaWYgKGN0eC0+
ZGlybmFtZVtncnViX3N0cmxlbiAoY3R4LT5kaXJuYW1lKSAtIDFdID09ICcvJykKPiA+ID4gPiAg
CXBhdGhuYW1lID0gZ3J1Yl94YXNwcmludGYgKCIlcyVzIiwgY3R4LT5kaXJuYW1lLCBmaWxlbmFt
ZSk7Cj4gPiA+ID4gQEAgLTE0Myw3ICsxNDMsNiBAQCBwcmludF9maWxlIChjb25zdCBjaGFyICpm
aWxlbmFtZSwgY29uc3Qgc3RydWN0IGdydWJfZGlyaG9va19pbmZvICppbmZvLAo+ID4gPiA+ICAg
ICAgICBlbHNlCj4gPiA+ID4gIAlncnViX3hwdXRzICgiPz8/Pz8/Pz8/Pz8/Iik7Cj4gPiA+ID4K
PiA+ID4gPiAtICAgICAgZ3J1Yl9mcmVlIChwYXRobmFtZSk7Cj4gPiA+ID4gICAgICAgIGdydWJf
ZXJybm8gPSBHUlVCX0VSUl9OT05FOwo+ID4gPiA+ICAgICAgfQo+ID4gPiA+ICAgIGVsc2UKPiA+
ID4gPiBAQCAtMTY1LDcgKzE2NCwxMCBAQCBwcmludF9maWxlIChjb25zdCBjaGFyICpmaWxlbmFt
ZSwgY29uc3Qgc3RydWN0IGdydWJfZGlyaG9va19pbmZvICppbmZvLAo+ID4gPiA+ICAJCSAgICAg
ZGF0ZXRpbWUuZGF5LCBkYXRldGltZS5ob3VyLAo+ID4gPiA+ICAJCSAgICAgZGF0ZXRpbWUubWlu
dXRlLCBkYXRldGltZS5zZWNvbmQpOwo+ID4gPiA+ICAgICAgfQo+ID4gPiA+IC0gIGdydWJfcHJp
bnRmICgiJXMlc1xuIiwgZmlsZW5hbWUsIGluZm8tPmRpciA/ICIvIiA6ICIiKTsKPiA+ID4gPiAr
ICBncnViX3ByaW50ZiAoIiVzJXNcbiIsIChjdHgtPmZpbGVuYW1lKSA/IHBhdGhuYW1lIDogZmls
ZW5hbWUsCj4gPiA+Cj4gPiA+ICIocGF0aG5hbWUgIT0gTlVMTCkgPyBwYXRobmFtZSA6IGZpbGVu
YW1lIiB3b3VsZCBub3QgYmUgbW9yZSBuYXR1cmFsL2NvcnJlY3Q/Cj4gPgo+ID4gSSB0aGluayB0
aGlzIGlzIGVxdWl2YWxlbnQuIFllcywgdGhpcyBkb2VzIHNlZW0gbW9yZSBpbnR1aXRpdmUuIERv
IHlvdQo+ID4gd2FudCBtZSB0byB1cGRhdGUgYW5kIHNlbmQgYSB2NT8KCkFjdHVhbGx5LCBJJ20g
d3JvbmcgaGVyZS4gSSBzaG91bGQndmUgcnVuIHRoZSBmaWxlc3lzdGVtIHRlc3RzIGluc3RlYWQK
b2YganVzdCB0cnlpbmcgdG8gcmVhc29uIHRocm91Z2ggdGhlIGNvZGUuIFRoaXMgaXMgbm90IGVx
dWl2YWxlbnQgYW5kCnRoZSB3YXkgSSBoYWQgaXQgb3JpZ2luYWxseSB3YXMgY29ycmVjdC4gVGhl
IHJlYXNvbiBpcyB0aGF0IHdlIGRvIG5vdAp3YW50IHRvIHByaW50IGEgZnVsbCBwYXRoIGZvciBm
aWxlcyB0aGF0IGFyZSBsaXN0ZWQgZnJvbSBkaXJlY3RvcnkKcmVjdXJzaW9uLiAocGF0aG5hbWUg
IT0gTlVMTCkgaXMgdHJ1ZSB3aGVuIHdlIGFyZSBwcmludGluZyBhIGxpc3Rpbmcgb2YKYSBmaWxl
LCBidXQgdGhhdCBsaXN0aW5nIGNvdWxkIGJlIGJlY2F1c2UgYSBmdWxsIHBhdGggdG8gdGhlIGZp
bGUgd2FzCmdpdmVuIGFzIGFuIGFyZ3VtZW50IHRvIGxzIG9yIGJlY2F1c2UgbHMgd2FzIGxpc3Rp
bmcgdGhlIGNvbnRlbnRzIG9mCnRoZSBmaWxlcyBwYXJlbnQgZGlyZWN0b3J5LiBJbiB0aGUgZm9y
bWVyLCBjdHgtPmZpbGVuYW1lIGlzIHNldCBhbmQgd2UKd2FudCB0byBwcmludCB0aGUgZnVsbCBw
YXRoLiBJbiB0aGUgbGF0dGVyLCBjdHgtPmZpbGVuYW1lIGlzIG5vdCBzZXQKYW5kIHdlIGRvIG5v
dCB3YW50IHRvIHByaW50IHRoZSBmdWxsIHBhdGggYmVjYXVzZSB0aGUgZnVsbCBwYXRoIHRvIHRo
ZQpwYXJlbnQgZGlyZWN0b3J5IHdpbGwgaGF2ZSBiZWVuIHByaW50ZWQgZWFybGllci4KClNvIGln
bm9yZSB0aGUgdjUsIEknbGwgc2VuZCBhIHY2IHJldmVydGluZyB0aGlzIGNoYW5nZS4KCkdsZW5u
CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRl
dmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3Jn
L21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
