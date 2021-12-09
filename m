Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mvN16-0002UE-K2
	for mharc-grub-devel@gnu.org; Thu, 09 Dec 2021 12:15:36 -0500
Received: from eggs.gnu.org ([209.51.188.92]:44898)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1mvN0y-0002Kz-Ik
 for grub-devel@gnu.org; Thu, 09 Dec 2021 12:15:31 -0500
Received: from [2607:f8b0:4864:20::835] (port=46964
 helo=mail-qt1-x835.google.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1mvN0v-0005AB-Oz
 for grub-devel@gnu.org; Thu, 09 Dec 2021 12:15:27 -0500
Received: by mail-qt1-x835.google.com with SMTP id m25so5894489qtq.13
 for <grub-devel@gnu.org>; Thu, 09 Dec 2021 09:15:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=B9Bjpcqqb4Lr7ArOnTsD8ycumYDniO26u6/OWWbHqPI=;
 b=YIMpGWhALr4buFecqJ/0q+WolZU8WnHvrg7J4JO6wZJm4SvxeNc+Oi7giWx3Ef8RkW
 ME8OmiXZiIMQ39dC94xLyED1IMXf9yBxvi84UgYQ7xvu4zb0JWoiNP2iuqb6Fhh/do6v
 vt9i2/zkqPzIf8lt7CaszR7TjujGvAe5A6/POeI5wBnTg4R0UkFm1/O9wWeq3IWD6jMv
 QQ6RWMJ5EH/sDahdzuRR0Han9P9zdDP6gtKXTyFuAJyTVRW0vvdOPeQlyBhd2bF5EhnI
 MoQujdsIquzuqWzF+5litoNOFWLxj2I9H/SUqDDvJa7Z0sEAnsuNLtb0SrbQjiKJsCXC
 sIrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=B9Bjpcqqb4Lr7ArOnTsD8ycumYDniO26u6/OWWbHqPI=;
 b=rzEqvuh9j/oFAFaq1cwxAM1Xn6ID5uexgul0JdsoJyPEhexw95AVWoQHaKm2SeyMc7
 DRueF9D2FvAPbanPUOjdGHu7TFaX8SlxqaWkEkoCHYVny7BXBBJ6k7PyGxpzzwtUSQ4S
 ZRdgJzsG3gvZBqDhO6rOtAuetb36lmDVhqpe72nnSbKaEoQbZ+N+YLbkm9T5C7Gs/ccy
 UPLbFK7nDJi2C9lEIDr4bJoNkQNKJdb33mEjYWYeZGFDWA7s4hbnMFCn9Ip1Bx2ubtBQ
 mx6+tqYtBjY/v4nsBS5MmofCXD0yaZtn82Cp4oiy0ZN11iSoDb+QVoqlh+EZqQXO2KfE
 IzFQ==
X-Gm-Message-State: AOAM531lqGu9aceKZFk6k9COm1T6W6rbMgkSQnMNzS0szFZ6vOjd7oG8
 Pp1q1tqwiv14srIXjN+Kn9ofyg==
X-Google-Smtp-Source: ABdhPJwRpFFwqcTXMVrPS1M/T2ZBSH+KJau9oJ/BGrGFdTiUJ+/Noj9H3mw9VrJMpF8GbD3LoGUnTA==
X-Received: by 2002:a05:622a:1103:: with SMTP id
 e3mr20091758qty.378.1639070124908; 
 Thu, 09 Dec 2021 09:15:24 -0800 (PST)
Received: from localhost.localdomain ([37.218.244.251])
 by smtp.gmail.com with ESMTPSA id m9sm151839qkn.59.2021.12.09.09.15.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 09 Dec 2021 09:15:24 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <dkiper@net-space.pl>,
	grub-devel@gnu.org
Cc: Denis 'GNUtoo' Carikli <GNUtoo@cyberdimension.org>,
 Patrick Steinhardt <ps@pks.im>,
 James Bottomley <James.Bottomley@HansenPartnership.com>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH v5 5/9] cryptodisk: Improve cryptomount -u error message
Date: Thu,  9 Dec 2021 11:14:54 -0600
Message-Id: <53a2d29b494cdf476f6cccf4023e015a410e6f83.1639069499.git.development@efficientek.com>
X-Mailer: git-send-email 2.27.0
In-Reply-To: <cover.1639069499.git.development@efficientek.com>
References: <cover.1639069499.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Host-Lookup-Failed: Reverse DNS lookup failed for 2607:f8b0:4864:20::835
 (failed)
Received-SPF: pass client-ip=2607:f8b0:4864:20::835;
 envelope-from=development@efficientek.com; helo=mail-qt1-x835.google.com
X-Spam_score_int: -10
X-Spam_score: -1.1
X-Spam_bar: -
X-Spam_report: (-1.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, PDS_HP_HELO_NORDNS=0.001, RCVD_IN_DNSWL_NONE=-0.0001,
 RDNS_NONE=0.793, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
X-List-Received-Date: Thu, 09 Dec 2021 17:15:31 -0000

When a cryptmount is specified with a UUID, but no cryptodisk backends find
a disk with that UUID, return a more detailed message giving telling the
user that they might not have a needed cryptobackend module loaded.

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 grub-core/disk/cryptodisk.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/grub-core/disk/cryptodisk.c b/grub-core/disk/cryptodisk.c
index f71bc62eb..a5f1b0978 100644
--- a/grub-core/disk/cryptodisk.c
+++ b/grub-core/disk/cryptodisk.c
@@ -1159,7 +1159,7 @@ grub_cmd_cryptomount (grub_extcmd_context_t ctxt, int argc, char **args)
 	   */
 	  grub_error_pop ();
 	  if (grub_errno == GRUB_ERR_NONE)
-	    return grub_error (GRUB_ERR_BAD_ARGUMENT, "no such cryptodisk found");
+	    return grub_error (GRUB_ERR_BAD_ARGUMENT, "no such cryptodisk found, perhaps a needed disk or cryptodisk module is not loaded");
 	}
       return grub_errno;
     }
-- 
2.27.0


