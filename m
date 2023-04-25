Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1prKEv-0006VZ-45
	for mharc-grub-devel@gnu.org; Tue, 25 Apr 2023 11:05:57 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rharwood@redhat.com>)
 id 1prKEj-0006Pz-H3
 for grub-devel@gnu.org; Tue, 25 Apr 2023 11:05:46 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rharwood@redhat.com>)
 id 1prKEg-0005sl-LC
 for grub-devel@gnu.org; Tue, 25 Apr 2023 11:05:45 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1682435141;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=zSMy6bM9uk8rWITKuewuvE+Lf3c0z38PC7OcVSOuvsI=;
 b=OLFuQeKhnXVJU7XXysm6SPkv4DaOT59MIAtL81oLi/h5xiZpXjtT+00kI+XP+mw+ORaFS5
 uX/P+GeLOefYW8tbxnmrOZuK2+5IvUjZDEIaUxSVqXRtcjQqgszoLOrboL4pwwwKH4n/YD
 VYC1GqefY3bipQypDE+pl7xyAHeajII=
Received: from mimecast-mx02.redhat.com (mimecast-mx02.redhat.com
 [66.187.233.88]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 us-mta-75-2lya5KAJM9SkJ8O88PsULA-1; Tue, 25 Apr 2023 11:05:37 -0400
X-MC-Unique: 2lya5KAJM9SkJ8O88PsULA-1
Received: from smtp.corp.redhat.com (int-mx02.intmail.prod.int.rdu2.redhat.com
 [10.11.54.2])
 (using TLSv1.2 with cipher AECDH-AES256-SHA (256/256 bits))
 (No client certificate requested)
 by mimecast-mx02.redhat.com (Postfix) with ESMTPS id B603D88B7B4;
 Tue, 25 Apr 2023 15:05:36 +0000 (UTC)
Received: from eesha.redhat.com (unknown [10.22.9.210])
 by smtp.corp.redhat.com (Postfix) with ESMTP id 8FC6B40C6E67;
 Tue, 25 Apr 2023 15:05:36 +0000 (UTC)
From: Robbie Harwood <rharwood@redhat.com>
To: grub-devel@gnu.org
Cc: Peter Jones <pjones@redhat.com>, dkiper@net-space.pl,
 Robbie Harwood <rharwood@redhat.com>
Subject: [PATCH v5 11/20] efinet: also use the firmware acceleration for http
Date: Tue, 25 Apr 2023 11:05:22 -0400
Message-Id: <20230425150531.330881-12-rharwood@redhat.com>
In-Reply-To: <20230425150531.330881-1-rharwood@redhat.com>
References: <20230425150531.330881-1-rharwood@redhat.com>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.1 on 10.11.54.2
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
Content-Type: text/plain; charset="US-ASCII"; x-default=true
Received-SPF: pass client-ip=170.10.129.124; envelope-from=rharwood@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -22
X-Spam_score: -2.3
X-Spam_bar: --
X-Spam_report: (-2.3 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.171,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Tue, 25 Apr 2023 15:05:47 -0000

From: Peter Jones <pjones@redhat.com>

Signed-off-by: Peter Jones <pjones@redhat.com>
Signed-off-by: Robbie Harwood <rharwood@redhat.com>
---
 grub-core/net/efi/net.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/grub-core/net/efi/net.c b/grub-core/net/efi/net.c
index 012dc654c5..9ea7ed141f 100644
--- a/grub-core/net/efi/net.c
+++ b/grub-core/net/efi/net.c
@@ -1307,7 +1307,10 @@ grub_efi_net_boot_from_https (void)
 	  && (subtype == GRUB_EFI_URI_DEVICE_PATH_SUBTYPE))
 	{
 	  grub_efi_uri_device_path_t *uri_dp = (grub_efi_uri_device_path_t *) dp;
-	  return (grub_strncmp ((const char*) uri_dp->uri, "https://", sizeof ("https://") - 1) == 0) ? 1 : 0;
+
+	  grub_dprintf ("efinet", "url:%s\n", (const char *) uri_dp->uri);
+	  return (grub_strncmp ((const char *) uri_dp->uri, "https://", sizeof ("https://") - 1) == 0 ||
+	          grub_strncmp ((const char *) uri_dp->uri, "http://", sizeof ("http://") - 1) == 0);
 	}
 
       if (GRUB_EFI_END_ENTIRE_DEVICE_PATH (dp))
-- 
2.40.0


