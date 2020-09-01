Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kCyac-0006U2-R9
	for mharc-grub-devel@gnu.org; Tue, 01 Sep 2020 01:12:14 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:33806)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <florian.laroche@googlemail.com>)
 id 1kCyab-0006TN-57
 for grub-devel@gnu.org; Tue, 01 Sep 2020 01:12:13 -0400
Received: from mail-wr1-x42c.google.com ([2a00:1450:4864:20::42c]:41219)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <florian.laroche@googlemail.com>)
 id 1kCyaZ-0001yi-MA
 for grub-devel@gnu.org; Tue, 01 Sep 2020 01:12:12 -0400
Received: by mail-wr1-x42c.google.com with SMTP id w5so8039028wrp.8
 for <grub-devel@gnu.org>; Mon, 31 Aug 2020 22:12:10 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=googlemail.com; s=20161025;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=AI5VkzpLtWYjP9cBJ+a21XZY4Nvcy1OlSnCHRiWngG4=;
 b=Zx+Vo4yHuBHll6/KwR/s5pkRBDiu0IddJtHKWBiPJIHTmitJ36/zxeBoRFTRFD+4r+
 hLKl6+fHhhR1YNLaCM3Sgi20SlFMMFTRAn51C/nVePpaONEl/Cf1gNWaX8U49h03jpRV
 CiGy1wwNLmmdR5ogpBJidNRJEtFRO/1Gmo9kL4ZFgWJ0wba1zPDNz3GiTnzUdmA+AQm3
 ZBgWTXUxfVwQn/QPcoABPcUnkD4c7Zqq2tiJl14KQh61elOdVflNZ2FUJ7zMPmi2SMWv
 MMJlByQJmIOpnI9YVJMCdVgpF3Mrjkb94rMvJZhJG0OAOewiTHca+yvUV4rk/UI0HAiM
 mMYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=AI5VkzpLtWYjP9cBJ+a21XZY4Nvcy1OlSnCHRiWngG4=;
 b=kkeLmT2tPG2JZzT7COArrj1MzEeRWNoPn5q3Wm7FTIRj5TNi76wAxNFSFGcxoPSouo
 vfBgEaIzBCxAd5NzkhypvVEStgz65NgPT7weVZ/Us927NrXTaOj2MsjeWtBztwCsy1OT
 s3sZAwOUEz5GfUTvMExuB/6K5yHDisC07DcMog9DXLzFjP1BmQKmRId6KhYufCQM1dBn
 WmkIDOu71ofEdER3FwkRxtB/L589tbOOf7VSM898SmU3w50XsGTKxS3iBZyORYcMz7bV
 V5BCjWxtHuImzzKg4e2K26ttMsWpRCDSvTz6O36FhwNrIZa9MTl9sWWmHr1mnQPY6u74
 hZ4g==
X-Gm-Message-State: AOAM5337xUQ02P2d0ZwNeiBw3V1tZvpiXpKwGwX8INl8W6xVu3oAizZl
 BupY+oIaavaaawszWCf/ZtU4S+7nhldWEw==
X-Google-Smtp-Source: ABdhPJzQ27muAL+hBHosnsKxpWiEzhyfygbyQlHvoSRdXySEd6twXXzUgnLpwhH8dxHHhJ6wcMZGAw==
X-Received: by 2002:a5d:46cd:: with SMTP id g13mr5113341wrs.153.1598937129505; 
 Mon, 31 Aug 2020 22:12:09 -0700 (PDT)
Received: from winie.fritz.box (i59F521A7.versanet.de. [89.245.33.167])
 by smtp.gmail.com with ESMTPSA id p6sm127701wmg.0.2020.08.31.22.12.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 31 Aug 2020 22:12:08 -0700 (PDT)
From: Florian La Roche <florian.laroche@googlemail.com>
X-Google-Original-From: Florian La Roche <Florian.LaRoche@gmail.com>
To: grub-devel@gnu.org
Cc: Florian La Roche <Florian.LaRoche@gmail.com>
Subject: [PATCH] remove unneccessary trailing semicolon
Date: Tue,  1 Sep 2020 07:11:59 +0200
Message-Id: <20200901051159.3588746-1-Florian.LaRoche@gmail.com>
X-Mailer: git-send-email 2.28.0
In-Reply-To: <20200901051122.3588360-1-Florian.LaRoche@gmail.com>
References: <20200901051122.3588360-1-Florian.LaRoche@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::42c;
 envelope-from=florian.laroche@googlemail.com; helo=mail-wr1-x42c.google.com
X-detected-operating-system: by eggs.gnu.org: No matching host in p0f cache.
 That's all we know.
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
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
X-List-Received-Date: Tue, 01 Sep 2020 05:12:13 -0000

---
 util/grub.d/41_custom.in | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/util/grub.d/41_custom.in b/util/grub.d/41_custom.in
index fcc21a987..a08363da1 100644
--- a/util/grub.d/41_custom.in
+++ b/util/grub.d/41_custom.in
@@ -3,7 +3,7 @@ cat <<EOF
 if [ -f  \${config_directory}/custom.cfg ]; then
   source \${config_directory}/custom.cfg
 elif [ -z "\${config_directory}" -a -f  \$prefix/custom.cfg ]; then
-  source \$prefix/custom.cfg;
+  source \$prefix/custom.cfg
 fi
 EOF
 
-- 
2.28.0


