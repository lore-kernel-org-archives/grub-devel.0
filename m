Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oP919-0001BF-3X
	for mharc-grub-devel@gnu.org; Fri, 19 Aug 2022 16:54:59 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:35242)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rharwood@redhat.com>)
 id 1oP917-00017D-OV
 for grub-devel@gnu.org; Fri, 19 Aug 2022 16:54:57 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124]:55064)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rharwood@redhat.com>)
 id 1oP913-0002MO-6g
 for grub-devel@gnu.org; Fri, 19 Aug 2022 16:54:56 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1660942490;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=7p39HVWtio1kh/YepYoq4XiY19cJs7OaO/lTIrmhjcg=;
 b=WmweCOM6UC4kvCtsEWEuSY8RTIyXPt7mOAAQw5c35ekXvXgWrhQgRGDJVW+behZZbfSXsh
 +4idSp89TaSXXxeUFHzcnyys1U8tY433/ryixt0qkAlfz/oQ+Ekmanv+Zdn0hY4Nt1ROoh
 rMklfZ5BDByXId9K7P0D/5ERIlKtk5E=
Received: from mimecast-mx02.redhat.com (mimecast-mx02.redhat.com
 [66.187.233.88]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 us-mta-325-uAjO1zSjNYCQhHFlxm9C6g-1; Fri, 19 Aug 2022 16:54:49 -0400
X-MC-Unique: uAjO1zSjNYCQhHFlxm9C6g-1
Received: from smtp.corp.redhat.com (int-mx08.intmail.prod.int.rdu2.redhat.com
 [10.11.54.8])
 (using TLSv1.2 with cipher AECDH-AES256-SHA (256/256 bits))
 (No client certificate requested)
 by mimecast-mx02.redhat.com (Postfix) with ESMTPS id 76BF3101A54E;
 Fri, 19 Aug 2022 20:54:49 +0000 (UTC)
Received: from eesha.redhat.com (unknown [10.22.32.204])
 by smtp.corp.redhat.com (Postfix) with ESMTP id 4FDA4C15BBA;
 Fri, 19 Aug 2022 20:54:49 +0000 (UTC)
From: Robbie Harwood <rharwood@redhat.com>
To: grub-devel@gnu.org
Cc: dkiper@net-space.pl,
	Robbie Harwood <rharwood@redhat.com>
Subject: [PATCH 2/2] grub.texi: Fix mismatched brackets in halt command
Date: Fri, 19 Aug 2022 16:54:38 -0400
Message-Id: <20220819205444.14525-4-rharwood@redhat.com>
In-Reply-To: <20220819205444.14525-1-rharwood@redhat.com>
References: <20220819205444.14525-1-rharwood@redhat.com>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 2.85 on 10.11.54.8
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
Content-Type: text/plain; charset="US-ASCII"; x-default=true
Received-SPF: pass client-ip=170.10.129.124; envelope-from=rharwood@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -28
X-Spam_score: -2.9
X-Spam_bar: --
X-Spam_report: (-2.9 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.082,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Fri, 19 Aug 2022 20:54:58 -0000

Signed-off-by: Robbie Harwood <rharwood@redhat.com>
---
 docs/grub.texi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/docs/grub.texi b/docs/grub.texi
index 949b5a3601..ac1f401a52 100644
--- a/docs/grub.texi
+++ b/docs/grub.texi
@@ -4800,7 +4800,7 @@ type are omitted, then the partition will be inactive.
 @node halt
 @subsection halt
 
-@deffn Command halt [@option{--no-apm}[
+@deffn Command halt [@option{--no-apm}]
 The command halts the computer. On the i386-pc target, the @option{--no-apm}
 option, or short @option{-n}, is specified, no APM BIOS call is performed.
 Otherwise, the computer is shut down using APM on that target.
-- 
2.35.1


