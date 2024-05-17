Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 204EAC04FFE
	for <grub-devel@archiver.kernel.org>; Fri, 17 May 2024 07:46:53 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1s7sIB-0007AX-8l; Fri, 17 May 2024 03:46:15 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1s7sI8-00079o-Ru
 for grub-devel@gnu.org; Fri, 17 May 2024 03:46:12 -0400
Received: from mail-lj1-x22b.google.com ([2a00:1450:4864:20::22b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1s7sI0-0003MB-9e
 for grub-devel@gnu.org; Fri, 17 May 2024 03:46:10 -0400
Received: by mail-lj1-x22b.google.com with SMTP id
 38308e7fff4ca-2e27277d2c1so22403651fa.2
 for <grub-devel@gnu.org>; Fri, 17 May 2024 00:46:02 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1715931961; x=1716536761; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=Y8flsVngnLBkyHqOlADyMFK0+ddtC7RggIRZUH5utQI=;
 b=LKGMHiCOE2zCHkl22Sr7w8TJqJluj1igMj+fBXhtJcrkb9hg2l9rNLfT3GQumLG2QA
 xurDPYFy/qoLd+7WW1+ML11qIvKG41owPOky7HEgGRA3tGuseBHHNa5ZQ5HttEmCBqmv
 zBSdBhD2F/utSPGUQZafjYNxhbT+e6zqOW2yqvyVQ+0jHVh4eXcX9IT4r+oKzZdeZvml
 ObKc0UIyviiNTN/bdklawGEnbqHc5yCGQeyzmN7TuI/Kr1fexQ68TMRIuTTefoW8pjYA
 W1yRoFhKKlsiqebty9j8Jsb/fFQe9PHM+G/tYctS1GiaDaUe/W3Bmu5Zyi6fjn3pheEa
 wZUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1715931961; x=1716536761;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=Y8flsVngnLBkyHqOlADyMFK0+ddtC7RggIRZUH5utQI=;
 b=rHi3VXWduI+rLTf3bmhJSd54L3R8MVfBhFg9UQjmzQqog8ssLByCrsg8LZb8Pcluxe
 lwa++TWrp+zBWK7ihxn9cHMHcFaCw83blkeM7AREg3fo2HPDbltelGLRxAL8UcEpor9G
 30RE+S+97Jhjq1wXlDB3Ht3MpmjKvE/wkfdqMEDmz7LuRBtkAvTgtZ6uOiK/mwNZPHha
 6e0HVs+j+oDSiW0AflzE63B3pcz4b1HP/wireU4iOrYIuJDYk5oWQosBB4xep3KfhQBD
 yuH81NhS/ppmTvEwHWQOik89GzebaGaInfgL9Di3FclNOCWZkAKCSdyN8R4KNJGZJYMv
 BCVw==
X-Gm-Message-State: AOJu0Yz9f+2ki+sVl89fux3PKPe0UOtub9YnX8c8BaG/iJ9ZxjP7cL86
 xmANPxloOnGJTaHUB1lyDuA3fkCcKdflQmtYzvMVP0jKeLznbHI5dktdmLLKsCJC5Q==
X-Google-Smtp-Source: AGHT+IGNWRUE9sIBncZRW5cl2ECf1WDa206D0XDsYLuctHAsLNS99wPKQbSvqSklA9nzcnH9LAofMw==
X-Received: by 2002:a2e:98cf:0:b0:2e2:b61:aa97 with SMTP id
 38308e7fff4ca-2e5204cce6fmr143284261fa.48.1715931960807; 
 Fri, 17 May 2024 00:46:00 -0700 (PDT)
Received: from localhost ([5.165.219.191]) by smtp.gmail.com with ESMTPSA id
 38308e7fff4ca-2e4d1515816sm25766311fa.97.2024.05.17.00.46.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 17 May 2024 00:46:00 -0700 (PDT)
From: Vladimir Serbinenko <phcoder@gmail.com>
To: grub-devel@gnu.org
Cc: Vladimir Serbinenko <phcoder@gmail.com>
Subject: [PATCH v2 3/4] Do NULL memory quirk workaround only when explicitly
 requested
Date: Fri, 17 May 2024 10:45:39 +0300
Message-Id: <20240517074540.2576-3-phcoder@gmail.com>
X-Mailer: git-send-email 2.39.2
In-Reply-To: <20240517074540.2576-1-phcoder@gmail.com>
References: <20240517074540.2576-1-phcoder@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::22b;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x22b.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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

SXQncyBvbmx5IG5lZWRlZCBmb3IgRHJhZ29uRmx5QlNEIGFuZCBicmVha3MgT3BlbkJTRCBic2Qu
bXAgdmFyaWFudAoKU2lnbmVkLW9mZi1ieTogVmxhZGltaXIgU2VyYmluZW5rbyA8cGhjb2RlckBn
bWFpbC5jb20+Ci0tLQogZ3J1Yi1jb3JlL2xvYWRlci9pMzg2L2JzZC5jIHwgMTUgKysrKysrKysr
KystLS0tCiAxIGZpbGUgY2hhbmdlZCwgMTEgaW5zZXJ0aW9ucygrKSwgNCBkZWxldGlvbnMoLSkK
CmRpZmYgLS1naXQgYS9ncnViLWNvcmUvbG9hZGVyL2kzODYvYnNkLmMgYi9ncnViLWNvcmUvbG9h
ZGVyL2kzODYvYnNkLmMKaW5kZXggNThiOTc2ODYxLi5hZjJiN2NiOWEgMTAwNjQ0Ci0tLSBhL2dy
dWItY29yZS9sb2FkZXIvaTM4Ni9ic2QuYworKysgYi9ncnViLWNvcmUvbG9hZGVyL2kzODYvYnNk
LmMKQEAgLTcxLDYgKzcxLDcgQEAgR1JVQl9NT0RfTElDRU5TRSAoIkdQTHYzKyIpOwogI2RlZmlu
ZSBBTElHTl9QQUdFKGEpCUFMSUdOX1VQIChhLCA0MDk2KQogCiBzdGF0aWMgaW50IGtlcm5lbF90
eXBlID0gS0VSTkVMX1RZUEVfTk9ORTsKK3N0YXRpYyBpbnQgZG9fbnVsbF9xdWlyazsKIHN0YXRp
YyBncnViX2RsX3QgbXlfbW9kOwogc3RhdGljIGdydWJfYWRkcl90IGVudHJ5LCBlbnRyeV9oaSwg
a2Vybl9zdGFydCwga2Vybl9lbmQ7CiBzdGF0aWMgdm9pZCAqa2Vybl9jaHVua19zcmM7CkBAIC0x
MjMsMTYgKzEyNCwxOSBAQCBzdGF0aWMgY29uc3Qgc3RydWN0IGdydWJfYXJnX29wdGlvbiBmcmVl
YnNkX29wdHNbXSA9CiAgICAgeyJkZmx0cm9vdCIsICdyJywgMCwgTl8oIlVzZSBjb21waWxlZC1p
biByb290IGRldmljZS4iKSwgMCwgMH0sCiAgICAgeyJzaW5nbGUiLCAncycsIDAsIE5fKCJCb290
IGludG8gc2luZ2xlIG1vZGUuIiksIDAsIDB9LAogICAgIHsidmVyYm9zZSIsICd2JywgMCwgTl8o
IkJvb3Qgd2l0aCB2ZXJib3NlIG1lc3NhZ2VzLiIpLCAwLCAwfSwKKyAgICB7Im51bGwtcXVpcmsi
LCAwLCAwLCBOXygiV29ya2Fyb3VuZCBOVUxMIGJ1ZyB0aGF0IHByZXZlbnRzIERyYWdvbkZseUJT
RCB0byBib290IHdpdGggY29yZWJvb3QiKSwgMCwgMH0sCiAgICAgezAsIDAsIDAsIDAsIDAsIDB9
CiAgIH07CiAKKyNkZWZpbmUgRlJFRUJTRF9OVUxMX1FVSVJLX0ZMQUcgMTQKKwogc3RhdGljIGNv
bnN0IGdydWJfdWludDMyX3QgZnJlZWJzZF9mbGFnc1tdID0KIHsKICAgRlJFRUJTRF9SQl9EVUFM
LCBGUkVFQlNEX1JCX1NFUklBTCwgRlJFRUJTRF9SQl9BU0tOQU1FLAogICBGUkVFQlNEX1JCX0NE
Uk9NLCBGUkVFQlNEX1JCX0NPTkZJRywgRlJFRUJTRF9SQl9LREIsCiAgIEZSRUVCU0RfUkJfR0RC
LCBGUkVFQlNEX1JCX01VVEUsIEZSRUVCU0RfUkJfTk9JTlRSLAogICBGUkVFQlNEX1JCX1BBVVNF
LCBGUkVFQlNEX1JCX1FVSUVULCBGUkVFQlNEX1JCX0RGTFRST09ULAotICBGUkVFQlNEX1JCX1NJ
TkdMRSwgRlJFRUJTRF9SQl9WRVJCT1NFLCAwCisgIEZSRUVCU0RfUkJfU0lOR0xFLCBGUkVFQlNE
X1JCX1ZFUkJPU0UsIDAsIDAKIH07CiAKIHN0YXRpYyBjb25zdCBzdHJ1Y3QgZ3J1Yl9hcmdfb3B0
aW9uIG9wZW5ic2Rfb3B0c1tdID0KQEAgLTMyNiw4ICszMzAsOCBAQCBnZW5lcmF0ZV9lODIwX21t
YXBfaXRlciAoZ3J1Yl91aW50NjRfdCBhZGRyLCBncnViX3VpbnQ2NF90IHNpemUsCiAgIGN0eC0+
Y3VyLmFkZHIgPSBhZGRyOwogICBjdHgtPmN1ci5zaXplID0gc2l6ZTsKIAotICBpZiAodHlwZSA9
PSBHUlVCX01FTU9SWV9DT1JFQk9PVF9UQUJMRVMKLSAgICAgICYmIGFkZHIgPT0gMCkKKyAgIGlm
ICh0eXBlID09IEdSVUJfTUVNT1JZX0NPUkVCT09UX1RBQkxFUworICAgICAgICYmIGFkZHIgPT0g
MCAmJiBkb19udWxsX3F1aXJrKQogICAgICAgLyogTm93YWRheXMgdGhlIHRhYmxlcyBhdCAwIGRv
bid0IGNvbnRhaW4gYW55dGhpbmcgaW1wb3J0YW50IGJ1dAogICAgICAgICpCU0QgbmVlZHMgdGhl
IG1lbW9yeSBhdCAwIGZvciBvd24gbmVlZHMuCiAgICAgICAgKi8KQEAgLTkyNSw3ICs5MjksNyBA
QCBncnViX2ZyZWVic2RfYm9vdCAodm9pZCkKIAkgRHJhZ29uRmx5QlNEIG5lZWRzIHRoZSBtZW1v
cnkgYXQgMCBmb3Igb3duIG5lZWRzLgogICAgICAgICovCiAgICAgICBpZiAoZWZpX21tYXBfc2l6
ZV9vdXQgPj0gc2l6ZW9mKGdydWJfZWZpX21lbW9yeV9kZXNjcmlwdG9yX3QpICYmIGVmaWRlc2Nz
LT5waHlzaWNhbF9zdGFydCA9PSAwCi0JICAmJiBlZmlkZXNjcy0+dHlwZSA9PSBHUlVCX0VGSV9S
RVNFUlZFRF9NRU1PUllfVFlQRSAmJiBlZmlkZXNjcy0+bnVtX3BhZ2VzIDw9IChncnViX2NvcmVi
b290X2dldF96ZXJvdGFibGVzX3NpemUoKSA+PiBHUlVCX0VGSV9QQUdFX1NISUZUKSkKKwkgICYm
IGVmaWRlc2NzLT50eXBlID09IEdSVUJfRUZJX1JFU0VSVkVEX01FTU9SWV9UWVBFICYmIGRvX251
bGxfcXVpcmsgJiYgZWZpZGVzY3MtPm51bV9wYWdlcyA8PSAoZ3J1Yl9jb3JlYm9vdF9nZXRfemVy
b3RhYmxlc19zaXplKCkgPj4gR1JVQl9FRklfUEFHRV9TSElGVCkpCiAJewogCSAgZWZpZGVzY3Mt
PnR5cGUgPSBHUlVCX0VGSV9DT05WRU5USU9OQUxfTUVNT1JZOwogCX0KQEAgLTE4NTEsNiArMTg1
NSw3IEBAIGdydWJfY21kX2ZyZWVic2QgKGdydWJfZXh0Y21kX2NvbnRleHRfdCBjdHh0LCBpbnQg
YXJnYywgY2hhciAqYXJndltdKQogewogICBrZXJuZWxfdHlwZSA9IEtFUk5FTF9UWVBFX0ZSRUVC
U0Q7CiAgIGJvb3RmbGFncyA9IGdydWJfYnNkX3BhcnNlX2ZsYWdzIChjdHh0LT5zdGF0ZSwgZnJl
ZWJzZF9mbGFncyk7CisgIGRvX251bGxfcXVpcmsgPSBjdHh0LT5zdGF0ZVtGUkVFQlNEX05VTExf
UVVJUktfRkxBR10uc2V0OwogCiAgIGlmIChncnViX2JzZF9sb2FkIChhcmdjLCBhcmd2KSA9PSBH
UlVCX0VSUl9OT05FKQogICAgIHsKQEAgLTE5MzEsNiArMTkzNiw3IEBAIGdydWJfY21kX29wZW5i
c2QgKGdydWJfZXh0Y21kX2NvbnRleHRfdCBjdHh0LCBpbnQgYXJnYywgY2hhciAqYXJndltdKQog
CiAgIGtlcm5lbF90eXBlID0gS0VSTkVMX1RZUEVfT1BFTkJTRDsKICAgYm9vdGZsYWdzID0gZ3J1
Yl9ic2RfcGFyc2VfZmxhZ3MgKGN0eHQtPnN0YXRlLCBvcGVuYnNkX2ZsYWdzKTsKKyAgZG9fbnVs
bF9xdWlyayA9IDA7CiAKICAgaWYgKGN0eHQtPnN0YXRlW09QRU5CU0RfUk9PVF9BUkddLnNldCAm
JiBjdHh0LT5zdGF0ZVtPUEVOQlNEX1JPT1RfQVJHXS5hcmcgIT0gTlVMTCkKICAgICB7CkBAIC0y
MDI1LDYgKzIwMzEsNyBAQCBncnViX2NtZF9uZXRic2QgKGdydWJfZXh0Y21kX2NvbnRleHRfdCBj
dHh0LCBpbnQgYXJnYywgY2hhciAqYXJndltdKQogICBncnViX2Vycl90IGVycjsKICAga2VybmVs
X3R5cGUgPSBLRVJORUxfVFlQRV9ORVRCU0Q7CiAgIGJvb3RmbGFncyA9IGdydWJfYnNkX3BhcnNl
X2ZsYWdzIChjdHh0LT5zdGF0ZSwgbmV0YnNkX2ZsYWdzKTsKKyAgZG9fbnVsbF9xdWlyayA9IDA7
CiAKICAgaWYgKGdydWJfYnNkX2xvYWQgKGFyZ2MsIGFyZ3YpID09IEdSVUJfRVJSX05PTkUpCiAg
ICAgewotLSAKMi4zOS4yCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBz
Oi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
