Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nGcXH-00046c-LI
	for mharc-grub-devel@gnu.org; Sun, 06 Feb 2022 03:04:40 -0500
Received: from eggs.gnu.org ([209.51.188.92]:32940)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nGcX8-00044o-Rr
 for grub-devel@gnu.org; Sun, 06 Feb 2022 03:04:32 -0500
Received: from [2607:f8b0:4864:20::72f] (port=42796
 helo=mail-qk1-x72f.google.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nGcX6-0008Hu-2F
 for grub-devel@gnu.org; Sun, 06 Feb 2022 03:04:29 -0500
Received: by mail-qk1-x72f.google.com with SMTP id m25so8514810qka.9
 for <grub-devel@gnu.org>; Sun, 06 Feb 2022 00:04:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=oGtazm5o4c8U9ATLI3z4N3cW/lspzC7PEfumf4uIgs4=;
 b=0Q5/Afw+//W4+rFKDKnzYOxjvKJOvMQ2BpiDEMrToKxl335AEZ8lYDZi3UFoECCj+J
 m39J95XBROGGiBeHm1JDG68Osof/5sf4JtFTUMYJX3lNGkY6L3pN1Fm+IiM/4K9CkNsG
 4SpcGvLUbrLZTZ38Q7FL6Bgo00QY1xkIujd3AHfZXakYh6hPeuy0FDN/PG/PjnQxKh82
 HO7XExnUAgG5R9z991qZxBr3yO+4ITx2j89m8berMKEV+qvAR2uJRMDgKo55nP8V5Qwv
 yWvs1IlLcbsKod5JuHulVoikwN0QBM98q5JyVHTitJdrnAaJEvjV8tjFlmW1/YYErhMz
 7cKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=oGtazm5o4c8U9ATLI3z4N3cW/lspzC7PEfumf4uIgs4=;
 b=XggV8qEMKmr4Wiu2b9hs6kfgGKYLjQ8Ar9wePX45XIcurl9+GVI2baKDzCbfUHZ/Ed
 L2HWOpLGogMycjpnEIqyiWh4dDEws/cFFWIU4NUb/fo2qt+9JMyIUl2WRJKxlooEcbp4
 8OFzpBodiV3xxmqf1ZRw5Q9LWQSs383zrD0s7UZeZ4leSSIAM5D4fTRVnfM97OR4boS+
 LjT638Kriavn9MAJWFaWTgHZWoVLhwvIR8JHwFFeiwmPN30ycIkcjro+iXuAwflDTh/F
 soUfJxjR2q2KfyNr2wdKdhtp909xufVTXNnS5uFJvb/CQ78GqeLpvGjd5OQISumzhGRE
 WXCQ==
X-Gm-Message-State: AOAM5310QAqrDPWYyg1zt5xWpVZ6GlyHYSc5e+k/MzMVF7xntExJRlHp
 QZ3VoicpLPksp3sZDIXhKxYu6g==
X-Google-Smtp-Source: ABdhPJxKd/wQUsF55TmJJuul5PTSMviUTLtrwBRzZxkPTBCn3dJp3MK9gNJevn6deSjB6oYTszw6mQ==
X-Received: by 2002:a05:620a:ecb:: with SMTP id
 x11mr3543906qkm.399.1644134667121; 
 Sun, 06 Feb 2022 00:04:27 -0800 (PST)
Received: from localhost.localdomain (garza.riseup.net. [198.252.153.109])
 by smtp.gmail.com with ESMTPSA id y2sm3549666qke.33.2022.02.06.00.04.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Feb 2022 00:04:26 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <dkiper@net-space.pl>,
	grub-devel@gnu.org
Cc: Glenn Washburn <development@efficientek.com>,
 Daniel Kiper <daniel.kiper@oracle.com>
Subject: [PATCH 2/5] tests: Skip pata_test on i386-efi
Date: Sun,  6 Feb 2022 02:02:41 -0600
Message-Id: <53df676e701737d8512eb50778df232a4d2dfeec.1644134385.git.development@efficientek.com>
X-Mailer: git-send-email 2.27.0
In-Reply-To: <cover.1644134385.git.development@efficientek.com>
References: <cover.1644134385.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Host-Lookup-Failed: Reverse DNS lookup failed for 2607:f8b0:4864:20::72f
 (failed)
Received-SPF: pass client-ip=2607:f8b0:4864:20::72f;
 envelope-from=development@efficientek.com; helo=mail-qk1-x72f.google.com
X-Spam_score_int: -10
X-Spam_score: -1.1
X-Spam_bar: -
X-Spam_report: (-1.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, PDS_HP_HELO_NORDNS=0.001, RCVD_IN_DNSWL_NONE=-0.0001,
 RDNS_NONE=0.793, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=no autolearn_force=no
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
X-List-Received-Date: Sun, 06 Feb 2022 08:04:36 -0000

In comparison to other i386 targets, on i386-efi the Q35 QEMU machine type
is used to do the testing to be able to make use of the EFI firmware in
QEMU. On the Q35 machine type there is no way to use ATA to communicate with
an IDE, only AHCI.

Signed-off-by: Glenn Washburn <development@efficientek.com>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 tests/pata_test.in | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/tests/pata_test.in b/tests/pata_test.in
index 27dccec19..31144a8fd 100644
--- a/tests/pata_test.in
+++ b/tests/pata_test.in
@@ -29,6 +29,9 @@ case "${grub_modinfo_target_cpu}-${grub_modinfo_platform}" in
     # PLATFORM: no ATA on ARC platforms (they use SCSI)
     *-arc)
 	exit 77;;
+    # QEMU: no ATA on Q35 machine type (they use AHCI)
+    i386-efi)
+	exit 77;;
     # FIXME: No native drivers are available for those
     powerpc-ieee1275 | sparc64-ieee1275 | arm*-efi)
 	exit 77;;
-- 
2.27.0


