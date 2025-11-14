Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 87C30CDE001
	for <grub-devel@archiver.kernel.org>; Fri, 14 Nov 2025 05:28:19 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vJmLm-0001Ju-Eq; Fri, 14 Nov 2025 00:27:58 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1vJmLj-0001JI-TQ
 for grub-devel@gnu.org; Fri, 14 Nov 2025 00:27:56 -0500
Received: from mail-ej1-x636.google.com ([2a00:1450:4864:20::636])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1vJmLh-0006T7-Qr
 for grub-devel@gnu.org; Fri, 14 Nov 2025 00:27:55 -0500
Received: by mail-ej1-x636.google.com with SMTP id
 a640c23a62f3a-b7277324204so198004566b.0
 for <grub-devel@gnu.org>; Thu, 13 Nov 2025 21:27:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1763098071;
 x=1763702871; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to;
 bh=gQBhqCZyzdG/qHjr16JkI3o96plIMe0CsoI8vNv921U=;
 b=QHlzpPwOWtH6cPhPHzXoLjPe3p7fJh9E2zlS3QJq6p0QBMyv2DvZa6E3nVBIs/VQzy
 4FqBHVFJ4SZUSO7StIRzyMRxJEKxsnpFgiqqyYbDxvytmssVjhZ0vedIYGP9shlkTTxW
 c050injcEXi5LGdUmNzk7UTz65xyGrYuw32j5gTMkPLNMVMafWPFHp7+JYNUAE/809YG
 Lyl3HkuYyNlIVbvzZLduMNQmh39CoD13tQSytYKDZBWR/RPqaNZNj1eqqKoHAwnXLABZ
 IxkfJ/Ti7Xl2wpiTe8hegPz3ruzTL6ZmvTPNp4k1QuqgG4iHadnZcIXOHAZLAwmbBH5M
 tEfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1763098071; x=1763702871;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=gQBhqCZyzdG/qHjr16JkI3o96plIMe0CsoI8vNv921U=;
 b=T9kNLhLO92r2SZPgpJdESj16/7McQcAanp7mWuRFW6xzFKpJj935/oHspvJoR+m5nv
 KTyw1eoz9eyo81G9F124LivcpNl4Grwlk/nqJj2KgIaViQ9KRCAtNU1fS2VztRqXWoJ1
 c8ZW0edqnJjz/tMMhDFvLW0ebRJtIkeW94O5tb3KBWRUcrz0crYelsUaDs0bTO5ygtdz
 MiqNI49MA+b8nzivLZI87xj4K1uBvVFCJE4UmHhAFnJbiC1WX48ebyFAk/UVgm0uM41q
 tCC9SJzO31GH//wE/SNA5mWHnSu/ccb4E23eiC2DBPICxe6DorFDYb5ly0ZPlNiqzBzJ
 JtLg==
X-Gm-Message-State: AOJu0YzY3rnswAamXJk0KyC7hRT+rcHkAExt8iEL7Kr8Vx3r3M9/ue+i
 gYVLawwzKOKNo1qLonyVqZpJ/95Xk+Lq/fCbHNYbprqadKTEHbnVAvpHn6CrnfP0tQ==
X-Gm-Gg: ASbGncsLHaQPHS4HfzXKKpsK0LqtUnjEDRdtdomhq/OZNZwfFwoYPh+ADboSvf6d7mi
 Yr/YojI789nVDBF9sz0RFxDyjsBO8jhZTeDl6HtPNtVsosGyYm+r1XzjGYoweaYJWcg2tJXf9v6
 Qug2At4oA2KjUOgpha9onTCLccMrQJ4ugQRMRfhO6Oqt7K4JH9kpAg5bI/jlepaifwPif9t8ZDr
 zaabllwdPczdjHtnkESF6hXztZGDOvNGedGA7gJX3dndeh5YaZWWU3Mg7wxXl34b1C7SLb+1sHM
 +zPSGwMhCRr8jwwD+CruErhqp9j7tOXibBYUGzcpzw0cP4iBRFZzsQyapuWSEFLU9cfo2KE7ybW
 F3WBQqrq1p2uYSvOvNtUlRbx2Twf/EZceGdt69kDD5SvWAfnEa/XZo0/jO0f4we+bvXb7ZfVmXh
 3pvNNu/5MSBrUHQ3TveNneXGKylHdN0A==
X-Google-Smtp-Source: AGHT+IFp2M3xXBusQC2LD10OtxYXxdChViFzghabh5RNovhGvTNP4KmYp+PvNIZYSnVAvjPWdDEyGQ==
X-Received: by 2002:a17:907:1c9d:b0:b73:3d1d:2249 with SMTP id
 a640c23a62f3a-b736786e8b6mr141297566b.29.1763098071391; 
 Thu, 13 Nov 2025 21:27:51 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([199.58.83.10])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-b734fd80d27sm313810466b.40.2025.11.13.21.27.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 13 Nov 2025 21:27:51 -0800 (PST)
Date: Thu, 13 Nov 2025 23:27:37 -0600
From: Glenn Washburn <development@efficientek.com>
To: Andrew Hamilton <adhamilt@gmail.com>
Cc: grub-devel@gnu.org, daniel.kiper@oracle.com, lsandova@redhat.com
Subject: Re: [PATCH v6 3/3] tests: Support Changed mkfs.ext2 Behavior for -r
 Flag
Message-ID: <20251113232737.2512fcc2@crass-HP-ZBook-15-G2>
In-Reply-To: <20251114010808.105002-4-adhamilt@gmail.com>
References: <20251114010808.105002-1-adhamilt@gmail.com>
 <20251114010808.105002-4-adhamilt@gmail.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.41; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::636;
 envelope-from=development@efficientek.com; helo=mail-ej1-x636.google.com
X-Spam_score_int: 14
X-Spam_score: 1.4
X-Spam_bar: +
X-Spam_report: (1.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1, DKIM_VALID=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_SBL_CSS=3.335, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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

T24gVGh1LCAxMyBOb3YgMjAyNSAxOTowODowNiAtMDYwMApBbmRyZXcgSGFtaWx0b24gPGFkaGFt
aWx0QGdtYWlsLmNvbT4gd3JvdGU6Cgo+IENvcnJlY3QgbnVpc2FuY2UgZXh0MjM0X3Rlc3QgZmFp
bHVyZSBvbiBuZXdlciBMaW51eAo+IGRpc3Ryb3MuCj4gCj4gUmVjZW50bHksIHRoZSBta2ZzLmV4
dDIgdXRpbGl0eSByZW1vdmVkIHN1cHBvcnQgZm9yIHRoZQo+IC1yIGZsYWcgdG8gc3BlY2lmeSBv
bGQgKHZlcnNpb24gMCkgZm9ybWF0cyBvZiBleHQyLiBBCj4gbmV3IGZsYWcgd2FzIGFkZGVkIHRv
IGFsbG93IHRoZSBzYW1lIGJlaGF2aW9yLiBTdXBwb3J0Cj4gYm90aCB3YXlzIG9mIHNwZWNpZnlp
bmcgdmVyc2lvbiAwIGV4dDIgZmlsZSBzeXN0ZW1zCj4gd2hlbiB0ZXN0aW5nIGV4dDIgaW4gR1JV
Qi4KPiAKPiBTaWduZWQtb2ZmLWJ5OiBBbmRyZXcgSGFtaWx0b24gPGFkaGFtaWx0QGdtYWlsLmNv
bT4KPiBSZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJAb3JhY2xlLmNvbT4K
PiAtLS0KPiAgdGVzdHMvdXRpbC9ncnViLWZzLXRlc3Rlci5pbiB8IDYgKysrKystCj4gIDEgZmls
ZSBjaGFuZ2VkLCA1IGluc2VydGlvbnMoKyksIDEgZGVsZXRpb24oLSkKPiAKPiBkaWZmIC0tZ2l0
IGEvdGVzdHMvdXRpbC9ncnViLWZzLXRlc3Rlci5pbiBiL3Rlc3RzL3V0aWwvZ3J1Yi1mcy10ZXN0
ZXIuaW4KPiBpbmRleCA1NGFkZDNiNzMuLjg3ZmY4YmM2ZiAxMDA2NDQKPiAtLS0gYS90ZXN0cy91
dGlsL2dydWItZnMtdGVzdGVyLmluCj4gKysrIGIvdGVzdHMvdXRpbC9ncnViLWZzLXRlc3Rlci5p
bgo+IEBAIC04ODAsNyArODgwLDExIEBAIGZvciBMT0dTRUNTSVpFIGluICQocmFuZ2UgIiRNSU5M
T0dTRUNTSVpFIiAiJE1BWExPR1NFQ1NJWkUiIDEpOyBkbwo+ICAJCXhuaWxmczIpCj4gIAkJICAg
ICJta2ZzLm5pbGZzMiIgLUwgIiRGU0xBQkVMIiAtYiAkQkxLU0laRSAgLXEgIiR7TU9VTlRERVZJ
Q0V9IiA7Owo+ICAJCXhleHQyX29sZCkKPiAtCQkgICAgTUtFMkZTX0RFVklDRV9TRUNUU0laRT0k
U0VDU0laRSAibWtmcy5leHQyIiAtciAwIC1iICRCTEtTSVpFIC1MICIkRlNMQUJFTCIgLXEgIiR7
TU9VTlRERVZJQ0V9Igo+ICsgICAgICAgICAgICAgICAgICAgIGlmICJta2ZzLmV4dDIiIC1yIDAg
Mj4mMSB8IGdyZXAgLUYgInRoZSAtciBvcHRpb24gaGFzIGJlZW4gcmVtb3ZlZCI7IHRoZW4KCkFk
ZCAtcSB0byBncmVwIGNvbW1hbmQgc28gYXMgbm90IHRvIHdyaXRlIHRvIHN0ZG91dC4KCkdsZW5u
Cgo+ICsgICAgICAgICAgICAgICAgICAgICAgICBNS0UyRlNfREVWSUNFX1NFQ1RTSVpFPSRTRUNT
SVpFICJta2ZzLmV4dDIiIC1FIHJldmlzaW9uPTAgLWIgJEJMS1NJWkUgLUwgIiRGU0xBQkVMIiAt
cSAiJHtNT1VOVERFVklDRX0iCj4gKyAgICAgICAgICAgICAgICAgICAgZWxzZQo+ICsgICAgICAg
ICAgICAgICAgICAgICAgICBNS0UyRlNfREVWSUNFX1NFQ1RTSVpFPSRTRUNTSVpFICJta2ZzLmV4
dDIiIC1yIDAgLWIgJEJMS1NJWkUgLUwgIiRGU0xBQkVMIiAtcSAiJHtNT1VOVERFVklDRX0iCj4g
KyAgICAgICAgICAgICAgICAgICAgZmkKPiAgCQkgICAgTU9VTlRGUz1leHQyCj4gIAkJICAgIDs7
Cj4gIAkJeGV4dDRfbWV0YWJnKQoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0
dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
