Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1ov0Ge-0001TP-Ce
	for mharc-grub-devel@gnu.org; Tue, 15 Nov 2022 13:02:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1ov0Fn-00018W-TX
 for grub-devel@gnu.org; Tue, 15 Nov 2022 13:01:56 -0500
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1ov0Fj-0007Lh-LY
 for grub-devel@gnu.org; Tue, 15 Nov 2022 13:01:46 -0500
Received: from pps.filterd (m0246629.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 2AFG3kig008976
 for <grub-devel@gnu.org>; Tue, 15 Nov 2022 18:01:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2022-7-12;
 bh=11Pkg5JxJD8idhQSvmj9OESex96Ydf4QzISWhXnaSzU=;
 b=U5ZKBTh9IZRLIwsuAGijkTN2h23MuLZ8UFw85O4cjQmHghomp2rT8rrQN4WZzEaVTQxu
 udKxB4YCIdugIG8A/gNVntIhcqbpNztVONRmGBBfqpai3kv+KMcViVwciaW6eRBnyODY
 w6lh8zN1nibI0jO1viO4W1C+NPhw1SFkmv48s7D5MKyKZpXTg2cmubFJjEeVzSphMhBd
 xpUaCJkdFLF3RJGn1y5b/ky8opCFIuLkT2L1W4BrHemh1gep+OW3h9hk0kgim74MnBvt
 o6ut8A+g3ntLRuutE4eHTIv+z7nWhzQm2Hau9NVw1qCptpDhil5y/zDP4HjD4vX/yvk8 LQ== 
Received: from iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta03.appoci.oracle.com [130.35.103.27])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3kv3jsj9ra-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 15 Nov 2022 18:01:35 +0000
Received: from pps.filterd
 (iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (8.17.1.5/8.17.1.5)
 with ESMTP id 2AFHRIJ3004576
 for <grub-devel@gnu.org>; Tue, 15 Nov 2022 18:01:33 GMT
Received: from nam12-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam12lp2169.outbound.protection.outlook.com [104.47.59.169])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 3ku3k6xhuf-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 15 Nov 2022 18:01:33 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=DifGr3kqEvwni1APvs/8E1k280K+my1AVN/ZnbijDy/iA5TJcYpVlvSdHMXGFgcv8eONS2wllLtr6HOx9hCRzrhkXg5opBlWxXklz3br/Mh2TM8DWc76FT9VzCKTKUVQ39hc1R6reRC0I2SvitOteGFbVxPZvPVZQ3LAy8xmEzysZDzrAzb9sWC0ajkPlvD47tCpVrSDDnfYaD+hUZ+Bx9Xt5JRGTJbFKo7zfZ2H3WUdHi2efqnIlgYXXpy7MW42K2OLOJNrXSLn2eLiTV9xq0eEKfy4oi304L6IWMXejjUd8MtwgjLW+3yAU8lWy6wWz7VoGk7i1m+Wb7QPH8pHDQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=11Pkg5JxJD8idhQSvmj9OESex96Ydf4QzISWhXnaSzU=;
 b=E4FDq1xrp8+1fH6iSkgV7mgLNVYQOGQsKukpB09An1Vqb/PwzuvXxw2n6RwwpS0jOA35cDKRcW7lewsL6a+Q1MwB3zwqeYkbvz46mcAlGXL1ci2UjQmngYdOL/ND1Fwqha9xiLRfjUh05ZecT1KGNr/e9GxdJ/GrW5QFDrdVXAgQtrHlB38q1wwsqmG7FqzJdtqWHF7bKpOLNLhzPvGlL56j5G32s9WzXUMdLqCHn/QJD8tOIhKXylN8n52apeb6kilQki78uGn5t+/AKIEUGq6my3Rbhkg4ZYAFaW7LfLtg3ZzmIIXRQz71ffya8Ts5KbItF5QezXw4Jbj36Bd/SQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=11Pkg5JxJD8idhQSvmj9OESex96Ydf4QzISWhXnaSzU=;
 b=K3SnGvhtcf6RObXrGvGruBSUnp+cTm6xBmOLnrLpKeUQliNhKeoJfxP6eN02MpBHqGpR1sZKlP2fcLgAue3B2cwwTZ3zlQ+J+VpnZy1fv3RCqDvsrPXgSpLJy0GZv+gV5TZ97/zPPwjSi/roOPCC2KcylC4MpcVks+NChBOYA2U=
Received: from BN0PR10MB4822.namprd10.prod.outlook.com (2603:10b6:408:124::13)
 by SJ0PR10MB5583.namprd10.prod.outlook.com (2603:10b6:a03:3df::9)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.5813.17; Tue, 15 Nov
 2022 18:01:31 +0000
Received: from BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::57f4:23ef:5614:96a0]) by BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::57f4:23ef:5614:96a0%2]) with mapi id 15.20.5813.018; Tue, 15 Nov 2022
 18:01:31 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 05/13] font: Fix integer overflow in
 ensure_comb_space()
Date: Tue, 15 Nov 2022 19:01:02 +0100
Message-Id: <20221115180110.26303-5-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <Y3PTtCjpSbg2T9LZ@tomti.i.net-space.pl>
References: <Y3PTtCjpSbg2T9LZ@tomti.i.net-space.pl>
Content-Type: text/plain
X-ClientProxiedBy: BE1P281CA0063.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:b10:26::8) To BN0PR10MB4822.namprd10.prod.outlook.com
 (2603:10b6:408:124::13)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN0PR10MB4822:EE_|SJ0PR10MB5583:EE_
X-MS-Office365-Filtering-Correlation-Id: 1d6ca91b-dd69-4d5a-b709-08dac7336cf8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: GxegQ5BWR5k3lvDCGsceGmsmHv6dJHgTsyUrvRgZto+r4ndbhHSLwoupCZNy8St+lHF/Qc0niAr/58c+we2VhCYgTd/2RSCIb5ZmvhjvRoM/I5bnH90Ro8zwUYKvSCPeIgN8IZzr1lgHHDFStG7ecGleg0ASiFNPufD6a+Osp7vkIxkBx7m3LkqUrJ8Wm1siYAtM+hA/Rap4OB9Ei+qifsxWAur6OFLgp8KzL9aL/dIN8fo70UUNS55BneT/vDvjhOYKzC9ao4m93VOkf01Kl0y27rNFlproyXcLSrD7zHc3eQkve+Sj6xgDxiU7hYDbxXYSmW/sZBaz5mGGjAb6QNng1Xm5dOK+A1m7sFCZnFqiS7gdeFOvNg7gxvBI3cYBIaUianRVxnbEBCVvvzxEpNq8fT3Ua/Io3Yl/jKWCtQkYlQLRoIU41h/PBNDNLNP+Wv58dzo8fHc4AaiyxmrgmdnHfkn3coItCeiiKQecZxEB/cw3+tSk/cO+1R4IuJFdSRBTndnJWfONegkYoAfYlyDkt91WMMF8qxI4vG9NkGiOzewYK4QG9xla0Ming8GblW+lvfnwOemhXkn9Jg/z/pdQyVbrHFscftJugHZgZRWvELoHDtzwckGfAA0QjZZCRQWi+Cji+ysGc+GsbkDh+dwVCa+W5y1PoJAvkM5V6Qb7tAjTBi03ojFxJF6GhyoJ7haZEDsp+HPt9YZBZniJOw==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN0PR10MB4822.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230022)(396003)(366004)(346002)(376002)(136003)(39860400002)(451199015)(2906002)(44832011)(66946007)(66476007)(66556008)(5660300002)(8936002)(8676002)(41300700001)(6666004)(6486002)(83380400001)(2616005)(36756003)(6512007)(26005)(316002)(6916009)(1076003)(186003)(478600001)(6506007)(86362001)(38100700002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?ERpWQn6bZKgSfwe4HQJo8/vuW2Ya6x0LdPsQSH6FrAXr8OdN1jzrmnpaLFjE?=
 =?us-ascii?Q?/QWGWYehbj5yfCqRABqztVlSNYfoORQ+QTrEqtWM3zW/pHKTLa0McAsZadvp?=
 =?us-ascii?Q?QEE2MMFKqkQ8xrSAl8NxfZKtX009Vuz2XVjUVX5FxXREiiRmYZ5kQCIIii4S?=
 =?us-ascii?Q?SAsPjxmoOuoZFPKXKZFRRLHnq8Ywio4l3duAz9rrv46BNEmw3dO2UZr0FDKl?=
 =?us-ascii?Q?F19ZrhlUlDq1cEuUq18+QyE4M0T5cWMpbl6RWNvMt0Qiu6xChNuUmCwUHvFk?=
 =?us-ascii?Q?3w76dILJllC1AtYSHcO9/tv/3jbalxDKd6MXNVoXX7FWV0SWrIAPtrW7RDy3?=
 =?us-ascii?Q?EyBI1ObUvbh6wN9cyMmLq3GJKpzONF2lhaKyrZTtJ+5Kp9RbO6Z1sXS+7O5U?=
 =?us-ascii?Q?jagj51pFdfwenRVvuOI7fAQMQTLz6ey1ZzQfXjKBBGPDmIGVWCC5FurAt2sp?=
 =?us-ascii?Q?CN5tcCybLoFeNA2P0PDpe17qnCmn5hbkbuNojrWPHamP5YcQilD9QxZWb4AE?=
 =?us-ascii?Q?YFWhp7xZyKK1dUmLq+/dImO6JKB1CkEKeTToN7TnInsylYt8JUYOjR1Zme2K?=
 =?us-ascii?Q?Ac5T7F5ifI9Jq7kueRJ8jYt4HYc5U48ohrQ8goekEEnTdpqA0JqQo74DtFnZ?=
 =?us-ascii?Q?te+/cFgXy/vQMLp1ftc4Y6EhKXLmhYPTsTu3e6VMKe9kH+F4BoRGkNQoQAgs?=
 =?us-ascii?Q?6HXC2u8O6ylXUXEX2UBg60vPFWC1s8hyBgev5y94YBO2pLGXNSUD+5sVcMmX?=
 =?us-ascii?Q?f8UmWPrrohx+iDzcelVHw1c0C6XLq8wuTQV1HDX7V28R1QAwRFpQ5PIRPLsb?=
 =?us-ascii?Q?aJHtaAJ9Gu3SUGpf9nvC79lKdf/vT3DKklNrWY9Lzf7dkeMtN7aw82fugC6L?=
 =?us-ascii?Q?EK0GRGorh5R+/IfV0hAze//zTKzEIlUXfsw66ZYjXZmRZ4njQtnt+FyYZK0E?=
 =?us-ascii?Q?183i6AQyiobMsO0GU95WAoXA2pt/QtrmefqNMXhTmrs6QDCXhCju7h1cARKJ?=
 =?us-ascii?Q?GW1A9wQXMsoKL4o5Ni/ifPw3O74qiAXoCNu2Mj2z4kossMrPPBvzornv2ocO?=
 =?us-ascii?Q?YIcOjFvuMEH9CaXU14/4n+OGiu97GzpkPISJDLd1MkCjbXVn20cBbkzD8Gjl?=
 =?us-ascii?Q?NtaY38WG25V9mnNUkAOvGnl70IJWcWBTTODOjdo7AbCNMPDrZJXDq/AYZfhH?=
 =?us-ascii?Q?I4heRYhVT6141j/TssHKhwtUyo2omWUTnf3t/zOJvkOHR/cMFRyf3W0Gg9Uv?=
 =?us-ascii?Q?43bAboCxHXwVjSg6Idym14UD5hz7iSHIyWHO4G7ymqwsasY45CfAo8pgRVAL?=
 =?us-ascii?Q?Qh2q9E7pd4WRoJrz6kw0r0DmW4JBBslj0xj4kDBOE72D3C09vRJyu1NmHWso?=
 =?us-ascii?Q?vhLbz9jrrXlP7e5D1QYlf0v5fTOGGdkNcWnG1bah2uGy7qcBQC8metKYyTlY?=
 =?us-ascii?Q?IR5kr4z9pVfudELO4C1VTKt3FSFMXuKT+jG8T+gal0HOgNfwk3DFR7IgMMYY?=
 =?us-ascii?Q?oUD7VDWsvpvSpQFF6/fiIXv0onNblW9DdGRzuOg7RAyI52D2uf9ajKD1f/K0?=
 =?us-ascii?Q?e2K5vaS5KW+S3vVwM+uYRr6O5ESEAXASZxgel5ZT?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: cXvUR/ev04XJ/jxzSXTvavfP9tMcBwkLKmChezZv95IWU6jI6v6QmfvrhFWNQJfeptSiag4FCDA6oQbGlto4n067efvOPgXGdBxQGEvkxyvKBhhCtiHQFtXVheKPWN1a2ZI259FJf4B7/mBAvf2eeB0cakDEL7zCpn+seqO162Hwy1cmHKm17lhAFscJC2aXFrZigmrYxzleUMbZwNDD+sZl/MpawLt7gtaDXa7YWztCK0o0NIJpGUAs7OH4USn5WiHlV2n2gK3l109k05tzJUfG15kRpPdgwgbHl/Em8c02TOyEjdgNHBFVuutfNTIViOAijJQ4mESoSLJZEBdmGM7hFBk3IGrM2KPs3TtKe8B5LyXEYfz/MOUCVar/PXRurfhNRCvDRDoP5/OwZNETv/rsWkcLuHgI/BBmgb96cwUrydcHTeKuvRuK57VhqmMTSg2uA5isAcynJQ7SxDBRcvBFv1tQQX7g5k8PG4gvsEyWVAfYurBlxENiUgXzUDS/Mtj1u66bSk3R7Y0O4ytv2RmAL8DAN72Ffk5wC+SfrzMAbw674NtJOwXDRmwwNAw9FVeDI7NAfbLR0oTumVId667CF6UVaFCOySUKPltL5KzcWRQeV3kV3WGosROypF8g3N3fdJkHKu83CCiMPHzzAz086HRd9Wr5BhRWUGQYaMv8gZnwANE06cTto87TYkaGUCEb+JpYl3I7K/Pz30EowPIG6k9q+Ds/q/K5xJm384bXfvTh2nsFeZ9CDKP28F+U
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1d6ca91b-dd69-4d5a-b709-08dac7336cf8
X-MS-Exchange-CrossTenant-AuthSource: BN0PR10MB4822.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Nov 2022 18:01:31.2625 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: F7JCn+sc7Mi7ZDBmes94Y6TyAX2zJP8UdDmqlaNqfzk61+jZ5aa4SeE9SeLrqprTdTKIewXD5gxxBZDhKDtyKw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR10MB5583
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.219,Aquarius:18.0.895,Hydra:6.0.545,FMLib:17.11.122.1
 definitions=2022-11-15_08,2022-11-15_03,2022-06-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 bulkscore=0
 mlxscore=0 adultscore=0
 phishscore=0 malwarescore=0 suspectscore=0 mlxlogscore=999 spamscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2210170000
 definitions=main-2211150122
X-Proofpoint-ORIG-GUID: BxH9FJRdGXqiLY7274gEKS-B-qwJloUo
X-Proofpoint-GUID: BxH9FJRdGXqiLY7274gEKS-B-qwJloUo
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0a-00069f02.pphosted.com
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
X-List-Received-Date: Tue, 15 Nov 2022 18:01:59 -0000
X-List-Received-Date: Tue, 15 Nov 2022 18:01:59 -0000
X-List-Received-Date: Tue, 15 Nov 2022 18:01:59 -0000

From: Zhang Boyang <zhangboyang.id@gmail.com>

In fact it can't overflow at all because glyph_id->ncomb is only 8-bit
wide. But let's keep safe if somebody changes the width of glyph_id->ncomb
in the future. This patch also fixes the inconsistency between
render_max_comb_glyphs and render_combining_glyphs when grub_malloc()
returns NULL.

Signed-off-by: Zhang Boyang <zhangboyang.id@gmail.com>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/font/font.c | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/grub-core/font/font.c b/grub-core/font/font.c
index a8576ffec..9e3e0a94e 100644
--- a/grub-core/font/font.c
+++ b/grub-core/font/font.c
@@ -1468,14 +1468,18 @@ ensure_comb_space (const struct grub_unicode_glyph *glyph_id)
   if (glyph_id->ncomb <= render_max_comb_glyphs)
     return;
 
-  render_max_comb_glyphs = 2 * glyph_id->ncomb;
-  if (render_max_comb_glyphs < 8)
+  if (grub_mul (glyph_id->ncomb, 2, &render_max_comb_glyphs))
+    render_max_comb_glyphs = 0;
+  if (render_max_comb_glyphs > 0 && render_max_comb_glyphs < 8)
     render_max_comb_glyphs = 8;
   grub_free (render_combining_glyphs);
-  render_combining_glyphs = grub_malloc (render_max_comb_glyphs
-					 * sizeof (render_combining_glyphs[0]));
+  render_combining_glyphs = (render_max_comb_glyphs > 0) ?
+    grub_calloc (render_max_comb_glyphs, sizeof (render_combining_glyphs[0])) : NULL;
   if (!render_combining_glyphs)
-    grub_errno = 0;
+    {
+      render_max_comb_glyphs = 0;
+      grub_errno = GRUB_ERR_NONE;
+    }
 }
 
 int
-- 
2.11.0


