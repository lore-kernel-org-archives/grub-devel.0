Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jmhfT-0007ZU-0C
	for mharc-grub-devel@gnu.org; Sat, 20 Jun 2020 13:52:39 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:41580)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jacob.kroon@gmail.com>)
 id 1jmd8B-0001Zi-11
 for grub-devel@gnu.org; Sat, 20 Jun 2020 09:01:59 -0400
Received: from mail-ed1-x544.google.com ([2a00:1450:4864:20::544]:45101)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <jacob.kroon@gmail.com>)
 id 1jmd88-0007Kj-W9
 for grub-devel@gnu.org; Sat, 20 Jun 2020 09:01:58 -0400
Received: by mail-ed1-x544.google.com with SMTP id t21so9887396edr.12
 for <grub-devel@gnu.org>; Sat, 20 Jun 2020 06:01:56 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=from:to:subject:date:message-id:mime-version
 :content-transfer-encoding;
 bh=fKJmoLoWmoT44rbuJs0RqbvsWSwYF16qVj404sCbMYY=;
 b=oPPQmKcq8eYfIWnKwdBkvWhGClCwiOfavkIEEe3FYwJT7qPDLC4bggDbPLrjJ8xwoV
 aphB32B+1r9AsSVguKH0a3dSLkTjEP/nnfk39Mek4/2RR3nK6ratuR1JCMLjqCTECbqP
 CtY2Yzo4G0GgtFnO/gl3ngDQ1WaKQ/vYeErmwaaoBCb/B5F5gh4UiDum2rZnNbpEvNzU
 RsWcW7BifBX5m5LktCXI8hw0TN5cP155j/FUdiAYCKl1ovQMMitztDS+IlYfM9YFl/w2
 t42cdxJhOpeAy0BeGL1QWeTQAxQdo7h7Apuk8sfGcwaWEqZp0OYT/p8PUuaBfY6EVjx8
 WaPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:subject:date:message-id:mime-version
 :content-transfer-encoding;
 bh=fKJmoLoWmoT44rbuJs0RqbvsWSwYF16qVj404sCbMYY=;
 b=HoYGfCYDzVgHk6nIl1sMu5mFndUrcq3pUOqgAondtysmoZKo7QPK05eklkGPRfFVew
 YgdFHj5ohyYSuh1H8m4B5wo9hMIEXF9eSou3c+c8FKA9b9kf3YViQ9pYbRU0OXQzQwBR
 4m599rx4rgPq56Lala544ztKQvDEAOwJ4jWojy7u8ysJhafGSxIGzbgP7q2vbF7sCuUY
 h7JdTQ93RttunXWFT24WGg+rcoqwb5okfU2b/Ft8eiS2c+sj5vPAgY0fj1EJHt0WJAB8
 H6SadBvKd44F5QD1hMJLIuQbT+8ExA/Tmb84VSUYQewSrWQrv0QUbL+r0wrXqymvjRcP
 zjHg==
X-Gm-Message-State: AOAM533HkekQ+yIspVYr+z64pD2vbyyCik305PQNE+8+yuxCUGfLAz61
 P6nqA3I66A6kloA38hn4Nirw2O7O
X-Google-Smtp-Source: ABdhPJzOSH5lHRyF3KHXZw6tukQKrSMzIezfcopNicZiXKzKhUKzlfar3TYlNu/4Q8l4SAoCjryI/Q==
X-Received: by 2002:a05:6402:229b:: with SMTP id
 cw27mr7845975edb.346.1592658114653; 
 Sat, 20 Jun 2020 06:01:54 -0700 (PDT)
Received: from localhost.localdomain (37-247-29-68.customers.ownit.se.
 [37.247.29.68])
 by smtp.gmail.com with ESMTPSA id dd7sm7472172edb.19.2020.06.20.06.01.53
 for <grub-devel@gnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 20 Jun 2020 06:01:53 -0700 (PDT)
From: Jacob Kroon <jacob.kroon@gmail.com>
To: grub-devel@gnu.org
Subject: [PATCH] Makefile.util.def: Remove unused define GRUB_PKGLIBDIR
Date: Sat, 20 Jun 2020 15:01:43 +0200
Message-Id: <20200620130143.3629-1-jacob.kroon@gmail.com>
X-Mailer: git-send-email 2.26.2
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::544;
 envelope-from=jacob.kroon@gmail.com; helo=mail-ed1-x544.google.com
X-detected-operating-system: by eggs.gnu.org: No matching host in p0f cache.
 That's all we know.
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=_AUTOLEARN
X-Spam_action: no action
X-Mailman-Approved-At: Sat, 20 Jun 2020 13:52:38 -0400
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
X-List-Received-Date: Sat, 20 Jun 2020 13:01:59 -0000

Signed-off-by: Jacob Kroon <jacob.kroon@gmail.com>
---
 Makefile.util.def | 1 -
 1 file changed, 1 deletion(-)

diff --git a/Makefile.util.def b/Makefile.util.def
index d9e2bd84d..f8b356cc1 100644
--- a/Makefile.util.def
+++ b/Makefile.util.def
@@ -203,7 +203,6 @@ program = {
   ldadd = grub-core/lib/gnulib/libgnu.a;
   ldadd = '$(LIBLZMA)';
   ldadd = '$(LIBINTL) $(LIBDEVMAPPER) $(LIBZFS) $(LIBNVPAIR) $(LIBGEOM)';
-  cppflags = '-DGRUB_PKGLIBDIR=\"$(pkglibdir)\"';
 };
 
 program = {

