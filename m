Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lH9Of-0006CO-CF
	for mharc-grub-devel@gnu.org; Tue, 02 Mar 2021 13:05:25 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:34248)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9OY-00063Q-Fo
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:05:20 -0500
Received: from aserp2130.oracle.com ([141.146.126.79]:54070)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9ON-0000Ee-Rx
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:05:16 -0500
Received: from pps.filterd (aserp2130.oracle.com [127.0.0.1])
 by aserp2130.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122HxEVi041357
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:05:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2020-01-29;
 bh=Nxm3Hu6T1R0G0UvsaXf947+wRTPDRdqkl4sA9zFxD7Y=;
 b=T/JbWGgDRUslNhvB03xW1HwX4xu8CsZNxq4fKm64jaXnIoUnxFQqw9ck/4haeMKkXwVO
 VWLs/huGN+kwJWa4ILmAzfuDwzjiRdC6UANdAmHeD0hQuS+J8HpeL3te+7Qn6u7Zuxsn
 fFBu5KK5kjTTNfAK+d/cu2xftaNp+W8ZFqdvIZwvzk83N9WSIEeglXM4ZbKagM80Jmt6
 bBJ63jozQK1Rh/dGZG2bgklv/1YErh3NgMI8+8epKsUwBpMij50a+nGjBctNoJzOLHHT
 ktrKTttOtqr8L95mNf1pMrdXlemIAplYFjLbX7HSi+onAZKUz7dF5+L2bpgV0rqG0I8Z 8A== 
Received: from userp3020.oracle.com (userp3020.oracle.com [156.151.31.79])
 by aserp2130.oracle.com with ESMTP id 36ybkb8r2k-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:05:04 +0000
Received: from pps.filterd (userp3020.oracle.com [127.0.0.1])
 by userp3020.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I0YRe067554
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:05:03 GMT
Received: from nam02-cy1-obe.outbound.protection.outlook.com
 (mail-cys01nam02lp2050.outbound.protection.outlook.com [104.47.37.50])
 by userp3020.oracle.com with ESMTP id 36yyusceu7-3
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:05:03 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=BCTdw9Hw3Bqni9B4Or+UW4T41prNwkbumKuJ9ZKBUd3So8xajIYW9uN7MDJsqLSS/o5jfJLFBWDqD30ICFlXjhybhQxANL2C584vRFVpsrYeqAt8I873XHsWcFVWgylvi1lSCE2nQ2iYjJ1F7RdbA9igjVWb0fVMILGFkwmzMuPn2aGskQZN8J4clPJ24vCBPGLBmFHqpteYTLgs5T5hnMvVZ8jFXQJBKy/vVIiyWyOtYdX723MvbVtajsT0aT8jhQmszFnvt2WEdGqJfvEkG/sajSkazUVNwgVljwfyYffaDpVUe3xZp5HJm3c2E5R3H4iJUY62JYKy3xHDDj9puA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Nxm3Hu6T1R0G0UvsaXf947+wRTPDRdqkl4sA9zFxD7Y=;
 b=lE5qAgSYlXWDbDus4VVCtF9nPgdp+uPC3RhWwy6XPE5ZjWdyuFD7pIcccM9wkQIpnXVASKZ+fJ/a/+d8fpYhZ37GbCf5xPc6N/55pJA213kRkk5Iw8Ya41vB9g3oh15KbwH0xdkvuVGsQ4xZqzFwrgBEpkn773B8zZ5oM/01bGYMCpIrerCRgAJwn+kBt5xhf0nHr895KvGWNilPVQ/XlAwogB24c5qu3IvkY5E8Je8Mq93pVHrBAKKO+zpraJVKsWqVCfsZ8tVy9qePb5Iz+o87gDehsp+DiwBtYbLSTzrUvcpEqHembx1VXWhQ7ebzNEW4lvloT5zjYQtRIggxcA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Nxm3Hu6T1R0G0UvsaXf947+wRTPDRdqkl4sA9zFxD7Y=;
 b=saWUMM366bKhaiJFh9JPp+uvYPNOzfQdnLIB+8W7gTDYR7UNzeMbtwpTycoQHuFgzezROz06XMJfC97Vasg09SaHKOHpp4AZp/WIzKD6XnfrJcd0ASQe4vQoZmNOQrsi7r+D8RLOE7vkYqZ3fRwMxz5BE5YTZTWGNWVX71fZpjc=
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN0PR10MB5094.namprd10.prod.outlook.com
 (2603:10b6:408:129::5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3890.20; Tue, 2 Mar
 2021 18:04:59 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5%3]) with mapi id 15.20.3890.028; Tue, 2 Mar 2021
 18:04:59 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 084/117] io/gzio: Catch missing values in
 huft_build() and bail
Date: Tue,  2 Mar 2021 19:01:31 +0100
Message-Id: <20210302180204.23887-84-daniel.kiper@oracle.com>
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
 Transport; Tue, 2 Mar 2021 18:03:52 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: c7beca04-bcb5-40f6-b2ce-08d8dda589e4
X-MS-TrafficTypeDiagnostic: BN0PR10MB5094:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN0PR10MB5094461C307DFE7915344C58E3999@BN0PR10MB5094.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:439;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: RlP3oF0PfL2/WCQ4BsMpYEeckq1k/VwzO/WFzBP/JmM96c4nuqawFAumYJ8cbwrpf0ZLjMAnhcpYtHROMicvnpEqgivMDOdrnLiJu8uL9zMg/08kwqtER/E570uzh4jVlToLP9EzHzREUT1fxb6cchV0a+g3nIvv4cePDURxHxa7Q9FJGZzMoUkLOaHZMIeRoj5dbcsUF6wY1MojjK5ts1buDZw4NIMD8UachXH0M2Ktx6xj9zq+bJEn8E3fl5FKkgeHLRoaMCw/HrGu19MtCTvQKkBgXEWXxe3kQvFuAfiSX6pzipKfjLlSrDl4+wg1WON9IVJ4lpkX+cbLEYUr8qFQWchhdwI7wa//uTDAZ73d52ZkDiiNw6yBcvusyBwhKeUDGxO2ndjl3fRRUh+BSyT7XXQra0CidOyct+4b/gP4dyXwLEU8ySlwjnoHzGl6Lf5j07lZoC1b8yhLirnh1gTdq8NF6NJ1OMJ1Dl+eO6AqTOq4re7Bx2vo6xAvu6i9KPDqspeV5au3ZC3VCVNPFQ==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(366004)(136003)(346002)(376002)(396003)(39860400002)(1076003)(2906002)(6512007)(478600001)(6666004)(66946007)(26005)(6506007)(66556008)(86362001)(5660300002)(66476007)(6916009)(6486002)(36756003)(83380400001)(8936002)(52116002)(8676002)(2616005)(44832011)(316002)(16526019)(186003)(956004);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?qr7Qhmyg9adwR5MVMib0KVYm/2ofy7zDszSdox6CCWDt4CnOVTUmRoauAuXR?=
 =?us-ascii?Q?ni2yfyXyov9ryu5RnRIOm59c/mRZacOxdCUWtVJeoy79eWCZrD2M0Nw3XzeG?=
 =?us-ascii?Q?A4gLCZOa7HoA/QsqMjReMOkGSjxJHvJW7jrHvXfp2fBwJ9T9ZfyVGd8ABHRG?=
 =?us-ascii?Q?373I/uuDe508/btQymGMTyP2ML4TAfNUWNJxwq1wGILq+cuDkYiVJ+RSqsZI?=
 =?us-ascii?Q?D0z8RSLmgqZ2qLpWEytfl8lp6bcsHThQxy76hQhL1TrFi4ymU5usJsNHe6F4?=
 =?us-ascii?Q?0ipe44Oz7GD8zWQvJy/3wVRFY97Iv7iKYSfDnc9ZwWEhRM/08V+AktuFidMk?=
 =?us-ascii?Q?0aZci5LQyyZVbVh46u/xi233D+cZa2wmOZBhPiN2SkiXBA7/3S6d52caHE3m?=
 =?us-ascii?Q?UQ9SS8LTLRVq78pFkuUaDDDPOdwPXljkmA0RdYVTTyWcw1kzuECF50ouZzhb?=
 =?us-ascii?Q?9iDyoIq4kSxA7scX1WWi/u9G6G6hIezPtZ6PBmYX0q7mzlFfqSE468ckPb4/?=
 =?us-ascii?Q?sNuNByTCnUSDgSw1fU7cRzaeGdOtRgVhE9VbcrZhLnuyEOCttxXOdBdzPg6S?=
 =?us-ascii?Q?l6wbwwQTLU5tR9VukmTI+zNbZ2LLoTGO8LULU8/rey5pwgRguZHpEfGt6AtT?=
 =?us-ascii?Q?yqFMVC//Du/hs3HoMQw87JVwpEyFuymGQ30QC57zowuWTZ8Y8rxdyFVRbjlj?=
 =?us-ascii?Q?C9VYSZxUOjisTXHQzqJfViHVBk8RdlrJKxoF8ieolQEm48N3xiQh/01Z77iE?=
 =?us-ascii?Q?sMXNE74zoRl8cq14qR4lL0MWw0vMs/HlgwP2o16QBxUqFVK1W7iW2KRbumke?=
 =?us-ascii?Q?Epa6PrZJHKGxexJTXTrsAnCfx0qS09mnsImtkAN6N2yzyoYD3vhfVvdPrlyf?=
 =?us-ascii?Q?olfr5tCFtbAU3aYZOa5IoBamO6w6u3xyiSgjA0LnvUIEtb06CuT/xZTQ5jvI?=
 =?us-ascii?Q?C6wC65NGDci8Yt12c3INd/7Ggif9ke8QHcV46cruQSAsyouYL8Z35tpQdtVV?=
 =?us-ascii?Q?knSttdlZxsj1/Nq6I2jGylduwB3Py3AhRCNu9zXg3qIOWn5FOhzw5F2luwZr?=
 =?us-ascii?Q?0AIPA7lZdCHSoEZumLNad5IDr39I35u8ec7ED+iY+RFbscvmHUrxGlLreVZ4?=
 =?us-ascii?Q?lDqAvLeJL3BDBKRY2v3lmEYwfxUMwe14FcSBG4PcAnU32Q16C6Bl4/x/7JkP?=
 =?us-ascii?Q?6AKZflxqPqQ0qqMpnFvZ2kA1uEazwms4Z7nWEKlg8A+H8a3+RZfQfuekfv7M?=
 =?us-ascii?Q?vQwADRhRnXwv5KpHOA0N3kUqw173EaU2cdqvAMhGxKQ6zufe5hBymyibgTiB?=
 =?us-ascii?Q?X5Os/uTbx6F3N9H3Fo0gs/LZ?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c7beca04-bcb5-40f6-b2ce-08d8dda589e4
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Mar 2021 18:03:52.7143 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 98OBAwEC0aGMDm08IwE1denBusHNm4VL2akvvg52h7oQwiswrgxjshvukx+Pd4cmkxPk1OS08veVd66+rqYSrA==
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
X-List-Received-Date: Tue, 02 Mar 2021 18:05:20 -0000

From: Daniel Axtens <dja@axtens.net>

In huft_build(), "v" is a table of values in order of bit length.
The code later (when setting up table entries in "r") assumes that all
elements of this array corresponding to a code are initialized and less
than N_MAX. However, it doesn't enforce this.

With sufficiently manipulated inputs (e.g. from fuzzing), there can be
elements of "v" that are not filled. Therefore a lookup into "e" or "d"
will use an uninitialized value. This can lead to an invalid/OOB read on
those values, often leading to a crash.

Signed-off-by: Daniel Axtens <dja@axtens.net>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/io/gzio.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/grub-core/io/gzio.c b/grub-core/io/gzio.c
index 4236f0fd4..19adebeed 100644
--- a/grub-core/io/gzio.c
+++ b/grub-core/io/gzio.c
@@ -507,6 +507,7 @@ huft_build (unsigned *b,	/* code lengths in bits (all assumed <= BMAX) */
     }
 
   /* Make a table of values in order of bit lengths */
+  grub_memset (v, N_MAX, ARRAY_SIZE (v));
   p = b;
   i = 0;
   do
@@ -588,11 +589,18 @@ huft_build (unsigned *b,	/* code lengths in bits (all assumed <= BMAX) */
 	      r.v.n = (ush) (*p);	/* simple code is just the value */
 	      p++;		/* one compiler does not like *p++ */
 	    }
-	  else
+	  else if (*p < N_MAX)
 	    {
 	      r.e = (uch) e[*p - s];	/* non-simple--look up in lists */
 	      r.v.n = d[*p++ - s];
 	    }
+	  else
+	    {
+	      /* Detected an uninitialised value, abort. */
+	      if (h)
+		huft_free (u[0]);
+	      return 2;
+	    }
 
 	  /* fill code-like entries with r */
 	  f = 1 << (k - w);
-- 
2.11.0


