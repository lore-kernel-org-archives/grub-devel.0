Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lH9Mg-0002Rk-KI
	for mharc-grub-devel@gnu.org; Tue, 02 Mar 2021 13:03:22 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:33186)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9Me-0002Lc-HK
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:03:20 -0500
Received: from userp2120.oracle.com ([156.151.31.85]:40716)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9Mb-0008QC-HG
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:03:20 -0500
Received: from pps.filterd (userp2120.oracle.com [127.0.0.1])
 by userp2120.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122Hwps4176855
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:03:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2020-01-29;
 bh=6y0MUH7MjBKQsumw2T4jioLMOInezTFoWRx3nJxP1lk=;
 b=mH+uVtT4X/ZQHoMicNYChbaLJu+K9FUP+t4f0KAmwyYYICvDdLqGgrZSNy+N+c4EdkAS
 8EyOdwAl4G+JcBkUWF3xp5UXNDJ4JuQ12hF9jmu4FtubU+I/iJ2ulF0JK1CRCQMvBMKJ
 74T38GYIppQfwG/2D7YNL5oUrBZuCIq5eAz5YLWjazs4XB4d7g9SurIdVXck8kZ8HLDY
 zWEDUqPTwTiTdyzxFUJESJH0yysypwtDhtxdrMQOc9ci4X8F1T7R1dNLvApLzSyPCtNs
 hKzDeh1Wn87dII7efuBSAgeyXJMAAUzgAcUenSVOt3j+DZyMhjPDQT0HN48wDrZ1v6kN RQ== 
Received: from aserp3030.oracle.com (aserp3030.oracle.com [141.146.126.71])
 by userp2120.oracle.com with ESMTP id 36yeqn0jt9-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:03:16 +0000
Received: from pps.filterd (aserp3030.oracle.com [127.0.0.1])
 by aserp3030.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I13DV135214
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:03:15 GMT
Received: from nam10-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam10lp2107.outbound.protection.outlook.com [104.47.58.107])
 by aserp3030.oracle.com with ESMTP id 36yynpgna0-7
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:03:15 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=aPjB5PirZ2EOfjH14aWnS1twlSV8V5XKkpvXtj0yi68rKd6XC6o1mSDjgIIamVyodXFHXPAFLl2fV4Ill2C5K5oxFAUtPsOURNa0K+Kjiwtt41W39euFg6qKiXcy6kZfMMLJBad6yWpjwSdvjHaeNTrkI7NFe/1f5VXu/qvCe0i4VuLaueUDaWhpbzAvMFopVdJwXuc9aEb5FIEZAkpgUfa3jsd2knkpbccRr1ks/2zLhxti7UjdwhIJBaDh3y6amDzfMaYTi4me93257qHaLJtpFHc0vEqPMreQIctoG0CqB1mxWr6ehrQY1WsFYfFvRF5PD5zB4zlevoLS1CRU0w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6y0MUH7MjBKQsumw2T4jioLMOInezTFoWRx3nJxP1lk=;
 b=h1KWrLxdvE/vHJUmXyCBwB0G6ynkVKuLp9JcBMAmi47ghQaAQgfzvdQYrqRND0UEsO+SNJ66jdvIZDhBPjCvahmakLiS2jtvx6XaSOhT93o3oFei2dbJbx/7j6wt8+8tYH8kKDEKmTlb5DewcLsdhgkhUDztzDg08ssncR1n17n1e4tTTRBPJgUsCvrzfA5RtkKXEefUbKLr2w7D9MiSgW/qVB+BQauRNbkbdDpvYt2X95mLPeWLxT4yuj3OsIWxKKuO8JCXjb6X2eHE075JMHEtII8Ss/fkiRjt+kzL26IR0rXeh7Je+SqscXxevZpW7LlthIK/RmxZNgQCCjuYHA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6y0MUH7MjBKQsumw2T4jioLMOInezTFoWRx3nJxP1lk=;
 b=FF6FjZ+BTzF8iudtHsdj5xc06dw0m7MFoWWf1ohsOtDHBGJPu6HKnc8wq9AtEIqHOBHd5CLVJyVfB9UQrC+HA8+laqfr8YE6/Vlogs1y7AgHklwsRXfZ1lTKeIinSZKHcm/KZrtN31yVBJ9Lt89wvLCMr2W45nwG7Od3sFVB9pk=
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN6PR10MB1380.namprd10.prod.outlook.com
 (2603:10b6:404:45::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3890.19; Tue, 2 Mar
 2021 18:03:13 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5%3]) with mapi id 15.20.3890.028; Tue, 2 Mar 2021
 18:03:13 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 040/117] affs: Fix memory leaks
Date: Tue,  2 Mar 2021 19:00:47 +0100
Message-Id: <20210302180204.23887-40-daniel.kiper@oracle.com>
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
 Transport; Tue, 2 Mar 2021 18:03:12 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 828f080d-a329-41ee-747a-08d8dda57239
X-MS-TrafficTypeDiagnostic: BN6PR10MB1380:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN6PR10MB1380C096EA4390639AB244B0E3999@BN6PR10MB1380.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:9508;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: ZV/XgdtaKz1YMBudeJtnZGOZw1MRnQmuTh9R3B5I+zJcuYHdE2CJ8Cuq3GJAIM7wuSfnROuidjBNR2eCbR3CsffqRs92DUAsgv83jv/He1FG67qdx6bDuIjAplDEipqHgloaCajznNRlF0AikLKpBVD+gDLhhyBWax9fxkkgEvN8ZqndY3bjxTCejOGWG019KtXp7NnkDwNYoO4w2+UPaVfQ+xv9wQb8XwU+UByw5IHV03laFSfDaC8MHg4v1YOKiE6yAKjw+1mX8GVVd4Ih/qLARm3a6YILu/veNIeZz+RUzMG1Y7ZCpIIdUHYayLd7QznRuq6mbLSQKkpjfkBWJk9y3VVk6c96aJhz9J6n1Xp3pZQopPcIfnm9nWNZS/HzUmcluXk/RDRtQ/o6Ec0ZCx8dKtVgJQFF4qecBkxiLmjVjN9JUm2j1yFOpzVtW7HygqVt9FmZotoYKIpag5LYWShPpfl0ClYbbdkIMd6hHi1D0WXx0Kru6d4Jr9e/2Bt2PY45M+WAACnwhotpFXBfFQ==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(346002)(396003)(376002)(136003)(39860400002)(366004)(956004)(6486002)(6666004)(2616005)(16526019)(86362001)(6512007)(186003)(83380400001)(6506007)(26005)(52116002)(44832011)(478600001)(6916009)(316002)(8676002)(66946007)(36756003)(1076003)(5660300002)(66556008)(66476007)(8936002)(2906002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?GqRMOQht0yxcTuk1TZzWfWsFdwBuoCQUjGKurDHXdzhuMXoYjsUEKGQj2hBb?=
 =?us-ascii?Q?yJpmBX85o33HMEsrZulmfZ0DX2AaBRlhM7Y4W1PC8d+/rz+TFmrN9OyO57jD?=
 =?us-ascii?Q?Jmfn6A4+YDgatLmHMjS/hq5ztJtq75v1duvzhM+sMaXJH8le3QQHJ4FgyWQF?=
 =?us-ascii?Q?uD4w7AhRB3ntBKBhfFLpBsNBnstYbPgVC+A5KgL3Y8VI/dcT4PAtunoiXsWl?=
 =?us-ascii?Q?xUyYHZNWP0op5bwQ/XPUtoy0yh7VTelaqL4kCo0ddKf3xAw3yE+IIXUuN8Mk?=
 =?us-ascii?Q?y33RliFyrG9nUrJlLxL9L2tjx1u6ejHr+oJxCbNJLwE1dQ5HXAZYSvb5bz1J?=
 =?us-ascii?Q?OlickTMYlTeFHUSFxYCcEFdJbii44ptsotJx3yRI8CXB9zCfK+yNiLJZpSKP?=
 =?us-ascii?Q?HAAgFFkhxAGK8mCzW3GyKVpWZk1WlUY0VJTyZJZ3k6+WCF1sO8C4QyQCVyDG?=
 =?us-ascii?Q?bVHO4b/TgISdkVKish4zFyP0SvWEr5xJQOnAdOkOjV33KP+tEL8FeWK8UmuB?=
 =?us-ascii?Q?WQd/oBc/kdp7RmF/durS0paIkmRAilMZdqmxs1D/kVCHeyX7YM5fxw5PpBYY?=
 =?us-ascii?Q?/pC/hG+kY8HBqO2RmR9PrktRx1GKLThJz4BBBhBnlh+Vzsy2Xae9ueHMV36U?=
 =?us-ascii?Q?mjENRrpJbl1TR521ZgA/QIa1xVwBINsLUXVWc69SDcBl6ZRkKslHN+3NLfm4?=
 =?us-ascii?Q?Lt67eV2E54LBywCoWagFFv9wpfkrzeelyI3s/eRhmnmGycQCu+WrGpEnU2cC?=
 =?us-ascii?Q?MpzcdNgG/fNk7KvvCqkV2uFgM6oKixN9hsZuWw72PxoXYvhH5xGLk6wiwtZB?=
 =?us-ascii?Q?EMe1aEDW22tI6PyP85WbXY9RXgiflTVWUTCoDVKXMDhDB12OPhFn3Py54nT5?=
 =?us-ascii?Q?HQIvQmY1nAsv8kqusoJsHxzafrrg+K89H8m51tcCp0BCDP75bbbPctA4+ovb?=
 =?us-ascii?Q?pEcFefKvACWz8ssxBDJBecsr27tB+d1bW5DD8JW/ge7isnboo/KWD7Op7XLq?=
 =?us-ascii?Q?75gBKGd7G0WDhs09Woyr+9OcK11RjkllHRkqCynbqLt96D3vNPw4pVE+/qn7?=
 =?us-ascii?Q?aqsfDes6RlgdzFXNZrcsUWcP0buKKejAVK2YUa8kbVNX+QewIMtccuq7Bsds?=
 =?us-ascii?Q?fOcaY6XVOeQ/+Fl0GTc2zA9uYJ5zcxAJ2nyus1URPb4ytGi1woajmff54FT9?=
 =?us-ascii?Q?XqI2BnDGArMuBzSwrLkqHIG57Bhu7Tl2bjPGUIhVFixDi4GJz8EAmRSnVKp5?=
 =?us-ascii?Q?yKexGeR1B07wdwwkDjNUJ+b9Sp1kOGyFaUx952LM1xifbc+HtmDrvgR+NrLo?=
 =?us-ascii?Q?//3huVMCD29PbYaSE9t8g97u?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 828f080d-a329-41ee-747a-08d8dda57239
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Mar 2021 18:03:12.9724 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: n606DsoEKIFTxrsSXO7VPeOKlL2tchhOEFdsnX+im3cF9gYwVs8JT0xDk2A0z8dTcYbbJ2L/534kK3tWQuSCzQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN6PR10MB1380
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9911
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 mlxscore=0 spamscore=0
 bulkscore=0 suspectscore=0 mlxlogscore=999 phishscore=0 malwarescore=0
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
X-List-Received-Date: Tue, 02 Mar 2021 18:03:20 -0000

From: Darren Kenny <darren.kenny@oracle.com>

The node structure reference is being allocated but not freed if it
reaches the end of the function. If any of the hooks had returned
a non-zero value, then node would have been copied in to the context
reference, but otherwise node is not stored and should be freed.

Similarly, the call to grub_affs_create_node() replaces the allocated
memory in node with a newly allocated structure, leaking the existing
memory pointed by node.

Finally, when dir->parent is set, then we again replace node with newly
allocated memory, which seems unnecessary when we copy in the values
from dir->parent immediately after.

Fixes: CID 73759

Signed-off-by: Darren Kenny <darren.kenny@oracle.com>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/fs/affs.c | 18 ++++++++----------
 1 file changed, 8 insertions(+), 10 deletions(-)

diff --git a/grub-core/fs/affs.c b/grub-core/fs/affs.c
index 220b3712f..230e26af0 100644
--- a/grub-core/fs/affs.c
+++ b/grub-core/fs/affs.c
@@ -400,12 +400,12 @@ grub_affs_iterate_dir (grub_fshelp_node_t dir,
 {
   unsigned int i;
   struct grub_affs_file file;
-  struct grub_fshelp_node *node = 0;
+  struct grub_fshelp_node *node, *orig_node;
   struct grub_affs_data *data = dir->data;
   grub_uint32_t *hashtable;
 
   /* Create the directory entries for `.' and `..'.  */
-  node = grub_zalloc (sizeof (*node));
+  node = orig_node = grub_zalloc (sizeof (*node));
   if (!node)
     return 1;
     
@@ -414,9 +414,6 @@ grub_affs_iterate_dir (grub_fshelp_node_t dir,
     return 1;
   if (dir->parent)
     {
-      node = grub_zalloc (sizeof (*node));
-      if (!node)
-	return 1;
       *node = *dir->parent;
       if (hook ("..", GRUB_FSHELP_DIR, node, hook_data))
 	return 1;
@@ -456,17 +453,18 @@ grub_affs_iterate_dir (grub_fshelp_node_t dir,
 
 	  if (grub_affs_create_node (dir, hook, hook_data, &node, &hashtable,
 				     next, &file))
-	    return 1;
+	    {
+	      /* Node has been replaced in function. */
+	      grub_free (orig_node);
+	      return 1;
+	    }
 
 	  next = grub_be_to_cpu32 (file.next);
 	}
     }
 
-  grub_free (hashtable);
-  return 0;
-
  fail:
-  grub_free (node);
+  grub_free (orig_node);
   grub_free (hashtable);
   return 0;
 }
-- 
2.11.0


