Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lH9MY-00025S-7B
	for mharc-grub-devel@gnu.org; Tue, 02 Mar 2021 13:03:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:60946)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9MB-0001f9-KL
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:02:54 -0500
Received: from aserp2130.oracle.com ([141.146.126.79]:52810)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9M7-0008Jj-7r
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:02:51 -0500
Received: from pps.filterd (aserp2130.oracle.com [127.0.0.1])
 by aserp2130.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122HxJZk041376
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:02:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2020-01-29;
 bh=2RDAPHz/r1hmKeAtskZDlzI6eJPsF6Tq9kVnrKVxJ24=;
 b=WqUEB3s9pUP3JKNAR9plrcu7cyia/4VC8Cfg+owoqVesgnhLUk51noOg3rT97MNe6hqM
 Fcm6UHunHGyRLmI1gVtp6MqDtuWNrOWd9dbIIIeAJEbIkSNEtJzWZZRbmm5mXS71SPgG
 CBxBGHcOkVwsH5XQXH3PBqd3gSK1fMOTNyxlhKzWjw6F+qToimxAgTck0Qt2X6DSAZrg
 btOkoi1zmFUUqsIL/GQFRgLQGqeI8ERcDMonm6feJ29Fjug8YhmYFyY7W3lAf0uhwZGT
 xHQb7Abb7FfcwejR/Gu16Xx7EdyiylxbjYJHj+M2YuhwPw0tX6A3jscuTtZcosj9jrcG Qw== 
Received: from userp3020.oracle.com (userp3020.oracle.com [156.151.31.79])
 by aserp2130.oracle.com with ESMTP id 36ybkb8quq-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:02:45 +0000
Received: from pps.filterd (userp3020.oracle.com [127.0.0.1])
 by userp3020.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I0ZMd067632
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:02:44 GMT
Received: from nam11-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam11lp2176.outbound.protection.outlook.com [104.47.57.176])
 by userp3020.oracle.com with ESMTP id 36yyusccfp-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:02:44 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=YdJqvK4cLdKs7HytCJiuGcwQRlAfba7ESw7+bwZi1bdOsvRDN7KIhhUA1g8H/rOCsM5xbmth21Zxl/nd1vNo1b64JdIxEuNJ6keZdVGYkWAqDwXsEi8u/cT1EyJl6B1nHJsThG3JPM95AH0qpdNOKok7BLNQtb0v0OMwmefxKSMcRMwO/8lfsTPHpEbWTfwiILl87nbChrYQkw5BY8Fbgqblm95WWl01ig90GDis9vIlHsQ/vmFFVSYtG48oy+cYwiT1pyDNHGYtlszKkRf0kkiCHCeHheR0z+J73fCT4dlzcMBjY3SXJplpJWJn5oueS1Lyy26lLWjoKJSeFTxl6A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2RDAPHz/r1hmKeAtskZDlzI6eJPsF6Tq9kVnrKVxJ24=;
 b=I6obnQxT0Ap8OH2ZInOu2tyOiJ6ZwALy4VlEX5ltiAigc1ihEif4VV7gKkCqz/MZ9i2iI3jUsSt2gqppXRHcc7fXhvpRbepYiOG3meNYVIaNL81EQvNL+yjic6g94cV4Wrnx9t18JXu4j41lfhGFNIq/dJs7UJfxyplbc/UBjJWDORjPNo7E1ZH6gS68+dj0JEoVQ8IZBLOw0WH+Q3nb2tbXtFSUpaMTDrJHuTjIUOS6koqF45Yaq/deuxu9rJ4vxDGy5hHPD5I54Lxg8fCSujwByqhiEkMDAw3aiVnKzTvOjrnlIyJJdBP1PXptCYor3LaGe/wAKp8DageSPcUdiA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2RDAPHz/r1hmKeAtskZDlzI6eJPsF6Tq9kVnrKVxJ24=;
 b=Sk/lItWxnEVO6B1nHgu/oEGnFS2ZzG4WBOP3d/Ugyx7XxLDglmms6XzHvJuNd77VuYHNNYdl3zvmvVXtZiVuEqSFkZqBoHIz2jXsYcngjFbozaRtLhrAQyRm6FtVTJjQ8L+q1oEq3zOwyUIYIYgnbn50KOzgg6YaLYkqQsnYWVw=
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN8PR10MB3282.namprd10.prod.outlook.com
 (2603:10b6:408:d2::29) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3890.26; Tue, 2 Mar
 2021 18:02:42 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5%3]) with mapi id 15.20.3890.028; Tue, 2 Mar 2021
 18:02:41 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 016/117] usb: Avoid possible out-of-bound accesses
 caused by malicious devices
Date: Tue,  2 Mar 2021 19:00:23 +0100
Message-Id: <20210302180204.23887-16-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <20210302180056.zq4bk2w2cuqhbvx3@tomti.i.net-space.pl>
References: <20210302180056.zq4bk2w2cuqhbvx3@tomti.i.net-space.pl>
Content-Type: text/plain
X-Originating-IP: [84.10.22.86]
X-ClientProxiedBy: AM6PR0502CA0048.eurprd05.prod.outlook.com
 (2603:10a6:20b:56::25) To BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38)
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
Received: from tomti.i.net-space.pl (84.10.22.86) by
 AM6PR0502CA0048.eurprd05.prod.outlook.com (2603:10a6:20b:56::25) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3912.17 via Frontend
 Transport; Tue, 2 Mar 2021 18:02:37 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: f1e96d67-7938-4c7a-564d-08d8dda55d41
X-MS-TrafficTypeDiagnostic: BN8PR10MB3282:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN8PR10MB328266B9BA5385261EBDF5F8E3999@BN8PR10MB3282.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:7219;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: qSqDidZRNJUPo5IRKsriKOaB3C8fDLtmnM1zhif0Z/ortqqi1L1c/BTdj+2jmaLZJ4eSqmKNmCa/pQUojMCNt75u4yLFt3Szz/oWxqxbT4Jr29dQ+LIBQ6OGzujyVO7D+NttNScZl8VQIyCD2rqZzumzhTct5yNwsEX7s/aq/VlGepQOTR12Y9jwGcd7wLvdUWRA01umQYAke/bitzFwNeaE9JSfruGf/QB95uoMPAupEZbYjPz001xPKtk2vjhoyCwzdhWUcDTNrV0dN5IpVzSKtrSdm1yVzQGgd2/oPTz0rlVYshl7U9JIycCIUdfFunxe79e3IJ/sJVXmpY3L9AEtNoYpGKZrukeXHcqcRPF8eV5NhxpQn6b8Jmv1VbrGevPXOjijnadSPt3qvUIMoXYTPAYhJ+ygDFIT/TARoez6aucNdWhJdTLK80IHWdoCEoVhzKazeA2ARk8OyV3D41VbR42qBhrb4PKsosFSEseaHCmJ/IbjPISzmS2qKYhua4COyOUentXYIWh8cRKsHw==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(376002)(366004)(136003)(346002)(396003)(39860400002)(2906002)(6512007)(52116002)(36756003)(6506007)(86362001)(6486002)(8676002)(66946007)(6666004)(66476007)(2616005)(26005)(316002)(186003)(1076003)(8936002)(66556008)(83380400001)(16526019)(5660300002)(44832011)(956004)(6916009)(478600001);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?luPXlOF11NHIlRAsLM767XRbtfWkkF33559iH9t6C4oUEAQoPiAq+8+ggJTp?=
 =?us-ascii?Q?6anxHBOG3kweUeEGE1RqUgeOoNEcLQ2ivBZTj9MD7Z/INZJFUJcArkBnnH2e?=
 =?us-ascii?Q?GifYpy4mLcBFQ275b/+79n6wdhTzSIdlMoQQ1qvDHCeU2cQfvVTaXQPVT5pK?=
 =?us-ascii?Q?wuTkgEGNoXoDO/if12w4e9oxmtCFPBLWuAq3gmR19kIwYb1y7M4vJZlUmm/1?=
 =?us-ascii?Q?GwJ4Ghufp8gtLPeOrfPO4yGcUQjr/0NLOBGfr8q1GRKxPzIGtgQFzXRhhlvq?=
 =?us-ascii?Q?YyBh7L34ytX0tt605hO0vHk4QgjTJ/QfeKPpmJy2bKulOtijagbHT+5PYwv6?=
 =?us-ascii?Q?tiA/iZ5tz063FCJPOrb4j2KITrOGNZD5ZbWFYG1YI2+sD+gO3O0vK+fwpVEt?=
 =?us-ascii?Q?Vg65XC3KPZG82lBeHwHbJCFKztw8Ob9Ti/dT/U2ihz7cQbB/XW08HIpSOwiN?=
 =?us-ascii?Q?2m6nJ8ECG/6wd30VSSogXaerbTrCgG4NhbQKku05kinzy8Uf00qzja8Lh17/?=
 =?us-ascii?Q?s9c4Iwmhh63Zm8ueM6DzoQj7urI3qkqtYHvmPB/fxHMuWXkwtDUEv2r1QqWT?=
 =?us-ascii?Q?uebHGR4eoZ1EcFLDDocegwgUOZrQfAda3ND8aCTla/Op4OiKDv8a1l9k5hn8?=
 =?us-ascii?Q?421o6qTCRwoxQjxQpewe+fR8xXvKBRcw9b7GOK17FcQddhRjFaTx1vzCx31n?=
 =?us-ascii?Q?WUZBUmRAQwsowtexiZXsrKkkC4RH+ymtVU2q9NMAw4X5ZR4jAaHeCcfPSzXt?=
 =?us-ascii?Q?Tv2+rfDc4v2GvJFDQ4T2QEDi81mr1wwiGuRCwqa7TjlBDhXBeASZLife5+jJ?=
 =?us-ascii?Q?D+b74oyYcNuKU3o17NweVdwLQ2VbWkMsqWMJ587IiFfv5Ge9fDxZrGNoUUEs?=
 =?us-ascii?Q?3p1bcyTvS0MPffHSVxU0C/BGy1JimQSzsnxlnchDi4X7ptLFBEpXHqomEWwI?=
 =?us-ascii?Q?+khHBcbcI2ahYtkqcUx6iEgZCk0TRWki1UllmQ+Ea0DLG/qT7pbD+m/jaqpm?=
 =?us-ascii?Q?9gYAt0hWfeStdL/a0Ce/Qq1oL9Gw9eNU3L81/dBdTjB9IG9jp6ojgKkI+4jj?=
 =?us-ascii?Q?4JXYtfQrlAbsGidHl/h0wPf8LiNt5GIQYcfOesrMQI0s6cQxle1AtWUrqhUn?=
 =?us-ascii?Q?EnUfy14AeIi2tFRQwWxu1/hHXXapgIlUUewPFj1qogW4ndciS9ThdjjBKY+Z?=
 =?us-ascii?Q?zqc8Oi/5KtamHlXxk6nNbZ8aXDdvUymDP12xyotVaaQGwt0QX0Ng2ygxl4Ue?=
 =?us-ascii?Q?rEl41qNnZBI/CncbIMp9IA1b6RVaXT0dPvsshYEyfXVUUUJGFcka7/FAI+JD?=
 =?us-ascii?Q?bsG8PW0L3mUfsJVquQMRfiMm?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f1e96d67-7938-4c7a-564d-08d8dda55d41
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Mar 2021 18:02:39.5099 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: w9mqu5rioAKnWr0OOtUwYlazwPUoH+6UH1XGsjYvF2YLKv8uWlAR0E8kTmVzI8fA0GjZEeyCxkd/851WwBjlAQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN8PR10MB3282
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9911
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxscore=0
 spamscore=0 suspectscore=0
 mlxlogscore=999 bulkscore=0 adultscore=0 phishscore=0 malwarescore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2009150000
 definitions=main-2103020140
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9911
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 impostorscore=0
 suspectscore=0 phishscore=0 bulkscore=0 mlxscore=0 lowpriorityscore=0
 clxscore=1015 mlxlogscore=999 adultscore=0 malwarescore=0
 priorityscore=1501 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2009150000 definitions=main-2103020140
Received-SPF: pass client-ip=141.146.126.79;
 envelope-from=daniel.kiper@oracle.com; helo=aserp2130.oracle.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 MSGID_FROM_MTA_HEADER=0.001, RCVD_IN_DNSWL_MED=-2.3, RCVD_IN_MSPIKE_H2=-0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Tue, 02 Mar 2021 18:03:00 -0000

From: Javier Martinez Canillas <javierm@redhat.com>

The maximum number of configurations and interfaces are fixed but there is
no out-of-bound checking to prevent a malicious USB device to report large
values for these and cause accesses outside the arrays' memory.

Fixes: CVE-2020-25647

Reported-by: Joseph Tartaro <joseph.tartaro@ioactive.com>
Reported-by: Ilja Van Sprundel <ivansprundel@ioactive.com>
Signed-off-by: Javier Martinez Canillas <javierm@redhat.com>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/bus/usb/usb.c | 15 ++++++++++++---
 include/grub/usb.h      | 10 +++++++---
 2 files changed, 19 insertions(+), 6 deletions(-)

diff --git a/grub-core/bus/usb/usb.c b/grub-core/bus/usb/usb.c
index 8da5e4c74..7cb3cc230 100644
--- a/grub-core/bus/usb/usb.c
+++ b/grub-core/bus/usb/usb.c
@@ -75,6 +75,9 @@ grub_usb_controller_iterate (grub_usb_controller_iterate_hook_t hook,
 grub_usb_err_t
 grub_usb_clear_halt (grub_usb_device_t dev, int endpoint)
 {
+  if (endpoint >= GRUB_USB_MAX_TOGGLE)
+    return GRUB_USB_ERR_BADDEVICE;
+
   dev->toggle[endpoint] = 0;
   return grub_usb_control_msg (dev, (GRUB_USB_REQTYPE_OUT
 				     | GRUB_USB_REQTYPE_STANDARD
@@ -134,10 +137,10 @@ grub_usb_device_initialize (grub_usb_device_t dev)
     return err;
   descdev = &dev->descdev;
 
-  for (i = 0; i < 8; i++)
+  for (i = 0; i < GRUB_USB_MAX_CONF; i++)
     dev->config[i].descconf = NULL;
 
-  if (descdev->configcnt == 0)
+  if (descdev->configcnt == 0 || descdev->configcnt > GRUB_USB_MAX_CONF)
     {
       err = GRUB_USB_ERR_BADDEVICE;
       goto fail;
@@ -172,6 +175,12 @@ grub_usb_device_initialize (grub_usb_device_t dev)
       /* Skip the configuration descriptor.  */
       pos = dev->config[i].descconf->length;
 
+      if (dev->config[i].descconf->numif > GRUB_USB_MAX_IF)
+        {
+          err = GRUB_USB_ERR_BADDEVICE;
+          goto fail;
+        }
+
       /* Read all interfaces.  */
       for (currif = 0; currif < dev->config[i].descconf->numif; currif++)
 	{
@@ -217,7 +226,7 @@ grub_usb_device_initialize (grub_usb_device_t dev)
 
  fail:
 
-  for (i = 0; i < 8; i++)
+  for (i = 0; i < GRUB_USB_MAX_CONF; i++)
     grub_free (dev->config[i].descconf);
 
   return err;
diff --git a/include/grub/usb.h b/include/grub/usb.h
index 512ae1dd0..6475c552f 100644
--- a/include/grub/usb.h
+++ b/include/grub/usb.h
@@ -23,6 +23,10 @@
 #include <grub/usbdesc.h>
 #include <grub/usbtrans.h>
 
+#define GRUB_USB_MAX_CONF    8
+#define GRUB_USB_MAX_IF      32
+#define GRUB_USB_MAX_TOGGLE  256
+
 typedef struct grub_usb_device *grub_usb_device_t;
 typedef struct grub_usb_controller *grub_usb_controller_t;
 typedef struct grub_usb_controller_dev *grub_usb_controller_dev_t;
@@ -167,7 +171,7 @@ struct grub_usb_configuration
   struct grub_usb_desc_config *descconf;
 
   /* Interfaces associated to this configuration.  */
-  struct grub_usb_interface interf[32];
+  struct grub_usb_interface interf[GRUB_USB_MAX_IF];
 };
 
 struct grub_usb_hub_port
@@ -191,7 +195,7 @@ struct grub_usb_device
   struct grub_usb_controller controller;
 
   /* Device configurations (after opening the device).  */
-  struct grub_usb_configuration config[8];
+  struct grub_usb_configuration config[GRUB_USB_MAX_CONF];
 
   /* Device address.  */
   int addr;
@@ -203,7 +207,7 @@ struct grub_usb_device
   int initialized;
 
   /* Data toggle values (used for bulk transfers only).  */
-  int toggle[256];
+  int toggle[GRUB_USB_MAX_TOGGLE];
 
   /* Used by libusb wrapper.  Schedulded for removal. */
   void *data;
-- 
2.11.0


