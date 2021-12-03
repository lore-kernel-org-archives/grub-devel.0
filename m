Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mt3hT-0002mA-7D
	for mharc-grub-devel@gnu.org; Fri, 03 Dec 2021 03:13:47 -0500
Received: from eggs.gnu.org ([209.51.188.92]:42364)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1mt3hP-0002lu-Pe
 for grub-devel@gnu.org; Fri, 03 Dec 2021 03:13:44 -0500
Received: from de-smtp-delivery-102.mimecast.com ([194.104.111.102]:23410)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1mt3hM-00047h-J2
 for grub-devel@gnu.org; Fri, 03 Dec 2021 03:13:43 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com;
 s=mimecast20200619; t=1638519217;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=Pmhk8epl+1rJVywkxHNvBmKB21m84pUCLjuDepXq2IM=;
 b=XB0eKSale/VdhVAJa/tqJMkayMr5GiqkzsLljyssMFxBwYdQx60bnxPqpyPfQvJnDh2dFJ
 165V4oll0dtH5oHvhBslhP868fhR6wFa7UtLMQ76R/VB/JG6k4iPaSXoHugiFIB7rtS7fC
 3zQWP57mThgKJVE1eYnyGk8K3N7FIuc=
Received: from EUR02-VE1-obe.outbound.protection.outlook.com
 (mail-ve1eur02lp2059.outbound.protection.outlook.com [104.47.6.59]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 de-mta-40-X7RkqeBHO624GSYPcItbrQ-1; Fri, 03 Dec 2021 09:13:36 +0100
X-MC-Unique: X7RkqeBHO624GSYPcItbrQ-1
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=R3MHYFVfQAUAmeFKmsaXP0gVY+qq/XWFaZYvnn6FVLRrc9CFQBj/U8hmBiEAowVr63rt8OITppAi4xxaq/BDfEI2vusjjqamS4MezqpPO+9WaI/0K41Vcy7a9d9FGJMdY8Nqsmm0aTsqC+oVQB9DR14zuJBzppLGiymKHkfW5JrI1PnGJGPWHPDQy2MzUf1FpOpw2JTmaOfY1I144i39DAg6MbD/YI7j0+aE1inr6smJqGDToEReAJU/XTK4GTI1vQRMtkqr1VmqrG25OQduiPV7elGyUZWTDh+iSw6epKhYa/xz8pSbI4qUGq+XWaEusaoH7BZJiWAtbUO5TeVKZg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=H+x40PJlhTAyaO6dEeEjvMK0rBHGqJpJ40dXN+DOobI=;
 b=TdqzDGTISQfRBsArJVTUnmaXa12RCUNgb2MPiMIPFKSG/sIyhNnVvjSRDRSwCVptd7/+SQN6sQP/naLUuMBaS4wSu2fW6rrzwRhfuVf/sOHisSdaC9ELVYwDZvS6Z4vnuT5zLvD/a2rDYpTXM7nHvfK4JfW1cZmctucvTHXCmD37ndhUZUzbK3nfmypzRTMLOQQyWeS6k9pcyC6ub3phZHzVB7byQbgBCGb0qjjLTnyfOZQ+X8vf1S1oNs1UP41qnGRwdeq+YjgP7awUg5n7xQNJc5fxy9UqjYRJ5NSd1ABcPFqep5nvD6OkQxSsix2GB+KNIPGehILKciIK0RUm1Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=suse.com; dmarc=pass action=none header.from=suse.com;
 dkim=pass header.d=suse.com; arc=none
Authentication-Results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=suse.com;
Received: from DU2PR04MB9081.eurprd04.prod.outlook.com (2603:10a6:10:2f0::13)
 by DU2PR04MB8615.eurprd04.prod.outlook.com (2603:10a6:10:2da::23)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.4734.19; Fri, 3 Dec
 2021 08:13:34 +0000
Received: from DU2PR04MB9081.eurprd04.prod.outlook.com
 ([fe80::a0d2:ba21:3a3f:6478]) by DU2PR04MB9081.eurprd04.prod.outlook.com
 ([fe80::a0d2:ba21:3a3f:6478%3]) with mapi id 15.20.4755.016; Fri, 3 Dec 2021
 08:13:34 +0000
From: Michael Chang <mchang@suse.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
CC: Marcel Kolaja <mkolaja@redhat.com>
Subject: [PATCH] grub-mkconfig: restore umask for grub.cfg
Date: Fri,  3 Dec 2021 16:13:28 +0800
Message-ID: <20211203081328.27214-1-mchang@suse.com>
X-Mailer: git-send-email 2.31.1
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain
X-ClientProxiedBy: HK2PR02CA0154.apcprd02.prod.outlook.com
 (2603:1096:201:1f::14) To DU2PR04MB9081.eurprd04.prod.outlook.com
 (2603:10a6:10:2f0::13)
MIME-Version: 1.0
Received: from localhost (2001:b011:30d0:3d49:6600:6aff:fe77:a7be) by
 HK2PR02CA0154.apcprd02.prod.outlook.com (2603:1096:201:1f::14) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.20.4755.14 via Frontend Transport; Fri, 3 Dec 2021 08:13:33 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: fc2c0026-debc-4cc3-4b31-08d9b634ccff
X-MS-TrafficTypeDiagnostic: DU2PR04MB8615:
X-Microsoft-Antispam-PRVS: <DU2PR04MB86151BA1575AECAA2DCEFCC5AB6A9@DU2PR04MB8615.eurprd04.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:7219;
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: JZgbjSt6zR464mCDgGxeDuQD55AeKWbj9RsHPRBI+qPTqzZMZ7pD/OVJjVnyvEqZQQm/So5CvaUo9D6u6cvFViXK5GFLIp3dOs+tBCend3F6B9wmB57j8zGcWQ4Cdbzuat2EiYw0e5FJV2VeobAkqujHwsA1FHZIcEvKZjdOM4VMEITzcJQx9QaFHU9ZCER4KHJjiHpJD3tEw74+c9Ykakl2kYlZyN13GL4og1r3oEfZ9YU9AOwIGw7VpYb9BB+pcskrComDRyw6dSxm5cjdbxP8JeALSi9WnUgsxYIOUItfEP/u52REXHMwqrAZAjOJ9j1Ae5ooCc1pzcwWio42XplDgILxEIQv4vfdxmddXGDdQpPhluLC6LxUAMo5C77kjjpDVq4hUm60+qN5xEZVrebGmLtSm1zH1enSBwYaiWib2tPscS+jttFshNKeaL5L91craRvriWKeHfBMa7FMRL1tQwXF9c7W/vIAXs+Ioet5ZSzQczjX6ZLj70VliE0L/54pHvbNJyftR7nCL7lq+4/0zzGcLiV7lJpE+7MQJPgbQ80LrU5uwJa2N0exPS45KQDOZSLSqhhESiUKgYfNtxy+0FgttSMshiJwumjGBdlpSNhv9Dgl8D/wfArQtFUU7OyeHDURe7ZeLfrkctrxNw==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DU2PR04MB9081.eurprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(366004)(1076003)(316002)(508600001)(83380400001)(6486002)(8676002)(5660300002)(2906002)(66946007)(6666004)(66476007)(86362001)(4326008)(38100700002)(66556008)(6916009)(6496006)(186003)(36756003)(8936002)(2616005);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?1tlxRyR4jj6ym/QU8Axz/gJKKP0bvLaS5wzeiXSHnRaPbaTiTu9Iy/nyBN7w?=
 =?us-ascii?Q?oJrwiwS/5ktei2ZUzjjGW9Bx4H+mJikNrSEgLeq9ti3m6b9nnQV/8YgLqe3q?=
 =?us-ascii?Q?j+lh2bRVdg8f2ZzedJet5qFK4wGs7juh49X4IedbFZvy7Qj906CFck0ObpYH?=
 =?us-ascii?Q?otEHZmIPsaNc4/JNpBeV6tfHTANwd+0M8LKa/H31SViElq+ITmFdTCUyALKJ?=
 =?us-ascii?Q?Wjh5lKHak3yVrkVLuWn23XVz6WgTbgKMiV89Yyez8z9JTT/zC+w48krylNKg?=
 =?us-ascii?Q?Erz6SwLoQojTICnrYm1yEV3foRtY9Sa8q66iRd/yzZF25gM6JpNVsIJf6N4N?=
 =?us-ascii?Q?T++13iu43TyzgBFPE36JzXBMli7r35YrIXdoRS2gbrKPD0RBiHaj/HAyQPiF?=
 =?us-ascii?Q?krED+3NxEdxKe4AuWrYSb98w6Lh1sgojUJexP8MWfJuEaK5/6m0mfiJ0ehRL?=
 =?us-ascii?Q?XIgIVVYPPcAe28mfJpPbeyR6ajEWPcduoZSwAIYh2HpkK/KCgzdhPswMAOWR?=
 =?us-ascii?Q?16tZ7pnCou0nHL7RHCEXVJQ3BSHyyw/kdGigSa8SqtFEsfD6EPQZf5thJBv1?=
 =?us-ascii?Q?mD99afc2JduMp/YSLvfLVCd/rCe3dsLUALG94WctkB5arsvrvPTqquXxR/f0?=
 =?us-ascii?Q?59QtsJDnq241xGcSVFdGO/BH9lS7Gds38ejvD7asKNc7dWi/kAyOae6D+xTH?=
 =?us-ascii?Q?LgGhQVEASo00hLzvnw40RRVpL9BQXjvAZXcCLRlm9bnejzzdjA1+IIuuUekj?=
 =?us-ascii?Q?Dqwvu6LkQ/GjIhsc5ThFXMSn4MBtDe50bGkyxBd/oeManPqzMMEosuIiGpEU?=
 =?us-ascii?Q?5NAToc5tnDFernLc972Do/qQ0aJJB6WJVHx7yPEiwR3oCaITi+5CI90Ed1Ju?=
 =?us-ascii?Q?+f+t747ecLm6Y6xrhEOlLpdXufmqblhk7coWMWyyEZyvNDfbMQTakcwQHchZ?=
 =?us-ascii?Q?TMwoMhjEsuRIVLtdvZTmsU/PQNG/H0ISir0tm7HYX3l2dDvwwpMAbVo+N7cA?=
 =?us-ascii?Q?SVSABzXO21Iamt96DtC0lslhQXDdJXXT6j5FMNmXaqK2Jj+d/PC7ixVSlicA?=
 =?us-ascii?Q?EzFBHCnd9sl2R8veTKi1hfmrQ/r2GQewytVffNROpP3b324UtKB7RTyEVX5N?=
 =?us-ascii?Q?++ea09Osb+pDVywX9/E3nX7dPwt03CHABUyJv+QuCysg0xRlpjU1TWLwdroV?=
 =?us-ascii?Q?AZXIy9BdQLBmiDWfN2FOtymxunXO9zvhOhunp4zG9FFZ7VQbddaH161h8ed1?=
 =?us-ascii?Q?ClDPg9+x1IGQxqVBQIQICWH1F+31eLST8uD542HGhXT7oqtkFlcCbthT2xiD?=
 =?us-ascii?Q?pPBALMZDWTcXLZoVx6mDJOO9d4ZSub/PfZvBtSJH9XYcx3NUTn1xD147U2uB?=
 =?us-ascii?Q?N/yylrB778HEHyVG+objZme2nONWfjblISTrK2822nuDJqFjdZwAwtfT5ETT?=
 =?us-ascii?Q?+E/+oP1T59pMno6OejEfcWbkA2lUyHftLtL/yNN7i4L9ImfvLVcm/7857zbX?=
 =?us-ascii?Q?3mDzHTUa2wazmy9fxryoNqEsqWjdak5paccbCxh+a7LeT8mBGLAAipfLt4e9?=
 =?us-ascii?Q?IEZZMock+q0hiRfjvxN+HT/rPSVI/+x/J+F4QJvYvw/rEMekfGwIofo6onrY?=
 =?us-ascii?Q?4R0QyPTMWSR9zQ4HH9v7xas=3D?=
X-OriginatorOrg: suse.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fc2c0026-debc-4cc3-4b31-08d9b634ccff
X-MS-Exchange-CrossTenant-AuthSource: DU2PR04MB9081.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2021 08:13:34.5026 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: f7a17af6-1c5c-4a36-aa8b-f5be247aa4ba
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: TeCYowdTmIv8wKraMpLMQISl6U8oCXQVYbGC/Pv1fWGVRfQ67ZOhRJ6CnXwrLDhd
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU2PR04MB8615
Received-SPF: pass client-ip=194.104.111.102; envelope-from=mchang@suse.com;
 helo=de-smtp-delivery-102.mimecast.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 MSGID_FROM_MTA_HEADER=0.001, RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=-0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Fri, 03 Dec 2021 08:13:45 -0000

Since commit:

  ab2e53c8a grub-mkconfig: Honor a symlink when generating configuration
by grub-mkconfig

has inadvertently discarded umask for creating grub.cfg in the process
of grub-mkconfig. The resulting wrong permission (0644) would allow
unprivileged users to read grub's configuration file content. This
presents a low confidentiality risk as grub.cfg may contain non-secured
plain-text passwords.

This patch restores the missing umask and set the file mode of creation
to 0600 preventing unprivileged access.

Fixes: CVE-2021-3981

Signed-off-by: Michael Chang <mchang@suse.com>
---
 util/grub-mkconfig.in | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/util/grub-mkconfig.in b/util/grub-mkconfig.in
index c3ea7612e..41af98135 100644
--- a/util/grub-mkconfig.in
+++ b/util/grub-mkconfig.in
@@ -301,7 +301,9 @@ and /etc/grub.d/* files or please file a bug report wit=
h
     exit 1
   else
     # none of the children aborted with error, install the new grub.cfg
+    oldumask=3D$(umask); umask 077
     cat ${grub_cfg}.new > ${grub_cfg}
+    umask $oldumask
     rm -f ${grub_cfg}.new
   fi
 fi
--=20
2.31.1


