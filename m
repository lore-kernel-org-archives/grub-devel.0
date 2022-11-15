Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1ov0FX-0000zC-Tn
	for mharc-grub-devel@gnu.org; Tue, 15 Nov 2022 13:01:31 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1ov0FV-0000vC-EZ
 for grub-devel@gnu.org; Tue, 15 Nov 2022 13:01:29 -0500
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1ov0FT-0007K4-5V
 for grub-devel@gnu.org; Tue, 15 Nov 2022 13:01:28 -0500
Received: from pps.filterd (m0246632.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 2AFHJP2l005429
 for <grub-devel@gnu.org>; Tue, 15 Nov 2022 18:01:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2022-7-12;
 bh=LYFGQ6TJrrDgHGxk9SbN/Joh//fPKqqSfAWakgE+VMQ=;
 b=PASd6H/goyaUwtsMkaDoUSx/ucE3l+JxjijXAZNCBv0fa5+ytYFzk20g7+sp42sKn8dv
 Xy3RHhDjHgjFSV+e2yFw0oa0KPZabYMV6kJzn6vL9PsWG3pdiNwxKb21c4A5XJVABZlX
 gE0pxJOS59IKVUVtyna3bJdEzW+USY/qDxBYC7du0Fe+WelORhHr119PEaBYRVgKyjfJ
 F1L/pW8Irfy3p5Lq8/Z0TgBRTscbeKZZMgprp8/B7VkLD6U+L6LRYFqascqWAUYbmd29
 rw+GGNiguEvWAy4kG2BiGKEYe84yekxi5cUTIELioShlP1cybZrzSIFffN6VaTJDYIiF zA== 
Received: from iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta01.appoci.oracle.com [130.35.100.223])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3kv3httc4a-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 15 Nov 2022 18:01:22 +0000
Received: from pps.filterd
 (iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (8.17.1.5/8.17.1.5)
 with ESMTP id 2AFHC6aw031734
 for <grub-devel@gnu.org>; Tue, 15 Nov 2022 18:01:22 GMT
Received: from nam12-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam12lp2176.outbound.protection.outlook.com [104.47.59.176])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 3kt1xc6gmc-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 15 Nov 2022 18:01:22 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=GJuGfvZDD+w39GxPm+cXsfmJMtUyxxcMRP0+Q8juA3/pjZNrOLFuNbQ/6qZha2vvzR5iWt3GNtj0qce5T2n4JzOYuYk1+NZKzzRYuQj/CmeENv/+/JLGaxQgDcuVKCmTtU4amEeZYRHb/fKnteiXrzq445tiss9jNH5W802uYRQdYTcrU1dQ/BK5qV0U0HAMTcj19QpwRN88aVK3aklemeaG0VStF7QtEVK0McZHucXS8Is9aIh2tkBKMCD2nsWl4qsz30KGEniNf1wj4+RcRlYcNldCTl97PL0Za9HJzwES47Tm7Q22z4V8HjTvh/LVEzfoWsf5qA10n+Q+RdpMzw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LYFGQ6TJrrDgHGxk9SbN/Joh//fPKqqSfAWakgE+VMQ=;
 b=K+3gJugeDxR6l0eLCVVjhFp7Xc7/aMh1pjcLNOFrsRt/BAvYivZH+urBs+gF6eujpFtc72S3ffQCW6C7Fk+Iia6ESXx0Lk8N+4UPdJepX2m9PUzXtzW0C/QLnlBqLNw6JruBwC28RNZyEJZ+rRIm/2DhFZ0HncwCt+/CmULT6gfQgjh5ZXF/RRavS8itXlkmNdCFGGzvpKhzyVpdVkyMDp+cImoB2iwlH7AUKjNRrFTeCV7NCx3VungyAu0a59d23z+5K3o13lIZTTTNnkVhewsRcwNeuBG2vwrjVHtslZ/9tw9A4mcGstbuV+lelmcCTdMDtYY6xrsBXu+9MCIVLQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=LYFGQ6TJrrDgHGxk9SbN/Joh//fPKqqSfAWakgE+VMQ=;
 b=axsS0IfloSPUo+Ccmt1J4VexObcRKUvifU3IkTSuqq46ik59DmUV+83K4uhtc1kTNrzua4jYQ5ImIviYnwROwU9v133/9jHXocqW0B4teUCSTWg0Tt8gviwIr8/IRyw9Sw9KF25FXq+P0uKHnd25BZv6uQbJmpIUoJ9syvdR6bc=
Received: from BN0PR10MB4822.namprd10.prod.outlook.com (2603:10b6:408:124::13)
 by SJ0PR10MB5583.namprd10.prod.outlook.com (2603:10b6:a03:3df::9)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.5813.17; Tue, 15 Nov
 2022 18:01:19 +0000
Received: from BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::57f4:23ef:5614:96a0]) by BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::57f4:23ef:5614:96a0%2]) with mapi id 15.20.5813.018; Tue, 15 Nov 2022
 18:01:19 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 02/13] font: Fix size overflow in
 grub_font_get_glyph_internal()
Date: Tue, 15 Nov 2022 19:00:59 +0100
Message-Id: <20221115180110.26303-2-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <Y3PTtCjpSbg2T9LZ@tomti.i.net-space.pl>
References: <Y3PTtCjpSbg2T9LZ@tomti.i.net-space.pl>
Content-Type: text/plain
X-ClientProxiedBy: BE0P281CA0029.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:b10:14::16) To BN0PR10MB4822.namprd10.prod.outlook.com
 (2603:10b6:408:124::13)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN0PR10MB4822:EE_|SJ0PR10MB5583:EE_
X-MS-Office365-Filtering-Correlation-Id: 3cfa9522-9a00-47e3-df74-08dac7336599
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: kuNUvCQF8M/3wVavuNtiax5i0JpDvOsyvKVr9BN+bSP7YwfSksR2/z3yiKdZIhZFZsHqYFmeRyod0/yV4K7t/R8pfN7MfBpZLEgwSuuNoux6UfnvekgnT40n94ePnTs+LTcIqeni5m4X+L5VH11AwzPxxGORT7QsvgN5x5KEvrO6t+4eUv47p+thKviATdcS1FvAG2wjfEsXw4AQcq2FrGEC4Bepl75A1H8FAz+io6jUNu3CoIy+rRsaEKM1+nzsb1m5J4tzD2QjvxhQfG4C4LAZGWC9N0eImLDJUHAlNu1jO+i1C47e5k5crpoqv2oZMV+yNB/Cq3hEg2hJl/u4F/dYNdFx9ZJrBLO08EQVR+cSH3JlsgC0XsxOpfXOEG+A2eyLxyNBuE3jIu586lFD6/S5HCW0P42TYV10BWWCSrwpVqTkU74VOKjf77g3cjUhb8zYgIWumjXikrOkVsziuFQci1aR78VYeifKEQUUg43O0UGPebJLy2NoJc6qbwmhdqRuN8MdZejzyEEQEKCOPXITik4WMr2J4TV/exIoVZZnG+tUyaWVXWewpUgf/Pp4raicNoVdb52jUw+slIQ+7c1onXLNACDslWFQOOxJUWXlXAoOZSmiHvoBx5j8zQmAgyJXxzc0e2exDL0pgrvknu2Z13/V6OylvK4joyGvz+FCPnJOQwReV6PS/lRb6QeUjJ/r97u5B/gZLsvqpye/HiNnVV8fNGzK/85qfQATfBqOcLlFekS6ZGkcX/sbzQlg
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN0PR10MB4822.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230022)(396003)(366004)(346002)(376002)(136003)(39860400002)(451199015)(2906002)(44832011)(66946007)(66476007)(66556008)(5660300002)(8936002)(8676002)(41300700001)(6666004)(6486002)(83380400001)(2616005)(36756003)(6512007)(26005)(316002)(6916009)(1076003)(186003)(478600001)(6506007)(86362001)(38100700002)(21314003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?Z2OH5GMrtmHZuUHBU5xVHOiRQfx6Ql5xbZ6tjGQloUcs4ts6MGMncdADMkzd?=
 =?us-ascii?Q?VW1A0ACJEmqwfNrGcUhIqvrDQoocpqylU+DJsGM10Eb0AwVSAa17cgNtd0VE?=
 =?us-ascii?Q?2WyzO79qxn2ipOvuwnn0adq1eW/+iUQ7fm9kDK14s08NbEgaWOaLsA7SS6qu?=
 =?us-ascii?Q?+3/+WxGO5fGz5BwYNMjBptot/SaBgBybma0jS2mZ6q+NlhPuJVOWe+ORHXPA?=
 =?us-ascii?Q?bsgUsvaVSQ3XGQ6nzf1aSORsJua9eYLCYIC+KV36evyFXKI/g5KuKYtWa7An?=
 =?us-ascii?Q?sSEezyEpHY7kg6uCDHatuOLsuN6Vom416DFNZ/4Bx6Jv/IgBn8RlkHWH9Dbi?=
 =?us-ascii?Q?KblAfwill4UCDu2RfuWUzx3ZeWkWtzJelBjzjo/x2ffYiRlUhFeSJgJL0PaO?=
 =?us-ascii?Q?bqgZxIZrToHB9GZWjR22wj+gXuaRYL37TTVBDWjdm7POrAKf8ryMWoeIWbV9?=
 =?us-ascii?Q?UkxY7cOOeg+QaIboKPXsXz1gRB40cGYzgWtfjiNuPIp2C+wDCNsNYyQh9rj0?=
 =?us-ascii?Q?kcE5YSKMANLN1LBY1RH41op6JS/1Y2E3ms55/X3PaSvohBSCByxT1QR+Lf0x?=
 =?us-ascii?Q?AFYjqLgVuUYHsG9BQoIYjVzKCoAIRaBJ42/BgSwJWgDyk8IkrGIMOz/tf+C9?=
 =?us-ascii?Q?feVWebIJH/813hWLxNlT2/zxnbkra6ibXSkfeT3AbXUTX5JcoEfURB2hlojH?=
 =?us-ascii?Q?i4Ra6fIs50UnrQhUE51Ht86K6lUQSTVA1BzoHXBLp97jHojW9cj3/gp8nKl0?=
 =?us-ascii?Q?FBRNtNzRKgMdfuEgDnqcPR8eZNI+QxFIyv22h8pApyTZscQBF+pXbYd9WRVv?=
 =?us-ascii?Q?BWxMONtwj2hIM4fRXxb+EtCFyllUvBYeRU9+v5dKp45Zyzb47N0jvpYHHo4B?=
 =?us-ascii?Q?NZIJCRey6p79UrdWYpZNhz8KuUsglD1sFjbL0+jZVHUIsyAD6GloNxeZrkeY?=
 =?us-ascii?Q?a+Np9Rqy6I1bZZD22STWIQsQzVWQ2unv58x92O+5cA4tXY5UkWnIHc3CL+ia?=
 =?us-ascii?Q?5dTd65EZoM4NdFUFctbedrwdETX0upXVrReYsu4Khw1ff7zyhd+DHRnycQC4?=
 =?us-ascii?Q?P652JlROk3pmfJw3DXbdH6j6l76NP+D+cJjjLZ396d17jZWL2mP9i1kJdU53?=
 =?us-ascii?Q?k+KSXGpYggrZNbSmGumhn6AD9nQ29o/EbOIbruBPE/8tCd+14WyFxE+V3I0x?=
 =?us-ascii?Q?8EoQJByevfGBhSwDR3nOyeCEGh8B7x/zFu9JjiyNj2XRgf40pSGYFpQzIJME?=
 =?us-ascii?Q?pEVW6od1Mhh5h8E72c5hKQZ3rSdN3J+j97Ncz5d9eZc1zTlpcnBx/HkU6uh1?=
 =?us-ascii?Q?79J18nxH/QkE7CCyZr6/EBsOwPg92iA3XwxDQ8pPf4Z3PvTLTj+5rAAIBvqx?=
 =?us-ascii?Q?l1zXKbdpOwKyPeEN1ulFTSs6z2dhQooz5QSN1hBXRH/53Ex4F4gRi+myNDdp?=
 =?us-ascii?Q?IQBs0IIMd3vYo071fBS014zXIhLI6VMI9iBJp0e+Kov+yboGwpp8Dqho1j/C?=
 =?us-ascii?Q?f1ImMXvMItAibyJaZGBD6WpmZfeP0VeQSwr6Z4fGltrvGIn+Y8bFbMszgxxK?=
 =?us-ascii?Q?Ms5Oe1eWQrUjA6v0btxT1xQXWKTFJ2+15dq/coPE?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: AfpyakOthS8dQYW/o1LfXV+phwX7Dh0a8WWyLPd7HPHFGhlizXVWpP++YbevzYnpnbgnzERWcr7plxb5brMWKXapxPeDYH+o218L/DPUX5DK8XlTA7LA7z3YLYtxxRnmncwDEegZj1YJd/vr6zu1BV+kbn1nMyE+JQxY7pRoOX+U6ZZXXLOCkuo0SRn6U+6mZv1qUduQ18M9JbcbhvXMCOSkLg/7XU8NJzsuHzugGjxulDL18K70VHRVwklgY1JGe2tpieGcz6pl9lvfBXkqM7qrFX+qzyepiy5khlwVqFTCzePscqcUnc45UzRxI3yr9deZjHqaMiuWBJYg70g63Kd0nOCgI7xUoEPX0oCihSumAmx48uDrfOEOdNOTk0N2nMtSk2X0H+Ft0WUUGTDRe9muCF6O47aQ4YDskrSD4xcL9Z12SuCyqf5R7lNoqCSnojSWFLuIaxSjeEldYLBHOE8Pe5Kov1ndVQ09MsHGbKVVOZAehwKBoPQWdfYtzC4lXY3xNJH72l30fup0XSkftfA35v+0aHGEEGkJreULbgTaoefuME3ez9ylD+w7Oc4F7D3zoyQhBooSAsarvXKQjLec0A8HadTLAoi2rlYEGToHe1dQQEEJhBE1qlhFz/KfQLjErV87U+KGg5DYuWcomgNGmFRiwDGD/ir53e9r2EJOxD39iwYAgat20sqVyOjRULV/1AMoEgbNzkWYJABN2j9620rUfSnfqVOZ4YZkOk7+MN60iLdfOI+SXXa59a5J
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3cfa9522-9a00-47e3-df74-08dac7336599
X-MS-Exchange-CrossTenant-AuthSource: BN0PR10MB4822.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Nov 2022 18:01:18.9126 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: rVyBmG/IhUOkDNh2Z5tTqKvc5yn8qWzZ7pEN9naEuy2HV/ubMgp/ewOwEBcTrH82Nl6I0vukAyUN8/OUvi/SBA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR10MB5583
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.219,Aquarius:18.0.895,Hydra:6.0.545,FMLib:17.11.122.1
 definitions=2022-11-15_08,2022-11-15_03,2022-06-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxlogscore=999
 phishscore=0
 suspectscore=0 malwarescore=0 mlxscore=0 adultscore=0 bulkscore=0
 spamscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2210170000 definitions=main-2211150122
X-Proofpoint-GUID: VwcD6MUhAl7WjFnrha7nTFjWpX0KErlM
X-Proofpoint-ORIG-GUID: VwcD6MUhAl7WjFnrha7nTFjWpX0KErlM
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
X-List-Received-Date: Tue, 15 Nov 2022 18:01:29 -0000

From: Zhang Boyang <zhangboyang.id@gmail.com>

The length of memory allocation and file read may overflow. This patch
fixes the problem by using safemath macros.

There is a lot of code repetition like "(x * y + 7) / 8". It is unsafe
if overflow happens. This patch introduces grub_video_bitmap_calc_1bpp_bufsz().
It is safe replacement for such code. It has safemath-like prototype.

This patch also introduces grub_cast(value, pointer), it casts value to
typeof(*pointer) then store the value to *pointer. It returns true when
overflow occurs or false if there is no overflow. The semantics of arguments
and return value are designed to be consistent with other safemath macros.

Signed-off-by: Zhang Boyang <zhangboyang.id@gmail.com>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/font/font.c   | 17 +++++++++++++----
 include/grub/bitmap.h   | 18 ++++++++++++++++++
 include/grub/safemath.h |  2 ++
 3 files changed, 33 insertions(+), 4 deletions(-)

diff --git a/grub-core/font/font.c b/grub-core/font/font.c
index 756ca0abf..e781521a7 100644
--- a/grub-core/font/font.c
+++ b/grub-core/font/font.c
@@ -739,7 +739,8 @@ grub_font_get_glyph_internal (grub_font_t font, grub_uint32_t code)
       grub_int16_t xoff;
       grub_int16_t yoff;
       grub_int16_t dwidth;
-      int len;
+      grub_ssize_t len;
+      grub_size_t sz;
 
       if (index_entry->glyph)
 	/* Return cached glyph.  */
@@ -768,9 +769,17 @@ grub_font_get_glyph_internal (grub_font_t font, grub_uint32_t code)
 	  return 0;
 	}
 
-      len = (width * height + 7) / 8;
-      glyph = grub_malloc (sizeof (struct grub_font_glyph) + len);
-      if (!glyph)
+      /* Calculate real struct size of current glyph. */
+      if (grub_video_bitmap_calc_1bpp_bufsz (width, height, &len) ||
+	  grub_add (sizeof (struct grub_font_glyph), len, &sz))
+	{
+	  remove_font (font);
+	  return 0;
+	}
+
+      /* Allocate and initialize the glyph struct. */
+      glyph = grub_malloc (sz);
+      if (glyph == NULL)
 	{
 	  remove_font (font);
 	  return 0;
diff --git a/include/grub/bitmap.h b/include/grub/bitmap.h
index 149d37bfe..431048936 100644
--- a/include/grub/bitmap.h
+++ b/include/grub/bitmap.h
@@ -23,6 +23,7 @@
 #include <grub/symbol.h>
 #include <grub/types.h>
 #include <grub/video.h>
+#include <grub/safemath.h>
 
 #define IMAGE_HW_MAX_PX		16384
 
@@ -81,6 +82,23 @@ grub_video_bitmap_get_height (struct grub_video_bitmap *bitmap)
   return bitmap->mode_info.height;
 }
 
+/*
+ * Calculate and store the size of data buffer of 1bit bitmap in result.
+ * Equivalent to "*result = (width * height + 7) / 8" if no overflow occurs.
+ * Return true when overflow occurs or false if there is no overflow.
+ * This function is intentionally implemented as a macro instead of
+ * an inline function. Although a bit awkward, it preserves data types for
+ * safemath macros and reduces macro side effects as much as possible.
+ *
+ * XXX: Will report false overflow if width * height > UINT64_MAX.
+ */
+#define grub_video_bitmap_calc_1bpp_bufsz(width, height, result) \
+({ \
+  grub_uint64_t _bitmap_pixels; \
+  grub_mul ((width), (height), &_bitmap_pixels) ? 1 : \
+    grub_cast (_bitmap_pixels / GRUB_CHAR_BIT + !!(_bitmap_pixels % GRUB_CHAR_BIT), (result)); \
+})
+
 void EXPORT_FUNC (grub_video_bitmap_get_mode_info) (struct grub_video_bitmap *bitmap,
 						    struct grub_video_mode_info *mode_info);
 
diff --git a/include/grub/safemath.h b/include/grub/safemath.h
index 51290d355..fbd9b5925 100644
--- a/include/grub/safemath.h
+++ b/include/grub/safemath.h
@@ -30,6 +30,8 @@
 #define grub_sub(a, b, res)	__builtin_sub_overflow(a, b, res)
 #define grub_mul(a, b, res)	__builtin_mul_overflow(a, b, res)
 
+#define grub_cast(a, res)	grub_add ((a), 0, (res))
+
 #else
 #error gcc 5.1 or newer or clang 8.0 or newer is required
 #endif
-- 
2.11.0


