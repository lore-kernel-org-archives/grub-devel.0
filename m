Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pSYUH-0004LI-Qq
	for mharc-grub-devel@gnu.org; Thu, 16 Feb 2023 02:15:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1pSYUE-0004Dv-VQ
 for grub-devel@gnu.org; Thu, 16 Feb 2023 02:15:23 -0500
Received: from mail-qt1-x830.google.com ([2607:f8b0:4864:20::830])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1pSYUC-0005ci-UX
 for grub-devel@gnu.org; Thu, 16 Feb 2023 02:15:22 -0500
Received: by mail-qt1-x830.google.com with SMTP id v17so1267263qto.3
 for <grub-devel@gnu.org>; Wed, 15 Feb 2023 23:15:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=tKNfwGjxPDtfo86KvdfP1HobHRk7vhkIN+3ZXOLAzQU=;
 b=kQKStv2Uj/MZPE57staNCMKVgtpjeqt8OshUigCOv1z6pf2xNIqvqUcY+FHXRoSCJW
 mnIOPAut4m4cEBpb0ErdCNwYsb/kbgkVV4NIQ+dCkB1GNzy7tNbRZapJwzKkaA1UpJ1S
 CAXzqZ/VYJXnYWKGbogsaY7vY4hZPGO3I1Yvk/xz+uqbA56d/n/IXYw8rfD3eA2MF0xU
 yx74cXv8FVazS7TuE1tT++KLX6rMN43mnlzQbD6Fstpp8U7I2N669uQRj6I7Cd2TXRi0
 I1GN5Ar+zhVZzQxIIj6luGWcr1lK/S3wVhyi/2ns9uPkWzHdUZ5FHydhDVRYetooMwoB
 ub4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=tKNfwGjxPDtfo86KvdfP1HobHRk7vhkIN+3ZXOLAzQU=;
 b=1NNOttEgSX5LE5m8SlLYf3UxlNc18wdJKu0lVs5uD4gJg0PnFLJbxRgtTBADpyhWoc
 fUijoYuIg0bmF2iINh0SiU9oCZvc775lw6RIix7w3T6qOFBGTBL8tFdGtlJcqCwCpVff
 SZIHIAX7CufmU5nOiNQqSG5bXgFXHXz16XjulwCCZ/aM+w7wSCk8VhglUeB4rGuIrlfI
 OKv6lqc4NojELUOX+K/9OzKp+ygKWmUisyn1pkEWVugppaDGg2VeLPtApddFfZn73MAR
 R6dCXlxlLin10Kqoz8TZ06B/WqGRGLMZlpBu40DegiJ4lZMJWLS7RZLsTr6OihbxB/Gu
 QOBA==
X-Gm-Message-State: AO0yUKUTo0ttqB//PF/05nnVaxmcew1MdHqFn4riugamcEq7ktoRwwIW
 zdnyNMLDW2+zYV6zFcmp0dZv1k3MV/l5A69O
X-Google-Smtp-Source: AK7set/PNiYf53pqGW7+UEV7DK9ipQmWQlI6iBgLIUvI7cMrRkgEyUVdUgNc7IjcmOUf8kfTv55q9Q==
X-Received: by 2002:ac8:5d8f:0:b0:3bd:6cc:22b with SMTP id
 d15-20020ac85d8f000000b003bd06cc022bmr3711625qtx.66.1676531719143; 
 Wed, 15 Feb 2023 23:15:19 -0800 (PST)
Received: from localhost.localdomain ([37.218.244.251])
 by smtp.gmail.com with ESMTPSA id
 d15-20020ac8614f000000b003b6953fbb8fsm775971qtm.32.2023.02.15.23.15.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 15 Feb 2023 23:15:18 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <dkiper@net-space.pl>
Cc: Thomas Schmitt <scdbackup@gmx.net>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH 0/2] Tests unifont
Date: Thu, 16 Feb 2023 01:14:59 -0600
Message-Id: <cover.1676531227.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::830;
 envelope-from=development@efficientek.com; helo=mail-qt1-x830.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Thu, 16 Feb 2023 07:15:23 -0000

These were suggested by Thomas Schmitt. The first causes an early hard error
in the functional test when unicode.pf2 is not available. And the second
is a documentation change to add the xfonts-unifont to the list of required
debian packages needed for running the tests successfully.

Glenn

Glenn Washburn (2):
  tests: Return hard error for functional test when unicode.pf2 does not
    exist
  docs: Document that the functional test requires the package
    xfonts-unifont

 INSTALL                 | 1 +
 tests/grub_func_test.in | 5 +++++
 2 files changed, 6 insertions(+)

-- 
2.34.1


