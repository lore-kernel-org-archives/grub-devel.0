Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1maSK8-0006CR-Gq
	for mharc-grub-devel@gnu.org; Tue, 12 Oct 2021 20:40:48 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:36566)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1maSJi-0005rA-79
 for grub-devel@gnu.org; Tue, 12 Oct 2021 20:40:23 -0400
Received: from mail-qt1-x836.google.com ([2607:f8b0:4864:20::836]:33453)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1maSJg-0000NG-Il
 for grub-devel@gnu.org; Tue, 12 Oct 2021 20:40:21 -0400
Received: by mail-qt1-x836.google.com with SMTP id w2so1157823qtn.0
 for <grub-devel@gnu.org>; Tue, 12 Oct 2021 17:40:19 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=GhKkhfj5xzdinNc0LmLGLbUc24VE/KbeI4dWAdvXAyY=;
 b=kXxmcRZMQiCs5LOzgXiJ7eSWmGxlgA9RmhdtZDS/rFUzoBw7ZUPCc0b5W0pxW+rSzp
 WVb9lPdUJgnJabGD/ClDKKLd8rMAtpVAkOSyXTB4GQZ6oH5ZaWM3yH2CzF4Ae5OoXRgb
 MGczS9mPss6YVTedlV9a7RKLt9WWEYhmhmTrNbj1nioKmdH94vyfhqsT+slSqeE5mxIT
 BImfSN5J2l6cFRN4KQN9axuwtFqniaEmoN82Yd7Yj7hwqwYTPv7kSujZtpSInzObKr2L
 5WlJySJqO3rjtvCy/6HL1PvYyt8CviotERyK8jEdXC7G095JDp/i3ApyiOzmAzkmP6h+
 PWVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=GhKkhfj5xzdinNc0LmLGLbUc24VE/KbeI4dWAdvXAyY=;
 b=hQN+QoZLf+3/uWkyNXr/bBlIFDhVC1q7Des/NrXhlvob+Ln+fw68fTLGsrS/SXMI03
 DvuJ+ku52xf7udAbrW1fEy84F31/4S+p7OCkvfggOpQ2pORRO24LXr1GFK0MSAV8HrI4
 E1KexLAwPn/+dHxCghAfleaDlEhecSKAWP1YCTFWQXeCqnWZbL2ib7TGeWfY0S0EUSXn
 uP6ffvQFSpox1Q6u9WMUKmdeIpaOpp0pYwlg9ii9wW+9qRVvFASVbnOi+BjZKc3DNhQN
 GMqXokdm5GuoH1xQ65WwLc4VtzdTJVFh9UdeWuYKdU+HgV5Tcpo29SWzVnjG2AcVvldh
 JTnA==
X-Gm-Message-State: AOAM531Nn11Fyb+mt5JlXZpwO4dtDWMXAZF9IxL02hw8o36nNyoIeDBr
 M8qC75Bi2OLflbBi3Iajwc87zFkhe6AVEA==
X-Google-Smtp-Source: ABdhPJzQg2WE7SmuBtBkBYlkOOFSfqUBi51zrPu7c//bo73+lH0Oe2slYlWoNBCbMpPpA1sRVDxN9g==
X-Received: by 2002:a05:622a:13c6:: with SMTP id
 p6mr4270415qtk.165.1634085618816; 
 Tue, 12 Oct 2021 17:40:18 -0700 (PDT)
Received: from localhost.localdomain ([37.218.244.251])
 by smtp.gmail.com with ESMTPSA id x18sm6682367qkx.94.2021.10.12.17.40.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 12 Oct 2021 17:40:18 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <daniel.kiper@oracle.com>
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PATCH v4 1/9] tests: Fix partmap_test for arm*-efi,
 disk numbering has changed
Date: Tue, 12 Oct 2021 19:39:55 -0500
Message-Id: <3a2cc2738a825062dc93388bf546659f79b29bfe.1634084103.git.development@efficientek.com>
X-Mailer: git-send-email 2.27.0
In-Reply-To: <cover.1634084103.git.development@efficientek.com>
References: <cover.1634084103.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::836;
 envelope-from=development@efficientek.com; helo=mail-qt1-x836.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Wed, 13 Oct 2021 00:40:30 -0000

Perhaps using a newer UEFI firmware is the reason for the created test disk
showing up as hd2 instead of hd3.

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 tests/partmap_test.in | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tests/partmap_test.in b/tests/partmap_test.in
index 6ef518b0a..7353dc70e 100644
--- a/tests/partmap_test.in
+++ b/tests/partmap_test.in
@@ -89,7 +89,7 @@ case "${grub_modinfo_target_cpu}-${grub_modinfo_platform}" in
 	disk=arc/scsi0/disk0/rdisk0
 	;;
     arm*-efi)
-	disk=hd3
+	disk=hd2
 	;;
     *)
 	disk=hd0
-- 
2.27.0


