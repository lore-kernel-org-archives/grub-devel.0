Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nuj0z-0007h4-DP
	for mharc-grub-devel@gnu.org; Fri, 27 May 2022 19:05:05 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:36392)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1nuj0y-0007gt-2o
 for grub-devel@gnu.org; Fri, 27 May 2022 19:05:04 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32]:19344)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1nuj0u-00073Q-Ak
 for grub-devel@gnu.org; Fri, 27 May 2022 19:05:02 -0400
Received: from pps.filterd (m0246631.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.5/8.17.1.5) with ESMTP id 24RDmx8h012000
 for <grub-devel@gnu.org>; Fri, 27 May 2022 14:00:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : content-type : in-reply-to :
 mime-version; s=corp-2021-07-09;
 bh=akHGzkdhqypmcLMup39wfOQqMVFnqKuKJ/90zIY+qZg=;
 b=WCvFky/nHOxaQyW9A4/OmP1MTMy6rRfTXckW0aOyvLwiRcBN3aB8g3g5ZQP8pKiV/dO2
 dPXqMeDfamTb01wYu/JxBy3ODR+s9mmO/MCPHlH2mZrEo1rOhl6leCt+90ytWv+5KCz/
 ZsqHFZSAAXjcwYYeWvdaM4M4DNgCIh4sbRrCVLfqjmIJ9U0rofwfyJrXGaHBPQa+2RAo
 wEcDP6XLwCXa66BjWr39kOlahdY+S8SqjmmiYZ6nOs4fLJhwZ504gM/xEJVSx1JOCp0M
 k066k9lVExMKVoshMIgo5z1JB84HhRTu4r6v8htxAFmUm8Tu+7eOKJOVJJPUrQYe9SwX DQ== 
Received: from iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta02.appoci.oracle.com [147.154.18.20])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3g93tc7ev7-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Fri, 27 May 2022 14:00:37 +0000
Received: from pps.filterd
 (iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (8.16.1.2/8.16.1.2)
 with SMTP id 24RDu2VO003218
 for <grub-devel@gnu.org>; Fri, 27 May 2022 14:00:37 GMT
Received: from nam02-bn1-obe.outbound.protection.outlook.com
 (mail-bn1nam07lp2045.outbound.protection.outlook.com [104.47.51.45])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com with ESMTP id
 3g93x1rwee-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Fri, 27 May 2022 14:00:37 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=KOKXCG4D1Qw21KLUznh0HHBuQywNQvdJ2cMXd0Dxr5bMxBE+GFm06DgnfBvc9+FoixV6Yf6TKiyKvCEv6emHpeeNw7Ai4diDyhsGqOZqD+ySkHoh7Q66HSziQoxX5UX09rrGh09TOow+jp7jWRchBnIidcUpcaRkqvy6JvDPL/dmwbfcWLAHN28kLGT8JrolrSy1JfpqxAV4NU/JAuq3GeD5i4gz4HozEj53yR2zsb4PqNj/fuIKSg012vsxeAreUrM0y905ZnFFcEqIeOc8r9S850Cr5Mw5gNhv74fqZUjdLZSigzgJlL8ETRabmTxwUS7+mVzcRr2MNx+QKuPLTQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=akHGzkdhqypmcLMup39wfOQqMVFnqKuKJ/90zIY+qZg=;
 b=iUE3Tbn9loj/QWaJJM2+NzJA4gswDBNGazvg9Xr+itzrGAE2/oi4JLM0yNlH7YHF0kp//+FCOXztozoD97CwH8YNIgOtWQHgoFmybydqfyJj/GGH17xPBcghXXCGgHeAj6FQNlUPXs2M+ky5QCTV4yI4gbgRwtJNC3CWl+77pK39bZrHxsA5/0bGsFQ8H4/gQnK6hXsYn77Hye1RRmZy22oUrgILMoEVBS4t8b+ufK9+41mleI+SKTyiX6JTxg47OxExuVEZ5Fo8c4/AU5oftKb2oy/nxIBwOqvL4O789m5EbUPbsDqGrBVLKHj+OYQ2Rtv4pYY3u8DF/69H9+XAKg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=akHGzkdhqypmcLMup39wfOQqMVFnqKuKJ/90zIY+qZg=;
 b=esMZZQy+mT9vrbSHWtuOMn5FH5U+WKhbzClktHcQva16NHUQOqSzOxiLQNijvHqwT28Fh/27goUJr4hTrChK6Lp8PppvfbPw2eMSAoTB5VEXICsWrj6bwGTrK1rnJQeQrsGLPtjSlZag1wUbkdKOJNmRB6G95SKrZxD0yKwgs94=
Received: from BN0PR10MB4822.namprd10.prod.outlook.com (2603:10b6:408:124::13)
 by CH2PR10MB4279.namprd10.prod.outlook.com (2603:10b6:610:a8::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.5293.13; Fri, 27 May
 2022 14:00:35 +0000
Received: from BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::b83f:8a21:4959:6d3a]) by BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::b83f:8a21:4959:6d3a%7]) with mapi id 15.20.5293.016; Fri, 27 May 2022
 14:00:35 +0000
Date: Fri, 27 May 2022 16:00:29 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Alec Brown <alec.r.brown@oracle.com>
Cc: grub-devel@gnu.org, darren.kenny@oracle.com
Subject: Re: [PATCH 0/6] Fix coverity bugs and add checks for elf values in
 grub-core
Message-ID: <20220527140029.exfqbgsvjlpyri4f@tomti.i.net-space.pl>
References: <1653593392-1932-1-git-send-email-alec.r.brown@oracle.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1653593392-1932-1-git-send-email-alec.r.brown@oracle.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-ClientProxiedBy: AS9PR06CA0133.eurprd06.prod.outlook.com
 (2603:10a6:20b:467::34) To BN0PR10MB4822.namprd10.prod.outlook.com
 (2603:10b6:408:124::13)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 2ce8c7bb-c71f-4845-cfae-08da3fe94568
X-MS-TrafficTypeDiagnostic: CH2PR10MB4279:EE_
X-Microsoft-Antispam-PRVS: <CH2PR10MB4279EDEA3025ABA20E94B5C4E3D89@CH2PR10MB4279.namprd10.prod.outlook.com>
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: s3jjfsVooazkcEpzJuy/6gb5JbkyWLWulxzTeKaN33ycwK+8LV/Z2rgnyhqtiMhhoGATp1D3aeMgi9ex9wr5IJmWORqFZDGb9fSqbwZkIcxI5KU2ynrK6Wy1IwQWpmWKTuvGZFBwqRW+T4Waf4gF4cRmpFhumzftI/3x7ki5zYQNfASK+mC2dE5WJeGoiBNhdg+1MAjCJHRZH5uccPp4IPY4UDaHSNu1KdaTMwmdfCLjWQYjo/DzVOz3nFHKRRhNI6ONpAvphH5lZwtwWcZPKIuJbhpGz9jo5+kxCbpYmoYYyFgHSfGhXxMTixoWEVih62atlQ6ooywz6FjkhW0BmgRTHUWXqsThVcMm9vdjAqyz23ElpP5LulHzLk8bu2mTK1feCaiKTsuqckb7ju49cCefU65dLJ44lwx3DbLzWSk5/tjG4sA8lDAe5egilwk1WF/t2bnJsvsATQx2CIiF68ITH5hif/QAxb0cEYYKRaCfDJKcnWJFF1yJc4wHbzlwB0g8glGSgF59o+9G33BsMfy+NCucprRawL7t3GixoFQM80r+723aQRHBtoUWk8yh0fRBCOBc+sPt+l3djtcGvOY7jh3AOi4nW9BgMRlwRFedNlBCClnFwwN94udlht5qS5oHc4RurX0KhFdj8KsjEuAhghNqyPhkIK0gi03ri+QJRrTLbKYTXVNh/Qs4bwHtl4IqinV97Cs98ui+8RFYlg==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN0PR10MB4822.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230001)(366004)(6486002)(6512007)(26005)(9686003)(6636002)(316002)(8676002)(6506007)(66476007)(52116002)(38350700002)(508600001)(6666004)(38100700002)(86362001)(2906002)(186003)(1076003)(8936002)(107886003)(6862004)(66946007)(4326008)(83380400001)(44832011)(5660300002)(66556008);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?nOQVi03K3CXy5YpEGnmo/Dh5d7icbWEykAMF5RzDITiLR+W0BnrXO5MV+R4R?=
 =?us-ascii?Q?bDFpGv5a/2HVbZTs7DasE82x9ZzsZV8EvBeStnL1cg3zJk7yr/kfotKNNQr0?=
 =?us-ascii?Q?g3ii78YHUmFhfWt6/wsSXh1vGT95Kn9i6+RsCj2l5Zh8pPiiNHEYXCWE5xi+?=
 =?us-ascii?Q?VO7dpih47+OTay+RQ+IxVRjLhUYzOGqWEchiLGCpb2W1Mamt85x/jbhHmIf9?=
 =?us-ascii?Q?zviGcKPl1t+TNuDniVXt+yO87swf1VtbQaShf5XA4u5asDYRfMoNZG/xcRLp?=
 =?us-ascii?Q?x+9p6tn0d7H9Dv2JFqsC6/8CaZSwpixfXHlByIR70ktGv9BuJ21dmwVvvOEf?=
 =?us-ascii?Q?y3ccrE/vrXlujbKJLP29FvkcBCRslUsc6kscr8eo1lmp0kfntr4H7oxzsGGy?=
 =?us-ascii?Q?vRogiWaeBRp3xKXHBUw/lIl5EtaKYxfo+GARHozm14immSPggR+WaYyv/ftJ?=
 =?us-ascii?Q?TesvptBDHTQPu8X3ICIlME8G0ScbDnkscNE4gwlZEax0S9oy7vZhuEgt6YN5?=
 =?us-ascii?Q?dDTWi5L6cBWZl2UQ6qVoa0o2UNPxMNcLYngQr8vGlDqUY8KZODy05Un3ieHd?=
 =?us-ascii?Q?RM2twHh28qO3mP2ZdT0Vx9WUeVW8T8Z2W6yCVtDoIBu7arNsNekrHAptS9C+?=
 =?us-ascii?Q?BIzaR37b1Ikn/os39atHspD9Fpl3LsMImoVlzHOVP0jko3YVb/ykIACoendq?=
 =?us-ascii?Q?tnF6i+H4yKmQwFWh0iaH1if2mj2Pg4AG2P+6l4zFrhQChvUp4XnUsSTLZajn?=
 =?us-ascii?Q?aug/SeXVCtsQmunNuRlqFrY9Vf719ZSBfXliXk3Hf78tK9Fvu8a3idDvS+/p?=
 =?us-ascii?Q?6YFfQSLJpZ58Z5eOUtOH9f/Ds5MkmhbiMTowrw4rSsdIw2fDeqxXCPvK4U6L?=
 =?us-ascii?Q?v8t23VwJPTiDjjF9g1SprGFWNfyMdEagRsR0jmOtSmJsvFDmrHohUK5iFgM1?=
 =?us-ascii?Q?9PiYQ0LqR07yhvO9IylMCcBm2n4+Bn0B3jWMPI/NwwSRTEQed3uEEph2DTcn?=
 =?us-ascii?Q?uOP6d+k+cNoWuW12UFQhYYRlrGBG/iG5DpsdAVlFMoz5fVvWtHgwBrd2uDiJ?=
 =?us-ascii?Q?jmgf9OjgdWNIz45eooAXtU5SDKmPVPFWkP1/1RJUHwf3K3Sng5uBms+ZEXp/?=
 =?us-ascii?Q?9yydbqJc+kb4ESsdKcc7So8kaA/63ouCfgE5eYqia0UWfBkDSqifdtw5LNWT?=
 =?us-ascii?Q?KWozgr9FkoFb6KtYOOqxBxizByKLMZ0ilUyP7E7c6PCryLKZ2jCNdUGPuHkA?=
 =?us-ascii?Q?NI9b9OLV4d13l/IhiAwXvqeAqRa/5c2loEiOBwICuChSqubkHqF4y+57Au6X?=
 =?us-ascii?Q?UX/qi0ZdhlFlY6YKkkVRJVLBU4PLBySRaovYM8HGYfm/WiZjLTyQZl1gZPGp?=
 =?us-ascii?Q?LlU+TKB6ENMjrmvI2tJbyDdIHTJ3B+Pe9bxPW/pVpdNh3FtWXy7BxyS7+0xZ?=
 =?us-ascii?Q?wTlgM8nuTcuaWgptN9R2KYIGzN59B5jOybIpGRgsJQZ9oOpMSEkNms1lp5zt?=
 =?us-ascii?Q?4fuuiaz834nNH/NApH7D1COrnHgpz0LeC+SsehHzaWR6gfgq5vrF+yUyVBa5?=
 =?us-ascii?Q?oRJZ8KZnedye3WGEU9o/z+ccWeG+/LRfviSLkr8oZQCT2ddFH4k/ZeUkjd/9?=
 =?us-ascii?Q?Eh1rW3sEzFp7LScA/s9aBRoBO34touWTUrfTEo09g4E0BAQ7C4AVQ7SKQQJE?=
 =?us-ascii?Q?asfqQRqXD4pri10MC60MZ4U4URjsv4gN8OOSpjmlyXt8zaTVan2FTYNJ5E3g?=
 =?us-ascii?Q?+mO/a9W4xw=3D=3D?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2ce8c7bb-c71f-4845-cfae-08da3fe94568
X-MS-Exchange-CrossTenant-AuthSource: BN0PR10MB4822.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 27 May 2022 14:00:35.3754 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: jXUHQ//OZFkZwCm4IVE6MkxQNu2GFCwx6Z0iG5bJOoBqL6W85KBZpi3HpCgdbkntJhQT+ecTM9Cv6CtJTqwVUw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH2PR10MB4279
X-Proofpoint-Virus-Version: vendor=fsecure engine=2.50.10434:6.0.486, 18.0.874
 definitions=2022-05-27_04:2022-05-27,
 2022-05-27 signatures=0
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 phishscore=0
 spamscore=0 malwarescore=0
 mlxlogscore=856 bulkscore=0 suspectscore=0 adultscore=0 mlxscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2204290000
 definitions=main-2205270067
X-Proofpoint-ORIG-GUID: UkFhwtfkJojWYotNDrAA8jvfYt1OedQe
X-Proofpoint-GUID: UkFhwtfkJojWYotNDrAA8jvfYt1OedQe
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0b-00069f02.pphosted.com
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
X-List-Received-Date: Fri, 27 May 2022 23:05:04 -0000

On Thu, May 26, 2022 at 03:29:46PM -0400, Alec Brown wrote:
> Coverity identified several untrusted loop bounds and untrusted allocation size
> bugs in grub-core/loader/i386/bsdXX.c and grub-core/loader/multiboot_elfXX.c.
> Upon review of these bugs, I found that specific checks weren't being made to
> various elf header values based on the elf manual page. The first four patches
> in this patch series address the coverity bugs, as well as adds functions to
> check for the correct elf header values. The last two patches adds fixes to
> previous work done in util/grub-module-verifierXX.c that also relates to making
> checks of elf header values.
>
> The Coverity bugs being addressed are:
> CID 314018
> CID 314030
> CID 314031
> CID 314039
>
> Alec Brown (6):
>       grub-core/loader/i386/bsdXX.c: Avoid downcasting (char *) to (Elf_Shdr *)
>       elf: Validate number of elf section header table entries
>       elf: Validate elf section header table index for section name string table
>       elf: Validate number of elf program header table entries
>       util/grub-module-verifierXX.c: Add e_shoff check in get_shdr()
>       util/grub-module-verifierXX.c: Changed get_shnum() return type

For all patches Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>.

Thank you for fixing these issues!

Daniel

