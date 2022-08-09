Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oLPIa-0000El-6R
	for mharc-grub-devel@gnu.org; Tue, 09 Aug 2022 09:29:32 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:59850)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <darren.kenny@oracle.com>)
 id 1oLPIY-0000Dm-9W
 for grub-devel@gnu.org; Tue, 09 Aug 2022 09:29:30 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32]:40502)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <darren.kenny@oracle.com>)
 id 1oLPIV-00007t-Ab
 for grub-devel@gnu.org; Tue, 09 Aug 2022 09:29:30 -0400
Received: from pps.filterd (m0246631.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.5/8.17.1.5) with ESMTP id 279D4Xea020833
 for <grub-devel@gnu.org>; Tue, 9 Aug 2022 13:29:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : cc :
 subject : date : message-id : in-reply-to : references :
 content-transfer-encoding : content-type : mime-version; s=corp-2022-7-12;
 bh=1TK5395aXhc3KvKsgco+TFsRwPamY8Xtpwv/0B3O5mc=;
 b=FPgfyZIIBDHbdjcgiuqfP7Rl52vUfriEQ1x1CE0ntL1COfJQxgBIHsrAF7qLRbd+w6GW
 9iGuftHtm7SqCCFu+g59fjEZjXt2h+kmLBsXuGQU5/OQRnMG1tKlILhaUu+yk9pxH0N6
 ykHb68r6N1qydDR/A8YqeNcScoe0ZvYaqX6Z2dXWBlkOFepw36+lIvonjqw36IZ8N7LI
 M0R3FbDEgrcywWyG/KeiX9/lLW1JsLwZJHOJuSVua+NITMq4iAxFhcBQv5vw6wbhrDs9
 iEDOrSGUvwDNmJewu/sS/Rnv8R6NCujjek6QZLfs9Sl+Zv87W5Rk6xDeUAA9OJLkum+o SA== 
Received: from phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta01.appoci.oracle.com [138.1.114.2])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3hsf32ehac-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 09 Aug 2022 13:29:22 +0000
Received: from pps.filterd
 (phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (8.17.1.5/8.17.1.5)
 with ESMTP id 279Aj2KK038190
 for <grub-devel@gnu.org>; Tue, 9 Aug 2022 13:29:21 GMT
Received: from nam10-bn7-obe.outbound.protection.outlook.com
 (mail-bn7nam10lp2102.outbound.protection.outlook.com [104.47.70.102])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 3hu0n3hp7v-3
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 09 Aug 2022 13:29:21 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=k/HFYGIMgwfr2rwuhedEWvXiuyzf97leonozhZv7mAYS5l0+/a9KEIBT2XM8z5cWt99bxtWuonkCNSN70QOWfqcqDvTVOAx3oJ6oLPXzgmghYYj9e+441KY/j05BSGQP2+8+qT6HYh+HgUjdn1QrYF20OKuiIlcvPnmsEi/bwDrq7W3ldW+gCFv8X+5jNZQ8r0k+0y+OpHY5SbgihFdS5AQuAaW1nfBHdNTlh/7VrOarKQO6PXFemnXZG/IdHmsaqGkwY0XXcLlJwUlWztGo+tscJmWGrUlnx95H/A1CpgufSFDg7fRt0Ib8rpfLzdVvfrsNa23f0h//rqz2va1wsw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1TK5395aXhc3KvKsgco+TFsRwPamY8Xtpwv/0B3O5mc=;
 b=mWPWkoMdtJO+t4ughvojdAOfKZbNAGigAtKotZh0CCqZsmcOo2q2FuQglWmz2jDbQ4GZPEBmJ47Sa/dKjey3ujolM2FaE4OB3qjvKuLEORS0ltLUCtcVjT0m+bPT1AUcDKivA0Zjip1jDUOVUuDXZ2XZlt20pTLS4aAvcIW+HR0boUuG3GlnW6On3usTcipZs/mlQThPyKiZd7U/v4ZDKSH72sJ7vthIGwTCpgs1ySTPt9RUiw0kPCU0Og0ZFYrbAWEEc05w6G8LkaOolQui8p76XJ4XscdD289M/qUUDwzrbOLC+C7Llp/Ur2UkEER3h6N8BSWU1JlkgJMhwPMTKw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1TK5395aXhc3KvKsgco+TFsRwPamY8Xtpwv/0B3O5mc=;
 b=QOTLtFfSET5o+TK1FpTqXFEsIByBMN8dTEa1rEHFgQs1HBXg9om2PzPgr07Qb+1poDGTTdZnBHl2IzW4ihvvQEdqT/5SPLDO5aNcR3cGHSH2B+FKm7BerDYzE8fXtn5ahU66/FF27qyF2cRxA7xuplZ6oDG3Xanf9MMbXvmVVw0=
Received: from BLAPR10MB5138.namprd10.prod.outlook.com (2603:10b6:208:322::8)
 by DM5PR1001MB2268.namprd10.prod.outlook.com (2603:10b6:4:2f::36)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.5504.14; Tue, 9 Aug
 2022 13:29:17 +0000
Received: from BLAPR10MB5138.namprd10.prod.outlook.com
 ([fe80::89fe:338:779d:6bb0]) by BLAPR10MB5138.namprd10.prod.outlook.com
 ([fe80::89fe:338:779d:6bb0%8]) with mapi id 15.20.5504.021; Tue, 9 Aug 2022
 13:29:17 +0000
From: Darren Kenny <darren.kenny@oracle.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, darren.kenny@oracle.com
Subject: [PATCH 2/2] util: confirm directory creation in grub_install_mkdir_p
Date: Tue,  9 Aug 2022 13:29:05 +0000
Message-Id: <81c91d3383b09b4992a269a292ee8094a8b81257.1660050047.git.darren.kenny@oracle.com>
X-Mailer: git-send-email 2.31.1
In-Reply-To: <cover.1660050047.git.darren.kenny@oracle.com>
References: <cover.1660050047.git.darren.kenny@oracle.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SN7PR04CA0221.namprd04.prod.outlook.com
 (2603:10b6:806:127::16) To BLAPR10MB5138.namprd10.prod.outlook.com
 (2603:10b6:208:322::8)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 57ac0c52-f9e1-4de8-2118-08da7a0b28aa
X-MS-TrafficTypeDiagnostic: DM5PR1001MB2268:EE_
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: t/8C3qCwb5KHRDl8UulqObdjEnqZ2Cly3oULVYkqPZmjWcjkRVDVUNwx9RXW56S+Qlb+UJOWm4D7dComJBj5cyxUe4s8kb8j+wKhZHtvdY2cy25yP2kbnuLRaWs0wsIe7bsLdETlURf+6wkVvWJOaA9DosNl9IZFtvc1Xs8n2pE6w4Y+IqZW8zt72MwJeVFtPOJfChQzUAbB3xSJ3ViS/ABf+NiBjDT56Yms1t8VOtWbVJk3io3ci7PY/gjS30uT6pcTAkVinCxHLHIWpvgMRZPXodRk2yEhOOfl3UXMnlHeRat/mgmP3oa6MySJpSsHUshAbA41UEpkvGjNWob09Zm0zlCBWcInT6kKf84onk9HB3L5UEKMGO3RZqRLE3OM1hsilhTB9myTNSOYT+bJC6FegJS81q8hPwctujGMtYAfPxfLkfgpQu2jrnPt3S+sjiCe4WSEwYbDYYVYoDQd0KKthRS/svNjaeUOS6B31QEpYLPasARk9LVM38Z04azA1d3buu89+6yLfN+PFQorKZdS968zcMKjesw+SjNKAupkT1HmjWTx3O1QVkR/aZ6rsSJ+Rk4r/pN3iaXmBpo+E3GxeDo3IcLddRJGz9wUE71qWP3VvxEK30uCJFWwdIlk/uUM5lyhNm7PA3vuxdhyEU8HruQ6rMsj8aJx5fKW/pFaLSjMF6x+YQxUwnOv8vrZFuT+hofK436VRilyeW+LTs7iuTuQCo5GordDbd0cRhNdOt6ByTVB2GCwso/5dyvz6Jk7YV3O95bEhqIPH756aHciJ4Y9tSqmU9WP2mhQEtk=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BLAPR10MB5138.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230016)(346002)(136003)(396003)(366004)(39860400002)(376002)(52116002)(41300700001)(186003)(6666004)(6506007)(6512007)(107886003)(26005)(2616005)(316002)(66556008)(6916009)(86362001)(66476007)(8676002)(478600001)(4326008)(2906002)(38350700002)(66946007)(83380400001)(6486002)(36756003)(8936002)(44832011)(38100700002)(5660300002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?q3LDQhuU9NoAjmLmDogmaSlOrcTU5d/LGMRmJo3cIvlWwRF3qrEcrw6xnD8i?=
 =?us-ascii?Q?+VvjMJwWTagW1rw4w2YDsuq0tCcM8wAhVGLnGCYfZf72ybI0iZVNaTC8eeBO?=
 =?us-ascii?Q?hD5U9lN2yMPr6wrBCNFaPf0dr6dL9ttGRpNS7/JnKYalchEfMNZjVDW1Arya?=
 =?us-ascii?Q?snUy7HVLUXcnWpxBHb7DEUxbKFAMMwpMT3z3XkTvkQJGxQdx6HQprarwAzMJ?=
 =?us-ascii?Q?LwULdYIP9NjluNXOhGCtm5UdNC82tfXdvfBO92BhrfZkd3RFh/lrDkzWlOfi?=
 =?us-ascii?Q?CErhQ+KXJgvaSKMektuGzMxSAtL0E5qESvsraGk4bXPJRtQQ6UJsZDoLsCGR?=
 =?us-ascii?Q?s368gKyVSnwhmQZQYOz1RWdOSvtnRZpItEyhu+Rq2oUEr0CSCcb4zF4eae3L?=
 =?us-ascii?Q?Zas06jkxhPN8bbY7vBL7GQNytBADwrx2cRqKVxz5Z4nUhRdabz9ekfuhlEm5?=
 =?us-ascii?Q?EqUPgnR8BiKDdEZj+2rR1TSRKX3rI6C2akLTlFc6znJkGYqClVVSqUa5Ra20?=
 =?us-ascii?Q?MGRVWjphmHVqHTrkIU+687WPC3bkfjTs3DGQy1tycO9Jp5ynzzZkVTjjqVxx?=
 =?us-ascii?Q?dBh6dscSKzpptCnDla60YPaXK//xPcCH7b9VewQOu6s0WkuPT+YxTB7QqB1b?=
 =?us-ascii?Q?u4ojhzmtfUybdGQT93UZqkiCO5qCJE7LiiWShMf6pVSu6oduAvm6I66FacEm?=
 =?us-ascii?Q?6JGEw+mqGJyYE6BwLI+0+IThDNHblwZ5epGUmazxGUl6nFY3VqgWyb6UERFC?=
 =?us-ascii?Q?CzsWe+QMHORD/Ek+BLoW4Mrq2ONz21jRUvr0doh7v+P7hF559MaKQbGyF55J?=
 =?us-ascii?Q?fp/STCsdU7GVYMcDKH+XSAcA9ayXaVRo6+QuBtGpt1DL9dpqYyKeIME2B1t/?=
 =?us-ascii?Q?Num1IznwaFRDk4r7QjQalAk6XqXQcp271aC6kls3KFdUET0ehClN0zeNVJuk?=
 =?us-ascii?Q?WXbldrVpEop/ReWbMHp3+NG0PV79LzLMyzfN62VB4kAN5zsNA3XrxGAgsGTG?=
 =?us-ascii?Q?EB/iadnHOykyX1ZJlbUHdUDlK5kaezyrvLUH2nZb8MxGQwpsSd1GUQ4LQO3n?=
 =?us-ascii?Q?WQfhI81jtf5f9tqa1i6iHae9B/R2CDjr9d0Ectje0Ime3lBcStTh7k5XwcQv?=
 =?us-ascii?Q?hum7+nOJK53OJXrJqIkRhfjERQQmVegaJWw2Xi+vRANfRrgdyu72qUNoSEAw?=
 =?us-ascii?Q?8l3zzN7nw4YstSW82/J4xVC/ZxKRP71WO3MukywYYbMxGWIk9AjfDBPzi4vq?=
 =?us-ascii?Q?vIRJ9e8tQwo+dT0yD9AOeZ6UAwfnnZjfUrjP1S3BAJOhA8zl3ts4kdEooWRd?=
 =?us-ascii?Q?j4Y2yH23kWQ+P6nCUJ0aBxiRho59+d50oxm9dTpFHI9PqYzspB68RQ2pd8o9?=
 =?us-ascii?Q?G/Rv7sYmYvaOrq4hWgXPb50qNBbXMTFv5TUFyR9WO0nmYYGp67tGtmmYOlN8?=
 =?us-ascii?Q?tbw00N9evKHbrlZWdGk+NV+n9LDjb99onY4lOH91nGBqTH8WulGCW09PalHu?=
 =?us-ascii?Q?yDHlXbyd35clNyZOOlxuSP0+ms/KSxGn6LQ6+5znvK2FNgNQzlKG+G34Te2R?=
 =?us-ascii?Q?2V3o5Jj3Ynb9QtdzLduAg9INzFv86p6MSQvTlIIaurR9vK3LXEngfUtRzuHz?=
 =?us-ascii?Q?Lw=3D=3D?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 57ac0c52-f9e1-4de8-2118-08da7a0b28aa
X-MS-Exchange-CrossTenant-AuthSource: BLAPR10MB5138.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Aug 2022 13:29:17.2750 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: KgQqx6Skg6KPPkKI7b1LhvWuMTKcfKS1yhdNghJvkVoEZibZqw6+AUYnxWDKrm2269cuMj2dgwNUmpPFlaJbAg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM5PR1001MB2268
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.205,Aquarius:18.0.883,Hydra:6.0.517,FMLib:17.11.122.1
 definitions=2022-08-09_03,2022-08-09_02,2022-06-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 mlxlogscore=999
 phishscore=0 malwarescore=0 suspectscore=0 adultscore=0 bulkscore=0
 mlxscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2206140000 definitions=main-2208090058
X-Proofpoint-GUID: qoyW_8wTqzIXSqXaf84v4JqP5ozziWzC
X-Proofpoint-ORIG-GUID: qoyW_8wTqzIXSqXaf84v4JqP5ozziWzC
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=darren.kenny@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Tue, 09 Aug 2022 13:29:30 -0000

Because grub_util_mkdir() is implemented to not return a value on any
platform, grub_instal_mkdir_p can test for success by confirming that
the directory requested exists after attempting to create it, otherwise
it should fail with an error and exit.

While fixing this, a flaw in the logic was shown, where the first match
of the path separator, which almost always was the first character in
the path (e.g. /boot/grub2) would result in creating a directory with an
empty name (i.e. ""). To avoid that, it should skip the handling of the
path separator where p is pointing to the first character.

Signed-off-by: Darren Kenny <darren.kenny@oracle.com>
---
 util/grub-install-common.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/util/grub-install-common.c b/util/grub-install-common.c
index 347558bf5412..035293c2357e 100644
--- a/util/grub-install-common.c
+++ b/util/grub-install-common.c
@@ -173,15 +173,20 @@ grub_install_mkdir_p (const char *dst)
   char *p;
   for (p = t; *p; p++)
     {
-      if (is_path_separator (*p))
+      if (is_path_separator (*p) && p != t)
 	{
 	  char s = *p;
 	  *p = '\0';
 	  grub_util_mkdir (t);
+	  if (!grub_util_is_directory(t))
+	    grub_util_error (_("failed to make directory: '%s'"), t);
+
 	  *p = s;
 	}
     }
   grub_util_mkdir (t);
+  if (!grub_util_is_directory(t))
+    grub_util_error (_("failed to make directory: '%s'"), t);
   free (t);
 }
 
-- 
2.31.1


