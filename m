Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C4F88CCF9E0
	for <grub-devel@archiver.kernel.org>; Fri, 24 Oct 2025 20:58:26 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vCOqZ-0005ii-G8; Fri, 24 Oct 2025 16:57:15 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1vCOqV-0005bR-W5
 for grub-devel@gnu.org; Fri, 24 Oct 2025 16:57:12 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1vCOqT-00056c-Ab
 for grub-devel@gnu.org; Fri, 24 Oct 2025 16:57:11 -0400
Received: from pps.filterd (m0333521.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 59OINLwg012004;
 Fri, 24 Oct 2025 20:57:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-type:date:from:message-id:mime-version:subject:to; s=
 corp-2025-04-25; bh=aqQvxD6mKuMik3tEhPDBz6pKZ28PsJ7pTn9b4HyjgBY=; b=
 rksySLxsSDCXPlOuR2Z1JdMZHWhuAa7fyw43j5s/8dSyTqRMukLLNDKOya/t/0qn
 VrarRJH6JgVViOUfXfuasXVodhwzdt2o9Bzv6TrJt+XekbQ2tD6D8dx+VCumWELD
 LhuipGr/PezvyJ2ZsyfuC36oLVJpW0Xugl9M6quJHO6LhJNniIozS2hCdHmf0JgK
 40449JpZlF7G3x9Aj+RfbnMQ8I72u8xPlovCrJbzppiolgzqFrd4kGq/cTdVRFYh
 k8wVYoMiolB5Qf5utKwzYg8U8t9Zkpwdo/a6IKrpQhFLSF1At4B3VuiOxoU8Ee/s
 uL/Qb9Suk3UWWakEXZO2gQ==
Received: from iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta03.appoci.oracle.com [130.35.103.27])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 49xvd0wkva-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 24 Oct 2025 20:57:04 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 59OJcp4d006434; Fri, 24 Oct 2025 20:57:03 GMT
Received: from byapr05cu005.outbound.protection.outlook.com
 (mail-westusazon11010024.outbound.protection.outlook.com [52.101.85.24])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 49xwkawj04-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 24 Oct 2025 20:57:03 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VAzJpk9caBIYANMwmNpexl653Out+C8vqHd0kYHqGeRRVwqUT7v5D4WRCwXSQxGyUaGc8fcbgQAmkgeTmcRGxUp0E+uDy2RE/Yf24HxoSylFV6sIgbKq1v7hTwm4LIhaGrHPRkVvg4ZijACee3gBNRmyYSBnnh1/uzv2p7Iq8pigwfmJBu1xkd9txFPDpFe/TALK9xkVxGdy+2p9EKCPY3F3w8ywQ9iitMusTWJWjvp632gDNqcIZQCpBJoFl2oGbdvPA+oKrbzYNKo8aBk+62T2xZwd8FMlFZBygNfrXgo89MusgcrZ+2cX6EoRWU+8jdocurDds4F/fEfJ9PPrUA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=aqQvxD6mKuMik3tEhPDBz6pKZ28PsJ7pTn9b4HyjgBY=;
 b=Rj3dsv6DIlpWBo19Kdl8bddit9+YprGWznsfyCyNjoYnwpwsSZ2rHumu1NsJPqcLSJ6omtsJvVFUc4R4N6wwLSEAB+cNBQKribgaCEqbMlg7wrw1ZSWKZOjt0xtXBlP9JGlR3vS7thqa8bRlw/onGepq1BlPO1tFgt/52yx2HJ9OVX4VcxpX1/9+IgSXBj2iiwxhow6tErRGtIb7QRbMrz30Dj1w2bcceq8nfb+HH/p0UPUp+W18CBLeB4XblaIyiuY6ILAn2j9rvCyxeCr9cAPSTSqXDx4zEQFe/d8X/2OELmfny1K5xyErHTXtqnpVHYtV5R0uQe21V2Ud2HAIkg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=aqQvxD6mKuMik3tEhPDBz6pKZ28PsJ7pTn9b4HyjgBY=;
 b=PvGfF21R7TJJc3uNN8eSbRIP39nGETHu0uFSWFbDTt40DOfabbVRRcHx0Cd9lcA5BoGpmORXMolLjE6RvmKVdMG4sowJmGgp/J1MkkllS8N1JOw89ZPpO+Av6BkepNTcduJEuYQf7Ut1u6zWecTHOsTAmeTsq63VXcPqiLfVJnk=
Received: from DM6PR10MB4124.namprd10.prod.outlook.com (2603:10b6:5:218::18)
 by CO6PR10MB5556.namprd10.prod.outlook.com (2603:10b6:303:143::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.9253.13; Fri, 24 Oct
 2025 20:56:59 +0000
Received: from DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b]) by DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b%5]) with mapi id 15.20.9253.011; Fri, 24 Oct 2025
 20:56:59 +0000
To: grub-devel@gnu.org
Subject: [PATCH 0/3] Some fixes and cleanups
Date: Fri, 24 Oct 2025 22:56:29 +0200
Message-Id: <20251024205632.15108-1-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
X-ClientProxiedBy: BE1P281CA0325.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:b10:87::14) To DM6PR10MB4124.namprd10.prod.outlook.com
 (2603:10b6:5:218::18)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM6PR10MB4124:EE_|CO6PR10MB5556:EE_
X-MS-Office365-Filtering-Correlation-Id: 6b2181d2-a439-4f1a-da1f-08de133fdff1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|366016;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?O9LJmew+fF5ZY7Zp7audJYYlrtYwQ4jKPS5YUojwNQkCuKdSDShzywuERqDL?=
 =?us-ascii?Q?5aSt7C+7aaSXAxxXWZKgQhYArWwPzvYB9ESjkxbCuRDVUC0NBF/L7TuXVFmX?=
 =?us-ascii?Q?I94y/CNJsckpZZv7uUG+8fiCZlxEJCzMoHx50062PTyK97hu4IZBThlfLe2j?=
 =?us-ascii?Q?4+v+QuoENoeK2plpdQthYN5WpXpmN2TKUKI4ipyf5L4S3+kahLuFPQlm57O5?=
 =?us-ascii?Q?0lfyyWTpn2bQiG3BSeDno1XwUCABtCI8FJ5lB1RPi1q30mtU2UGdb8odajZS?=
 =?us-ascii?Q?xJmQXDh/qkUua7YzOpt21+idnkR5HS6qWhR0H1/e9iVbDtN0ilOIPpThoMeu?=
 =?us-ascii?Q?V1JXoT8zJsEANblLAqPbUvdw5goNoUMkkRAst7VP+t+pDqeGOHz2+BLG+eTu?=
 =?us-ascii?Q?tWHPGNIf+TOan3pilY+ny+VlWODqlrYj4rn51X5gal8li/Pu/2XIbDyJ19Ln?=
 =?us-ascii?Q?0/yEFbzWxhMzaykAuZ3YEm8jdQwhZ6gmuJ3CqaxueeeBprelZJbJdvTtgwrI?=
 =?us-ascii?Q?HhNugc2evwr6QFPNmaJdWuQNo6OSG/WEngdAQhWfB7bmQxBNASQpS6t2Vlzb?=
 =?us-ascii?Q?bgA+zC+/oqGlT+pKtS7CNFoY4RTq8y4ti4eDmxpX43SPdMLiMtNVd7R6Xw5/?=
 =?us-ascii?Q?Mycgt37DecQqCIs+nNQ24Jc56EATzA21oi/8PLJmd/Wgtub4L4IrnVpxEp8N?=
 =?us-ascii?Q?96u03hbAGzBgT48fYn5vyctphL5YKmDg1QfUhgBxV7UXG7wQhq5rzuLkwZB7?=
 =?us-ascii?Q?0h0SyghWiLsUohTrzmDsJ83+WewXpjw4Sf9kvbdxzlii4yTTEL0QbI9+x+il?=
 =?us-ascii?Q?/BxCOwvAL+Sr7O/mLZ+raMyqcpjARlsl+RE6wUXyzBY+ao7XcgyNQatLl3gR?=
 =?us-ascii?Q?XLjnLE75dsKAFkz06Dukr2SgQwcR8CtcThtJaETyI5tZ4OjDVvzl8pk7PYkZ?=
 =?us-ascii?Q?WMWg5tfcALMErQMpyyOMkdmAcvKy+Sz8jKKmf6VgoZVX+EH9WLkoagdOEm2p?=
 =?us-ascii?Q?4ygLSNZXvYG/Fl/ZBnFVPIjoE1kqWJ+e0hRHs5V69voSrXTmhMXBjYG35j3P?=
 =?us-ascii?Q?+W1+vjv/zZeDk1mUnk8H6ZMWzxRTNP9BL3/c/4l2kVwqqzRRZIq2xJFtdXcP?=
 =?us-ascii?Q?UYw09l7u0IY/gpWFaw8mrYkxu0O00y3kxigMKDOQxJCFZbU5GkbJAAst5G1U?=
 =?us-ascii?Q?Es5ZEquzG5bmep6bsPaJhuIWcqAM3hNEC5H0VnEClmfdsIJmQZhv1twL+wQR?=
 =?us-ascii?Q?GJAlesFHaDvGomqrdjIflnmy0B6+skIOcHDhBa9rZBNiEZrLH4zNhHiugw8e?=
 =?us-ascii?Q?Vir8DpAmKfiu2wd8XRUMLyLFFwhgnYQa++H5DHSwM26jPVl5kbiLgNENT/ko?=
 =?us-ascii?Q?oOUSNqYuZ/SL87qgzOgJ9Fc01rO6gmcMtFsvUUV5FLhMEFgSDP3gb1g6r5fD?=
 =?us-ascii?Q?j22rItK5b1LlDdj2+ZguIALiFlkeYCk5?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM6PR10MB4124.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?UcvwMwTJ/maTsf433TK82aV5JpThTyoUuahEA98aitUUxQ9ysCTA3vgCslmv?=
 =?us-ascii?Q?dpCll3NYetACJ79mBZAmdNdAuptOXNWlYeNHTh6xKgciuOc9EW55fU9IYuH6?=
 =?us-ascii?Q?eE3558J/PfzIhWzvq/EoLS8YmOYgWKsI/N8dQd0lB+htbXJobJzNsbpavkQX?=
 =?us-ascii?Q?N8ZJnwMVzEMEbiJKrE8FgMiPNJcpar/IBistH3G6Fi0Y8q0414MSHR9GZi1I?=
 =?us-ascii?Q?ZHMflPbgcTkls4JcruCftU/9tx2SiLeSXdoOW0G7otGlC7w2SWUOMUiJIqP3?=
 =?us-ascii?Q?qbx1q5PQ3bTk5Go3WZZrtA0/e5vzKGvmxFnCkMNfPBu0rwM3R/M9C4FAjI8E?=
 =?us-ascii?Q?+F6ctcZxPQtjK6tXAmU+Rwh966WymYPOZUYigVcp5dZD+Qkquw1wWGyL76F4?=
 =?us-ascii?Q?4EKwU42flWN9hTuWy/A9QBM9/5TPQ5on6p4QHtUSdK4YPmQp2kx9cwhEshJK?=
 =?us-ascii?Q?+9C9fHKNMtpZnTNgis9AKHx0OA6lhoy94xo1k2f1Q/9q06tQ3sfj7tovP9Or?=
 =?us-ascii?Q?tDGmAj9LINMczwa7efaU5CtShwkRcwwuKwVxmwLXET8A4p9O/oSyysJKEXPK?=
 =?us-ascii?Q?9rN6XW45up04nBwgIx+r6GZLKemtY8OPgKlExharlc9I3a9CoxjTVScHKmvG?=
 =?us-ascii?Q?/ieU9a9g2CazjYaXbVIDKfX7Ze8hwH6LitSET9MzAQhER7nStoHDaHzQZuIN?=
 =?us-ascii?Q?9p8+FwhamWRBGz3EjGXQ3GCig1E+D9rYCsfKududHgtB19dkq4h6NJvWc4Od?=
 =?us-ascii?Q?iIt0bWp+tLQvL88q4MK/0ga3Ez+iJMckkhpZ7RXeCrgAFx+PS3Q+BwXQOG/O?=
 =?us-ascii?Q?me/YTZt/MT68+zWCu22LPaNafFLfExAIee5igfH7ATNUubfvNIpDd8sXDRS3?=
 =?us-ascii?Q?v2PZSHO+iFKOGXLByBSwZ6kjzKicoZtF1VZwq9oX8RT7oJ6Krslyo/nR5XRW?=
 =?us-ascii?Q?nKvTtf9pqzBsjYfnep8xeGYmk1qBiyTaPfaiCvNxLi100zReVKXCZqc4vELi?=
 =?us-ascii?Q?n8dkK47jTjZyN7VMREhy2y6wbjWHogBagXUV5tKxnu10TmO/CHt7XrAoMTTH?=
 =?us-ascii?Q?rGzrCtbXP0socVCXoqzqbbeExoZEdNTNzSo/dZcVd/sDIPPNYHfT+AELKSZH?=
 =?us-ascii?Q?dvh2AHl0DuGLqDCQFcr7s38VzfawqsjXyl/KYwHMTjymyHtbQUtP6SZCSrvB?=
 =?us-ascii?Q?DgpV5UCI7csqdcJdxDJyG6ykwAQO4kGuQVwrw9oJAzl6dtdDLyXW3gEgut6A?=
 =?us-ascii?Q?ll4/NP/ZWW2WrHCtW8pNM0ieIERW4AFQzaGUrdv3xxlzs1hDDys1UDQi0zFr?=
 =?us-ascii?Q?AcHH1BjY+u2KVsmtfM9EhoHeCflkDEOoRwIjWV/MGKYXfzHz0lAg0CzrPbXO?=
 =?us-ascii?Q?QyobLub0LZzM5al5biQs1X8HcpZBEGoyNl+9+rqWwfhpF4AsFNcT0KMjg9mf?=
 =?us-ascii?Q?cB+uy04Rj+mYj9yizrvckWqefjIxXqYYZJ3+PHCqKMNfczafcBZeN/cpwp81?=
 =?us-ascii?Q?CADXp80jRf5ubMtrvNn3XzKLrHZOz7yLEcEY5fo0K6afxrqgYbRkh32iyfuV?=
 =?us-ascii?Q?82gry+PQi6xUudzK8QDKeaZ8fq1LIY5TQOuKkQGo?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: wWuFRCloLRysmjIBdOMiH7+mW5ZQ7ow7Csfik1xGo8/PGhljVCqxSUYaaigYplxl+yMe+sglizxbXwtPjFejrgUpSEToX3XqqZLvj9yJArWAWWl6wX0pf/YwczPLqp+hQ1SmIri7v+TqL94jDRvWHxqWDbaT1ajvDZfX678jJxErVbLgiQI4G6uPwj2DJX2aSt30/iS6r1Ko2NC0z90qUpFrfiULmTq4hde0hEh1BORWrQeluzBw+nIRfNtuzvwuzWuWCYR6MBKU3OEZHkR7oWNmaKIwUgRgZfb/MfOwr/ZnnIwCkXvofHPQNuhIkU7bmiH/1k0xY4Y4QCa5W0ymAnIuDIO0utOgYqPID/hhvhWBIbhHgfdSSc7oJ7iFqoL3gBQ17LVD7ZOYj5C/ripv30esDIwJlO4dV2sGnKebM7K2aQK/8tasdisxluRwv++JgMh8EMKNWl5GiXhYeMC2tKXReL7TMH9hSNBP0RQKhSOj+hIIwia5JgBduzIu1gwYM4O/A0ydizMhpORbLmOPvANqFAmIabWc2rVmfOrot2v0zlI0K23nKBlLq81zmKa4/L5dfZZxBmjPx2jXQMHwVu0fT4QFV8VPVyDJ+EQ+dEA=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6b2181d2-a439-4f1a-da1f-08de133fdff1
X-MS-Exchange-CrossTenant-AuthSource: DM6PR10MB4124.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 Oct 2025 20:56:59.5775 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: GWhO3W5RvaRUTL3bTPRca99UB7jUZWfQZZaL4nztHPS+FjQnEzJVzmtyFS+wVy7q3VmMZEsuKrhdVlRE6RP/EQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CO6PR10MB5556
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-10-24_04,2025-10-22_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 spamscore=0 mlxscore=0
 phishscore=0 suspectscore=0 malwarescore=0 bulkscore=0 mlxlogscore=999
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2510020000
 definitions=main-2510240189
X-Proofpoint-ORIG-GUID: bgwDqrmr4UarMK0rUQjrmXc2G97ddGNx
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUxMDIyMDA3MyBTYWx0ZWRfXxZEmk1RkAJ0G
 oX21Pzmcjdd+YUpZDpn/T3939roOm3AC5TrxgmwdFFo0XsyhswQIgRX4M9YoA+97gQszLgsCgID
 prZZfvS0ga3EMPJ/3AbQ4/+q+dlMEfCYpGlvXbN/du0Pd49Yjb6HADUC1K2YY/9Ya1t8vkBb7Z3
 4nBH6gumz1Fkgzs5+IxmbTWq0UST2XmzGTMYcvuxX+hp7nZH7eVwTOhEV7ab4pXeVoD6LDO4fgm
 o8jD+yWcsNXKgb85WupqQQIaxp0yjIdgTtqaloyXPud7PGVabOWPNtHl1QIBOYQ8U/cvTzdg5ra
 HnbM049QrFWaB+Loo3y3LWNpFJQeYxZ8C7mvrKHNX5aZ2K9VRaGKkG5IpJmEu/2VrUVfCk4lezk
 Ls6XJtYAJLFpmplvG8SjzNOXRMV3tiobKKEPLJvNS/Vws6gtpc0=
X-Proofpoint-GUID: bgwDqrmr4UarMK0rUQjrmXc2G97ddGNx
X-Authority-Analysis: v=2.4 cv=D9RK6/Rj c=1 sm=1 tr=0 ts=68fbe820 b=1 cx=c_pps
 a=qoll8+KPOyaMroiJ2sR5sw==:117
 a=qoll8+KPOyaMroiJ2sR5sw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=x6icFKpwvdMA:10
 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22 a=WQJzIZfK_y9yyY0IQXAA:9 cc=ntf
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

SGV5LAoKQXMgaW4gc3ViamVjdC4uLgoKRGFuaWVsCgpEYW5pZWwgS2lwZXIgKDMpOgogICAgICBi
b290c3RyYXA6IEZpeCBwYXRjaGluZyB3YXJuaW5ncwogICAgICBsaWIveHplbWJlZC94el9kZWNf
c3RyZWFtOiBSZXBsYWNlIGdydWJfbWVtY3B5KCkgY2FsbCB3aXRoIG1lbWNweSgpCiAgICAgIGJ1
aWxkOiBBZGQgYXBwZW5kZWQgc2lnbmF0dXJlcyBoZWFkZXIgZmlsZSB0byBFWFRSQV9ESVNUCgog
Y29uZi9NYWtlZmlsZS5leHRyYS1kaXN0ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgIHwgMiArKwogZ3J1Yi1jb3JlL2xpYi9nbnVsaWItcGF0Y2hlcy9maXgtcmVnY29tcC1yZXNv
dXJjZS1sZWFrLnBhdGNoIHwgNCArKy0tCiBncnViLWNvcmUvbGliL2dudWxpYi1wYXRjaGVzL2Zp
eC11bnVzZWQtdmFsdWUucGF0Y2ggICAgICAgICAgfCAyICstCiBncnViLWNvcmUvbGliL3h6ZW1i
ZWQveHpfZGVjX3N0cmVhbS5jICAgICAgICAgICAgICAgICAgICAgICAgfCAzICstLQogNCBmaWxl
cyBjaGFuZ2VkLCA2IGluc2VydGlvbnMoKyksIDUgZGVsZXRpb25zKC0pCgoKX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxp
c3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3Rp
bmZvL2dydWItZGV2ZWwK
