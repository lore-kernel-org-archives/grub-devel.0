Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nGpdF-0003AC-C3
	for mharc-grub-devel@gnu.org; Sun, 06 Feb 2022 17:03:41 -0500
Received: from eggs.gnu.org ([209.51.188.92]:59500)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nGpay-0008W0-E9
 for grub-devel@gnu.org; Sun, 06 Feb 2022 17:01:26 -0500
Received: from [2607:f8b0:4864:20::72d] (port=46757
 helo=mail-qk1-x72d.google.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nGpaY-0000j0-Mz
 for grub-devel@gnu.org; Sun, 06 Feb 2022 17:01:07 -0500
Received: by mail-qk1-x72d.google.com with SMTP id 13so9519555qkd.13
 for <grub-devel@gnu.org>; Sun, 06 Feb 2022 14:00:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=oGtazm5o4c8U9ATLI3z4N3cW/lspzC7PEfumf4uIgs4=;
 b=PyhpD5f5XG2NSvSYOm/ggjjXnrzIoM3Rej+x+ptY/FVSMwWDMiI/208FEAWbXm5GA6
 VnsrOfdTMQk3+2RTb2gPDIzGfh4D3ShbRPKXHcIzU+l+ATomkXMj39afLyrFUDRCiP57
 7Gr3xCtGakHEXdtEVVU30LaGsZhlc6CjFOQATyaJQ0M9spicp3TMv5gwUBsMIPTva+x3
 iQVHKqiqem/lt80T86kLRYNkp2HuZs8MRMO/nc9FVGDE9rF94a9KZZQdDkHm7bZFVK5g
 fGiJQFgIbI5PxoSck7QAObi7sb4hHc4SIOh4LTeQBovRpYH80nFx59qlB/VOIiK4u8kH
 O9hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=oGtazm5o4c8U9ATLI3z4N3cW/lspzC7PEfumf4uIgs4=;
 b=xrbemPczHmSsl5TPoddpG35rs9QrLwn87yZaHTlFbxwJbhT8mEDWQmhXn15gLOFCpN
 DddbEpxXL094Lgk3Ev/6OeMqgwaysckzxhzz9+Z50vsw8Cr+cyt8Rh5SVTmum35HyeKC
 CNccSyTBoSmPfLJFQw4Z5NOhGbKonn1VcTNOjPMCW2Ztmv7M4iAWK0/3tvu8Jxi/TS6g
 azY3esC5GCspqa3LMJE9I568kmAzzjFsHz3VFV9IXYcwhRk1kBszfc1szq4AX6n1Yppp
 5nWNcIBxfZVWH4Zk3aZC7/pqW4NpKK8xmebetNUuJlb0+YCW8kg9y1oswNWtqhtXypjL
 bp3Q==
X-Gm-Message-State: AOAM5315imzAw0ege2ZItXbftYxn0lJzK4MgteGnCSZ88ooftV1YR6q5
 Xf6nHMTFFMv13VeCUXReavLwOQ==
X-Google-Smtp-Source: ABdhPJzFb637WjrPP7sqzzfQ+Opfn94zQNl7waETqNYBl/IkRBQiPhNEfewtwuUhLLDm+CxP8BGchQ==
X-Received: by 2002:a05:620a:110d:: with SMTP id
 o13mr4918697qkk.170.1644184845415; 
 Sun, 06 Feb 2022 14:00:45 -0800 (PST)
Received: from localhost.localdomain (garza.riseup.net. [198.252.153.109])
 by smtp.gmail.com with ESMTPSA id u17sm4664220qkp.90.2022.02.06.14.00.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Feb 2022 14:00:45 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <dkiper@net-space.pl>,
	grub-devel@gnu.org
Cc: Glenn Washburn <development@efficientek.com>,
 Daniel Kiper <daniel.kiper@oracle.com>
Subject: [PATCH v3 2/5] tests: Skip pata_test on i386-efi
Date: Sun,  6 Feb 2022 16:00:09 -0600
Message-Id: <53df676e701737d8512eb50778df232a4d2dfeec.1644184605.git.development@efficientek.com>
X-Mailer: git-send-email 2.27.0
In-Reply-To: <cover.1644184605.git.development@efficientek.com>
References: <cover.1644184605.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Host-Lookup-Failed: Reverse DNS lookup failed for 2607:f8b0:4864:20::72d
 (failed)
Received-SPF: pass client-ip=2607:f8b0:4864:20::72d;
 envelope-from=development@efficientek.com; helo=mail-qk1-x72d.google.com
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
X-List-Received-Date: Sun, 06 Feb 2022 22:01:29 -0000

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


