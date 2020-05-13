Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jYnJv-0006aY-6R
	for mharc-grub-devel@gnu.org; Wed, 13 May 2020 05:04:55 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:38442)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jacob.kroon@gmail.com>)
 id 1jYnJt-0006aL-Mz
 for grub-devel@gnu.org; Wed, 13 May 2020 05:04:53 -0400
Received: from mail-lf1-x143.google.com ([2a00:1450:4864:20::143]:45962)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <jacob.kroon@gmail.com>)
 id 1jYnJs-0000lk-E5
 for grub-devel@gnu.org; Wed, 13 May 2020 05:04:53 -0400
Received: by mail-lf1-x143.google.com with SMTP id a4so12957054lfh.12
 for <grub-devel@gnu.org>; Wed, 13 May 2020 02:04:51 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=from:to:subject:date:message-id:mime-version
 :content-transfer-encoding;
 bh=seCzGbDhNPpFYur6D61AWfHXJo9YW/DprcDtmHVcU1g=;
 b=I5KjE6ZJ1PdRH8DrbN/2/G/YCYYvMUcEyE8ZLghVfFHDNRLAklRhiI3p1rF2lZL+3E
 qektOyGItoe7LSGGdg/Ag7A8BRTwDz63MraebQFSacGIurlgHbmHVm2hsMVuv1O1e3kT
 kdqFxQaJQPkAODmlXuVQ7kO/PRrJ0HIYBp+/9V5QBfFFahHgrsBNV/9e3H0ZhBNWvJ44
 7F6joIWjkJSW2dii2aJxV3q/64HiBDuYqO6GsKEDnEKl+I00aJ0adjGxdu3qltXKGsq6
 XVzfkODvDupn+8Bw619SmMvRZ+7wwQVaj3qKunj6ohbHeHAsKKnAf2SWBmEJTWTP5Tbr
 QbFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:subject:date:message-id:mime-version
 :content-transfer-encoding;
 bh=seCzGbDhNPpFYur6D61AWfHXJo9YW/DprcDtmHVcU1g=;
 b=SS9pA8SIUmkQ7oJKgybr0phCpXOV7+SV4WmxTMqRnj664ZjJCGM/qkQIPOsMWlGKXu
 xnHJXR+6mhdvl8UoZpeXkFeRqAcIw1IxzASaeejmChwJ94I6xdNjovniwskO2VCC1Fv8
 CG0HBccYemxqwDWEf4kgGdsdH1PI3wuhAIECu41/Gi2lswJjKbEqoUYGfmb7Aynum98g
 NYLyDQ1+auxvC0o385sR+2BWB/JdfkcF5uNYwqjDkWK48PCnrGB7DW34qofGBquvt1//
 YpzGC1HodjIUhetSk8XoI1dliHpzDcVssPxD4XTDFU82qgVaLi6GCrJxLN/0yFzYBE1K
 PxEg==
X-Gm-Message-State: AOAM532SDILuryGjN8/rC1NOSGyS0ZrrQyez/LFUidEPFqvr4D1c8DEQ
 mlTwFAPyy/HcJmGd3Gv7YxADgvJQUxI=
X-Google-Smtp-Source: ABdhPJw74sKiasu3SNp51qsK/dX/MxtnPJiwPZwCdse5FnTfVqmabDWsjvZ6MtFYD/BhmMTgxbBteg==
X-Received: by 2002:a19:4f02:: with SMTP id d2mr17263192lfb.180.1589360689735; 
 Wed, 13 May 2020 02:04:49 -0700 (PDT)
Received: from localhost.localdomain ([213.185.29.22])
 by smtp.gmail.com with ESMTPSA id s27sm13959813ljo.80.2020.05.13.02.04.48
 for <grub-devel@gnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 13 May 2020 02:04:48 -0700 (PDT)
From: Jacob Kroon <jacob.kroon@gmail.com>
To: grub-devel@gnu.org
Subject: [PATCH] docs/grub: Support for probing partition UUID on MSDOS disks
Date: Wed, 13 May 2020 11:04:37 +0200
Message-Id: <20200513090437.225936-1-jacob.kroon@gmail.com>
X-Mailer: git-send-email 2.26.2
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::143;
 envelope-from=jacob.kroon@gmail.com; helo=mail-lf1-x143.google.com
X-detected-operating-system: by eggs.gnu.org: No matching host in p0f cache.
 That's all we know.
X-Spam_score_int: -7
X-Spam_score: -0.8
X-Spam_bar: /
X-Spam_report: (-0.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_PASS=-0.001,
 TRACKER_ID=1.306 autolearn=_AUTOLEARN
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
X-List-Received-Date: Wed, 13 May 2020 09:04:53 -0000

Support was implemented in commit

c7cb11b2198a07098143ecc67b19497ba25df28f

Signed-off-by: Jacob Kroon <jacob.kroon@gmail.com>
---
 docs/grub.texi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/docs/grub.texi b/docs/grub.texi
index d6408d242..c93613460 100644
--- a/docs/grub.texi
+++ b/docs/grub.texi
@@ -4858,7 +4858,7 @@ a rest.
 Retrieve device information. If option @option{--set} is given, assign result
 to variable @var{var}, otherwise print information on the screen.
 
-The option @option{--part-uuid} is currently only implemented for GPT-formatted disks.
+The option @option{--part-uuid} is currently only implemented for MSDOS and GPT formatted disks.
 @end deffn
 
 

