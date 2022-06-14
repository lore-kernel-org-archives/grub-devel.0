Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1o16iD-0004vg-SJ
	for mharc-grub-devel@gnu.org; Tue, 14 Jun 2022 09:36:05 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:39434)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <darren.kenny@oracle.com>)
 id 1o16iB-0004rv-JW
 for grub-devel@gnu.org; Tue, 14 Jun 2022 09:36:03 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32]:14168)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <darren.kenny@oracle.com>)
 id 1o16i9-0006Ds-3x
 for grub-devel@gnu.org; Tue, 14 Jun 2022 09:36:03 -0400
Received: from pps.filterd (m0246627.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.5/8.17.1.5) with ESMTP id 25EBYVBT011629
 for <grub-devel@gnu.org>; Tue, 14 Jun 2022 13:35:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : cc :
 subject : date : message-id : in-reply-to : references :
 content-transfer-encoding : content-type : mime-version;
 s=corp-2021-07-09; bh=P1nB6Y830oUxT38qEQ/KwgZlDp6o5qmwpKXoC7ckJlk=;
 b=NVog3Z0ZlUOr2IpZTz5lo6CSAih8gwRVPhxLGaKv7QmHJZM7090GFC3QVv6TxBlQ2OHJ
 lL3UDZBsMTUKPwWhpMXRYmkWhCE63bKZ5BowIAO0HMByVDd0yJiC5smHvhp01khdMVQL
 +SB2WAp8fwwozXbBxqGU8S/Gq9dsEPIaHof0wNNeyVp7wfq/L0g2YP58yI5jO/jxuXIm
 E7wDKkSV2Psck11I6yLVlbGOlNEd2BSnZFxdefsFDWhP5gZiLofqEKLOApoGSdRVeDTw
 cywDA4A1ijTRnjR7Kq/jYN5Qe0aGkoq4Z1a6+E+lQ9CVUkfWR/YtNkOJ+vEubHNFKFMr IA== 
Received: from iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta02.appoci.oracle.com [147.154.18.20])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3gmhn0dv2a-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 14 Jun 2022 13:35:58 +0000
Received: from pps.filterd
 (iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (8.16.1.2/8.16.1.2)
 with SMTP id 25EDPXCk028422
 for <grub-devel@gnu.org>; Tue, 14 Jun 2022 13:35:57 GMT
Received: from nam10-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam10lp2102.outbound.protection.outlook.com [104.47.58.102])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com with ESMTP id
 3gpqw9wfv2-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 14 Jun 2022 13:35:57 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=Y6PPor1foJtkZUkHZ1opvDpWn6OJwuVCB0Ww9ezBtvDjmvxBDJE5eg81mQAsB4R46bzENgg3gYTsRrl9jXJ9dkkfIMIMahMdi2ClCNl1o+px1mgVFyA9A2E+Yscm8PuHcyDJcDfb8rhV5DFEaTHWpCLTPJHiQtQnodVPnKSJMqqPBov8wT0yvCQCY5+irBUIqWPk+NibzkDXQuFlWZ4va13UaREjlthbDoRtjgNuJeOvCRYzhiEGuKQwUVP8AZptUlYl5XtJ2HtHJRwl+PXSk1Ojq7n+oJEimzxVpM/yQeviKb/uyc2ugA7tbDq59vg3v3uywYPMdKlg9RgaMX+mfQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=P1nB6Y830oUxT38qEQ/KwgZlDp6o5qmwpKXoC7ckJlk=;
 b=inlLpBgrsuvsK/F0tXQ65bky5WRj8dzYdC7JV+dgFeEtB32pZpLUIebPxgR/bWCaXvxzTtK6cP8DrNTuhQBxuwVRAxxyd7ovvo/g5UIyiHW/7W8gp6NOdUcIaMab67MI1e8apRzqBlz9p2fxJhm1qAWIUYwXArwh7mBZNRKJ5jAvZIRrO3GQQjSw7nIHcHRTYSAzpPQfrzlpnLGmcoq6L9vN6W+zaeF7Xdx9CM1EWEJVWFz/qYrG5aj970P6eaj6NIZC3KgC0pcRUtI5ij3uyQxzCfjnkB4IvhOYjFhRfEV6FnymC4kQJzKfMIMWDshN3o0F4W+B+OTXO0VwC1xFPg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=P1nB6Y830oUxT38qEQ/KwgZlDp6o5qmwpKXoC7ckJlk=;
 b=tAcoZ9zghFT2yUVt01blFT5G3DKiKHBElhcBuWtgXbK3g4NchoNTbxOHRy3JVsNcgQeN909g6pPNzMG1r8Oh5F6UYHOUMCNRpoU5VoyhxMyAM5JHazOvaZBRLmOkNVST/iQgNX0sjqF5u78lwvVcqBQz+HBFjP6OmZOZ4L20GHQ=
Received: from BLAPR10MB5138.namprd10.prod.outlook.com (2603:10b6:208:322::8)
 by DM5PR10MB1546.namprd10.prod.outlook.com (2603:10b6:3:14::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.5332.14; Tue, 14 Jun
 2022 13:35:55 +0000
Received: from BLAPR10MB5138.namprd10.prod.outlook.com
 ([fe80::f0d3:c8b:c303:e02e]) by BLAPR10MB5138.namprd10.prod.outlook.com
 ([fe80::f0d3:c8b:c303:e02e%5]) with mapi id 15.20.5332.022; Tue, 14 Jun 2022
 13:35:55 +0000
From: Darren Kenny <darren.kenny@oracle.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, darren.kenny@oracle.com
Subject: [PATCH 1/1] gensymlist: fix clang build with exporting of
 __builtin_trap
Date: Tue, 14 Jun 2022 13:35:44 +0000
Message-Id: <27577c50039bf5debf47faefa9f03d8bc9d128e8.1655213266.git.darren.kenny@oracle.com>
X-Mailer: git-send-email 2.31.1
In-Reply-To: <cover.1655213266.git.darren.kenny@oracle.com>
References: <cover.1655213266.git.darren.kenny@oracle.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ0PR13CA0196.namprd13.prod.outlook.com
 (2603:10b6:a03:2c3::21) To BLAPR10MB5138.namprd10.prod.outlook.com
 (2603:10b6:208:322::8)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 20d9623b-4837-498e-2579-08da4e0aceef
X-MS-TrafficTypeDiagnostic: DM5PR10MB1546:EE_
X-Microsoft-Antispam-PRVS: <DM5PR10MB1546C23AFA9AE3C3760826FFF4AA9@DM5PR10MB1546.namprd10.prod.outlook.com>
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: II1BKe3y3Ez7dsAQjr5sYH7S2hI3f//i6fJ5BFpQd/bZ9zqVSCbV705PUWTUSCanhzAubxEc501QIeFlReCcRbV3DskehSNr/MW+XgD0Aym7V2ojLXpDC0Kwg8rW3UxT69E2mWD2AFxdm70BxgwRNTUdBb2s8Kvdc5SA1zS1jZcaVGekwiuQ3Iw9zOU5GX6Sbgy1DsudrTKc+qY1u35Z/W5RxO5o3Ap7s0PRn31SolYq5vWW5oCDgOgpW/DKOfBIVTTVY+VROsxIs+L3G1zTmy+dr+WtTPikvF74ZlsbZInSjXOJC+AhQyagHGxAB7q910Gy6hZMtC2LJRWNi4xeEgjYio8/8SV/vEj9TSmtAQLzmC6xG7g+TzlvP8QqFZqACbieyWo/va2aN8dD5WirQsTZDdwwSqo3nGEbeOGUmjNKX8bxBt25f0+nDvwVsLUmI2R30DJwvhAgNQOMzFchr2wtmA7qwfve6J9r4fzPbvlJaZgPmffhxbjyZDO04KSIxPMEGVnPlfCCQrF5OG2VhO1PsWHpJKaD/vXa74VlDaeq4dNY49a+JULkZxC6NfYSw7BsfavSwHdcVX3RMTJOwaUKC0NFOalj0E03CES7wa6wEMHN1cXwS/aHLuTW3dZGCTWosXkiKg4P73RucpJDYmEY6U9D7L0AJhVn0Ro0NRBPzzrSFmgrqJg1fVToDJGy+FLkt0TGttuz2qjlYP6Wyw==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BLAPR10MB5138.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230016)(366004)(44832011)(4744005)(5660300002)(8936002)(6666004)(86362001)(26005)(6512007)(6486002)(52116002)(6506007)(508600001)(107886003)(2906002)(186003)(2616005)(66556008)(316002)(38350700002)(66476007)(8676002)(66946007)(36756003)(38100700002)(6916009)(4326008);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?cWVC9E00kaFXKNsHN1QN5+N5jaJVg13VMWAnGq2EoaoPykwk9Nry2g/GjyDG?=
 =?us-ascii?Q?Msw5qazb/e9HGPgmuShsvs1L9w8XlGoAPZn678pgIRsO2GW77zJJPX2hUWJa?=
 =?us-ascii?Q?RetA+vHUNd0iztqRtFLpTkyK17I0EfvLs+1hnUyTejSg8gqn3A56i0rGE8eD?=
 =?us-ascii?Q?sKj2oo3Zlovd4XWROSPJhLZXpEGbQnhvKmBLlwrieyGrYNZc9bRGP3uVkZmP?=
 =?us-ascii?Q?tvtD5UCwqHebmr8WCds+alKGtgQLEw10z07m4RpEwJDHBC318KIYIJRZQanU?=
 =?us-ascii?Q?eGnzjK4gQbFx2zcpuG52nSxQfPcZjbOAFlhSZbelMnSU3308aAqlIuff/WBZ?=
 =?us-ascii?Q?a4WCIlgYIycjTrs7PyyfWX+gJWuIYnTU+yd4338A3iHIZROJW6Bubb5bcAR4?=
 =?us-ascii?Q?mTorHKg77onhUtI7KnGNuXnpkP5hv13toMxShN7tFaS3sXmpuAg6q0Iup9dU?=
 =?us-ascii?Q?0nPXWDFihN+u9rIezeWAYzbjchcw+IIiElEq6A8D2NQs+4MorCIp+qqSykg4?=
 =?us-ascii?Q?5hh+PtICRmO4VLrTO28+XkF8LHnL2F9Zkmmp41m80ldGT0Ug9hAbYvteDN6u?=
 =?us-ascii?Q?G1p9v+9e0RBm6D7jMCzPecuqoqEW/bL+c/CJ2tSoo+MAdNkk7njs1aTCF7AD?=
 =?us-ascii?Q?k2diXA0++e11Z9nKMvPOWAokX3HX0v2u5fxNNHsdRdnUia5Oj5MERshmcenW?=
 =?us-ascii?Q?opoMF/w5qXDFn+G/amwF/tW3rfIjMZobIkc9fm1bs7y7mAn9TaOGTNOCu5sL?=
 =?us-ascii?Q?myEGidJcp7Mz79d0a8iUGuRQxJm0+mAO/PPlcQc+WwDVSXgtn7C7WSCrxURR?=
 =?us-ascii?Q?lPpsxDTzcqU+jnqdFHe7C6/SyTjV3nj/w69vKzGqAaZYr333fxR/yfFHGJQz?=
 =?us-ascii?Q?irCUxjpGqo64xRyd6Jt4FdfQDDdbMzQB2rWH2U2YDotiEVIOGmXY5FC3HQWe?=
 =?us-ascii?Q?zVZP+lQ5zHfBViz34rGhsL/QBnUxgYLpUxbBwnHogsyXO2hkP/YCpw5dG9TS?=
 =?us-ascii?Q?CqgaYfZluBy/bPyfWaBOWgOdgr/bvYolCmoy0qUOd3OewjMwgl9FFvTmAwdp?=
 =?us-ascii?Q?4fKS3Np6ua5MI7/aWLZVKWpyJ34Iqcw4gMsptGi/L2UCaNRWTEsJAeFpeIWM?=
 =?us-ascii?Q?Ku122FiG/mO5rdN4xz5ILJe7BKd05Gd8PP7VwS04WCR8L2VTD6T+FtfCgecz?=
 =?us-ascii?Q?aWS7viQyUt535Eq9T+Eo6CEMZ+y/hxR+H/tJb59yGtShIB1dWR4hiOI+JXgZ?=
 =?us-ascii?Q?ecF0X+OA5XvhnMIjqxInWgYzLtUuBkjVsRWssQ/nG3psDgcCXLdSTZ2fis42?=
 =?us-ascii?Q?4Q6wOR3v+qMkj3RSxnp3HQiH/cBz6jStW40VlgeDV0Fw4pY888zbRbTx87bx?=
 =?us-ascii?Q?vI7AXX02KwmYp8UmaH8BarGdGlxB19S25jgufRejjneX3e7N4Zy4QetQB79n?=
 =?us-ascii?Q?hu/nyQFbTfg86Xz0tGJiqdnYghcF1BwcqwDVamsX9l81PNWe00mqIwlASMlu?=
 =?us-ascii?Q?NGo7XZEl3SIBluz7/r7SfU5icx5td+Yle5PjbxllJG6zFFMmvsBrCHPMrW43?=
 =?us-ascii?Q?zvdjRqhSsIukdB7dA2B+YiCm+2oWHBZo7Rn4FM2zSq4bO7VIqsQv7u/+sE0f?=
 =?us-ascii?Q?2LlvLH7JllCp0ZDuqVej1gKYBvBFoLHE/2CTOb97bo/k1hu7Iznr2xl7eoeq?=
 =?us-ascii?Q?ucK4cX7QQWfz/uEwzMJBTkUjHXN0RcS0Ko4fbZsZb+xZc035s6NA252gfrFR?=
 =?us-ascii?Q?sMdnM7A4/MKfMrY4t1y54ce4GW343n8=3D?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 20d9623b-4837-498e-2579-08da4e0aceef
X-MS-Exchange-CrossTenant-AuthSource: BLAPR10MB5138.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Jun 2022 13:35:55.6639 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: hIEzX/FMsLWvQeKE14oLXTILGdp/py9cahu9GveKt/q6csUfSuJxUqUK6OxEt7wtyrShXUYekL18/ql991LDuA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM5PR10MB1546
X-Proofpoint-Virus-Version: vendor=fsecure engine=2.50.10434:6.0.517, 18.0.874
 definitions=2022-06-14_04:2022-06-13,
 2022-06-14 signatures=0
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 malwarescore=0 adultscore=0
 mlxlogscore=979 phishscore=0 mlxscore=0 bulkscore=0 suspectscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2204290000
 definitions=main-2206140054
X-Proofpoint-GUID: pMQvUFTmPLD5_WxfvLRyYW-WJf2yzmyq
X-Proofpoint-ORIG-GUID: pMQvUFTmPLD5_WxfvLRyYW-WJf2yzmyq
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=darren.kenny@oracle.com; helo=mx0a-00069f02.pphosted.com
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
X-List-Received-Date: Tue, 14 Jun 2022 13:36:03 -0000

clang expands the abort function to __builtin_trap, but that cannot be
exported.

The script that generates the symlist.c file should also exclude any
symbols that start with __builtin_.

Signed-off-by: Darren Kenny <darren.kenny@oracle.com>
---
 grub-core/gensymlist.sh | 1 +
 1 file changed, 1 insertion(+)

diff --git a/grub-core/gensymlist.sh b/grub-core/gensymlist.sh
index 5074ef6aad58..a2e5b85d0a71 100644
--- a/grub-core/gensymlist.sh
+++ b/grub-core/gensymlist.sh
@@ -58,6 +58,7 @@ EOF
 
 (while read LINE; do echo $LINE; done) \
   | grep -v '^#' \
+  | grep -v 'EXPORT_FUNC *(__builtin_[a-zA-Z0-9_]*)' \
   | sed -n \
         -e '/EXPORT_FUNC *([a-zA-Z0-9_]*)/{s/.*EXPORT_FUNC *(\([a-zA-Z0-9_]*\)).*/      {"\1", \1, 1},/;p;}' \
         -e '/EXPORT_VAR *([a-zA-Z0-9_]*)/{s/.*EXPORT_VAR *(\([a-zA-Z0-9_]*\)).*/      {"\1", (void *) \&\1, 0},/;p;}' \
-- 
2.31.1


