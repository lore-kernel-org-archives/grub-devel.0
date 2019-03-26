Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1h8moL-0004Yv-Up
	for mharc-grub-devel@gnu.org; Tue, 26 Mar 2019 10:12:18 -0400
Received: from eggs.gnu.org ([209.51.188.92]:56792)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1h8moH-0004WJ-4q
	for grub-devel@gnu.org; Tue, 26 Mar 2019 10:12:14 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1h8moF-0005pZ-5C
	for grub-devel@gnu.org; Tue, 26 Mar 2019 10:12:13 -0400
Received: from mail-ed1-x544.google.com ([2a00:1450:4864:20::544]:43804)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1h8moD-0005m6-1i
	for grub-devel@gnu.org; Tue, 26 Mar 2019 10:12:09 -0400
Received: by mail-ed1-x544.google.com with SMTP id d26so10866769ede.10
	for <grub-devel@gnu.org>; Tue, 26 Mar 2019 07:12:03 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:from:date:message-id:subject:to;
	bh=LZTOwuxxuEXSW5lMSyy9THLqNdW86ZEVpF6mLdgVzDg=;
	b=NweZr1Yp38i4aw751ZZ6JkLNipj6/PgkG6YCGKIN29jsGHwsnO7btnd/APv374AlaD
	VdKU96TsnHRHwRsVCqf6lMC2Wlc/GGrcK0yZI5cWLLx6O6jlo4IHudwIu6UpSUOSKFqp
	2/QpZCuEjn6IYPiShrsDNlS+lYv4pBJYesDquu/PPRioCtPlerI/DECr4YxsCq4x/esK
	z67wJTiJn3nxxWtGzwqVTKywvMd60lHFoN/S2fqH3j6wcEfNWls/SlqUj1CvnrEWzGQR
	IfsWYsP4OG0ZJqt5lYl5bFplsJd54LHVUQKu8kwzeRXX5RVn9EW8t9EnzPj1CtdQleNe
	Xy6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:from:date:message-id:subject:to;
	bh=LZTOwuxxuEXSW5lMSyy9THLqNdW86ZEVpF6mLdgVzDg=;
	b=A7OVbxiRGEZO1Md/uhCdWIkXWeaSPHmjGS/LSX56UpBIzem9v9R55712ysQOrOG6X3
	2m+EIZb3KUWuYLMx7rwFOsWXoJc3OGI+jRpGfZJr4UJw1T7mL3d4VPypg4c8buCthS/F
	VGPK8uJ3w173Y7MQx4eHKIhqL3QALIaXK2/aJzp4xli3PtG3Jv1XC4sAidP1vD6e4UXz
	KJr85eC2sstjz1SfIDx92CszwfZoe3p5KrZa6R3MK3cjfJ6Ygw8doDCJIuMkJch2Aj7E
	4/Ppl3y88fsRe98H6zpj1rQkxcHR3mNzPaKAyNl/4ONX3qpSf6rInorZcKSkbfVvd3BM
	J4hg==
X-Gm-Message-State: APjAAAUzBwANXiSHhMbx8GVyZGSfs1yu6wwRAYB6awjfSq4aVocDDXpa
	KwmdTlhJWcaNYpxKZJfkwIGvahW22gqbYQMq5TF/A1bJ9qwNpQ==
X-Google-Smtp-Source: APXvYqz/oNqv2QoAuQ+12VPIzySY3KZijGAGICQM6UQH7CLEC5UpqLmPNEm+cY7qnCjQ+Xh+lm39Ar9jOSq6onnlxRw=
X-Received: by 2002:a50:8977:: with SMTP id f52mr20303336edf.78.1553609522571; 
	Tue, 26 Mar 2019 07:12:02 -0700 (PDT)
MIME-Version: 1.0
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Tue, 26 Mar 2019 15:11:50 +0100
Message-ID: <CAEaD8JO7HzreZvTV31p+oJK-JTzss6e272OW5UMrzRF0TUbEeA@mail.gmail.com>
Subject: [PATCH] A workaround for clang problem assembling startup_raw.S
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset="UTF-8"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:4864:20::544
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
X-List-Received-Date: Tue, 26 Mar 2019 14:12:14 -0000

From 5f64575630d30cba24f3c57a865d8f4b094690b7 Mon Sep 17 00:00:00 2001
From: Vladimir Serbinenko <phcoder@google.com>
Date: Tue, 26 Mar 2019 14:56:59 +0100
Subject: [PATCH] A workaround for clang problem assembling startup_raw.S

Signed-off-by: Vladimir Serbinenko <phcoder@google.com>
---
 grub-core/boot/i386/pc/startup_raw.S | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/grub-core/boot/i386/pc/startup_raw.S
b/grub-core/boot/i386/pc/startup_raw.S
index 8bce7985c..28974821e 100644
--- a/grub-core/boot/i386/pc/startup_raw.S
+++ b/grub-core/boot/i386/pc/startup_raw.S
@@ -118,7 +118,16 @@ LOCAL (codestart):

 #include "../../../kern/i386/realmode.S"

+/*
+ *
+ * This is a workaround for clang adding a section containing only .addrsig
+ * Since clang itself is unable to assemble this pseudo-opcode, just replace
+ * it with .text
+ *
+ */
+#define addrsig text
 #include <rs_decoder.h>
+#undef addrsig

  .text

-- 
2.11.0


-- 
Regards
Vladimir 'phcoder' Serbinenko

