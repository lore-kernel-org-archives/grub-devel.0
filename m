Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mfNzf-0008A4-OW
	for mharc-grub-devel@gnu.org; Tue, 26 Oct 2021 11:04:03 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:42100)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <darren.kenny@oracle.com>)
 id 1mfNze-00086r-93
 for grub-devel@gnu.org; Tue, 26 Oct 2021 11:04:02 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32]:61240)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <darren.kenny@oracle.com>)
 id 1mfNzN-0002SO-TA
 for grub-devel@gnu.org; Tue, 26 Oct 2021 11:04:01 -0400
Received: from pps.filterd (m0246627.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.16.1.2/8.16.1.2) with SMTP id 19QEoZ4L001959
 for <grub-devel@gnu.org>; Tue, 26 Oct 2021 15:03:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : cc :
 subject : date : message-id : in-reply-to : references :
 content-transfer-encoding : content-type : mime-version;
 s=corp-2021-07-09; bh=KK8Fw2f9Tr7kjdzHl2Er6hTQJOt8FB+XXRRYe4qtgV0=;
 b=UY/H8s4cTIOEL2+TYQiOdqL8JaiNH7pJNVy2oG+IgFDywidl0hnWJ/voM5LNiuk/Twpr
 IJNJzlwJdyPtsfxN//58vGCxpgBw/2PC56+c8fQ9gO1tou++WQk85Y+mYu40LCSx3cIr
 ztbC4Li6jzVuFsrpfeqPmTknPsoWsIx8mjuHPUYtvusMYBtN+m0HeWAFTwar/QpXmFzq
 xHbqr3Vu3fofO1NxAoSvlO7IA2KvHxxhr7OmRsIBM2xUJ+sQ3okS8QEtSZBzVkiCSXib
 ZNoLPSeOySzpudJaPJGABkevC1O3y9gw8/J5lCJ+p3Zh5uGbPKxANi84dHQQksDkCqM4 BQ== 
Received: from aserp3020.oracle.com (aserp3020.oracle.com [141.146.126.70])
 by mx0b-00069f02.pphosted.com with ESMTP id 3bx4fycrvw-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 26 Oct 2021 15:03:42 +0000
Received: from pps.filterd (aserp3020.oracle.com [127.0.0.1])
 by aserp3020.oracle.com (8.16.1.2/8.16.1.2) with SMTP id 19QEjWPn047612
 for <grub-devel@gnu.org>; Tue, 26 Oct 2021 15:03:15 GMT
Received: from nam10-bn7-obe.outbound.protection.outlook.com
 (mail-bn7nam10lp2104.outbound.protection.outlook.com [104.47.70.104])
 by aserp3020.oracle.com with ESMTP id 3bx4gb4st8-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 26 Oct 2021 15:03:15 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=EqLeh8vnfZgcasEKKstBT2zA5yuwCRd27C2Ad5ugxfF/WhWz0pWIeFsSdXlX/oSyE1+Ht+Gm88Pw9B+FECz9vOF3XmZlhn5mXKKKI3xvA5yOzhx3AOeiKXvsgKJ5aNcY6hx1P/kxsRE9T0hZJ00UWxIPz8gVrsu9waNJICUwvjCBGSLRwI591xjkc83kFX5ZeJyzbT4sFcPCqLS8q4Xj1uLKjMyG6GeDsdVeWskGOOtWRKnqo7VPYOTOGZPF+yw15Ismx+2REzVtLKP3ie3BSwgnWEKX68jhTffMnVl4UTLirIkQX3t61C62yDsRrzDEHrCAat+e10wn34SvFT+DhQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KK8Fw2f9Tr7kjdzHl2Er6hTQJOt8FB+XXRRYe4qtgV0=;
 b=UWudcrUhDK2AkuLO48tNQ0RZUfiUf3GhTtwYCbxiIKvpH/eQ9SPGYh6tVAMcsa8wuj/J5wsJei1MNA0922w+vArFhsjjpd8y1UUHxO/Fa3Rj4Kmt2rlJrBFDxx/91ooOjXSYdgWSNDGGw4CmFoT72oXiEjOtbMOi8KT+HJ53OmyIBshVmzdpl3qzx9mQ7D3l3CB4QsrPiQwLv5q1dOS8ZOt8Qhmw/i9aJwhY8qJpbxnyDRpzbcv0pywq++kWKTEfGY48gHkjyIHBTgkPo5AFE72lm3p+7a0BG3Z93ZYK30XMpN8AVeF11nwvqjAfmEMr4qV7v6e2b+cl3iu2aLp64g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=KK8Fw2f9Tr7kjdzHl2Er6hTQJOt8FB+XXRRYe4qtgV0=;
 b=0BbJzNMDIlzPGsDThX90tkR1ZJ4Y7dl5lsqLmaurvZ5EG4KVdo5o+XKCSg63vjGSjBrxyxKKyWomq+G/mpm6zS7B0KwDeNWidaVnHzOYk3NkTNDHhqdCZCTDRQiU7xkIKnbhKUSNl9kswZHrqCyqp2G6vEYQhUa2mgJYWoaxBSI=
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=oracle.com;
Received: from BLAPR10MB5138.namprd10.prod.outlook.com (2603:10b6:208:322::8)
 by BLAPR10MB5043.namprd10.prod.outlook.com (2603:10b6:208:332::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.4628.18; Tue, 26 Oct
 2021 15:03:12 +0000
Received: from BLAPR10MB5138.namprd10.prod.outlook.com
 ([fe80::9418:7fcf:86ec:e0f4]) by BLAPR10MB5138.namprd10.prod.outlook.com
 ([fe80::9418:7fcf:86ec:e0f4%6]) with mapi id 15.20.4628.020; Tue, 26 Oct 2021
 15:03:12 +0000
From: Darren Kenny <darren.kenny@oracle.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, darren.kenny@oracle.com
Subject: [PATCH 2/6] grub-mkrescue: Fix memory leak in write_part()
Date: Tue, 26 Oct 2021 15:02:36 +0000
Message-Id: <00577e44abc1d919307da31f5ead5f98f0b0b319.1635260363.git.darren.kenny@oracle.com>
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
 Transport; Tue, 26 Oct 2021 15:03:10 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 45251078-61e8-422f-a772-08d99891ba7b
X-MS-TrafficTypeDiagnostic: BLAPR10MB5043:
X-Microsoft-Antispam-PRVS: <BLAPR10MB5043C70F99456441304CAD30F4849@BLAPR10MB5043.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:6430;
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: rHzOwh5oRC4fFz8nRDNTKmdQK51PGI4QEsHUUPYYYPjONGPiSJ3NeZ3+uOnJEx3a5W7DnrMlozUnaK3iOckZZId+ld2/S57bruUrZpoq0jYUwIF9G12HbQTCyjKsINGD2ZX6v+UCTs2K6Ysge7i8leUY5GVGjuKUxay3nI7++hpanYTw6h5xwZE6WmtNPaklqx4LBTv8S40gzYq5wYyKQDfEnTa/Yhcpw37KehJxv9aZQxMQXtLV2RDRCVyD2vj/LYvY8DG4QJ2u73sePQDukl2a0nkllo/tY0SMudgH5QOJc6vThI2yuzxCjY0K5ytB1SImQ+eta5AU+OAfKvYjqPjnvidcPN/DQGgrKW4hpVP5kpFJG17EJsPDaBgNNaRJUxnlYiVscQUtzQQ4oWP1XIvM2KctjhvmqrGLBu87L2Ay7L3gASKPSYmlAErLhee0DTqpySi7jTG9NtIzkwVWfqMS/Uu+Rzh7cUiGOo8+TKnv7AocclBRztQvB5ci9M447hFAfXrIJAuOcPqEE2nTwjrV8ESpxmkQ7UEeeyyaBoNdG8l9hWVzkesrzaCwV4pu+f8V9uwNQzGuuRYhQIorHIxqlpY3aJbnuvdAdOqvFbGsCEU9REXP/uG27CgOUBm3RquCqoTm1oCa41tG+T2U2Xr1iXea+ldAnExOIXutfWaYMCWyBzcBHij9qP3uGUA8Y1Ata8dN3SOgMVzuGMgM/A==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BLAPR10MB5138.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(366004)(6486002)(2906002)(107886003)(26005)(66946007)(6506007)(6512007)(6916009)(4744005)(8936002)(2616005)(6666004)(316002)(52116002)(186003)(66556008)(66476007)(38100700002)(5660300002)(36756003)(86362001)(8676002)(38350700002)(44832011)(508600001)(956004)(4326008);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?2mcZ/jk5eTEUlCpGVFOzEPqhK/9yI/ftu3lKEv8IYjQd5kkpoAdiSp9OpPNE?=
 =?us-ascii?Q?aPQfbjt49RQhus0yZbs8WdwWlp19lsQ9VAmMU6TqOFRGH+EgOdl2KwWCNl+e?=
 =?us-ascii?Q?zP6oXGaasL0YMRX6wzB9iMp9Rd7sSZ09wZGM8BhII7n9E6WjNv0sIaiYuzA5?=
 =?us-ascii?Q?jJJi/HeztIWIJBvKZEW1oDMOAqHc1JLSswAT6kzF1vAjMh6ON2jsdOjw+YAS?=
 =?us-ascii?Q?fXx+rmA8WxUEuQgsxavBuEhi1iERwajkMaf15kfcoAMGTbSnD9/yjIKR1m7v?=
 =?us-ascii?Q?FtwmQzNhSQ+5PwtRHDnbZagnW2DJGwAe9OPdB5xdThfkqmlHgQH3iesOsbez?=
 =?us-ascii?Q?0VVel2IXMsTN8I6x6b57O5xbrxj3z4Fd6bmudAMoZZqG913gAaTdckEWR7+Y?=
 =?us-ascii?Q?1HDoG1D9NcYg4U62yjpkyVx2AvhoOYvlmPmFLb4hthB8JaTMH/Z2ktRBxoQW?=
 =?us-ascii?Q?AOUais5LTT3+c9BIt24yXd2a5Wk6IJH9lk1dRIwSXS4Jh54jKQInnu8bOxVz?=
 =?us-ascii?Q?3Vr8nhGvbqofmwbEJ6n9+k4ejkIaVliI3jxL9iZlpk5Ou1SC5zHtVTTH21jb?=
 =?us-ascii?Q?U6eXxgU50ykD1AiXTG53Bs0M93ogskTJHq5LKnF2s96+ggpJRHNupS2KmTUC?=
 =?us-ascii?Q?AsrdlR8Jd8esSIeovnC5WfKoDMODzvHJhVMdRsNNTip0uV7VJQ+lWBgOXFt4?=
 =?us-ascii?Q?EtvJD940eOkWn3Gy/SvN1TRXMEqsqgRqqnjqX22XlA4ACB98qu0eH4poxgyi?=
 =?us-ascii?Q?f6zwYyGHITZ1kOCke18iKUheCPcvXmBpit4x4On+lRcedMZ22j9T71Mv2Hcx?=
 =?us-ascii?Q?SL6LendOJoSDe2hxUPwU6gKqDgMdscFn0qv6XFGkY/4QVC+Rx/1faZlcxL5y?=
 =?us-ascii?Q?SaOez8NefaJy7CJNWOqyOUHIck32vrLKfSSXhGvZ2c9DEW6RcTrgSvZJi9wY?=
 =?us-ascii?Q?A9SVZ5SpRa32aOpG1ChSDQt7v+Ka670kUgrHOre16+ZYZY3risg5EmBtw09L?=
 =?us-ascii?Q?rrkWt48pDniM1ZlfMUGQ+z/75ZhR31ZU3lN/GO+O6Xv/W4gX4UHLwUKejfeR?=
 =?us-ascii?Q?dib7kN1d80YBhateGUvcl4zEvKgJm3vjRQtdksSHC0K8r3XAtlVPsm0BAvCf?=
 =?us-ascii?Q?LzbIgvcF8WeFSx45AMtbvH7o/hG399dJLI7+Xv2mRr7LXrpYr5+YoQM5ppDP?=
 =?us-ascii?Q?dd85KPj1dJxb9RzakiN2nFBTXcB0Jky8oLCnE7KMBJLvIfpDq4LzxAY2fm0e?=
 =?us-ascii?Q?ZVwD1xIgiwJvvfxJls7YQlalpxNx2e2C+Ik6s6AeTaxPyBUh3hwD08IzNrJ0?=
 =?us-ascii?Q?4w0AGGuHWY/FgLQxhK3QiVY8oMlpt3iZoXjrEpwgGwonx1FmqYg+3+nbDk4w?=
 =?us-ascii?Q?o8Vf0vH0wLdlbq1QRim0NQgYzVrFh1FzckbargW8gRE6RdvozcBzbVt0j7kw?=
 =?us-ascii?Q?aFLrZ2XWJGHcLuPNs6wpoYJewT4ffk3u5kctDJihoDL3FD+Qhh8rl8Hj2Vke?=
 =?us-ascii?Q?+ICDoru5F9XiC7EHnYxGhbDxZhKKA332irHEC5F311W395rEHzV7NbaTrNck?=
 =?us-ascii?Q?VW66RGQ9lvlJqCEb+bIUu4I2jVJ0hunhvpUgm7It0s0nCC8xJhpUdo3G1r0r?=
 =?us-ascii?Q?2xIlA/Fytz9FioUgaZ4BrjI=3D?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 45251078-61e8-422f-a772-08d99891ba7b
X-MS-Exchange-CrossTenant-AuthSource: BLAPR10MB5138.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 26 Oct 2021 15:03:12.0641 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: W0McS1qxxlzKz7/7Y1jdHx45jncdppa4Yphxtf6iIA2W+SnbRvVmZJV+qEH8ZuRf5b7UbXqAB40+4Sql7wyopw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BLAPR10MB5043
X-Proofpoint-Virus-Version: vendor=nai engine=6300 definitions=10149
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
 mlxlogscore=999
 bulkscore=0 phishscore=0 mlxscore=0 spamscore=0 adultscore=0
 malwarescore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2110150000 definitions=main-2110260085
X-Proofpoint-GUID: 8KwZhWGoFyPw024cJIFABarF7QfWzrQP
X-Proofpoint-ORIG-GUID: 8KwZhWGoFyPw024cJIFABarF7QfWzrQP
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=darren.kenny@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 MSGID_FROM_MTA_HEADER=0.001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Tue, 26 Oct 2021 15:04:02 -0000

In the function write_part(), the value of 'inname' is not used beyond
the grub_util_fopen() call, so is should be freed to avoid leakage.

Fixes: CID 314028

Signed-off-by: Darren Kenny <darren.kenny@oracle.com>
---
 util/grub-mkrescue.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/util/grub-mkrescue.c b/util/grub-mkrescue.c
index fb4dcc6d58f7..d5e4c92fd74d 100644
--- a/util/grub-mkrescue.c
+++ b/util/grub-mkrescue.c
@@ -229,6 +229,7 @@ write_part (FILE *f, const char *srcdir)
   char *inname = grub_util_path_concat (2, srcdir, "partmap.lst");
   char buf[260];
   in = grub_util_fopen (inname, "rb");
+  free(inname);
   if (!in)
     return;
   while (fgets (buf, 256, in))
-- 
2.27.0


