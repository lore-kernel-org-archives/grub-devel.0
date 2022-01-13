Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1n7rHv-0006EF-Nt
	for mharc-grub-devel@gnu.org; Wed, 12 Jan 2022 23:00:35 -0500
Received: from eggs.gnu.org ([209.51.188.92]:40082)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1n7rHo-000696-Ku
 for grub-devel@gnu.org; Wed, 12 Jan 2022 23:00:28 -0500
Received: from [2607:f8b0:4864:20::833] (port=45039
 helo=mail-qt1-x833.google.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1n7rHg-0001fA-NZ
 for grub-devel@gnu.org; Wed, 12 Jan 2022 23:00:23 -0500
Received: by mail-qt1-x833.google.com with SMTP id c7so2036567qtc.11
 for <grub-devel@gnu.org>; Wed, 12 Jan 2022 20:00:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=vfX/CsSbDmHk4FIwZ6ccdJUXFrMbNClWlSTDKvrB2eo=;
 b=yaCMIKVsVeINTjZQL3LzflfrWO63+mcH4/gyQfCamTl1FJsr4iwD4eTZqQ0jFkPPIc
 /6Hy/FF8GLv/9DOXGsO+7FsQcYqXu9+KORrwQFdPvcF+JhDziZOuVBG/28xaDu8PaE72
 n6B9tvSTVq2ve3WpomSvuyW4FzVo12FAbHgGUGQWOMbq3uhYygDDbGOvCJ7Hrp5elCiv
 qMl5oY6uNBHKYLcB8honwyd60s18a0OBYcb9/naIGVB6TVZq8HXjv1HQ52LJr5qqq5UZ
 9jgKnRJlQxGQ4TvF4TbH7XVPKxHAOmHnHO9QtRF1cB40z85J6fqHlxRwODvft3TLclBu
 EUgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=vfX/CsSbDmHk4FIwZ6ccdJUXFrMbNClWlSTDKvrB2eo=;
 b=hjHtbDsZxN7AUEHudsB0rXGXqEvkqtryZ3fWKbGblfWDJDPN4kR22LfFN9hzLiiFr/
 cdGcpnGS/sOy7XQqytS1tFVCkw5EHBp/rrSI8mTdeMOXIb0zGp5s9htvnPfd21M7YVYe
 EKKYQiiDlUVHghHH7VefGQV1WXoXedFXfXdj9zVMQ1+1dBojqJGc5eeVQqo+e8fJWVul
 zED9JUpvQHW7Tiam86Ut9HF7C3t4Ps6LKax2GJb1Du21eT/LwnI1Aiq8vJ9ynpQWKTYW
 Rwz9beOYuGBp4Gsop80C6SwwA7kV7fwEPWXjX4B/DPB/ymnGcR5xiq1ZKVAVFXjDJZXI
 jT5w==
X-Gm-Message-State: AOAM530R2NMUENFi1i2c6pS+Bzu+PpejY4130GOLfAhJF7FdGUEFcSUw
 5Vb9IOZM0vrsyqXG6O3fIt/8ew==
X-Google-Smtp-Source: ABdhPJyfwRVZ0VaDZqEEP9rTbA0UDmmjxmEAWsUxxHCKgoT07Kb6kgN7CmOtLlGWkvdKNjPLNPEP7w==
X-Received: by 2002:ac8:5890:: with SMTP id t16mr2236143qta.177.1642046417029; 
 Wed, 12 Jan 2022 20:00:17 -0800 (PST)
Received: from localhost.localdomain ([37.218.244.251])
 by smtp.gmail.com with ESMTPSA id 94sm1100138qtf.87.2022.01.12.20.00.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 12 Jan 2022 20:00:16 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <dkiper@net-space.pl>,
	grub-devel@gnu.org
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PATCH 2/5] tests: Skip pata_test on i386-efi
Date: Wed, 12 Jan 2022 21:59:40 -0600
Message-Id: <a64ebe41a2e4f599506d1e723a54f0e6a80c77b7.1642046227.git.development@efficientek.com>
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
X-List-Received-Date: Thu, 13 Jan 2022 04:00:28 -0000

In comparison to other i386 targets, on i386-efi the Q35 QEMU machine type
is used to do the testing to be able to make use of the EFI firmware in
QEMU. On the Q35 machine type there is no way to use ATA to communicate with
an IDE, only AHCI.

Signed-off-by: Glenn Washburn <development@efficientek.com>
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


