Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lH9NL-0004LY-Hl
	for mharc-grub-devel@gnu.org; Tue, 02 Mar 2021 13:04:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:33542)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9NJ-0004HQ-V8
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:04:01 -0500
Received: from aserp2120.oracle.com ([141.146.126.78]:46676)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9NA-0008V6-GD
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:04:01 -0500
Received: from pps.filterd (aserp2120.oracle.com [127.0.0.1])
 by aserp2120.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I0diV102251
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:03:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2020-01-29;
 bh=eWBBtpfqFaTtAzzDMsrPgVU1DWxSOl/TrFy8vM2arZI=;
 b=rU2k9KidvkZBzbK8mbAIe40L9bZeuWKj9HNTz50sf/JTQaHh0PBTgsmwOljojHfayLDj
 /uWE/GPsG19yC9j+Q+XkOfB+kV/8sC7OsHqmMdpwI16eaYjiEFBpNsdgWHD2dPwU+6s2
 XXOJldioVmMN0Ev63mLqreWpMYkpH3BkoKrcU44WVxg0D7syQ5ab4ZkClDcTtESWXW/s
 1zCiRyczZQEkfR3GiyqfzKhlfMvQGK0dLyzef0vyoGvnY2hq7AhUP9KLLp2+I4ZRxaWj
 DSLZwaRTU8E3SvldJTWCgW7tm1vl4LByWibWpfggDzjG6Ht+Kw0c2w8HdtN1WHKig2Hl kA== 
Received: from userp3030.oracle.com (userp3030.oracle.com [156.151.31.80])
 by aserp2120.oracle.com with ESMTP id 36ye1m8kjy-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:03:51 +0000
Received: from pps.filterd (userp3030.oracle.com [127.0.0.1])
 by userp3030.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I0xcG172910
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:03:50 GMT
Received: from nam10-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam10lp2100.outbound.protection.outlook.com [104.47.55.100])
 by userp3030.oracle.com with ESMTP id 37000xc0du-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:03:50 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=BESLOcg47O4xgssas9rMlugMJKJYkgcqa/zmoMwy1WO9l7AHIb2quzeJMv9vX885+HjHaRl1WU/nQbzv5woyK2HltWUTrMFgL6WFDOepiuD9ZvGn9P1nwDJr3qlo2JPJ2x61NDFBaTp7BySir1bwSX6bv5R8rt6VMVQancl870eH83K/s6vhC3RBAl890WFuhw+VnpOebIab2xbAPCGEAPmRyDJuVmXCpMjKV6B2UN/KUcXJ5TBZbZNYimBV2q4P4HPDqZ+k1s22fEhVzRDq5EZ5nRxBQLQITGtfUtTa6WB8kofTFBjcsBZrPgRziOAjV3zRbqWAQnNb7/z5qcXEUg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=eWBBtpfqFaTtAzzDMsrPgVU1DWxSOl/TrFy8vM2arZI=;
 b=I/jz7b0MXwUQ9UrlLvpeCyuwsHat3CD/tQveyVOIrdQJtJv8MXqyyCUSiYObPSGGGAQNzqULWke93239SJ+BxpLgiu7pvscy+4SPV4+ZXtfXg9xA99+NA5j+RoQWMGhTAQJzDbM7MUFixHc1AAENOP8LD+vU/aYGSbax9969cv21QNzNg8PMV6z7mwVr9cSTiOHFs7QOzy3Ltt3IqFUm+VuyKSxwIty3PpB4h4QI96cVLUKMjdv0VCeZdFf7uycaADBajiuvo8JmP45vZA71dB1gUlnfjP+hYmvGsBfq7/W05srhULetZTzHFWSdQ4i7W0e9N/cG/9bUQbWRcJznUA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=eWBBtpfqFaTtAzzDMsrPgVU1DWxSOl/TrFy8vM2arZI=;
 b=PgjHwM3n/A8FPZI2v+Ri4XOhCl2D7kEo6pX2ynueLpmGwTgScIcBl1u9WETnYQ9WCkEAFYFHHkYKqRAUlNQTyur5XOFaGf1BL/YCk50XnhOXR7lGg1pIYq2lzVSBiop+KcYGjqR/mIUd6pKN2ETPKYFH+0wfn4pYBoZVQE5WHSw=
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN6PR10MB1314.namprd10.prod.outlook.com
 (2603:10b6:404:45::19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3890.23; Tue, 2 Mar
 2021 18:03:48 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5%3]) with mapi id 15.20.3890.028; Tue, 2 Mar 2021
 18:03:47 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 052/117] gfxmenu/gui_list: Remove code that coverity
 is flagging as dead
Date: Tue,  2 Mar 2021 19:00:59 +0100
Message-Id: <20210302180204.23887-52-daniel.kiper@oracle.com>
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
 Transport; Tue, 2 Mar 2021 18:03:22 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: e3a8d44a-b2fb-4c42-628b-08d8dda5784f
X-MS-TrafficTypeDiagnostic: BN6PR10MB1314:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN6PR10MB131484F3590A03268C80B5BCE3999@BN6PR10MB1314.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:6108;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: h3Gpph4l7JwvqHGkWttwU57kkUcEFNS7ettINC3v+Uu7izby2pXAfXvuHmC7UTLZt2q45Z5BS3Rn8R1FXEcQvnkGMlW4kddGGwdKwr7mhrznyLg/NkduU+EpwqQbnUqBMpalV25r2+uTQpl3iTr7NL/Yq2OZy/Dn8ILqd3KacRg4O/c6F3cd/aE9vfO0JGtXWVVoqM2haF1m9EUpamvQGOceqJ2RAY8BC+mOVlG0jQQXP0GiS1ZBc6AyWh+kbBSH9Fo5HWCjxATQVpfChiffsU8GimiaE7tkq4Z7K4HxMOfT2rdeak2embpgDSpVvhoDMC9dhg06XRAIIUy0dafWE94587gBXcE64wb/I6fru8vdsu/eSR3ejsNJQBLhj0q6JKYGslHrBYbuLWlfacEZjWPOkUiRQFFJxi2U6u4B4qbgGT0xt/Z/bI+U9TbEmbjRd3v5GNX7Nz+kFqwO1rEb4sX7ZlwAxy4iELwWdu3xgmkbHI0f6BPXHXvjSg46GkSfrjbWVzeGToNRX6AnopQ8VA==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(136003)(366004)(376002)(39860400002)(396003)(346002)(6666004)(86362001)(6512007)(66946007)(478600001)(4744005)(83380400001)(5660300002)(36756003)(66556008)(1076003)(6506007)(6486002)(2906002)(44832011)(316002)(8936002)(186003)(52116002)(6916009)(26005)(16526019)(8676002)(2616005)(66476007)(956004);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?rbADzMSVyYliraZEV8syE/bfIGnm/6o6znitM+uvx+QUXPf4ECwQpzQhvP9k?=
 =?us-ascii?Q?PE7+yI13ELEfagp39BGW/c+vHISnTqyvWXpfai5TeS1x73w2Yko7lxMRTwn0?=
 =?us-ascii?Q?pbW9aDrOWzQW4/DluNDbGgiRRcQ/ZqEfRpOaZkhWTHpMCNDL/WYkD7lBz7Qk?=
 =?us-ascii?Q?vrPytX6tzWH/YVQUHL+RDMljkCprjgIVIariXu9fwkqjYe66R6fpO3kbtI2Q?=
 =?us-ascii?Q?zTKV0AVPvFA2nEB6YFkpe1H+IMSnfKhVADUw4L4WLOUwWSya5Oa+VaXnh9ds?=
 =?us-ascii?Q?iayZPEvSo+mgydc1I6M3SUQptJI/mLIwRacc6Wb9Ub9QXjbBbzOUPw/xnSwt?=
 =?us-ascii?Q?UohQT2ArNHwsnMO0IKEcV2//VwNfNLPUKGKZme8jYSNyO8HU9jYMnETPNMKx?=
 =?us-ascii?Q?mGqUCHsMX6YLvXPDhBCGfvE2513mezbnsbjysqCLzPy5rzA1uOEVv/zAceMM?=
 =?us-ascii?Q?ciZmcU51fzbxSVPm4sEKF1tMh319GNjTY+G4PpPjiiNvh20sC1Kfv1RFQhoV?=
 =?us-ascii?Q?sAuzKMGdh6g2D59vYHEIK4BkulvGjJrZ7yP5zdbWddCPwG8jOce9hOkaquyI?=
 =?us-ascii?Q?710ZZilMUl5gz+D/nCnbM58EEaaodAcAgCmQ1/cIWmJGYeNceWnhPkHgA8GQ?=
 =?us-ascii?Q?yUMzvuZHczwBpXmQodYo/9Ohg1IBrJPFzOS2d5p3MSE/77HqnRX/+rChnWd7?=
 =?us-ascii?Q?NBhSTLyBBjUslPlPJnap/LxyENNL5N1BoNMI13vFkpR+k2YAxnqrWDvYms2R?=
 =?us-ascii?Q?dBzamKZ4cxKYFR0xYs65hHi7VqabaEJDxquZP0nZNU91Rj/c4AEx32zOPZXy?=
 =?us-ascii?Q?0MFrE9HoItcCVkdM5tO1FRCGRJrOYYJGqBjuE+lcBb7PNAo1pWPcnLzE5lRJ?=
 =?us-ascii?Q?XyvmjIU9H2ilVFk3zNybkNnbjmEnfaeb4bvIbf7tizWpArpmZBFwezXLHXRx?=
 =?us-ascii?Q?afJwrIF3ZXLanCgom/LuTRXrRSYzX4VEch+hBQPsjx1vcHQP/5ib4PRHYmSD?=
 =?us-ascii?Q?DMgd7NIysHy7CaRkVmXddoQ2ploVxR0ssefLnQnsdOFlawgCairqPkyw+5s7?=
 =?us-ascii?Q?m6kJlhVSBtkLDq/G7XX/mGkWsBorIZ27xEhxfiMF3KxTlvVhRBKz7rb0diH1?=
 =?us-ascii?Q?Ha3lzW599da9JuYyiwghAlJkrgGABDbvqTaSBxZk0UYMJA7tj7gwF8Nkqhe9?=
 =?us-ascii?Q?W6J87CcoDVIWcHAoqeImlIQab2UbAXQjNcL30v1f/kMCvGof/acTguSUr3NN?=
 =?us-ascii?Q?a9dfAbzzTmN+nlAQ07cBJDqcEeCxr9KUn3DE41pyVwcw1kdGhEa//gPDri+a?=
 =?us-ascii?Q?C0pn40qQ/nO7rPzFv+t9AqkV?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e3a8d44a-b2fb-4c42-628b-08d8dda5784f
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Mar 2021 18:03:23.2874 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Nk9QC/NJKRnHmxAJQOQbZVGAKNsoagMgHnGK1ks/BLk87WOGbc+LWNw4xi/287EU/AgTR1VcAS1nVq5n/hix+Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN6PR10MB1314
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9911
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 mlxscore=0 phishscore=0
 malwarescore=0 spamscore=0 mlxlogscore=999 suspectscore=0 bulkscore=0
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
X-List-Received-Date: Tue, 02 Mar 2021 18:04:02 -0000

From: Darren Kenny <darren.kenny@oracle.com>

The test of value for NULL before calling grub_strdup() is not required,
since the if condition prior to this has already tested for value being
NULL and cannot reach this code if it is.

Fixes: CID 73659

Signed-off-by: Darren Kenny <darren.kenny@oracle.com>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/gfxmenu/gui_list.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/grub-core/gfxmenu/gui_list.c b/grub-core/gfxmenu/gui_list.c
index 01477cdf2..df334a6c5 100644
--- a/grub-core/gfxmenu/gui_list.c
+++ b/grub-core/gfxmenu/gui_list.c
@@ -771,7 +771,7 @@ list_set_property (void *vself, const char *name, const char *value)
         {
           self->need_to_recreate_boxes = 1;
           grub_free (self->selected_item_box_pattern);
-          self->selected_item_box_pattern = value ? grub_strdup (value) : 0;
+          self->selected_item_box_pattern = grub_strdup (value);
           self->selected_item_box_pattern_inherit = 0;
         }
     }
-- 
2.11.0


