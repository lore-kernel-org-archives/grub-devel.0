Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id EE07BC4828F
	for <grub-devel@archiver.kernel.org>; Thu,  8 Feb 2024 19:59:34 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rYAY7-0007ll-TN; Thu, 08 Feb 2024 14:59:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1rYAY5-0007lD-66
 for grub-devel@gnu.org; Thu, 08 Feb 2024 14:59:05 -0500
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1rYAXz-0000kC-17
 for grub-devel@gnu.org; Thu, 08 Feb 2024 14:59:04 -0500
Received: from pps.filterd (m0246627.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 418Jnj4Q027287; Thu, 8 Feb 2024 19:58:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : content-type : in-reply-to :
 mime-version; s=corp-2023-11-20;
 bh=32cyzKwwSQqO8u9SU6SvfBMZadZB23z+Ccn6KJToPbc=;
 b=A8GVokeZqpkinjr/3DO1zZPkHjIh8ktUPmh0IX/bn6lzGIuuONGxyQOJ4RIS13GJKYgJ
 L+e3SSxO7pJoZJvluvxfM6F8o+GJ9bkOzbuawViMaK4qidrHpyG98+rRus0Iq3V2N+NI
 IATGLOcn3ExV3a6yNS4GHPQOrS0iR12HoumcmoK3PMt4BvP0/M6evdyPfao/+EOdslOj
 gtz+Dq/I0+2o4q72kqPJSeAf0wTNE64HIumL2VZeh8erFzWM1AZUuxX87n6JsN9R3OSQ
 lQTtZmQmsR+rpgEaZyM2BG276p+d2fcDd56xqLqoPJuu2W6iqGPehruvX4AoBVspxlu+ 5g== 
Received: from iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta02.appoci.oracle.com [147.154.18.20])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3w1c32wt6f-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 08 Feb 2024 19:58:52 +0000
Received: from pps.filterd
 (iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (8.17.1.19/8.17.1.19)
 with ESMTP id 418It1bT038547; Thu, 8 Feb 2024 19:58:51 GMT
Received: from nam10-bn7-obe.outbound.protection.outlook.com
 (mail-bn7nam10lp2101.outbound.protection.outlook.com [104.47.70.101])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 3w1bxb06f0-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 08 Feb 2024 19:58:51 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=EjzIn4Fl92F9BE9y0YDtLy1cgXcksRyU5NY2oEtQZ1eQssXX7WT+2HDvKakEqmMbE7EJSg7eU0Q3U1+9ErP6NU6HLvvX/s5iX6s2quMod1Lxfoj8emnAMeJfblSxW5OsKrsAz5lIZRRdFRlywz8eQ10Crk5xiVzDI4a4gDFsRVth8Idap2tqs3RjmdAdjYDQTvVEVE6Or+SiNVb9JAg/V5qFofBRYAwFGteFv0f/WYXZMwijB2S4K7asixpr6kx62NuhtWIeqceCCXWCCM5nR86mzcA63JzlzakkB6VO84/KukqlX3qfbjAS9KFvdql5McJcaZf+VkV90oT2l2RDhw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=32cyzKwwSQqO8u9SU6SvfBMZadZB23z+Ccn6KJToPbc=;
 b=JRHK15UOpCgaK1XxUwgeulhtJs8+qLLnvWX/M0QddNAN/GHMsOr1ZScMoX/CsJp3DSKXTN5Mbotuf3niXEp9eavodeUk7R8YwcgIqw9JIR2OJyjd6+qCSHf/yxF/C6WBmS5scuplrrZIDYz/M0H4bJzBMBSb44wf/emN2CL8KLtsfmbH7BPKt6Y3QB+X+E8eCZq5V09GvIIPXm8AuTTi7BGgtHRjQ8xn9FuqzS6vmDMc7LaqOuRjDxibWXfqxuMtfOidKN4YN/w7uxo5+tEPgbYo7RFWkCBkI/+q8Az6pt3w3nFaoJj1QRCq5cOhUjDLVmIZTaszKR1O1FKkXPgDwA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=32cyzKwwSQqO8u9SU6SvfBMZadZB23z+Ccn6KJToPbc=;
 b=b5sX2RKsrnErv5WEU1j9jv/K79V3DTrKWq0hSLYPc2/aI7hIaPrdAcgz9jTTH/eOGUNB4kyn2cA5z/zHu1Qx+NyehpdkUOB0uqPChjlV22nMr6OF1whQHMe0AY73zWCEB6CI3VXtl6yI8D0ICQUpBcq8AdkqFLJ0hpFyaZQJRnY=
Received: from LV8PR10MB7920.namprd10.prod.outlook.com (2603:10b6:408:1fd::10)
 by BL3PR10MB6092.namprd10.prod.outlook.com (2603:10b6:208:3b8::10)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.7249.36; Thu, 8 Feb
 2024 19:58:49 +0000
Received: from LV8PR10MB7920.namprd10.prod.outlook.com
 ([fe80::bdae:43a4:670c:48d1]) by LV8PR10MB7920.namprd10.prod.outlook.com
 ([fe80::bdae:43a4:670c:48d1%4]) with mapi id 15.20.7249.035; Thu, 8 Feb 2024
 19:58:49 +0000
Date: Thu, 8 Feb 2024 20:58:43 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Gary Lin <glin@suse.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
 Hernan Gatta <hegatta@linux.microsoft.com>,
 Daniel Axtens <dja@axtens.net>, shkhisti@microsoft.com,
 jaskaran.khurana@microsoft.com, christopher.co@microsoft.com,
 daniel.mihai@microsoft.com, jaredz@redhat.com,
 development@efficientek.com, jejb@linux.ibm.com, mchang@suse.com,
 patrick.colp@oracle.com
Subject: Re: [PATCH v9 00/22] Automatic Disk Unlock with TPM2
Message-ID: <ZcUyc/8Wvy/3axiE@tomti.i.net-space.pl>
References: <20240205073955.1171-1-glin@suse.com>
Content-Type: multipart/mixed; boundary="nHOYFHEjYRLanDfJ"
Content-Disposition: inline
In-Reply-To: <20240205073955.1171-1-glin@suse.com>
X-ClientProxiedBy: WA2P291CA0014.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1e::25) To LV8PR10MB7920.namprd10.prod.outlook.com
 (2603:10b6:408:1fd::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8PR10MB7920:EE_|BL3PR10MB6092:EE_
X-MS-Office365-Filtering-Correlation-Id: be28e438-ffaa-444e-d169-08dc28e05dbb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: VjuwVEYI90NSkfyKVUOBWVbo1DfKeXjCK5gdTxzXBF/4ApUgcCiPew6X5AqJc52uY2viyPv6PX8BoTjfEXujlxJCgwSv1+Mmm9/cFEurgdxDN1L5JxvBPIBTN/pvdXtHs1MTb6iDjQVVFDBSBqTb+eKfj2M291m/ZdXs5zEGA4Bduvudp3gHhLfWCm33c3tR72Xw+a6sDR3rPkT7REcHnN75LoM9lTtE3pboUmlumGl+AxxjXmf5xYKYJ1NpWzcCPAH8VoGZq7XjWcupiQVG9QrA3GF6y0JrILLINbImFdVV5Xq64RtAeE7CGZdS1IYFVRy9qKKQjlEwmkRz3MZstr5v9NSl4PBj8DcImneQtNXgCteZ5V017btqMJDX6qcUYaSWOZ1BTbq/U+I/ufCquTWCAbgSbMpKhITWyT84p6U4Hvh1xMjz7BiWONXxHg2QZL4mxR0GrHif3JgMUFuJoR83s2coe3pMu6QigCmuzlGLkx4uB+Xo3Resx8vi4mHe8suOy39pQMaaDBjom2LA/7wmA2Qqn27nZ8yyvH386ueDcBc1jRYFYGkF7tOo83tb4enX1YvV7ylkxbR6MI68fA==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV8PR10MB7920.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230031)(366004)(39860400002)(396003)(376002)(346002)(136003)(230922051799003)(230273577357003)(64100799003)(1800799012)(186009)(451199024)(38100700002)(6506007)(44144004)(6666004)(83380400001)(21480400003)(86362001)(9686003)(26005)(41300700001)(107886003)(4326008)(8936002)(6512007)(8676002)(7416002)(2906002)(478600001)(235185007)(966005)(66476007)(66556008)(6916009)(66946007)(316002)(5660300002)(6486002)(44832011)(54906003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?hzlqzEFdMEXHD9Q++JJb8phBwLuV/Kk/tQhoUMGBTfIgyaTi5wnnyiaeX48Q?=
 =?us-ascii?Q?ODajIKDSxiVoN++oaN6B4dWQLpHEur5FLyn1ea952K6+zVDCXh8E6iIz78BN?=
 =?us-ascii?Q?mwNr575kylpG8YhK8qoZJxyinomVa4Ad2WLIXBtvjn4/EIYojfYtJ8dzlmpa?=
 =?us-ascii?Q?UdI+rQ4Kr58h7ApVDUC4FLLdP8XETYG8cErwZgtsse/PHEx9Z2fi3+ABQ2RE?=
 =?us-ascii?Q?jgqsjqQopgE1D3xEKyFq5bqz7EGHNQ1CBzF5vwDvt9J+G6Rz3BXCS30kC/On?=
 =?us-ascii?Q?68DtAzOzkC1BlwpYqMK0PyiztK+edYugfBJ1tBsUAuORz6m462Gm6AF+iFmo?=
 =?us-ascii?Q?fjs6D/V3bjgew/9C5BNep3KZo9829dD+EvXG3ltTiTU+LnwJtwyXtIrExxrq?=
 =?us-ascii?Q?J2FmHh4K3OZW/vYX9wvlq8aPuyD5oApMEGCu7VeMCFQW33/VAFDW5yxgxO8T?=
 =?us-ascii?Q?KnNoWUtH1PhkUDEaLdCDSY3Wf1GCpaKB3q9CulFfTr9lCZJrzzJCnuGnz5vs?=
 =?us-ascii?Q?JFNx6mhS3zUqDDwyXmiI1NP2XdIovIxPaYTowsGUE3vo2r4WugcwnkevxYIM?=
 =?us-ascii?Q?R3/vpRatgtl6QmZR2WhLIOToI7yUpJh0Uow5vla0Ta3zWG2AK1TLP5KApOl9?=
 =?us-ascii?Q?Hp9Z9mix/LsvHyTj55PDAfDQX6w4UL3DwbXbC0fg19LnWiwGA9RIhyzYvpEG?=
 =?us-ascii?Q?nfxYbRHcq6E0lepSrIAdzvNI36OHhKIOdbXMqHrShNqcVQoxkzLmyGR8hCBd?=
 =?us-ascii?Q?GSVNrnt8+8LcnVTejHL6KQKJDQpxchXg59FCb01SGvvWLstR40+nH6QEsJsq?=
 =?us-ascii?Q?9D6XNIdedGpJUVSccm32Uuj+QIQ3Bk6vHaIWx0l8VmE3poMfDF+OwVeabgV+?=
 =?us-ascii?Q?Hlh4A5ZbzmMH4j5rkqF6Am33cNeXrOrSCVxjvTk0AEajoToYrssRTIB/6QAW?=
 =?us-ascii?Q?ghNg4fUX0do5ZMXwCdZxNzBSoqB+WXHdGFsO0t60SME/1eJhQtIdsTtkJHfm?=
 =?us-ascii?Q?/6q27IJxjI5K1359SvL3j1y6kEw+BPrq8uSOEzvU5BYSf1n7YvGQK3adVRhy?=
 =?us-ascii?Q?ynlxHuo3PTJSL5ByJKfqP7lraVLNS8/0jbCWsbwvuexjsaBii06wTM4JOj91?=
 =?us-ascii?Q?kPYLlAmNqaKRj46kW96T3E8ZCtqRA0/1VbLlwH5pVyE1ceE5DxR6k2q0zv86?=
 =?us-ascii?Q?xk1GYYxp524jFDiR1/ZUWEicKRR7xBZ2JDFD4SpBhyjtjJMquP6ixfLd8ZMK?=
 =?us-ascii?Q?684KFJRvR6iLe1MH7BH3c/jlyLtZ9D/DR96icb3gI62u1C3Sd9UGxUV3Vuiv?=
 =?us-ascii?Q?mAnubpXXRi7lKeJGC5g/U2Tmgb79SqjcU2Ikq5GHRwKKdC8IC3PB6wioNFlq?=
 =?us-ascii?Q?d2RuVY0TsKU+qH0PV8V49wmQJ4SYfZbQyAVS6IEBAM0shK0lhSRdhyIwsUdG?=
 =?us-ascii?Q?sPlF/5224sDhNGJ75Mpj8dHHR3p0WLdNfEG434YJrvy1tPcDcIN0aVvZabyZ?=
 =?us-ascii?Q?471oHRNcrNK70f4WQqurrIMgDsJWXCie28PgTQdWT/bon1Y7Ht0LdnaqoXO/?=
 =?us-ascii?Q?T3A1ZMyLznR6+b8BSQbOhjroO9KLsqF42Ga/3hVg?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: QPcuAQ8Me6TlyBUFCTo+xXLqu1QWQU7DZqDOEhTAltSiJZMMPVsRu6wXYHCwBAZyIil70YhrHvfbkxgDsk4g6Nt2yaS0/5WNGxuGb2blCD7LC4/KaOwRXtPpluaRnXcGPjEEylGSEFUdvax4hSYMUFWBJwRcIrA0ddFI3ksq9rFoj20tN/n/uSUGaecrR0wFAHbsDeXIrrSiJoEwbxSUPV+YupixyyW5em3QUNAqLWMSpvPczIHCL4EM1H4Ws3qCdwdqmMhUTKSqqiOntMIms7mzjpZZ0N8boFRgR3uUTFb4hvmFpC5WT8VAoT93vRNrb5rSxsqK8Gsroo1B/ec/4UfOu1Na8Y9+8XcjKSE7sTBvBAXZis7rpKxOsxbxpFs8dyfIwM8h4Mi6CQnGqNfc8ZVKmLKGaPvjqpPWqDsGdZJ+tazLJ1KVbHXnMrLVwRhWFolUSp7u72xx9t4vvw/GgXWyaP2Vu95BVaHWMVgbBLWdzAgXRVShgaLRnGktJr24vUuCmkHtbrClsr1lgl/Ci2kO7TGB/VMkFWklI3Hbu2c/Cfz2X0sBiiJ6An/Gd4H/IA1fbJGayVQNZ8NZ5i1kRjg409V4uAAHcYBj9ADgcaY=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: be28e438-ffaa-444e-d169-08dc28e05dbb
X-MS-Exchange-CrossTenant-AuthSource: LV8PR10MB7920.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Feb 2024 19:58:49.1271 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: r1KnOQMJ+7TV/PQJU8DPd+XPpxfgSnA+Eh86vcftdMofFk++wdmj+V933CWlr6sIBtT+rSuYE6BX/e6ELB21eA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL3PR10MB6092
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.272,Aquarius:18.0.1011,Hydra:6.0.619,FMLib:17.11.176.26
 definitions=2024-02-08_08,2024-02-08_01,2023-05-22_02
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 malwarescore=0
 spamscore=0
 mlxlogscore=999 bulkscore=0 mlxscore=0 phishscore=0 adultscore=0
 suspectscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2311290000 definitions=main-2402080106
X-Proofpoint-GUID: IXFJW2DAFlmk2bbbTM6dxs4HpFGWz9gI
X-Proofpoint-ORIG-GUID: IXFJW2DAFlmk2bbbTM6dxs4HpFGWz9gI
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -9
X-Spam_score: -1.0
X-Spam_bar: -
X-Spam_report: (-1.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001, SENDGRID_REDIR=1.141,
 SPF_HELO_NONE=0.001, T_SCC_BODY_TEXT_LINE=-0.01,
 T_SPF_TEMPERROR=0.01 autolearn=no autolearn_force=no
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--nHOYFHEjYRLanDfJ
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hey,

Adding Patrick...

On Mon, Feb 05, 2024 at 03:39:33PM +0800, Gary Lin wrote:
> GIT repo for v9: https://github.com/lcp/grub2/tree/tpm2-unlock-v9
>
> This patch series is based on "Automatic TPM Disk Unlock"(*1) posted by
> Hernan Gatta to introduce the key protector framework and TPM2 stack
> to GRUB2, and this could be a useful feature for the systems to
> implement full disk encryption.

Sadly this patch set have many issues...

The git complains in the following way...

  Applying: asn1_test: test module for libtasn1
  .git/rebase-apply/patch:1374: new blank line at EOF.
  warning: 1 line adds whitespace errors.
  Applying: libtasn1: Add the documentation
  .git/rebase-apply/patch:90: trailing whitespace.
  .git/rebase-apply/patch:92: trailing whitespace.
  .git/rebase-apply/patch:99: trailing whitespace.
  .git/rebase-apply/patch:102: trailing whitespace.
  .git/rebase-apply/patch:108: trailing whitespace.
  warning: squelched 80 whitespace errors
  warning: 85 lines add whitespace errors.

The developers manual does not build due to following errors...

  grub-dev.texi:616: misplaced {
  grub-dev.texi:616: misplaced }
  grub-dev.texi:617: misplaced {
  grub-dev.texi:617: misplaced }
  grub-dev.texi:580: warning: node `libtasn1' is next for `minilzo' in sectioning but not in menu
  grub-dev.texi:599: warning: unreferenced node `libtasn1'
  grub-dev.texi:599: warning: node `minilzo' is prev for `libtasn1' in sectioning but not in menu
  grub-dev.texi:599: warning: node `Updating External Code' is up for `libtasn1' in sectioning but not in menu
  grub-dev.texi:499: node `Updating External Code' lacks menu item for `libtasn1' despite being its Up target

And I have attached the Coverity report. All issues reported there have
to be fixed. If you cannot fix an issue you have to explain why you
cannot do that and what is potential impact on the code stability,
security, etc.

Please do not forget to check code which you add adhere to GRUB coding
style [1]. Good example is in grub-core/kern/efi/sb.c too. Of course
this requirement does not apply to the libs which you import.

Additionally, please CC patrick.colp@oracle.com next time. He is
interested in this patch set development.

Daniel

[1] https://www.gnu.org/software/grub/manual/grub-dev/grub-dev.html#Coding-style

--nHOYFHEjYRLanDfJ
Content-Type: text/plain; charset=us-ascii
Content-Disposition: attachment; filename="coverity.txt"

Hi,

Please find the latest report on new defect(s) introduced to GRUB found with Coverity Scan.

15 new defect(s) introduced to GRUB found with Coverity Scan.


New defect(s) Reported-by: Coverity Scan
Showing 15 of 15 defect(s)


** CID 435775:  Resource leaks  (RESOURCE_LEAK)
/util/grub-protect.c: 982 in grub_protect_tpm2_add()


________________________________________________________________________________________________________
*** CID 435775:  Resource leaks  (RESOURCE_LEAK)
/util/grub-protect.c: 982 in grub_protect_tpm2_add()
976     
977       if (key_size > TPM_MAX_SYM_DATA)
978       {
979         fprintf (stderr,
980     	     _("Input key is too long, maximum allowed size is %u bytes.\n"),
981     	     TPM_MAX_SYM_DATA);
>>>     CID 435775:  Resource leaks  (RESOURCE_LEAK)
>>>     Variable "key" going out of scope leaks the storage it points to.
982         return GRUB_ERR_OUT_OF_RANGE;
983       }
984     
985       err = grub_protect_tpm2_get_srk (args, &srk);
986       if (err != GRUB_ERR_NONE)
987         goto exit2;

** CID 435774:  Integer handling issues  (CONSTANT_EXPRESSION_RESULT)
/grub-core/lib/libtasn1/lib/decoding.c: 481 in asn1_get_object_id_der()


________________________________________________________________________________________________________
*** CID 435774:  Integer handling issues  (CONSTANT_EXPRESSION_RESULT)
/grub-core/lib/libtasn1/lib/decoding.c: 481 in asn1_get_object_id_der()
475            */
476           if (leading != 0 && der[len_len + k] == 0x80)
477     	return ASN1_DER_ERROR;
478           leading = 0;
479     
480           /* check for wrap around */
>>>     CID 435774:  Integer handling issues  (CONSTANT_EXPRESSION_RESULT)
>>>     "val < ((((1 ? 0 : val) - 1 < 0) ? ~((((1 ? 0 : val) + 1 << 62UL /* sizeof (+val) * 8 - 2 */) - 1) * 2 + 1) : ((1 ? 0 : val) + 0)) >> 7)" is always false regardless of the values of its operands. This occurs as the second operand of "?:".
481           if (INT_LEFT_SHIFT_OVERFLOW (val, 7))
482     	return ASN1_DER_ERROR;
483     
484           val = val << 7;
485           val |= der[len_len + k] & 0x7F;
486     

** CID 435773:  Integer handling issues  (NO_EFFECT)
/grub-core/lib/libtasn1/lib/decoding.c: 439 in asn1_get_object_id_der()


________________________________________________________________________________________________________
*** CID 435773:  Integer handling issues  (NO_EFFECT)
/grub-core/lib/libtasn1/lib/decoding.c: 439 in asn1_get_object_id_der()
433         return ASN1_DER_ERROR;
434     
435       val0 = 0;
436     
437       for (k = 0; k < len; k++)
438         {
>>>     CID 435773:  Integer handling issues  (NO_EFFECT)
>>>     This less-than-zero comparison of an unsigned value is never true. "(1 ? 0UL : val0) - 1UL < 0UL".
439           if (INT_LEFT_SHIFT_OVERFLOW (val0, 7))
440     	return ASN1_DER_ERROR;
441     
442           val0 <<= 7;
443           val0 |= der[len_len + k] & 0x7F;
444           if (!(der[len_len + k] & 0x80))

** CID 435772:  Integer handling issues  (NO_EFFECT)
/grub-core/lib/libtasn1/lib/decoding.c: 204 in asn1_get_tag_der()


________________________________________________________________________________________________________
*** CID 435772:  Integer handling issues  (NO_EFFECT)
/grub-core/lib/libtasn1/lib/decoding.c: 204 in asn1_get_tag_der()
198           /* Long form */
199           punt = 1;
200           ris = 0;
201           while (punt < der_len && der[punt] & 128)
202     	{
203     
>>>     CID 435772:  Integer handling issues  (NO_EFFECT)
>>>     This less-than-zero comparison of an unsigned value is never true. "(1 ? 0U : ((1 ? 0U : ris) + 128U)) - 1U < 0U".
204     	  if (INT_MULTIPLY_OVERFLOW (ris, 128))
205     	    return ASN1_DER_ERROR;
206     	  ris *= 128;
207     
208     	  if (INT_ADD_OVERFLOW (ris, ((unsigned) (der[punt] & 0x7F))))
209     	    return ASN1_DER_ERROR;

** CID 435771:    (RESOURCE_LEAK)
/util/grub-protect.c: 982 in grub_protect_tpm2_add()
/util/grub-protect.c: 971 in grub_protect_tpm2_add()
/util/grub-protect.c: 1027 in grub_protect_tpm2_add()


________________________________________________________________________________________________________
*** CID 435771:    (RESOURCE_LEAK)
/util/grub-protect.c: 982 in grub_protect_tpm2_add()
976     
977       if (key_size > TPM_MAX_SYM_DATA)
978       {
979         fprintf (stderr,
980     	     _("Input key is too long, maximum allowed size is %u bytes.\n"),
981     	     TPM_MAX_SYM_DATA);
>>>     CID 435771:    (RESOURCE_LEAK)
>>>     Variable "grub_drive" going out of scope leaks the storage it points to.
982         return GRUB_ERR_OUT_OF_RANGE;
983       }
984     
985       err = grub_protect_tpm2_get_srk (args, &srk);
986       if (err != GRUB_ERR_NONE)
987         goto exit2;
/util/grub-protect.c: 971 in grub_protect_tpm2_add()
965       char *grub_drive = NULL;
966     
967       grub_protect_get_grub_drive_for_file (args->tpm2_outfile, &grub_drive);
968     
969       err = grub_protect_tpm2_open_device (args->tpm2_device);
970       if (err != GRUB_ERR_NONE)
>>>     CID 435771:    (RESOURCE_LEAK)
>>>     Variable "grub_drive" going out of scope leaks the storage it points to.
971         return err;
972     
973       err = grub_protect_read_file (args->tpm2_keyfile, (void **)&key, &key_size);
974       if (err != GRUB_ERR_NONE)
975         goto exit1;
976     
/util/grub-protect.c: 1027 in grub_protect_tpm2_add()
1021     exit2:
1022       grub_free (key);
1023     
1024     exit1:
1025       grub_protect_tpm2_close_device ();
1026     
>>>     CID 435771:    (RESOURCE_LEAK)
>>>     Variable "grub_drive" going out of scope leaks the storage it points to.
1027       return err;
1028     }
1029     
1030     static grub_err_t
1031     grub_protect_tpm2_remove (struct grub_protect_args *args)
1032     {

** CID 435770:  Insecure data handling  (TAINTED_SCALAR)
/grub-core/tpm2/mu.c: 564 in grub_tpm2_mu_TPM2B_Unmarshal()


________________________________________________________________________________________________________
*** CID 435770:  Insecure data handling  (TAINTED_SCALAR)
/grub-core/tpm2/mu.c: 564 in grub_tpm2_mu_TPM2B_Unmarshal()
558     void
559     grub_tpm2_mu_TPM2B_Unmarshal (grub_tpm2_buffer_t buffer,
560     			      TPM2B* p)
561     {
562       grub_tpm2_buffer_unpack_u16 (buffer, &p->size);
563     
>>>     CID 435770:  Insecure data handling  (TAINTED_SCALAR)
>>>     Using tainted variable "p->size" as a loop boundary.
564       for (grub_uint16_t i = 0; i < p->size; i++)
565         grub_tpm2_buffer_unpack_u8 (buffer, &p->buffer[i]);
566     }
567     
568     void
569     grub_tpm2_mu_TPMS_AUTH_RESPONSE_Unmarshal (grub_tpm2_buffer_t buffer,

** CID 435769:  Null pointer dereferences  (FORWARD_NULL)


________________________________________________________________________________________________________
*** CID 435769:  Null pointer dereferences  (FORWARD_NULL)
/grub-core/tpm2/module.c: 222 in grub_tpm2_protector_srk_read_file()
216       *buffer = read_buffer;
217       *buffer_size = file_size;
218     
219       err = GRUB_ERR_NONE;
220     
221     error:
>>>     CID 435769:  Null pointer dereferences  (FORWARD_NULL)
>>>     Passing null pointer "file" to "grub_file_close", which dereferences it.
222       grub_file_close (file);
223     
224       return err;
225     }
226     
227     static grub_err_t

** CID 435768:    (CONSTANT_EXPRESSION_RESULT)
/grub-core/lib/libtasn1/lib/decoding.c: 204 in asn1_get_tag_der()
/grub-core/lib/libtasn1/lib/decoding.c: 217 in asn1_get_tag_der()


________________________________________________________________________________________________________
*** CID 435768:    (CONSTANT_EXPRESSION_RESULT)
/grub-core/lib/libtasn1/lib/decoding.c: 204 in asn1_get_tag_der()
198           /* Long form */
199           punt = 1;
200           ris = 0;
201           while (punt < der_len && der[punt] & 128)
202     	{
203     
>>>     CID 435768:    (CONSTANT_EXPRESSION_RESULT)
>>>     "ris < (((1 ? 0 : ((1 ? 0 : ris) + 128)) - 1 < 0) ? ~((((1 ? 0 : ((1 ? 0 : ris) + 128)) + 1 << 30UL /* sizeof (+((1 ? 0 : ris) + 128)) * 8 - 2 */) - 1) * 2 + 1) : ((1 ? 0 : ((1 ? 0 : ris) + 128)) + 0)) / 128" is always false regardless of the values of its operands. This occurs as the second operand of "?:".
204     	  if (INT_MULTIPLY_OVERFLOW (ris, 128))
205     	    return ASN1_DER_ERROR;
206     	  ris *= 128;
207     
208     	  if (INT_ADD_OVERFLOW (ris, ((unsigned) (der[punt] & 0x7F))))
209     	    return ASN1_DER_ERROR;
/grub-core/lib/libtasn1/lib/decoding.c: 217 in asn1_get_tag_der()
211     	  punt++;
212     	}
213     
214           if (punt >= der_len)
215     	return ASN1_DER_ERROR;
216     
>>>     CID 435768:    (CONSTANT_EXPRESSION_RESULT)
>>>     "ris < (((1 ? 0 : ((1 ? 0 : ris) + 128)) - 1 < 0) ? ~((((1 ? 0 : ((1 ? 0 : ris) + 128)) + 1 << 30UL /* sizeof (+((1 ? 0 : ris) + 128)) * 8 - 2 */) - 1) * 2 + 1) : ((1 ? 0 : ((1 ? 0 : ris) + 128)) + 0)) / 128" is always false regardless of the values of its operands. This occurs as the second operand of "?:".
217           if (INT_MULTIPLY_OVERFLOW (ris, 128))
218     	return ASN1_DER_ERROR;
219           ris *= 128;
220     
221           if (INT_ADD_OVERFLOW (ris, ((unsigned) (der[punt] & 0x7F))))
222     	return ASN1_DER_ERROR;

** CID 435767:  Insecure data handling  (TAINTED_SCALAR)


________________________________________________________________________________________________________
*** CID 435767:  Insecure data handling  (TAINTED_SCALAR)
/grub-core/tpm2/mu.c: 974 in grub_tpm2_mu_TPML_DIGEST_Unmarshal()
968     grub_tpm2_mu_TPML_DIGEST_Unmarshal (grub_tpm2_buffer_t buf,
969     				    TPML_DIGEST* digest)
970     {
971       grub_tpm2_buffer_unpack_u32 (buf, &digest->count);
972     
973       for (grub_uint32_t i = 0; i < digest->count; i++)
>>>     CID 435767:  Insecure data handling  (TAINTED_SCALAR)
>>>     Passing tainted expression "digest->digests[i]->size" to "grub_tpm2_mu_TPM2B_DIGEST_Unmarshal", which uses it as a loop boundary.
974         grub_tpm2_mu_TPM2B_DIGEST_Unmarshal (buf, &digest->digests[i]);
975     }
976     
977     void
978     grub_tpm2_mu_TPMS_SIGNATURE_RSA_Unmarshal (grub_tpm2_buffer_t buffer,
979                                                TPMS_SIGNATURE_RSA *rsa)

** CID 435766:  Memory - corruptions  (OVERRUN)


________________________________________________________________________________________________________
*** CID 435766:  Memory - corruptions  (OVERRUN)
/grub-core/lib/libtasn1/lib/decoding.c: 1204 in asn1_der_decoding2()
1198     		}
1199     
1200     	      DECR_LEN (ider_len, len2);
1201     
1202     	      tlen = strlen (temp);
1203     	      if (tlen > 0)
>>>     CID 435766:  Memory - corruptions  (OVERRUN)
>>>     Allocating insufficient memory for the terminating null of the string.
1204     		_asn1_set_value (p, temp, tlen);
1205     
1206     	      counter += len2;
1207     	      move = RIGHT;
1208     	      break;
1209     	    case ASN1_ETYPE_OCTET_STRING:

** CID 435765:  Integer handling issues  (CONSTANT_EXPRESSION_RESULT)
/grub-core/lib/libtasn1/lib/decoding.c: 439 in asn1_get_object_id_der()


________________________________________________________________________________________________________
*** CID 435765:  Integer handling issues  (CONSTANT_EXPRESSION_RESULT)
/grub-core/lib/libtasn1/lib/decoding.c: 439 in asn1_get_object_id_der()
433         return ASN1_DER_ERROR;
434     
435       val0 = 0;
436     
437       for (k = 0; k < len; k++)
438         {
>>>     CID 435765:  Integer handling issues  (CONSTANT_EXPRESSION_RESULT)
>>>     "val0 < ((((1 ? 0 : val0) - 1 < 0) ? ~((((1 ? 0 : val0) + 1 << 62UL /* sizeof (+val0) * 8 - 2 */) - 1) * 2 + 1) : ((1 ? 0 : val0) + 0)) >> 7)" is always false regardless of the values of its operands. This occurs as the second operand of "?:".
439           if (INT_LEFT_SHIFT_OVERFLOW (val0, 7))
440     	return ASN1_DER_ERROR;
441     
442           val0 <<= 7;
443           val0 |= der[len_len + k] & 0x7F;
444           if (!(der[len_len + k] & 0x80))

** CID 435764:  Integer handling issues  (NO_EFFECT)
/grub-core/lib/libtasn1/lib/decoding.c: 137 in asn1_get_length_der()


________________________________________________________________________________________________________
*** CID 435764:  Integer handling issues  (NO_EFFECT)
/grub-core/lib/libtasn1/lib/decoding.c: 137 in asn1_get_length_der()
131           punt = 1;
132           if (k)
133     	{			/* definite length method */
134     	  ans = 0;
135     	  while (punt <= k && punt < der_len)
136     	    {
>>>     CID 435764:  Integer handling issues  (NO_EFFECT)
>>>     This less-than-zero comparison of an unsigned value is never true. "(1 ? 0U : ((1 ? 0U : ans) + 256U)) - 1U < 0U".
137     	      if (INT_MULTIPLY_OVERFLOW (ans, 256))
138     		return -2;
139     	      ans *= 256;
140     
141     	      if (INT_ADD_OVERFLOW (ans, ((unsigned) der[punt])))
142     		return -2;

** CID 435763:  Integer handling issues  (CONSTANT_EXPRESSION_RESULT)
/grub-core/lib/libtasn1/lib/decoding.c: 137 in asn1_get_length_der()


________________________________________________________________________________________________________
*** CID 435763:  Integer handling issues  (CONSTANT_EXPRESSION_RESULT)
/grub-core/lib/libtasn1/lib/decoding.c: 137 in asn1_get_length_der()
131           punt = 1;
132           if (k)
133     	{			/* definite length method */
134     	  ans = 0;
135     	  while (punt <= k && punt < der_len)
136     	    {
>>>     CID 435763:  Integer handling issues  (CONSTANT_EXPRESSION_RESULT)
>>>     "ans < (((1 ? 0 : ((1 ? 0 : ans) + 256)) - 1 < 0) ? ~((((1 ? 0 : ((1 ? 0 : ans) + 256)) + 1 << 30UL /* sizeof (+((1 ? 0 : ans) + 256)) * 8 - 2 */) - 1) * 2 + 1) : ((1 ? 0 : ((1 ? 0 : ans) + 256)) + 0)) / 256" is always false regardless of the values of its operands. This occurs as the second operand of "?:".
137     	      if (INT_MULTIPLY_OVERFLOW (ans, 256))
138     		return -2;
139     	      ans *= 256;
140     
141     	      if (INT_ADD_OVERFLOW (ans, ((unsigned) der[punt])))
142     		return -2;

** CID 435762:  Memory - corruptions  (OVERRUN)
/grub-core/lib/libtasn1/lib/coding.c: 152 in _asn1_tag_der()


________________________________________________________________________________________________________
*** CID 435762:  Memory - corruptions  (OVERRUN)
/grub-core/lib/libtasn1/lib/coding.c: 152 in _asn1_tag_der()
146     	  if (k > ASN1_MAX_TAG_SIZE - 1)
147     	    break;		/* will not encode larger tags */
148     	}
149           *ans_len = k + 1;
150           while (k--)
151     	ans[*ans_len - 1 - k] = temp[k] + 128;
>>>     CID 435762:  Memory - corruptions  (OVERRUN)
>>>     Overrunning array of 4 bytes at byte offset 4 by dereferencing pointer "ans + (*ans_len - 1)".
152           ans[*ans_len - 1] -= 128;
153         }
154     }
155     
156     /**
157      * asn1_octet_der:

** CID 435761:  Integer handling issues  (NEGATIVE_RETURNS)


________________________________________________________________________________________________________
*** CID 435761:  Integer handling issues  (NEGATIVE_RETURNS)
/util/grub-protect.c: 260 in grub_protect_read_file()
254            err = GRUB_ERR_FILE_READ_ERROR;
255            goto exit1;
256         }
257     
258       rewind (f);
259     
>>>     CID 435761:  Integer handling issues  (NEGATIVE_RETURNS)
>>>     "len" is passed to a parameter that cannot be negative.
260       buf = grub_malloc (len);
261       if (buf == NULL)
262         {
263            err = GRUB_ERR_OUT_OF_MEMORY;
264            goto exit1;
265         }


________________________________________________________________________________________________________
To view the defects in Coverity Scan visit, https://u15810271.ct.sendgrid.net/ls/click?upn=HRESupC-2F2Czv4BOaCWWCy7my0P0qcxCbhZ31OYv50yrkVfgDS2kXmgKKqI9QA-2BVNoKK9q7SFpWGd3m11cukzsw-3D-3DHheQ_pqn7nzZAiyf0hBS-2Bvrr6KCOYHbMcAEkU4V1pyJ3pOgs3pZi4ADKvKcb1upZ6ha0yK6rBruvdhfB2bMQUK0oTfB-2BmmO7FWTlT8Q5-2BK-2FhLtvLedURDxKrS-2F-2Fu4NC-2FvDExIZEGC5875AQV99KngzPjcntrJ9pI7881eNQK6iUKSF8c8EVFpPotSz8Gdch4PkS4ifsHhJXRzb9tKRTpiDXPV3A-3D-3D

  To manage Coverity Scan email notifications for "dkiper@net-space.pl", click https://u15810271.ct.sendgrid.net/ls/click?upn=HRESupC-2F2Czv4BOaCWWCy7my0P0qcxCbhZ31OYv50yped04pjJnmXOsUBtKYNIXxaL5v6wpPWFsnxwMNLnBswWpckve7onnQrbVzEOkeh9Xj7WV2EPa18sBXMRAENqUVq6r9iyHPR1kC40r-2F2raBCBdK3ZqYVQCFAD4uZPmTSzA-3D-za2_pqn7nzZAiyf0hBS-2Bvrr6KCOYHbMcAEkU4V1pyJ3pOgs3pZi4ADKvKcb1upZ6ha0yemkjYC26UmaxrZoePKKFgIJtj0eah3FtFeSTXcGscF-2FK-2BIKRBDpumaA31JWJVTNFjO4VU9bQuKiYkGvXD3gO7fIzDQbTR7-2BPp8EcxE7go0X9ZqODMbiGnyEH-2B-2Bl58uCmUGTa0JXtHEUpUXG-2FlgqaUg-3D-3D


--nHOYFHEjYRLanDfJ
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--nHOYFHEjYRLanDfJ--

