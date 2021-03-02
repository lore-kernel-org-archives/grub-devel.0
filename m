Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lH9Lw-0001Mw-1D
	for mharc-grub-devel@gnu.org; Tue, 02 Mar 2021 13:02:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:60756)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9Lt-0001G2-J1
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:02:33 -0500
Received: from userp2120.oracle.com ([156.151.31.85]:40280)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9Lp-0008GY-TX
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:02:33 -0500
Received: from pps.filterd (userp2120.oracle.com [127.0.0.1])
 by userp2120.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122HwoRS176849
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:02:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2020-01-29;
 bh=erJIpGsDKvjqy1me3CL1flzOh+2vbAMG6HK+i7uJp74=;
 b=vcfRXilmBBDQRI2Fd7J8PlJzdfhYWR65IUevYHOSvE0PXPSV4Y4x3zY8U4Tz+zwRL9f5
 PU3zTOKiawsRRKlJPxWzW1FOdt5+3Wfs6L8iD65bvqFrZEiDnAwsoUTQSbCaMZOuzQx3
 C/mxpWBP3hoHa9Jbvjxu9veL5l/5l/4QTc6gTLrlA9bAAKQCNQCdPcoL4ZrTaaa4zn0h
 6cIJ/OsKYZVwZf5hma8RVNOLKA04FALL9SQOY2co3nByQqgrKZe7v6BNWzc0BAEJX9Jt
 imM5kmdCC/w5aFfVqkfNFBiUactV5nLq/iE8h4rEo6DvzdEa8wdaeQVVij2Hs8Yqkl3X Ng== 
Received: from userp3020.oracle.com (userp3020.oracle.com [156.151.31.79])
 by userp2120.oracle.com with ESMTP id 36yeqn0jr5-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:02:28 +0000
Received: from pps.filterd (userp3020.oracle.com [127.0.0.1])
 by userp3020.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I0ZVU067599
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:02:28 GMT
Received: from nam11-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam11lp2170.outbound.protection.outlook.com [104.47.57.170])
 by userp3020.oracle.com with ESMTP id 36yyuscc3h-2
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:02:27 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=IVkrA03pJrUtyIX1ijf/ia7IYM1fZdmNMeTSzO1huY21nX+ACxjgUficXMiJPLFG2BKv3g6px2lSKuUYucQ1R572z8YRLbE+ERp8HmQzofyjte2hkhDA0ROrpWgpGAoeT2IbTi+RqiX3MuoGGwt4BbJhJXdJO9IeGJF5pdTslum+0hVxtiSnsCZ5H4AuEZy66a/PoDDVksbcc97I+Ib+QsJ8vPkpr8qmiiWbOH2Pmxeclg0viVs8uf1O8Fi0YuMunocoVTvNEMYU8ngLwjFuayeYuLE/ZDrFQKIhz2vMBwrpw96CglVZa/HNnbSB4hk4m+w5h9gYsg3cvQhPUc1H6g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=erJIpGsDKvjqy1me3CL1flzOh+2vbAMG6HK+i7uJp74=;
 b=RGMHfVm+18dIGbY8dgHTUTPt8pueL6r9jZ8OJQXLOxSpkQuJyvLFTQ80TTdJGu8IM1pN0+4YqVBgF01gPNEkEho/0Sqs6DeDrdO9+igvi9PTuttlcMSMKCqJBoBjypDEGxyZg4vGOAnyK3VD6qlGHR6+lKalBBTlqxo/Bp8RM5EncB46mWftTC5ZKXSb/dmM69jJ/Sd4zTFI5uSt1h6Vx9Mg2EjpOD1lqnF9KPWb29jpdrUy/fGU/bk1yQjkiT0Q9tIjCKFmWl5Yy+2O8NSttLMnmrr5PXdXGyHhPJQMfcCwHmgtspK045FTRV1J/camG9nAJkbyU8Fe45odxNxSoA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=erJIpGsDKvjqy1me3CL1flzOh+2vbAMG6HK+i7uJp74=;
 b=rxhIRDUwtzTAXogw+6lT8U4GJMt9ByUEsfWkpnKku6Z7fyHeqZ9wTpaanRy4TFu3AiHz+10mNMa+2dBXA8UDUtYi9llnVpE/YUIMhhSfGHyjgCt5wAZjSME8dJ3eX0VLghZJ6JQ17zDcAApwTIb7oP488um2B1EuvDZd4w4Y+dk=
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN8PR10MB3282.namprd10.prod.outlook.com
 (2603:10b6:408:d2::29) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3890.26; Tue, 2 Mar
 2021 18:02:26 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5%3]) with mapi id 15.20.3890.028; Tue, 2 Mar 2021
 18:02:26 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 005/117] efi: Lockdown the GRUB when the UEFI Secure
 Boot is enabled
Date: Tue,  2 Mar 2021 19:00:12 +0100
Message-Id: <20210302180204.23887-5-daniel.kiper@oracle.com>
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
 Transport; Tue, 2 Mar 2021 18:02:25 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: df55abeb-e5dc-4e9b-be5a-08d8dda55645
X-MS-TrafficTypeDiagnostic: BN8PR10MB3282:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN8PR10MB3282A62FB6EB391F087F5CA9E3999@BN8PR10MB3282.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:1824;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: 9nCIMPjyAr+0Z6EhhKoz3RbQPPpOrCdZk6HQ6QD0hVAihn72W8WesfTYux2ixTE8jwU1VvgIqHydkic2xgv3oijEYDUBnJWQHod1s3+mjDRLTteG2Qb9zmeNR22BBISzxPTCHTxx6RLdzs/uVND6MJddfbyR7bx6VaY3jz8I1Ei5GMwy6MMHVZKRXY1zeWJrm/XAaXlZbvmaNSAaLxtghgDAAMgKrpjtuihoo1VK0AMijvo7YQKMTNsOfJd0jLdgOucxlfSDrVke3FIUJB/8LOpfyhv7nAZ9HcU1lArd9AjCDjD8UBNe+AmuHqpWK4t5Bf1f/AQXI04/k/FJR277PLdnbyJ1C/S0BlojzZWqgTzLPgDOY67opV8/aESV8PmbKarLc2ntYuMkPao3ij4QR60wyXyK2o5UAVVjF/L7Ify+ggmv/WUc9Zn8HwndphKUxwf2LKay9s0RJVJ2cZREMBME5A1znMLLlvJG2CiExrf2iTMZHaovvrhEDyE5g3q2WzBhC7LzE30EJjopZWn5AQ==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(376002)(366004)(136003)(346002)(396003)(39860400002)(2906002)(6512007)(52116002)(36756003)(6506007)(86362001)(15650500001)(6486002)(8676002)(66946007)(6666004)(66476007)(2616005)(26005)(316002)(186003)(1076003)(8936002)(66556008)(83380400001)(16526019)(5660300002)(44832011)(956004)(6916009)(478600001);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?Pnj0lfVuNTcZyt21iZYq3COtsbp95ylWlm6qOdcC3dt7DLJ7lrjIVEIUTsyR?=
 =?us-ascii?Q?xxp0Ylta8RDwvKYID4QbOQFbR/VdD1S/NUwMhNypj5shdazZEzb8UyaRT3q2?=
 =?us-ascii?Q?8aXMc6pVfDjAxLxfMvi9mu/EiLWtFJoiqL31FYr3aD7NIGgIPFIkY+agrZqV?=
 =?us-ascii?Q?eAhQqc6nle9GFqpAvk7bDV5wadLoBoo9dhT/91QFpc86AK4HBMFoOr/kxeoc?=
 =?us-ascii?Q?dp4z4RqwDCVJ6jGP1LmTVPXn24f34ICW59DAeq3seAa74xwIHP1jJFqjioUj?=
 =?us-ascii?Q?qxNrmEnSlLYw9DkT53KNjh8cypXm3e8HLH9pY/Az8N5Fr4wQd7T4YIsGMNIZ?=
 =?us-ascii?Q?XmOq1udergZc1rjABsfZ+BRFV8cd7tskkP2dbnDnSwh9SVGNfhRYjVIP3M6e?=
 =?us-ascii?Q?8iSQO74gdBq1TQyO2aAvUygh+AKBPio64Jrp0vC+LfVQLWGdv2dDZEbYjtH2?=
 =?us-ascii?Q?I4c3DKNaRd9Hf4K7jS4Ii1cJSICPoAVppxgnb8cRS/R0PjrBLmlt/Rm5h/is?=
 =?us-ascii?Q?6CVtFmabksqDKoESi5BdeeZuSox3iGmKZtER+sJyXN89FRVl6HgB0YLTPxT0?=
 =?us-ascii?Q?ni4dsJ3r34HrnN4G/fAhbNK5uNFjoGAzIEPfaOCUaaibxkJbzjB/vA60P9E7?=
 =?us-ascii?Q?jPfGl0wp4aje4OF2+dUNrZe5rIll61layqbxzaBTUDeUOI0AUWit5nra4Eon?=
 =?us-ascii?Q?kWXqDzUZi9/XbA6Xldd/rzQQhfrwysGc03+TiA9ulCuAJlATZ42VKoU+656F?=
 =?us-ascii?Q?eiIzU0YtrCeErJrey9xwF99MSofPcX5uNhFKgVTBn4id2MeKyqmJbIoXg2Lj?=
 =?us-ascii?Q?bfsML17gquBbMzFiU/L5xKa09JeTVZVjVHZnP1sLxC2PskqzfXM+oM7uUKub?=
 =?us-ascii?Q?MDVC68C50/FypPgp58S+vZgWvM4jcgCXg1t6V/TJbHUGjnjzDvOzog8rwZK/?=
 =?us-ascii?Q?VnMWlpzJtqCe0LTxXeebjxcMjOo9lLMvxsqo2hfaHEe6EQzORxFRnAm7OxfT?=
 =?us-ascii?Q?UC8s6tJ8SHb+6LafhgjsdRtbE/CmcWJOO9N3bgZ/GyMIjAzZjmy2Os0IpWs2?=
 =?us-ascii?Q?ETBnX7A8IjXvkLw1/cp89M01M3zXPGC162kKD/AJ2rXSXn7aV2BFVrrSi1Rk?=
 =?us-ascii?Q?taOrPuZ8oNA0Wh52NZYIqlvjH+xG6ZPrSuk0fVA/3xPVuVuTFE5Lto9VUOpc?=
 =?us-ascii?Q?2yyJqfN8hykNyizNrMTHVz3Q4g4PT+pJJZwORE+LNELKp6+UAgHlaGu+ptJP?=
 =?us-ascii?Q?gOnDA6Wi3qhQ5IcCvYuzpRE1zQ5IP6BvR5wHcWtsjEU0mSjVWZlqqAHufz+s?=
 =?us-ascii?Q?oiQ9CLDAeVJ5Tnjil+eWS93H?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: df55abeb-e5dc-4e9b-be5a-08d8dda55645
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Mar 2021 18:02:26.1177 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: CkCX/1Uf/+LbhjZUzJ64fob5Q1UwmEfO5hnBfuQ2Z5+VTiJtT/nBZy7hG66p0gC0Z5W29pDXEyHAtwc7CoG0iw==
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
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0
 lowpriorityscore=0 clxscore=1015
 priorityscore=1501 mlxlogscore=999 suspectscore=0 malwarescore=0
 impostorscore=0 bulkscore=0 adultscore=0 mlxscore=0 phishscore=0
 spamscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2009150000 definitions=main-2103020140
Received-SPF: pass client-ip=156.151.31.85;
 envelope-from=daniel.kiper@oracle.com; helo=userp2120.oracle.com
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
X-List-Received-Date: Tue, 02 Mar 2021 18:02:33 -0000

From: Javier Martinez Canillas <javierm@redhat.com>

If the UEFI Secure Boot is enabled then the GRUB must be locked down
to prevent executing code that can potentially be used to subvert its
verification mechanisms.

Signed-off-by: Javier Martinez Canillas <javierm@redhat.com>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/kern/efi/init.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/grub-core/kern/efi/init.c b/grub-core/kern/efi/init.c
index b683bec5a..133346509 100644
--- a/grub-core/kern/efi/init.c
+++ b/grub-core/kern/efi/init.c
@@ -21,6 +21,7 @@
 #include <grub/efi/console.h>
 #include <grub/efi/disk.h>
 #include <grub/efi/sb.h>
+#include <grub/lockdown.h>
 #include <grub/term.h>
 #include <grub/misc.h>
 #include <grub/env.h>
@@ -40,8 +41,15 @@ grub_efi_init (void)
   /* Initialize the memory management system.  */
   grub_efi_mm_init ();
 
-  /* Register the shim_lock verifier if UEFI Secure Boot is enabled. */
-  grub_shim_lock_verifier_setup ();
+  /*
+   * Lockdown the GRUB and register the shim_lock verifier
+   * if the UEFI Secure Boot is enabled.
+   */
+  if (grub_efi_get_secureboot () == GRUB_EFI_SECUREBOOT_MODE_ENABLED)
+    {
+      grub_lockdown ();
+      grub_shim_lock_verifier_setup ();
+    }
 
   efi_call_4 (grub_efi_system_table->boot_services->set_watchdog_timer,
 	      0, 0, 0, NULL);
-- 
2.11.0


