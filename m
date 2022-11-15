Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1ov0Fb-000147-2l
	for mharc-grub-devel@gnu.org; Tue, 15 Nov 2022 13:01:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1ov0FY-00011F-Tg
 for grub-devel@gnu.org; Tue, 15 Nov 2022 13:01:32 -0500
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1ov0FX-0007L6-C7
 for grub-devel@gnu.org; Tue, 15 Nov 2022 13:01:32 -0500
Received: from pps.filterd (m0246632.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 2AFHIw4B005435
 for <grub-devel@gnu.org>; Tue, 15 Nov 2022 18:01:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2022-7-12;
 bh=a6zcGHHS9fVIl64Ms7jZKAvqzdR0xk5xZuICn6SzXZY=;
 b=OVwTZXSRdMZjUlOrSDwVKKJrHx9RqJ4xQdohMBnNPqlUAuHAzSgtNu3mWQHyH03PXIw2
 JTHBJvsaAqJWk3OelxD78ZyvJ72pvI71HQw+5DvpsZAI75+zIosYHw6G4hoo2qxsjltp
 q7zBMo35b8vMkLQOAXHvwwJe6AdszEv5+vfN8qYwA0au3vBYWZbdCNtgLWJLp+0OC/4p
 1QCvt1GQ5kErelDRl5aB0DRNI4xXcL6oYBKsxDiiS5I1TwAUEP9nXUA9LyaHa8P/oFVd
 0tJFaOrXxUugln1eaL53e7wDaVbrpSNeNCTborppy3hGGOUGos7kx4BgUwdwtDAUpB3w rQ== 
Received: from phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta01.appoci.oracle.com [138.1.114.2])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3kv3httc50-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 15 Nov 2022 18:01:30 +0000
Received: from pps.filterd
 (phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (8.17.1.5/8.17.1.5)
 with ESMTP id 2AFH9K8J034844
 for <grub-devel@gnu.org>; Tue, 15 Nov 2022 18:01:29 GMT
Received: from nam12-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam12lp2170.outbound.protection.outlook.com [104.47.59.170])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 3kt1x64p08-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 15 Nov 2022 18:01:29 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=Togl/A3SgYr64W+eDahMZvOWl6omBzz+pqUWclm9H440GHrI2L88LYWABNHRqHlQAmxEqGgJBNxqu5EOk5NuMRmc/WlDRsWn1winyBWc2PkRIIJqTwCAOkTDNSDm4n4/EqknIMoMtI7A1/tcR2W5RlujTpku1eCtTobDMdhfICPhUAN4lKKcnJih01ksiFVa44eMqPgbqhq6dATBp/OngO41eTXfN+/HBjM/gozoahUtalu5jc5eD5160I5YKJMx7pG3h0+/JCMIZl5VWDgju6vE+ekXHrGHd42JogEcgpARrNQOQ2pQIzVLG6AOHRSMMD6aF5WZxh9cmeHGv+myMw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=a6zcGHHS9fVIl64Ms7jZKAvqzdR0xk5xZuICn6SzXZY=;
 b=D0BzCx6D5MxEs27CKd4ke+gZdrPkPkipVdEhJ+8ly/2CcVE74Ng7V8+9rWnBOHwn1t0yKFo1KOX23uupebkPbDkm242f+w1gKVribcKXVMcGbOQeqPdW06FFldjuAo9TzDzWSEp/28VgelOZ5F1ohtzl6uGHpCM3Xr/FRlk1tFR393zTKZ7penophJt8EMS/GY3Er53hp535E2JqhYhg5A5np9nThwBtTVKsmS5fWF43j8xkEFh8bx7TnlVD6OqkH/2tHduunBJcgkjxcxTOV/fPKW8sdBugn9WhOZ/pyIxvdJFFShAeNfzbbSvHKt3fWgW+cFqgXwTwS3O6IUzqYg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=a6zcGHHS9fVIl64Ms7jZKAvqzdR0xk5xZuICn6SzXZY=;
 b=TecfikqBPaR0U6W30P4unOAlN4R8gDRobJafscdon9Xw7R8VZUNvcqUTX3BKyVEuMBSiWYlY7XaQGvaHbPcNbek4IDr+fuDZbv/DlrX073Cpa/biGS4KolSnPFlD21ojGkDI6O8t0jtYW9/ZAxnwzirinnF5cGfzoxqSvQrnxVw=
Received: from BN0PR10MB4822.namprd10.prod.outlook.com (2603:10b6:408:124::13)
 by SJ0PR10MB5583.namprd10.prod.outlook.com (2603:10b6:a03:3df::9)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.5813.17; Tue, 15 Nov
 2022 18:01:27 +0000
Received: from BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::57f4:23ef:5614:96a0]) by BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::57f4:23ef:5614:96a0%2]) with mapi id 15.20.5813.018; Tue, 15 Nov 2022
 18:01:26 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 04/13] font: Remove grub_font_dup_glyph()
Date: Tue, 15 Nov 2022 19:01:01 +0100
Message-Id: <20221115180110.26303-4-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <Y3PTtCjpSbg2T9LZ@tomti.i.net-space.pl>
References: <Y3PTtCjpSbg2T9LZ@tomti.i.net-space.pl>
Content-Type: text/plain
X-ClientProxiedBy: BE1P281CA0040.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:b10:22::13) To BN0PR10MB4822.namprd10.prod.outlook.com
 (2603:10b6:408:124::13)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN0PR10MB4822:EE_|SJ0PR10MB5583:EE_
X-MS-Office365-Filtering-Correlation-Id: bc725ff7-8c62-46c4-f6fc-08dac7336a5d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: du6pBS0Svni3htBLTMO8IYx1RLsye7DfMuY/jAXHRtCYxEpqsaLbt8X30flzBI5F1qQxnmcYVPuRnnXPFdQxsXg/hOFNqWY1nFx1kwwU1eyCql303EVf1oC65yhotz8UWJGxYyUMEvJ8ymrTNx2vebe0Iz8NxTGlglCMLKzKfO3RtnliAxYqi3QzhP6dSEtpM/IN8mbAfeJpwOn90ScnMKEf6wU8/R5DwUaqp5jIem7qpW4O8LVVyF0DjeRRofMrKqmH3jOLVmdpzDlAiort4YoQLAg9ZAc0Ed1hHSd86nC07DwpxqveTit4DZHaraIBXXPvyXx8bJhRcoK0vxfqTJ4xeYR4/QaDw9BuLw6G/o55e/ctRYKJHMKvUIjOyBhWxyLET0u0Oqxt+1EF/lI6AXFMi6Q2XjHNl7j8u2pMHUbb7CZXPerJHvkvTe/YiZA2RW10uWEeM4Pf663rMIvKqGdhHnUG2m1mmabfQRVdUHSuwfRhIIutyxKqQZVibZKmzWMH3P7BOdF3ttLLAr9lKRxYIFPZ995oWhqwjjnVzpwCJSJ2LcvSV1aQZNkupj1lkJ6PoEQPeO8Sp8Tf3KNJ1Eoe0Q33eCwtUyJL9N54PTPyVDD2A0dy6C1LRpaNePeWYMeWxhGl07CUXaUJqqbzEjq+XVhuQueJJht00+QvHwWK6pQCtyyWfc55PyCZcHMUYj9yw3Ft3IKkByVKXjOMNg==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN0PR10MB4822.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230022)(396003)(366004)(346002)(376002)(136003)(39860400002)(451199015)(2906002)(44832011)(66946007)(66476007)(66556008)(5660300002)(8936002)(8676002)(41300700001)(6666004)(6486002)(83380400001)(2616005)(36756003)(6512007)(26005)(316002)(6916009)(1076003)(186003)(478600001)(6506007)(86362001)(38100700002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?f1UnaVjX4yQj31N4tXuNBHpBIKJAp4B2h8iaqAVLsVANUEsJlUuaxJjqw0rC?=
 =?us-ascii?Q?z4Nsgqv3fWiQVavTvS+9lnhq32FdaBRjkB1/uwSUR7bOYQH75WqEMJSMjESL?=
 =?us-ascii?Q?5ZnWcbsmdfsTPkZD2pDcmr5efgHjrWTgKqg7wHMFBJEOE2mJIqwuWLLexPPC?=
 =?us-ascii?Q?S1v3E3IhtdmXqLfuj6BXRtWOupdw6xDl6haiXyiIi2/MhVkbiPkFgugpBz3X?=
 =?us-ascii?Q?XPEuEgFdaD0V54sPyUGZoTg+244h1iBKTAvGNNJaBoDxKPL5l7rvhY7Pas2y?=
 =?us-ascii?Q?IPSNhqTcp1d6qupJEHJITUIUeHU7VDteFdz12841Mj4r4N5sy6DDl+LpnrdU?=
 =?us-ascii?Q?2lVWQpox33Y07EUeX+RMJr2akbSDJMiQusmIyqb7WUyISZK3aGvWTqn4bdp0?=
 =?us-ascii?Q?EUeaHIdFNz21wN8hfPzUjzQzZMaXJ1NLnAUuPtmxR4tWjSFeNaHS3Idf7VA6?=
 =?us-ascii?Q?yvPSqfjRGoq090mfKSc/AEUG6GDMgq1yX4LI7WQINELmiF0Rbg+9clACwF/g?=
 =?us-ascii?Q?GdB3kyOnY3jW9KPNeOn82TAfXCzPgXldFJT/I/bh7lm27+D/z5HIwHZ0GDVA?=
 =?us-ascii?Q?1ubAgZX2yv1op4AtcsaSTBZxtcr4c81CyIBCnTNiZmLnadGdsPTi4x3IvVaH?=
 =?us-ascii?Q?VoYXpkfnYkPR/oN0EmmBAImZCnI/y5lUkxywAZonZsOSSdWO/4yMslGzLfvs?=
 =?us-ascii?Q?P19DkjVhrwQbSNAoqbvEm2v4mDDqDkuHR4zeJP9gyHHjd2gKaqLwBAvNQ/pr?=
 =?us-ascii?Q?/7s2DhKQh7Zl2Lzq2QyF/Y6oZ26BOQxTVfbHi67DAXbu6ZUOjYmtDoKpqHMu?=
 =?us-ascii?Q?z35k805cZWdp+8jcurJv5ok2PPPb4X8LU2XV+JduhciVGQ2GOyzGZO6hW2Oh?=
 =?us-ascii?Q?YWhl/z4gG8eI3yw8HhXwS/eJR3BNaPqurWzSJeoS+HLV1ip3J1VvkjrQLWny?=
 =?us-ascii?Q?ehSX2B+os5W45tyypnTS0owCBJnsxNsL9bLxezYH1UnGXTakLuEs0Gl15oj0?=
 =?us-ascii?Q?ltD8Ay3XqOCFhnYensS0AvNcmBhDQ8Omcmcek/Hb/i18RxgZ6jIhrZQVKeJ+?=
 =?us-ascii?Q?D7cMsKFmhggiKsf7Zjr/amAH4/luoU2QVInvCwAnC/gi1alvieYB0ejDG2Ro?=
 =?us-ascii?Q?GRdV/ATQkdTVtVopTfCqquBkxn0Sk9hXCaAZ7lSc0KmOjkE2Fl6Zll0IeVZA?=
 =?us-ascii?Q?PMSoy8imvsCDSRL8piKHjViEJFRvxDdXPLJkSH/mEYxmdal/2A8E+vXo7FrM?=
 =?us-ascii?Q?29fmUiSH6WJ2v8D72QCnbjsn5efTX42HzScBTa/uVb6SCWHFxGkiMp9lX4yx?=
 =?us-ascii?Q?vucpKvhEVAScC7gmvRaoXGb4s1w/u9alqejjqTdXIPyZ9eeDYPaquX4WtMFL?=
 =?us-ascii?Q?EZNRsCCaodePt5ZEtLsYNAPV5Rk8rfj6wnkcD2n3bh6g6TRzIjbnf4cyI0mB?=
 =?us-ascii?Q?xsBflE+VlkPiYOWJspy/u2MVGRRtQ6GagiQtIGdqUybmQvnxTm+B27SldDyi?=
 =?us-ascii?Q?J3bgHg/iN+Vpa7ysZsXLs7fjGDG9Gy5mntkFAaqSA2vsAfYEowfr1z+Lgz1B?=
 =?us-ascii?Q?kyyZ4ebU89R+8ZhTE1vV5oNgDTj8kQD/2iM0xUOl?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: A/5f1STlkfShd4VGdSQXWq++V1Vo97sANBYBi88hrE+kCjITmsfwrUZ/0czG38Z70/W2nGQKbWKtP7Ni+JBk/KoAPHz31D9WKE+JKvE+WOKbSMg+1n3FlYRIqUTDnzgduWbsFf2mHVS4RpqqdPxWy/qdBcxVS1CmKqJZMqYEAJxIrHBsgj8P1JiggEacNoLOUxp4Ux984FeyIJUyebSzwwm7eiR0Trv4mQ9+pE7VQ61NvAZGZ+Y8pJ+HsNfBhB2CiYFuUxi9Pa4DVt24GNVeAPpCikk3PR9e1p31FPj0q4nkg7xItmL5zmKBtrKhTp9ILvcInsS2CjWjRZ4qfu5iDymqGfgfT1tVOMM/IFT14W3PzMzBPjJTkoAopphEYocCrjhpubfiGp7nCV0ZvM26awHSI/IeuYKF2eVCpfo/HZVo0VEU9hLd/J2H7tNhggPxwsiNaD4bJwGdDVlikOe5ihGQy75Z66yMiByIMC0wsakK7CzX5Gg01QJVt+QmCAXZPnb8MLBiYsdEVU9f9rO9gXNtSUo/SwnJ0CkJR1hM4FhkQt4nS2PmO0p5ZTFFQl2N6XM0C4rHVi0l2VtEVHMnHv+LOz+9QJWCER/TK4IfKRs81PW/H5i2tc0NU048UI/kCzI5fTLhCaqrc3WKjFHGzh1FdC896xaAKa40zKUcuIb3RqAznH4PcwLZVaU5+tnWmAdbmbesVSilgfFi4z3T63R4S3HQzPJA87pPvkqXHSju0yF00Q5c41ruhaBSlBtC
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bc725ff7-8c62-46c4-f6fc-08dac7336a5d
X-MS-Exchange-CrossTenant-AuthSource: BN0PR10MB4822.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Nov 2022 18:01:26.8930 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: qh7FXDotm1uUi7mpBKsEYKAE9xyHd+j2u9j+CEJkEJADyPmCpf10y/d7HSDhxCRJwJsV2EhtTK0WeNeHYWNp1w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR10MB5583
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.219,Aquarius:18.0.895,Hydra:6.0.545,FMLib:17.11.122.1
 definitions=2022-11-15_08,2022-11-15_03,2022-06-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxscore=0
 bulkscore=0 phishscore=0
 spamscore=0 mlxlogscore=999 suspectscore=0 malwarescore=0 adultscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2210170000
 definitions=main-2211150122
X-Proofpoint-GUID: dq2K39nglEd7wOPd8kxLl8nz3tOVG265
X-Proofpoint-ORIG-GUID: dq2K39nglEd7wOPd8kxLl8nz3tOVG265
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Tue, 15 Nov 2022 18:01:33 -0000

From: Zhang Boyang <zhangboyang.id@gmail.com>

Remove grub_font_dup_glyph() since nobody is using it since 2013, and
I'm too lazy to fix the integer overflow problem in it.

Signed-off-by: Zhang Boyang <zhangboyang.id@gmail.com>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/font/font.c | 14 --------------
 1 file changed, 14 deletions(-)

diff --git a/grub-core/font/font.c b/grub-core/font/font.c
index e6548892f..a8576ffec 100644
--- a/grub-core/font/font.c
+++ b/grub-core/font/font.c
@@ -1055,20 +1055,6 @@ grub_font_get_glyph_with_fallback (grub_font_t font, grub_uint32_t code)
   return best_glyph;
 }
 
-#if 0
-static struct grub_font_glyph *
-grub_font_dup_glyph (struct grub_font_glyph *glyph)
-{
-  static struct grub_font_glyph *ret;
-  ret = grub_malloc (sizeof (*ret) + (glyph->width * glyph->height + 7) / 8);
-  if (!ret)
-    return NULL;
-  grub_memcpy (ret, glyph, sizeof (*ret)
-	       + (glyph->width * glyph->height + 7) / 8);
-  return ret;
-}
-#endif
-
 /* FIXME: suboptimal.  */
 static void
 grub_font_blit_glyph (struct grub_font_glyph *target,
-- 
2.11.0


