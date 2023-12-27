Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 403DEC46CD2
	for <grub-devel@archiver.kernel.org>; Wed, 27 Dec 2023 13:10:58 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rITg7-0002iH-24; Wed, 27 Dec 2023 08:10:31 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1rITg5-0002i7-0N
 for grub-devel@gnu.org; Wed, 27 Dec 2023 08:10:29 -0500
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1rITg3-0007Cs-7r
 for grub-devel@gnu.org; Wed, 27 Dec 2023 08:10:28 -0500
Received: from pps.filterd (m0246631.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 3BRAi95i013108; Wed, 27 Dec 2023 13:10:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : content-type : in-reply-to :
 mime-version; s=corp-2023-11-20;
 bh=7PHbTbe9h8hMUiVp2ydTFDAPjUwTWdFe7Su7SXLFl8c=;
 b=dJl9c1ZCTIy9HbGo5W+jw19t0ODOps/UGu7eOViBWMXvXJ/S0gx+FxvOVh1nznadQBJQ
 J6QpgheMMg7szm3IGOQXcqn/1aWMOz90mou8/v8QTs1zqrZcX91H35QYEv0s1JX9D7co
 PmE5b43U0trGPOlshlcSidpH9t5SLyqUAYAhYFYiJMavasQVXuowjP3Ce7hcmFkfAX7o
 N7U6AQY0NWUaxnPCSJeMxF+lnYJYo+Mk8mekh73WVgv5CHl1xZfVcPw3M/0IR0ZFQYIO
 33dlThTsGMwaghjZX4067uoDnarBnHG/6kqaeoS9fhl2tP4MjJHg0RZjCHP3POCxCDEf FQ== 
Received: from phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta03.appoci.oracle.com [138.1.37.129])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3v5pb44qgg-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 27 Dec 2023 13:10:22 +0000
Received: from pps.filterd
 (phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (8.17.1.19/8.17.1.19)
 with ESMTP id 3BRCsNpX017232; Wed, 27 Dec 2023 13:10:21 GMT
Received: from nam10-bn7-obe.outbound.protection.outlook.com
 (mail-bn7nam10lp2101.outbound.protection.outlook.com [104.47.70.101])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 3v5p0bshat-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 27 Dec 2023 13:10:21 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=MxjD4CCIQyOi2mShqOgKFSAobe0vj5xysS7JnIk5CPaAsGuzuFzChjoC9mcBMRki1KumVGc4H/uwv/DH4ULTbbfQG3GVB2wMRzzO502uJwBpoommEC3E3IvMPiRtAaRNXYc186O1sIaHGAhMjp62ulMwgaSe6EWTXabYxwHTfDyIChFdQl4rJvco0nnSmiyd+CAOv4tL2SiisubHfG/k0Pjtng1tRQKi65s+ZCpz0ANth7s62zkkxRayG/2S/A0z7/8nJWbMeKaNqhRbOELfcz/fKCoDA+JJZoGMM0+6idj3MtnKYWu/nCKa74z51FeDEIGoFt5i8XJHE7R6NJlxtg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7PHbTbe9h8hMUiVp2ydTFDAPjUwTWdFe7Su7SXLFl8c=;
 b=FGByEyepmY+vT/DKQeg8aJgo6HBej12hhkc6n7dNEXLQjlJ5LfA+KJHbnzK5c/onQ1QCmIFK6+HsIhVD19n7H2h8W+g9KKQ2avnua6QwQu3WsZmbPOY8RVv1CZRPMzM46OJSUxxuCU5J7Odg9ppaoRbVH5hAKn2G4pSVgiYSMyDxbSftVlLI0CWPKCuXfAYunmwU7Utl4rOX1vo9g6T4vcB/7JBAcnIfWQ4MKB5xfMt7dVkIiYeU9aloZRLk8Z3noHFV3fuDJfmSvlOcpsHe139QNYmOh0aVihw6fsZHlP4Qwx+LvY1H/8kcw9suvQLiBoZdhEZCCCHyKXoFhawccA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7PHbTbe9h8hMUiVp2ydTFDAPjUwTWdFe7Su7SXLFl8c=;
 b=tP3LZ1QuLTBHjSqsFoo9aDelYKPlu5P07vZYrVsn4BC2cpIXBOldic1lNR3VtsdgMm5Uokkh5PzUBetDbx4e5NHFFRiQTcmBZ0F3rLyCT4d2FSt/F4qKY2upxhMf8x4fp0D4ZPfypR2TGlMNr+LS/ily3q2ky1cIjrSKl7OITF4=
Received: from LV8PR10MB7920.namprd10.prod.outlook.com (2603:10b6:408:1fd::10)
 by PH0PR10MB4806.namprd10.prod.outlook.com (2603:10b6:510:3a::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.7113.27; Wed, 27 Dec
 2023 13:10:18 +0000
Received: from LV8PR10MB7920.namprd10.prod.outlook.com
 ([fe80::ea30:cfc5:4d6f:8f0f]) by LV8PR10MB7920.namprd10.prod.outlook.com
 ([fe80::ea30:cfc5:4d6f:8f0f%5]) with mapi id 15.20.7135.019; Wed, 27 Dec 2023
 13:10:18 +0000
Date: Wed, 27 Dec 2023 14:10:13 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Gao Xiang <xiang@kernel.org>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
 jefflexu@linux.alibaba.com, Yifan Zhao <zhaoyifan@sjtu.edu.cn>,
 development@efficientek.com
Subject: Re: [PATCH 1/2] fs/erofs: Add support for EROFS
Message-ID: <ZYwiNSaXyn+FeEiU@tomti.i.net-space.pl>
References: <000a01d9bb0c$1b486030$51d92090$@sjtu.edu.cn>
 <20230720123726.2669f0f1@crass-HP-ZBook-15-G2>
 <e4259ffa-3fea-fc6f-3965-e76562efcecc@linux.alibaba.com>
 <ZPorD9iUKeSXrzxI@tomti.i.net-space.pl>
 <106296ad-d7b5-0e4f-bef8-8577b24c64a8@linux.alibaba.com>
 <ZYkupIvLX4HKlUoF@debian>
Content-Disposition: inline
In-Reply-To: <ZYkupIvLX4HKlUoF@debian>
X-ClientProxiedBy: WA1P291CA0001.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:19::12) To LV8PR10MB7920.namprd10.prod.outlook.com
 (2603:10b6:408:1fd::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8PR10MB7920:EE_|PH0PR10MB4806:EE_
X-MS-Office365-Filtering-Correlation-Id: 5d477a3e-46e7-40b2-e01a-08dc06dd2c7b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: 97GklJLS+s3SDbKFxH8jSsYamqu6RfYYjJTlqqol9Oa8XFzWfJoIOeoLbIuI6s95CBYDeG0s5pcFtERmAuQ/KjMxOQ3noZiNSwkhy0M5jeEJAAWjOhItaxnXRlEqf8kehLML4p1e6qZP9DaSNtPDjJHdwZZK32N4suB3ugo/WLj7hS7mP5LD0QMO+yLhm+6uzSfC2m8UBAt2DusI19tq6OszU1a2wQzIpkV4cmo+dBEkGz5y1UkWZmxctP9Nv61pua/B+TnE80xw0wy1PYAmVzuffYrB5JRPXUnxcbZwhBXGXYqMoLbtUHXbuke4Tjkemp5jl/c12ggZM8tjdxq6zUbZ0oj9F9+EeIwIuXxkeHtWqaHdKZUWCTH1H1xxdfVxkd7jt4f26FTU4tW+rtuWAUXF22Sb4RLgh4xDRF0S0CSf5ZhLZarQCkZ41ZcrP+dYbIkydYtPuez6zKrPaUEe72VlmiHebJS6FigwPJk1/nOMuRG3kLadFAyxI0F0b/ih0k8XkvguMVg7OvCRtaLTFU77dgohbOiXYca0UiomZlK3MMj/4p/Trquj7bh5maXABQvELVVTEju6Rq7Mj8OjlR3VjHAP9h/D6g0HqkyHKOc=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV8PR10MB7920.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230031)(376002)(136003)(346002)(39860400002)(366004)(396003)(230922051799003)(64100799003)(451199024)(1800799012)(186009)(54906003)(83380400001)(41300700001)(38100700002)(44832011)(5660300002)(86362001)(6916009)(8936002)(66556008)(66476007)(4326008)(8676002)(316002)(66946007)(9686003)(6512007)(6506007)(26005)(478600001)(4744005)(2906002)(6666004)(6486002)(67856001);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?YT4+STOXyWfZUpE+lD9KJ61rhKHFdM94d/zTNMeLp9RVMp1B9KJGdyqk8oFW?=
 =?us-ascii?Q?FMl92qeTN0NGif+OYFlkveEYArpCFjYaVxSj+XmIqYSu3/Apf0E8qQKX3wJS?=
 =?us-ascii?Q?vrVAK6liuQeLcYfR0oZwIKfUoYs3HsF+dKQO5naMxce+555R4VwSmGcFZKIt?=
 =?us-ascii?Q?sW1Kl//RAHJ16bibkUhWUln4vO/RIsTTqRruigAkS4bNL1MqBbscNC4EGuPR?=
 =?us-ascii?Q?pfJ7o2NNJK6/VHuylXBfQWA625rcMuAloZkt/8znVh/qXPw3nIXWLo+SSKrK?=
 =?us-ascii?Q?0VWMEbkUFgvOj/RriU2ZQ1KqKVGDjhHWUo9stwR9dz8YI7/zepkv7WuKM9FH?=
 =?us-ascii?Q?JJkjdKCHpI0kssaA92q07cNtPb0a9tZqEFIjmT7hpVd67BFczXL9oFmqZwJQ?=
 =?us-ascii?Q?zXAmizOAnK1iER4ERYM2eUYxz+1dqBNr5Md7wv5/q/GGxIXgCoLmMrygm/bb?=
 =?us-ascii?Q?x6fiz9mJG/SOePV2vu5nZmF1/nLy2spk7zON8lrE+B6w5G7LplQKhFF2QCoi?=
 =?us-ascii?Q?10CHAhfh1I6hrJomMV3JRQ1sQ44LMwG38tPqG3XlvTyyWZYldcCNzMrWMkRe?=
 =?us-ascii?Q?Q0ldxPM1qAFAXqBLMm00jrTv1hcYh28+NHqC9vuxMX1lPmILtCtQvjJRA3+U?=
 =?us-ascii?Q?+J1O9w/iWWFdMK2B6zlh0ovWrcKxrEbj5irX9ZCIKg4zxoY4LRr+w7HODGnH?=
 =?us-ascii?Q?oO7UREWNMoM13sLWKDV4nL33c5qy6mJ0f6nCc2ie65772JF+xKoHKGxbGaLc?=
 =?us-ascii?Q?3JJZto2IVH+o618ws5HZ8RfWpoU+U9fV6A7R8VMcUl2wuEExI9eIRmRlmKN2?=
 =?us-ascii?Q?mJYw9OIpIp+9teFkpj7H9hQjsFX7pZhBLSZ9aW3o87Q4VttzI7BsxLiaFmCK?=
 =?us-ascii?Q?xYxamEHngr1OIAb5pACMo2tSJk4LA29cOumprtYHydG+Z7zZtyY5/jFtMLA4?=
 =?us-ascii?Q?xqkA5q6yg5s35hFux2ihiFizBTlsku/i94h2+EW/8649hXMk+S+5XGUmx2ry?=
 =?us-ascii?Q?xYFnxtuR2+7zi1X/eJXLNgk5+uKkCIxYHuBN0m3S4ylltWaglANbUQU3v+kt?=
 =?us-ascii?Q?9D8u33zjjvd3tleSVTZn+J8t0yPTvyvD1y1y31R2FC2Di75ZoJLRbn5jBj7Y?=
 =?us-ascii?Q?bCc7zLbdHwkVYC0xtoVRA8ddoIFkZ51T7yXm5TSOPbR/VzUpZmX05n31vwuD?=
 =?us-ascii?Q?4Ny/ZgFutwjwbI1UQmbg0S6JFiIwacd2p3PvH+SwedIBOv7hdSBlUuX+Jg26?=
 =?us-ascii?Q?ISKeysdX7WV40iHZMkmVc0zP8d/2jCbL3F1mInoIwzC2G3nvPWTSsb1jFAIs?=
 =?us-ascii?Q?1nhqehXUnn3ezhvcHkEdrrsYHfFYNLyWDx2CC4HdW/z3e4RwCj9mloVCiTOZ?=
 =?us-ascii?Q?vUoibfGc5YM4PRL1GQ5UsuVzMXwfo8oSoCpTjEIH8DzV3Eljd0f+rTUFY+bS?=
 =?us-ascii?Q?Qc3NndQaStSIT5LmdU9DBDHfM9fpfa3Fh4dS+thQTo8+9+Yfjsr6IW/WiKqT?=
 =?us-ascii?Q?Aoe49HyNTefhkBv4mnfwfpknc94YujCQJN90467ABlK0Jrnbq+MB4t0BdSQl?=
 =?us-ascii?Q?r9D7NPFGDG7gLBVmKP3LGgGqS1/D3GHlcT5sXVsz?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: ljuysx1GmkaAzjcW1WCHfsUy4RxSFvRM47r5n0z7OhHqoBYSVgS+QIbNzoQrx+vzYDalCxBXDmnXsUqdxj5CfdqxfGOXLZAKu117o/ERI999+wIboNKbAv6vDzYYbLFAFre/yWm5Ge/HynLZMiQMTjcGfKp1B5VWX3OViqbbr1sKMaokGcrkALwPVEtORuZWyLJ3jvtdBY5REg1N9wO7KX6QMxCY8cxnR58mhUXc0N1+ZoXssp0zyoXgW2wWe5HDPj1oq31igWeRJizcGYtQjAqPz/2g1GvS3z7/I2vHv6mxEbT6wgC5+gqhFkqz5tHD+sUxWHg9eneloaffg+PoAcCL8/lpX5/eUZeHtNbaDsUhMo7lKZ9p25krvacut6e20xjREle9pDCKm6XrK4cdZJCIIyzAyz5EgyW/g6ulQ80Ze85Jv+hjQ6nvjwTP9E4goXiP7QWYCoToSRIpI51UwKn3sRh71+t9ZCAJOd3miSz/CFUx16S+gVHj1rzKoDIQ9FSYrKIhBqZVuFOp8jYdXRqi+4TB0SwWXcyTx2NFlNkE2nLmhxbZtdmgEXy/m8czwngpR489qT/0/aJhSiJQr6ZA/+8k4B4kJgornxbxYIo=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5d477a3e-46e7-40b2-e01a-08dc06dd2c7b
X-MS-Exchange-CrossTenant-AuthSource: LV8PR10MB7920.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 27 Dec 2023 13:10:18.4585 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: yyyuxFx/juLkfVfIIXEoKm6q7DNgkQcXdlVhbyslOIBBIbkWtppBZVbAp3dMBCuofCl/Lpo74752mdSQ52EiWQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR10MB4806
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.272,Aquarius:18.0.997,Hydra:6.0.619,FMLib:17.11.176.26
 definitions=2023-12-27_08,2023-12-27_01,2023-05-22_02
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 phishscore=0 spamscore=0
 suspectscore=0 mlxscore=0 mlxlogscore=999 malwarescore=0 bulkscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2311290000
 definitions=main-2312270098
X-Proofpoint-ORIG-GUID: cPTscohAjVCW-lmY0je0SweT7-c3Ovcb
X-Proofpoint-GUID: cPTscohAjVCW-lmY0je0SweT7-c3Ovcb
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

SGkgR2FvLAoKT24gTW9uLCBEZWMgMjUsIDIwMjMgYXQgMDM6MjY6MjhQTSArMDgwMCwgR2FvIFhp
YW5nIHdyb3RlOgo+IEhpIERhbmllbCwKClsuLi5dCgo+IEl0IHNlZW1zIHRoYXQgR1JVQiAyLjEy
IGhhcyBiZWVuIGFsd2F5cyByZWxlYXNlZC4gIElzIGl0IHBvc3NpYmxlIHRvCj4gY29uc2lkZXIg
dGhpcyB0byB0aGUgdXBzdHJlYW0/CgpTdXJlIHRoaW5nLiBUaG91Z2ggdGhlcmUgaXMgYSBob2xp
ZGF5IHNlYXNvbiBoZXJlLiBTbywgZXhwZWN0IHJldmlld3MgaW4KYSBmZXcgd2Vla3MuCgpbLi4u
XQoKPiA+ID4gPiA+IEkgaGF2ZSBub3QgbG9va2VkIGludG8gWkZTJ3MgdXNhZ2Ugb2YgaXRzIGlu
dGVybmFsIGxpYnJhcnksIG5vciBob3cKPiA+ID4gPiA+IGhhcmQgaXQgd291bGQgYmUgdG8gbWFr
ZSBpdCBhIHNlcGFyYXRlIG1vZHVsZS4gQnV0IEkgcHJlZmVyIHRoZQo+ID4gPiA+ID4gc2VwYXJh
dGUgbW9kdWxlIGFwcHJvYWNoLiBQZXJoYXBzIERhbmllbCBjYW4gc3BlYWsgdG8gaGlzIHByZWZl
cnJlZD4gbWV0aG9kLgo+ID4gPgo+ID4gPiBJIGFncmVlIHdpdGggR2xlbm4sIHBsZWFzZSBwdXQv
bW92ZSBsejQgY29tcHJlc3Npb24gY29kZSB0byBzZXBhcmF0ZSBtb2R1bGUuCj4gPgo+ID4gVGhh
bmtzIGZvciB0aGUgY29uZmlybWF0aW9uIG9uIHRoaXMgc3R1ZmYhCj4KPiBGb3IgRVJPRlMgc3Vw
cG9ydCBmb3IgY29tcHJlc3NlZCBmaWxlcywgaXQgc3RpbGwgbmVlZHMgc29tZSB3b3JrL3Jldmll
dwo+IChtYWlubHkgc2VwZXJhdGUgbW9kdWxlcykgdG8gZG8gYW55d2F5LiAgSU1ITywgd2UgY291
bGQgYWRkcmVzcyB0aGVtCj4gc3RlcC1ieS1zdGVwLgoKWWVhaCwgSSB0aGluayBpdCBpcyBnb29k
IGlkZWEuCgpEYW5pZWwKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczov
L2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
