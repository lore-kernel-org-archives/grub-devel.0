Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 98263C04FFE
	for <grub-devel@archiver.kernel.org>; Wed,  8 May 2024 15:07:57 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1s4itN-0005PR-MD; Wed, 08 May 2024 11:07:37 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1s4itD-0005O0-Mq
 for grub-devel@gnu.org; Wed, 08 May 2024 11:07:32 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1s4itA-0006ld-Na
 for grub-devel@gnu.org; Wed, 08 May 2024 11:07:27 -0400
Received: from pps.filterd (m0246631.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 448CNu5X025366; Wed, 8 May 2024 15:07:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : content-type : in-reply-to :
 mime-version; s=corp-2023-11-20;
 bh=lZBPA3lm2PBcHOnamgjplgakMWqH0oDi2lXK0wPIKy4=;
 b=Es941AnHxK9lImlMyS9PshNsJzbAZThXuAHUamYUmpWFLNKZqLbU1FIi1VkEmZ8tCuOb
 gBO/OIsALMcQgDdK5daqVI4z7gHriQvmZk+YHSnFZrwIxA72FpESaJncpjxBgt/Oktlw
 ZPD81o6+bOBFS22gqvpw4quSzC0RH9PWMovyVLF5Fy3+UJlrCkzGTLLFhI7Q3AN5rilP
 dub2BoczXPpXtnnx830P/KecOQFuKOy9lACMd7qLCAKih96VDQDNZLO9kNm/bNs0HbUj
 NBkFBBiUpe+Wu8xPIerkIRy35JOubZlVMOvhJl397vBnrIsQAUWtSqufMt60qv68i4oY WA== 
Received: from phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta01.appoci.oracle.com [138.1.114.2])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3xysfvj2wv-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 08 May 2024 15:07:13 +0000
Received: from pps.filterd
 (phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (8.17.1.19/8.17.1.19)
 with ESMTP id 448ENZgt031112; Wed, 8 May 2024 15:07:12 GMT
Received: from nam02-dm3-obe.outbound.protection.outlook.com
 (mail-dm3nam02lp2040.outbound.protection.outlook.com [104.47.56.40])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 3xysfhwwx2-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 08 May 2024 15:07:12 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=Ze0xIA+NT7OL+ako4OcUZwfUKCyNcHyInpTiFkV5RFMgWkw9SjCZPXGLNNHLdZeNiuKrBt12X65vu1x8KASnNtlDqc9e2lAJV0ghXEXLbBKfWOjwKhqHwn/j6NuC0D4bC9nl3XBEqqwqRqeHVb9xAukadC4OuOR75aV34yHbtPv2rxz9WJoBMLL+mVqqr1SpZzqJUmHP2UaniENg7ZYJYlrEvSWraRn8FZxkQyrk5MZx7/HZ37ZOHffGuIen9PSwK72b1jdyKYj4bOx7TkTxQvfVwOnQTCIfs69TVyO7ILmRBE1Iom8CJ6VlC7wbYHJyI0IMYg9gDZ2HpJ+vjfDmLg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lZBPA3lm2PBcHOnamgjplgakMWqH0oDi2lXK0wPIKy4=;
 b=afFOoVhR9Lz9PIYmiWRBqJrw9JP5ONvUdKeNGHIRspC6IndTOZ+rP8RW5YsNcaZIKo6lh/oMIjOU3+pLSS90B2LrSnQuJKUHwagfmw25t+JLaza8kHbQJMqUE576tr2eVL8nPE95ga9psGP5vzJjIjvqxf9KOf3t5JPZ4A/b557KShBBsis1PfjmeQZ8EnULrxidy7ZGhIlSpXmv3A8rU8v3BrrK1RciHbGyPYc+PhrnMdmcML9Yc3pssDWT+G/dQVW7B7LaeEiB6VZSBBDkmoxeFv22TCj/a+d1q8Gcii67aWu+/4YHJ4fLFDGv+/Gw/ENdh9yv/ugKdInR479xJA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lZBPA3lm2PBcHOnamgjplgakMWqH0oDi2lXK0wPIKy4=;
 b=YmlyWgfI11Uzys5ev3md9xmF2RDDDDZmRwoBgZfIhacgQGHq+y8Q5+scEpxMxKRvwkgGXFRNtSKBOum2Ezu+p/anrox37XOrGyh89OGby/OE0s9xMjgIRuBcXZnlpNVwFz3irvKt3j1QstWmF5HA8YugLeapsKonnDrRiL4+0Nc=
Received: from LV8PR10MB7920.namprd10.prod.outlook.com (2603:10b6:408:1fd::10)
 by CYYPR10MB7571.namprd10.prod.outlook.com (2603:10b6:930:cb::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.7544.46; Wed, 8 May
 2024 15:07:09 +0000
Received: from LV8PR10MB7920.namprd10.prod.outlook.com
 ([fe80::46e1:5367:3b8f:f3f1]) by LV8PR10MB7920.namprd10.prod.outlook.com
 ([fe80::46e1:5367:3b8f:f3f1%6]) with mapi id 15.20.7544.045; Wed, 8 May 2024
 15:07:09 +0000
Date: Wed, 8 May 2024 17:07:03 +0200
To: Forest <forestix@nom.one>
Subject: Re: [PATCH v5] cryptodisk: allow user to retry failed passphrase
Message-ID: <ZjuVF8aqEZcnKbyY@tomti.i.net-space.pl>
References: <lnri3jlf7o577f0p3kug5idnjeoiqqpvp9@sonic.net>
Content-Disposition: inline
In-Reply-To: <lnri3jlf7o577f0p3kug5idnjeoiqqpvp9@sonic.net>
X-ClientProxiedBy: WA1P291CA0003.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:19::6) To LV8PR10MB7920.namprd10.prod.outlook.com
 (2603:10b6:408:1fd::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8PR10MB7920:EE_|CYYPR10MB7571:EE_
X-MS-Office365-Filtering-Correlation-Id: be963765-fe2e-4afe-51f5-08dc6f708858
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230031|1800799015|366007|376005;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?FAGtELo6p4MHjwVveznk47XA4l/3Kl9VgS52m0goQPHRqjGueSOCHZ1enFRI?=
 =?us-ascii?Q?t8X7paTtujAgJKPmojzWkIpT2E4JOH5GwXwTfWNGvNNFzd8xRujabrmk2u+b?=
 =?us-ascii?Q?Kh9ZihCALPcgkmY0Izb33zBEH4pYvbJzhv76E7fo3EAWD7FpTZlrlhzVPi4k?=
 =?us-ascii?Q?LWwOO6EsRGrUDeUsXckxom25XeBOTaIKImr2SW48IXYkuzTz7AFNxc3dxYPJ?=
 =?us-ascii?Q?E2JnlY0vGsTH49mX0TgqM6XEWnEndmyQJuXChRlzcug+R2/KDN0ROOlhUo4A?=
 =?us-ascii?Q?YdkwcT8970gUli08ySYgv0196JJEkaeHTaUG2ydgBRqm8Vb8JXldfCP7hp7S?=
 =?us-ascii?Q?ePkMmVuhstcH4sAlKQSNqQlmF5Oq6m+s9GI3jhVfdrVE53jT7EWdLJyVFucP?=
 =?us-ascii?Q?0qurUc/1rCewPo+mzy4LspxekiTElk+7UDLMZhf3m1BNinDWGuKDPEIj10az?=
 =?us-ascii?Q?QEKzwuJGS+Vl2kJYFyZTfInzCTYbuW9NPxX+8OPewqG0JY7ouleErYNzJYPv?=
 =?us-ascii?Q?0Z6GX+jq2b7qWmc+1cSvK+r7IfpPtnqAAjMddqgGrUtlpOJWlUhd4STjAZyo?=
 =?us-ascii?Q?xZ/rAjEHQxjRxhCl30+3cis71vVXih1w+4/+weWgSXLgCe0OL0DXrRIw0FXk?=
 =?us-ascii?Q?zOB4kFGyhj9e2xQOkxPl0zN83BNMXjKUY2FLRpOP6KmbLhfqePjxTSU3j2S/?=
 =?us-ascii?Q?eg21V4RziI82/1TuK1V+je9nOdpC4nV0zaQI9TsEril6zcPaoOKVUqbhh82O?=
 =?us-ascii?Q?HgXTPgGO2069crFU/JNfn85UB8L7zyYalKZq0ECDmJSi5vVqxFLzEGTC8zT0?=
 =?us-ascii?Q?9VYpLVDKUhrLgrMCKkF0QGgvCyNIV07RQ61+pPlHCkCIi03qEl9MPUzpvd+u?=
 =?us-ascii?Q?VQP5ZZ6j4uklFsGxoBw+7rLbSodfTgX84lauU3VgdVVF9RHXaj5uUrwom7mR?=
 =?us-ascii?Q?elfv1OS3bJmDfzDM5c7XBhJQfp2l7My49gQgFjuxkXCrSWKl9dGjrKneqamy?=
 =?us-ascii?Q?IJj1KKpln200TK3D7ncmsCg+pSq3V54PP9839lnzsHXsq54dZg4srRE+JTm7?=
 =?us-ascii?Q?sL+learCIi9eDbvMR7011HiHx6dE7JUVTEULPfGA07+bZLi7v+mfnLWDo8X3?=
 =?us-ascii?Q?F3/mcqdGMDIQi7SCm+3uwhlA2ylLQLTInKXFNvocba4Vy6yjJaywAadDkTv6?=
 =?us-ascii?Q?3m+Z0AWHrfxzQvRaRt0vOJ4N21JmmgQ6qBy5V+BMlBHZTCMb7c5j9Swk/1Kh?=
 =?us-ascii?Q?W6jFNnpLdv3LxwQ1H+uzKwXW/y0LvPC/MIab0MXFTg=3D=3D?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV8PR10MB7920.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230031)(1800799015)(366007)(376005); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?109MrPnknkkS9AAyvzJXVq06Cp1PWDLngPnRxCe2KVo4o7af/AojyF7+xvTZ?=
 =?us-ascii?Q?aZa1ALZs3gexOzoClNsnAnFvbxHgqkqJDPmli3bUQHwIIOIu90Q4wvTAU3wr?=
 =?us-ascii?Q?p9yVPB/nrpWiQJa9D20XkGWwsyLf8x55MNCkm+c829ssX7P3VMbCO6bAccxL?=
 =?us-ascii?Q?mXN+BR2ADIoKJHrXVPtD4HI1NQx4Kb3VE9aNi04C4Nxes4xoEtPGqsic/SBg?=
 =?us-ascii?Q?kh4rsu9j24z3YnIlupTjeY3Aq5urLLVc58Rxv+0VEpqTbImpXhnovoO0yqu/?=
 =?us-ascii?Q?4fLUqU2jKiXiDzQAbGNXEYQTkQGrp9VPWgt+ftvx2gN7DU/21k7ndAUeHFc4?=
 =?us-ascii?Q?aRbwYiWPpGuWi3ouNug8WMocVjR5/h0rODHbSEGvz2/tAzEh2ivuKbpzUO4O?=
 =?us-ascii?Q?agCnpPDLLUOgANLzSQW5advUUGvisRte9ux6qyWVjQC0rJsZSZf4xTDrg18F?=
 =?us-ascii?Q?gEBVcRF95DJ4IoCARpOCQpqBdfJy5nquSmWf2YASIgM3qL1HgXd/IPR+/OJB?=
 =?us-ascii?Q?2NWeoCxqoUJNLCt9sp/8vSLYoUeMyFhExwcy4sRJ1i+nzLwv7j31DyWnvSEY?=
 =?us-ascii?Q?eEtpLKQHk6jE7huFgPIBJxQH21aNTC1URPpIQVvFmXDUFsqmY6O98sZVTrlT?=
 =?us-ascii?Q?DWH/gqCZdY1s2ij4iQcRBlUJc5MxAdAjahwbOraGHz5FwR4P+OApRz9BzPyI?=
 =?us-ascii?Q?A+mRWfBH+i/IvYDG9pw9cm3o7XAWP9ZImltIJFQ4/6Pm9HhEvGZGuwTw2eAq?=
 =?us-ascii?Q?a0kXIKdR0dsJubOlV+/JNG3DVqIKEMmytZqaHrzNmAnUVYOvnRU/AbSMHw+p?=
 =?us-ascii?Q?8+NH0cjrD4HjV6B1jcgp75hMKa4C78otDIUZYAm6xT9W3YmkRejPWRgnBQP9?=
 =?us-ascii?Q?k7g0rV5OvE606tyKakeqexPkeiS9H20PUTsmiwKUa0OGX7pKR+Qzc+tCgXt8?=
 =?us-ascii?Q?RbgZ+SDyrc2z0ajel9jTORmIO+1CEgoz0YSzYwWbaMwLXFmO/cNaZeuDZgaJ?=
 =?us-ascii?Q?sE2OP7te9thVwafzhs+pToR8Z8BhVzGvYqns3fjd0HvMjvWe5GKqwQg8JwbY?=
 =?us-ascii?Q?/Ggt6zsqPD0eO2KZN/5YtfGBiMZbCPYCES1JjFPQWGpcTQqxeS+nq7NGWE6O?=
 =?us-ascii?Q?E9Z3XiNpXkktGwKvb0vUKzNAE/IyhQuQ+1GZqxyLNVVFRll067qzrLquhD84?=
 =?us-ascii?Q?V6UGWV5XDcb9dz+6dnyPKsDiVprXRE5k9cRu6nB1L+z51NS9uX/ZoDuvJogh?=
 =?us-ascii?Q?F3ifrL2Jqdqn4RQeeCS4BWBepQ+CbFIUM8Rs5Rv8aumD5QINgOzeZJS3j7HZ?=
 =?us-ascii?Q?eHXh4PRhSbarcORrspC2RTL25e8WBByUT093RMRylTzcpaLUuihBV8Szd0Ps?=
 =?us-ascii?Q?qdZ0+6J5NPuI/cpBq2V4ZMdttTlvzFKL+pwkU/wP486Q6tnqLsEa9jP5CQIu?=
 =?us-ascii?Q?5TtDEeqahbFBtVbao/Yw2/SjL/RAURAnj1pFcabJ5A8T2u+ejg861TSA+cx5?=
 =?us-ascii?Q?RbtzPaIhDpK97h9yFu40Ip1UhhxnbH+/+r/CbAapK154mSCUZ87NJNJfqaXn?=
 =?us-ascii?Q?mAlYbyAjAbF30K/zqqyM+mFjsdlRJgWWDcBgNBN3?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: W+P2KtOr4nJ4t0pi3augnh4V+lm5HOQdIcLZXdyD/zCtoR359DMF/Yzov8Kiv4dpuMGbNWnaX8ODhP+4hH1/kUcPUocUX1mSIggCFjrI3VGyWH8MWqNh86BAjbk7Aih4arewogn5her8uGh+nQ+OIHhgALfMXHEQXztza+1133sSppV5eIEmJ76glwj8B2VMOO+j5MGiv2xFm5sIfLqKVTVKP0g/Both0qvSEpUXfkW8VH4OYpsFjinTRhRqmI8DyP+yeCGEqGEH+XhUywxX3Wvc2KLrE0wEBu3pb0OesJUr5eHzx9YjaBAuPQ7P44q8AW4XUjftLeFtRbb/eVeAec0toeQtIEHf3yHeeBwBaL+DazM+0DSgKNBaOB359loOC1NdDsk7Sl79gJ2ilP6+nvvGYW10i70Fw5Z1jaGVwNr2puODh4Bfy/bRMbGj40E30jr5TxnHF0rrPEtU3E6pJ1m4Yoe7ZOCpcL/Bon/ldzYBa+yMTwDdMM6MJblZ2/JizEuMrQmBsdXCFpMTJ2SmBvR9rZ9EFXdpOc/OZkhOTXcNPVE/Qvz9hn+yz4EX5+LDTZ6HAdJVdGR8ucqIdcwH1qMgjONqaaDBfi7ierOKNZo=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: be963765-fe2e-4afe-51f5-08dc6f708858
X-MS-Exchange-CrossTenant-AuthSource: LV8PR10MB7920.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 May 2024 15:07:09.5220 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 5WEpFI8qNPTQR2aLVc3Ur/1MEce0XxBY98f6fR2J9TeC9NFYY1OGzFtiHeM0rex9pdLuy+frl9k1j802fFQQkw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CYYPR10MB7571
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1039,Hydra:6.0.650,FMLib:17.11.176.26
 definitions=2024-05-08_09,2024-05-08_01,2023-05-22_02
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 bulkscore=0
 mlxlogscore=999
 adultscore=0 suspectscore=0 malwarescore=0 phishscore=0 spamscore=0
 mlxscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2405010000 definitions=main-2405080108
X-Proofpoint-ORIG-GUID: Xk0s4H2VcIZPmmm57HGEawOdeuCjXSKX
X-Proofpoint-GUID: Xk0s4H2VcIZPmmm57HGEawOdeuCjXSKX
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
Cc: Daniel Kiper <daniel.kiper@oracle.com>, grub-devel@gnu.org,
 Glenn Washburn <development@efficientek.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gTW9uLCBNYXkgMDYsIDIwMjQgYXQgMDU6MDc6MzBQTSAtMDcwMCwgRm9yZXN0IHdyb3RlOgo+
IEdpdmUgdGhlIHVzZXIgYSBjaGFuY2UgdG8gcmUtZW50ZXIgdGhlaXIgY3J5cHRvZGlzayBwYXNz
cGhyYXNlIGFmdGVyIGEgdHlwbywKPiByYXRoZXIgdGhhbiBpbW1lZGlhdGVseSBmYWlsaW5nIChh
bmQgbGlrZWx5IGR1bXBpbmcgdGhlbSBpbnRvIGEgZ3J1YiBzaGVsbCkuCj4KPiBCeSBkZWZhdWx0
LCB3ZSBhbGxvdyAzIHRyaWVzIGJlZm9yZSBnaXZpbmcgdXAuIEEgdmFsdWUgaW4gdGhlCj4gY3J5
cHRvZGlza19wYXNzcGhyYXNlX3RyaWVzIGVudmlyb25tZW50IHZhcmlhYmxlIHdpbGwgb3ZlcnJp
ZGUgdGhpcyBkZWZhdWx0Lgo+Cj4gVGhlIHVzZXIgY2FuIGdpdmUgdXAgZWFybHkgYnkgZW50ZXJp
bmcgYW4gZW1wdHkgcGFzc3BocmFzZSwganVzdCBhcyB0aGV5Cj4gY291bGQgYmVmb3JlIHRoaXMg
cGF0Y2guCj4KPiBTaWduZWQtb2ZmLWJ5OiBGb3Jlc3QgPGZvcmVzdGl4QG5vbS5vbmU+CgpSZXZp
ZXdlZC1ieTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJAb3JhY2xlLmNvbT4KCkRhbmllbAoK
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
