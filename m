Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qI8NK-0002Oc-Ey
	for mharc-grub-devel@gnu.org; Sat, 08 Jul 2023 09:53:26 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qI8NI-0002Nk-Tz
 for grub-devel@gnu.org; Sat, 08 Jul 2023 09:53:24 -0400
Received: from mail-vk1-xa34.google.com ([2607:f8b0:4864:20::a34])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qI8NG-0000zR-Vq
 for grub-devel@gnu.org; Sat, 08 Jul 2023 09:53:24 -0400
Received: by mail-vk1-xa34.google.com with SMTP id
 71dfb90a1353d-47e25709402so1149774e0c.0
 for <grub-devel@gnu.org>; Sat, 08 Jul 2023 06:53:22 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20221208; t=1688824402; x=1691416402;
 h=to:subject:message-id:date:from:mime-version:from:to:cc:subject
 :date:message-id:reply-to;
 bh=G01Sv8pX5oMoA9F1i9Qwr0of8O5glBFuClAjCZMl4ec=;
 b=l4mCgxrQmM9hfzlq3fpAExFG99LYQ4Jmf4r3foPJDdtUxT5IiIzq/212idg2BVqBI4
 NKkfkb2TktqZ5wcKN3kl4F26610DrI8BkrwdpGE4/mNdW1PwwFpNovpeUsHfoETjPhDM
 s8GCd4AWSKdFdFRnXiW02UyBhdrQMj/CoZo0JTrsPObgaMYQ/s6POyDA9OZdkX8Zt+pi
 2SE96WeRg48+X3Td0tazPuKx2XxsXVFi/KgfVSnSNeXPzNLLIhzI8pu5BPnLjDQCeULJ
 6R7+PhYszLpTsDaQ4ktYxO7SitnVhM0LeJHVDDkRIxgHXAnFDKlLgqrvp2gsvU8n6Haa
 S2ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1688824402; x=1691416402;
 h=to:subject:message-id:date:from:mime-version:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=G01Sv8pX5oMoA9F1i9Qwr0of8O5glBFuClAjCZMl4ec=;
 b=ZZ2JMktcqClmasRVrfQHH/N9iYfzYQXOnBcjfCxJD2qpgTfCnt0LPwuBCXNjUzOEaW
 Na/rI6jLebGteadD7gtiPDDQELiSO0SpbsEAjobV9mug7+sO5o6eoYdnZ+8uGG6Arrqh
 gNScqKaBGMt4TFydzWdRtAv/7EOi8jNFJnAUDLwnqkyCTVq4Gd0K/xm9gW0PNBmOPhpC
 UhZKg3SKxRwM1OUgGgtyroGn+tZ6d6vd2htA/2+00vv+SeyQKS2ojUqcAVsmGJ3xJcYx
 pHcleTMJRhEtxB6XC44udpMbfuXRQM963muPQeb4K6nK1IFZIhfI5eraaUx4w0M9lzfD
 WxXg==
X-Gm-Message-State: ABy/qLYJQMCrIgl8Z/nnWE0aT2bJdaBZ53Pb3/QufBlF+1oZLamxCj7x
 a6OOTiig+pISLHLCzHcpfQ2+LpRNsPX98yWQWIafntJdfe0=
X-Google-Smtp-Source: APBJJlEsXuqst/+BikKykJfY0iUAS3ahTOVOjf30lW5qven6FzIvtbrvJfppvmCrBqFs/K3dAPA1c9xIgj+tPCK/B44=
X-Received: by 2002:a1f:5842:0:b0:476:3544:773 with SMTP id
 m63-20020a1f5842000000b0047635440773mr4646727vkb.11.1688824401801; Sat, 08
 Jul 2023 06:53:21 -0700 (PDT)
MIME-Version: 1.0
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Sat, 8 Jul 2023 15:53:11 +0200
Message-ID: <CAEaD8JMXhxFH4Wi+JTuW_i+bCq4NO_zvE35=nCT8DEOtfETS3A@mail.gmail.com>
Subject: [PATCH 1/4] ZFS: support inode type embedded into directory entry
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="0000000000008ed40305fffa1299"
Received-SPF: pass client-ip=2607:f8b0:4864:20::a34;
 envelope-from=phcoder@gmail.com; helo=mail-vk1-xa34.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Sat, 08 Jul 2023 13:53:25 -0000

--0000000000008ed40305fffa1299
Content-Type: multipart/alternative; boundary="0000000000008ed40005fffa1297"

--0000000000008ed40005fffa1297
Content-Type: text/plain; charset="UTF-8"



--0000000000008ed40005fffa1297
Content-Type: text/html; charset="UTF-8"

<div dir="auto"></div>

--0000000000008ed40005fffa1297--

--0000000000008ed40305fffa1299
Content-Type: text/x-diff; charset="US-ASCII"; 
	name="0001-ZFS-support-inode-type-embed-into-its-ID.patch"
Content-Disposition: attachment; 
	filename="0001-ZFS-support-inode-type-embed-into-its-ID.patch"
Content-Transfer-Encoding: base64
Content-ID: <18935c721abf490b9921>
X-Attachment-Id: 18935c721abf490b9921

RnJvbSA5ZGI5YmQ5ODRkMDRiYjgzNDBhODI0OWFmMzc5M2RhY2Q3ODQ3ODUwIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBWbGFkaW1pciBTZXJiaW5lbmtvIDxwaGNvZGVyQGdtYWlsLmNv
bT4KRGF0ZTogTW9uLCAzIEp1bCAyMDIzIDE5OjQxOjI3ICswMjAwClN1YmplY3Q6IFtQQVRDSCAx
LzRdIFpGUzogc3VwcG9ydCBpbm9kZSB0eXBlIGVtYmVkIGludG8gaXRzIElECgpUaGlzIGlzIGEg
c3BlZWR1cCB1c2VkIGluIHNvbWUgWkZTIHZlcnNpb24uIFRoaXMgdHJpcHMgR1JVQiBhbmQgbWFr
ZXMgaXQKdW5hYmxlIHRvIGFjY2VzcyBkaXJlY3Rvcmllcy4gSnVzdCBza2lwIGl0IGZvciBub3cg
YW5kIHJldmlzaXQKaWYgd2UgZXZlciBuZWVkIHRoaXMgc3BlZWR1cC4KClNpZ25lZC1vZmYtYnk6
IFZsYWRpbWlyIFNlcmJpbmVua28gPHBoY29kZXJAZ21haWwuY29tPgotLS0KIGdydWItY29yZS9m
cy96ZnMvemZzLmMgfCA0ICsrKysKIDEgZmlsZSBjaGFuZ2VkLCA0IGluc2VydGlvbnMoKykKCmRp
ZmYgLS1naXQgYS9ncnViLWNvcmUvZnMvemZzL3pmcy5jIGIvZ3J1Yi1jb3JlL2ZzL3pmcy96ZnMu
YwppbmRleCAwZTE5NWRiOTcuLmQ2YTMyMWYwOCAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2ZzL3pm
cy96ZnMuYworKysgYi9ncnViLWNvcmUvZnMvemZzL3pmcy5jCkBAIC03Myw2ICs3Myw4IEBAIEdS
VUJfTU9EX0xJQ0VOU0UgKCJHUEx2MysiKTsKICNkZWZpbmUJREFUQV9UWVBFX05WTElTVAkxOQog
I2RlZmluZQlEQVRBX1RZUEVfTlZMSVNUX0FSUkFZCTIwCiAKKyNkZWZpbmUgRE5PREVfTlVNX01B
U0sgMHhmZmZmZmZmZmZmZmZVTEwKKwogI2lmbmRlZiBHUlVCX1VUSUwKIHN0YXRpYyBncnViX2Rs
X3QgbXlfbW9kOwogI2VuZGlmCkBAIC0yNjY5LDYgKzI2NzEsOCBAQCBkbm9kZV9nZXQgKGRub2Rl
X2VuZF90ICogbWRuLCBncnViX3VpbnQ2NF90IG9iam51bSwgZ3J1Yl91aW50OF90IHR5cGUsCiAg
IGdydWJfZXJyX3QgZXJyOwogICBncnViX3pmc19lbmRpYW5fdCBlbmRpYW47CiAKKyAgb2JqbnVt
ICY9IEROT0RFX05VTV9NQVNLOworCiAgIGJsa3N6ID0gZ3J1Yl96ZnNfdG9fY3B1MTYgKG1kbi0+
ZG4uZG5fZGF0YWJsa3N6c2VjLAogCQkJICAgICBtZG4tPmVuZGlhbikgPDwgU1BBX01JTkJMT0NL
U0hJRlQ7CiAgIGVwYnMgPSB6ZnNfbG9nMiAoYmxrc3opIC0gRE5PREVfU0hJRlQ7Ci0tIAoyLjM5
LjIKCg==
--0000000000008ed40305fffa1299--

