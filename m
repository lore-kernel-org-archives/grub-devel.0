Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lH9O7-0005j5-CL
	for mharc-grub-devel@gnu.org; Tue, 02 Mar 2021 13:04:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:34032)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9O5-0005f7-Rk
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:04:49 -0500
Received: from aserp2130.oracle.com ([141.146.126.79]:53934)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9O3-0000CY-3V
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:04:49 -0500
Received: from pps.filterd (aserp2130.oracle.com [127.0.0.1])
 by aserp2130.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122Hx4AV038956
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:04:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2020-01-29;
 bh=2xKaK5S6KdYoblFBCO1wvCfwpk6AVSX9a4k0+3rkkAY=;
 b=GnCqS1Saaqup/0aLe03gpcyTh0LcXYJ/TmMKeC6NB6I0pLUpTaJnkr6AE1osFMELifel
 sNtdloJhXTafegR9pTOPy/J8i3RE9EcmR1ZviG5pj1Ywz0TNTrloxseWDrJyGoR62JDP
 iUY/553kke6hXKQ1ZjXF6upAPsz97/Dbaezogx5l+ymNisIycQC8O6a2aEWmiz+XX/Dt
 9/kq3fZw9sIdQxU1DthrQAfXdfrrL++UX5kyfNYlKwRePVTqnCzOnE+OjC6joHtGFHW/
 WSQDDMWnbCfxG7et0bp4x7Btsh4+kI0ZMocf2N2e18eYMTu65KpPwMfd62j8XqMF/Jxk wA== 
Received: from aserp3030.oracle.com (aserp3030.oracle.com [141.146.126.71])
 by aserp2130.oracle.com with ESMTP id 36ybkb8r24-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:04:46 +0000
Received: from pps.filterd (aserp3030.oracle.com [127.0.0.1])
 by aserp3030.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I13eG135254
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:04:45 GMT
Received: from nam10-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam10lp2102.outbound.protection.outlook.com [104.47.55.102])
 by aserp3030.oracle.com with ESMTP id 36yynpgq44-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:04:45 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=Vni25ied//bZMiaclIKUloxF0FQgkgrZImNIUg6xxJSwPgMovzV2vw3758x1yYLrlwaEmYoaybL6cl/36faKdCj09nflq8WCMadPCgMIIo0nVQhTO3Qvp/LgGPUmvi3U+ML8SrIZAp61FAy833kCERhyqgdE6oNlrYBswf64YFTmS2o4Jx/3lFoRnJPgV9y5kWrjDrhv2lEmA84x+uCFM0MYnL8CoQtV09WQbiLhoAeBLl323LdDELV9vujxJEDe80x5cUxl+9A3YvDnLIf0YA7cRAlQ/7qCmSlHsqCNMH9Epji0Jbc2Pq7LD3D87Z7afjz7CzGzrGkGMeUoU97gHw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2xKaK5S6KdYoblFBCO1wvCfwpk6AVSX9a4k0+3rkkAY=;
 b=ZMBzLonwsqZlfMyFfO8YPBEuvbKEdLS0lnH+orij/HIKDovuwi7V8+Qe0E3DME1GxEfYqiynZz+L8XuafYsGfTUIt3o2GU2fyL+oboP08j2Q/hqpMn+wMkrqLhApF9s8moCc7D6B+Tl+0Q/wPgG3daAaGqJm8bnud1BBENN9yy7E81cNhDi0Bxjw7cmYvCI82HngeO22jLXyzZKx43MWJ9r7v/Cn5o3KXXlARtfLzBqNeLQbl4O7nQVS1JYCkFdb4jhZhUboGkN2potKML+kkHnUAPKLtidEcZtg7YYsmAurYoXOGJzmxc8IknOZ0oqwRAjYzBYeAGC2WNdDayOylA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2xKaK5S6KdYoblFBCO1wvCfwpk6AVSX9a4k0+3rkkAY=;
 b=nLJUhvW2ACedjWi9KqCZ4zV8JanMB+85RRhHLi+e4KOhTBYhmBeF+JG2Mkk7DkuzDvM8FbUNeKC1pJQcptxuRSNXfe07qBO8hqv8SdDV/tBLjrnXvP41efp/RFo0ArHh8U8ac518KU0O7l783bGjnv+EE6qcFQEgSjiM86gjCqg=
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN6PR10MB1314.namprd10.prod.outlook.com
 (2603:10b6:404:45::19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3890.23; Tue, 2 Mar
 2021 18:04:41 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5%3]) with mapi id 15.20.3890.028; Tue, 2 Mar 2021
 18:04:41 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 072/117] fs/hfsplus: Don't fetch a key beyond the end
 of the node
Date: Tue,  2 Mar 2021 19:01:19 +0100
Message-Id: <20210302180204.23887-72-daniel.kiper@oracle.com>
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
 Transport; Tue, 2 Mar 2021 18:03:40 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: d2d23fa1-3817-4aed-c3ba-08d8dda58329
X-MS-TrafficTypeDiagnostic: BN6PR10MB1314:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN6PR10MB1314E3F5C342B771B87CB066E3999@BN6PR10MB1314.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:392;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: c5TOEmWQl1GpiTDXtlAOQfD0vwck4dQJYB48g0B+0DCPsJVrTwjmmBINZEz0XK/lbsuHB/D6GCwtV9ca4EwwW09cFPiLGNk2j52VLjhEjp4PSpLnOwcLHZEwhGq3oMDBHIm8ZK7j4kF5p6yeh6bQKg1vFlr4/ELDkn/JqMKHhRYTrfF874wmkzXGEXyBzH3bySPcUjnL0cRyibyFDBC9wcoxVKRurWTbO4vCdfrpjICE5XbbfHDVXl80zWirGZp2o7+lM6qT9m3H0+acZ7PavUXio1lGbmbflEz+VNISrZSu37H45mCX8brHZFIUPoBhavjbTdxVBwfy9x0Y7KYJ4h1V8Tztt4YQdqOsP1+yWwFQxnOg1wQ1GVdZ9NeSsv5B223PEnzEdWEKGQK1B2yfgkqz34h8lyHnq+ONEprigabZgDRdsadCqXQbLNsDTbPyY6G9TtD8q/d063xO/izd/nxJBQjZNGT1HtXiDBECPsf9ApSWMjPb2QPyrKXbzJvY/uWhUtl7cVXVEykBkcdPsA==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(346002)(396003)(376002)(366004)(136003)(39860400002)(6916009)(26005)(52116002)(16526019)(316002)(8676002)(44832011)(186003)(8936002)(66476007)(2616005)(956004)(478600001)(4744005)(66946007)(6512007)(86362001)(6666004)(1076003)(2906002)(6506007)(6486002)(66556008)(5660300002)(36756003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?Qg/j9rX5eTBbzfvL6SERqfAWxVpuKZAT2ff0CDyA+6Bnjp1na+4tjMYkxtoW?=
 =?us-ascii?Q?Hx3ZgCI+tMd6LzuS086+kTt+qhOxEiiTwdG8zQi2t+kAZs1mpzZ2G230ECM0?=
 =?us-ascii?Q?8XbRi5wwEZFJJ12AOsXkyvv2ExM8s5cM5Sz0YYWGSZ16aSM0XynnIHx5AwBt?=
 =?us-ascii?Q?dlTwBVNN2rKn6+l1ZOa6Wjxi1mPm5v+m36RxRQAQtwMjq4AjlyIBv9rzQ+z7?=
 =?us-ascii?Q?SwMxsTx1GTttlf0Q3L4bfYiJ/jT+ptPIVwxcQ2AhDO5i9q+NOZHkUMvlJ/uG?=
 =?us-ascii?Q?ZWW2eehW0fY4VCrKTtyOPE6oG5nh5JkxG7+h6iK00wqfC3PeGoIFpSiJpxH0?=
 =?us-ascii?Q?FV1JzB3ZzzLSNEvKsAJB1RtYl8lEHaxjr20OSA6YqYkPQiOUFbvYBAUf/XTK?=
 =?us-ascii?Q?SSjrDlhXm63xZjo3r0lsX72yZ1aoYwMB3YuklZgLeqTn4zUU17UKJ/WSkCKx?=
 =?us-ascii?Q?rw5LcrJEBjAi2q2q9YndVoPhE7uI1obIPZjFCJKwuJNt3oXjv2r7JFlX+rA8?=
 =?us-ascii?Q?FBAdXemYY/tT2Hp9JFst65d7csuSJfVG1sMg4+Nz0i0NlbaonaJFkIn2fEef?=
 =?us-ascii?Q?XWvBO997wOv57G0lakTpTn8ta3ZlOCJxdXfL3IKBHd4n8gkK8HfBD5UmZ+bS?=
 =?us-ascii?Q?zn9ZrLuYuFm2FDUGYo0Z+YQXVA+B4ioZJFQY2OVy+0INIjavPa02P8X5iqFJ?=
 =?us-ascii?Q?bZaJGaTUF5F2uJWTMVzjx+nvFBLbrKWKLnk3KuloKRBRloWK97NWq0wFzqgh?=
 =?us-ascii?Q?2OS77stto0Cn4+r7z0holke3hU/qmN8AVlDPhmKb4GQDAeGyIxfUBtqIbbtO?=
 =?us-ascii?Q?qURB512XIm/heQQQCgzYg8PP1lAp1tu+4Y1dtPcWE8mWw41ICQYkfPxczCie?=
 =?us-ascii?Q?YieD4J2Rrc+oyBc5BqY54bRVc6yBoaIiBgwTU435ZRuLCnNvKQxqZvTcaDLB?=
 =?us-ascii?Q?syyPdIlPUenPLdPFRkrERJxr+wOe8ctkDqR/Puh8rY6glsW+mE6yLYzliZXA?=
 =?us-ascii?Q?EXe6hXlgcDCl4xityroMwCRGlxynTbHZjqFLUj5Tguu6VsUCAk+IdTZHPygn?=
 =?us-ascii?Q?lxfbwTDJFCUR7wQ+pgKORuyYbHzrxH9xxKNUUa6p72lo4ERnd3MQ4+e/oLIs?=
 =?us-ascii?Q?EPm58OeSWRb9pSLsmmHwpG3NF3sez9iDetROkb2ANFbFApMY0Gz9gPbNxWQo?=
 =?us-ascii?Q?1TbXlygGuHLJoREf8FP3CTEFrArsPr0BNMqmo4XYtg+wttRLhd3XOR0hXz9N?=
 =?us-ascii?Q?/Gjdsoxv/j3opmPZ21J5tsHlRKUYqT61CDD3qc/plAEBC2mNC1zjm3GcY2Cy?=
 =?us-ascii?Q?+0JYeWCp0hZllOmFbjs12iwn?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d2d23fa1-3817-4aed-c3ba-08d8dda58329
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Mar 2021 18:03:41.4878 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: dnmsANyvaGB+zwKsP+fOUnOHGIeWG2KkoVyJ9cCyxYkdBR6ECmCDR8mH6NGQLBCMu+rOstR41O/l7KK1MxdjBg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN6PR10MB1314
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9911
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 mlxscore=0 spamscore=0
 bulkscore=0 suspectscore=0 mlxlogscore=999 phishscore=0 malwarescore=0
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
X-List-Received-Date: Tue, 02 Mar 2021 18:04:50 -0000

From: Daniel Axtens <dja@axtens.net>

Otherwise you get a wild pointer, leading to a bunch of invalid reads.
Check it falls inside the given node.

Signed-off-by: Daniel Axtens <dja@axtens.net>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/fs/hfsplus.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/grub-core/fs/hfsplus.c b/grub-core/fs/hfsplus.c
index 8fe7c12ed..1c7791b02 100644
--- a/grub-core/fs/hfsplus.c
+++ b/grub-core/fs/hfsplus.c
@@ -635,6 +635,10 @@ grub_hfsplus_btree_search (struct grub_hfsplus_btree *btree,
 	      pointer = ((char *) currkey
 			 + grub_be_to_cpu16 (currkey->keylen)
 			 + 2);
+
+	      if ((char *) pointer > node + btree->nodesize - 2)
+		return grub_error (GRUB_ERR_BAD_FS, "HFS+ key beyond end of node");
+
 	      currnode = grub_be_to_cpu32 (grub_get_unaligned32 (pointer));
 	      match = 1;
 	    }
-- 
2.11.0


