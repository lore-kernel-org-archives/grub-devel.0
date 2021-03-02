Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lH9P4-0006dC-Ja
	for mharc-grub-devel@gnu.org; Tue, 02 Mar 2021 13:05:52 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:34576)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9Oy-0006XH-8E
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:05:44 -0500
Received: from aserp2130.oracle.com ([141.146.126.79]:54208)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9Oc-0000GC-Gt
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:05:42 -0500
Received: from pps.filterd (aserp2130.oracle.com [127.0.0.1])
 by aserp2130.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122HxEVj041357
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:05:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2020-01-29;
 bh=PdMsdRdImRJ8plcpfRQyP0V1bzdm3oc33iRN+zeZFWc=;
 b=EmVkKpwoplFfraJCjc/TRHfH5/296Qztvul3k9FbQ/ggnDhsan612Vqf7zFEU1hLa2SB
 rMrmCRJfLPTXrXF4XxrM1E3BbYq2jAa2K0A+rxZsskaLOeQHU1/vyBicBeOQ+PcQL9ll
 UnSupH9TlYw/mg11RXc5pTOXvvio4EkBYHPMefvcdHBkX2mzfDLxPVdRR4aY2MykW6/y
 h3cY4+rNmaoDNwQnAsXL5C0d++iYTM5TaY5mVVF5w5wfGhA2XlsIwoOBCVgVOBCAAaoG
 dpVBpjHIGdGWZIhw5+uI94L/NsiBPWS/FvHySD+FekjgMeAXq3S5/no2OEQuZFcvwKjz 9Q== 
Received: from userp3020.oracle.com (userp3020.oracle.com [156.151.31.79])
 by aserp2130.oracle.com with ESMTP id 36ybkb8r3u-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:05:11 +0000
Received: from pps.filterd (userp3020.oracle.com [127.0.0.1])
 by userp3020.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I0YRt067554
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:05:10 GMT
Received: from nam02-cy1-obe.outbound.protection.outlook.com
 (mail-cys01nam02lp2050.outbound.protection.outlook.com [104.47.37.50])
 by userp3020.oracle.com with ESMTP id 36yyusceu7-13
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:05:10 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=CPv/uPlW3vPbr4ilBntGVtdDs3PZ3cZIdDIp8B6+NokgIVw0qNO3nG7tx1FNGxaUD+pkpCoGhCovjtoZgW15rMgWcKsslOG7YazubuAjsPlREzXYo9agTTwQ9bdKBGb4IrK/z7EHsPxNy3CqK2mxKl1DjCIT+rHEWlOWioj4xAbAmv5iJpJQDRgKVSdjNd7ZZcRTm/Ba37KxDUCKvILfPc1rX8GUrE3ZESow8oonY6xt8UYrP6VJhRQL3fVEYFB7ioeIt5uHU1SmLR42jwSiK07x+yYbwzIXdc9+f7UCdd4EoacPq9Rt0Uc9cbtr23ehuebbCFxOLMs1R8R+W2sosw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=PdMsdRdImRJ8plcpfRQyP0V1bzdm3oc33iRN+zeZFWc=;
 b=joylpw3ckff5AzUQJOPc/QUIWTXKNp0d+6Uuhln1Cq/GkasCapCG01va1Ka4xUG1Nt9+zXlrs6zG6gYGhntjt1aisgtEAKgZ/rAeUBOw6p/2g8Q2kf968GWu8245Sxnie0CC30z7NcRs9W0at9Z6ZQ9NduA3H+E1z4rhNbGvYN3ATE1YU+A6wQlDeocGaQP5+MmGYHlQr9gd1YWxIOUfq2bvQJSlw6SE9V6LCCdZ/cQaXo/yRsZz5LBo8mImlj0GCIw4ETqaTn7nO4gmu6jk45/AWop+YgYruSMEysiM39rTscNeR53US7cWDB4NVIcSza+rjlzHIEct+s/zfKCeBg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=PdMsdRdImRJ8plcpfRQyP0V1bzdm3oc33iRN+zeZFWc=;
 b=U0+kermD71O9FiNRzSeVzwmFqLbGvN7ffMdyRQ5rD/pQuoN9vzQNO+qCCgI4MRRrm/28I6hVE3+6rWMx5bgCat1OQrf2pGO+/O4/dqNGIBLG/N0b3+t6qGHEGYaS1hAE5FxCe1f7CRFzpo8tuN2poD3EBuaE3kVSedCUonYgAgI=
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN0PR10MB5094.namprd10.prod.outlook.com
 (2603:10b6:408:129::5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3890.20; Tue, 2 Mar
 2021 18:05:04 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5%3]) with mapi id 15.20.3890.028; Tue, 2 Mar 2021
 18:05:04 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 094/117] fs/btrfs: Squash some uninitialized reads
Date: Tue,  2 Mar 2021 19:01:41 +0100
Message-Id: <20210302180204.23887-94-daniel.kiper@oracle.com>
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
 Transport; Tue, 2 Mar 2021 18:04:00 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 470c1b72-d9e9-46b0-3ad2-08d8dda58f2b
X-MS-TrafficTypeDiagnostic: BN0PR10MB5094:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN0PR10MB5094BE6F36BB113DDF6ECD31E3999@BN0PR10MB5094.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:632;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: 4aP/vQle/xTpvD+oPd76Qjr4kGwXoPuyl44FjUH1fpwjhbfzPy1evNSmPbI8dWQBdmFYd9IOpeUtqQXvIMm7aGsKBgjya2wd/C9afSeYLIBORF4sX4e6AIoB0SCa9EtrPOfSe7ZgG0steZ3lLcfvFrLYuCXGnMf2mKOpV4QJ8NaWhLmyLI6WJiV8VVZOs0QmaMOZ3PWPMs+cKfK4Bt9AKtlpnfuRTLVF+bvK2a21xUP8IONCd6+3E5ofXWkPeebt/NGLIK0s/H2rYuMbO5pofTxtvtYDcEuDKdpk5TZFUlSoeeMznSALJe1H7N0AXq6h6k78G6W/CiBSGMAtNoJ9vDBS4urkRNdAuaGD8QaVedhQyv7VuPwQa78H0TDH8F5Sl7PSF4BUBBinrsCN4t7j8Lyh0MSZ2By7fy13sB7p2yBvbW+ZAQkNtBs8IiwnEHtvAyjYwhauGPMs1IUxdITwK24bfM9vyczhwUAcnMkbvW8k0Oe4ugcFgZd0ATZ+8hFhbhVBFoFD+31IAxLL6Gnptw==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(366004)(136003)(346002)(376002)(396003)(39860400002)(1076003)(2906002)(6512007)(478600001)(6666004)(66946007)(26005)(6506007)(66556008)(86362001)(5660300002)(66476007)(6916009)(6486002)(36756003)(83380400001)(8936002)(52116002)(8676002)(2616005)(44832011)(316002)(16526019)(186003)(956004);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?Svnl/xAwNrmrBRZYImc31Idt2DNuNcIbDJ35aZIwEPirxodDj0R3HD7lNETZ?=
 =?us-ascii?Q?wz8mOQ6NnZbX9WStvnMzDgNO2X390bdivS3H3iWokgWdL1u8r+dMENawpHrx?=
 =?us-ascii?Q?WxIkYJ9mwMDBEkYUt/jji2UE27mdlELueewT40nV8IHyzVQOm0tFdQTYgvsR?=
 =?us-ascii?Q?CKTPGkKF0nDOhdUU4g71eMZS7A2TSL98fpY3J3yR2OR2sz6p8Px+VjWlBqAW?=
 =?us-ascii?Q?yJ38W99chPeS2FN8S76bd0Wv11hIo5Bh1Gg0cHRGjYzxmBLV8v9Dv/nAM/xq?=
 =?us-ascii?Q?PDybaLGfNymCTvmBs3hI0EQQ4/s7LwrInVod6RA1xr/t/KN8gdU4TV87435b?=
 =?us-ascii?Q?bc+7RYy7UbuwCJA1XAeFeetrXezPpvgGNTwkB0DQ5b2MKPDZvMt++J9CRUiW?=
 =?us-ascii?Q?w4zKI29kIGUpvMykyagSRE3pDhAfWSeaz3yKIwKqQaLlmNescebQgzKZivTz?=
 =?us-ascii?Q?7jS//jFzLpH0GI+e//bK1A98KsRAhduOLFhdcmQkTTz5B/jnvfJTthDv9PGh?=
 =?us-ascii?Q?4Xar2uSXLe4AN9P4bxkOaQRrg11jjo9zMHsgl9f7TMfsht13vbvv4Srb4xkI?=
 =?us-ascii?Q?uqtc5D+/mLT/7pIT6DMj8vu959bkfsH9fQCkFeTKmuV6qZx4sMeDNqjqJHxs?=
 =?us-ascii?Q?OuXFva3Q/u97KQnjqFiPKmwO/Q1aEqJJv5CGdmqgIR1sk6sixczrU0bh9eCQ?=
 =?us-ascii?Q?cLR1ArYR9ConIMHh5oWbqkXH6gVcM31ZT0QoP3kWfsozW6YROyU4PKOwc4qk?=
 =?us-ascii?Q?4OrUor0hpPJ/TNOu70bnYf0dC0/9FPVbKc6ZSBDTyB3DuRaH9KpDcQ+vcf4F?=
 =?us-ascii?Q?W3Tx44Dyk7eFdmtJptpzjCZoA3w66KJcmUJ7mEfyuW+GP3/kAIDChd/fAjVq?=
 =?us-ascii?Q?TBZbkStUErCdgRnnFxKyEE7f8Mq6Jf8/JCtWH8uK4bYmnhrqdosHPoZbRfQR?=
 =?us-ascii?Q?cohBQ81cpyLCIpM4Af8Jjsd6W4bp1zws+R7Vzv4mhtXQgnsVfqbCwwp4pmDF?=
 =?us-ascii?Q?b1sED4vr1JsIEa+k1Je1TBaJbE4FYfat7DzV7pXKh4J3k65IrBzfIY9AkwQa?=
 =?us-ascii?Q?nsr++c6JOpiRP3T5lkBdjs6apaJFQMG3nYoW9JAbsNYsDxNIwwfKmoJ35wes?=
 =?us-ascii?Q?RRBuC9P6xFHL99NgOuIVE3WkNMXll+VwgurBKwYjko3iUb5hKNG0ZmPn1bfz?=
 =?us-ascii?Q?/21avweW501jJeYX3HsELCZj9hMr7cUZiW0yT8Yn0jEirnuFsPw+rmbHRljr?=
 =?us-ascii?Q?caU9FSq+M4sMHA6gbGA0A+HS9zXpmU0m9JZtobQ2qhnePAxE8IHpPHqR6ODG?=
 =?us-ascii?Q?NKqePiP5uCOH6eqNuyh2osDn?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 470c1b72-d9e9-46b0-3ad2-08d8dda58f2b
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Mar 2021 18:04:01.6621 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Xb5b8vIHp6nA/IlFR53L1HEPEy0fKip5lFMEAKN5xtgyH5fGl0BjahVghIvJ891BU2uxF9NlA41eeGN+RtwYPw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN0PR10MB5094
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
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
X-List-Received-Date: Tue, 02 Mar 2021 18:05:45 -0000

From: Daniel Axtens <dja@axtens.net>

We need to check errors before calling into a function that uses the result.

Signed-off-by: Daniel Axtens <dja@axtens.net>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/fs/btrfs.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/grub-core/fs/btrfs.c b/grub-core/fs/btrfs.c
index c4ba5f110..63203034d 100644
--- a/grub-core/fs/btrfs.c
+++ b/grub-core/fs/btrfs.c
@@ -383,9 +383,9 @@ next (struct grub_btrfs_data *data,
 
       err = grub_btrfs_read_logical (data, grub_le_to_cpu64 (node.addr),
 				     &head, sizeof (head), 0);
+      if (err)
+	return -err;
       check_btrfs_header (data, &head, grub_le_to_cpu64 (node.addr));
-      if (err)
-	return -err;
 
       save_ref (desc, grub_le_to_cpu64 (node.addr), 0,
 		grub_le_to_cpu32 (head.nitems), !head.level);
@@ -445,9 +445,9 @@ lower_bound (struct grub_btrfs_data *data,
       /* FIXME: preread few nodes into buffer. */
       err = grub_btrfs_read_logical (data, addr, &head, sizeof (head),
 				     recursion_depth + 1);
+      if (err)
+	return err;
       check_btrfs_header (data, &head, addr);
-      if (err)
-	return err;
       addr += sizeof (head);
       if (head.level)
 	{
-- 
2.11.0


