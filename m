Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nGpcb-0001GZ-JW
	for mharc-grub-devel@gnu.org; Sun, 06 Feb 2022 17:03:01 -0500
Received: from eggs.gnu.org ([209.51.188.92]:59434)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nGpab-0008T0-NI
 for grub-devel@gnu.org; Sun, 06 Feb 2022 17:01:12 -0500
Received: from [2607:f8b0:4864:20::f2a] (port=34411
 helo=mail-qv1-xf2a.google.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nGpaO-0000io-HC
 for grub-devel@gnu.org; Sun, 06 Feb 2022 17:00:46 -0500
Received: by mail-qv1-xf2a.google.com with SMTP id fh9so2211386qvb.1
 for <grub-devel@gnu.org>; Sun, 06 Feb 2022 14:00:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=C0ehjh9fNQeLjONZHGSEIUcDJep5SnhWAKz2/GkpWwE=;
 b=abtAWIJWvjCMc5FgnC/3EkNpcSjkpYzYwEB13LtDr7g2QMe4Vv2W2y9ntd3bWRJ/28
 dTSAzHTASmrKsrCYKWzcLVPSsjtsJVq0NUfcWWr0aMXoVLjW0a867d0B/lKJJxVSuE2l
 q2AnrYEVLF893PKPFjXoY+6zcKKSX7XjAAlkib61X9TqC/+X8++VmgOf6rLv9wHOtM8W
 jh5UkXBVatK/BTU4Iw4D0mBwQv7BrpE0Xthu1FVDXwxbKPllip7qxs0Gx9EOb0woMTNe
 EYYneX5QENA2VplLXLwfQxHzgTIZXKdHLKtQFMotk9iQfqRUucw2Koxb7v7eeSpaTnMf
 eMvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=C0ehjh9fNQeLjONZHGSEIUcDJep5SnhWAKz2/GkpWwE=;
 b=4XyhRfG3MBO+lUVqePd1GIWL/wJqKi0+jtlI/UWUfoHgG/fY/IcXcOw9z9lj4z5qR2
 uQycd8pBVYyCmp4Rc1NlFgiAP+dmjSSyTTMm8lN3qZu+L0OXwo1cKbUYV+pnYZAq93vg
 S9xTjdncr1jahPQXnmLsdb3x0Od5QHOFMwM+ri9uW0BATezYfAznNi9q/EU/3WO/xlSj
 G86728Uc2HxQFWciJGtTleO0kr7ax1TlKuXCPD0QigXdPc7SGSaFcAoFPdIHwVS2tbS1
 16lJ5fl9qQ+xUWmrsXvKMR685hBREbTowiybggzWX7BI319n0J3nbqd8pogJRHt6gnO/
 wpMQ==
X-Gm-Message-State: AOAM531KYqggK1nLkwjwKfbe5F5G1JG9fEGOd1UwEpB+qeAFgSGirPY7
 8Azlcq+bvbaw7T8X3q+ASV2GSLF3nijevQ==
X-Google-Smtp-Source: ABdhPJxA+DUIG2alSXCnt5yOsb1csnzyWV7cOKhvxRdIRbJ55ga40EqSRXnHCJegt3Qe4ZtGXtylJQ==
X-Received: by 2002:a05:6214:1948:: with SMTP id
 q8mr8680370qvk.98.1644184842113; 
 Sun, 06 Feb 2022 14:00:42 -0800 (PST)
Received: from localhost.localdomain (garza.riseup.net. [198.252.153.109])
 by smtp.gmail.com with ESMTPSA id u17sm4664220qkp.90.2022.02.06.14.00.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Feb 2022 14:00:41 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <dkiper@net-space.pl>,
	grub-devel@gnu.org
Cc: Glenn Washburn <development@efficientek.com>,
 Daniel Kiper <daniel.kiper@oracle.com>
Subject: [PATCH v3 1/5] tests: Do not remove image file on error in pata_test
Date: Sun,  6 Feb 2022 16:00:08 -0600
Message-Id: <313168dd7ccf7c08855194c7ba6593e8603a14db.1644184605.git.development@efficientek.com>
X-Mailer: git-send-email 2.27.0
In-Reply-To: <cover.1644184605.git.development@efficientek.com>
References: <cover.1644184605.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Host-Lookup-Failed: Reverse DNS lookup failed for 2607:f8b0:4864:20::f2a
 (failed)
Received-SPF: pass client-ip=2607:f8b0:4864:20::f2a;
 envelope-from=development@efficientek.com; helo=mail-qv1-xf2a.google.com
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
X-List-Received-Date: Sun, 06 Feb 2022 22:01:27 -0000

The image file can be useful in debugging an issue when the test fails.

Signed-off-by: Glenn Washburn <development@efficientek.com>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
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


