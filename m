Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nUDqg-0006BZ-BD
	for mharc-grub-devel@gnu.org; Tue, 15 Mar 2022 16:32:54 -0400
Received: from eggs.gnu.org ([209.51.188.92]:49668)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <darren.kenny@oracle.com>)
 id 1nUDqf-00066a-2O
 for grub-devel@gnu.org; Tue, 15 Mar 2022 16:32:53 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32]:13604)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <darren.kenny@oracle.com>)
 id 1nUDqc-0006mb-2X
 for grub-devel@gnu.org; Tue, 15 Mar 2022 16:32:52 -0400
Received: from pps.filterd (m0246629.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.16.1.2/8.16.1.2) with SMTP id 22FKTVQR024820
 for <grub-devel@gnu.org>; Tue, 15 Mar 2022 20:32:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : cc :
 subject : in-reply-to : references : date : message-id : content-type :
 mime-version; s=corp-2021-07-09;
 bh=xG8EsHtJVBCWAycTVmc13oGgRIZ3UH/kXnYHNF9rE4U=;
 b=XVR7rzcJr/uZZ9ltQdgENgRyY0aVAtg6A4/M4OfKM20gOstnTBOTA9gls2axvFq+CqO9
 aOE8bG81XO6jXHoUVxpjn6Cd9nIsPLHNDcAA7AujuyZpvMMqtxbGWit8fi/fvLOT5ZgN
 dUo9cJNU405vG3XSUMA8nC1Z5Eb1lj53pynjt2buxe+Ewox94rphvJtzu3MCGfEwhlIr
 3YP/tK3T4a5NoB6Ek0IYSqhqvReANk316uQ20u8WIwXCPSH9s0QI/urQKBP7ZCbO4uVT
 +XSu42m2m8YV9QBJywm7ir9mVkqaJr9p9EZL1zP11VBCXjFCNGie5soIzBcAbJ/hsKPv KQ== 
Received: from aserp3030.oracle.com ([141.146.126.71])
 by mx0b-00069f02.pphosted.com with ESMTP id 3et5xwm68t-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 15 Mar 2022 20:32:44 +0000
Received: from pps.filterd (aserp3030.oracle.com [127.0.0.1])
 by aserp3030.oracle.com (8.16.1.2/8.16.1.2) with SMTP id 22FKWIcu053249
 for <grub-devel@gnu.org>; Tue, 15 Mar 2022 20:32:43 GMT
Received: from nam04-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam08lp2041.outbound.protection.outlook.com [104.47.73.41])
 by aserp3030.oracle.com with ESMTP id 3et64tqwag-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 15 Mar 2022 20:32:43 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=TtGTl8NXZtE6NhEi4DJfIFyE/iYqdE1Dob96uN1KjNF0g+g/Q3Vt0jfKeDN8ywNmRZVZnEQruUAVCeajgoOQ89Wvq7tOfShfb5zNdIXmeu7tYVpV3M1EHVxfJcF451Jb3t8goBcan7UdydGSYVvu2XxhSk8FAZ/fJpzeEdYXfiBOeMJ91xv8O3qbexWVrcGYe1C69lEiEvfUVIGhWeo0AL1wQ9acVk+80+0nrxws9LNghe8ibbuHcfmii83QHwKLvTxFuR6yMit1fUGL0EFkvVmTCZey2MbjVMR2OElhl6v/HUxNDUu2EfCGd0HcvT0VFmM02W9IuVzioidh4OXrtQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xG8EsHtJVBCWAycTVmc13oGgRIZ3UH/kXnYHNF9rE4U=;
 b=f86+y+K/i4QArqU1Qyq57QkZei/xEMFAcTn/VYeOv3dWiQdeP9D9d+vkV2//qsJ1+xZUJBUOL/TUoG4g7FTuweNvD4IEdvwb9goSy+J4Ak8R6+LJWgHmYPbb1qnWhFnwJmWYbPICrdlhqQ462oyqbdJuqOzhJNJLvDoW6CU/juAleS83NTkD39dRVMo7coty8VuSYjinJtSi03NdKvsO155MTxo8HgtFnlae8VcIDc5c42X/XPC5+30uveH0ZmGPPuUs6LfpzNGpDNplPs04BehrmSKyi1dimJbdofu6tHRtfAh6b7YuqY3q9Ce/2VihfRKybATFqoizEZO+NkD9Mg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=xG8EsHtJVBCWAycTVmc13oGgRIZ3UH/kXnYHNF9rE4U=;
 b=FnHbuqKVn6IanhY56Esr4jD8vogv+UFXe2MWmnFWmN9BD1ll06liirRGNKgm7VJCnFyIdqYlt8XLfweYOhVdQeYvmALysV4/An3o18uaHDo0Ch9o4D7WvRkZxIXBo02diZKDjKsfh7//8GTWWK0yPYZU4zp+fbzET3u/p44BHpQ=
Received: from BLAPR10MB5138.namprd10.prod.outlook.com (2603:10b6:208:322::8)
 by BYAPR10MB3317.namprd10.prod.outlook.com (2603:10b6:a03:158::10)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.5061.26; Tue, 15 Mar
 2022 20:32:41 +0000
Received: from BLAPR10MB5138.namprd10.prod.outlook.com
 ([fe80::dd67:ca23:16c:36c3]) by BLAPR10MB5138.namprd10.prod.outlook.com
 ([fe80::dd67:ca23:16c:36c3%4]) with mapi id 15.20.5061.028; Tue, 15 Mar 2022
 20:32:41 +0000
From: Darren Kenny <darren.kenny@oracle.com>
To: Alec Brown <alec.r.brown@oracle.com>, grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, alec.r.brown@oracle.com
Subject: Re: [PATCH 0/7] Fix coverity uninitialized scalar variable bugs in
 grub-core
In-Reply-To: <1647375849-24164-1-git-send-email-alec.r.brown@oracle.com>
References: <1647375849-24164-1-git-send-email-alec.r.brown@oracle.com>
Date: Tue, 15 Mar 2022 20:32:28 +0000
Message-ID: <m21qz3nehv.fsf@oracle.com>
Content-Type: text/plain
X-ClientProxiedBy: DBBPR09CA0005.eurprd09.prod.outlook.com
 (2603:10a6:10:c0::17) To BLAPR10MB5138.namprd10.prod.outlook.com
 (2603:10b6:208:322::8)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 4e62dfa5-1439-4a72-69e9-08da06c2f395
X-MS-TrafficTypeDiagnostic: BYAPR10MB3317:EE_
X-Microsoft-Antispam-PRVS: <BYAPR10MB3317C0CD2338EA13623E0C3AF4109@BYAPR10MB3317.namprd10.prod.outlook.com>
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: tFzBRoXk1kWYXjKjGGkQS8pjSP56xEVLBv+c/FgOD1I2hwloaf0TC02Iahhnvkby67cwUd9M7UnaSaURBvCSGbtWPCdaJsX1umpntyncZGCo/0UR01OVwIYdcB8aeHDhv1IDta1CQKoXWuYCfu3zfHiwi45iTCdNANLDmrznqITaFzfjDgrVlxl/Itvgi65Ej5hupWvQhy2qbhWbmBRps0SSR5N/a4059p7afZpNwo6ewptRlpEnPTv6+miQA/gXjCOYETzQ86Ee/7OIvi9cU/1EIdyxzsYoXEDpk8mzqAdrOJwskylq7zGJaFN2xOO/hyqFKhNXkJrW6VhfaeRBrX4HG+OSvH+pn5H54f2sp54pv0otWnlh43AzN4lLcIjiYFLfa8leJdWEZMcbLy6QX4V7lR/Uh34rMKsIBwuPK1Cflvt4cTNT7nwn/CNMS5ePAfanyKAQw5TJK6y1q3+NLYKAldzAxiO1swEwZNSQ3cB8AXKNx24buvtc+K4sdjSeHIq5YGYao193rH9srePH67JW2b0bDVLJCRnw25B3nwYFnEWt1P03r1/sjXXhuQZxhAijonCONqzfatW7DvXcuP2VuH3+VupOC5h7Mnt0iAeQ0c6YNpfS8gh2/70IOnnP49InbWbCEEw9+LeCizRO4jC6NkUcKWoccJZ3qD/Xqn3WoUOm1vy83eGm8OlEUzgfTs/LQnYdGs52AS9elcEljQ==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BLAPR10MB5138.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230001)(366004)(6506007)(66946007)(5660300002)(508600001)(52116002)(2906002)(36756003)(8936002)(66556008)(66476007)(2616005)(38100700002)(26005)(186003)(83380400001)(316002)(8676002)(38350700002)(86362001)(44832011)(107886003)(6486002)(6666004)(4326008)(6512007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?djdbE5HX+lepi56CP7KRDGSBYnv6WOuCU32vWPR13Lxjmj1qE/RfXrv2CIYX?=
 =?us-ascii?Q?afPrCf2jUbt9Lt8sIfNXTJwu7F0MvwHvEdyEKwRgkjrixLbthEO6igtpLhxs?=
 =?us-ascii?Q?rtOOe1ZNVYpemY25ZubhiElcxi1MxH0DOSy42wmMc0/qkM2dwRCknSpbQB/U?=
 =?us-ascii?Q?OAXC4uT6GCsiXqydqluIF4CMJ+o/gCbPk6V5uxjR+Bja0FT/sNKZ9d061h7z?=
 =?us-ascii?Q?OI8TVoSCR4zZXToX32MUL50FZB6q0vexJcg18M678A1M+bkJ0nsOCG6npuZc?=
 =?us-ascii?Q?H9Q37iGXFOymONyPaAulG9MTqBy+MD63U7M9dXO/zHfhAjqjoRjJZNUG/PXd?=
 =?us-ascii?Q?I0fGZEnyrCmwF2DH/2wGoUGJrbJOXphuVbVW9YqoeRy1rcY8N4Vhz5uW24Za?=
 =?us-ascii?Q?1rPOeadFuyq3DuYmegZ+zb5FWOT31OAkEe0X20E4zMOol9UqXT+aiByNNigC?=
 =?us-ascii?Q?5PZ6DgdDmjkj3MWbMl7MLQKryIyOUSSaqIbRBqco2LxKHqOBvUgyDLcI30P0?=
 =?us-ascii?Q?lusS8s2oEvYQjjFi/4MqnRxRdt+Grrlpknl7LwwKHcDn2upUEFUHfzYUvi+4?=
 =?us-ascii?Q?oy9tgXkADjaOaHsHPb/se9w4YgCpSkpWjfg8F2jl4yafcPzj0oVFqtY/kJQe?=
 =?us-ascii?Q?y9rlXhRcitfQhlU5h4htnn7WeLJnJ05yyIbalvjNYyf2wHqYi3WeUYSZqC6T?=
 =?us-ascii?Q?N9JbjN3srPmcRHT19OjdVJnfcWrr+KDhDkHr3RO9EhMEhItwRp8+HaceXb6A?=
 =?us-ascii?Q?vqpsjzgeVEaqsDvXNdf8weVjoJB4j3GabV66S8Nu9uzj4OKPjiFwlVWrqxvi?=
 =?us-ascii?Q?dhnvV9GQ9aNMfcdEhHQZdfx1H9wHke7LfGJL831QLJ1OnQxCxSrTLwfTWten?=
 =?us-ascii?Q?Tyt898dOeZaAMu1WnN5nSwArwgOrfjklOuEfUNynJNd6CVVH5Gsk2/pCouqO?=
 =?us-ascii?Q?a75o+hiA72wEL3Q93RHGaPcnynixCLhEKux4R4eBUySiPrk+PVTrh0LeSN5y?=
 =?us-ascii?Q?6lHM1DkKB75j55v2ITC+ITDrDv71dQPL/pUHzISRqHs2LVCb+owVwI92Uxxg?=
 =?us-ascii?Q?nr8oKBHMksCMAr8tr65EezmKRK822JQocxUszev3zFiCkZLWfTJqZdQtQzoJ?=
 =?us-ascii?Q?QsRpltLoNRF6grx3Ta713HLrls/co+PIavUDW1B2Gt+Phwy9HKpuFlLp/hWp?=
 =?us-ascii?Q?3nudgAHeIYZVX4Bs4qtWmCOy64Pjr1UR1JQR+70FbFhQyx1+gWYARUJyyRHN?=
 =?us-ascii?Q?dVl/QsctygQI6okrfPQt2lPlL+gEZ1IabRobStYQauT7GjB1rRXEwdhV9Doj?=
 =?us-ascii?Q?vscjNy8faAZGny4eEwyi3pA0585lC2DvlbGGFk/UhhCnTx8Dp7MO9aIXfsxE?=
 =?us-ascii?Q?4h+PVM0iuFzA7vcQ1skr5JNCuEnkODsvS8n4mlbuSLNZsv6LI3h2dHLKblne?=
 =?us-ascii?Q?NlQRHokDU+e1cT3oFYzcxUD/HRBoOT1tjnuc9Gb4/ZatejTriLV8SQ=3D=3D?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4e62dfa5-1439-4a72-69e9-08da06c2f395
X-MS-Exchange-CrossTenant-AuthSource: BLAPR10MB5138.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Mar 2022 20:32:41.4860 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 9IiPWR+LZVdkBwO7GZmY1M7D7aVqjtZ8U/yHe4bAeIf3Dr0fL+FO+rPRAHydyTvuFi2MR6D9QF+lRaq87wapOg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BYAPR10MB3317
X-Proofpoint-Virus-Version: vendor=nai engine=6300 definitions=10287
 signatures=693139
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 malwarescore=0
 bulkscore=0 phishscore=0
 suspectscore=0 mlxscore=0 adultscore=0 spamscore=0 mlxlogscore=999
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2202240000
 definitions=main-2203150119
X-Proofpoint-GUID: slxNhP7fVIgzcyEOdX_0gT5nSTwvD2Eg
X-Proofpoint-ORIG-GUID: slxNhP7fVIgzcyEOdX_0gT5nSTwvD2Eg
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=darren.kenny@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Tue, 15 Mar 2022 20:32:53 -0000

Hi Alec,

Thanks for doing these changes, it all looks good, so for the series:

Reviewed-by: Darren Kenny <darren.kenny@oracle.com>

Thanks,

Darren.

On Tuesday, 2022-03-15 at 16:24:02 -04, Alec Brown wrote:
> Coverity identified multiple uninitialized scalar variable bugs in multiple
> components of the grub-core. These patches address these issues.
>
> The Coverity bugs being addressed are:
> CID 375026
> CID 375028
> CID 375030
> CID 375031
> CID 375033
> CID 375035
> CID 375036
>
> Alec Brown (7):
>       grub-core/loader/i386/bsd.c: Fix uninitialized scalar variable
>       grub-core/loader/i386/pc/linux.c: Fix uninitialized scalar variable
>       grub-core/net/arp.c: Fix uninitialized scalar variable
>       grub-core/loader/i386/xnu.c: Fix uninitialized scalar variable
>       grub-core/net/net.c: Fix uninitialized scalar variable
>       grub-core/loader/i386/xnu.c: Fix uninitialized scalar variable
>       grub-core/net/bootp.c: Fix uninitialized scalar variable
>
>  grub-core/loader/i386/bsd.c      | 2 +-
>  grub-core/loader/i386/pc/linux.c | 2 +-
>  grub-core/loader/i386/xnu.c      | 4 ++--
>  grub-core/net/arp.c              | 3 ++-
>  grub-core/net/bootp.c            | 2 +-
>  grub-core/net/net.c              | 2 +-
>  6 files changed, 8 insertions(+), 7 deletions(-)

