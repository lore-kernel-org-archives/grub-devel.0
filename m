Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pu9cL-0002MV-EP
	for mharc-grub-devel@gnu.org; Wed, 03 May 2023 06:21:49 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rmetrich@redhat.com>)
 id 1pu9cJ-0002IG-5Z
 for grub-devel@gnu.org; Wed, 03 May 2023 06:21:47 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rmetrich@redhat.com>)
 id 1pu9cH-0007bZ-1t
 for grub-devel@gnu.org; Wed, 03 May 2023 06:21:46 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1683109303;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=/hMGlLBxs+Ra5VH5XCM9+bwEDOT/1GFr3rE2SXlnnMc=;
 b=KmobDkAft0eNoLboPhcznVEj4wWxFjB64TDuniV9D4xFkWasyA/fnG/G4TbT+jE/aDZ4LG
 yhWdVC/NjYS6+eIpyoYUm+CnRhd7ptUABXqHjFY54E4mpLOrxLk2tNEF579bso7bx6587N
 qcMMVo0C2UtY7KLnamYb5hiTK4iHDCA=
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-622-2pRRWqicMfuIljndLDdkQQ-1; Wed, 03 May 2023 06:21:42 -0400
X-MC-Unique: 2pRRWqicMfuIljndLDdkQQ-1
Received: by mail-wm1-f72.google.com with SMTP id
 5b1f17b1804b1-3f16ef3bf06so15777545e9.3
 for <grub-devel@gnu.org>; Wed, 03 May 2023 03:21:42 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1683109301; x=1685701301;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=/hMGlLBxs+Ra5VH5XCM9+bwEDOT/1GFr3rE2SXlnnMc=;
 b=MjRWWhv7T+UjinZTJhbLlqCKWW73o6ik06/5sqm8e89YeoM0t/GzLmVTw0eYFE7wSI
 u4E4IibTzL6zZmCMpVuXNZ3hSCPMRx/QE8TpNNBIFcEcSftwy3WtKjiajwlk0vpMFpKg
 vCuhcvlhWMsJZwXO3J8V0sm7UttH8ARe1IiuYk9jmnxeyb3EJd1zfMsAJ09LNBwvGglz
 ZaASXWUn7KpflSewd4D99XwWjeqzrv59Ca3GbEw+toV/g/1lUaCIcPCuUOqSb5Fe+Lzq
 ZLnK8WgCOiw9ZlquAv5Ctr7Wdmc6a+CY7Dvob8HLiw6zDI4tufbWZ0vU9zDnJQ3iPANS
 /tUg==
X-Gm-Message-State: AC+VfDzfXK/E8Y2dSb0k+TxmQaQligFzF2fJjPxt1YDT9N7DOdVd7orh
 8X1VJQhmHQmBdaQVc7eaIkELLobEAcnVTwHp/u98DXliUGNtRB/h5UbDBiNYf/wMELn6Xsi/Wgj
 69gVuT+36p4DTJ5GLl/x5CU3qeS89dgUVj4C6L3qMr+o3m6D7wvJX48jlMQYqmFDcpdAtqhs=
X-Received: by 2002:a7b:c7d0:0:b0:3f1:cfea:fd49 with SMTP id
 z16-20020a7bc7d0000000b003f1cfeafd49mr14434908wmk.1.1683109301183; 
 Wed, 03 May 2023 03:21:41 -0700 (PDT)
X-Google-Smtp-Source: ACHHUZ6bl2TGoGA7wP49bRCtjIgYUBImqN2ov2hRWU5mkJVaPLwUIIfbx8t7VrnKJisXGYxbs4vJzA==
X-Received: by 2002:a7b:c7d0:0:b0:3f1:cfea:fd49 with SMTP id
 z16-20020a7bc7d0000000b003f1cfeafd49mr14434886wmk.1.1683109300768; 
 Wed, 03 May 2023 03:21:40 -0700 (PDT)
Received: from p1.redhat.com (ip-62-129-184-28.evc.net. [62.129.184.28])
 by smtp.gmail.com with ESMTPSA id
 f12-20020a7bcc0c000000b003f17848673fsm1439618wmh.27.2023.05.03.03.21.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 03 May 2023 03:21:40 -0700 (PDT)
From: =?UTF-8?q?Renaud=20M=C3=A9trich?= <rmetrich@redhat.com>
To: grub-devel@gnu.org
Cc: =?UTF-8?q?Renaud=20M=C3=A9trich?= <rmetrich@redhat.com>,
 dkiper@net-space.pl
Subject: [PATCH v2 1/3] dns: simplify error handling of recv_hook() function
Date: Wed,  3 May 2023 12:21:29 +0200
Message-Id: <20230503102131.59126-1-rmetrich@redhat.com>
X-Mailer: git-send-email 2.40.1
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=170.10.133.124; envelope-from=rmetrich@redhat.com;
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
X-List-Received-Date: Wed, 03 May 2023 10:21:47 -0000

Signed-off-by: Renaud Métrich <rmetrich@redhat.com>
---
 grub-core/net/dns.c | 48 ++++++++++++++-------------------------------
 1 file changed, 15 insertions(+), 33 deletions(-)

diff --git a/grub-core/net/dns.c b/grub-core/net/dns.c
index afa389494..f28d1099f 100644
--- a/grub-core/net/dns.c
+++ b/grub-core/net/dns.c
@@ -262,42 +262,26 @@ recv_hook (grub_net_udp_socket_t sock __attribute__ ((unused)),
      We may get multiple responses due to network condition, so check here
      and quit early. */
   if (*data->addresses)
-    {
-      grub_netbuff_free (nb);
-      return GRUB_ERR_NONE;
-    }
+    goto out;
 
   head = (struct dns_header *) nb->data;
   ptr = (grub_uint8_t *) (head + 1);
   if (ptr >= nb->tail)
-    {
-      grub_netbuff_free (nb);
-      return GRUB_ERR_NONE;
-    }
+    goto out;
 
   if (head->id != data->id)
-    {
-      grub_netbuff_free (nb);
-      return GRUB_ERR_NONE;
-    }
+    goto out;
   if (!(head->flags & FLAGS_RESPONSE) || (head->flags & FLAGS_OPCODE))
-    {
-      grub_netbuff_free (nb);
-      return GRUB_ERR_NONE;
-    }
+    goto out;
   if (head->ra_z_r_code & ERRCODE_MASK)
     {
       data->dns_err = 1;
-      grub_netbuff_free (nb);
-      return GRUB_ERR_NONE;
+      goto out;
     }
   for (i = 0; i < grub_be_to_cpu16 (head->qdcount); i++)
     {
       if (ptr >= nb->tail)
-	{
-	  grub_netbuff_free (nb);
-	  return GRUB_ERR_NONE;
-	}
+	goto out;
       while (ptr < nb->tail && !((*ptr & 0xc0) || *ptr == 0))
 	ptr += *ptr + 1;
       if (ptr < nb->tail && (*ptr & 0xc0))
@@ -310,8 +294,7 @@ recv_hook (grub_net_udp_socket_t sock __attribute__ ((unused)),
   if (!*data->addresses)
     {
       grub_errno = GRUB_ERR_NONE;
-      grub_netbuff_free (nb);
-      return GRUB_ERR_NONE;
+      goto out;
     }
   reparse_ptr = ptr;
  reparse:
@@ -325,7 +308,7 @@ recv_hook (grub_net_udp_socket_t sock __attribute__ ((unused)),
 	{
 	  if (!*data->naddresses)
 	    grub_free (*data->addresses);
-	  return GRUB_ERR_NONE;
+	  goto out;
 	}
       ignored = !check_name (ptr, nb->data, nb->tail, data->name);
       while (ptr < nb->tail && !((*ptr & 0xc0) || *ptr == 0))
@@ -337,8 +320,7 @@ recv_hook (grub_net_udp_socket_t sock __attribute__ ((unused)),
 	{
 	  if (!*data->naddresses)
 	    grub_free (*data->addresses);
-	  grub_netbuff_free (nb);
-	  return GRUB_ERR_NONE;
+	  goto out;
 	}
       if (*ptr++ != 0)
 	ignored = 1;
@@ -358,8 +340,7 @@ recv_hook (grub_net_udp_socket_t sock __attribute__ ((unused)),
 	{
 	  if (!*data->naddresses)
 	    grub_free (*data->addresses);
-	  grub_netbuff_free (nb);
-	  return GRUB_ERR_NONE;
+	  goto out;
 	}
       if (!ignored)
 	{
@@ -400,15 +381,14 @@ recv_hook (grub_net_udp_socket_t sock __attribute__ ((unused)),
 	      if (!data->name)
 		{
 		  data->dns_err = 1;
-		  grub_errno = 0;
-		  return GRUB_ERR_NONE;
+		  grub_errno = GRUB_ERR_NONE;
+		  goto out;
 		}
 	      grub_dprintf ("dns", "CNAME %s\n", data->name);
 	      if (grub_strcmp (redirect_save, data->name) == 0)
 		{
 		  data->dns_err = 1;
-		  grub_free (redirect_save);
-		  return GRUB_ERR_NONE;
+		  goto out;
 		}
 	      goto reparse;
 	    }
@@ -440,6 +420,8 @@ recv_hook (grub_net_udp_socket_t sock __attribute__ ((unused)),
 		   *data->naddresses
 		   * sizeof (dns_cache[h].addresses[0]));
     }
+
+ out:
   grub_netbuff_free (nb);
   grub_free (redirect_save);
   return GRUB_ERR_NONE;
-- 
2.40.1


