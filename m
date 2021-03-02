Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lH9Me-0002Mr-Um
	for mharc-grub-devel@gnu.org; Tue, 02 Mar 2021 13:03:20 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:33050)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9MZ-000275-1b
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:03:15 -0500
Received: from userp2130.oracle.com ([156.151.31.86]:55428)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9MS-0008O3-NW
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:03:14 -0500
Received: from pps.filterd (userp2130.oracle.com [127.0.0.1])
 by userp2130.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122HxleY180726
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:03:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2020-01-29;
 bh=MKMbu8SLKh3Nn5vZcllcKtam/Ot/BqRrupy3oqp9iwQ=;
 b=Xz6cAqdvZgTnNXlPGwEJCZhlGQocZ8Y+Ay2dwKjhLW02T0agZAE8yiXXbqwvldgJqm2j
 D8s2o7X8YK+IYl2UEqw6ItlIojL4KvFG6/BduEpvVMz4NffzputO2Gd5Ixdjw5lL+3ie
 BUbD/BYTqyNYVYrR9VlknPsDCaTkFhYrpJIfEdW+/+ncgTzYmdo8hNOpnZBwlec1ere9
 9FFBxVeBoAQ/guTA0ED/r1qXQ4K6IS0axIA/qm8vjJXaHy8eac5OtmhgOoSLX8sTvlEz
 G4dBcT8pmJMHsXN02Fhp/yZVUPf2kDWHs7+4XUJAuO4PmvaQcXeD79scNEo8cTMzz/g4 OQ== 
Received: from aserp3030.oracle.com (aserp3030.oracle.com [141.146.126.71])
 by userp2130.oracle.com with ESMTP id 371hhc21ky-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:03:07 +0000
Received: from pps.filterd (aserp3030.oracle.com [127.0.0.1])
 by aserp3030.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I14li135306
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:03:06 GMT
Received: from nam12-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam12lp2046.outbound.protection.outlook.com [104.47.66.46])
 by aserp3030.oracle.com with ESMTP id 36yynpgn5q-2
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:03:06 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=LOwgxxC0tmMZ8QarsjiyfvxLINaMEFVj2BPfpFf+hQXAvbJcHjGCuUgjE8SOT0qCpre6XgSzv7mQG/PFOBM1gVzdC0vxKZlogUuYNy35pNQXsvUhR3/fLnUWtHeQCSIUFUme5sYQTJz3LqMAn2bqfPp07UHFU0XUaP650KCyl4jsJI3IV0KcDta3KOHWtIAGSp6XA//pQkT1COMs2wDmydPJQBHNv3bxs4hUT4m2IJ3mtnmHtHomyFCmwdNUgHNz5IfyEBd7Elrxnw002haa5jhGKBR027+trsaUqo/rhSwumWs81ySYHsBcB6S7BkUCNj+HPtQVJC+wZPLqE2x00Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=MKMbu8SLKh3Nn5vZcllcKtam/Ot/BqRrupy3oqp9iwQ=;
 b=PMedDtRYDvmTDPHWIx+r6/4tNSTmgQhyxP0lxpqasRD55m6n3ixZdIjk+ttOYM4FCB0LsbbFY/55rgEmBu5XEVtvx8b/UNvARQ5Oljwvc2TL+P5QGoLpD51PBMqqgqO266yrs2dBy+GPycsTSl8wcSNlQKCSvM6sqzzp//YiE6qzMD4mL5YZ52H2pRmngcbCObQYLv3SocxnuDOQ9Qu3b81PXFCGfx7jDpdjiQm1FZs3z4RFp9hP9/Dvgi0EBY0AykQpmHC2gyCvkstVEbbsc8m0++3H9N4+SEKcVVEcMCqMylXDdtQJ6C4a+occNuyCbs2rPGM2a7jmQDor4D4KfA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=MKMbu8SLKh3Nn5vZcllcKtam/Ot/BqRrupy3oqp9iwQ=;
 b=AUeFf7UTwr0gFC33EblZGmQZCG3U+yjB3ghm1Vj9RNPcXb1/ZlOsgrs/Ci2T8d0Q3MqmURt/O7jnQLLxqtERbbtZPXH5/rx/G9yPJIWEfJSyIQryXPEJ2weyWHe6VkavbWAwJUc1394YHVjPQnZ6t4QM6WfIwE9u7DiMYal6/Rg=
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN7PR10MB2723.namprd10.prod.outlook.com
 (2603:10b6:406:c7::26) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3890.19; Tue, 2 Mar
 2021 18:03:02 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5%3]) with mapi id 15.20.3890.028; Tue, 2 Mar 2021
 18:03:02 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 028/117] io/lzopio: Resolve unnecessary
 self-assignment errors
Date: Tue,  2 Mar 2021 19:00:35 +0100
Message-Id: <20210302180204.23887-28-daniel.kiper@oracle.com>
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
 Transport; Tue, 2 Mar 2021 18:03:01 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: b308b02a-48b8-4433-dd8c-08d8dda56be2
X-MS-TrafficTypeDiagnostic: BN7PR10MB2723:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN7PR10MB2723E3F37CE87AA226D1D3F1E3999@BN7PR10MB2723.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:229;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: Rntln7ZU7mCARD02hPLyR9p4tUDjdZgJpHVYdfuyxqdNNJRw8mkzHIOfkyXPaZbRpV3H5NUY99S2VZIS/SK3o5/udm9IYapYiwtiwY29XxVqfOUXz3cXUscTvuDcdFykfBRy5q0mRJ3kgdzAmeg+X42edowLFl8HDrkiunBgQW27tT7vo9ga5/h4S5aP0m41cKkzbc1nLgrQzG6Vi1BWrRJvBLoJmwDC92sE4HhSk0kEsOkOFugRfrASMV5Qr2AdPW57JPbrD3R4SblZ3yl1Bpn9uVWf7GhZc4qYz9rzgfjqGmKsZXoZICYQpiAKpUXGXskFTcmIHdnKqZgcyuNAeTaRfQ1Jy137YLQb8DldUFA0QDGcMOgaNLReo9s4tVyGV/V6itj6OtN+yThixgCeh+rmL7jVyqPrub8/Dx3IwZTjqp4XXywjq5+beaVaMOA8LbsZAIZp231cpreh6unXoF9sOARvLd6Iw9nB2zcN64NQjll3WP3zRRKsvUh6hDH6U3VQgP9u5QZvdWkhY1dHDg==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(396003)(39860400002)(346002)(366004)(136003)(376002)(8936002)(66556008)(316002)(8676002)(66476007)(6506007)(66946007)(478600001)(6486002)(5660300002)(6666004)(86362001)(26005)(44832011)(2616005)(52116002)(186003)(1076003)(6512007)(956004)(2906002)(6916009)(36756003)(4744005)(83380400001)(16526019);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?wncJDzqp9EhJW52rpaQ/kmtp1SNRsdy7HkVtWyRj9pvGIMBEMVtOGZtFbGtT?=
 =?us-ascii?Q?6QWpEj2w/I51Wyyqo0Yc0nrKw37IQau7xtwgBm6IF48dngKcESPTE/H4flrF?=
 =?us-ascii?Q?Bw88MfiEDnX4nyzAeRe+HHMzd+K8dFhJaxpyCvSuf3DonfH4Lb0e3VfZ+hvl?=
 =?us-ascii?Q?GfIACJPIBxMU76eGPLOZAxwnwXiA+uIC3ABDY6B96v19s8Pe1CJsbM1lkH7t?=
 =?us-ascii?Q?M3wkWBVOVgPM8osOWLP/OHewzcX5jtdWJ/3wb4890716IOkMMFGQ7susp7V+?=
 =?us-ascii?Q?fddxlECFML12TxOoUujSm0Y4p8t2y2bPkrmqhP05nYk0GbvtLWW/KUMKL2GQ?=
 =?us-ascii?Q?EiIr1ifNeHo4ylXXOWhLcg6Y4x45egYKPpvsrZ/cDVourefC6TytxdL3t9bZ?=
 =?us-ascii?Q?rGwrYTat450OIXovcSZTx4zcKGwnMwHeBqlWxs6sTFqh4TyBsa9kDOIwUAk+?=
 =?us-ascii?Q?Paq+Qm5Xg6LCHDzz104xiRfDImP7BAWBsUBSbmpUjJea83nYPqPjDa5y0/Dq?=
 =?us-ascii?Q?HZlNJ6NEVSlRMVaKrJIQB0eNgLn9XKM9QMiyBykpfpOi3bz5htk7SUi+IQ/9?=
 =?us-ascii?Q?JM67ELWaXIzhHcC3Nw1Hq5xEPBGs7z4dy1UCUTlnIYaL1XhEp0V5IlI6S/4s?=
 =?us-ascii?Q?RNVQHpx/uiWsqVP34UbFMd2Ww3LR+MaWLhdasWMpF8SrEMtl2V8+4sBzGW1J?=
 =?us-ascii?Q?uP5vwb8qps4tUxgbzWmOmRrLqEVNsHbSGXgKRt/s1eqbF0Q00JEdFUoLzUZr?=
 =?us-ascii?Q?ek2ExZgjt5N9aSApHkLR6LmIAxmc24jZ3eiXCmC4IsSq17f6nHtz2DmB76S2?=
 =?us-ascii?Q?Rky2/iFO+hua8qksQRek4O5GNc8Y3rM4O0Cq06SveHu9Yi6DUzW8+8V4cqGA?=
 =?us-ascii?Q?BpaNOkebhvIclmX/bepazu9lblveb6m0UYClSMm3U7+AYZ484xez4i7BJDc+?=
 =?us-ascii?Q?YiUJEf4Z97+QYhmY0vROUm0Q26JZEqdid8HuhCgJH5ASITJDAvTqA5+gsVhC?=
 =?us-ascii?Q?B+W9ceLaPyczvuXCtxhBfyhC6mYyZp1AUKhMejU49AOxMoMv/ADbThMvlMBt?=
 =?us-ascii?Q?e+8JCaCXWKGL6Mh921vbTKdalygT4Lb5/gtEYpIU68uRhOj/HWBcmYFovurh?=
 =?us-ascii?Q?d+zuMkavD5Czi27yAJBhKPyS54SyB+hXbFIZqNtg+F3MH2a+PPIodWrAD+Eo?=
 =?us-ascii?Q?stYACO6XBgTu8hzVUfnehvrLvA5pfhhLY+7ld1pcnwbcqE5nWVxofd+EMT40?=
 =?us-ascii?Q?lT6fTVKuLWzGToffZHkKUvkAPXqSb5/PrcXqp4nquJATbcTEPT00oB43ltjj?=
 =?us-ascii?Q?k1jsetj864/Ri0JR3XhRcSBg?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b308b02a-48b8-4433-dd8c-08d8dda56be2
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Mar 2021 18:03:02.4346 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: tzdjp7YLXPYVVgDxkgg+mAQCxfCFrSzg2XUtZTUGyoa/9/oLgM4sP1Yma9SDnaLy+XVSEj3R83lOAtTce3edKQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN7PR10MB2723
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9911
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 mlxscore=0 spamscore=0
 bulkscore=0 suspectscore=0 mlxlogscore=999 phishscore=0 malwarescore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2009150000
 definitions=main-2103020140
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9911
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 clxscore=1015
 malwarescore=0
 mlxlogscore=999 spamscore=0 phishscore=0 lowpriorityscore=0
 impostorscore=0 mlxscore=0 suspectscore=0 bulkscore=0 adultscore=0
 priorityscore=1501 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2009150000 definitions=main-2103020140
Received-SPF: pass client-ip=156.151.31.86;
 envelope-from=daniel.kiper@oracle.com; helo=userp2130.oracle.com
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
X-List-Received-Date: Tue, 02 Mar 2021 18:03:15 -0000

From: Darren Kenny <darren.kenny@oracle.com>

These 2 assignments are unnecessary since they are just assigning
to themselves.

Fixes: CID 73643

Signed-off-by: Darren Kenny <darren.kenny@oracle.com>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/io/lzopio.c | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/grub-core/io/lzopio.c b/grub-core/io/lzopio.c
index 30144857d..a7d442543 100644
--- a/grub-core/io/lzopio.c
+++ b/grub-core/io/lzopio.c
@@ -125,8 +125,6 @@ read_block_header (struct grub_lzopio *lzopio)
 			  sizeof (lzopio->block.ucheck)) !=
 	  sizeof (lzopio->block.ucheck))
 	return -1;
-
-      lzopio->block.ucheck = lzopio->block.ucheck;
     }
 
   /* Read checksum of compressed data.  */
@@ -143,8 +141,6 @@ read_block_header (struct grub_lzopio *lzopio)
 			      sizeof (lzopio->block.ccheck)) !=
 	      sizeof (lzopio->block.ccheck))
 	    return -1;
-
-	  lzopio->block.ccheck = lzopio->block.ccheck;
 	}
     }
 
-- 
2.11.0


