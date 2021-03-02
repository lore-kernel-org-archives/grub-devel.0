Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lH9NC-0003wU-P8
	for mharc-grub-devel@gnu.org; Tue, 02 Mar 2021 13:03:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:33400)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9NA-0003rQ-RN
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:03:52 -0500
Received: from userp2120.oracle.com ([156.151.31.85]:40944)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9N6-0008UC-75
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:03:52 -0500
Received: from pps.filterd (userp2120.oracle.com [127.0.0.1])
 by userp2120.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122HwoRV176849
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:03:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2020-01-29;
 bh=ANZoQwQN/oGQJdmJLSKLK0m9+ppTxU3pCSB68qjZo+8=;
 b=WGFUkQCd8W+HFsSyqpeSCk8ZAT7cAKoqga2SVh1rofWjNRkoHY1GysyYqLWvqd8ma1Yr
 jyzKXInuoz7D0gajKimr50WYN4F/inE473yqdp9zXXFQgtj1SFa1RunC3nNwJdJA4yt9
 MHBVeXjmLyWci7t9qmuBqq+eRE2bKk0HcpDWslfhmAm/9KZTtMiQZTiLahfuM0EZYMjr
 qJxDjP2YJidGYjqdFAftaaMxzoLXC/RuHHwGkv1XqVqnSsyTGUTuhZcPH6fGixw4wSf8
 gFILgSGfkwGXKW18/8zuZCOhcT40TlK9ZWmBlUQ7KFGIvOl7uoYxFNsZ/Ip1X001g57I Uw== 
Received: from aserp3020.oracle.com (aserp3020.oracle.com [141.146.126.70])
 by userp2120.oracle.com with ESMTP id 36yeqn0juj-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:03:46 +0000
Received: from pps.filterd (aserp3020.oracle.com [127.0.0.1])
 by aserp3020.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I11u3177161
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:03:46 GMT
Received: from nam02-sn1-obe.outbound.protection.outlook.com
 (mail-sn1nam02lp2053.outbound.protection.outlook.com [104.47.36.53])
 by aserp3020.oracle.com with ESMTP id 3700007x9x-3
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:03:45 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=npwzoMjUR/2HgkDP26fRyyccMvMQ+Z/gp6anjgNlStZTw2coAa1HXhH/Uq4SbYZmDohDxVQQUMF7g1xnLhvQTAbvyRBTnIJuy0TSYFqKlRVYlCw+0/Q/a/16b6f53F/bfZbf1UYUCoxCiTKSC6WyJpCoFWiSpt3h4BRyx3u1c5D1IgsLgocg4WBEsyVj9lG2TUgxwDYnbptba+jRnw800gwJWUilZ2uPJnbhOcF6dgDFTTd7Zcu06RZE5um9kDvWp8KHbAz4CdO7W9OG7VwXAPYroDM+Xy/UXQjegBOeZhcvcCaHcKjHEhBU8a6u5pPqnrJiOCLZCgpmcREy/UiPVQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ANZoQwQN/oGQJdmJLSKLK0m9+ppTxU3pCSB68qjZo+8=;
 b=VXPWuoDFymnpriXLWqPyYvJslvJz/WPPcOpttlrbT1ij+5vwpkQhb7HIYRRDWzsLsmFIpnLkD6aFHJDLrQIAc9KZo+kzrY4WK2osGH6jYNHARJd0PUtRK/Aka8OM/d5aoTuuaJDvJw1YSLZAhyrlE2pkHHurjqvFEhpLmSfS1vtbkjT+p0yv+3NUoJhRFN2vOQuOl1F1XgATT6SOYwrDkxbDeW3pWUoz1OJ/AfAsp7rfiAaYaXWt2xum5Q00JPdMpKGezZ7JRS7wgWs4rsy70x6RNCuBXzDkEYtTa83u64+/4gVIhjR9+rYkSjBrnWvWsLPq5eQg3tac0wBGw4GStg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ANZoQwQN/oGQJdmJLSKLK0m9+ppTxU3pCSB68qjZo+8=;
 b=bQXSoj/76QgQBwTt8Aa2QZyG8Or4RotQ89LgZOSmP/OWNVyLlDF+3bC38lSgcq8eUK77/oSKuYpYOY1ZMdwaLi9m0iXyfQKdE5XveW71tfl3sDeEkeB33gcNz2OiUpZMeDSe+O3sS/ucVScN3QTUmBnRzhxdyM83q21tHRkpsKw=
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN0PR10MB5192.namprd10.prod.outlook.com
 (2603:10b6:408:115::8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3890.19; Tue, 2 Mar
 2021 18:03:44 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5%3]) with mapi id 15.20.3890.028; Tue, 2 Mar 2021
 18:03:44 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 043/117] syslinux: Fix memory leak while parsing
Date: Tue,  2 Mar 2021 19:00:50 +0100
Message-Id: <20210302180204.23887-43-daniel.kiper@oracle.com>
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
 Transport; Tue, 2 Mar 2021 18:03:14 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: c585fa8c-1c8d-45bf-aeb5-08d8dda573c1
X-MS-TrafficTypeDiagnostic: BN0PR10MB5192:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN0PR10MB51920977045D1A9501CCFDC3E3999@BN0PR10MB5192.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:3631;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: oe7Fq/Nw+iUo029gcv3fxSqod/b6XAMQz7PepjfEOdG63UQvBjcHnQizVtd982P0xBkZFjXfjct3+MlQOF/AOsuT94no+eVq4sUJNEbJvAFwrrVbbtPECcQEaR9Zj1jt1V8phftyPZHBKGw/o3xEFPFovN1ImV4YfK9CcTty3KZacrk1CEkNQvqLOE5HWbLgiw6Eor+bw1gzuzz52zx36RDxG2fnU6XcLb32QaJgVKE6Hi59ERa06cVZ/PU35GYv3+cXkAIH4vf8J7D5mkZJIxWtf+pR0FFOa+ZDDNUeVdc6uoZdtfxDWCq/ZICNe/qnVvFCIYYSsOzJ5CbLC1+JhvVssKR7RCQbGIFMNYswPG1Iq/EjO4r08G5+gWPYH9gjpxiFfpXnXhJbBuGuEYBBd3PV7cOui4Dy6n/LxDAp313iuUNL80YxB0JfuHIPhK4bm8rPCxJqu8G1lnb+bN7TOrVpxSvDxSXjfsT2ijtSwrcvUyDXqghxsu5LA8Q5bQxExlL5G29RYF4RTl8HjVcopQ==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(366004)(376002)(136003)(346002)(396003)(39860400002)(6486002)(478600001)(2616005)(44832011)(956004)(186003)(1076003)(16526019)(5660300002)(6666004)(26005)(4744005)(36756003)(86362001)(8936002)(66556008)(2906002)(52116002)(6512007)(66946007)(83380400001)(6506007)(316002)(6916009)(8676002)(66476007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?mqwcRo7YQsIr04m0XHLUQ9ku8pIVVoZsa19XBxCuV8Ol1QiNkKLy40r0SEub?=
 =?us-ascii?Q?evyIab7eQTBJJdJEhaSmg2x1hMC/ILk6qhg/ylviA09dt3Px9uY2utiL9ICB?=
 =?us-ascii?Q?5wu2cEqsc87t1BuAwhr0ZE54fp3Zg5kprSfS5+x/st1Q9eecjPPo1t2v+/vb?=
 =?us-ascii?Q?yv+qmY7ERRVdV5hgeRwxW/vRTmJYjQhf0CirjUHorqZgAtMCaRNjSjFtfcYT?=
 =?us-ascii?Q?o5nBjGnYhVcm6QgYDyWv6HAEjpNZXR1080B33RqLz7KonMpzvalXN7BqH4na?=
 =?us-ascii?Q?rn1XzoD4M/3+Biofy+9zd3o62HV7qgEaVLvaQai15MzmIrjNSR02Q3KGxoMV?=
 =?us-ascii?Q?gc4RdCkmWKxsvUr21UaROa1NeN32F2OvPeyo3XcYcL7mmm0BScpOvPlBdqaY?=
 =?us-ascii?Q?dDF92hZbb1gHANnX2CsGM0z9EGYjRscbrPQJXHwFLs6IrPfVvJM9+TAs90Uv?=
 =?us-ascii?Q?EUpQ4fIhXuduw/8i5ENuNfBbNyz29MiMJmFcbPjah3HOJ3d8jKyW3FulcLZu?=
 =?us-ascii?Q?eIzj8HM9n/QOrZr2ocYfgE+GBxV65O1g6EHy6c6l7UnmPZ3XVs7fNpDZxLNn?=
 =?us-ascii?Q?EAfMOgo42KuNYKp2un7yR5FWKr642gIfQQxj/GM+ziN/nEgDOKvStBIgU5Cz?=
 =?us-ascii?Q?fbsLkyM4S6nXy3s3W8tcT7WO4c6U/ORQyJoGfScVy2SqF8YdYf10N0RFB/y+?=
 =?us-ascii?Q?X14v0vSBoJFJBRIT1f/8bXPrgw9IAGtxkUok7VMPA2JARqdMJZeZEG7GqUvx?=
 =?us-ascii?Q?Nh+Pdqw1jnYRNvCfPVDiXWLpUzxZLbXXBH/dyG6Hx7bXFvW2DHhRfgUBOiVJ?=
 =?us-ascii?Q?PlpPORlqPI3iWhH+b7w4I5NaPdfKPw3KXhQTvBSw/XVrHcBJ46EWaarnsFlZ?=
 =?us-ascii?Q?N+lviGhYNKtS19PYrkk359hGfovrVN/2lqsFcM6gJwilf52IX1Mez5cFvhNW?=
 =?us-ascii?Q?xo9EukamgaKptoJTgJ1j/9TE2105Ahs4Q6pvotXgbnq4mRwNEQbYuJ05Sy1t?=
 =?us-ascii?Q?fDkcqATdPrMhTgYv2n8s60ZOVP6m+L/t8NLKVYBmHM+X1n3RG5qIVBI0E832?=
 =?us-ascii?Q?PwK5MYmZ+a/gKMFJZW6TJBXBVbod7aVxbFUUzm5IRGRN0mrR8S/NNaQg93na?=
 =?us-ascii?Q?vYfl5qoYKzwBbSQYcf5HI+OzjJNJ4ZTFzjW07WuUVcaJZ1oYOo2w5PycmpPI?=
 =?us-ascii?Q?bvUIouVzD4gc8t3twHEGlSVj2l9kI1TfWFi+wPS0KDtdf6lI0l5EeHqGWWtt?=
 =?us-ascii?Q?P0eZlhqvkayQCaG2jC8mE2hg6RyCSrU6t13Hp9S2E4eilFOf+a7uDJKD+RZg?=
 =?us-ascii?Q?Mwk1DZciVFyhiuhpeSdnr6VK?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c585fa8c-1c8d-45bf-aeb5-08d8dda573c1
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Mar 2021 18:03:15.6399 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: HZclAfw4Fg4XYVPO/+eUcSAFjK7Z7ZDD+wNRgiVjD9qkFzavo00LtokJZrXrOnDIudHZRYwH4wQVab31cfelHA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN0PR10MB5192
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9911
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 mlxlogscore=999
 phishscore=0 bulkscore=0 mlxscore=0 spamscore=0 suspectscore=0
 malwarescore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2009150000 definitions=main-2103020140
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
X-List-Received-Date: Tue, 02 Mar 2021 18:03:53 -0000

From: Darren Kenny <darren.kenny@oracle.com>

In syslinux_parse_real() the 2 points where return is being called
didn't release the memory stored in buf which is no longer required.

Fixes: CID 176634

Signed-off-by: Darren Kenny <darren.kenny@oracle.com>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/lib/syslinux_parse.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/grub-core/lib/syslinux_parse.c b/grub-core/lib/syslinux_parse.c
index de9fda06f..ff244d2e0 100644
--- a/grub-core/lib/syslinux_parse.c
+++ b/grub-core/lib/syslinux_parse.c
@@ -737,7 +737,10 @@ syslinux_parse_real (struct syslinux_menu *menu)
 		  && grub_strncasecmp ("help", ptr3, ptr4 - ptr3) == 0))
 	    {
 	      if (helptext (ptr5, file, menu))
-		return 1;
+		{
+		  grub_free (buf);
+		  return 1;
+		}
 	      continue;
 	    }
 
@@ -757,6 +760,7 @@ syslinux_parse_real (struct syslinux_menu *menu)
     }
  fail:
   grub_file_close (file);
+  grub_free (buf);
   return err;
 }
 
-- 
2.11.0


