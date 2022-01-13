Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1n7rHl-00067e-Ob
	for mharc-grub-devel@gnu.org; Wed, 12 Jan 2022 23:00:26 -0500
Received: from eggs.gnu.org ([209.51.188.92]:40046)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1n7rHb-00066s-Fd
 for grub-devel@gnu.org; Wed, 12 Jan 2022 23:00:15 -0500
Received: from [2607:f8b0:4864:20::833] (port=37753
 helo=mail-qt1-x833.google.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1n7rHa-0001el-0q
 for grub-devel@gnu.org; Wed, 12 Jan 2022 23:00:15 -0500
Received: by mail-qt1-x833.google.com with SMTP id g21so5488856qtk.4
 for <grub-devel@gnu.org>; Wed, 12 Jan 2022 20:00:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=h8gr5dCz2nN2U8c61pZwDQcFyTN+ibEFK0lS2OE3t70=;
 b=oFADZqfYEqiNQqvm1kkA6i9fXWuBdFzMV2gkTuXPZAknCR0E6LC+k1F7D/K36ZFpyS
 S7sI1+H2WPDuHMTIvoQSYj9vZgdFEAOSPrGlf6W5nHMcpyjeK6bwRvUyVaPLtH7gUv38
 CI/eBtzEHWer1vWwDTTk+UCWFEDTENB66mnpSH+creamDTz119R56yE6o0LvTN6UyYk4
 gVcPr8Cgp5DCmlIY223+MzNLbXF93ua/sxP+IC/rkOS83WILU9f04J0YuWPHfrJOvu+3
 t0ds3SkmYX0oLHoF/oPLc4BbicrkGr6JNdIqczIgqtI22SNaiDLOsUonbGjUeZIVHYa3
 7HCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=h8gr5dCz2nN2U8c61pZwDQcFyTN+ibEFK0lS2OE3t70=;
 b=GdJls5HgvGPQDCc6Bklhxa8hUZXc4KP1UeQUmPCoUQGRMSJSh2zrS9dxRFp7qZxcPb
 REoiWSwfDR5P1z0fKoUs977wRaER0lTJw5nH3/v9BILPZIQf/KiA+tHj/Di+f99mb3PA
 A5PtYewcOZKMF4FcL370reJ86p8AMxvpDLGX9WH1NuZsP3R2o3Zldll/sukcqVezxPoG
 z+03ej+e6FO9mlm6WwVIdNtqFQeOXL2khXUOdMpeiuTGaqvvyJuyd3+3YfEm+zTVGj28
 MyTep2bFPDJVmwe0sN8aj8NP1vLeGLXo9IQ4XIQkoikSlTjS/IITHdglLIBenUUfvH9R
 7l8g==
X-Gm-Message-State: AOAM532f6sOshaQ//d+NEEarOKq/JB6KW96YJV8uBnZGvWsYW+YOzKVH
 ZRjt2AH3f9zQddTiCvj1Pns978vQyAH4Cw==
X-Google-Smtp-Source: ABdhPJx/FVJJmBGZP+umqnIsg5rTePUIl4hTVwbco0ydlUthL4IfcuiRjHfjOyGQKYFepLguc+PvMg==
X-Received: by 2002:ac8:5a50:: with SMTP id o16mr2234163qta.202.1642046413020; 
 Wed, 12 Jan 2022 20:00:13 -0800 (PST)
Received: from localhost.localdomain ([37.218.244.251])
 by smtp.gmail.com with ESMTPSA id 94sm1100138qtf.87.2022.01.12.20.00.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 12 Jan 2022 20:00:12 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <dkiper@net-space.pl>,
	grub-devel@gnu.org
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PATCH 1/5] tests: Do not remove image file on error in pata_test
Date: Wed, 12 Jan 2022 21:59:39 -0600
Message-Id: <24b2a4bfd32a6ccba5b3fea57869110b64fc6a0a.1642046227.git.development@efficientek.com>
X-Mailer: git-send-email 2.27.0
In-Reply-To: <cover.1642046227.git.development@efficientek.com>
References: <cover.1642046227.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Host-Lookup-Failed: Reverse DNS lookup failed for 2607:f8b0:4864:20::833
 (failed)
Received-SPF: pass client-ip=2607:f8b0:4864:20::833;
 envelope-from=development@efficientek.com; helo=mail-qt1-x833.google.com
X-Spam_score_int: -10
X-Spam_score: -1.1
X-Spam_bar: -
X-Spam_report: (-1.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, RDNS_NONE=0.793,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
X-List-Received-Date: Thu, 13 Jan 2022 04:00:15 -0000

The image file can be useful in debugging an issue when the test fails.

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 tests/pata_test.in | 1 -
 1 file changed, 1 deletion(-)

diff --git a/tests/pata_test.in b/tests/pata_test.in
index 4fee0b0fb..27dccec19 100644
--- a/tests/pata_test.in
+++ b/tests/pata_test.in
@@ -47,7 +47,6 @@ tar cf "$imgfile" "$outfile"
 
 v=$(echo "nativedisk; source '($indisk)/$outfile';" | "${grubshell}" --qemu-opts="-$disk $imgfile")
 if [ "$v" != "Hello World" ]; then
-   rm "$imgfile"
    rm "$outfile"
    exit 1
 fi
-- 
2.27.0


