Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1noz0Z-0005mH-Tn
	for mharc-grub-devel@gnu.org; Wed, 11 May 2022 22:56:55 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:36284)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1noz0X-0005jh-Re
 for grub-devel@gnu.org; Wed, 11 May 2022 22:56:54 -0400
Received: from mail-vs1-xe2a.google.com ([2607:f8b0:4864:20::e2a]:47098)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1noz0W-0008Ga-7e
 for grub-devel@gnu.org; Wed, 11 May 2022 22:56:53 -0400
Received: by mail-vs1-xe2a.google.com with SMTP id z144so3822169vsz.13
 for <grub-devel@gnu.org>; Wed, 11 May 2022 19:56:51 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=hSRrPgYURP7sNQ9WxUdIJq+4qQS9FwK8g5pu5CSoruM=;
 b=L8jibloK/C1dO0JR3avVVmKXKenq1oYWIA9wdNsgUlCtzVFm97ncReUk14jj7y35Nc
 LTdpZdfIyzNqo0zCt9K5wAcMAnrvATuK5g+Ch/EzM6721IctXY3i5hMhaylKX72/Z24q
 6g4+PEmejmsVoNd3d+KKoUX1Jp1d8tBO6Ph5+kaDE9+LvmvSJ+Q10YlcLhZcYfILoFDB
 7zssf89pfTpqcTVCB/Pm7eHPZHN52Eos6nwP6TAfKlWza3PybjSdpyMfp+NhMX9BP48F
 9K22jozDbVRQ8NCugcw6MFGAfNV6+juXqV3Zw1vXuRzDT7O8qX4K+PzHY8iL/mZLHpOR
 hyiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=hSRrPgYURP7sNQ9WxUdIJq+4qQS9FwK8g5pu5CSoruM=;
 b=Ubat0sgIRdlqpZfJgORmUP18IyaCGp3QFJoFYVh46CZk284wl4Njn8cmZW6n+evMXR
 p23C+D2+6VaQw4Rg/Xhcyg41d/jJThLywWotiZRbo48ADt7oHd7mde+SOTrXnUh93WJH
 tE0IFZW3HtcUBMpDfqcpWEm11HIxwba4j5YYPiv7CbsTtNocEXL7F/+LKTFbWkqqsbYS
 5bFQeOTdWy5ttSxw3n6mxCx4dH9UeRyb4qGl9QfR3i7iEyeLlDyM/KPWlPImXOci1Dlw
 Dkp6vKEglWzbGW6EJvG4cpJyM5rgZHHbV7y0jQasqWF/KmtZ6K7TjoPmk+UTXKRQyGV+
 L9gA==
X-Gm-Message-State: AOAM530xBRpBJd19DnrjVV/jqoVSHLDO8qqRLhiq/aiQkbDvThO2GZBQ
 U22lf/+KXr/SPSJbE5OuZVMQ/VmnvHAjfaFR
X-Google-Smtp-Source: ABdhPJzcuk1QL9spN+gORY7PSNWpD4gnpjbyKsngT5nZJFDbKCtwtZopwWUxvG1GsPHxI64Mxu00qg==
X-Received: by 2002:a67:eec9:0:b0:324:c32c:dbdd with SMTP id
 o9-20020a67eec9000000b00324c32cdbddmr14966385vsp.33.1652324211102; 
 Wed, 11 May 2022 19:56:51 -0700 (PDT)
Received: from localhost.localdomain ([37.218.244.249])
 by smtp.gmail.com with ESMTPSA id
 m7-20020a05612210e700b0034e6f1fd05esm490769vko.40.2022.05.11.19.56.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 11 May 2022 19:56:50 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <dkiper@net-space.pl>
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PATCH 4/7] docs: Markup loader commands with @command tag
Date: Wed, 11 May 2022 21:56:21 -0500
Message-Id: <967c51433ea3634471c90aecc901099ae3ffbbe5.1652323528.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1652323528.git.development@efficientek.com>
References: <cover.1652323528.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::e2a;
 envelope-from=development@efficientek.com; helo=mail-vs1-xe2a.google.com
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
X-List-Received-Date: Thu, 12 May 2022 02:56:54 -0000

Also, add period to terminate sentence.

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 docs/grub.texi | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/docs/grub.texi b/docs/grub.texi
index e003be7ca..d96f08722 100644
--- a/docs/grub.texi
+++ b/docs/grub.texi
@@ -1005,13 +1005,14 @@ kopenbsd payload this is disabled by default. Aditionally behaviour of
 initial ramdisk depends on command line options. Several distributors provide
 the image for this purpose or it's integrated in their standard ramdisk and
 activated by special option. Consult your kernel and distribution manual for
-more details. Other loaders like appleloader, chainloader (BIOS, EFI, coreboot),
-freedos, ntldr and plan9 provide no possibility of loading initial ramdisk and
+more details. Other loaders like @command{appleloader}, @command{chainloader}
+(BIOS, EFI, coreboot), @command{freedos}, @command{ntldr}, @command{plan9}
+and @command{truecrypt} provide no possibility of loading initial ramdisk and
 as far as author is aware the payloads in question don't support either initial
 ramdisk or discovering loopback boot in other way and as such not bootable this
 way. Please consider alternative boot methods like copying all files
 from the image to actual partition. Consult your OS documentation for
-more details
+more details.
 
 @node LVM cache booting
 @section Booting from LVM cache logical volume
-- 
2.34.1


