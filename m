Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qEPlP-0003Ii-2H
	for mharc-grub-devel@gnu.org; Wed, 28 Jun 2023 03:38:55 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qEPlN-0003ID-4Q
 for grub-devel@gnu.org; Wed, 28 Jun 2023 03:38:53 -0400
Received: from mail-vk1-xa36.google.com ([2607:f8b0:4864:20::a36])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qEPlL-0002Lz-Ea
 for grub-devel@gnu.org; Wed, 28 Jun 2023 03:38:52 -0400
Received: by mail-vk1-xa36.google.com with SMTP id
 71dfb90a1353d-4717a29e19bso2172335e0c.3
 for <grub-devel@gnu.org>; Wed, 28 Jun 2023 00:38:51 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20221208.gappssmtp.com; s=20221208; t=1687937929;
 x=1690529929; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=xGEdwnL6c9C/+AlUZ4IhmKf2HNYpwPI0jSGEX+eTN+g=;
 b=UEP+RsbWTsa+IlOeonq54UBKnbNDIAjrsTPAjNrcM6jLto1HL44PQLrFu2BBYeDSvM
 JyIvmL1SyRxQNw5lOW+KHutKu0H11GXSqmJIatESye5E78ffkh9Jfc3TVElNhZU4L8uG
 WUAllUNLsUee5ltrtgR6ux0AppSBIkfai1tfgb9SQBgyU0dthYaZOBDReWoyMB+KNTk+
 52J8pz6A88AFp6RPWncvl0ULQDtePRXhGX75T8DxF3F/cShLveZSqoWo6krYuw5Uo9w2
 5edT1lQieuuIYjAVL9dAzLe9vaBpVwPq3qNTQClMF5WpBkujNDd8k6EJj682SdZDW4PX
 W1Ug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1687937929; x=1690529929;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=xGEdwnL6c9C/+AlUZ4IhmKf2HNYpwPI0jSGEX+eTN+g=;
 b=Fir+J5Pe+Z+0sc2YS69jU9mcHeBNIbTNEcuQMllaz7itNTnWKoywYPFDiKK2rq+Crh
 /c7reixPNeVJZn/ZXN7P+92/xNngwmOm2MC6D7oQ/Y6AUfJhQzBdXRkHH0enX5JHUIXl
 KQyQxPX8hEohB6jXvC/z+iXS7Hgr5Q/cybpKC1HgsqDHJQXbgpeziZ+b2OLdOFC+AbiD
 Gx8OdrkQwXfU5Y4e2u5j0JI8HnORcMENawrA5XZx6JtSQWamhWI3DP0u0Zs7tWkKOUHX
 ljGqEOgc5fe8sNxi+h0T4nND0qVTnyoe1PsQpgYNyViqgbuvb0VHP/ZS4E642gph7BES
 8Teg==
X-Gm-Message-State: AC+VfDyYPe11qCaI2+yS/O0MJH9h6tKdCo7thnLLOR6aEP/IaV1o2nmz
 gYtWokeX4McCDFN5CHuS469LxLinkef9XpBgpohLGQ==
X-Google-Smtp-Source: ACHHUZ5TLE50tVVm6uawwMLyPehSdQXajVYMDIAbPpebyngnuB2sfi7SMNyArfFuO5NuOG6I7MwByQ==
X-Received: by 2002:a1f:5c08:0:b0:457:d0f:37bf with SMTP id
 q8-20020a1f5c08000000b004570d0f37bfmr16381027vkb.16.1687937929535; 
 Wed, 28 Jun 2023 00:38:49 -0700 (PDT)
Received: from localhost.localdomain ([37.218.244.249])
 by smtp.gmail.com with ESMTPSA id
 t126-20020a1f7884000000b00456bc456eaasm1860329vkc.8.2023.06.28.00.38.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 28 Jun 2023 00:38:48 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <dkiper@net-space.pl>
Cc: Gary Lin <glin@suse.com>,
	Glenn Washburn <development@efficientek.com>
Subject: [PATCH 1/3] misc: Support octal printf format code
Date: Wed, 28 Jun 2023 02:38:22 -0500
Message-Id: <5b104e48886087330007fd835a29450c3d3cc03b.1687937299.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1687937299.git.development@efficientek.com>
References: <cover.1687937299.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::a36;
 envelope-from=development@efficientek.com; helo=mail-vk1-xa36.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Wed, 28 Jun 2023 07:38:53 -0000

Also add parenthesis to nested terciary operator to improve clarity.

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 grub-core/kern/misc.c | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/grub-core/kern/misc.c b/grub-core/kern/misc.c
index 977535282a33..739cc56691a1 100644
--- a/grub-core/kern/misc.c
+++ b/grub-core/kern/misc.c
@@ -666,7 +666,7 @@ grub_divmod64 (grub_uint64_t n, grub_uint64_t d, grub_uint64_t *r)
 static inline char *
 grub_lltoa (char *str, int c, unsigned long long n)
 {
-  unsigned base = ((c == 'x') || (c == 'X')) ? 16 : 10;
+  unsigned base = ((c == 'x') || (c == 'X')) ? 16 : ((c == 'o') ? 8 : 10);
   char *p;
 
   if ((long long) n < 0 && c == 'd')
@@ -681,9 +681,15 @@ grub_lltoa (char *str, int c, unsigned long long n)
     do
       {
 	unsigned d = (unsigned) (n & 0xf);
-	*p++ = (d > 9) ? d + ((c == 'x') ? 'a' : 'A') - 10 : d + '0';
+	*p++ = (d > 9) ? (d + ((c == 'x') ? 'a' : 'A') - 10) : d + '0';
       }
     while (n >>= 4);
+  else if (base == 8)
+    do
+      {
+	*p++ = ((unsigned) (n & 0x7)) + '0';
+      }
+    while (n >>= 3);
   else
     /* BASE == 10 */
     do
@@ -782,6 +788,7 @@ parse_printf_arg_fmt (const char *fmt0, struct printf_args *args,
 	case 'X':
 	case 'u':
 	case 'd':
+	case 'o':
 	case 'c':
 	case 'C':
 	case 's':
@@ -880,6 +887,7 @@ parse_printf_arg_fmt (const char *fmt0, struct printf_args *args,
 	{
 	case 'x':
 	case 'X':
+	case 'o':
 	case 'u':
 	  args->ptr[curn].type = UNSIGNED_INT + longfmt;
 	  break;
@@ -1089,6 +1097,7 @@ grub_vsnprintf_real (char *str, grub_size_t max_len, const char *fmt0,
 	case 'X':
 	case 'u':
 	case 'd':
+	case 'o':
 	  write_number (str, &count, max_len, format1, rightfill, zerofill, c, curarg);
 	  break;
 
-- 
2.34.1


