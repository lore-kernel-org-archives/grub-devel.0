Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 68FC1CEBF87
	for <grub-devel@archiver.kernel.org>; Sun, 16 Nov 2025 01:47:07 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vKRqZ-0006W9-KN; Sat, 15 Nov 2025 20:46:31 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1vKRqW-0006Tz-W8
 for grub-devel@gnu.org; Sat, 15 Nov 2025 20:46:29 -0500
Received: from mail-ed1-x535.google.com ([2a00:1450:4864:20::535])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1vKRqU-0000hM-89
 for grub-devel@gnu.org; Sat, 15 Nov 2025 20:46:28 -0500
Received: by mail-ed1-x535.google.com with SMTP id
 4fb4d7f45d1cf-6418738efa0so5326997a12.1
 for <grub-devel@gnu.org>; Sat, 15 Nov 2025 17:46:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1763257582;
 x=1763862382; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to;
 bh=G06QnWoKIHBYocLos+DKPN3h1HyMh72ZwqX8gis1D1c=;
 b=x2VlAvJTotwQzzzwPtggN8Y5HEtZmYoY3Ngqvf+EBqqEgj+j4sdnAW/4BOULFLYw00
 NmvqLr9kb4FYo1xo0LKziClJtGMjfRQj8YV7edcVHB7Bw0n+Xj6KHwWHn3jjm+lwNyAg
 m8rSMIVqBn5aats6jKBCBus6mLHUjWX/4fNOJz2Dhwwi4GjUTcgVAU9SoXUfC2hmFY6F
 9GcT8iSbB1vGIzDeQqVVD98U3rkjDYkzIlmN9NbDftj9ptSvF9MuFHRdZzb6lNyQ6US6
 JAsRGkcvTP9SmUd0+K13sZSMnaGIR0S3gjowQfpMyGULx5idjNrgyFhdYOJG0m6Cng83
 pD4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1763257582; x=1763862382;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=G06QnWoKIHBYocLos+DKPN3h1HyMh72ZwqX8gis1D1c=;
 b=TTofMYthfoyW3q1cx7g+H6G4NzSj96nSkYtnmM9hw5i/zfQP096e+5BNz5qeVhPRTe
 s6km2+XA/OAi9ZCJGjGvJtCXLnv73jgw4KVhFjh19S1+Wz8ozvvul8AYB6RbR/fgWgfv
 RKwb/1ru6fScfgNlbAfU/2gMEse/d2oKx6AQCTOPkMc8S8eZ9Z9dCcIrjPTg4Enwo/T0
 uqc+OuFWz4b25fUUuXotaT0iBr6qKPFVDq44XnADXpOAm0TlaPnZ1FCcFMjT3qWcXPVO
 fJMx9Qo/ksSHGKc6vHES5fXf2VNspLXgNMUh7FyptcJkqqXeUiIAnMehTERcb8posmDc
 Oncw==
X-Gm-Message-State: AOJu0YwLJ4jY0ygRy7BbW28Zj8r4/2+Q42PpJ3QNpHf5t1kgET/jTSpK
 RxqDYiZiwrbhIY5u2QibsMwgxaX1nCMiU2KEJTp70RzboGwwI033XqVgdsgb7Lgb7A==
X-Gm-Gg: ASbGncuNwV8kfalbsLELmndLEuX6VpL63K6Ux5dsv1jfU6uBMBuyRflNjZcDpxwJqVl
 pePjoZIHkyBVbN++N8cOsk2MbXkYwn9q7qApBspXxNwTT54VQ9ZspgmL5rb6mHWFMTuR1dLMusK
 KyNVTdOtPI34HeYN3kEoB+le/hKFTRIck659J/Q/TJZsQo3kkA0qPSzEOy3ntdcMuyu8JOLTV7C
 +oYsYGygSI8JhlJMQISJwQ+dszO/74pB2NTWOIEfrfYOSjvDietrexcjd5cyMFpEJicLQ4gQly7
 G4+VyfbEuAjRaWLu6tUB7acTMLg6PJEB6mG2E6WN1YZL3AOysETez5ljkygI59fcCW7YC5DW9uN
 1QExPFiCBL5CqJkvEfumNDuVsraKgs6IN2j0sGsNku56d1Qq0TvBaMTA93lEMjW+a2TJvG4o/W2
 mCHq+X3UHBFcGfRJLU92eDlLYN4u1aMSTKOarwmDfyjC+jRJxMyeg=
X-Google-Smtp-Source: AGHT+IGK9IXtFRVmLVloZkhupHTpZnL46uqTROZqeLrpGlkdy13gacjEcM8+bglepNt2HZ4kfvQNsg==
X-Received: by 2002:a05:6402:5c8:b0:63c:3efe:d98a with SMTP id
 4fb4d7f45d1cf-64350e88869mr7335066a12.32.1763257582416; 
 Sat, 15 Nov 2025 17:46:22 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6433a3d82cfsm6757902a12.2.2025.11.15.17.46.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 15 Nov 2025 17:46:22 -0800 (PST)
Date: Sat, 15 Nov 2025 19:46:13 -0600
From: Glenn Washburn <development@efficientek.com>
To: Andrew Hamilton <adhamilt@gmail.com>
Cc: grub-devel@gnu.org, daniel.kiper@oracle.com, lsandova@redhat.com
Subject: Re: [PATCH v7 0/3] Fix Several Test Failures
Message-ID: <20251115194613.11f04857@crass-HP-ZBook-15-G2>
In-Reply-To: <20251114234012.32925-1-adhamilt@gmail.com>
References: <20251114234012.32925-1-adhamilt@gmail.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.41; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::535;
 envelope-from=development@efficientek.com; helo=mail-ed1-x535.google.com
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

T24gRnJpLCAxNCBOb3YgMjAyNSAxNzo0MDowNyAtMDYwMApBbmRyZXcgSGFtaWx0b24gPGFkaGFt
aWx0QGdtYWlsLmNvbT4gd3JvdGU6Cgo+IENvcnJlY3Qgc2V2ZXJhbCB0ZXN0IGZhaWx1cmVzIG9i
c2VydmVkIHdoaWxlIHJ1bm5pbmcgR1JVQiAnbWFrZSBjaGVjaycKPiBvbiBEZWJpYW4gMTMuIFRo
ZSB0ZXN0IGZhaWx1cmVzIGZpeGVkIGhlcmUgYXJlOgo+IAo+IDEuIFpGUyBaU1REIC0gVGVzdCB3
YXMgZmFpbGluZyB6ZnNfdGVzdCBkdWUgdG8gbGFjayBvZiBzdXBwb3J0IGluCj4gemZzLWZ1c2Ug
Zm9yIHpzdGQgY29tcHJlc3Npb24uIFRoaXMgc3BlY2lmaWMgdGVzdCBjYXNlIHdhcyBzcGxpdAo+
IGludG8gYSBuZXcgdGVzdCBmaWxlIGFsbG93aW5nIGZhaWxpbmcgZWFybHkgaWYgenN0ZCBpcwo+
IG5vdCBzdXBwb3J0ZWQgdG8gYXZvaWQgbWFza2luZyBvdGhlciBwb3NzaWJsZSAoZnV0dXJlKSB6
ZnMgdGVzdCBmYWlsdXJlcy4KPiAyLiBDb3JyZWN0IHRlc3QgZmFpbHVyZSBpbiBlcm9mc190ZXN0
IGluIG5ld2VyIExpbnV4IGRpc3Ryb3MgY2F1c2VkCj4gYnkgYSBjaGFuZ2UgaW4gbWtmcy5lcm9m
cyB0byBsaW1pdCB0aGUgbWF4aW11bSBmaWxlIHN5c3RlbSBsYWJlbAo+IGxlbmd0aCB0byAxNSBj
aGFyYWN0ZXJzLiBSZWR1Y2UgdGhlIGxhYmVsIHVzZWQgZm9yIHRlc3RpbmcgdG8gd29yawo+IHdp
dGhpbiB0aGlzIGxpbWl0Lgo+IDMuIENvcnJlY3QgdGVzdCBmYWlsdXJlIGluIGV4dDIzNF90ZXN0
IGluIG5ld2VyIExpbnV4IGRpc3Ryb3MgY2F1c2VkCj4gYnkgYSBjaGFuZ2UgaW4gZTJmc3Byb2dz
IHRoYXQgcmVtb3ZlZCB0aGUgYWJpbGl0eSB0byBzZXQgInZlcnNpb24gMCIKPiBleHQyIGZpbGUg
c3lzdGVtcyB1c2luZyB0aGUgIi1yIiBmbGFnLiBJbnN0ZWFkIGEgbmV3IGZsYWcgaXMgYWRkZWQK
PiB0byBzdXBwb3J0IHRoaXMuIFVwZGF0ZSB0aGUgdGVzdCB0byBzdXBwb3J0IHRoZSBvbGQgbWV0
aG9kIGluIG9sZGVyCj4gZGlzdHJvcyBhbmQgdGhlIG5ldyBtZXRob2QgaW4gbmV3ZXIgZGlzdHJv
cy4KCkZvciBhbGwgcGF0Y2hlcywKClJldmlld2VkLWJ5OiBHbGVubiBXYXNoYnVybiA8ZGV2ZWxv
cG1lbnRAZWZmaWNpZW50ZWsuY29tPgoKR2xlbm4KCj4gCj4gQ2hhbmdlcyBzaW5jZSB2NjoKPiAt
IEFkZCAnLXEnIG9wdGlvbiB0byBncmVwIGNvbW1hbmRzIHRvIGF2b2lkIG91dHB1dCB0byBzdGRv
dXQuCj4gLSBDb21iaW5lIG11bHRpcGxlIHBpcGVkIGdyZXBzIGludG8gb25lIGluIHpmc196c3Rk
X3Rlc3QKPiAKPiBDaGFuZ2VzIHNpbmNlIHY1Ogo+IC0gQ2hhbmdlIHJldHVybiBjb2RlIGZyb20g
NzcgdG8gOTkgaW4genN0ZCB0ZXN0Cj4gCj4gQ2hhbmdlcyBzaW5jZSB2NDoKPiAtIENoYW5nZSBy
ZXR1cm4gY29kZSBmcm9tIDk5IHRvIDc3IGluIHpzdGQgdGVzdAo+IAo+IENoYW5nZXMgc2luY2Ug
djM6Cj4gLSBSZWJhc2UgY2hhbmdlcyBhZ2FpbnN0IGN1cnJlbnQgbWFzdGVyIGJyYW5jaC4KPiAK
PiBDaGFuZ2VzIHNpbmNlIHYyOgo+IC0gQ2hhbmdlIHJldHVybiBjb2RlIGZyb20gNzcgdG8gOTkg
aW4genN0ZCB0ZXN0Cj4gCj4gQ2hhbmdlcyBzaW5jZSB2MToKPiAtIFJlbW92ZSB1bnJlbGF0ZWQg
Y2hhbmdlcyB0byAuZ2l0aWdub3JlCj4gCj4gQW5kcmV3IEhhbWlsdG9uICgzKToKPiAgIHRlc3Rz
OiBTcGxpdCBaRlMgWlNURCBUZXN0IEludG8gTmV3IEZpbGUKPiAgIHRlc3RzOiBBdm9pZCBUZXN0
IEZhaWx1cmUgaW4gZXJvZnMgZm9yIGxhYmVsIGxlbmd0aAo+ICAgdGVzdHM6IFN1cHBvcnQgQ2hh
bmdlZCBta2ZzLmV4dDIgQmVoYXZpb3IgZm9yIC1yIEZsYWcKPiAKPiAgLmdpdGlnbm9yZSAgICAg
ICAgICAgICAgICAgICB8ICAxICsKPiAgTWFrZWZpbGUudXRpbC5kZWYgICAgICAgICAgICB8ICA2
ICsrKysrKwo+ICB0ZXN0cy91dGlsL2dydWItZnMtdGVzdGVyLmluIHwgMTMgKysrKysrKysrKy0t
LQo+ICB0ZXN0cy96ZnNfdGVzdC5pbiAgICAgICAgICAgIHwgIDEgLQo+ICB0ZXN0cy96ZnNfenN0
ZF90ZXN0LmluICAgICAgIHwgMzAgKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrCj4gIDUg
ZmlsZXMgY2hhbmdlZCwgNDcgaW5zZXJ0aW9ucygrKSwgNCBkZWxldGlvbnMoLSkKPiAgY3JlYXRl
IG1vZGUgMTAwNjQ0IHRlc3RzL3pmc196c3RkX3Rlc3QuaW4KPiAKCl9fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0Ckdy
dWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9n
cnViLWRldmVsCg==
