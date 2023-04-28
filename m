Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1psLwr-0000Mz-Q7
	for mharc-grub-devel@gnu.org; Fri, 28 Apr 2023 07:07:33 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rmetrich@redhat.com>)
 id 1psLwn-0000Fu-N8
 for grub-devel@gnu.org; Fri, 28 Apr 2023 07:07:31 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rmetrich@redhat.com>)
 id 1psLwh-0006uc-HJ
 for grub-devel@gnu.org; Fri, 28 Apr 2023 07:07:28 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1682680041;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=1D2LwuuTRgqkRrolhvN1legio58uXYBhmNTqFGjFz/0=;
 b=EWLU6+JuGQsczOqImgKIq8q5Pcd4txN9Zh06U7yCYbHgFjosfXzUm0YoyJhyIJUK0rFYKx
 aGhQOe3MBKsjhzPuYb8Wn6OIoEcSRvlqkn9TYBbCzReOGQykJHKjFj70M9Kk9s8VvnFFFQ
 rPZwMDQR60NIxxk3Cjrr6kmYnVaypw4=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-187-Tt32XE95N_OiZ65nUqNijw-1; Fri, 28 Apr 2023 07:06:09 -0400
X-MC-Unique: Tt32XE95N_OiZ65nUqNijw-1
Received: by mail-wm1-f70.google.com with SMTP id
 5b1f17b1804b1-3f080f53c49so56725495e9.0
 for <grub-devel@gnu.org>; Fri, 28 Apr 2023 04:06:08 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1682679967; x=1685271967;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=1D2LwuuTRgqkRrolhvN1legio58uXYBhmNTqFGjFz/0=;
 b=cQcD22fHRTzARJiTNh5ooYx/kuBN6yA4yqohwqkgp+VxYtpDhCYQM9NwXHcyDHh3P7
 iT/TORzXb0rFRZrxjSR1TI9JSyjcEKPzGeNT9MJ+c4MegSorO7YwnnmdsVZP9su4jVYG
 eY/+a7VmjN3Srf6jv/OM/3QjwXOsqz+1EAojA21XCBLLYgDVqmEa0vqZ6wwhQ6VhEd0p
 Qmtzi7GOnIVUKoJWDHSWP/Q7oCNWd4mCRmbEuk383lrPhV0JxV16lDIuh7ucRWa5Ioub
 7YQaIxWhCCmrmzpegCUMw04o4fzyBbJvKDjTFMKk5e1RIYdiUoJNfiYEzgJ9zkMKl8/6
 QhPA==
X-Gm-Message-State: AC+VfDwQL2DlQ/qLhoqIKWwvkaGTSV5tfobHyO6FjkDaeXGviJFKCkhQ
 rtvQjJP1XI/X7XxhE+U+nDv++qlIp1EhhWfaCYKZlt5YDksCVvntxqX9sv5uVoUqiVyOfjNJxzK
 ZyzROBvBSWWJWRafREY1B9afaWrTxdhUidkmXSY7U/ZqGHyk3i3piunMVrnmFI7TdCvSUftA=
X-Received: by 2002:a05:600c:224e:b0:3ea:d620:570a with SMTP id
 a14-20020a05600c224e00b003ead620570amr4148788wmm.38.1682679967669; 
 Fri, 28 Apr 2023 04:06:07 -0700 (PDT)
X-Google-Smtp-Source: ACHHUZ4qcLY9lEv8hREe1vY47hl9QctXvFb/93TJ0OnjABUeD5WasoC2qjNKTQwQRe6veaSSmZhvEQ==
X-Received: by 2002:a05:600c:224e:b0:3ea:d620:570a with SMTP id
 a14-20020a05600c224e00b003ead620570amr4148766wmm.38.1682679967248; 
 Fri, 28 Apr 2023 04:06:07 -0700 (PDT)
Received: from p1.redhat.com (ip-62-129-184-28.evc.net. [62.129.184.28])
 by smtp.gmail.com with ESMTPSA id
 v11-20020a1cf70b000000b003f25b40fc24sm9523182wmh.6.2023.04.28.04.06.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 28 Apr 2023 04:06:06 -0700 (PDT)
From: =?UTF-8?q?Renaud=20M=C3=A9trich?= <rmetrich@redhat.com>
To: grub-devel@gnu.org
Cc: =?UTF-8?q?Renaud=20M=C3=A9trich?= <rmetrich@redhat.com>,
 dkiper@net-space.pl
Subject: [PATCH v1] dns: fixed removal of DNS server
Date: Fri, 28 Apr 2023 13:05:37 +0200
Message-Id: <20230428110537.227484-1-rmetrich@redhat.com>
X-Mailer: git-send-email 2.40.0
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
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H2=-0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01,
 T_SPF_HELO_TEMPERROR=0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Fri, 28 Apr 2023 11:07:32 -0000

Deleting the DNS server, weI get the following error message:
-------- 8< ---------------- 8< ---------------- 8< ---------------- 8< --------
grub> net_del_dns 192.168.122.1
error: ../../grub-core/net/dns.c:646:no DNS reply received.
-------- 8< ---------------- 8< ---------------- 8< ---------------- 8< --------

This happens because the implementation is broken, it does a "add" internally.

Signed-off-by: Renaud Métrich <rmetrich@redhat.com>
---
 grub-core/net/dns.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/grub-core/net/dns.c b/grub-core/net/dns.c
index afa389494..e51682dc6 100644
--- a/grub-core/net/dns.c
+++ b/grub-core/net/dns.c
@@ -765,11 +765,14 @@ grub_cmd_del_dns (struct grub_command *cmd __attribute__ ((unused)),
 
   if (argc != 1)
     return grub_error (GRUB_ERR_BAD_ARGUMENT, N_("one argument expected"));
-  err = grub_net_resolve_address (args[1], &server);
+
+  err = grub_net_resolve_address (args[0], &server);
   if (err)
     return err;
 
-  return grub_net_add_dns_server (&server);
+  grub_net_remove_dns_server (&server);
+
+  return GRUB_ERR_NONE;
 }
 
 static grub_command_t cmd, cmd_add, cmd_del, cmd_list;
-- 
2.40.0


