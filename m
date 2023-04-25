Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1prKKX-0005vQ-IJ
	for mharc-grub-devel@gnu.org; Tue, 25 Apr 2023 11:11:45 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1prKKW-0005vF-9t
 for grub-devel@gnu.org; Tue, 25 Apr 2023 11:11:44 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1prKKT-000797-58
 for grub-devel@gnu.org; Tue, 25 Apr 2023 11:11:44 -0400
Received: from pps.filterd (m0246629.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 33PDinmL017712; Tue, 25 Apr 2023 15:11:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : content-type : in-reply-to :
 mime-version; s=corp-2023-03-30;
 bh=wC4G8En8m0TbC/lSC0Y2upf5WeODq65is8iisSovruw=;
 b=YEX2ogjRmmNZptUBSa3APbfghzWWhtW8jbYiJSSFaLNXTQ4fErmDWalJosExFKbIHz5x
 ZAQDol9PuroAl/nkltLan5RVCTcgaxE+VrOr5QiD75GSNMkE3y9FKQliKNSD3Elb4KlV
 JWySlxiIXFxCIoMN9l5auGblQl7rD4Il7ggi5k9KPV5G98z+sV25eKERhvRoOcOeg2Vw
 EaGFvT9c7F5xTtNcIsMdvqYpfaw6o7O6OeRHp2lxsnt6TciNaPdiB5lC1Ts7xuEmhmWT
 4ahi1LJ0mjLs3OR8jbrL/ukUzUkE0MrjdzAK6OI+k2OcCMXzX91YLb9ZV5EvUJfwBMEg ew== 
Received: from phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta03.appoci.oracle.com [138.1.37.129])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3q47fankp0-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 25 Apr 2023 15:11:35 +0000
Received: from pps.filterd
 (phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (8.17.1.19/8.17.1.19)
 with ESMTP id 33PEtDQW008691; Tue, 25 Apr 2023 15:11:35 GMT
Received: from nam11-co1-obe.outbound.protection.outlook.com
 (mail-co1nam11lp2177.outbound.protection.outlook.com [104.47.56.177])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 3q4616tc1d-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 25 Apr 2023 15:11:35 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=mIzViHPA+Af8xFKVzOAXqrIwORPRyw4yfZSfKj0SYQMvBw9u3di+fHbuQP0ExCsbJVJpUPXuNZ4XNIoNEWUz4wi01UA8T7QooIustRTqPgIAQnhEA5mqwdXGPiHjbpI430CcSb0sFs/MV6xIHU/P0js3CYUnmjBbmj/DajrbfftMWPX+LGehRRtNcxpZaZBGiBIjdxceAudaGrXaVQcnMPXRTfjJBUta+1nthqJcvP6tryy15sMRHMksA0KZ28LVurzYW++IkZB7QvQmDd0MxPmh/77HJDt9olLyMkOdtiXd4zgPKP18qscmDIYJxdv/Iz6OsrXO3+jilGTV+Si/cA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wC4G8En8m0TbC/lSC0Y2upf5WeODq65is8iisSovruw=;
 b=Q/BWpF1AK4YR/VCKjSzeLTXtiCt6hfThC6W6aGoDZ15YQoVrgCs5VZ1sDates8hXpgMfJKHpeN5JnZDGzrT4V/I9p1AVdx/4BqCRkrO3To0q+eSqhyHI2QP9zTLacBsb+3svNPtiLJDixEv1gNJRQS7NiulOdGVKVbdXJDoTr5PM4A7X5F+M27HFvrGqMa16pxsAsf3ZcIkfu0jTwjMmVphQ9XSSjRe1cheMunq/hJTCrE+BFlW4cclrC3n1qOWWK75ivHYvwyTKGB5WRiZW4tQ5IfSSBWx9w283HyxByDKpeMj4VXP4w2fehkug3+8OwXyNndmcoKP4FkZdbuiMTg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wC4G8En8m0TbC/lSC0Y2upf5WeODq65is8iisSovruw=;
 b=U1SUlp77Yfe6WWVNQECfMkyxFdJeA+sZzijsWgKsWiwwylS6a3hIyV2QaEmnRkbogUBdZxGeHHDmab3XGcW4zzpXCBBofv3fX5k0EQ2owqC2nqHB2yvm/Gmod/MII/WMYfXvwo9ZFN/5Qdw1pzeGKg9CYHwp8OioLRhdmVKYiLE=
Received: from BN0PR10MB4822.namprd10.prod.outlook.com (2603:10b6:408:124::13)
 by SA1PR10MB6567.namprd10.prod.outlook.com (2603:10b6:806:2bc::5)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.6319.32; Tue, 25 Apr
 2023 15:11:33 +0000
Received: from BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::4204:ec15:178:b2f9]) by BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::4204:ec15:178:b2f9%4]) with mapi id 15.20.6319.034; Tue, 25 Apr 2023
 15:11:33 +0000
Date: Tue, 25 Apr 2023 17:11:25 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Xiaotian Wu <wuxiaotian@loongson.cn>
Cc: grub-devel@gnu.org, git@xen0n.name, development@efficientek.com,
 ardb@kernel.org, chenhuacai@kernel.org, atishp@rivosinc.com
Subject: Re: [PATCH v15 00/10] Add LoongArch support
Message-ID: <ZEftnVlNuppsLLOj@tomti.i.net-space.pl>
References: <20230418120417.20398-1-wuxiaotian@loongson.cn>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20230418120417.20398-1-wuxiaotian@loongson.cn>
X-ClientProxiedBy: BE1P281CA0214.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:b10:88::11) To BN0PR10MB4822.namprd10.prod.outlook.com
 (2603:10b6:408:124::13)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN0PR10MB4822:EE_|SA1PR10MB6567:EE_
X-MS-Office365-Filtering-Correlation-Id: 48e8ff7d-115f-4994-9f0d-08db459f5acd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: CL5Z6gPd1BzW2fLdCD/daWeSM7WoUEhSW0LBzztCsSoMEOKoePOhbI3MqiXSnhBZSx+OnyyIBvcKTSgylEbeTpKlny4sSyJrEadPfUfZ7RDM9Rvv+XdaoUuR0eTzRWOQ3flP03VAyYBSwvQf5qVdUghqUVRc4Ibr16eKuU9kdaI6GV5iFKOtzLnO8YW7llfouCFUP1/rBzgoZlNndaeU3cYYVjnnmoRF3kLrF4Tjq8H98kXpHxS3iue0LvKf3e3pahIzeod2njl4Wkm76kexuOTf/dYmRDAbLqKujuWAV4GBdK2eSENaKvUFQaoTtZYhC9th/HdzoFdsv/Wz3zxA23rKwKeWY6FBpA5TJH4oqBIr3DGIkFG3mYvJ0QbQnKQDyW11/bOqzoeOqha4DxohTUKAIYYP0z5LqDPQTkyUXAr9T/nMTOkmGMMAxh7kV+yWar+B1tETvecXRpPEHP9bvjWSj5RfjFqS5EJZocboamBG+77Rhn24Ta8D/+tpMXKMddOLeCjVc0hgQ5SX0+qROLaxG8gD/8mutHvibOXo/GdXUTomK+r60Q1CeP2siR3vmFo2oZGiPJi2hsrj3W/M3w==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN0PR10MB4822.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230028)(376002)(346002)(39860400002)(396003)(366004)(136003)(451199021)(2906002)(41300700001)(5660300002)(38100700002)(44832011)(8676002)(8936002)(6486002)(86362001)(6666004)(6506007)(26005)(966005)(6512007)(478600001)(9686003)(83380400001)(186003)(6916009)(4326008)(316002)(66476007)(66946007)(66556008);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?8WPP1e16SwnRhMTrEZ8ZGYhxybwqzC83ZcoOIdzmdmPdpTejv/qDSwUYOsVh?=
 =?us-ascii?Q?qcPAp3GeRHMDO4uE6KX0WiwN1Xuwoc8kMFg5KZRRWPfXgMnKf8W4qTkOF3UG?=
 =?us-ascii?Q?qDhHvx603GLPYXlSrzk8utf2+ArHcZDPdzXhfVwS2SqH15IWwbE7dxvCppRL?=
 =?us-ascii?Q?bR5f909JxJvXeB4gqxhBnsiuWXeHUvuM7YkrYUsGt7uLwtJVkWV3CrBWxqBn?=
 =?us-ascii?Q?C9nRW6XzDAWR/49XvOEi9wJYVINNLMbBm14CQ99ldEO0WRw1EjCIf95hnjrY?=
 =?us-ascii?Q?OXaAKX+CJ/bmxrYT2inGk2ffQabrysdsDuvW0/0OSHZmer4Tg/AGiE4UDT++?=
 =?us-ascii?Q?fS/khsORXbmPreBDLc6FDzmmVBmN4ZGcC0Z0A7ExnYGt8lhN1GyR+QuDpC3N?=
 =?us-ascii?Q?62ka040AtLPO7/xSyfLhuNH+HpoFxjXAJg3YD2JXMq+TsIE0hDnzVUcDNou4?=
 =?us-ascii?Q?RNuB5/Scs+PU/jyVeTmkOow4HWLQFuRUHTGYWE6ugQNLidmDHL/QtDvzB4Wm?=
 =?us-ascii?Q?1yVN98qU2/BSlU2D8R5/bvy0kH5GrMED4SKxTKR/mCumzlIWI+X0P3vr1vD+?=
 =?us-ascii?Q?eNux1RD8Od8iZ9gKsJ4Rt3/ViV/4IOZ1XpPUd6DdcY9ryyfyfHQn9LTi2bNG?=
 =?us-ascii?Q?Y9ddTYCT/d3cTrH+2JFGlMVsngECa5E4KTLgWZ+U0ovG8bpWxhCWJca35A1v?=
 =?us-ascii?Q?be4j9MliGX/JsgSxVoMymAktTpXH1+S+oDCtq4YoW9B+B4mRX147jms5Ie8H?=
 =?us-ascii?Q?PDBwpM3VrmJGpdhxjJSLZdTUBEKpTlDEAWOLZSKN7qWLkT/d+RZaHLnf81Z0?=
 =?us-ascii?Q?lMhJPyTEWEtZx3QhGgT2Mt/WzIJZ8ZSYSYTem9fKDPRtT/TsedObFfUv79Qo?=
 =?us-ascii?Q?TSz9m1mF8WgEeEs1aYmyxxYoKr4XHIgeAkXXaZAbeEzHgwC0taa5wxLfKPyl?=
 =?us-ascii?Q?zpZCn8ZqZvgGfm5tUvtxz6qOEhRaKw0jJAzxtSHW5/yZ9nGxGZjt7xp+HisO?=
 =?us-ascii?Q?TMlFrE0KKa0uiIwY0GkeK62L5+11y+REAleFZPVqr+ZgX+5W0AnlK+Jg5ZdV?=
 =?us-ascii?Q?GaEWCunMuUVhA89pJD5Lj+R3JSF5J3ViGxeP7ZKvr04SUj0TNtzg9GX9gUvc?=
 =?us-ascii?Q?olXfu9tP1i3syBvovVPxILmB6vo+4Tw/Dx5BkSOmhsuoGYN2O4MHoTC858qQ?=
 =?us-ascii?Q?Vz4XvwbvHJesflp997giwrxL11TCu8evVRl4WBMumFXzc3Bg890acnQiAbVv?=
 =?us-ascii?Q?cp6cjSrK6dwQxWUUPTN10Haw5RnNU0lPa++zmQZxda+wCvGMcvZLAZ3kVRqh?=
 =?us-ascii?Q?nYGIDKJdLT5b197qcxO5RbW2QETcaYPJ1rlw6MCN2CCFJl/veBZ0HZlW7CKT?=
 =?us-ascii?Q?cw3aklPvaa53cfTAQlZZc4mMQ1i1HgGXofgCVH+dYEAmPppvWsRz2eMsZ59T?=
 =?us-ascii?Q?frCxlK+3+h9Vz4DCwIoXgRUEFjHNKR286IYTlqKtno8lBlPHECmYLT6ivT4/?=
 =?us-ascii?Q?FVi4lxGojDn4pHWIF09d4vFQj0NXMdA3rOJF5aWBYpzrsVwRBWSjcqGGRBjz?=
 =?us-ascii?Q?IrBji9yYzeQs971HR88OmNj0T3CVUhxCq+UxS0m6?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: ZrlJOiYA0SyBrSrwA/p51ohObLRLthmmdb3gDAfjiBN5Hui9PW2/8VipTSahxh4QmoaUQENf5xSHBj5+jRoW9e9fPK1N7un/k/I+QZ88vg6mmwPNN4aNRkp3TgLwPgDMBcLXubXw45+s2dRUZH1La53X3slVzYyXQzRN+QzWUTqJUApnd+Jmmx7EHuJF9RVXJfx1BBJrsn70DItJ9AA9kGCFaeIW5G4E392sBCodg5NStkLOuPSeAAZTm27q3zBqpSPKFUFIrRlQCHssMCCZkBtsqQmV+UYMaYh0eaDzm3UpHyMukUyh/7AmjFffJ/u6694JUDjCX5y+OEuIAEjK9HIpX27yZ/HWFTUSVS7iZrjmfC+ZjxjF9aZYKAFAFinPcTo3b855l2aFPAQyFHVmvDMZgJpOZITLzLHxXbouLgdCViQg3P2i29n/DGXmUl/dc+eWHqJyHQioZPNyBUJ6jBYw3Y5CTnXhHT6em0gMcTtWQkgQJYY+blipSUivF+Eo/S4nkAiQ9Ql3FDPys9SmufpounUQvqf6Ua4I85lEW2F0K1XeGHg9ZCyhuyjyniZfsfgNEJ8bPd9Pijo8pD5qm39Yoe/bP+fECPXt2ex/1mE47EH2d9X6UfHM4A93NhRdRtuJDE0W8sfOjMg1F8X5mRRX+DOpCNy64NTEwX9tu33j88iFzUp6K+AdrK/r86wzfjoToM7qKhU0Urkm0HtJwerpmJSrSCtsWDyKqg2Q5kw0aw0jCw7wPMgXvGOyrQnxOSes4uOYCFqzbzy/s5WuhA3Kt0GfAiPpQSaocu7JVBblrO5RdTq7GnuoLBq1iVTPtWiJ+HNyyMJWqVD/RspzLGYAL7u8ukBD5m7NxmdE6X1HUiIABu6Tf8gaDVJhMzXJ0Jzorb7uPNVVqzc3THH2JA==
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 48e8ff7d-115f-4994-9f0d-08db459f5acd
X-MS-Exchange-CrossTenant-AuthSource: BN0PR10MB4822.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 25 Apr 2023 15:11:33.1033 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: wYzj2NP4SF+Hpy5j2uCHqt5JVrEaJdUOSpB/ZSBBt5rM22Xp711mol7tXi8rfSpORrvLEg9Q4QhyMTAdEwPbvA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR10MB6567
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.254,Aquarius:18.0.942,Hydra:6.0.573,FMLib:17.11.170.22
 definitions=2023-04-25_07,2023-04-25_01,2023-02-09_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxlogscore=999
 spamscore=0
 malwarescore=0 mlxscore=0 adultscore=0 suspectscore=0 phishscore=0
 bulkscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2303200000 definitions=main-2304250137
X-Proofpoint-ORIG-GUID: ONtsIL-6sGGx_-BOtTUezf46JhzczMkO
X-Proofpoint-GUID: ONtsIL-6sGGx_-BOtTUezf46JhzczMkO
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Tue, 25 Apr 2023 15:11:44 -0000

On Tue, Apr 18, 2023 at 08:04:07PM +0800, Xiaotian Wu wrote:
> LoongArch is a new Loongson 3A5000 CPU instruction set, you can read
> documents [1] or visit the development community [2] to get more information.
>
> [1]: https://loongson.github.io/LoongArch-Documentation/README-EN.html
> [2]: https://github.com/loongson
>
> This patch series adds support for the Loongarch architecture, which can
> compile and run the linux-6.2+ kernel on LoongArch.
>
> Please review the patches, thank you.
>
> v14->v15:
> - Update test code to pass more test cases.

In general LGTM except a few things:
  - please explain in the #10 commit message how did you run tests,
    on which platform, why some tests fail, which failures/errors
    can be safely ignored, etc.,
  - please change 2022 year to 2023 in all copyright texts which you add,
  - please use "asm volatile" instead of "__asm__ __volatile__",
  - all casts should be in form "(grub_addr_t)(void *) var", extra space
    before variable name, instead of "(grub_addr_t)(void *)var",
  - in general stick to GRUB coding style [1].

Daniel

[1] https://www.gnu.org/software/grub/manual/grub-dev/grub-dev.html#Coding-style

