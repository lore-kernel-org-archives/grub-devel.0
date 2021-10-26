Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mfNzQ-0007ik-H8
	for mharc-grub-devel@gnu.org; Tue, 26 Oct 2021 11:03:48 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:41982)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <darren.kenny@oracle.com>)
 id 1mfNzM-0007hQ-Eo
 for grub-devel@gnu.org; Tue, 26 Oct 2021 11:03:45 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32]:44128)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <darren.kenny@oracle.com>)
 id 1mfNzH-0002RY-0d
 for grub-devel@gnu.org; Tue, 26 Oct 2021 11:03:42 -0400
Received: from pps.filterd (m0246617.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.16.1.2/8.16.1.2) with SMTP id 19QEka3P030704
 for <grub-devel@gnu.org>; Tue, 26 Oct 2021 15:03:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : cc :
 subject : date : message-id : in-reply-to : references :
 content-transfer-encoding : content-type : mime-version;
 s=corp-2021-07-09; bh=VOdDJzijiX95quex+1/2FxQ959ISk22MqMa/aUzdiCU=;
 b=s9fqpzXym9xvYTSqBe4zA56y//rRf7mvUf6rZjaJJDmacOaVi5n8QpCc1t99uC4Zc0jT
 2DZCFzf7LW6YXX+4+lFR2C3XYUiv8x9iiL1d5QWG68KxePTMgYc3O8MuTJ9bEWyQZU1R
 YiL+zjZm9bKuSRzv628fCUD+mCmycfMJXT485MI/IWXPi3I7rFdUcKAc0MV8F9sAKtoL
 7eyyhcLE4c9b5LwBTRx3/D2f83/f6uh6YEH3JhwaI8GDzVPZ2ozo+v7J2J9ilK3QUtib
 1wIaTiA1RlwXH4WeWANnpSHzrBL3CtZ02/5sl0Y+ZMXXtQWG+DJfxnQcpfCukzEB3b3q 4Q== 
Received: from userp3020.oracle.com (userp3020.oracle.com [156.151.31.79])
 by mx0b-00069f02.pphosted.com with ESMTP id 3bx4fhw38f-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 26 Oct 2021 15:03:35 +0000
Received: from pps.filterd (userp3020.oracle.com [127.0.0.1])
 by userp3020.oracle.com (8.16.1.2/8.16.1.2) with SMTP id 19QEjsI0112687
 for <grub-devel@gnu.org>; Tue, 26 Oct 2021 15:03:17 GMT
Received: from nam10-bn7-obe.outbound.protection.outlook.com
 (mail-bn7nam10lp2102.outbound.protection.outlook.com [104.47.70.102])
 by userp3020.oracle.com with ESMTP id 3bx4gpe3fh-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 26 Oct 2021 15:03:16 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=K65iOc5kn8oR1W2MYS+GkygXq0+GNYYW9jgWd/x/0ZSgLCy87rIEaYGfHJblwYXkbmC0mCkVZ7F2DTMSbMe8Ye53K+paEnNkodjcgiWctF03ckforCrtT7YRaNGWHc/xfBtx509Fu1nykHyx+y8F9mE0MAguQsPLiCA2wXyrDUCvWh5FiD4VAJcC3y7cGhdcKAEWBfiRexAmG+c/drEb5emJgQcN5dx8rHpEj930yF0OeN7q19p51WBQ7EzeEAqL4Xw4QFV0cQSCylP1cydc0YnTuMk4Fg+wQYqJN4k2a40Ar9DX/Notmi8uZzPF3mFfrLlzNFhQ7slh8k3W2S9WKg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VOdDJzijiX95quex+1/2FxQ959ISk22MqMa/aUzdiCU=;
 b=ecfSC84r1JaS+l7NKFrU8f4kFouRt2h7z+ER18D4oq7T4B1P58d+uESk6YMS87LGsrccNHlBsJQyOFSJF5oSwY1FwXbn1a5dWXl3KRVNp0mvyueomte2kpYypduUuRM/gAR6+E42sEgvCH5RCNaIRmurzKoWIwL4IZq98l/n0PxJ7AOQDmBgXAgFUVeR+UP468pbKj/BIWFA9K2AFykAkFBRalLKi5Q2Cg2PtGS2l23f3RvqFp5PwVFvRicpGcRf0qhOYNVvqUvtGUiz6jAaw1hYzyBTt6Y0mFv5/LBjiyKsg7hDLSPa7jWXN9qjwZx/ok1tv0j7JHAXaUhOMlHk2Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VOdDJzijiX95quex+1/2FxQ959ISk22MqMa/aUzdiCU=;
 b=WfreqV51hDRVLVzPVzLc8Ex/ZpMBhsPojhD25ZUphekIp7vwkLzTB4SFywrV9U0lqU+LNQ8hZ56OMO8U20bvRe9WdlSkWWv/ilr2mHLvdUXtA11MUkl0u9b4rTcI5FFFb5vDP5PvlWezmwm+CSFHHc3BRzhjU5qDwnxaNEd+SFo=
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=oracle.com;
Received: from BLAPR10MB5138.namprd10.prod.outlook.com (2603:10b6:208:322::8)
 by MN2PR10MB3856.namprd10.prod.outlook.com (2603:10b6:208:1b7::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.4628.18; Tue, 26 Oct
 2021 15:03:15 +0000
Received: from BLAPR10MB5138.namprd10.prod.outlook.com
 ([fe80::9418:7fcf:86ec:e0f4]) by BLAPR10MB5138.namprd10.prod.outlook.com
 ([fe80::9418:7fcf:86ec:e0f4%6]) with mapi id 15.20.4628.020; Tue, 26 Oct 2021
 15:03:15 +0000
From: Darren Kenny <darren.kenny@oracle.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, darren.kenny@oracle.com
Subject: [PATCH 4/6] grub-mkfont: Fix memory leak in write_font_pf2()
Date: Tue, 26 Oct 2021 15:02:38 +0000
Message-Id: <fff31479bfb1f2c8a5f935ce9d9b620c55db8467.1635260363.git.darren.kenny@oracle.com>
X-Mailer: git-send-email 2.27.0
In-Reply-To: <cover.1635260363.git.darren.kenny@oracle.com>
References: <cover.1635260363.git.darren.kenny@oracle.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SA0PR11CA0195.namprd11.prod.outlook.com
 (2603:10b6:806:1bc::20) To BLAPR10MB5138.namprd10.prod.outlook.com
 (2603:10b6:208:322::8)
MIME-Version: 1.0
Received: from darrenk-20210928-1216.osdevelopm1lhr.oraclevcn.com
 (141.143.213.44) by SA0PR11CA0195.namprd11.prod.outlook.com
 (2603:10b6:806:1bc::20) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.4649.13 via Frontend
 Transport; Tue, 26 Oct 2021 15:03:14 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: ae09a681-781b-466f-4cbc-08d99891bc65
X-MS-TrafficTypeDiagnostic: MN2PR10MB3856:
X-Microsoft-Antispam-PRVS: <MN2PR10MB385641E07A11E92F9CE0A4C0F4849@MN2PR10MB3856.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:6430;
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: u2IoHb/fxwv4lz2pF3YqCVVpGA16HrCftdkCSYC/OdVmmr2mKuBObrbyl0DVOSKdPITUGa6FpGCGMw4CnYxzlFNu5yUfH2D+BQ9Wz+WQ0mQMqLZ9aQzckQlmqn79rRpmOF2z73wZ8tl2Ph7ABypGAaKSKewxhaHE1QCcCiKyx7vKHfBYqs7Zj7/t3BaFiERVBVFZB73DbYGxHUFWsSxb4CwO+nP17ZEaZm75XULvbPiwHFyjDrsH5VEaPUERHQagriao/KJPu/1fodutASAkSOF9qM0UNyiQNLKT6K2S6dTJP9XCDP7dajSkFzYzMwF8qoVNXS6Yk9h7t7PJn0AbXmuQW6gu/q1C+7t3vSZkdbJ4ptjFqtddpiFRDECQVNJZ7fcPM5mhiROhkYjiYnXm6CxYa2L4rFkh+6hPhysT/30w/9HPo3nmYtxNEGOYdkczJzL8E/h8hwapmT1eu8Bcezle2Y0g9jufEDpLd1SPpbyez7FFzi9ahAp5IOjM0JcRPfzxPsAK5dfomeOymLgfsnbSnyOvW0EgTk35rNaddeH7goLRztjTGU/qMZEEV1HdKM8YSjR+zHyfxqEP1p6uO43IVUiWX3Z0NbzgJiuRjbUqMMN4Rv9iMwtfYMJKcFMhHXv9yWBJsJjcDcit7G2JQL27qaux+4ZmmfoELMz3h6H0VaKmmYzob1RL8yvB/IJx1G7tpvdghKuI/+B8246BUg==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BLAPR10MB5138.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(366004)(4326008)(83380400001)(6486002)(2616005)(4744005)(66556008)(44832011)(6506007)(186003)(316002)(5660300002)(36756003)(26005)(8936002)(38350700002)(38100700002)(52116002)(2906002)(66476007)(107886003)(66946007)(6666004)(8676002)(508600001)(6512007)(6916009)(956004)(86362001);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?NJqA1Ap+VjWQuKrFG9FzY8uELoFLswbeoZQ1CKW5Bq/pO9EFl2C+w+CzgZRx?=
 =?us-ascii?Q?YtXhr0YfSGK4jUZTwA5GOK3xSiSmW4DtHBhXhhCInGAtDjNS77duyWYr2keZ?=
 =?us-ascii?Q?JyZeeyZWx0h5SCuLiNBdFNdIoB3Lb1T3swlSjsjPmWtekX+Qtaky1l2g99gL?=
 =?us-ascii?Q?NNocz2zqp93axsSIdkIK8+68Tz6tu/ELWMiaxXxPs9iPezBa5YVmdvUpPIbI?=
 =?us-ascii?Q?y1MCKGSwYK3hIGHbxWT73BZbekLtmK9kvWGllN6k3BRvMCfTx2/56x3vNmY/?=
 =?us-ascii?Q?O7SlJUGZ1wUMvfauvmSzoxFLXIOxhwWny4vBYPnSHijtd2Vm7KO461ywr/if?=
 =?us-ascii?Q?mmDX/uD+ttU4a3fZL5RUAQdGXZ4/IlpV71cla99mAaWpuPgDcBCcXxzYcLT7?=
 =?us-ascii?Q?ugZOoOCk2Rfemb3DOy/XSW7kD3yEUYLcs4gLFVc8prYfMPkYz5fujxoljAOp?=
 =?us-ascii?Q?z9GSQbztxVmMP6pC89PfcW8b9hWYY+Q74AibVHcQPmoHrLF5FAmDhGcmh5wh?=
 =?us-ascii?Q?jgXvDfq60ecbsZXagWLLuUKFBjc+uzYJiBmRHWEnArTqDcU+7Mwu2YderI7b?=
 =?us-ascii?Q?5b/JIa5PXdhWhB7zaeT38GUdIC/c5bz7sJpbTUfXVsyd077JS2qTOu6BHez+?=
 =?us-ascii?Q?LvPy1a8/lEbv8MwQcgYPPJf+hlzgU/kq3v1seEPstMYpq8twqisWdGwQ6s4E?=
 =?us-ascii?Q?ehuneA+pCZwTbVTMciS1IQShypAWm++krpJXPFCh6IQ+D429D8+dg/wteLvn?=
 =?us-ascii?Q?GP7QV2iBbRqOVPk3isx1e1ZnZRG7wJnq07t3Sb7EztU9Dp7DsRN1Ko2PieTT?=
 =?us-ascii?Q?ziB1s8AealvFbOJXdrSYU1a/6iyJJHrrhiC2H4ZzTXj0hPFZM8rJe5FpWuuM?=
 =?us-ascii?Q?l3ietuF6RMwlmuYhQtk12+NvhvMhoqx1FW/H2WcBSBmDfBKxEns9RjZN0SlZ?=
 =?us-ascii?Q?9cfBCo8ErJ8PwOeEa+3msoP1CvYHtQK/zMmyLK3UlFmo6ceRkq9RGbC2e4h+?=
 =?us-ascii?Q?pB6wLodrTEzNlgXJoLRcT5YO0XUCGyJ7A2d8mIWv+MWJBb71vOyyMS8eatWv?=
 =?us-ascii?Q?/IUjLfIx6Fj6Wz2JCMtV7BNjE7yXMBMmRK5ZXnMSwRSeQNXpicuzXe84ZoRa?=
 =?us-ascii?Q?vvlLVrJumzFke1r/OuUYHcphFN5L8TAKgn2WGaHWkoVRDr7dVDoZtxC7CvoT?=
 =?us-ascii?Q?Ac3GzXHx1ddBEy3cjnliwLyyHfDEvthjjbY54XjHZcCvQCSLdzdNQ3JOaCFr?=
 =?us-ascii?Q?VTV0dBZzW5dB5Zt8deflq5Ul0CMHC+2Os8Xqa+swihAGFHMLd774mfT91ov3?=
 =?us-ascii?Q?oAO/q7nHUUiSexk2NYaVFf+b583iehEBBs8fRQHXfcj5lDRqbmg+/SaFB9UH?=
 =?us-ascii?Q?mEcnPPxCSpZR2ND/lxh1wlC62ByaVTRS58xi8i1qchv+YHyZITc7LAScIlcT?=
 =?us-ascii?Q?0+/SQpUYG1rb18yRA+LUqICG6kArCSAQEdcgXFvDqxavs6xx1IjUFALhITCL?=
 =?us-ascii?Q?4fF7j5ZZTiS+pGjG7iOW/e51l53liBNziFNRecAntVGsGcWFa+YXCkMICyAd?=
 =?us-ascii?Q?7QcbbHBgCrwPM/CNEyoumAt61wHYMn+xu3kjMtJALiE20gkfQqjQP6RXlIKG?=
 =?us-ascii?Q?Ws/1N85xc0YhPPnWYzqpHLs=3D?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ae09a681-781b-466f-4cbc-08d99891bc65
X-MS-Exchange-CrossTenant-AuthSource: BLAPR10MB5138.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 26 Oct 2021 15:03:15.0600 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: bkEswjBtLoth/rFBLwS42xKvDuPqNRVHW8nHtJrx4yAD4+ehwKJw4bKtUCpRwmSzYLe34kKMrPy4lypu651WrA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN2PR10MB3856
X-Proofpoint-Virus-Version: vendor=nai engine=6300 definitions=10149
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 phishscore=0
 malwarescore=0
 adultscore=0 suspectscore=0 bulkscore=0 mlxscore=0 spamscore=0
 mlxlogscore=973 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2110150000 definitions=main-2110260085
X-Proofpoint-ORIG-GUID: s5F5QXnPOmSuIu_BRg9tqrUHaKdqONpw
X-Proofpoint-GUID: s5F5QXnPOmSuIu_BRg9tqrUHaKdqONpw
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=darren.kenny@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 MSGID_FROM_MTA_HEADER=0.001, RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H4=0.001,
 RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Tue, 26 Oct 2021 15:03:46 -0000

In the function write_font_pf2() memory is allocated for 'font_name' to
construct a new name, but it is not released before returning from the
function, leaking the allocated memory.

Fixes: CID 314015

Signed-off-by: Darren Kenny <darren.kenny@oracle.com>
---
 util/grub-mkfont.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/util/grub-mkfont.c b/util/grub-mkfont.c
index 0fe45a6103dd..97e8d27e91d6 100644
--- a/util/grub-mkfont.c
+++ b/util/grub-mkfont.c
@@ -928,6 +928,7 @@ write_font_pf2 (struct grub_font_info *font_info, char *output_file)
 			     file, output_file);
     }
 
+  free(font_name);
   fclose (file);
 }
 
-- 
2.27.0


