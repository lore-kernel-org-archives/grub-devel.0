Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 6AA3CE81E1F
	for <grub-devel@archiver.kernel.org>; Fri,  6 Oct 2023 18:22:25 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qopSq-0008Fo-CJ; Fri, 06 Oct 2023 14:22:16 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qopSm-0008Fd-LI
 for grub-devel@gnu.org; Fri, 06 Oct 2023 14:22:13 -0400
Received: from mail-qv1-xf32.google.com ([2607:f8b0:4864:20::f32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qopSk-0002bh-J4
 for grub-devel@gnu.org; Fri, 06 Oct 2023 14:22:12 -0400
Received: by mail-qv1-xf32.google.com with SMTP id
 6a1803df08f44-65b07651b97so13392936d6.1
 for <grub-devel@gnu.org>; Fri, 06 Oct 2023 11:22:09 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1696616528;
 x=1697221328; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to;
 bh=6iH/YFq9WHZOGdwSPzH7FQ96CUZ2mTxVvRDa5hKZ8Zk=;
 b=l7qGkOtzQK2fGZtZBfPS8jtCuby6RMSzDNFpEPYLb6QFJhLkczCOpCEdT6sUW/lAiJ
 G2lipX3QQzNX/2l+WHyKkdiwA+ClAGBo+CrOkzJ5ZbP3WCaYaSsbUBfrcJQsy3kFWPZ1
 KXNRaBE9nr4Sbf9Gs9NvaW1hesmTizVIK3ZMFoBG9ZKuya7gUTxI/Q411F8+ef2k3N5t
 3M/PqvUq4DCxunFYo1hHOVmBf2UNFRtQLeYB6fryCzmOze2aRzx5Wgz+iGHn7LZOWgbI
 +a3z3Kf3oK2p3JSfJZ9WhKIsBbybFZLJeGOOfxMbb1uH0ZZfHZ0IjQpNeqIJZEKmrtLt
 twEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1696616528; x=1697221328;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=6iH/YFq9WHZOGdwSPzH7FQ96CUZ2mTxVvRDa5hKZ8Zk=;
 b=Dk+wNiULHzj4JimeU6jgbKJKbqMWK++Adjqlz/tLota4mGETxhiznadlNW+tj0je5I
 iWDnQZxXUW8A7Mwcl85+xp9Q0zaizbu4ytvD5Q60FJCvLIDGTslV2fXBPGV+Xwaf2Iz1
 zoxQ56Fn80EH3wcDP9sPcTFzzQYelJMT74Km431UnSSKp0CA0qZNjO3oDJp2VjS2beSP
 OHjY7cUkD47O+ae3sD73No+lickZyVy/J2W+1dVO8vfzWZ2vXDr9IT8DNyAgybbS4uCL
 3q5jHZFdelCmNiNUXl326yZ+KETDsBmDsXBCVi9F/RHpoHdAc2VdC6RHDuOKwwsnWN/H
 vmUQ==
X-Gm-Message-State: AOJu0Yys6+WTTJX+NXB/bg298Ab26LZbexAi49xg0csto8GyT8t68m1Q
 92EuDMaLpXfdjbBJaYwxYePE+zIKOBf9m0Ii4bw=
X-Google-Smtp-Source: AGHT+IG7AAUJpY5wlj15trhrUNvsiYgQAm0ugY09uLKZh7uUSvUgtJ4qyIXDGbHgptULZtmv2oupYw==
X-Received: by 2002:a0c:ec47:0:b0:65b:17e9:1c9d with SMTP id
 n7-20020a0cec47000000b0065b17e91c9dmr9143754qvq.52.1696616528412; 
 Fri, 06 Oct 2023 11:22:08 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.249])
 by smtp.gmail.com with ESMTPSA id
 u1-20020a0ca701000000b0065b231b2cb4sm1560342qva.105.2023.10.06.11.22.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 06 Oct 2023 11:22:08 -0700 (PDT)
Date: Fri, 6 Oct 2023 13:21:54 -0500
From: Glenn Washburn <development@efficientek.com>
To: ValdikSS via Grub-devel <grub-devel@gnu.org>
Cc: ValdikSS <iam@valdikss.org.ru>
Subject: Re: [PATCH v2 2/2] disk: increase sector size up to 127 for LBA reads
Message-ID: <20231006132154.125886c3@crass-HP-ZBook-15-G2>
In-Reply-To: <20231006171142.14846-3-iam@valdikss.org.ru>
References: <20231006171142.14846-1-iam@valdikss.org.ru>
 <20231006171142.14846-3-iam@valdikss.org.ru>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.37; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::f32;
 envelope-from=development@efficientek.com; helo=mail-qv1-xf32.google.com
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

T24gRnJpLCAgNiBPY3QgMjAyMyAyMDoxMDoxMyArMDMwMApWYWxkaWtTUyB2aWEgR3J1Yi1kZXZl
bCA8Z3J1Yi1kZXZlbEBnbnUub3JnPiB3cm90ZToKCj4gSW5jcmVhc2UgdGhlIHZhbHVlIGZyb20g
NjMgdG8gc3BlZWQgdXAgcmVhZGluZyBwcm9jZXNzLgo+IAo+IFRoaXMgY29tbWl0IGluY3JlYXNl
cyB0d28gbGltaXRzOiB0aGUgbG93LWxldmVsIGludCAxM2ggcmVhZGluZyBjb2RlCj4gYW5kIGEg
aGlnaC1sZXZlbCByZWFkaW5nIGNvZGUgd2l0aCBkaXNrIGNhY2hlLgo+IFRoZSBkaXNrIGNhY2hl
IGltcG9zZXMgYW4gb3ZlcmFsbCBsaW1pdGF0aW9uIG9mIGEgaGlnaGVyLWxheWVyIHJlYWRpbmcK
PiBjb2RlLiBUaGUgb3JpZ2luYWwgY29tbWVudCByZWdhcmRpbmcgMTZLIGlzIGluY29ycmVjdCwg
aXQgd2FzCj4gNTEyPDw2ID0gMzI3NjgsIGFuZCBub3cgaXQgaXMgNTEyPDw3ID0gNjU1MzYuCj4g
Cj4gQWNjb3JkaW5nIHRvIFdpa2lwZWRpYSBhbmQgT1NEZXYsIHRoZSB1cHBlciBzYWZlIHZhbHVl
IGZvciBMQkEKPiByZWFkIHVzaW5nIElCTS9NUyBJTlQxMyBFeHRlbnNpb25zIGlzIDEyNyBzZWN0
b3JzIGR1ZSB0byB0aGUKPiBsaW1pdGF0aW9ucyBvZiBzb21lIEJJT1Nlcy4KPiBHUlVCIGFscmVh
ZHkgZW5mb3JjZWQgdGhlIGxpbWl0LCBidXQgaXQgd2FzIG5vLW9wIGR1ZSB0byBvdGhlcgo+IGNv
bnN0cmFpbnRzLiBUaGlzIHZhbHVlIGlzIGFsc28gdXNlZCBpbiBzeXNsaW51eC4KPiAKPiBBcyB3
ZSdyZSBub3cgcmVhZGluZyB1cCB0byAxMjcgc2VjdG9ycyBvZiA1MTIgYnl0ZXMsIHdlIG5lZWQg
dG8gYmUgYWJsZQo+IHRvIHN0b3JlIGluIHRoZSBjYWNoZSB1cCB0byA2NTAyNCBieXRlcy4gV2l0
aG91dCB0aGlzIGNoYW5nZSwgR1JVQgo+IHdvdWxkbid0IHRyeSB0byByZWFkIG1vcmUgdGhhbiA2
NCBzZWN0b3JzIGF0IG9uY2UKPiAoZXZlbiBpZiB0aGUgbG93ZXIgcmVhZGluZyBsYXllciBhbGxv
d3MgaXQpLgoKTXVjaCBiZXR0ZXIgZXhwbGFuYXRpb24sIHRoYW5rcy4KCj4gCj4gU2VlOiBodHRw
czovL2VuLndpa2lwZWRpYS5vcmcvd2lraS9JTlRfMTNII0lOVF8xM2hfQUg9NDJoOl9FeHRlbmRl
ZF9SZWFkX1NlY3RvcnNfRnJvbV9Ecml2ZQo+IFNlZTogaHR0cHM6Ly93aWtpLm9zZGV2Lm9yZy9E
aXNrX2FjY2Vzc191c2luZ190aGVfQklPU18oSU5UXzEzaCkjTEJBX2luX0V4dGVuZGVkX01vZGUK
PiBTZWU6IGh0dHBzOi8vZ2l0aHViLmNvbS9yaGJvb3QvZ3J1YjIvYmxvYi8xMGY4ZmZjMTMzNTUz
MjA5ZWMxZGRhYWRjNmY0YThhMjVkM2RlYTRlL2dydWItY29yZS9kaXNrL2kzODYvcGMvYmlvc2Rp
c2suYyNMNDM0CgpDb21taXQgbWVzc2FnZXMgc2hvdWxkIG5vdCB1c2UgbGlua3MgdG8gZG93bnN0
cmVhbSBwcm9qZWN0cy4gVGhlIGNvbW1pdApoYXNoIHJlZmVycmVkIHRvIGluIHRoYXQgbGluayBk
b2VzIG5vdCBleGlzdCBpbiBHUlVCIG1hc3Rlci4gSGVyZSdzIGEKbW9yZSBhcHByb3ByaWF0ZSBs
aW5rOgoKaHR0cHM6Ly9naXQuc2F2YW5uYWguZ251Lm9yZy9jZ2l0L2dydWIuZ2l0L3RyZWUvZ3J1
Yi1jb3JlL2Rpc2svaTM4Ni9wYy9iaW9zZGlzay5jP2g9Z3J1Yi0yLjEyLXJjMSNuNDMwCgo+IFNl
ZTogaHR0cHM6Ly9naXRodWIuY29tL2dlbmVDL3N5c2xpbnV4L2Jsb2IvNWU0MjY1MzIyMTBiYjgz
MGQyZDc0MjZlYjhkOGMxNTRkOWRmY2JhNi9jb3JlL2ZzL2Rpc2tpb19iaW9zLmMjTDM0OQoKSSB3
b3VsZCBhbHNvIGNoYW5nZSB0aGlzIHRvIGxpbmsgdG8gdGhlIG9mZmljaWFsIHN5c2xpbnV4IHJl
cG9zaXRvcnksCm5vdCBhbiB1bm9mZmljaWFsIG1pcnJvciB0aGF0IG1heSBiZSBnb25lIHRvbW9y
cm93LiBJJ2QgdXNlIHRoaXMgbGluawppbnN0ZWFkOgoKaHR0cHM6Ly9yZXBvLm9yLmN6L3N5c2xp
bnV4LmdpdC9ibG9iL3JlZnMvdGFncy9zeXNsaW51eC02LjAzOi9jb3JlL2ZzL2Rpc2tpb19iaW9z
LmMjbDM0OQoKQWxzbywgdGhlIGNvbW1pdCBtZXNzYWdlIGNvdWxkIGJlIGltcHJvdmVkIGJ5IHVz
aW5nIHRoZSByZWZlcmVuY2Ugc3ludGF4CihJIHRoaW5rIGl0cyBtYXJrZG93bikuIFRoaXMgd2ls
bCBzaG93IHdoZXJlIHRoZSBsaW5rIGlzIHJlbGV2YW50LiBTbwp0aGlzIGxpbmsgd291bGQgYmUg
W25dLCB3aGVyZSBuIGlzIGFuIGludGVnZXIgdXN1YWxseSBzdGFydGluZyBmcm9tIDEuClRoZW4g
YWJvdmUgSSB3b3VsZCB1c2UgInN5c2xpbnV4W25dIi4gVGhpcyB3YXkgaXRzIG1vcmUgY2xlYXIg
aW4KY29udGV4dCB3aHkgdGhpcyBsaW5rIGlzIGhlcmUuIEl0IHdvdWxkIGJlIG5pY2UgdG8gaGF2
ZSBhbGwgdGhlIGxpbmtzCnRoaXMgd2F5LiBMb29rIGF0IG90aGVyIGNvbW1pdCBtZXNzYWdlcyBm
b3IgZ3VpZGFuY2UuCgpHbGVubgoKPiAKPiBTaWduZWQtb2ZmLWJ5OiBWYWxkaWtTUyA8aWFtQHZh
bGRpa3NzLm9yZy5ydT4KPiAtLS0KPiAgaW5jbHVkZS9ncnViL2Rpc2suaCB8IDYgKysrLS0tCj4g
IDEgZmlsZSBjaGFuZ2VkLCAzIGluc2VydGlvbnMoKyksIDMgZGVsZXRpb25zKC0pCj4gCj4gZGlm
ZiAtLWdpdCBhL2luY2x1ZGUvZ3J1Yi9kaXNrLmggYi9pbmNsdWRlL2dydWIvZGlzay5oCj4gaW5k
ZXggYmUwMzJhNzJjLi42MDhkZWIwMzQgMTAwNjQ0Cj4gLS0tIGEvaW5jbHVkZS9ncnViL2Rpc2su
aAo+ICsrKyBiL2luY2x1ZGUvZ3J1Yi9kaXNrLmgKPiBAQCAtMTg0LDE0ICsxODQsMTQgQEAgdHlw
ZWRlZiBzdHJ1Y3QgZ3J1Yl9kaXNrX21lbWJlcmxpc3QgKmdydWJfZGlza19tZW1iZXJsaXN0X3Q7
Cj4gICNkZWZpbmUgR1JVQl9NRFJBSURfTUFYX0RJU0tTCTQwOTYKPiAgCj4gIC8qIFRoZSBzaXpl
IG9mIGEgZGlzayBjYWNoZSBpbiA1MTJCIHVuaXRzLiBNdXN0IGJlIGF0IGxlYXN0IGFzIGJpZyBh
cyB0aGUKPiAtICAgbGFyZ2VzdCBzdXBwb3J0ZWQgc2VjdG9yIHNpemUsIGN1cnJlbnRseSAxNksu
ICAqLwo+IC0jZGVmaW5lIEdSVUJfRElTS19DQUNIRV9CSVRTCTYKPiArICAgbGFyZ2VzdCBzdXBw
b3J0ZWQgc2VjdG9yIHNpemUsIGN1cnJlbnRseSA2NEsuICAqLwo+ICsjZGVmaW5lIEdSVUJfRElT
S19DQUNIRV9CSVRTCTcKPiAgI2RlZmluZSBHUlVCX0RJU0tfQ0FDSEVfU0laRQkoMSA8PCBHUlVC
X0RJU0tfQ0FDSEVfQklUUykKPiAgCj4gICNkZWZpbmUgR1JVQl9ESVNLX01BWF9NQVhfQUdHTE9N
RVJBVEUgKCgxIDw8ICgzMCAtIEdSVUJfRElTS19DQUNIRV9CSVRTIC0gR1JVQl9ESVNLX1NFQ1RP
Ul9CSVRTKSkgLSAxKQo+ICAKPiAgLyogTWF4aW11bSBudW1iZXIgb2Ygc2VjdG9ycyB0byByZWFk
IGluIExCQSBtb2RlIGF0IG9uY2UgKi8KPiAtI2RlZmluZSBHUlVCX0RJU0tfTUFYX0xCQV9TRUNU
T1JTIDYzCj4gKyNkZWZpbmUgR1JVQl9ESVNLX01BWF9MQkFfU0VDVE9SUyAxMjcKPiAgCj4gIC8q
IFJldHVybiB2YWx1ZSBvZiBncnViX2Rpc2tfbmF0aXZlX3NlY3RvcnMoKSBpbiBjYXNlIGRpc2sg
c2l6ZSBpcyB1bmtub3duLiAqLwo+ICAjZGVmaW5lIEdSVUJfRElTS19TSVpFX1VOS05PV04JIDB4
ZmZmZmZmZmZmZmZmZmZmZlVMTAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0
dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
