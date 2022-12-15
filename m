Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1p5iNC-0007Sm-5g
	for mharc-grub-devel@gnu.org; Thu, 15 Dec 2022 02:09:42 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1p5iNB-0007SU-3q
 for grub-devel@gnu.org; Thu, 15 Dec 2022 02:09:41 -0500
Received: from mail-qt1-x82f.google.com ([2607:f8b0:4864:20::82f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1p5iN9-00082g-Ep
 for grub-devel@gnu.org; Thu, 15 Dec 2022 02:09:40 -0500
Received: by mail-qt1-x82f.google.com with SMTP id z12so4499148qtv.5
 for <grub-devel@gnu.org>; Wed, 14 Dec 2022 23:09:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=Cc8z/tktWGVUFTzfEzLgVD/heKwHCkGWJPG4lkuelv4=;
 b=HOakl+GyuOWEYWe70A7vmYCDZSP0HbzI6cKi/saFev9UY972jLWAZMkrtEq9PWwqyF
 pd5zLZ6cMY1zmUW1ylaH5adFOusVV2hxTZI1+843lfyu/SXB5oxoy7yhhmnHqMMh+bkF
 c+zPcUfiZiNF5YfJjieBQKj8RSGORSktV6J9fkSVzU2d/33LXRL7QG/U3r4bv9MSbesH
 3NWEFujGrHiYaTu23wdxaxVCEzzIQDuFQuWso0WRkoGzheFNPwuAeYDSEw4tq7hc9bYF
 vlfgTEdQTHhGkHQ9FRTTJsj3mr8RVpnDjJgqvqj5gUfKNfdttD1yDulKYILZUjg20IJq
 sBng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=Cc8z/tktWGVUFTzfEzLgVD/heKwHCkGWJPG4lkuelv4=;
 b=yjf4AN6d8kPL7WkyMqzXGGLTcZ9yl6mjMpM1yWkSqB4m68H3ZJ/MuyJPeEL6xJUr0e
 2+o2I6Guum8GaDEnYBPFZxu6mWJfQBXzOv9iGaDu5PnfL2vPOSMp1zNQQIvi9rAPZdpT
 96uao/5ceqaAvJp295lPVwNkJklhL/6P7NeK6klGL5bOD+W4e8Rn+kHalMZ8xvanEBgh
 F03JMJoAOnemdGy2Ov6ZfYCSdLXvzaYC4tiwotsvgcXpVgC1gPqyRsJNod2eqSWCf6dd
 AQEbfwtbOgPj9f6bBw7Sp+ejZeLyD7wbzO0sPbn+aLyob1s5RumPsdJyXk/tPQvW7rTD
 E33Q==
X-Gm-Message-State: ANoB5plFswUVWy1HQBArN6gaMTkl23kmoPqTdp/7l1gluXRJF7ROX5OD
 nkZAtjv4bS4GvYNHvhsPBwdTDv3BME36gMDr
X-Google-Smtp-Source: AA0mqf4M/Y0gP9DHU4sqqYCpNlu578SX0i/eYGjTfhfyVzTOMOEQmHEUaiV8wIUgWQbc9P4/q6YdDA==
X-Received: by 2002:ac8:708:0:b0:3a8:1295:f96a with SMTP id
 g8-20020ac80708000000b003a81295f96amr21811424qth.7.1671088178148; 
 Wed, 14 Dec 2022 23:09:38 -0800 (PST)
Received: from crass-HP-ZBook-15-G2.lan ([37.218.244.251])
 by smtp.gmail.com with ESMTPSA id
 fy16-20020a05622a5a1000b003a7ec97c882sm3125068qtb.6.2022.12.14.23.09.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 14 Dec 2022 23:09:37 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <dkiper@net-space.pl>
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PATCH v3 04/15] gdb: Move runtime module loading into
 runtime_load_module
Date: Thu, 15 Dec 2022 01:07:39 -0600
Message-Id: <20221215070750.102591-5-development@efficientek.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20221215070750.102591-1-development@efficientek.com>
References: <20221215070750.102591-1-development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::82f;
 envelope-from=development@efficientek.com; helo=mail-qt1-x82f.google.com
X-Spam_score_int: 14
X-Spam_score: 1.4
X-Spam_bar: +
X-Spam_report: (1.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1, DKIM_VALID=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_SBL_CSS=3.335, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
X-List-Received-Date: Thu, 15 Dec 2022 07:09:41 -0000

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 grub-core/gdb_grub.in | 20 +++++++++++++-------
 1 file changed, 13 insertions(+), 7 deletions(-)

diff --git a/grub-core/gdb_grub.in b/grub-core/gdb_grub.in
index 77491816f4..61dc4644fb 100644
--- a/grub-core/gdb_grub.in
+++ b/grub-core/gdb_grub.in
@@ -70,16 +70,22 @@ document load_all_modules
 	Load debugging information for all loaded modules.
 end
 
+define runtime_load_module
+	break grub_dl_add
+	commands
+		silent
+		load_module mod
+		cont
+	end
+end
+document runtime_load_module
+	Load module symbols at runtime as they are loaded.
+end
+
 ###
 
 set confirm off
 file kernel.exec
 target remote :1234
 
-# inform when module is loaded
-break grub_dl_add
-commands
-	silent
-	load_module mod
-	cont
-end
+runtime_load_module
-- 
2.34.1


