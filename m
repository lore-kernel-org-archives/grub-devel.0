Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nGcX9-00044v-VU
	for mharc-grub-devel@gnu.org; Sun, 06 Feb 2022 03:04:36 -0500
Received: from eggs.gnu.org ([209.51.188.92]:32910)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nGcX4-00043k-22
 for grub-devel@gnu.org; Sun, 06 Feb 2022 03:04:26 -0500
Received: from [2607:f8b0:4864:20::729] (port=39924
 helo=mail-qk1-x729.google.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nGcX2-0008HV-9h
 for grub-devel@gnu.org; Sun, 06 Feb 2022 03:04:25 -0500
Received: by mail-qk1-x729.google.com with SMTP id b35so8530406qkp.6
 for <grub-devel@gnu.org>; Sun, 06 Feb 2022 00:04:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=C0ehjh9fNQeLjONZHGSEIUcDJep5SnhWAKz2/GkpWwE=;
 b=zmff0HtlYAykd6jIMRRhaBeXoeBXGyyMBAzUogc7DQJXrsTh35YKA0/In+hHOZ2ZDV
 kZVW/pgktHYcR8EalKQrgAXIzeQwk8myiddBSGkX5xbOWfKnzh4UdM7JYIyIIwdb3HNQ
 F/Jo7uWSNgny+c9dqXQ57KkWR3gYb25+iBGDLTR/T9udhed/vD0RTxkI501+gZEwiuDh
 +yAjK+pYM94CHWrdYeTNQXelfsvl2z35MBYW5FRRjefmAoIT4gPDIj4B0k+qi2ewbwYl
 WZXIKDb1Pz9F7WBILflh+dXHeFTIG5SXyQGbtDvZNeVHyCt6uZm/j7qX+WLACJ0P/v5v
 tYlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=C0ehjh9fNQeLjONZHGSEIUcDJep5SnhWAKz2/GkpWwE=;
 b=K3772CuK9BG8/x5/nNUtoyLlqscJw5OCd3A07TRGiE1HA4qb+PRCSc7ie4GFHJdqYn
 mrlMIFQ8BQYZhpmgqpR2xeqGUAyP+aEh4/crHZX0GpAtOhQKgq5zdQHfItZLBsHveGW3
 1GZFILVUkNsE0EIS2RiVdTE0LQI+eKADRS0RKOrx/8X9IueBctnVWO2EkLF7InoCWyr7
 c2aut0mW8uhNu5isHcq7ChDodZ8/90xn3kH4BJ8uRuuNcg5a66ZLVvNtVHpn491Yo76Z
 waExXdBXGUd8RAC3RRE7oB2IxHyh5sjRRHciVbJ40HillxUIKp4Pyh2K/FpH8N947X6W
 VV+g==
X-Gm-Message-State: AOAM533dIFdSZGLh7eodxjq95UVM8fx7Ei4iWIH6F45lgEvVLTJ0bWxz
 HbCC+wsgsvHPErroWpv3u8tojYhcKQF29w==
X-Google-Smtp-Source: ABdhPJzkKfVvyJBcM0PI9xxfazRfOSt4l5osyLqmXHfTOPQiMr7v/oKsVwBw1nGXxHJtiWgkzOshAw==
X-Received: by 2002:ae9:e609:: with SMTP id z9mr3613847qkf.195.1644134663337; 
 Sun, 06 Feb 2022 00:04:23 -0800 (PST)
Received: from localhost.localdomain (garza.riseup.net. [198.252.153.109])
 by smtp.gmail.com with ESMTPSA id y2sm3549666qke.33.2022.02.06.00.04.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Feb 2022 00:04:23 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <dkiper@net-space.pl>,
	grub-devel@gnu.org
Cc: Glenn Washburn <development@efficientek.com>,
 Daniel Kiper <daniel.kiper@oracle.com>
Subject: [PATCH 1/5] tests: Do not remove image file on error in pata_test
Date: Sun,  6 Feb 2022 02:02:40 -0600
Message-Id: <313168dd7ccf7c08855194c7ba6593e8603a14db.1644134385.git.development@efficientek.com>
X-Mailer: git-send-email 2.27.0
In-Reply-To: <cover.1644134385.git.development@efficientek.com>
References: <cover.1644134385.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Host-Lookup-Failed: Reverse DNS lookup failed for 2607:f8b0:4864:20::729
 (failed)
Received-SPF: pass client-ip=2607:f8b0:4864:20::729;
 envelope-from=development@efficientek.com; helo=mail-qk1-x729.google.com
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
X-List-Received-Date: Sun, 06 Feb 2022 08:04:26 -0000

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


