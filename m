Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lH9MU-0001uD-Dz
	for mharc-grub-devel@gnu.org; Tue, 02 Mar 2021 13:03:10 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:32830)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9MM-0001kR-Qq
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:03:04 -0500
Received: from aserp2120.oracle.com ([141.146.126.78]:46244)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9MJ-0008MB-MY
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:03:02 -0500
Received: from pps.filterd (aserp2120.oracle.com [127.0.0.1])
 by aserp2120.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I0JX1101955
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:02:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2020-01-29;
 bh=XhaQPEevVbHKzGq50y1bOPqPlhokhHKa2g05aqh2laM=;
 b=x3Ari6Ou760tu0XqdiwBrmq4KwilgrFUa0skiK6RptZuKJ8CESb6MAnWArLQlw2hW7nN
 B8o/FqIN6ljxHMaMoSjMVi78rfoEnEPTLjilYJuQTvYFQDFO7JESwXlyjg/D9AFhsA3D
 npQUFkGE/E0vpaWuDOgvJ8w4W+lYYs8bQsG4gXz1dPWIC1Ewr9vJN2BV7Ll49HHbOE7p
 dIJE3F6dirAzWf+rpA6D8ggBDxoTpn/NTSzUjeNkKon6JOBf/i7XHNzrKUt1+rhSw3IU
 XmUP7tn/CzIt/QJ08YB37VmPCCdWc7N5WuMrZWC4I51UNxon4ASMuUAMFy6UnTBQPWCs QA== 
Received: from aserp3030.oracle.com (aserp3030.oracle.com [141.146.126.71])
 by aserp2120.oracle.com with ESMTP id 36ye1m8kgm-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:02:58 +0000
Received: from pps.filterd (aserp3030.oracle.com [127.0.0.1])
 by aserp3030.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I11bq135065
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:02:58 GMT
Received: from nam12-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam12lp2048.outbound.protection.outlook.com [104.47.66.48])
 by aserp3030.oracle.com with ESMTP id 36yynpgn1q-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:02:58 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=cG99xQw77AdDw7XU5XbQppr5GIB6TyHCNd4O/T7NgSRDHi+CB9g/3X5mT3+hK3OnnPjMdKYwxmqC7LAbuVl2PH90WS9rEpxg8haSiIVdezmb+FhBbOCqqJpMKlBM2i7YI4g2aREjbYZjJlikyF0mLI4xepCMphz11kq8G9qIDYl6SfV15Af03j+6klWergKcOELRldVhD+OWyYT3Xw34yB5UomcDX1rxYzlWWok+trIFomzWWReVoPUyd1OzhDvX6MBHvJ2UhzKiuL4y3Luk9y3SFJJSbMKfYgpA/rfZNGOKyJTnKIK9aCy3eIDbR0DWNZHzzvbswwmXHY9PQbQhrg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=XhaQPEevVbHKzGq50y1bOPqPlhokhHKa2g05aqh2laM=;
 b=ZpIUXbeZuKrUeO5YFjVbbMpUckAjr4PQ2kkIHMw+4T8+PJvYXjW6Czi3NxrbNsAo/+aiF9x1wm2A2/8tz0Edv/jPudZ88ZU0/7I/m4qujWU1pZJeqTv3EGcrqrnCZJPzcxOAstAnmTw4GUut8Y0WAwVm6tEdrasPZClCfSx+5Affvb1pyppCEdr3utUji/cA6w1axJAUPY5ZiRTeI1O4g1wlG7x7Zh13//rXti+qoTgcMJgGMLP2615P+nU0gU2sP0QRTcL/9fOEaVxJIW6Hd6FxR9aqr0+51pjULreJ4u5x61AzKp0lbtV3QIvAT6kkfTVkzXX9Dr1j6+YKjGGQmw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=XhaQPEevVbHKzGq50y1bOPqPlhokhHKa2g05aqh2laM=;
 b=PWS8vAQQ4sdH0rxTOIHrrr8Yg7fgb+q7SP6KMBRDqkrPw3lUHJ277JzMaTSNUYmDbv8DWsWQac3KaIVj46ZKTSOdj628Q/CXbFM2xBPCa1tCNFejzFGN7NyKAX13nKwSK3vRYEaSCKRRfrtWp9QGXAE3wlZCurvSGbSmqNN8xLE=
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN7PR10MB2723.namprd10.prod.outlook.com
 (2603:10b6:406:c7::26) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3890.19; Tue, 2 Mar
 2021 18:02:54 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5%3]) with mapi id 15.20.3890.028; Tue, 2 Mar 2021
 18:02:54 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 021/117] kern/efi: Fix memory leak on failure
Date: Tue,  2 Mar 2021 19:00:28 +0100
Message-Id: <20210302180204.23887-21-daniel.kiper@oracle.com>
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
 Transport; Tue, 2 Mar 2021 18:02:53 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 535d3eaa-f0f8-49f8-7a87-08d8dda566f4
X-MS-TrafficTypeDiagnostic: BN7PR10MB2723:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN7PR10MB27235ABA1D3A5DB04B365F11E3999@BN7PR10MB2723.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:419;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: UnQodAjaj4gJXEdaHqItLPakI4DG4nOwHIU1myEY39k7KDYVCPp42koWDhbm1+TvJQYEcQsWJ9G9wr4hFbwTBJTUJuD09TohERhXlsSM0kQJMYla8/l2A64/yYx/SNNGvtohlKBlt/MVJg8HPaqQrun6RZ3ZP1F5Dy/vJbgxIfoJiG9+sxmDjJ5yvCA9Z7A7FdDbad8FrKeaZp3THWpcLjccAp0b1QKTfNNpaLkkt7/QPGQ2Qstxre5Fi0SBXbdaVGMA6q3avTQlErvdutEw9iVj42ePu1JV2+8HZdvOfWmlh1I6VMHkI0uZSlm8o98FimP4OJYkF69DyS554a0p3Cet0AhWbdQm7z+ANrwDGARCkAkTWWeqvAVk/qhERLhY8nn9tQugwV4VAednkD6I3URzqy8TS7kFI6SF/ItrFb27T+AWEGwcQk7n63ywfxpJ7d3fwPE0FfD9gkr6Db3isZO4SFqizb++pZEV33dTDqKmVaAC/3aScaoW61a0vss71ouXeOjWagKKvaJ5wU48sA==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(396003)(39860400002)(346002)(366004)(136003)(376002)(8936002)(66556008)(316002)(8676002)(66476007)(6506007)(66946007)(478600001)(6486002)(5660300002)(6666004)(86362001)(26005)(44832011)(2616005)(52116002)(186003)(1076003)(6512007)(956004)(2906002)(6916009)(36756003)(4744005)(83380400001)(16526019);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?IoqBDTEYpLlBwRRLu6LbTQxadBpV0+51u0D05GkK1Xr9k5ayEYYv8vp2ZKZZ?=
 =?us-ascii?Q?gndQoypdMl2Y1Lp9tml9gft14oAJS6KiFlCw5izB9hCR3j1MuQCvHw+p5ARB?=
 =?us-ascii?Q?L5c2er1XLfS8dUQetjVBRvNOwPzyoWBrTB1QFhSmILR62arQ+NFaejqLInlu?=
 =?us-ascii?Q?Pz7nNbE161goCae37MlfdqVD3DfbaivY0RvpTHGxfo0GbtTN08MHTi/N7j4s?=
 =?us-ascii?Q?gtMiVFPNRgC2g/sWjowhwFDQ4j6zP/k6o/e0D7amaGIPl4/jZa7sxSGc8FkP?=
 =?us-ascii?Q?xpXV69cwJLkgl0WvLRZrxjYHEdbjejtrtOIXW2+aPrU43q6AoXqG7nzjHmeZ?=
 =?us-ascii?Q?/tb0uxYjnMgntmb3P3GbPj6VamaYFSEgte0nYqyYpShW6zLU5YEjesxfYRKz?=
 =?us-ascii?Q?aMXDZCtVuY9rWG1ArcSfTZxa1JtTqPX4GOCA30VOjKx3JITHlgwRFPwIG9jE?=
 =?us-ascii?Q?8biHHwhXHqjFJLRlw2b8RT4rLA6XBbTYnrGIBYr3j+yamD53+eZdnhnZncd0?=
 =?us-ascii?Q?VfbPb5d3gVXa9e6VWBCh4PFUjbSPor9oFMNcOBrQ2oLKdXTSRlrbqZ7iSPxL?=
 =?us-ascii?Q?KoUmcMMEMMHwCTW9/Waxipq6aIBaAN0CX+V44uGcDzCPP66P55a3h0l085ia?=
 =?us-ascii?Q?hJmFBT1ryDqFQkx2N7OVaIc35f2qv4ecxSWFkyDm/14axr8Ax5pHsjY5DXfh?=
 =?us-ascii?Q?KPTo/YRefCslP5Vt3nB4Two9Dx6HOqhTB4J+daI8hOvcKA8n3Iud7ry5Brq0?=
 =?us-ascii?Q?LO9YGO+UmMmk2r/E9KPSuPmL1fdCw/62Plzw823yFrBCqyY9nCNEqCQNtayo?=
 =?us-ascii?Q?HwN4F6XdSeYuwCcKKysY6O4t2Hnjh35HSJ2HrRDwFVqyrRpyyM7FPJBnoEhf?=
 =?us-ascii?Q?aGb8PkSOsGO5+KgrVryanG0+UH8zqgbzSHIf3EylP4XY+yk0yZ2BBAHvdYCe?=
 =?us-ascii?Q?Klr2vVuBPniF7DM94HqGjmH6dA1e/j7hvEJqoI0TMW9YxodKiitR0anlN+sE?=
 =?us-ascii?Q?57krz6EBVnWG9wBxxIUcBqGzD6VUohUlpjTeMQjvoaI6KK54jYUg34SlSBCZ?=
 =?us-ascii?Q?GII1wSO0vjxV0yoYF8jwfLece18k89JHChaJgyW6Uo9e5aS4qNuPd4JhyAkE?=
 =?us-ascii?Q?5XXyhvdTIFWgDMASDmj6hUjpKfhM78EMQiYkCMmbDGxRY2S2XV2nOI3/WAOY?=
 =?us-ascii?Q?Hcv7CuffI3vS3buHrE+tTLtKPO/OCX7x/KEDcKn9UaYrj7vwzKstnXGZynqS?=
 =?us-ascii?Q?hAt6OXLqImPcgur5kbvc6akMsmqjgiUQAJW+1mQ0hlv4IZWU2ZhG0Il0qDX9?=
 =?us-ascii?Q?qGeQ3VYoRA4WVikmh5I3hrWD?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 535d3eaa-f0f8-49f8-7a87-08d8dda566f4
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Mar 2021 18:02:54.1764 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 7D5S11C3Ge1h8tFDsW5dWspkslNLfat/M0REK/7A43rTme9pK37BGUyTPZ3hBozYGlbiHjl5JuU1FST2FXBKTQ==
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
X-List-Received-Date: Tue, 02 Mar 2021 18:03:04 -0000

From: Darren Kenny <darren.kenny@oracle.com>

Free the memory allocated to name before returning on failure.

Fixes: CID 296222

Signed-off-by: Darren Kenny <darren.kenny@oracle.com>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/kern/efi/efi.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/grub-core/kern/efi/efi.c b/grub-core/kern/efi/efi.c
index 2942b8e35..67394bb6f 100644
--- a/grub-core/kern/efi/efi.c
+++ b/grub-core/kern/efi/efi.c
@@ -410,6 +410,7 @@ grub_efi_get_filename (grub_efi_device_path_t *dp0)
 	    {
 	      grub_error (GRUB_ERR_OUT_OF_RANGE,
 			  "malformed EFI Device Path node has length=%d", len);
+	      grub_free (name);
 	      return NULL;
 	    }
 
-- 
2.11.0


