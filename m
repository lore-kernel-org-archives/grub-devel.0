Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1h7LpT-0003O9-0T
	for mharc-grub-devel@gnu.org; Fri, 22 Mar 2019 11:11:31 -0400
Received: from eggs.gnu.org ([209.51.188.92]:53932)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1h7LpP-0003MW-Gc
	for grub-devel@gnu.org; Fri, 22 Mar 2019 11:11:29 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1h7LpN-00009b-V2
	for grub-devel@gnu.org; Fri, 22 Mar 2019 11:11:27 -0400
Received: from mail-ed1-x530.google.com ([2a00:1450:4864:20::530]:42305)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1h7LpM-00005x-AJ
	for grub-devel@gnu.org; Fri, 22 Mar 2019 11:11:24 -0400
Received: by mail-ed1-x530.google.com with SMTP id j89so1952906edb.9
	for <grub-devel@gnu.org>; Fri, 22 Mar 2019 08:11:24 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:from:date:message-id:subject:to;
	bh=JpuD68Ahuh1jz9ZyvPQPA8WbIuSkdMSVxSOYZGnlcPc=;
	b=lm9sY/DKkJgeF1rc9PyYcMEcoaIZrdEB2Sb2VPPBI/dyPdyw44H4exokPdtcWu9Rke
	coLb3+T+X+BD+EnJCtWTYVODyDmRakpT2szgnkX5J0GpQb0AdsxFZps1seMP3YOv1Mrf
	w2HP9TxcQLMHhvDY+CZ0Qfzw76SYXfBhqbzshytjsA+pJzGEy5djCB6WV5x5A3quU/nB
	773LrnkjFiXa90Zpunpg/BcuJlrSgWKACcEXW7oEXWO3zW7evpd31GMEErdd+JPXawWt
	VNN6xCYRSUW1WTyfaoB8FtzeZICmUXvGXmTNJIXqhDzmUsVgdlXLXP4jO4ZtndJdA4Sj
	axvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:from:date:message-id:subject:to;
	bh=JpuD68Ahuh1jz9ZyvPQPA8WbIuSkdMSVxSOYZGnlcPc=;
	b=JEyIrOscZNi4vac2NmJNmzkA1t7wmcrfqjOzcSbgsaKwxa1GWd+7inM45CjmvGpOov
	DY8/3c/23uHMZLAxurPSHsUYduWgGVZitQeIUxr63SrlTXJOq5kY58TFBY3zNDdJn9LJ
	WuKM9BDcSQOj4p6EuqbJ+Hx7ZqSU7BjJGt7m2a+ggePSpHebSfNJzbOtBm1nGN47jaob
	x43l8D0IZmL9ja8DbfjcaikDtOAhssbHQN9OOUUcAQuIcyZksGozWR0UjW8tkcdgkWvn
	BJ2HDYN9SNtx03R/Rrac5imdhGtB3NNyv072AdteNPeeaJQFC+udNcXSYCVO2tvgoS0l
	4E8w==
X-Gm-Message-State: APjAAAXHMCK7smnwQcC5570xADMVrWGCwQUAA430xLNZs33MqmyV0tee
	uGhvkNaEjcuhFJlQvnxN381ybBZusyvLuj2rsTrCr8k/zI0=
X-Google-Smtp-Source: APXvYqxjoKU6BVGJf7tEC/kM7PcL668wJ5BnZJho188HrBGP0wwfB6j2ZBzjoV/bxZ3c05+LkrUnyX3GxMMcKRPXON0=
X-Received: by 2002:aa7:d3d8:: with SMTP id o24mr7025180edr.53.1553267482946; 
	Fri, 22 Mar 2019 08:11:22 -0700 (PDT)
MIME-Version: 1.0
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 22 Mar 2019 16:11:10 +0100
Message-ID: <CAEaD8JO55icB32TdWNxLmV_fihNv-0Y2FegzH1jXqj=ksOV1mg@mail.gmail.com>
Subject: [PATCH] efi/tpm.c: Add missing casts
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="0000000000009005f60584b044fe"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:4864:20::530
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 22 Mar 2019 15:11:30 -0000

--0000000000009005f60584b044fe
Content-Type: text/plain; charset="UTF-8"

-- 
Regards
Vladimir 'phcoder' Serbinenko

--0000000000009005f60584b044fe
Content-Type: application/octet-stream; 
	name="0002-efi-tpm.c-Add-missing-casts.patch"
Content-Disposition: attachment; 
	filename="0002-efi-tpm.c-Add-missing-casts.patch"
Content-Transfer-Encoding: base64
Content-ID: <f_jtk7ch2p0>
X-Attachment-Id: f_jtk7ch2p0

RnJvbSA5NDQzNzEzYzNkMzQwM2EyMWFhYzliMzlkZTRiYmQwOTdhNTMxZGQ0IE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBWbGFkaW1pciBTZXJiaW5lbmtvIDxwaGNvZGVyQGdtYWlsLmNv
bT4KRGF0ZTogRnJpLCAyMiBNYXIgMjAxOSAxNjowNzo0NyArMDEwMApTdWJqZWN0OiBbUEFUQ0gg
Mi8yXSBlZmkvdHBtLmM6IEFkZCBtaXNzaW5nIGNhc3RzCgotLS0KIGdydWItY29yZS9jb21tYW5k
cy9lZmkvdHBtLmMgfCA0ICsrLS0KIDEgZmlsZSBjaGFuZ2VkLCAyIGluc2VydGlvbnMoKyksIDIg
ZGVsZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2NvbW1hbmRzL2VmaS90cG0uYyBi
L2dydWItY29yZS9jb21tYW5kcy9lZmkvdHBtLmMKaW5kZXggNzQ3NWZkODdiLi4zMjkwOWMxOTIg
MTAwNjQ0Ci0tLSBhL2dydWItY29yZS9jb21tYW5kcy9lZmkvdHBtLmMKKysrIGIvZ3J1Yi1jb3Jl
L2NvbW1hbmRzL2VmaS90cG0uYwpAQCAtMjQ1LDcgKzI0NSw3IEBAIGdydWJfdHBtMV9sb2dfZXZl
bnQgKGdydWJfZWZpX2hhbmRsZV90IHRwbV9oYW5kbGUsIHVuc2lnbmVkIGNoYXIgKmJ1ZiwKICAg
Z3J1Yl9tZW1jcHkgKGV2ZW50LT5FdmVudCwgZGVzY3JpcHRpb24sIGV2ZW50LT5FdmVudFNpemUp
OwogCiAgIGFsZ29yaXRobSA9IFRDR19BTEdfU0hBOwotICBzdGF0dXMgPSBlZmlfY2FsbF83ICh0
cG0tPmxvZ19leHRlbmRfZXZlbnQsIHRwbSwgYnVmLCAoZ3J1Yl91aW50NjRfdCkgc2l6ZSwKKyAg
c3RhdHVzID0gZWZpX2NhbGxfNyAodHBtLT5sb2dfZXh0ZW5kX2V2ZW50LCB0cG0sIChncnViX2Fk
ZHJfdCkgYnVmLCAoZ3J1Yl91aW50NjRfdCkgc2l6ZSwKIAkJICAgICAgIGFsZ29yaXRobSwgZXZl
bnQsICZldmVudG51bSwgJmxhc3RldmVudCk7CiAKICAgc3dpdGNoIChzdGF0dXMpCkBAIC0yOTUs
NyArMjk1LDcgQEAgZ3J1Yl90cG0yX2xvZ19ldmVudCAoZ3J1Yl9lZmlfaGFuZGxlX3QgdHBtX2hh
bmRsZSwgdW5zaWduZWQgY2hhciAqYnVmLAogICAgIHNpemVvZiAoKmV2ZW50KSAtIHNpemVvZiAo
ZXZlbnQtPkV2ZW50KSArIGdydWJfc3RybGVuIChkZXNjcmlwdGlvbikgKyAxOwogICBncnViX21l
bWNweSAoZXZlbnQtPkV2ZW50LCBkZXNjcmlwdGlvbiwgZ3J1Yl9zdHJsZW4gKGRlc2NyaXB0aW9u
KSArIDEpOwogCi0gIHN0YXR1cyA9IGVmaV9jYWxsXzUgKHRwbS0+aGFzaF9sb2dfZXh0ZW5kX2V2
ZW50LCB0cG0sIDAsIGJ1ZiwKKyAgc3RhdHVzID0gZWZpX2NhbGxfNSAodHBtLT5oYXNoX2xvZ19l
eHRlbmRfZXZlbnQsIHRwbSwgMCwgKGdydWJfYWRkcl90KSBidWYsCiAJCSAgICAgICAoZ3J1Yl91
aW50NjRfdCkgc2l6ZSwgZXZlbnQpOwogCiAgIHN3aXRjaCAoc3RhdHVzKQotLSAKMi4xMS4wCgo=
--0000000000009005f60584b044fe--

