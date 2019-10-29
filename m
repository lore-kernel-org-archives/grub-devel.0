Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1iPSIP-000857-RZ
	for mharc-grub-devel@gnu.org; Tue, 29 Oct 2019 10:16:29 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:60411)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <javierm@redhat.com>) id 1iPSIM-0007zB-2M
 for grub-devel@gnu.org; Tue, 29 Oct 2019 10:16:27 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <javierm@redhat.com>) id 1iPSIK-00014i-QC
 for grub-devel@gnu.org; Tue, 29 Oct 2019 10:16:25 -0400
Received: from mx1.redhat.com ([209.132.183.28]:57812)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <javierm@redhat.com>) id 1iPSIK-00013B-IM
 for grub-devel@gnu.org; Tue, 29 Oct 2019 10:16:24 -0400
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72])
 (using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
 (No client certificate requested)
 by mx1.redhat.com (Postfix) with ESMTPS id B064285537
 for <grub-devel@gnu.org>; Tue, 29 Oct 2019 14:16:23 +0000 (UTC)
Received: by mail-wm1-f72.google.com with SMTP id o8so928546wmc.2
 for <grub-devel@gnu.org>; Tue, 29 Oct 2019 07:16:23 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=qNwn18yhCDWxhjezKGC2GcXl7Rte8cFhEQqUhK+Y7Zg=;
 b=k3f4QjhrgZUFbR/y6Gy8oHwoHXNYH6k4gB5m4XiOfH8ahN2OC5OX/uQaur9GABLbdF
 oi2OAA0FpHEzmKpsXwtjKzKm/PEuPo3TvrZQvH2aPFfFEPHmj2nDZutEjqiJsia79Xzb
 JESKuySXHfyBO+IShn5pjMJV6yJYvBIfr0vsTLZPHvX3y0qRmM+BN+X6bQJv45Q/eNru
 wpEHQXo/pFDnzdEnDrPYZw+7OrreGQ2WN8r4HIhDiowxrXQJujLaiqcgOHrD4V8Q3UOV
 06BGDjvEO+42fuWiCHda3cv1bXGXbPADaWk9xYpOmaTP8L5fkbjwP/wnl/cjWpcGn3Q7
 CDEg==
X-Gm-Message-State: APjAAAUaO/4/0EAq8rjNjRhamd4vunPHhSWaL5TJBnyPTC1pOiv+au+q
 9zav2pyuy+ZF9ky9eRjPK0xPEHDQwpDAZIUgWmeSHXpaOSKAOHBl4KAQYDZHlo1Vr9FtY7uevLJ
 I0UkzfvQCT1M=
X-Received: by 2002:a7b:c011:: with SMTP id c17mr4454000wmb.95.1572358582162; 
 Tue, 29 Oct 2019 07:16:22 -0700 (PDT)
X-Google-Smtp-Source: APXvYqz6PRSfRQRdTe2f6fNPcLQ3Pwye18jSNIQuWjzD6Kwd7iEnj8Ip4AdOilRTAClZVTJooza/0g==
X-Received: by 2002:a7b:c011:: with SMTP id c17mr4453980wmb.95.1572358581977; 
 Tue, 29 Oct 2019 07:16:21 -0700 (PDT)
Received: from minerva.redhat.com ([90.168.169.92])
 by smtp.gmail.com with ESMTPSA id s17sm2965808wmh.3.2019.10.29.07.16.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Oct 2019 07:16:20 -0700 (PDT)
From: Javier Martinez Canillas <javierm@redhat.com>
To: grub-devel@gnu.org
Cc: Vladimir Serbinenko <phcoder@gmail.com>,
 Daniel Kiper <daniel.kiper@oracle.com>,
 Paulo Flabiano Smorigo <pfsmorigo@br.ibm.com>,
 Javier Martinez Canillas <javierm@redhat.com>
Subject: [PATCH v5 2/5] net/dhcp: Consistently use decimal numbers for
 DHCP/BOOTP options enum
Date: Tue, 29 Oct 2019 15:16:09 +0100
Message-Id: <20191029141612.29488-3-javierm@redhat.com>
X-Mailer: git-send-email 2.21.0
In-Reply-To: <20191029141612.29488-1-javierm@redhat.com>
References: <20191029141612.29488-1-javierm@redhat.com>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
 [fuzzy]
X-Received-From: 209.132.183.28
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
X-List-Received-Date: Tue, 29 Oct 2019 14:16:28 -0000

The DHCP Options and BOOTP Vendor Extensions enum values are a mixture of
decimal and hexadecimal numbers. Change this to consistently use decimal
numbers for all since that is how these values are defined by RFC 2132.

Suggested-by: Daniel Kiper <daniel.kiper@oracle.com>
Signed-off-by: Javier Martinez Canillas <javierm@redhat.com>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

---

Changes in v5:
- Add Reviewed-by from Daniel Kiper to patch #2.

Changes in v4:
- Use decimal instead of hexadecimal numbers to be consistent with RFC 21=
32.

Changes in v3:
- Add patch to cleanup bootp/dhcp options enum.

Changes in v2: None

 include/grub/net.h | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git include/grub/net.h include/grub/net.h
index 4a9069a1474..b5fedb28b9c 100644
--- include/grub/net.h
+++ include/grub/net.h
@@ -454,14 +454,14 @@ struct grub_net_bootp_packet
=20
 enum
   {
-    GRUB_NET_BOOTP_PAD =3D 0x00,
-    GRUB_NET_BOOTP_NETMASK =3D 0x01,
-    GRUB_NET_BOOTP_ROUTER =3D 0x03,
-    GRUB_NET_BOOTP_DNS =3D 0x06,
-    GRUB_NET_BOOTP_HOSTNAME =3D 0x0c,
-    GRUB_NET_BOOTP_DOMAIN =3D 0x0f,
-    GRUB_NET_BOOTP_ROOT_PATH =3D 0x11,
-    GRUB_NET_BOOTP_EXTENSIONS_PATH =3D 0x12,
+    GRUB_NET_BOOTP_PAD =3D 0,
+    GRUB_NET_BOOTP_NETMASK =3D 1,
+    GRUB_NET_BOOTP_ROUTER =3D 3,
+    GRUB_NET_BOOTP_DNS =3D 6,
+    GRUB_NET_BOOTP_HOSTNAME =3D 12,
+    GRUB_NET_BOOTP_DOMAIN =3D 15,
+    GRUB_NET_BOOTP_ROOT_PATH =3D 17,
+    GRUB_NET_BOOTP_EXTENSIONS_PATH =3D 18,
     GRUB_NET_DHCP_REQUESTED_IP_ADDRESS =3D 50,
     GRUB_NET_DHCP_OVERLOAD =3D 52,
     GRUB_NET_DHCP_MESSAGE_TYPE =3D 53,
@@ -469,7 +469,7 @@ enum
     GRUB_NET_DHCP_PARAMETER_REQUEST_LIST =3D 55,
     GRUB_NET_DHCP_TFTP_SERVER_NAME =3D 66,
     GRUB_NET_DHCP_BOOTFILE_NAME =3D 67,
-    GRUB_NET_BOOTP_END =3D 0xff
+    GRUB_NET_BOOTP_END =3D 255
   };
=20
 struct grub_net_network_level_interface *
--=20
2.21.0


