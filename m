Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id EDA02CCF9EE
	for <grub-devel@archiver.kernel.org>; Mon, 27 Oct 2025 17:06:37 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vDQfg-0000vu-LU; Mon, 27 Oct 2025 13:06:17 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1vDQfA-0000op-K2
 for grub-devel@gnu.org; Mon, 27 Oct 2025 13:05:46 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1vDQf1-0002R7-RL
 for grub-devel@gnu.org; Mon, 27 Oct 2025 13:05:39 -0400
Received: from pps.filterd (m0333521.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 59RDYCDn012269;
 Mon, 27 Oct 2025 17:05:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-type:date:from:message-id:mime-version:subject:to; s=
 corp-2025-04-25; bh=YqHYiiwYtyIVS2vDthdyjst7yl9Apcl65O9OFLBYqa8=; b=
 LQtRovi+YOwM1Gh3GPjXkKC57EvuSc7t3xu3HbROb17l1TGVs9pgs6JB+xkuvQgB
 06BGAw8iWh2Fj2czghDZayA0r2/pam7Ux4j4acEaX+d99UWIqXWl2oet2MwiR2rF
 GFsIQQnIsj5DBWv98Ygjt8zDojQDYt9QoCwvW4iqCm+v4mxBd58gTFU+eL+UYVkH
 8PeVwPy3pTFOMQcOEvjJz/osEAVkfs/iDZjpgCQiAuJNGj0K+ptlvpTXm6CW33zE
 76sdNwfjzhdot0omGKKhCmQfvt00oJS4+xONCVEg5Pi3DsGIuzY7tQPMqI1B5pHM
 9QD+l0cadRum0RoanI7aMA==
Received: from iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta03.appoci.oracle.com [130.35.103.27])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4a232usg36-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 27 Oct 2025 17:05:27 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 59RGVGTO034883; Mon, 27 Oct 2025 17:05:26 GMT
Received: from ph8pr06cu001.outbound.protection.outlook.com
 (mail-westus3azon11012035.outbound.protection.outlook.com [40.107.209.35])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 4a19pef0jf-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 27 Oct 2025 17:05:26 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HsONrzyCIPcNuh0Ym+spP2XquoDqx1ZOkP4o18ABohcdJG91hcBLXE4atMFmhgsscjRUEW/kKtvneDu9A15yV/Ze5Kyc6Gm4Rp5aLmkAQFjQR35Vc4rvhNbGFLAptL58Wp2oKCL874mFvPuRWrb1fFSAa2a1mNFu9+9Xzh1ipsdoKY2wPdrpoi6Il//n9aITY+m/KEkOdrVm80hLPrzQDwcbGpqdH/KFlbhC1bdph14lBomgmzPj/vZ+HXIqohh9i27Mn0EU8xAZ9WahvcMw70hxQzHuAQYGCLgM/AkFFkyOcUGwmR2fraIRzVawxiiJxnUApBHBOld0irEfM3PnAA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YqHYiiwYtyIVS2vDthdyjst7yl9Apcl65O9OFLBYqa8=;
 b=TYAjLjJH9l/47cnSQcU0xF3c7ks4Dki93KIKbdmGm3zCn06uns7v7qfUbAB7Cf4uWJ1eMq2nYFhTqKEGB25PYNe5ISlZ//2gOOuthk3Z0Gv/iVid49cYiDZm+j6mMhFlr5e51aMI7b9Xav4ihPDRylnrinnVoMY0zFO660T7XIVozV+zvkmO1/rPyJl8VIBwka5AkbYKZZwqjBP2xi8injXsxWunAV8MPLxcediwdHMwzFubTLQBQYcSLh/rm0A9lwpr0qyHx4VCaD4ndVl924NEI3+YRwfd1lHUH6K9t2YAooYIyvC5kuc3c3OWrYpuck9v1zt0nXiOnBTNVEV8cw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=YqHYiiwYtyIVS2vDthdyjst7yl9Apcl65O9OFLBYqa8=;
 b=BesqdEub7UKxBN659l8DihnXT2029azBxuwGkLslgw5+geEL4essFi8OAPn1vuizzHn8DLu0d+tV8S+EswVKRRZ/BTw/FJCY/3R7GYHDvG6Xwl+4XSIkAQXNu6soDpyZMLgfnus52TcIzs5Sc9egXfDyJSKOmlf7gaG5YjR/M9A=
Received: from DM6PR10MB4124.namprd10.prod.outlook.com (2603:10b6:5:218::18)
 by SA2PR10MB4812.namprd10.prod.outlook.com (2603:10b6:806:115::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.9253.18; Mon, 27 Oct
 2025 17:05:22 +0000
Received: from DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b]) by DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b%5]) with mapi id 15.20.9253.018; Mon, 27 Oct 2025
 17:05:22 +0000
To: grub-devel@gnu.org
Subject: [PATCH 0/2] Fix GRUB image generation on Windows platforms
Date: Mon, 27 Oct 2025 18:05:00 +0100
Message-Id: <20251027170502.18214-1-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
X-ClientProxiedBy: BE1P281CA0197.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:b10:89::10) To DM6PR10MB4124.namprd10.prod.outlook.com
 (2603:10b6:5:218::18)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM6PR10MB4124:EE_|SA2PR10MB4812:EE_
X-MS-Office365-Filtering-Correlation-Id: adf01d6d-b362-4bc3-cfb4-08de157b03c3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|1800799024|376014;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?gfPdrhes/fOth6s8Y//n/9U7HidGmQMTziTttRvOyADuqCI03A3hwdsljphU?=
 =?us-ascii?Q?XUMXLhXJDghe+uIlFFg3fQyHVaD5yfXjxcfw+57MeT3E/a11YVY9jBDQwr1o?=
 =?us-ascii?Q?P9VjCAlBQ7563srHQHiepggNbinkzLuRAB7agLEz+KwdfJvzZu3FviXYMagD?=
 =?us-ascii?Q?IGeLEZHAimDzrwnJbh9z13cPpbIwZ0NR+Is99bweqOKSBEo+JTCc02VqT/b7?=
 =?us-ascii?Q?/bxPBY8bXkKlJur2FOSxMqStB/zaYc5nAygbC29tfSoTTjI5ojG8kCG6e/jh?=
 =?us-ascii?Q?ID6j8qaiAFKVGTJqJ/8Jf92y+et0FXwbbuI6MEa+XuqCNqRMNv/mMz+BBOfZ?=
 =?us-ascii?Q?z2R1+/LVuMoXqB1AfGpA8B+jPlZwC5YpaPc5k8ichy7Y36cYnB9SRZ6M0aX3?=
 =?us-ascii?Q?GL4MKfKzGxr1LAi+87zyRZZUHonOVcBtLbHxIN1cEHCuZtJjTzrZpxEXcE7T?=
 =?us-ascii?Q?y2Z5Kivm+KJu2Q4tr3sKhOUBMou81donaXTxg2vFc35OuiZ3nCxNVv2YYQ+q?=
 =?us-ascii?Q?a4pt9G7EIPxO56haywG1sSaMVVRqjTv7l0U5rO/OBupvJGWziaIkW3lSD7Vg?=
 =?us-ascii?Q?l3OLVNy2qUhdZ+3bk3NST+jD36PmEeA47CjUoL4tGW4Ogi2kPJ8KAySuzfiu?=
 =?us-ascii?Q?ErvBcI1ZcQ9eZ0lX7qcMTMdOWXLfyeNxUBX88cX6BFfW/Fj3r1XG/+S4v5/K?=
 =?us-ascii?Q?YZZVdK+zsc6UV3mpTj5MJAtxMcXrfLXp+Fk7t9aK0dGu1VyKdp6RWcnQppdp?=
 =?us-ascii?Q?yHCUSHEAyeVUCdg7eGMV9PubHuUvY5hHpReLYS030DlPLLBhHa+eUcMXQDKq?=
 =?us-ascii?Q?6vsF/WxUOqnzIlbjmbHQIEGmWPbYC3ZHYIEUqJSAro5Vt+0Bl5YPTP47JAqv?=
 =?us-ascii?Q?rbNZX+yeojO8FLJ1lmFhe7hb7Zbi3FFHD0XoXXx0KDfsvciwDEQYTaWQfwWF?=
 =?us-ascii?Q?VHPhfkU3JX1qHROP9qcwqbraIu93sDr+t9Y1MM3XCGxyfX2oA6/okbZd79Wn?=
 =?us-ascii?Q?UBOYtAmlgng+Tl2M2ZX03we6hI8CGQEu4arn1cOK+t3B/Kmbeu2lspUIo/cL?=
 =?us-ascii?Q?hXQF4LtFMMVe7iRn1iBg3Qeajfr4tnb/WST6dioJOTEkPyhtOHfiEJ9gapRx?=
 =?us-ascii?Q?g6tWIcJyrAW7Tor9J00X7AaKTY21TWLsd5wu0er2YRfC0ABFT4mzXHTCs42U?=
 =?us-ascii?Q?t1YAkWge5jj6nWM8o5YEAVVv6qPqEk2gx4ZhfIOwveR1+shyVbPo8w4C8RKd?=
 =?us-ascii?Q?aPeXX+NTMb854iKQ+Wol0ka4U2Lpt9tD9uhRu6ytR7HE3CyYkaktXVUv460R?=
 =?us-ascii?Q?Ud9Qj2LgMgx/QSkh0kRvWGGghG9uUI4nk15BorFuetoIM8ostkuFNlPNMsK+?=
 =?us-ascii?Q?+NhhRsTDoMqsOx2wYZcsfGxcuZyaKScvgo+ghRsaAw6gDoJtq7Izs1kPdRWk?=
 =?us-ascii?Q?VpAyc9+OX2BEEjqeDYhts6T3ZriCV8EY?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM6PR10MB4124.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(376014); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?WS3YQIDl+uRikjX9U/6iMlCYrxNc2Q2s5uo/cEmYms+PMUFFJWvNp0vMWJfm?=
 =?us-ascii?Q?dVo7T7+AFrK/7lR8eXNlh7MkT+TsyrbvYmHsowd3H4jIQB0juz/CVuKPXA8H?=
 =?us-ascii?Q?7f9n+eh2SCiFi60SeCbMUu1ZmsC+EErZAI82GaqzvR7hSCHmmxRA5HPBoofN?=
 =?us-ascii?Q?JRIaWiE9kxo2tiW0/G4wpRYSOAqc+xnOZGYyyp2FP5DFDWiKcnBiVonBZD9B?=
 =?us-ascii?Q?QGFg1bj1J7VhiIMxuglK9VUEB4czjJGuAZ1sA9bbI4T4onsWzPHuUaBu2xLm?=
 =?us-ascii?Q?Y2TJHS5yJeAsi869HC/dZrDsFA8u5A8FajlmB+tQ24UjqQ7LTN8v5HdaTClo?=
 =?us-ascii?Q?FefP8zbupHgg6tZKOVK1ZJXORvWUfc1alB8R0egg6K+5Ke1SeaIjTAOQYLWO?=
 =?us-ascii?Q?42q9YIZtnRbybiRRfYZfN4jQHKEzcuELMdXy8UOq22D54ltNDL96Ew/OdO5N?=
 =?us-ascii?Q?armNwWyYel/kuMZpExamXPOXcMez8DwneUSnn607ctmF8+bNpp3bsskU9RKg?=
 =?us-ascii?Q?M4jz6Zg3SBkhtKnYdNko7wAjznMCfkCZYfzsi+ifN7LbHg6TvkeyBpBnBEhb?=
 =?us-ascii?Q?VEcTkZrv7ZQdMHxqh5NEeW8pgsmxpjFuixK0HzXiFmV269ODybB2dfrx7vL6?=
 =?us-ascii?Q?mZWbSFiSZA+YpgVnO7mPFGw0f/Na0Ub6Rsw4pf59Y9aznJ40XMUH9rLtW3/O?=
 =?us-ascii?Q?2ftHj48ZP7ADK/kiAonyF9uuqbB9RAEwE/AczXip3vztXOgaa7YmHT1WVTnj?=
 =?us-ascii?Q?UMUNvl4AQGzc4oVkQ0uoXtZ0FLY1CuILfJvDYxec1d7GavkRxa2/c6raCk+P?=
 =?us-ascii?Q?Kjx5jZKsrLtf0P9iks7SiVuUWSUGV+/bDVYD7cPF0/xVW2A+LAvk/HJXtvkI?=
 =?us-ascii?Q?8WLVz3qwrVZxX97y0zbXF87hU9KEbFkcTU6KRgN/iFxc9G0gsIOjCBGHmiTF?=
 =?us-ascii?Q?86e94BGmxbreauLFtL+rkecg5rv0jgUB4+rkfsgAKyyhE1PjwVXw2xJnFqY4?=
 =?us-ascii?Q?1om5JnZdhjC/FcGJX9VJbcddbl/DnmGc0A1uBu9kNk6pJZTdNChaVByPDJ4o?=
 =?us-ascii?Q?PViLL/Adzg6QXxYVEJsRDf2PEW7R9k2N2ghJjoA+EPS7Q9h7L9z/wj0s41XX?=
 =?us-ascii?Q?bhIQqowkSuI7UHieRCubfYfZUItSZL27ACwQipdbWB/EG55/KsR1Oc9wvEfN?=
 =?us-ascii?Q?YsmujudfmViy3hZSEGkheVXhVNf5n/jFVnuTop+RNKAo4EkquIhEnXerOP+p?=
 =?us-ascii?Q?lJ6fIyD1UHuBnicvLmY+TF/V8yPLHU4U3PqBCoK/5aZvI2eqmwYDsagL5qD2?=
 =?us-ascii?Q?9Xrwff1XLoOiUICS05kYGaIuWEzi1eM7/UCXiYRiA2m9xirDG+XkiN0e/PvL?=
 =?us-ascii?Q?7wl0yY6TkNibX4FPGSwrnly4vZQg6aW2v1ADqkfXCL54cWMO82Gw0kIjyvcP?=
 =?us-ascii?Q?H1jMkd6YawVHVI3ljcqSZLr30ucJ1z2NBKRAmkDQeyIx2xBDQ2dE5GVnkyYY?=
 =?us-ascii?Q?xwGRzp7PVnoWL5gC6+GhdKtWx8wBjc/uKn7FvV5y+wYmIpKqkAlkul8JMJFS?=
 =?us-ascii?Q?IFeBNzRAqbDfhsLJ7OSpJN7ZPXH39Nd/j1TZdrqM?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: yfjHEmLi7lX4OHugJ901Iv5v7DrW3H6OK+7uIf4o7fcZyAhYQZn3nYUnpNVw71u2c7/6Ikj6u0/hB2srSKqG/BMzJAjjTfFjF+Q4LPISdeJtsgyLW1Hf+xjuXfG2VVniJOgZUQYQyUEsfXhpQxYARjjw5A9307eFes6j+yAWz6xNXxRrQqtApScPBOi+6HglnIHHhh/ksxHHEiwaCeH7iUHQf7xJm4l9how0/kTMdBZ9Lw4ZVa27YAXIDVHP2Wb+6XuEZthqH1O3Kf9Y5IqrDUNptrdShkBacfZl8IzAceLyzK0MAvrIabcfsQLNjzrRnyvUbajgDkPNPTkBhEhIkzzZG/poskOCaEYPaOrkgI7L9Js1H7sGhwceiuN2z2hhS8+JNjxPig2JYa5m4l26u4FyI+dgwDysh0CCIgAywyuy8/upn/n4N0gxtIyqfvhhjrx05Sg05PRlgECNOVzAGu5decboBNgVrw5ZiSMsYRGn/VhG2ppb3z9Ll4qcGcoxMfcQQ02q5+S4VZGorUkgCy1/r8ivy+1T48cUDAzOO90mzhZotbZUYuxkk4yi7cQL8TbaUkPevNzNeLl/RtkVetOeqG2d8LSQ3a2nnAE3KjI=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: adf01d6d-b362-4bc3-cfb4-08de157b03c3
X-MS-Exchange-CrossTenant-AuthSource: DM6PR10MB4124.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 27 Oct 2025 17:05:22.3500 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: cFu/2JkmlhB/USUqLhBc/ViO3y+xRNYxFlrofjROPmlzrEvb/X0gNDRiGCItr2nPi+d76yyx6srx3Xmis0ajzA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA2PR10MB4812
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-10-27_07,2025-10-22_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 mlxscore=0 bulkscore=0
 malwarescore=0 mlxlogscore=875 suspectscore=0 phishscore=0 adultscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2510020000
 definitions=main-2510270158
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUxMDI3MDA1MiBTYWx0ZWRfXwNue5lQHUDyi
 jgivtB022WjS7Wdz5aKRsLhSmt+/HP3Ff4IlnQO+LwqFTIW03c+4ovDKnYAHA9dk4AQs6zJcclt
 AVhsVn4KTlEit0c5q93HjfgPULQnEZnRiBa7yuTUDPYmj2KCb/1GLPIRSEGccx30hX1jkh4yjgD
 UpHL3D7XguJryZxiPArSIWSYXulwcdVMhn0tWeJqAZsq5yXq9Ph4tAeU1kldiZj0/suiD4Zys9n
 sv0RQmzgx6J83JIfC8NttVoOgZMGUucrTbZ3pjVh7nuPoRwBXKvHyy++vUhGBS9LDybxRJY35rN
 7Fa3SDhK8isDjOTT4FrNJCJ0voHlOIZ4aEB68cFMkgoeiXsJiWEKUWkU4M/S1QLM6y+4OU82q56
 gyqCRGnkvlAx0r6OV6RsVcDhOhoxAKhtaWOfiRzug57CoP+B4mg=
X-Proofpoint-GUID: bjMTYXkSRUgGTFVjBZ_ExJSNVkvaVHmM
X-Proofpoint-ORIG-GUID: bjMTYXkSRUgGTFVjBZ_ExJSNVkvaVHmM
X-Authority-Analysis: v=2.4 cv=abVsXBot c=1 sm=1 tr=0 ts=68ffa657 b=1 cx=c_pps
 a=qoll8+KPOyaMroiJ2sR5sw==:117
 a=qoll8+KPOyaMroiJ2sR5sw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=x6icFKpwvdMA:10
 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22 a=hVKBISTdynifyzR6bz8A:9 cc=ntf
 awl=host:12092
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
Cc: Daniel Kiper <daniel.kiper@oracle.com>, alec.r.brown@oracle.com,
 phcoder@gmail.com, ross.philipson@oracle.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

SGV5LAoKQXMgaW4gc3ViamVjdC4uLgoKRGFuaWVsCgpEYW5pZWwgS2lwZXIgKDIpOgogICAgICB3
aW5kb3dzOiBGaXggcmVsb2NhdGlvbiBzZWN0aW9ucyBnZW5lcmF0aW9uIGR1cmluZyBtb2R1bGUg
Y29udmVyc2lvbiBmcm9tIFBFIHRvIEVMRgogICAgICB3aW5kb3dzOiBGaXggc3ltYm9sIHRhYmxl
IGdlbmVyYXRpb24gZHVyaW5nIG1vZHVsZSBjb252ZXJzaW9uIGZyb20gUEUgdG8gRUxGCgogdXRp
bC9ncnViLXBlMmVsZi5jIHwgOSArKysrKysrLS0KIDEgZmlsZSBjaGFuZ2VkLCA3IGluc2VydGlv
bnMoKyksIDIgZGVsZXRpb25zKC0pCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3Jn
Cmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
