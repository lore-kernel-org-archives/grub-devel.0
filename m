Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qES8I-0003Hz-DX
	for mharc-grub-devel@gnu.org; Wed, 28 Jun 2023 06:10:42 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qES8G-0003HQ-TD
 for grub-devel@gnu.org; Wed, 28 Jun 2023 06:10:40 -0400
Received: from mail-vk1-xa29.google.com ([2607:f8b0:4864:20::a29])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qES8F-0008AS-Dv
 for grub-devel@gnu.org; Wed, 28 Jun 2023 06:10:40 -0400
Received: by mail-vk1-xa29.google.com with SMTP id
 71dfb90a1353d-4714e9f070bso1723537e0c.0
 for <grub-devel@gnu.org>; Wed, 28 Jun 2023 03:10:39 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20221208.gappssmtp.com; s=20221208; t=1687947038;
 x=1690539038; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=DvddPKlFJHpCpD2rxXTvFzd2rhrlW1AwaA9cD6kUyAQ=;
 b=vLgvBfdQeBno054mNe/UFva6qv1hntH+ArQTN2roOQelMIA5YeTFToSYUBv36emZ7a
 5dB4xFeTNxFZFAtaSW+iQIBE3mdryB91YhqFTHS/Qu0tsIZ76U9VXihpPrvRpEl2viuV
 skZjC4axwz4s7qDbTpjIbZGawRgJWud9MMMhhCd/50/4wZYQVAaOgfbFb4FSjO8C6q23
 o7ngI3HA5Zyq/UI5NZesGq6ZXdPceam7EUXup2CdxxvfqqKy3t3vEamt6AgWzsM1N9+v
 /yWID3ruKrKoDURWR0o1XPmLuGUHuE4dtgdcDB0MkNW1jaLbx6D7SargCFXhiyMeltLa
 I4ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1687947038; x=1690539038;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=DvddPKlFJHpCpD2rxXTvFzd2rhrlW1AwaA9cD6kUyAQ=;
 b=MRT8tyEahylLwZc9XFhaHowtxtJ3kp+qEr5kPK03mG9UFsVJsxN6IjLGnGf4F4B1I5
 3F8MGuASiJFYg8u26RDVgdQeHhPzcYBqN3j0FA+Ep/JsF+g3CwiJWNtgrQ7H9BI89+Nr
 ko0iq0YsX54SKlXIpdUnpCEVaBPNwr0JfEWB3h4RLGA8jWg0QaCcNLeBWYC+ZmY3rkBh
 MrKb0+bJybjtsQoj5i/RjWPuAVAmAlVpxqwvTnKnTA69aZpJcT53ZEQU1A1qw75bt+AU
 KLhd854elBPdRvjZfvyzpuHBI20tRWE9pBdYNgW/GZsfdb8emChLqob0DyH12bDtriYc
 u7PQ==
X-Gm-Message-State: AC+VfDzpXs5OT/u77U7w5JQAOsbNFPMjgkOFOan19U31GjAyg6A2+Txp
 6CjdEsx/+1sGT/R54HpM6wYJIm+/MmBRW+n+GdEr6Q==
X-Google-Smtp-Source: ACHHUZ6eja/yA882t7fN9blKx2g5Apy4ObDusX+L7GlutxEcYUthQLa2zrVTTAtynRhBYarj/ecOrg==
X-Received: by 2002:a05:6102:3166:b0:443:80a6:bf49 with SMTP id
 l6-20020a056102316600b0044380a6bf49mr1894487vsm.17.1687947037973; 
 Wed, 28 Jun 2023 03:10:37 -0700 (PDT)
Received: from localhost.localdomain ([37.218.244.249])
 by smtp.gmail.com with ESMTPSA id
 g4-20020ab016c4000000b0078cc4e0d7e3sm1833211uaf.27.2023.06.28.03.10.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 28 Jun 2023 03:10:34 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <dkiper@net-space.pl>
Cc: Oskari Pirhonen <xxc3ncoredxx@gmail.com>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH 2/4] misc: Add space after comma in function argument list
Date: Wed, 28 Jun 2023 05:10:08 -0500
Message-Id: <2bd553e1e7bf0348cae7ab68964443876eb8f43b.1687946750.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1687946750.git.development@efficientek.com>
References: <cover.1687946750.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::a29;
 envelope-from=development@efficientek.com; helo=mail-vk1-xa29.google.com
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
X-List-Received-Date: Wed, 28 Jun 2023 10:10:41 -0000

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 grub-core/kern/misc.c | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/grub-core/kern/misc.c b/grub-core/kern/misc.c
index 739cc56691a1..2890aad49fa7 100644
--- a/grub-core/kern/misc.c
+++ b/grub-core/kern/misc.c
@@ -1004,7 +1004,7 @@ grub_vsnprintf_real (char *str, grub_size_t max_len, const char *fmt0,
 
       if (c != '%')
 	{
-	  write_char (str, &count, max_len,c);
+	  write_char (str, &count, max_len, c);
 	  continue;
 	}
 
@@ -1052,7 +1052,7 @@ grub_vsnprintf_real (char *str, grub_size_t max_len, const char *fmt0,
 
       if (c == '%')
 	{
-	  write_char (str, &count, max_len,c);
+	  write_char (str, &count, max_len, c);
 	  n--;
 	  continue;
 	}
@@ -1102,7 +1102,7 @@ grub_vsnprintf_real (char *str, grub_size_t max_len, const char *fmt0,
 	  break;
 
 	case 'c':
-	  write_char (str, &count, max_len,curarg & 0xff);
+	  write_char (str, &count, max_len, curarg & 0xff);
 	  break;
 
 	case 'C':
@@ -1138,10 +1138,10 @@ grub_vsnprintf_real (char *str, grub_size_t max_len, const char *fmt0,
 		mask = 0;
 	      }
 
-	    write_char (str, &count, max_len,mask | (code >> shift));
+	    write_char (str, &count, max_len, mask | (code >> shift));
 
 	    for (shift -= 6; shift >= 0; shift -= 6)
-	      write_char (str, &count, max_len,0x80 | (0x3f & (code >> shift)));
+	      write_char (str, &count, max_len, 0x80 | (0x3f & (code >> shift)));
 	  }
 	  break;
 
@@ -1162,7 +1162,7 @@ grub_vsnprintf_real (char *str, grub_size_t max_len, const char *fmt0,
 		write_char (str, &count, max_len, zerofill);
 
 	    for (i = 0; i < len; i++)
-	      write_char (str, &count, max_len,*p++);
+	      write_char (str, &count, max_len, *p++);
 
 	    if (rightfill)
 	      while (fill--)
@@ -1172,7 +1172,7 @@ grub_vsnprintf_real (char *str, grub_size_t max_len, const char *fmt0,
 	  break;
 
 	default:
-	  write_char (str, &count, max_len,c);
+	  write_char (str, &count, max_len, c);
 	  break;
 	}
     }
-- 
2.34.1


