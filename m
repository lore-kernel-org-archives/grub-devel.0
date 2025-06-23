Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 05BE4C7115B
	for <grub-devel@archiver.kernel.org>; Mon, 23 Jun 2025 17:28:34 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uTkxn-0007Z2-4B; Mon, 23 Jun 2025 13:28:11 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1uTkxk-0007YV-Hc
 for grub-devel@gnu.org; Mon, 23 Jun 2025 13:28:08 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1uTkxi-0007AL-Ri
 for grub-devel@gnu.org; Mon, 23 Jun 2025 13:28:08 -0400
Received: from pps.filterd (m0246627.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 55NGXm0J001456
 for <grub-devel@gnu.org>; Mon, 23 Jun 2025 17:28:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2025-04-25; bh=dkdH1ThIMpjeQyveH2
 Nb5RPHm3re9FYBE0j62iFhxKs=; b=R3hkC4aoWIVFuyRzIl5Zucl2vbAk+R8CWe
 PAvZvPGsCYCZaq5FhzRRk9xFt7+FRhl5wdOY6itMnfKt3RnXBLIQX4zbABYXnBiZ
 ZZvuHtqh8n5hPEilcJX8ePYL8L7qfvq7BFe5okv5oaslAfZJTpMQYP7qR9RYZSqx
 JJ6qTYXHWBmsH2grTZUZ3Cn9FCuvPYzU05RcVHrxfn98oRpD3u4CavrVrS2PxBN7
 EwnTKWAeOUiFEiRPWm0mJHpxuitddN5wZJWdSeITsXBqeijp/yhWp8HtFM+n7Gdp
 Z4fbq5q1Z+RsloGwdkuoOXvKvdCdM7chjiqmJRFCGh95C0r44cAg==
Received: from phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta01.appoci.oracle.com [138.1.114.2])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 47ds7uu8re-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Mon, 23 Jun 2025 17:28:03 +0000 (GMT)
Received: from pps.filterd
 (phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 55NH5M48028823
 for <grub-devel@gnu.org>; Mon, 23 Jun 2025 17:28:02 GMT
Received: from sj2pr03cu001.outbound.protection.outlook.com
 (mail-westusazon11012050.outbound.protection.outlook.com [52.101.43.50])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 47ehpp4hmf-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Mon, 23 Jun 2025 17:28:02 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DUPR1vzYvl9UU23qOLNQ1gMHgtTukzIDmSXrplK3V7x59xGRQbhBvwCN6UOGbSDwIhSZi6LSAWWOQho/5HkihP1i3NrCgz3Z4nSksFbYxwnkh6F5pXh/5IdEDQntEvOl/eznfE2mtgT7U8JFn5DC4vzxTWt47aDqtxpRel71rzyIUhdTlsqTfJWzY61TfJGEb7pdWFtknb+OoOYR6TzVOus/F9e1M4ng8KuHnkFz8wL+t9LMeaupkEmIbRO+PCDUUsBFuRyvoxdAoFWyxs75V++ML9ZbMXBpjd1tppJo/L4AMw6bRkl9qwbG6veio+XumFW0n1BJ3pwxvYbFeKwARA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dkdH1ThIMpjeQyveH2Nb5RPHm3re9FYBE0j62iFhxKs=;
 b=QvXwRvSUApn9zyU5yQVHMRCa/1mzgOyl2TXntkOr4uYw0IFk3QHmuHfSDbFIVggolu9b93XgFjDNljutEf8/u13JIREwjFiW9/CXwvqAhMRf+hTZmGN7ZLvjwTfnOYewJYle9H9b7ZNBxF455tYkzfTGBueOcdYISua4AtJcnCpasr1FppyAz86/ry4gegpTbAXdpQE+ayrXsQQA+aOz3goZZzuN5uKn0RmXL+ZAxplBgK+yQ51syP0T0TqiYpqbm04tsiF+8955AHWgRaNwUXCOjkVnjhXLH+ivQHYpb9tP1aBUIQFai1yNmJCocoCzdDpZMYDaRQohBX0FoAJouA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=dkdH1ThIMpjeQyveH2Nb5RPHm3re9FYBE0j62iFhxKs=;
 b=MSgP8jZSThiIs6wFhMhouqh43kq1JyxpSfIQn2g6dGx6tHXM5u0k6jpxroqA53d+fbAikFI44ML837XXiER1+MjuAmvT4mq7/t6ctMY6HJKmfZNC1AAp753LEXERo4Y+8x2s43dWV2xIf4fui5G4lm1g3BGdHlmQYijhcGRiAkA=
Received: from DM6PR10MB4124.namprd10.prod.outlook.com (2603:10b6:5:218::18)
 by CO1PR10MB4721.namprd10.prod.outlook.com (2603:10b6:303:9b::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8857.21; Mon, 23 Jun
 2025 17:28:00 +0000
Received: from DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b]) by DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b%5]) with mapi id 15.20.8857.026; Mon, 23 Jun 2025
 17:28:00 +0000
Date: Mon, 23 Jun 2025 19:27:54 +0200
To: Lidong Chen <lidong.chen@oracle.com>
Subject: Re: [PATCH] normal/charset: Fix underflow and overflow in loop init
Message-ID: <aFmOmmtfGG27h+nk@tomti.i.net-space.pl>
References: <20250618192423.735494-1-lidong.chen@oracle.com>
Content-Disposition: inline
In-Reply-To: <20250618192423.735494-1-lidong.chen@oracle.com>
X-ClientProxiedBy: WA2P291CA0023.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1e::19) To DM6PR10MB4124.namprd10.prod.outlook.com
 (2603:10b6:5:218::18)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM6PR10MB4124:EE_|CO1PR10MB4721:EE_
X-MS-Office365-Filtering-Correlation-Id: fc2a5476-7c3b-48bf-be3c-08ddb27b4d03
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|366016|1800799024;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?9iDANqC+BpVxe44QXn1hcjh7Y+EjHu3UdIcJzqvTqK++8Z3HqYCD/O+n4KCN?=
 =?us-ascii?Q?pnbfHUDa8MOyHxZ+jdWlKdrxFtkJNt/HKmg9hc3uyIrH787piGmJwux2GBiC?=
 =?us-ascii?Q?9xWMTgKLhXjU8T6N8DmHrexhKDuJcsU8V4KnWg1KI8OsnXa5AsNgg2iuZ2yT?=
 =?us-ascii?Q?3/KgFC3aBiiAxr/mtOuWsXWmcxZf6xzp87LC9G8LyPFVx7Fy9jo6KaEqgzgR?=
 =?us-ascii?Q?O2N5kkfF6DCqfwSjOUzz1UgjEL747oEXu5wpaBunkh1gkf3KTeAvJWNoPq1v?=
 =?us-ascii?Q?LfyxiWuJpB4IfU+B8Gq9PCfGskK4ExanMwvH2HArtzGZrBld/NGSJkRCPSrq?=
 =?us-ascii?Q?mBhI4NTPTqXMKs48jva0Hg2ut8ousPQSPHq+dDGiz3nYo1GEgz57FWPTwij6?=
 =?us-ascii?Q?wsjhCs1KRxgTRVCwPkPvgUo01CXpvtITNRGX9DS0hKBZ3lqYqEJulBeloca6?=
 =?us-ascii?Q?VGDTt68n/vgcdDU+SrLseE2VAVxJHinDj4XHpZc/AA5sfGcV42roTtXohshu?=
 =?us-ascii?Q?FCXQIL058pGuVIf/TRIR9ez7pKrYJxWHVmgQSG+KV8eBmotagTW6L/VL96aL?=
 =?us-ascii?Q?Qvd5u3bsbqOiAWfU6V5iXp6SnBaCp8XWPOOdjoveDNONrM3yW9MOSAXvOwQ9?=
 =?us-ascii?Q?eTTwFhXoKiDn2lvF/yDRsZrdZRNbFKMPjcnxCxOYNZYrDhjlrIJDQJ65zdQk?=
 =?us-ascii?Q?2jn9uTUUc4lrNaKrt6y43wTZI4wDL0L8FoQ9ddP7uG+8+UBvov5Emm0nEuo2?=
 =?us-ascii?Q?te79OoS0/w6QIkfyH3ZvQ7MO1CsGE0d/imL+29CQRJZdiH3VuexDFJ0lKQGE?=
 =?us-ascii?Q?DGyzmlyimuYNGhfFoj4yaJGKq3aRxdL8zCiNRtvwtNI4b9GMa2ocMT2ImmfP?=
 =?us-ascii?Q?hhT9M4YCvZOS9TMSnfLS1k8aZMg3CemmkI9qGgVnca+hF9j66K+KhoibEfI1?=
 =?us-ascii?Q?SanoQ0gyQO3NNcd4y6b5YdoKIAwO7u6MPMkT4jkxA6I+ZZMFYi6AGxoSon6X?=
 =?us-ascii?Q?pTpD8BOsvkgSnSnrcpJNUul1oSCe9cnzfPIJqBS5CLk3Ci7bfXG/xZAwWlJ7?=
 =?us-ascii?Q?wubvJ0uBj7zR9i5lnBKxlXi9X1F8u4VM5mPvSP/LrfYeQuHdtaNPHsY6kxS6?=
 =?us-ascii?Q?JzUG39vL8S7ONmPaR/W2CKhU+hhFnr57npM8bTUsc5mPM9/uL/wMtJwRPkO3?=
 =?us-ascii?Q?8Irv/mP5kzfqFTRHurf9onqwGtNpDXEiqIXiwdEuAfFcbXy4uFiGWPyvbKod?=
 =?us-ascii?Q?soWakEjB65UlWq81iuFnH8AhUvTH4S8KWnh9RjOhVrV4HwR8d7vIO99H4aHa?=
 =?us-ascii?Q?iLh15d0D9Oz/5dESa1sHyqxAr18MQl4qvvsqsxqcdsiKnyMNPFs6hgWmWCIy?=
 =?us-ascii?Q?QoNO2pnCXy6mdtX6gTIFkrtKbhS9LS4DQEYaak/gWS+mbpHoyfIBsDKyhe7J?=
 =?us-ascii?Q?dlJ31diQKVU=3D?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM6PR10MB4124.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(1800799024); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?c0S2GAFfkDy2es9nHRxNkit6NQdqO8AAA24qWWvtsbQAQNvsDdxnwE+OjyPQ?=
 =?us-ascii?Q?1NlrlGLVgBQ18qzUA2BtoXPdReOnjCNQqlBa2Rz+oWmmlYpPBEDRhLOvV0mp?=
 =?us-ascii?Q?KhRk4xDm/8GjDKn9ZlQKYDouiu1JhsU7BM5isnp8/+s39ZP0D5QLHAxLScI9?=
 =?us-ascii?Q?1HxLj99gGU9pGdIosFkN8L/6siseNrPt1TO07EPRnlsx2YiQMJCZf4Vs3PMZ?=
 =?us-ascii?Q?7bfi+10KoYCM1nKfH8PUeHLw7KzB1vJ/VX1xlqm5R+M+iwZZgG2rVBAYnVe9?=
 =?us-ascii?Q?HcU4YocozAaM6bq8ah/fI3IHKSt+XOlJofqppxUs3uF5dxn7Xf4zz1oaw58v?=
 =?us-ascii?Q?PpTCX18/SG72+jm3BtGTtta6Hl408OivU1gWya3WX4ZPIyre0Ew8ps4nzW4h?=
 =?us-ascii?Q?nIM1pkn/ItOeceY35JvJoSAsSOfdz1IUK/b0z3X8O4u0QjcUtfsW0tAHPDVL?=
 =?us-ascii?Q?u0j83xtJK7Qr7C6E8w6Dk+XGT2pxQwNb6p+0o86u4uKFpKhLQ3zZ4c9KboRL?=
 =?us-ascii?Q?6+82aCyWQYastfbk9iOcuOCoK71LFSOzlTscpbTHbMBkYNn/4YbkvqQgTFAE?=
 =?us-ascii?Q?rJgP/LtxxLc7vSz8+U/tm+GMjImlwMRJNZ8hOkrNclksKckknVuOBv7ZbvDB?=
 =?us-ascii?Q?rlrccKvHeueNOOlioYzVFsok5ykuFgDkDHbEK/LbyOHD8C5wBL+LSe0RE/X7?=
 =?us-ascii?Q?can5VQQojLNuG0uWuZ9xwR0iEI9rcXMPkw/Iww6Oy3mlUFKm2HzREY1kNETC?=
 =?us-ascii?Q?+supIwk/A9WRoOkEJTjvg5jVNdDyv/cPnRuu6g8B7/OacAq4A7MG0r4q+H+8?=
 =?us-ascii?Q?7uiNBOguMrNjdmv4W76Y9e74idk22VKn1grO0IWldBUSaS6HGapUxYdNG531?=
 =?us-ascii?Q?8aOpCFkIDtO/w0RlRLYv9wLhNoc3FY9BP1CFzr4otMgKMukVhwYISYq5ep8r?=
 =?us-ascii?Q?ulFXb1WSkdiFUf+PJcN73WrNoFsOB5w9ffYrI3BL6yjY6coNL1MZ2RAklBt1?=
 =?us-ascii?Q?4Vp2IzEgtUmi7QDcDKiHdqtU209/E3Mg6mTHFOdVxV8QYH6hfdh7nV9HOTaE?=
 =?us-ascii?Q?UU//EYXOJVGkv3uptJ5z3I3YF78bTY6cbEpMFp21xS3P9/YXPh0CwdE71J4Z?=
 =?us-ascii?Q?+tMVDNHFExhM9PGXghr0zO1BE/sNnFFSMY+SNUROnmHHKzVpJ3JIEoXF6Qe/?=
 =?us-ascii?Q?jAZ02keY6E/o1HWC0dfoet+wfrBvHdbeqzVBlkfVgYCqtkhZ1RYC73S4oUMp?=
 =?us-ascii?Q?DZ/4SsRVCKqBWsajk/tfik37IxEf6XGIyNBDpHBbh+Ny/zHwJkviD4kXYvGa?=
 =?us-ascii?Q?xo4lEWm05E981iYAedcjmCEchYpHaYic9maHR0Tg8n3DpcdEgF+coGs183kU?=
 =?us-ascii?Q?M0+JpmobGBgZ4VyeRfViX/oucR2Z2At7PImYbLitHpdz+xOhW5Mesbbp4lYh?=
 =?us-ascii?Q?JkQeZVaLirptzeFLKhIeUS0Pq3NvnVzeBIDDZUyBPk019SepPPSushgusg6e?=
 =?us-ascii?Q?f1zn4CX3bA0LkvruSpncJY1H4d1FmzCoDw/lwGlHKOoENZxYUExuOcuiW5eH?=
 =?us-ascii?Q?QqqJTkCtHalVzvwLJHWiYKlOrOQIu+WheYR8ob5V?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: pPPbEO0VL+nMcts4xYtrATkZE+tMGt9xeoY2c0sJwt/klgj/HhPxoQc4XBJONEPgt11j58cfbldL6gQKbbuW+y5s9IrP1SFsLD4a0IqEBo+ofAibrJ5i7v1CQAWDuexJpI98XFf150qDyhqgETrcMsq8TciVZD6aRk8vsVrwS7fyGDKSm3AIp1X2A5PHiTBRzFKOMh8KA4LFFkRoLLCJyAVbewjMHFybwGjDtvMSDN+dKtNftTK7GcNYzdzSnar8QU3tdL37JRHhDmN075dsym1K8i0FRoh5lhSEgQ2uATafrrMhTdkjWH7ZY5ylLT4UoeZXOujK+T4VwOv9kLAP7ltRd1n/VytoK+rps8UWNqz+ZjXlba2EyED21bH8mRcKuznqpDZNwSScbhFr5kJqS3ggAPyvst4kR1smystco0JIjvLU5xaSsVdJw3659dUIdPEVQQ7US0grfaLaVT7G3sGei24TqyszcnxUJHJ6dc4oJibqe9yEvL0JeLKS3tREphQe9B7oUDd+O9jJSLX+J/lEG7tmxr+8BaRsZX4FRBEGfwijUQiRgVFwwV1CPCd9wu4PcTFVDqAKSrfOnVonN7tUEG1fnVCdyNRdWqZ4PTc=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fc2a5476-7c3b-48bf-be3c-08ddb27b4d03
X-MS-Exchange-CrossTenant-AuthSource: DM6PR10MB4124.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Jun 2025 17:28:00.0184 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: RX3+7JBz7RxS7xTgDnnZrVuqL4ByLVqUN8oWodecDcHMMUIHvn+1y2DZmg522qrbJpDS3BQRlZBpC5Q0o7A+XA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CO1PR10MB4721
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.1.7,FMLib:17.12.80.40
 definitions=2025-06-23_05,2025-06-23_07,2025-03-28_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxscore=0
 spamscore=0 bulkscore=0
 malwarescore=0 phishscore=0 suspectscore=0 adultscore=0 mlxlogscore=999
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2505160000
 definitions=main-2506230107
X-Proofpoint-GUID: NNJd3zRqtM98RjvUYYSRWZZcWwl-aQTb
X-Authority-Analysis: v=2.4 cv=CeII5Krl c=1 sm=1 tr=0 ts=68598ea3 cx=c_pps
 a=XiAAW1AwiKB2Y8Wsi+sD2Q==:117 a=XiAAW1AwiKB2Y8Wsi+sD2Q==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=wKuvFiaSGQ0qltdbU6+NXLB8nM8=:19
 a=Ol13hO9ccFRV9qXi2t6ftBPywas=:19 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=6IFa9wvqVegA:10 a=GoEa3M9JfhUA:10 a=yPCof4ZbAAAA:8 a=OYA1mQd9P-3UNtPKgwoA:9
 a=CjuIK1q_8ugA:10
X-Proofpoint-ORIG-GUID: NNJd3zRqtM98RjvUYYSRWZZcWwl-aQTb
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwNjIzMDEwNyBTYWx0ZWRfX++3UfOpQ0wvL
 AiOIDbjeFwPBQiqeMCtMLnpNRIaRHOK4fUkrO5oongsdHJOmdbPVkWmMJcWUdPTOUMUfk6vP/oq
 zuckyM5xdkmR7vERd9HW2mOBqEqcUUtn9HyzAe2eNKNC3toiE4TpANDy8xEvRgfl6FTKT9+0iiR
 k6AeHy0Y0tTJXwW7rsAiW/pgZYqGkjWZjr1t1VhUerd8UXM19sT4LvqAfKiKTxJDx78bk1m82xT
 BFyZpsAZIQVFFyY648MMOvVU9fZUeIP6B1qAIldJtdeKogSY6fUr/xTkXK2fgA6Bb1bKYqTibZ/
 FQFARG1IloyhOx1LgJ40r5hTeBLaOK1U6Em1lf/tIoMRJ9LLKMBN/IYN0aB4tGRoCvOOK1+HaeZ
 kbfCmKZC+T+6DrzIGfieOBUnQvFMaCpFXZUN+8t8cKjsRsG3X5h1r6VP73u0/nDo3asKvMxe
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
From: Daniel Kiper via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Daniel Kiper <daniel.kiper@oracle.com>, grub-devel@gnu.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gV2VkLCBKdW4gMTgsIDIwMjUgYXQgMDc6MjQ6MjNQTSArMDAwMCwgTGlkb25nIENoZW4gd3Jv
dGU6Cj4gSW4gYmlkaV9saW5lX3dyYXAoKSwgImtrIC0gMSIgaW4gdGhlIGZvciBsb29wIGluaXQs
ICJpID0ga2sgLSAxIiwKPiB1bmRlcmZsb3dzIHdoZW4gJ2trJyAodW5zaWduZWQgaW50KSBpcyAw
LiBBc3NpZ25pbmcgdGhlIHJlc3VsdCBvZgo+ICdrayAtIDEnIHRvIHNpZ25lZCBpbnQgJ2knIG1h
eSBjYXVzZSBvdmVyZmxvdy4gVG8gYWRkcmVzcyBib3RoCj4gaXNzdWVzLCBjYXN0ICdraycgdG8g
YSBzaWduZWQgdHlwZSBiZWZvcmUgc3VidHJhY3Rpb24gdG8gZW5zdXJlCj4gc2FmZSBhcml0aG1l
dGljIGFuZCBhc3NpZ25tZW50Lgo+Cj4gRml4ZWQ6IENJRCA0NzM4NzQKPgo+IFNpZ25lZC1vZmYt
Ynk6IExpZG9uZyBDaGVuIDxsaWRvbmcuY2hlbkBvcmFjbGUuY29tPgoKUmV2aWV3ZWQtYnk6IERh
bmllbCBLaXBlciA8ZGFuaWVsLmtpcGVyQG9yYWNsZS5jb20+CgpEYW5pZWwKCl9fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBs
aXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0
aW5mby9ncnViLWRldmVsCg==
