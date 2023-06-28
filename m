Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qES8S-0003KX-1b
	for mharc-grub-devel@gnu.org; Wed, 28 Jun 2023 06:10:52 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qES8Q-0003KE-GA
 for grub-devel@gnu.org; Wed, 28 Jun 2023 06:10:50 -0400
Received: from mail-vs1-xe2d.google.com ([2607:f8b0:4864:20::e2d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qES8P-0008CK-0R
 for grub-devel@gnu.org; Wed, 28 Jun 2023 06:10:50 -0400
Received: by mail-vs1-xe2d.google.com with SMTP id
 ada2fe7eead31-440bb9bad3cso1585936137.0
 for <grub-devel@gnu.org>; Wed, 28 Jun 2023 03:10:48 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20221208.gappssmtp.com; s=20221208; t=1687947047;
 x=1690539047; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=7k2aUMYPqqI/H/RdxmLjqZIw3LkW25PapLp3icUsWjQ=;
 b=JXs4AIVBqmHaEzF1NXFAuec5gav+9rwAd8dfyQT+M5IRgSNAF9Y9TSRD/0Unf8Lw6T
 9cPj0LiejGOot1GjMuEWbH+E9tkYqtgff51A0ca2t53xlA5f0IE3JmEEuJWXR+xL/022
 6fYtQ+geXBgAvEzmvegnuSnrH2M7KpYj9bajLvKjDUm+kmOcILjy/zCMJp23Oe6W/ihl
 xUIzcJWUHtcHwjm8U905OvA6GwA7o76ADdO2HggUeH/bCaig/rNvfqMjd3SpGsXlfqBf
 iImJfgXFXzwRWgPCInE+ZWNGj7zxEZlzea8FUoSdkQOgFxsjQjq53UjbDPHZptF+zHHE
 doDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1687947047; x=1690539047;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=7k2aUMYPqqI/H/RdxmLjqZIw3LkW25PapLp3icUsWjQ=;
 b=dW6eOP7U0msxSWcqxEnq6HfjXmVBpaVfuVqxMXFa9CMz/vAeoJ8LHxOAqPp1PYvq9E
 jUMQ6m7Kozq4M3jqcWvTYbK98Rz3fqvglZx0ahI1qWZUir+dOt4urkexrEGWNzKWfy2i
 ueMux4dE7007HvaSdS1lJSMoP8YexIcN3VZUJauRZSQ0m5dUVxeNYNBQh8qECB9RQuky
 ETjXdTEy5RQ5T/J4zRnGJegaNB6VUPekLP6aEvJas9zNIzazOd6zYNmFbrr9ac0roc2+
 W6fOV2msUTIo928Z0ziX5T1g2FEsmNVvdkpRix8mXBn4LOSzH0ViBbITnvo4jOAMGhFf
 UuOQ==
X-Gm-Message-State: AC+VfDwqvL5P0H2SDrXZIQmVI0CzWSqq77Z719h+AKScEvgTh+4rbVML
 TYDn8Nfsr+ZquZ6y1OFRdTphxd/tWG+EJYbAGsJP+g==
X-Google-Smtp-Source: ACHHUZ5iZY1zwgecW4aV0LMi/N+KCjeUSTOnROmAeTAAZmyCnq/Q6DPBStQYNlOmTaEx0LPXPSHqIg==
X-Received: by 2002:a67:ed4c:0:b0:43f:561c:2ea3 with SMTP id
 m12-20020a67ed4c000000b0043f561c2ea3mr13078063vsp.21.1687947047671; 
 Wed, 28 Jun 2023 03:10:47 -0700 (PDT)
Received: from localhost.localdomain ([37.218.244.249])
 by smtp.gmail.com with ESMTPSA id
 g4-20020ab016c4000000b0078cc4e0d7e3sm1833211uaf.27.2023.06.28.03.10.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 28 Jun 2023 03:10:45 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <dkiper@net-space.pl>
Cc: Oskari Pirhonen <xxc3ncoredxx@gmail.com>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH 4/4] docs: Add missing assumption
Date: Wed, 28 Jun 2023 05:10:10 -0500
Message-Id: <55ae30ed48857e8a969ef468a184f901f47a972e.1687946750.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1687946750.git.development@efficientek.com>
References: <cover.1687946750.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::e2d;
 envelope-from=development@efficientek.com; helo=mail-vs1-xe2d.google.com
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
X-List-Received-Date: Wed, 28 Jun 2023 10:10:50 -0000

Also reword a prior sentence to be more clear.

Fixes: 5a3d2b4742df (docs: Add debugging chapter to development documentation)
Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 docs/grub-dev.texi | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/docs/grub-dev.texi b/docs/grub-dev.texi
index 72470b42c61a..a26171237d6a 100644
--- a/docs/grub-dev.texi
+++ b/docs/grub-dev.texi
@@ -660,10 +660,11 @@ GDB is started from the @file{grub-core} directory in the GRUB2 build
 directory. GRUB2 developers have made this more simple by including a GDB
 script which does much of the setup. This file at @file{grub-core/gdb_grub}
 of the build directory and is also installed via @command{make install}.
-If not building GRUB, the distribution may have a package which installs
+When using a pre-built GRUB, the distribution may have a package which installs
 this GDB script along with debug symbol binaries, such as Debian's
 @samp{grub-pc-dbg} package. The GDB scripts is intended to by used
-like so, assuming:
+like so, assuming that @samp{/path/to/script} is the path to the directory
+containing the gdb_grub script and debug symbol files:
 
 @example
 cd $(dirname /path/to/script/gdb_grub)
-- 
2.34.1


