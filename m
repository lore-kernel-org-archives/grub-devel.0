Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pRuce-0004U0-OU
	for mharc-grub-devel@gnu.org; Tue, 14 Feb 2023 07:41:24 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1pRucb-0004TX-8s
 for grub-devel@gnu.org; Tue, 14 Feb 2023 07:41:21 -0500
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1pRucY-0003cH-GQ
 for grub-devel@gnu.org; Tue, 14 Feb 2023 07:41:20 -0500
Received: from pps.filterd (m0246630.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 31EBxDB2025616; Tue, 14 Feb 2023 12:41:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : content-type : in-reply-to :
 mime-version; s=corp-2022-7-12;
 bh=u0/5Fvn6sFBlrdekGEV5fxhdcmlWkReBmwHh4fOLx0w=;
 b=YVawaWAQZ5J5erhBAKWU9TLU8mH3pUnK5ia0EtJr/IdtqNE2e2DzntCDjPx8nz4gYHmp
 hE09R3e3edj28dQGmWHycLCLriOqpmopbsvlleCD4ZcIEl1MfGtii9CbeQp/W449GfG4
 boxTzC2lixryENufyRtKG5pav8Z4DCQbEVHKhAXiBoD/ofWRTD83lr7vkwY11QOD8ZZQ
 fFb9Rba022gZnPNYtu3qYPF4X6eBk4VvhPOb+GLi08aMNl/yoVXd+oDf47MCeFbHUFPJ
 6syVbV1qFU9s2waaUEDIDoKWfHrfe9c2BGnXllhy5qn278KZ/y9mOD6RomPZkU2UYaje wA== 
Received: from iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta02.appoci.oracle.com [147.154.18.20])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3np1edd7cm-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 14 Feb 2023 12:41:10 +0000
Received: from pps.filterd
 (iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (8.17.1.5/8.17.1.5)
 with ESMTP id 31EADmH5018082; Tue, 14 Feb 2023 12:41:09 GMT
Received: from nam10-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam10lp2107.outbound.protection.outlook.com [104.47.55.107])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 3np1f60ayw-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 14 Feb 2023 12:41:09 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=KsNRR8NAEioxLN8lNXkYJoCwLYvE4aMUTlCtE7KcLLOANPXcu0yKtT8hpReVXtyAwsY7E1f0mGiqKby0LG9WzWGT/1K89osoSL84uzmenE8q1NlvtrR35dWfkw+13kAf5quYCzpAnXorrQMOHwYhxQCFajQUjkklvetOGz7RgZNtMaE3mHh1mBbLZ9Ty1kWJxw9rPF8TGZMcwK7rdMUjhy5xsl8/nEjyRvKLnn5LqTdHI2Xt8kvbsVnhSLIZ1GCJIgOxKsP9YNYJdvWy/C7gZ3+SU/fEiq2NFPwQ5exhFQUGKb9xkEmRTNp4MiXd5o5+I88td2Zp9HgJsYLKE5rK3g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=u0/5Fvn6sFBlrdekGEV5fxhdcmlWkReBmwHh4fOLx0w=;
 b=T4kBf/HlUz9fduag3XHMu0IgUVJNKgxEUiegSw05HP7CwWBqJ8WFYeDlazeHGCOeBoqcyErqOvMVjk96OFvMvr+ZN7mNidBN0I7MmsQfvIwHT+UPGu1A3lPgl8k+oTqhAFKMrVEqoy/YdbZ7zGK59LLfXmtul7P53YjFuZos8NqVwlr9kCPfNN0wFRcl69Gi75eQVziD8nFgtsm1CLfzNxRIJN7OilbQZdoBRUfzLQ4djAp0fpPM7u3ZC2GGqFEfmI7vU0sO2yVMFYJdqtezdPXO2bGaHv8KPijHv7Qds7KTYhUfrrKZ1mMbE5nhqG3zCyU5GfsiLziG4QVdpBorMA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=u0/5Fvn6sFBlrdekGEV5fxhdcmlWkReBmwHh4fOLx0w=;
 b=Wfy5BRovUc9sOQkWlOEov0tIo1DbEDGclxlDc8mmnMoOB68+gxXHePqNKHr0RrjxdfpXfE25WP9KqQV5XAw/kM1RtdEImbNfybGxx/Zm7c1lGMAcw4NeuG/WfEcLCO+3sekPCq6P9VfEGPftS09MlqeqztRuHhy3lBBqAT/JcW0=
Received: from BN0PR10MB4822.namprd10.prod.outlook.com (2603:10b6:408:124::13)
 by MW5PR10MB5763.namprd10.prod.outlook.com (2603:10b6:303:19c::8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.6111.10; Tue, 14 Feb
 2023 12:41:06 +0000
Received: from BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::e9e1:fbf6:6e3c:fcff]) by BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::e9e1:fbf6:6e3c:fcff%9]) with mapi id 15.20.6111.010; Tue, 14 Feb 2023
 12:41:06 +0000
Date: Tue, 14 Feb 2023 13:40:56 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Atish Patra <atishp@atishpatra.org>
Cc: Atish Patra <atishp@rivosinc.com>, grub-devel@gnu.org,
 Ard Biesheuvel <ardb@kernel.org>, Fu Wei <tekkamanninja@gmail.com>,
 Leif Lindholm <quic_llindhol@quicinc.com>,
 Nikita Ermakov <arei@altlinux.org>,
 Heinrich Schuchardt <heinrich.schuchardt@canonical.com>,
 Julian Andres Klode <julian.klode@canonical.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>
Subject: Re: [v7 PATCH 2/3] efi: Remove arch specific image headers for
 RISC-V & ARM64
Message-ID: <Y+uBWLq15FxeJV+F@tomti.i.net-space.pl>
References: <20230121011714.1617716-1-atishp@rivosinc.com>
 <20230121011714.1617716-3-atishp@rivosinc.com>
 <Y9wZIlLrZ2LkBG6H@tomti.i.net-space.pl>
 <CAOnJCUKRRHE=DY5DR-=oHNFY+fuBK6nS6456ZCmnhHO7GBseDg@mail.gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAOnJCUKRRHE=DY5DR-=oHNFY+fuBK6nS6456ZCmnhHO7GBseDg@mail.gmail.com>
X-ClientProxiedBy: BE1P281CA0064.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:b10:26::12) To BN0PR10MB4822.namprd10.prod.outlook.com
 (2603:10b6:408:124::13)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN0PR10MB4822:EE_|MW5PR10MB5763:EE_
X-MS-Office365-Filtering-Correlation-Id: 3df67439-d4f1-40aa-1933-08db0e88bda0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: 9x1nEf8RZOdrz82fW9POmaXJITLixHMVdgwe2zhwAXEQzt4EhpB6hfTGTF3fU/mhFIzL3KdpsZP2TvUDHdHEc8MNLj4ngSjrDrqZppFaKS96Q+Xj7Q/5UoYHranQl77t9pkKUR2zmnVf4YIrYfvHxIRzCPwKpe0W3ahIUF8k8CYqVY14+cO/51jRzIKTyCKqSPjiz1227gyoHl/mYwTAwIYXNtFOpZ4cVGZxFYto/oUlcs2xMAKVsmvl/sm4BTr6PwjTA5APpilLVOVEDIPOf4+dRs/hveKZrGUZEV0mI78Ry7HyGoL+pFTgW+jq2IKBUFlO4RqkRrbUg3+4p5fnJhJCK07HhIgq3JoPJmjHnZAiSLkl6PNzD/cY18SduQUkbM01lEHKdGFYLluO0J4KJbDqTFu3Sa4mlM3Yxh6P3fFayM9obH3jI2fLUTe2FEkehJUGKfpOOYkNkKQCOcW1XZwO6Vzc3eLjjRzCCzm6WYQGP6jFSFNztKT9i6n9LIdtH3/nZiePHmhNRaacwmRymlKe/f4JDgML5a12MzP5Dk8CvMiqOg+YO3fLxpQV0ke+DgYxjZRhXbf/31P0ondofltvbbiTGCjmg6KlweSjbckZWv4ysNDXcY27d70ghIq+urgjSn0LDe2pHBoNxMsKNg==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN0PR10MB4822.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230025)(136003)(366004)(396003)(39860400002)(346002)(376002)(451199018)(7416002)(41300700001)(2906002)(8936002)(316002)(66556008)(66946007)(6916009)(8676002)(66476007)(4326008)(54906003)(44832011)(5660300002)(478600001)(6506007)(9686003)(186003)(6512007)(6666004)(6486002)(86362001)(26005)(53546011)(83380400001)(38100700002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?KJrqp5DX4T2Wd8SkKoBAnzT+/9O6eUNf+DWy6fjCo3PeH0QoxNwK/NjFvSlG?=
 =?us-ascii?Q?fbE+ZQw1pnzfFfvGttzuKMQafhTLsUw+0hJSjJb0trGRHz6UYvsQp2YHThQG?=
 =?us-ascii?Q?Mpx2trrfHLMlNOJrxSponBVmbR/cz3k/jtgcDbSjXwm+oRKgcMhWJM6HKsU+?=
 =?us-ascii?Q?L3EzrBYrhPfy5HNph6A0+x4+bQ1sDPvazZjpuiNnd7QDvssPrYlPzgW01nrV?=
 =?us-ascii?Q?uRwynOh72sMp4V1xWts8d1irSdSP4P+0VaneWSWEwa5MybYdUCfkXRF9dRX2?=
 =?us-ascii?Q?uSAhkXzXOjI3OfZ1MxEgzjQTCh0hNxuCk8M0SKGL4/++SQc98R/YNSq2Ln8z?=
 =?us-ascii?Q?i4R3f53JDNbr2/c/pPscg06QV4xG+CYlDmPfUY9jhKCsMRJTaP+geDGSBiy3?=
 =?us-ascii?Q?76kLPxgmhrXgOSUZ5oB2qNf8nTfUG5t2J5+ZfPZXK4F9DqriaLexFflS0IAB?=
 =?us-ascii?Q?iOJHdaOZczRuPkqCFWCnjj5P4uKcKYOuj8vRQIuTK5LqnsX4FgjLhfqMTZRr?=
 =?us-ascii?Q?5lc5woZ3DE/HYc+dccDHJUVJKAW6L9tD19MMNmYxm7Vi27YUNsCHcZxjjExi?=
 =?us-ascii?Q?9RFWQLqCjG1bjYsDrmHCbF8es6lLm6dXtHsGSZjGUBlvSenMu4NlWSccm1++?=
 =?us-ascii?Q?OQ2D4MUTdTNX/8lZ5pzd/m9Ogp+k3FPa5Y9RVyfMqOrwlpirQVG8MkQ6NiOn?=
 =?us-ascii?Q?+HzopbDQ4hS+8FBKpLrdYuX2pf1PYflcdG/V8zScwrrtCt+9yAqqj+I9pE1j?=
 =?us-ascii?Q?9FL6TRduNwRYiDNPr3LkBKUDwppP5vLPc8KUkrfCjcy6NLjpIcRXB6YLUTfm?=
 =?us-ascii?Q?aAcnsPFJ9hxWTWdfvfm/hZlb5Rlb1XdQGhxBoNC9GH/PoCeFO5MlbCVu3kQo?=
 =?us-ascii?Q?ESrYMIMxV8OlamJRWeL3gbmjN1yg+Lypv038LjxBBgdSqyUC4DQy+FAkYwud?=
 =?us-ascii?Q?X+BIf6VF+pAt1UMujRzFAIPJTAse0W6NFKkagAkkceV/qHpWq3uRiMUORyJY?=
 =?us-ascii?Q?g1ygHq+blQppxa90EfQ0g9Sz8dIqavJiuDsS+2WfJGWSVbsydVuGIQaruR10?=
 =?us-ascii?Q?iMbOq6I22txxbBsdYrknjifhdqqx0WSJ58ofooQzeQP2671imxKHN7XGMr3z?=
 =?us-ascii?Q?G8+5bJvespUgoyyhtwaFapYFdJvd0cC/KTZKhlS7nnU/KX45Dx3G15AvxfQp?=
 =?us-ascii?Q?T+2YcrOeSXz2ukCYDgKoVI02NuUuL8RwPo0TRWr8tPJmLariFzhzejMu8CSm?=
 =?us-ascii?Q?BhXv4DIHBPYw0n3mUOX9ACjhr5uo4gx2wPFd81Vgmn4KKKS98IfeVrjduX7G?=
 =?us-ascii?Q?YPBb6MkM+mBLgkykDQjI/NFakyv7OZ2NrWX4MBeXPiwBjqvI4qmzghQBq6B+?=
 =?us-ascii?Q?iSRQMBUeBMCSxYeqUu0SIHQMJLQnPjWqfEHOZBMB7fyRB8Ehb1vZuWd980pK?=
 =?us-ascii?Q?r3VyIFFiIj1Dt3xyxFP4gToteE8XQh9PjgMYL6Ykue3CtNtavLUOsmA2bBWj?=
 =?us-ascii?Q?LovU2A7V+yNIOKzqnreLYvw7FGzCmy/gdm3/AMZt8KwQtY7oRjaCi60GR2Z+?=
 =?us-ascii?Q?sXXKzzPS9NiJkCnK81PrRgE2tyCa40zTcPq9bKk+IM+T/X02U9y7xB6+CgS9?=
 =?us-ascii?Q?NA=3D=3D?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: =?us-ascii?Q?kyQRtVaIraRkFz6uONK0Ahd1oyuQ5DjFq6rF9zBYCfvIGOfdegA7N/HJN9gB?=
 =?us-ascii?Q?PmHdup4K5iVNfbMe2jRozJsxv4r9ORj67pjyDIRLcVGr3rAhJLRbHNNqLVvY?=
 =?us-ascii?Q?LUjcBKte0jqvPjMRdVyqS/KYwjIEk7Zouk6t+70jYY027gubsxTwS63k7sEd?=
 =?us-ascii?Q?YKYHmaqEoiyNTrhVcpX0tqwiusNt13GhmEDnFmckS+hvr7q2FP4WyarnQMou?=
 =?us-ascii?Q?Vn0NFCvrJmdbX/FbnVulGihMhmdE/P3Y0POt00QCG8tncOBkfGkfyPcJibaj?=
 =?us-ascii?Q?kYBQpcQj4EuIlxsr7sn27h1OBtGj3sC5qtBORWoX/rr+K7bslrB7ZxBv/kPA?=
 =?us-ascii?Q?v9L/MO7iGZ14FHaFsrY7RYsLt4XE6jgXbC9boYTaBtzxI5V6qqsVTiQXucgC?=
 =?us-ascii?Q?oI+FM+RaRVO0RBoVpgIXv6NZL+TcKDFAdqnNyrqLiQC9ObrwAVOqY6ok4P6y?=
 =?us-ascii?Q?fUevvSksN00xC3PtRzS2K6OZ4uCCXgjVJR/UJiKfIjk5lqV4+MP/xoOopiIc?=
 =?us-ascii?Q?zdQINnzMBFrdUprcdeXU36eHbLIqw6TSR0eBVqOHDgTw0yppUh4GcKQ50HN5?=
 =?us-ascii?Q?3csWT1E+Sr1S1B9iCsHZRVtlPQGd6qSvrxU+YLIdMS/67xtO7H1UuMRLzp1V?=
 =?us-ascii?Q?PJZyS6DWetd4i4+Mlw5hCMGrVwy47A6nsstk0rBPsw47UeaoJuWaH6HcG6cZ?=
 =?us-ascii?Q?G1hSFo/pMIA6iRx6Bl+z5F4GaowDkjQBl8RmqwwJs1BM9T/kt0oEjfUc+FjX?=
 =?us-ascii?Q?E4ZloNoa3jvO4ME0Z/oyQgeLW1/J+i9WhgGJeqpsuHLE4qU1fSObGNPiI89w?=
 =?us-ascii?Q?S/8nRxLd3mPBpkgGK0ljqi9teuadRFC5DzBQZRg96WX8pnLDZbXpbq3k+gij?=
 =?us-ascii?Q?4MZy5ogu8UPyESQfb02x34J6vpxJjg8JYnYEVr0idzuAAp+LLy0bSHYA54fO?=
 =?us-ascii?Q?4CWKvjE3e9ikgRVevtuSd5aPJwVYwuQ0e8FRzZtkn9BQrFJCiJAbYanc1Uys?=
 =?us-ascii?Q?O6Mg?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3df67439-d4f1-40aa-1933-08db0e88bda0
X-MS-Exchange-CrossTenant-AuthSource: BN0PR10MB4822.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Feb 2023 12:41:06.3877 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: sE6cFlw+QQj85CaxpmrGw/Q95kzZ2RWyb6kNfz6chMlAUfeAvnnPupvIa+2BMcc4Q7y1zB+S/eRODZPj8phTBw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW5PR10MB5763
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.219,Aquarius:18.0.930,Hydra:6.0.562,FMLib:17.11.170.22
 definitions=2023-02-14_07,2023-02-14_01,2023-02-09_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxlogscore=999
 mlxscore=0 adultscore=0
 malwarescore=0 phishscore=0 bulkscore=0 spamscore=0 suspectscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2212070000
 definitions=main-2302140110
X-Proofpoint-GUID: sDJGW2N6JnxQZQz2vBTfar3ZHzbDfMip
X-Proofpoint-ORIG-GUID: sDJGW2N6JnxQZQz2vBTfar3ZHzbDfMip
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
X-List-Received-Date: Tue, 14 Feb 2023 12:41:21 -0000

On Thu, Feb 09, 2023 at 04:27:11PM -0800, Atish Patra wrote:
> On Thu, Feb 2, 2023 at 12:12 PM Daniel Kiper <daniel.kiper@oracle.com> wrote:
> >
> > On Fri, Jan 20, 2023 at 05:17:13PM -0800, Atish Patra wrote:
> > > The arch specific image header details are not very useful as
> > > most of the grub just looks at the PE/COFF spec parameters (PE32 magic
> > > and header offset).
> > >
> > > Remove the arch specific images headers and define a generic
> > > arch headers that provide enough PE/COFF fields for grub to parse kernel
> > > images correctly.
> > >
> > > Signed-off-by: Atish Patra <atishp@rivosinc.com>
> > > ---
> > >  grub-core/commands/file.c         |  8 +++---
> > >  grub-core/loader/arm64/xen_boot.c |  3 +-
> > >  grub-core/loader/efi/linux.c      |  1 -
> > >  include/grub/arm64/linux.h        | 48 -------------------------------
> > >  include/grub/efi/efi.h            | 11 ++++++-
> > >  include/grub/riscv32/linux.h      | 41 --------------------------
> > >  include/grub/riscv64/linux.h      | 43 ---------------------------
> > >  7 files changed, 15 insertions(+), 140 deletions(-)
> > >  delete mode 100644 include/grub/arm64/linux.h
> > >  delete mode 100644 include/grub/riscv32/linux.h
> > >  delete mode 100644 include/grub/riscv64/linux.h
> >
> > Sadly this patch broke normal ARM builds. I had to apply following fix...
>
> Sorry for breaking the ARM build. Can you share your build steps ?
> I tried a few different build configurations (no modules, a bunch of
> random modules that I built for RISC-V). Everything seems to build
> fine
> when cross compiling for ARM.
>
> FWIW, here is my configuration command line
> ./configure --target=arm-linux-gnueabi --with-platform=efi

At least this build is broken:
  ./configure --target=arm-linux-gnueabihf --with-platform=coreboot ...

> > diff --git a/grub-core/commands/file.c b/grub-core/commands/file.c
> > index 9ba0e5eca..db9fdc5f2 100644
> > --- a/grub-core/commands/file.c
> > +++ b/grub-core/commands/file.c
> > @@ -391,7 +391,7 @@ grub_cmd_file (grub_extcmd_context_t ctxt, int argc, char **args)
> >        }
> >      case IS_ARM_LINUX:
> >        {
> > -       struct linux_arm_kernel_header lh;
> > +       struct linux_arch_kernel_header lh;
> >
> >         if (grub_file_read (file, &lh, sizeof (lh)) != sizeof (lh))
> >           break;
> > diff --git a/grub-core/loader/arm/linux.c b/grub-core/loader/arm/linux.c
> > index f00b538eb..19ddedbc2 100644
> > --- a/grub-core/loader/arm/linux.c
> > +++ b/grub-core/loader/arm/linux.c
> > @@ -26,6 +26,7 @@
> >  #include <grub/command.h>
> >  #include <grub/cache.h>
> >  #include <grub/cpu/linux.h>
> > +#include <grub/efi/efi.h>
> >  #include <grub/lib/cmdline.h>
> >  #include <grub/linux.h>
> >  #include <grub/verify.h>
> > @@ -304,7 +305,7 @@ linux_boot (void)
> >  static grub_err_t
> >  linux_load (const char *filename, grub_file_t file)
> >  {
> > -  struct linux_arm_kernel_header *lh;
> > +  struct linux_arch_kernel_header *lh;
> >    int size;
> >
> >    size = grub_file_size (file);
> > diff --git a/include/grub/arm/linux.h b/include/grub/arm/linux.h
> > index f38e695b1..5b8fb14e0 100644
> > --- a/include/grub/arm/linux.h
> > +++ b/include/grub/arm/linux.h
> > @@ -24,26 +24,6 @@
> >
> >  #include <grub/efi/pe32.h>
> >
> > -#define GRUB_LINUX_ARM_MAGIC_SIGNATURE 0x016f2818
> > -
> > -struct linux_arm_kernel_header {
> > -  grub_uint32_t code0;
> > -  grub_uint32_t reserved1[8];
> > -  grub_uint32_t magic;
> > -  grub_uint32_t start; /* _start */
> > -  grub_uint32_t end;   /* _edata */
> > -  grub_uint32_t reserved2[3];
> > -  grub_uint32_t hdr_offset;
> > -#if defined GRUB_MACHINE_EFI
> > -  struct grub_pe_image_header pe_image_header;
> > -#endif
> > -};
> > -
> > -#if defined(__arm__)
> > -# define GRUB_LINUX_ARMXX_MAGIC_SIGNATURE GRUB_LINUX_ARM_MAGIC_SIGNATURE
> > -# define linux_arch_kernel_header linux_arm_kernel_header
> > -#endif
> > -
> >  #if defined GRUB_MACHINE_UBOOT
> >  # include <grub/uboot/uboot.h>
> >  # define LINUX_ADDRESS        (start_of_ram + 0x8000)
> > diff --git a/include/grub/efi/efi.h b/include/grub/efi/efi.h
> > index b9e7f6724..329c4f9b2 100644
> > --- a/include/grub/efi/efi.h
> > +++ b/include/grub/efi/efi.h
> > @@ -25,13 +25,15 @@
> >  #include <grub/efi/api.h>
> >  #include <grub/efi/pe32.h>
> >
> > +#define GRUB_LINUX_ARM_MAGIC_SIGNATURE 0x016f2818
> > +
> >  struct linux_arch_kernel_header {
> > -       grub_uint32_t code0;
> > -       grub_uint32_t code1;
> > -       grub_uint64_t reserved[6];
> > -       grub_uint32_t reserved1;
> > -       grub_uint32_t hdr_offset; /* Offset of PE/COFF header */
> > -       struct grub_pe_image_header pe_image_header;
> > +  grub_uint32_t code0;
> > +  grub_uint32_t code1;
> > +  grub_uint64_t reserved[6];
> > +  grub_uint32_t magic;
> > +  grub_uint32_t hdr_offset; /* Offset of PE/COFF header */
> > +  struct grub_pe_image_header pe_image_header;
> >  };
>
> Thanks. I did not move the ARM version in this series as I was not
> sure if it was required
> as the original intention was to unify ARM64 & RISC-V only.  I didn't
> want to break ARM builds for no good reason.
> It turns out I caused that anyway.  The diff looks good to me anyways.
> I will include that in the next version.

Cool! Thank you!

[...]

> > Please check I did not make any mistake. If my fix is correct then
> > I will push the patches with it applied.
> >
> > Though even after this there is still a problem with ARM64 Linux kernel
> > detection code in grub-core/commands/file.c:grub_cmd_file(). The
> > lh.pe_image_header.coff_header.machine field can be in different
> > place of the PE file. I think the logic should be aligned with
> > grub-core/loader/efi/linux.c:grub_arch_efi_linux_load_image_header().
> > If you could do that it would be nice.
> >
> Ahh Sorry I missed that. I guess you are referring to the following logic from
> grub-core/loader/efi/linux.c:grub_arch_efi_linux_load_image_header().
>
>   /*
>    * The PE/COFF spec permits the COFF header to appear anywhere in
> the file, so
>    * we need to double check whether it was where we expected it, and
> if not, we
>    * must load it from the correct offset into the pe_image_header
> field of
>    * struct linux_arch_kernel_header.
>    */
>   if ((grub_uint8_t *) lh + lh->hdr_offset != (grub_uint8_t *)
> &lh->pe_image_header)
>     {
>       if (grub_file_seek (file, lh->hdr_offset) == (grub_off_t) -1
>           || grub_file_read (file, &lh->pe_image_header,
>                              sizeof (struct grub_pe_image_header))
>              != sizeof (struct grub_pe_image_header))
>         return grub_error (GRUB_ERR_FILE_READ_ERROR, "failed to read
> COFF image header");
>     }

Yes, exactly.

> Sorry for the breakage again.

No worries.

> Is there a sandbox test suite available for grub ? I usually do a
> qemu/distro build test which is a bit time consuming.
> If you have a quick way to test these changes, I can make sure that I
> don't break these again.

If you apply my changes and test at least Coreboot build as above then
there is pretty good chance everything is correct.

Daniel

