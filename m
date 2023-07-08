Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qI8Kg-0000s2-A3
	for mharc-grub-devel@gnu.org; Sat, 08 Jul 2023 09:50:42 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qI8Ke-0000ru-Tl
 for grub-devel@gnu.org; Sat, 08 Jul 2023 09:50:40 -0400
Received: from mail-vk1-xa2f.google.com ([2607:f8b0:4864:20::a2f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qI8Kd-0008E9-1I
 for grub-devel@gnu.org; Sat, 08 Jul 2023 09:50:40 -0400
Received: by mail-vk1-xa2f.google.com with SMTP id
 71dfb90a1353d-47e2df3c418so1119346e0c.3
 for <grub-devel@gnu.org>; Sat, 08 Jul 2023 06:50:34 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20221208; t=1688824233; x=1691416233;
 h=to:subject:message-id:date:from:mime-version:from:to:cc:subject
 :date:message-id:reply-to;
 bh=yPnpuhbkYJYZlEgF+SzMsLRW4bIhijHaJ/nctB3o3uk=;
 b=fH6MarSUi+3ams/bPJT2jp8q0yE0r5nhECY/0dDplcYQPx2ZS6P6GgO/CxrVjxeRbv
 mXP1tyVMwOo77/sa0THE225sMH2NADxcW0sJLUEqjwxxPewsg+NVP9A61O3oQcE3tv3c
 DZk5rKwhSAcYaGcWuCp2LYjjW+heqTFZLxdAKZoietuyLqtdAh5UDqUr82yUDOMeOA3f
 fCGwOz+YlA/N0UVnLKBevrA99RS5wNLZ5jcWqiEon1BbmYMbr9jTMpjNIdQgiyvQYQuS
 DxWI84D24J87ovvDFX8OqhetV9jmhCgKmHvt9pJIfsaBvF06l5sk8A+IXbQnLschbIgF
 fFIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1688824233; x=1691416233;
 h=to:subject:message-id:date:from:mime-version:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=yPnpuhbkYJYZlEgF+SzMsLRW4bIhijHaJ/nctB3o3uk=;
 b=TCvFU5hMHBI2An1K76enwSp9jvooaQ6G8di7ofCW+Syo8eApQuMvGlk0xKZ9WI0oFk
 niwiumXOEuqBKZBB/SMneGJ5LUFEqL00RYn+zVASWDdYvYF4edXy1/3Ls0TxtJrDnLxV
 f0zKc9tXQ3fF3AoZY9lfxfezVQGjFjcCWSOqgFe0/LUglKofu7CriRxdSBDKVipZ8vdF
 LsonRXFiTgtLUKBMjpIEKfZK9ne/QxACPSbNKD7/HVM14ojSwiPxG25zHY9IS7gUTKc7
 jxiWOleMXqRdPffsulrJJ6AYcmTl25GGC7oEDXlgmmiXLiVSkuTrdihjun+iLQWMM89T
 0bmg==
X-Gm-Message-State: ABy/qLYUpWlluE04NlXxL2pBQNkuXxPLQAq8W2Av4ecLy4kiGMr9H+Br
 fyMUyzD/rRTmJiN5vWP5mpOrrplcVE7bX3Q7ef3sjcRMzWk=
X-Google-Smtp-Source: APBJJlHWjYBNo2dVg0xYCtOwOX0WClgBRbC6wjtaL6dIteiRA/0cpkQG4Fe75aNpqt7362U9vryVoxuH3Y7jABpGoIE=
X-Received: by 2002:a1f:6050:0:b0:47e:2477:91f8 with SMTP id
 u77-20020a1f6050000000b0047e247791f8mr4756571vkb.13.1688824232956; Sat, 08
 Jul 2023 06:50:32 -0700 (PDT)
MIME-Version: 1.0
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Sat, 8 Jul 2023 15:50:23 +0200
Message-ID: <CAEaD8JOMWWTKgaKwg95WaheiB=Ch9UkCLp=+=DLMHmUv9GoeWA@mail.gmail.com>
Subject: [PATCH] Fix 64-bit FreeBSD booting on BIOS
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="0000000000007e6f1a05fffa087c"
Received-SPF: pass client-ip=2607:f8b0:4864:20::a2f;
 envelope-from=phcoder@gmail.com; helo=mail-vk1-xa2f.google.com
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
X-List-Received-Date: Sat, 08 Jul 2023 13:50:41 -0000

--0000000000007e6f1a05fffa087c
Content-Type: multipart/alternative; boundary="0000000000007e6f1805fffa087a"

--0000000000007e6f1805fffa087a
Content-Type: text/plain; charset="UTF-8"



--0000000000007e6f1805fffa087a
Content-Type: text/html; charset="UTF-8"

<div dir="auto"></div>

--0000000000007e6f1805fffa087a--

--0000000000007e6f1a05fffa087c
Content-Type: text/x-diff; charset="US-ASCII"; 
	name="0001-relocator-Fix-incorrect-instruction-on-32-to-64-bit-.patch"
Content-Disposition: attachment; 
	filename="0001-relocator-Fix-incorrect-instruction-on-32-to-64-bit-.patch"
Content-Transfer-Encoding: base64
Content-ID: <18935c487419cd1f1ec1>
X-Attachment-Id: 18935c487419cd1f1ec1

RnJvbSA1NzcyNWI3MTk3YmJiNTk2NGFmY2JmNjEwNTQ5NTUxZTIwYzE3OWFlIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBWbGFkaW1pciBTZXJiaW5lbmtvIDxwaGNvZGVyQGdtYWlsLmNv
bT4KRGF0ZTogU2F0LCA4IEp1bCAyMDIzIDA3OjE2OjIyICswMjAwClN1YmplY3Q6IFtQQVRDSF0g
cmVsb2NhdG9yOiBGaXggaW5jb3JyZWN0IGluc3RydWN0aW9uIG9uIDMyLXRvLTY0IGJpdCBib290
CgpUaGlzIGhhcyBicm9rZW4gNjQtYml0IEZyZWVCU0Qgb24gQklPUyBzaW5jZSA4MDk0OGY1MzJk
CgpTaWduZWQtb2ZmLWJ5OiBWbGFkaW1pciBTZXJiaW5lbmtvIDxwaGNvZGVyQGdtYWlsLmNvbT4K
LS0tCiBncnViLWNvcmUvbGliL2kzODYvcmVsb2NhdG9yNjQuUyB8IDIgKy0KIDEgZmlsZSBjaGFu
Z2VkLCAxIGluc2VydGlvbigrKSwgMSBkZWxldGlvbigtKQoKZGlmZiAtLWdpdCBhL2dydWItY29y
ZS9saWIvaTM4Ni9yZWxvY2F0b3I2NC5TIGIvZ3J1Yi1jb3JlL2xpYi9pMzg2L3JlbG9jYXRvcjY0
LlMKaW5kZXggMDBiZjMxNTk5Li5jODA1MzhlN2UgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9saWIv
aTM4Ni9yZWxvY2F0b3I2NC5TCisrKyBiL2dydWItY29yZS9saWIvaTM4Ni9yZWxvY2F0b3I2NC5T
CkBAIC0xNTEsNyArMTUxLDcgQEAgVkFSSUFCTEUoZ3J1Yl9yZWxvY2F0b3I2NF9yZHgpCiAKICNp
ZiBkZWZpbmVkIChfX0FQUExFX18pIHx8ICFkZWZpbmVkIChfX3g4Nl82NF9fKQogCS5ieXRlIDB4
ZmYsIDB4MjUKLQkucXVhZCAwCisJLmxvbmcgMAogI2Vsc2UKIAlqbXAgKkxPQ0FMKGp1bXBfYWRk
cikgKCVyaXApCiAjZW5kaWYKLS0gCjIuMzkuMgoK
--0000000000007e6f1a05fffa087c--

