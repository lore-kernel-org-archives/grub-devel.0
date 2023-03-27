Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pgnTy-0007qY-Ny
	for mharc-grub-devel@gnu.org; Mon, 27 Mar 2023 10:05:58 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dja@axtens.net>) id 1pgnTs-0007oC-G3
 for grub-devel@gnu.org; Mon, 27 Mar 2023 10:05:53 -0400
Received: from mail-pj1-x1034.google.com ([2607:f8b0:4864:20::1034])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <dja@axtens.net>) id 1pgnTT-0002qh-DC
 for grub-devel@gnu.org; Mon, 27 Mar 2023 10:05:52 -0400
Received: by mail-pj1-x1034.google.com with SMTP id q102so7756756pjq.3
 for <grub-devel@gnu.org>; Mon, 27 Mar 2023 07:05:25 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=axtens.net; s=google; t=1679925923;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=RRBnFeqcao/pYCw7e5lR4DAwJ32ydKXDqvjmxDnFT1Q=;
 b=NU4cbTaEW7B/WEnLc6Xe8DBkDrlQOU8y5Fp7AyjjK1QbfO5ZAi679hPQaCR7AhrAwt
 GB2yHbODVqFHwf8YCDD/63AhLBXgQY3OC0433q8wX0cVzCE0K3zd7iDPU0eIQbaqz8gX
 1SByiMGau2LBnx3ZgoDEx9Iba6ifAOtYfsGbU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112; t=1679925923;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=RRBnFeqcao/pYCw7e5lR4DAwJ32ydKXDqvjmxDnFT1Q=;
 b=dqWhtCwMO7H2m+6dTIgY8tzFvpRWwiWU0PBho7I7RMcG67DE+noeXNX9KF4JeLEybR
 aUEE4g8LcpBg682FjXzikNeDdH1brT6mIUqP/ofwHvsrTMS56vvPhEgjNdk60fIz2UbJ
 aP1dOKdppifz5RxrFFxzxG8uray+HNRIdBjy6peCk1016H+QeuyiEQwiNm7eJbDCe9ZD
 P9l4cR7UhdfROWcNui0/It6zzfzyPBBtSZoAe+ry7PxCcaoK9lValHwjehESAOWd0tbW
 Mp2zD9SIionGYAc9M4LA+1TGDcog8TIyRyBDti0AolTh6J05eyhMtYulM6Uukh3rr2Qu
 xCVA==
X-Gm-Message-State: AAQBX9c8vrWMwwQe7n1nEPTgDlZw9c1He/Z7TQjFwzMa+hVmrHKc2kS7
 PqDLP9jlr+pYGObKAYjGEpldbF6VPELfrySLOkk=
X-Google-Smtp-Source: AKy350YXLcxCFZz9pdshO9nNUjGSRye6Uvo0KWacAQzRA8gUAIy1Khh+pVupKLV5yU6k9+cPmwMClw==
X-Received: by 2002:a17:902:e34c:b0:1a0:69ba:832e with SMTP id
 p12-20020a170902e34c00b001a069ba832emr9742981plc.0.1679925923116; 
 Mon, 27 Mar 2023 07:05:23 -0700 (PDT)
Received: from linkitivity.lan (123-243-125-234.tpgi.com.au. [123.243.125.234])
 by smtp.gmail.com with ESMTPSA id
 c11-20020a170902aa4b00b001a1fe42a141sm8493032plr.115.2023.03.27.07.05.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 27 Mar 2023 07:05:20 -0700 (PDT)
From: Daniel Axtens <dja@axtens.net>
To: grub-devel@gnu.org
Cc: Daniel Axtens <dja@axtens.net>
Subject: [PATCH 0/6] Support fuzzing grub's image file parsers
Date: Tue, 28 Mar 2023 01:04:53 +1100
Message-Id: <20230327140459.601018-1-dja@axtens.net>
X-Mailer: git-send-email 2.25.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1034;
 envelope-from=dja@axtens.net; helo=mail-pj1-x1034.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Mon, 27 Mar 2023 14:05:53 -0000

This is a cleaned up version of the fuzzers that I used to find
CVE-2021-3695, CVE-2021-3696 and CVE-2021-3697.

We're releasing this now because the techniques are not novel, the
code is not hard to independently replicate, and it's hard to see what
is gained by not releasing them. (I should add that the grub security
working group has been supportive of this for some time - any and all
responsibility for the delay in getting this posted rests with me.)

Obivously the techniques here are extensible and I'd be very happy to
see people add more fuzzers to increase coverage based on this
infrastructure.

Kind regards,
Daniel

