Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1iPSIN-000822-I3
	for mharc-grub-devel@gnu.org; Tue, 29 Oct 2019 10:16:27 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:60390)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <javierm@redhat.com>) id 1iPSIK-0007y4-Rt
 for grub-devel@gnu.org; Tue, 29 Oct 2019 10:16:25 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <javierm@redhat.com>) id 1iPSIJ-00012b-Kb
 for grub-devel@gnu.org; Tue, 29 Oct 2019 10:16:24 -0400
Received: from mx1.redhat.com ([209.132.183.28]:57804)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <javierm@redhat.com>) id 1iPSIJ-00011z-Ay
 for grub-devel@gnu.org; Tue, 29 Oct 2019 10:16:23 -0400
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71])
 (using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
 (No client certificate requested)
 by mx1.redhat.com (Postfix) with ESMTPS id 63CA885550
 for <grub-devel@gnu.org>; Tue, 29 Oct 2019 14:16:22 +0000 (UTC)
Received: by mail-wm1-f71.google.com with SMTP id k9so938268wmb.0
 for <grub-devel@gnu.org>; Tue, 29 Oct 2019 07:16:22 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=SmmEsncejetbX1yFFqBvE70vQQ+zL4em6FELp8adcbo=;
 b=s9qXRS5PEgnap+ZJwMRjOpWaUCjpnohUVg1KkmgxkQ15RaYZxUKUuDH95jKsieAZH9
 PF7DaZIYWXKT0xoplE+tx4pVHmg+zBw6VKUgwc1gTZG9AU/C+wbQpl2VB7lPJHeOUXsa
 lXxNBLOHTOrtOLEZpLTlwT7xwKKTWv+o7crMpXqC3MbY/j1XY6sNjWmJhyk4AI0P0bPj
 qnBpF9wQx7awpmoVLmyBg+iegg6eyOGRVATZIzPXU1gehakrQwEww6Et8S6Q6oKqNfCd
 qr/SVebu7lFxrI/C85VxuijT7HGNog0pVPbwYQkkfs32KobtBZXwrQ6f/XbKwByERd90
 6Dhw==
X-Gm-Message-State: APjAAAUV+H6k8gxtUPghcr6k28MKqPd1P8S2sKub+CFbA04O1G1NvJcP
 DFO57QL/lbcd7nQOZC+osF5QVGJ36tQrkg/H3Sudk/te6bTbWYg00QDLR4tRZG/md5j03ArW6lZ
 Dx3JtVvgdlCA=
X-Received: by 2002:a05:600c:c7:: with SMTP id
 u7mr4489941wmm.141.1572358580658; 
 Tue, 29 Oct 2019 07:16:20 -0700 (PDT)
X-Google-Smtp-Source: APXvYqyKrAobohyw79NCTZd6m/p2woBwi6zmC6EuMXJYaBklmyMecLFY5pZ9WPeuU16tY6O12h6aMg==
X-Received: by 2002:a05:600c:c7:: with SMTP id
 u7mr4489920wmm.141.1572358580440; 
 Tue, 29 Oct 2019 07:16:20 -0700 (PDT)
Received: from minerva.redhat.com ([90.168.169.92])
 by smtp.gmail.com with ESMTPSA id s17sm2965808wmh.3.2019.10.29.07.16.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Oct 2019 07:16:19 -0700 (PDT)
From: Javier Martinez Canillas <javierm@redhat.com>
To: grub-devel@gnu.org
Cc: Vladimir Serbinenko <phcoder@gmail.com>,
 Daniel Kiper <daniel.kiper@oracle.com>,
 Paulo Flabiano Smorigo <pfsmorigo@br.ibm.com>,
 Javier Martinez Canillas <javierm@redhat.com>
Subject: [PATCH v5 1/5] Add %X option to printf functions
Date: Tue, 29 Oct 2019 15:16:08 +0100
Message-Id: <20191029141612.29488-2-javierm@redhat.com>
X-Mailer: git-send-email 2.21.0
In-Reply-To: <20191029141612.29488-1-javierm@redhat.com>
References: <20191029141612.29488-1-javierm@redhat.com>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
 [fuzzy]
X-Received-From: 209.132.183.28
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 29 Oct 2019 14:16:26 -0000

From: Paulo Flabiano Smorigo <pfsmorigo@br.ibm.com>

The printf(3) function has support for the %X format specifier, to output
an unsigned hexadecimal integer in uppercase.

This can be achived in GRUB using the %x format specifier in grub_printf(=
)
and calling grub_toupper(), but it is more convenient if there is support
for %X in grub_printf().

Signed-off-by: Paulo Flabiano Smorigo <pfsmorigo@br.ibm.com>
Signed-off-by: Javier Martinez Canillas <javierm@redhat.com>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

---

Changes in v5: None
Changes in v4: None
Changes in v3: None
Changes in v2:
- Put patch that adds the %X format specifier first in the series.

 grub-core/kern/misc.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git grub-core/kern/misc.c grub-core/kern/misc.c
index 3b633d51f4c..76e7fb22872 100644
--- grub-core/kern/misc.c
+++ grub-core/kern/misc.c
@@ -588,7 +588,7 @@ grub_divmod64 (grub_uint64_t n, grub_uint64_t d, grub=
_uint64_t *r)
 static inline char *
 grub_lltoa (char *str, int c, unsigned long long n)
 {
-  unsigned base =3D (c =3D=3D 'x') ? 16 : 10;
+  unsigned base =3D ((c =3D=3D 'x') || (c =3D=3D 'X')) ? 16 : 10;
   char *p;
=20
   if ((long long) n < 0 && c =3D=3D 'd')
@@ -603,7 +603,7 @@ grub_lltoa (char *str, int c, unsigned long long n)
     do
       {
 	unsigned d =3D (unsigned) (n & 0xf);
-	*p++ =3D (d > 9) ? d + 'a' - 10 : d + '0';
+	*p++ =3D (d > 9) ? d + ((c =3D=3D 'x') ? 'a' : 'A') - 10 : d + '0';
       }
     while (n >>=3D 4);
   else
@@ -676,6 +676,7 @@ parse_printf_args (const char *fmt0, struct printf_ar=
gs *args,
 	{
 	case 'p':
 	case 'x':
+	case 'X':
 	case 'u':
 	case 'd':
 	case 'c':
@@ -762,6 +763,7 @@ parse_printf_args (const char *fmt0, struct printf_ar=
gs *args,
       switch (c)
 	{
 	case 'x':
+	case 'X':
 	case 'u':
 	  args->ptr[curn].type =3D UNSIGNED_INT + longfmt;
 	  break;
@@ -900,6 +902,7 @@ grub_vsnprintf_real (char *str, grub_size_t max_len, =
const char *fmt0,
 	  c =3D 'x';
 	  /* Fall through. */
 	case 'x':
+	case 'X':
 	case 'u':
 	case 'd':
 	  {
--=20
2.21.0


