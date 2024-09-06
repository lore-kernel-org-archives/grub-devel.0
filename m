Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C787ECE7AF1
	for <grub-devel@archiver.kernel.org>; Fri,  6 Sep 2024 09:13:32 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1smV0n-0004ux-6e; Fri, 06 Sep 2024 05:12:13 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1smV0m-0004uK-4e
 for grub-devel@gnu.org; Fri, 06 Sep 2024 05:12:12 -0400
Received: from mail-wr1-x42c.google.com ([2a00:1450:4864:20::42c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1smV0k-0002jC-Dp
 for grub-devel@gnu.org; Fri, 06 Sep 2024 05:12:11 -0400
Received: by mail-wr1-x42c.google.com with SMTP id
 ffacd0b85a97d-374c4d4f219so1030314f8f.1
 for <grub-devel@gnu.org>; Fri, 06 Sep 2024 02:12:09 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1725613929; x=1726218729; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=jFiLzz3mBXMMfaVa+gc5n8TzweYohIUQ1ges+G1zNHM=;
 b=eqx5zL5UAlJIwEDTfP/l4arLUdd+IQ5Yqw1tuC/Bq9/aAtXFOcEYm0rPSbFqOK6nsC
 ZTQwKy1R75ZR7uRZNKDlJ9LFp0DpBwu0WvoedNfYy4ygAcc5U2KfsEHpLkqYnV3i2spA
 HUncG4lKOZrb5O4XXom7cCmh7S0hk4VtJnCY2U93QiKHdtvpwOLD9JMhJ9qwhSckMUrW
 ZY3MXsbBAtwvvAAqCokGmIzX4NUCnh0h+nVOx8+KbisrhrBm19z5Ux1n0lDE9Vh94zaH
 Ijkex4p68BsME0oMdEyeHW8gmLxNgIKQ+LpzT9rKAPjD/3LHenvqXpwIBAGvSIhTz1A8
 CXEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1725613929; x=1726218729;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=jFiLzz3mBXMMfaVa+gc5n8TzweYohIUQ1ges+G1zNHM=;
 b=MZcjrEWnSTLea/Mnl0FJpI0M5ODMqoclkNurH2wOmsOjV6fW2ftFcx1SPZHWOLhMUH
 Gi1VPur/NNAuEGBWX9mwAzGx909FSUQaj1Nn2T98G0B1APpuBXL4MAa2pVV68u8QVk2P
 fNVdEF/sAWpyb/ZRLL+MVTX3PrKZK8ptZPBPKaTUFirjmUntsubyGv89hPVis0krGB9D
 YByK0SlWt7aGzeUWeLDJltpZFd69hZUillpRb7OfrBg6UVATjjf+2JCS/Gp8lljQ7uUa
 ScXfhJRsot8XB9Mo3nO7d96dy0I0uIRZyP0Qh5tSgZ39sOtTy77nt6bKW5e0iX7UHwPr
 bofQ==
X-Gm-Message-State: AOJu0YwDYrd2CkWv8R2VgB9xcV87k5q7S1HE+x+kzuM435Nh1Ypl5wiU
 FyNCKHN0sNlpk07udSgWjwztMxFyH9lP2Nc2y7ufxMztP29vmJJw8jE7CdpTtZE3rRtaTQl61PH
 tSzE=
X-Google-Smtp-Source: AGHT+IGYrjTZ8Uitb/fNwHqNWZe5DLJRkJ4nDskR3w8icWDj9FEUyWI7fKMevQBjWmzgwC8K3iP25g==
X-Received: by 2002:a5d:4851:0:b0:371:8e0d:c1d9 with SMTP id
 ffacd0b85a97d-378895ca826mr1315995f8f.19.1725613928736; 
 Fri, 06 Sep 2024 02:12:08 -0700 (PDT)
Received: from localhost (111-240-140-134.dynamic-ip.hinet.net.
 [111.240.140.134]) by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-7177858c3e1sm4433659b3a.135.2024.09.06.02.12.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 06 Sep 2024 02:12:08 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v19 13/33] asn1_test: return either 0 or 1 to reflect the
 results
Date: Fri,  6 Sep 2024 17:11:05 +0800
Message-Id: <20240906091125.11570-14-glin@suse.com>
X-Mailer: git-send-email 2.35.3
In-Reply-To: <20240906091125.11570-1-glin@suse.com>
References: <20240906091125.11570-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::42c;
 envelope-from=glin@suse.com; helo=mail-wr1-x42c.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
Cc: Gary Lin <glin@suse.com>, Daniel Kiper <daniel.kiper@oracle.com>,
 Hernan Gatta <hegatta@linux.microsoft.com>, Daniel Axtens <dja@axtens.net>,
 shkhisti@microsoft.com, jaskaran.khurana@microsoft.com,
 christopher.co@microsoft.com, daniel.mihai@microsoft.com, jaredz@redhat.com,
 development@efficientek.com, jejb@linux.ibm.com, mchang@suse.com,
 patrick.colp@oracle.com, Stefan Berger <stefanb@linux.ibm.com>,
 Vladimir Serbinenko <phcoder@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

U29tZSB0ZXN0Y2FzZXMgdXNlIGV4aXQoKSB0byBlbmQgdGhlIHRlc3QuIFNpbmNlIGFsbCB0aGUg
YXNuMSB0ZXN0Y2FzZXMKYXJlIGludm9rZWQgYXMgZnVuY3Rpb25zLCB0aGlzIGNvbW1pdCByZXBs
YWNlcyBleGl0KCkgd2l0aCByZXR1cm4gdG8KcmVmbGVjdCB0aGUgdGVzdCByZXN1bHRzLCBzbyB0
aGF0IHRoZSBtYWluIHRlc3QgZnVuY3Rpb24gY2FuIGNoZWNrIHRoZQpyZXN1bHRzLgoKU2lnbmVk
LW9mZi1ieTogRGFuaWVsIEF4dGVucyA8ZGphQGF4dGVucy5uZXQ+ClNpZ25lZC1vZmYtYnk6IEdh
cnkgTGluIDxnbGluQHN1c2UuY29tPgotLS0KIC4uLi1laXRoZXItMC1vci0xLXRvLXJlZmxlY3Qt
dGhlLXJlc3VsdC5wYXRjaCB8IDcyICsrKysrKysrKysrKysrKysrKysKIDEgZmlsZSBjaGFuZ2Vk
LCA3MiBpbnNlcnRpb25zKCspCiBjcmVhdGUgbW9kZSAxMDA2NDQgZ3J1Yi1jb3JlL2xpYi9saWJ0
YXNuMS1wYXRjaGVzLzAwMTEtYXNuMV90ZXN0LXJldHVybi1laXRoZXItMC1vci0xLXRvLXJlZmxl
Y3QtdGhlLXJlc3VsdC5wYXRjaAoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9saWIvbGlidGFzbjEt
cGF0Y2hlcy8wMDExLWFzbjFfdGVzdC1yZXR1cm4tZWl0aGVyLTAtb3ItMS10by1yZWZsZWN0LXRo
ZS1yZXN1bHQucGF0Y2ggYi9ncnViLWNvcmUvbGliL2xpYnRhc24xLXBhdGNoZXMvMDAxMS1hc24x
X3Rlc3QtcmV0dXJuLWVpdGhlci0wLW9yLTEtdG8tcmVmbGVjdC10aGUtcmVzdWx0LnBhdGNoCm5l
dyBmaWxlIG1vZGUgMTAwNjQ0CmluZGV4IDAwMDAwMDAwMC4uMWQ2ZjZhOWU2Ci0tLSAvZGV2L251
bGwKKysrIGIvZ3J1Yi1jb3JlL2xpYi9saWJ0YXNuMS1wYXRjaGVzLzAwMTEtYXNuMV90ZXN0LXJl
dHVybi1laXRoZXItMC1vci0xLXRvLXJlZmxlY3QtdGhlLXJlc3VsdC5wYXRjaApAQCAtMCwwICsx
LDcyIEBACitGcm9tIDM5ZDBjMzFlYTc1YjhjZWU0ZWE1NzY5YTdiNWMzYmIyN2IyMWNhODMgTW9u
IFNlcCAxNyAwMDowMDowMCAyMDAxCitGcm9tOiBHYXJ5IExpbiA8Z2xpbkBzdXNlLmNvbT4KK0Rh
dGU6IEZyaSwgMTYgQXVnIDIwMjQgMTU6MzI6MzkgKzA4MDAKK1N1YmplY3Q6IFtQQVRDSCAxMS8x
Ml0gYXNuMV90ZXN0OiByZXR1cm4gZWl0aGVyIDAgb3IgMSB0byByZWZsZWN0IHRoZSByZXN1bHRz
CisKK1NvbWUgdGVzdGNhc2VzIHVzZSBleGl0KCkgdG8gZW5kIHRoZSB0ZXN0LiBTaW5jZSBhbGwg
dGhlIGFzbjEgdGVzdGNhc2VzCithcmUgaW52b2tlZCBhcyBmdW5jdGlvbnMsIHRoaXMgY29tbWl0
IHJlcGxhY2VzIGV4aXQoKSB3aXRoIHJldHVybiB0bworcmVmbGVjdCB0aGUgdGVzdCByZXN1bHRz
LCBzbyB0aGF0IHRoZSBtYWluIHRlc3QgZnVuY3Rpb24gY2FuIGNoZWNrIHRoZQorcmVzdWx0cy4K
KworU2lnbmVkLW9mZi1ieTogRGFuaWVsIEF4dGVucyA8ZGphQGF4dGVucy5uZXQ+CitTaWduZWQt
b2ZmLWJ5OiBHYXJ5IExpbiA8Z2xpbkBzdXNlLmNvbT4KKy0tLQorIGdydWItY29yZS90ZXN0cy9h
c24xL3Rlc3RzL0NWRS0yMDE4LTEwMDA2NTQuYyB8IDYgKysrLS0tCisgZ3J1Yi1jb3JlL3Rlc3Rz
L2FzbjEvdGVzdHMvcmVwcm9kdWNlcnMuYyAgICAgIHwgNiArKystLS0KKyAyIGZpbGVzIGNoYW5n
ZWQsIDYgaW5zZXJ0aW9ucygrKSwgNiBkZWxldGlvbnMoLSkKKworZGlmZiAtLWdpdCBhL2dydWIt
Y29yZS90ZXN0cy9hc24xL3Rlc3RzL0NWRS0yMDE4LTEwMDA2NTQuYyBiL2dydWItY29yZS90ZXN0
cy9hc24xL3Rlc3RzL0NWRS0yMDE4LTEwMDA2NTQuYworaW5kZXggOWViNGQ3OTc5Li5iNzg2Njc5
MDAgMTAwNjQ0CistLS0gYS9ncnViLWNvcmUvdGVzdHMvYXNuMS90ZXN0cy9DVkUtMjAxOC0xMDAw
NjU0LmMKKysrKyBiL2dydWItY29yZS90ZXN0cy9hc24xL3Rlc3RzL0NWRS0yMDE4LTEwMDA2NTQu
YworQEAgLTQwLDcgKzQwLDcgQEAgdGVzdF9DVkVfMjAxOF8xMDAwNjU0ICh2b2lkKQorICAgICB7
CisgICAgICAgZ3J1Yl9wcmludGYgKCJFcnJvcjogJXNcbkVycm9yRGVzY3JpcHRpb24gPSAlc1xu
XG4iLAorIAkJICAgYXNuMV9zdHJlcnJvciAocmVzdWx0KSwgZXJyb3JEZXNjcmlwdGlvbik7Cist
ICAgICAgZXhpdCAoMSk7CisrICAgICAgcmV0dXJuIDE7CisgICAgIH0KKyAKKyAgIGFzbjFfZGVs
ZXRlX3N0cnVjdHVyZSAoJmRlZmluaXRpb25zKTsKK0BAIC01MiwxMCArNTIsMTAgQEAgdGVzdF9D
VkVfMjAxOF8xMDAwNjU0ICh2b2lkKQorICAgICB7CisgICAgICAgZ3J1Yl9wcmludGYgKCJFcnJv
cjogJXNcbkVycm9yRGVzY3JpcHRpb24gPSAlc1xuXG4iLAorIAkJICAgYXNuMV9zdHJlcnJvciAo
cmVzdWx0KSwgZXJyb3JEZXNjcmlwdGlvbik7CistICAgICAgZXhpdCAoMSk7CisrICAgICAgcmV0
dXJuIDE7CisgICAgIH0KKyAKKyAgIGFzbjFfZGVsZXRlX3N0cnVjdHVyZSAoJmRlZmluaXRpb25z
KTsKKyAKKy0gIGV4aXQgKDApOworKyAgcmV0dXJuIDA7CisgfQorZGlmZiAtLWdpdCBhL2dydWIt
Y29yZS90ZXN0cy9hc24xL3Rlc3RzL3JlcHJvZHVjZXJzLmMgYi9ncnViLWNvcmUvdGVzdHMvYXNu
MS90ZXN0cy9yZXByb2R1Y2Vycy5jCitpbmRleCAyNzhjZmVkNmMuLjBlM2M5ZmQ2NSAxMDA2NDQK
Ky0tLSBhL2dydWItY29yZS90ZXN0cy9hc24xL3Rlc3RzL3JlcHJvZHVjZXJzLmMKKysrKyBiL2dy
dWItY29yZS90ZXN0cy9hc24xL3Rlc3RzL3JlcHJvZHVjZXJzLmMKK0BAIC01OSw3ICs1OSw3IEBA
IHRlc3RfcmVwcm9kdWNlcnMgKHZvaWQpCisgICBpZiAocmVzdWx0ICE9IEFTTjFfU1VDQ0VTUykK
KyAgICAgeworICAgICAgIGdydWJfcHJpbnRmICgiRXJyb3I6ICVzXG5FcnJvckRlc2NyaXB0aW9u
ID0gJXNcblxuIiwgYXNuMV9zdHJlcnJvciAocmVzdWx0KSwgZXJyb3JEZXNjcmlwdGlvbik7Cist
ICAgICAgZXhpdCAoRVhJVF9GQUlMVVJFKTsKKysgICAgICByZXR1cm4gMTsKKyAgICAgfQorIAor
ICAgYXNuMV9kZWxldGVfc3RydWN0dXJlICgmZGVmaW5pdGlvbnMpOworQEAgLTY5LDEwICs2OSwx
MCBAQCB0ZXN0X3JlcHJvZHVjZXJzICh2b2lkKQorICAgaWYgKHJlc3VsdCAhPSBBU04xX1NVQ0NF
U1MpCisgICAgIHsKKyAgICAgICBncnViX3ByaW50ZiAoIkVycm9yOiAlc1xuRXJyb3JEZXNjcmlw
dGlvbiA9ICVzXG5cbiIsIGFzbjFfc3RyZXJyb3IgKHJlc3VsdCksIGVycm9yRGVzY3JpcHRpb24p
OworLSAgICAgIGV4aXQgKEVYSVRfRkFJTFVSRSk7CisrICAgICAgcmV0dXJuIDE7CisgICAgIH0K
KyAKKyAgIGFzbjFfZGVsZXRlX3N0cnVjdHVyZSAoJmRlZmluaXRpb25zKTsKKyAKKy0gIGV4aXQg
KEVYSVRfU1VDQ0VTUyk7CisrICByZXR1cm4gMDsKKyB9CistLSAKKzIuMzUuMworCi0tIAoyLjM1
LjMKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnVi
LWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUu
b3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
