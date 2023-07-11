Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qJ3da-0001fW-TC
	for mharc-grub-devel@gnu.org; Mon, 10 Jul 2023 23:02:02 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qJ3dZ-0001fB-Kk
 for grub-devel@gnu.org; Mon, 10 Jul 2023 23:02:01 -0400
Received: from mail-vk1-xa32.google.com ([2607:f8b0:4864:20::a32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qJ3dY-0006T8-7T
 for grub-devel@gnu.org; Mon, 10 Jul 2023 23:02:01 -0400
Received: by mail-vk1-xa32.google.com with SMTP id
 71dfb90a1353d-47fb52612b7so68605e0c.2
 for <grub-devel@gnu.org>; Mon, 10 Jul 2023 20:01:59 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20221208.gappssmtp.com; s=20221208; t=1689044519;
 x=1691636519; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=5FO+wY8NWwo5fek6Ajlvv602mqY7aoSlCKP+iAi3jUQ=;
 b=xFaEZkVj6wobB9THtsLFz4MwClH0mCtCCusI55uRL49MfA626eb5i88bc+ltDwXJgT
 zbv2PtPHcVUaBNPlhQDk50CdlB9OGXtQ9kMVeV39jQrc27g1CMlNXplYExxKb/BpNAi5
 g2id6+jRF6yJlbLEiuRLW1CJPhoABWKmM43AsPlv39KpNWlDvVgfNLQe10Axf+4xFHj5
 fV3oDE3uLGJw6xW1Mtoqp55BZ8Rk87skBXm6CAtZSAB/Kh4Tp9eGAsjA8+xROO6dK9p/
 HRIkLZQkHCfGvwZB7wn/FaDCQSVZLWbANvsJE3FK/UGS3cccwx9YTTbOtdYlBExAPscW
 2EZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1689044519; x=1691636519;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=5FO+wY8NWwo5fek6Ajlvv602mqY7aoSlCKP+iAi3jUQ=;
 b=cuSoexf8zk13o2o02bqohSWhyeRAq4W9yH4iTvyU1j9rAeJ6O5Ktq99ehxDUpDcPzm
 /ZMcYT/Hm5TDV/Y7d4AJLx+hpeT0raDAsGpIXSPF5YBYCK9eBt4LaVGF2paws/V+LVdc
 VEV/Fe3ueCkjwW1NCj77N/5GYvskDcmTXjq9Fp09EC3ax42lV9eouKPC5JHsQA9Di68U
 Th7gLshFJ1joqEL/+thwsFW3JcIn5Ng11oHOp9ki7EkwKEnvKY4E1TsCjPgXzetkLx0T
 JsGtqmXBEsHmFE0iEJmFtN0uOcpOEdMviLXaalGCgMvPz1XKRhP6MsgIeBs1I31LPQs2
 4ZIA==
X-Gm-Message-State: ABy/qLZb2smclZMXrEGsOwABeTsasuHksMcjK8xYRp0RKzXsUbf1CCoJ
 CLJk9H6QgsezxCLFC20S/9B806P6y9JOuIq1zSE=
X-Google-Smtp-Source: APBJJlGCLS9Kp1c5DtZw4z/dj/w1dp66k0o3S8oTFbRBHcqWKWjXq5zulnbrW+0Se0YsTWvVojBePA==
X-Received: by 2002:a67:ff91:0:b0:443:8eab:c664 with SMTP id
 v17-20020a67ff91000000b004438eabc664mr5978743vsq.13.1689044518976; 
 Mon, 10 Jul 2023 20:01:58 -0700 (PDT)
Received: from localhost.localdomain ([37.218.244.249])
 by smtp.gmail.com with ESMTPSA id
 w21-20020ab055d5000000b00789a6c15851sm114480uaa.13.2023.07.10.20.01.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 10 Jul 2023 20:01:58 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <dkiper@net-space.pl>
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PATCH 4/4] tests/util/grub-shell-luks-tester: Allow
 GRUB_SHELL_LUKS_DEFAULT_DEBUG and GRUB_TEST_DEFAULT_DEBUG to specify the
 debug level to grub-shell
Date: Mon, 10 Jul 2023 22:01:19 -0500
Message-Id: <a09b7a386c00c06c861af24eb9a5c55a42536b3f.1689044372.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1689044372.git.development@efficientek.com>
References: <cover.1689044372.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::a32;
 envelope-from=development@efficientek.com; helo=mail-vk1-xa32.google.com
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
X-List-Received-Date: Tue, 11 Jul 2023 03:02:01 -0000

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 tests/util/grub-shell-luks-tester.in | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/tests/util/grub-shell-luks-tester.in b/tests/util/grub-shell-luks-tester.in
index 18920619a10a..850a20d6a7a8 100644
--- a/tests/util/grub-shell-luks-tester.in
+++ b/tests/util/grub-shell-luks-tester.in
@@ -37,6 +37,8 @@ keyfile_offset=
 keyfile_size=
 KEYFILE_SIZE_MAX=4096
 
+debug="${GRUB_SHELL_LUKS_DEFAULT_DEBUG:-$GRUB_TEST_DEFAULT_DEBUG}"
+
 # Usage: usage
 # Print the usage.
 usage () {
@@ -350,7 +352,7 @@ if [ -n "$detached_header" ]; then
 fi
 
 # Run the test in grub-shell
-@builddir@/grub-shell ${debug:+--debug} $grub_shell_opts \
+@builddir@/grub-shell ${debug:+--debug=$debug} $grub_shell_opts \
     --modules="$modules" --qemu-opts="$qemuopts" \
     --files="${grub_testvars}=${testvars}" "$testcase" \
     >$testoutput
-- 
2.34.1


