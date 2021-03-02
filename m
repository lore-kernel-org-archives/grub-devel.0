Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lH9Mf-0002OH-Df
	for mharc-grub-devel@gnu.org; Tue, 02 Mar 2021 13:03:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:33080)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9MZ-00029j-Vd
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:03:16 -0500
Received: from aserp2120.oracle.com ([141.146.126.78]:46362)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9MW-0008Oj-HF
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:03:15 -0500
Received: from pps.filterd (aserp2120.oracle.com [127.0.0.1])
 by aserp2120.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I0QOV102005
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:03:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2020-01-29;
 bh=c/0bU0uREKraKujAA48T7zhadj4elubErQZj5q6Gdpc=;
 b=BlhZcvsIjsdT7Q+yCNRpvYtgFPMoKVvn6KYzFnFeBYPjYnWRNGfin5ay1ceq4TTQgLpK
 8VnbDBkyq5C3B6yTb8H32IyZu6XdsT+Mw4Zh//HzDS0RlylrtMgsA+dxD4o2D0J1TUND
 AeqhQGwxST2FHD7mw5f2VXJf3w1+2+OItnMOxCHD/yLB2Ue7CvK3kQGPm37bQrZHEUl1
 9Wdx3CQ0cgsEU6wPwJhGa+FQ0/kS+KQRaIUBHKWd2HOjZSvT3ewYlLFGO9IS/qwD5oqy
 mlUXI8ayjxPSdR5/ayqVrRX6hoz1cQSlWMhdI57Add3Dg7w5YYVFmbE3iw12RfEh9tX8 JQ== 
Received: from aserp3030.oracle.com (aserp3030.oracle.com [141.146.126.71])
 by aserp2120.oracle.com with ESMTP id 36ye1m8khb-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:03:11 +0000
Received: from pps.filterd (aserp3030.oracle.com [127.0.0.1])
 by aserp3030.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I14lo135306
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:03:10 GMT
Received: from nam12-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam12lp2046.outbound.protection.outlook.com [104.47.66.46])
 by aserp3030.oracle.com with ESMTP id 36yynpgn5q-6
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:03:10 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=E3JJ1rj93tyrQYYgunG+yxW6kGpa12lJJeBJd486jSXnw1lu0+P+zzmAvib89g3S7DKmv4eygMQ8LUVjIf+mJNgDY1nna4tl1LYespe2J5zsiCeQ2gsHsW/y6hmlGSBOzOYXgR3DQ+b2xy2Hr7pKuieriT5+o3TU6CHyxUcgz2qzpwi+PIPSGBWBgVPF0e5fNvmCGsqBxApQN3i4lhP8p1ArG3CCMz+MGYLEy4NqglZrTcdjazNQ7s1ZxiZAwaoXN+6Oz8T+PdT9gvnaKQmhnwSAjHmBIK1GCo1BHFp7MilbRn4VRSsY4EPN2lH/gfANO5Knma81av5ynFqfjwkD7A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=c/0bU0uREKraKujAA48T7zhadj4elubErQZj5q6Gdpc=;
 b=B7C5ji+Zz5Ho/qypmFiL12Qkv2VTRmow4VbFCaWBR5GDj3Oa9pRL2WsxpFu4W5AOMWQvy7lGsfcqk+ZVSDEa995xxBDAGSKGCZaZnUTRc7BWr2yBjOMT66+1g7KFbVk6xpT9idGQ3a6DOFgVE35MHSUM+OGZtHwovufsuYdqhkUHP8FMSGdNwTb55/IXajUowpbf0syGsLG4bSvJjnkcjoTyvm8a96Fsijiw03vApFMP9HGAAK4UVFgUX5E1682Pb84yytz0vQS9NFQt+Rc77qOtnusQeR+JYg25H9pqqy+cry8Jf3yV/Ke6fBgUxuhm02Rj+TDYJ/HqV5uIvSoRvA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=c/0bU0uREKraKujAA48T7zhadj4elubErQZj5q6Gdpc=;
 b=Qbk8kJ4J1BV87WHdAub53/dRihE1GMX7MO0bDSRRxBNT3NibOF5aFj7Q30QnSNUwRrW6WXQzzZmWbrpKV4TgQY03zkjuRIWsLgZpC7NP2pgW3wuRfCQdS8nt63yOa/L1JdognKASM88hvrxL0K6cRNwHUYoK5GlGdisbAyON/tw=
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN7PR10MB2723.namprd10.prod.outlook.com
 (2603:10b6:406:c7::26) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3890.19; Tue, 2 Mar
 2021 18:03:07 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5%3]) with mapi id 15.20.3890.028; Tue, 2 Mar 2021
 18:03:07 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 032/117] disk/ldm: If failed then free vg variable too
Date: Tue,  2 Mar 2021 19:00:39 +0100
Message-Id: <20210302180204.23887-32-daniel.kiper@oracle.com>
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
 Transport; Tue, 2 Mar 2021 18:03:05 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: a06c519d-1b2d-41c0-978f-08d8dda56e03
X-MS-TrafficTypeDiagnostic: BN7PR10MB2723:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN7PR10MB2723F1A3AA054B290A88E312E3999@BN7PR10MB2723.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:296;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: xCR2vTAX3uC0nhMHSWxYQXL85ZKVmhauu9TBFDSbGS6yqunzF0EviiVoF7WwEeySEWnvpnxfKheaZBaDMq1vCIxG+3MBhe3T70D1Pxty3bwWVZ1GY3pIYNb8u1FSajiU+HIrrkKQVH4kmMbqsuLylZQ1qTsmlkz06giisr7CuO3b7qc7xG1rE4jaPHxS8NcyH5rgsX3Y2GKOjqrkuQtinem7RMaF3BFOwMJuC1FPFBuDOELRDg5rV8XVU7Z71ZUXv7vikBTas4JIqy/GkJG+nON6UyTAs+vRypj+4kvhUzFhDv7T3pp9si8kHeTgd0B50FT40P/tjJ9nW1CvFGXjnjmM/BooUtMJaQ9BWjC766lgVFNGCQ4JI8Ovs8YPwqbQhvUhPkwxfsc6dMZzTQaI0IfuAgD+8Wqegiqx9O7j5ZYyIR84dBIX8WKyF1fE+cbijXJC1hOn+PUlSiWpnaoAq5TIF43LESEbzkkSzEDrMC+ALInFgvP8Y3Oi4nhCKJQrfgKBe9olTV0J51cpMX8vlw==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(396003)(39860400002)(346002)(366004)(136003)(376002)(8936002)(66556008)(316002)(8676002)(66476007)(6506007)(66946007)(478600001)(6486002)(5660300002)(6666004)(86362001)(26005)(44832011)(2616005)(52116002)(186003)(1076003)(6512007)(956004)(2906002)(6916009)(36756003)(4744005)(16526019);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?/T3X8ZSvIjgTsqKevW4oN8zNXnvijw+3ZHNVPNXG2isZyeD443hhZEvSntNc?=
 =?us-ascii?Q?kYr9J4GuKAvmGoT5NGaJTXDbK1tG+aSfbBbOh89l6JtbDG2IjszKRxs8YsXP?=
 =?us-ascii?Q?OKUJ8B2Eo3+b6se8T+iaZI8MnR9KXEYi83Yetm0dOGK8ZEtIj1rfgKCNLFeT?=
 =?us-ascii?Q?jkWearqE5yT+ZjMrH+vpuln7bMR4P+0EUwuoEJvuGaXfmWjssXvwywfkQwqs?=
 =?us-ascii?Q?fp1xmJdWFVWvr4FLG7xoLUHzzXtkxbAZozu98E9gzruaOm0sJkT1ApAbEKS1?=
 =?us-ascii?Q?jDbH0BqEONDTkfVItxRjEd+yt+j9nrrbzbjsG5QhGqSCyM9RwBL0O+ykt99C?=
 =?us-ascii?Q?nYK9SL/B4ZT3cEpz/P70VxctMIbA6fgboS3FMRTLY49Q7osHgaM2aVyDtxcx?=
 =?us-ascii?Q?49ZS38V2V0wYXjTHg5yFQE9t6JAaKNTG6HijcTgzN9MNkPPjTIsRGm3mEtuC?=
 =?us-ascii?Q?kKA6+/ntvRTh6vHlEiazuxuE0JUrVelS0QaoWYsRDSiU4x+xnn8P0eFFrVHN?=
 =?us-ascii?Q?7VOB72Qq/Qq6lWCWSLVvKeVWowIXMTLtIKhjkoDrzCkUfyxgCcrujuXA60DQ?=
 =?us-ascii?Q?PQzhxB1iEWjK6ZVfkQvwhC/xXPs7yRS5Fveiiw0geAukRkQOukdxucuYA4qt?=
 =?us-ascii?Q?bWHEu4IFWfY6QbVY668msDgj055bTRAbRjUZsHWuijJehalQEw0vjf0sBpkO?=
 =?us-ascii?Q?aUwrOnjIdpj0bKyNCFt9XvoPDKHe4Fi+ZQp5yZblLSd2fJzmkf+KHEaoAful?=
 =?us-ascii?Q?XcJyAyUkhD4ZpBOsq1dqmC0GOKD9Mlso8tt629H6Y5uD3PFt88RP4+vlRLmp?=
 =?us-ascii?Q?G2c1puldxDj0PfytQWxZziz6eEjvQRHsz+NDEXMco/wobhdDcZsKowJYwP/e?=
 =?us-ascii?Q?EunNcbvspHahSXiGu02eXMLO3MfEmt8trNnTlz/aHFe67rAdMxtSTESNtZcq?=
 =?us-ascii?Q?qnM97lkQhiYA0u9A/lVODqvCrT/2a8kGxsWhBJCEGPw/lmJTa6RVWKaF72nH?=
 =?us-ascii?Q?rdJB7Jkv0Sj92SvgCoUTrSXEl1U9Q8UUHwg5kFnK+IJp6hL2B4L/lcX3bI4d?=
 =?us-ascii?Q?3rZXbJEusTKDtgUsEwXlnyXy2vww2fxD9fB79XF+M1DqPislAFdDruK36eXn?=
 =?us-ascii?Q?xhspF+9sJoRGTQWEwxOFNTBQWDKZqwpvxe/rd5d/1v7zsTSDTRfVf8DUdTdD?=
 =?us-ascii?Q?K/cvRkTQy3fLvB/SOlpRH6od6ClE7hlYL/Kj3jsZelnFgKWLwJxDVDRAp8Tz?=
 =?us-ascii?Q?lxUwp4m/yTW5xF7GxLGWFTEgJDPf7qtnIcT1fhjFLRtBbTLDNtGqtK6Huqu5?=
 =?us-ascii?Q?IxZi997ye9xEyZ+VOki6xZ/y?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a06c519d-1b2d-41c0-978f-08d8dda56e03
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Mar 2021 18:03:06.0165 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: PdZOTwf6IJ1rZWOJH+2nKFKMg20wU+G7+kshzXhgAM6Y3Py2aQnggXCu3su4ImJCFsfUBKFB2qENRN1L9043aQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN7PR10MB2723
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9911
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 mlxscore=0 spamscore=0
 bulkscore=0 suspectscore=0 mlxlogscore=965 phishscore=0 malwarescore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2009150000
 definitions=main-2103020140
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9911
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 phishscore=0
 priorityscore=1501
 mlxlogscore=999 impostorscore=0 suspectscore=0 adultscore=0 malwarescore=0
 mlxscore=0 spamscore=0 bulkscore=0 lowpriorityscore=0 clxscore=1015
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2009150000
 definitions=main-2103020140
Received-SPF: pass client-ip=141.146.126.78;
 envelope-from=daniel.kiper@oracle.com; helo=aserp2120.oracle.com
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
X-List-Received-Date: Tue, 02 Mar 2021 18:03:16 -0000

From: Paulo Flabiano Smorigo <pfsmorigo@canonical.com>

Fixes: CID 73809

Signed-off-by: Paulo Flabiano Smorigo <pfsmorigo@canonical.com>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/disk/ldm.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/grub-core/disk/ldm.c b/grub-core/disk/ldm.c
index 48942549a..c25941ec9 100644
--- a/grub-core/disk/ldm.c
+++ b/grub-core/disk/ldm.c
@@ -199,6 +199,7 @@ make_vg (grub_disk_t disk,
     {
       grub_free (vg->uuid);
       grub_free (vg->name);
+      grub_free (vg);
       return NULL;
     }
   grub_memcpy (vg->uuid, label->group_guid, LDM_GUID_STRLEN);
-- 
2.11.0


