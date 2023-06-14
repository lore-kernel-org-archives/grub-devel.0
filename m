Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1q9SEH-0000vJ-QH
	for mharc-grub-devel@gnu.org; Wed, 14 Jun 2023 11:16:13 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1q9SEF-0000uu-7w
 for grub-devel@gnu.org; Wed, 14 Jun 2023 11:16:11 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1q9SEA-0002VK-Ol
 for grub-devel@gnu.org; Wed, 14 Jun 2023 11:16:09 -0400
Received: from pps.filterd (m0246631.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 35EDDmbp012679; Wed, 14 Jun 2023 15:15:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : content-type :
 content-transfer-encoding : in-reply-to : mime-version; s=corp-2023-03-30;
 bh=9b/8BlnDcH93old+Fos6qZL6zbYOQhABjbidMb73EfM=;
 b=X/8x10e2FcCPIUNibg+q9iVW9Lc4i8JDx4qSLi4H/j1AfkxNPHmRwxhBx0OAs57o1EzW
 T/WgBWFtMN+8bgavXkFUQ4rjrcIkRdvYpHzhEkvjJJhQSbf6EQFDLesgPe8s7tDsFb/2
 eO24x0ihLkq3x3AJK72iNkjDMNm7jcQXL223JRrRmF522qKeLkgJP9CaPjs0yLwO3UfB
 j2aV0HzzoIAFx3mV10NZoUIfEWYPcsNRb/sEXhLIvIZNZwY3H51Uk9GlU4Y5fCCWJmQJ
 cWMlob25R4SfoffwoeR6xCQ5Np51LnrCzVj5InrSYZ6kQ8jB0u6JhoEM7mEllTmhJOTi ow== 
Received: from iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta02.appoci.oracle.com [147.154.18.20])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3r4fy3fva1-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 14 Jun 2023 15:15:53 +0000
Received: from pps.filterd
 (iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (8.17.1.19/8.17.1.19)
 with ESMTP id 35EF6vwf016192; Wed, 14 Jun 2023 15:15:52 GMT
Received: from nam04-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam04lp2041.outbound.protection.outlook.com [104.47.73.41])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 3r4fm5qqwu-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 14 Jun 2023 15:15:52 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=Q5qbl1OxyEbPspHL0oWrBnrZMHz+UOyQXAOhlvNkRYVOyRNWFm3gkmK7iks/H9mftBLjZyVixRKyPkgdghD3DSy2yYCTmkHhtXs6AcpJ0YHRjxx6LxBBgXFdSIDLLPjRV1pADiMJ/DGges77VbcqU89Fx2Rqt3H4wxccZ3cygDtdqPoztCCzuz/Pj8kPOK0yuxA9e39yXxS9IA0U39975GMBIFkMYASBhBEAD+XdisnOJkc8ZwdiV9p4hYn9qVCvKO2xpuTdwsS6d83qD0i7eFt2h2wmw5VPtmnsjaIHJNJu0j7+cfKRe95AGMQsg6/l9PeKRrUGJcu5OKmWofQWBA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xjg3uLPrMLaLdrpJEchAIDoVR0xS2S8lhWzvDkjuepM=;
 b=hkSqx7DYAjTBfFRglVOw8fahANaJiXPUhEfoZfP/3Jf860B7H7BaHGfGZs/2yeCI4rMyaFsXz33sIBsPg8PQ1Xykh+bOgFB2TJ1RTsjjiYLmTP/ZklHgrLP5ODiN9+ORoMUKoWavUhr7155iRP+pM6bFEW6GUXPcZJNEerfgN5Nd47h5Y1sgH0/hDdQK+nEeU3IqYl1QhPPt4igV0g6MFsVqCU+qy9tNj2g0GIRzYZn3lTkmXidCQamjWSzXKNsaTLgq3mkeNTCljaHrc4Lxik8j2IY6MHZDb641er1glHxAdENSz+bfL3msdhE1Ig+Xg/cT/yyIxKveZt9a7eE82A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=xjg3uLPrMLaLdrpJEchAIDoVR0xS2S8lhWzvDkjuepM=;
 b=zJ3QunCE+pKavg+GwNSNh4zYkI+IruonMvoaBT2fyBPiY7FebbottQx3Pyb4wz89iBWu3nGP876/mI3HJ4HnVAC39FvU6reyoRC6YnTa0uYydNWtnGh3akgFQaVUi53kLp/3hJ6dtin0u7JGT+53NDGede15h10++rX1TnvYUz4=
Received: from BN0PR10MB4822.namprd10.prod.outlook.com (2603:10b6:408:124::13)
 by CH0PR10MB4844.namprd10.prod.outlook.com (2603:10b6:610:c0::10)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.6477.29; Wed, 14 Jun
 2023 15:15:50 +0000
Received: from BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::86ed:de25:a973:cae6]) by BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::86ed:de25:a973:cae6%2]) with mapi id 15.20.6477.031; Wed, 14 Jun 2023
 15:15:50 +0000
Date: Wed, 14 Jun 2023 17:15:43 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Robin Candau <antiz@archlinux.org>
Cc: Christian Hesse <list@eworm.de>, Ard Biesheuvel <ardb@kernel.org>,
 The development of GNU GRUB <grub-devel@gnu.org>,
 Glenn Washburn <development@efficientek.com>
Subject: Re: [PATCH v4 3/5] efi: Drop all uses of efi_call_XX wrappers
Message-ID: <ZInZnxU6+hoIXKzC@tomti.i.net-space.pl>
References: <20230523153145.822782-1-ardb@kernel.org>
 <20230523153145.822782-4-ardb@kernel.org>
 <20230612191953.740546c8@leda.eworm.net>
 <ZIdslzoT4Ke6N/67@tomti.i.net-space.pl>
 <706ea8ac-16c3-4985-b6dd-f8c3326b712f@archlinux.org>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <706ea8ac-16c3-4985-b6dd-f8c3326b712f@archlinux.org>
X-ClientProxiedBy: BE1P281CA0253.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:b10:8b::12) To BN0PR10MB4822.namprd10.prod.outlook.com
 (2603:10b6:408:124::13)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN0PR10MB4822:EE_|CH0PR10MB4844:EE_
X-MS-Office365-Filtering-Correlation-Id: eaca8a99-be69-4f88-0d42-08db6cea3cc7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: HxOelRMpSNTEj1pjlJ0hVIRPAUbksGNEOwfvNBk9Fm9EzTRG+TGIf0IKYibNwsBsBYtfaCUcIvB3r8EEx2zmCrG3SQpY+DnTPsVhqStgOeNnXgQX4WO3lnAij7KM7lu1wP1bF2fDj/kQ3kuLvpbTRiWTkhH8Vp8rV2fcNpsNgHDrrPUryIJ5/PGZwWbHpO8zPyMj1tOwND2G71fLHQ66pFdbsn2Y7jTBdae1/YmDwg5cHz8DfxOcW8WeD6EMiamUfDe/PVQXb1d2Mz2J5vQtESo71DUsWEr0oFBBIiSnItnv1syHbzVLVgB4R5e2If5Mj9vBZvWZlbuLvmYRv/po1Uhm845vUwhinI7zjxFUBGmKot7WfgkISIM/OT7IbCE1XfiDNDGr7vTizpdig0FiKoDlZ62s6v8uXhieDnbqckyP/UxXKjoxAF2vPlxw6Vfk1evOyX/mJRtggC1+r9EOppYnihm9BMLWDwbGth30QuHXpeZm/jOjahDAoPcCbCO/+8SRWid/MPZbYawgvgQxZ5rGcI5v0W2FJ5ypZMIw7wCeNQNHXI4zbThrtflG8ZG/tsQOAsJFvit88Sil5I8BgpaJMHy6V9+B1SMSvFwhhyE=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN0PR10MB4822.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230028)(396003)(376002)(346002)(136003)(39860400002)(366004)(451199021)(186003)(478600001)(6512007)(6506007)(9686003)(66574015)(26005)(83380400001)(6486002)(6666004)(966005)(8676002)(8936002)(6916009)(38100700002)(316002)(4326008)(41300700001)(2906002)(86362001)(66556008)(66946007)(66476007)(5660300002)(54906003)(44832011)(67856001);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?vrF6GFI5OhkwvycMZrrDe3zCFUjN2D4K3tAGU/Xuk6YZ8NvRdNGwAUrSfQ?=
 =?iso-8859-1?Q?A8L+mIHsy7FeVPK5TsuamcB6Z9xOoA4wsp07FQ77bt2nzzVp1zVENtvX+V?=
 =?iso-8859-1?Q?dezYj+dYKJeuUwcMeZ9FBCDZUuyjZ+NfL20twyP0gQCEdRLOWEaiyiopcH?=
 =?iso-8859-1?Q?Rs9zQ1GqXKVsV+qlfgB+bpRr78phYB58khAXVq0Oe1LmeMIUnuLlMAUJh7?=
 =?iso-8859-1?Q?VSjp4CI6ISO2SUpcIbdhsiHxErh8EEODX9m5apkfIBTz6+cOPiUE7GHI/y?=
 =?iso-8859-1?Q?chIk5q4O/ION8HmiOL8kYrqyo/pUivg7aCKGNMO0wGYvLzNfTMYj+hb4UY?=
 =?iso-8859-1?Q?1Qrovc9T3inM0TnadyVa+DKSKLO1nSLJfnhPCypw8Xa/gSusKnsny9DkWI?=
 =?iso-8859-1?Q?haNIYVSSya3Ew12rO42V2mP7PTqox1LMmFIs25Mw3Gi1/4shVeuG4N9yjr?=
 =?iso-8859-1?Q?7rg6Adlo8GmcYhMv6FxFYc0p2HXhFVaesehZSgvf2KE/vDusgAm8e4vS3b?=
 =?iso-8859-1?Q?5TJgqHFn83LioAtOQAtHbimVNe5E1FWEpp0BjYcGT7NizFa/oZjc9lR8wQ?=
 =?iso-8859-1?Q?WtDf+ukwnP9N3ZFf4XwEEQthtsxn6WCNpY3wn3ScQWcY6rJYPEkA8a2egb?=
 =?iso-8859-1?Q?ekLQUPaASdarjAHgvHthdFTF0gBLjz6y5s4lwm3Yb0ioaHDkomoDSJl6hb?=
 =?iso-8859-1?Q?ye1cWRTsBmKekkR+ndxCN215CVNAa8+IG+OiSc9jIBJntVxlpaRRl+2vrW?=
 =?iso-8859-1?Q?0s2hGt3FqMwAKp15eDAHV1miw9pdNo03jc8c5grEoYPfd4WKFeexpHgx+t?=
 =?iso-8859-1?Q?TG9E1YR79AzCrZTd8JxQtlYU+mGnBt3T90w/kIfBA38VWbQZ89sZVSOPzw?=
 =?iso-8859-1?Q?D8Zmmj1FNOH5/8CwOcsI9lglUFtJmiHdH+9If5KvREnFJe4fJsWxNbpHLM?=
 =?iso-8859-1?Q?OhoELQd2h5iyyzb1wTpuGixi+JSANAaQQxAF8RESmY/NP+hVOcjkOXIyu3?=
 =?iso-8859-1?Q?7f+utf5tLbh1K4VeS/w7zHEApMWqQqQoWCaqyawGoc0wkNb5il08sap1S0?=
 =?iso-8859-1?Q?5BetdxER+zIDtIpkX0rfDEKMctUsNgRFMkRszdgcWmfsOqPH6V6+aDuODN?=
 =?iso-8859-1?Q?qDi9LrkCSsI79aQ9qOPqS6jyaiK5TqsEU9eM3bcZvBBN6HnAzFHfOgWID3?=
 =?iso-8859-1?Q?u7tW74znY5C7/LckJQSbHJr6tEDVeB9/SgsG5wRPBy2qPeEyWbul/F6w4e?=
 =?iso-8859-1?Q?yWuzICFmhy0HdMV+fqwEcGsn2AgotVOIAGGxDJF3Zp34n2vqsulB+fRWKZ?=
 =?iso-8859-1?Q?6Yg3cV2jUF3kv/Nd/TaeeHzrp8HIQIoqSMwR3ohoGuTGpYskmPZ1vE2JjT?=
 =?iso-8859-1?Q?5QBh5B686OrW42mSh99GzJxlQc8he4GUcugKLATQPe89vYpkT3+l1kjJAF?=
 =?iso-8859-1?Q?yEgsIktWTg2DOpEiTcym9knmCKuG7hrtiE67HXBweaVejHlZ6Kj5N2hRx/?=
 =?iso-8859-1?Q?IHJc8k5BupdniISixc4oOD1/Tboxlo5HTgUrMNLKiDApBa9cLaEnwyZRY/?=
 =?iso-8859-1?Q?sdzO/06js9JY9GaDGItTA7ESSpqphFN2mktx3Ciq47shngboKNu1kBTKG3?=
 =?iso-8859-1?Q?YYCfNrD2O+7CrCSntaOjzswBK+zt3mnJuv?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: lWpkuDWYNOK/t4SOjmjAlg8u2ugFIHaKW1wMx24daeSWrBcDuz3H9/bUujNfFo9vfc/V+OerpvqT1PmpR8bD8GhH97KbFkpEXUa2/6dPMVHpBt40KhCWcn+/tEC8Mxp7DWEQaXyqAa7Hrc21bXCW4oJuEr2G5o8sx4VQvEVtbJRgjGbbTJFJq9drKvHYEXmAFw7OG/IRZtx+NCxtishB02R/HFoafjsUsiuTNT8lBy23o+DtyWvmasefEW8okMDKTsRwfkNk5CUJ+3OxroCNSYAil7Jtw5H/PHJFwNbh13y/hTGxdNjCX/vPz7YPzXjHgrmMtDV+WsLjMGQlLVbj1mvx8PiQwVowj+QAvhA42otBZaTBye+QOlMehcNBFUFDHrqxtX9xFPwKKx8TkH3R1fC2tcjT2A90Z5KNQKvhiC2O5fFVYsBtZnZQG2nEPfdoUJgA52zbb+IW3zaec0YbgWenp/XNcn0UfmLvoBKl0zBlmYSR+85FAqcNoqlD7MQ+w0jzYrHyMXDvyXM7xj8AoopwrJs+W6FE8W/qxaKps16dkz7dL5Ot2fhTh2ywyvpXeAHkSqeTGaYc85gZctNP6vhxxoWZtTV8OjLNF/ueDgMpaazBD3ImBHQU0tsA1tt5KuzWZXGux/FPPYLpKHGD+F1O5bdUjpdpMR5P4ieyQRVa4SmTwyB1JH9JrhtZGAU459MXXS5R6zR4O/7mvdqVYgrmvc+K1/FtP5Ng1Q48yV2sQBf/sLVGUErXhPq3dnpYVyk0YymxzoPhzswj79FdjCoBSW+RScW1+Rat6rJBIYOmanfKjuzZZ8Coj+wAkbtp8g7HCPQ9aSmWj4YmEezAVDs0H10+xEJSbw89nn79aDA6pVst9PJwqqqTSRZBWJp5
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: eaca8a99-be69-4f88-0d42-08db6cea3cc7
X-MS-Exchange-CrossTenant-AuthSource: BN0PR10MB4822.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Jun 2023 15:15:50.1972 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: kvUJ5hcAs7/ejZrYJQzFDamoJ1TTK0tUyncQpcRwgc172D8uEd+YVxHjRzvFcObc29BC2DrJiPjZWHM7e4pkig==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH0PR10MB4844
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.254,Aquarius:18.0.957,Hydra:6.0.573,FMLib:17.11.176.26
 definitions=2023-06-14_10,2023-06-14_02,2023-05-22_02
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxlogscore=800
 bulkscore=0 mlxscore=0
 spamscore=0 malwarescore=0 adultscore=0 phishscore=0 suspectscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2305260000
 definitions=main-2306140133
X-Proofpoint-GUID: 06Bp49pwVSJP_wNhz1S26kJUA1S_P6q4
X-Proofpoint-ORIG-GUID: 06Bp49pwVSJP_wNhz1S26kJUA1S_P6q4
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -7
X-Spam_score: -0.8
X-Spam_bar: /
X-Spam_report: (-0.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_MED=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01,
 URI_DOTEDU=2 autolearn=no autolearn_force=no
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
X-List-Received-Date: Wed, 14 Jun 2023 15:16:11 -0000

On Mon, Jun 12, 2023 at 10:53:09PM +0200, Robin Candau wrote:
> Le 12/06/2023 à 21:05, Daniel Kiper a écrit :
> > On Mon, Jun 12, 2023 at 07:19:53PM +0200, Christian Hesse wrote:
> > > Ard Biesheuvel <ardb@kernel.org> on Tue, 2023/05/23 17:31:
> > > > Now that GCC can generate function calls using the correct calling
> > > > convention for us, we can stop using the efi_call_XX () wrappers, and
> > > > just dereference the function pointers directly.
> > > >
> > > > This avoids the untyped variadic wrapper routines, which means better
> > > > type checking for the method calls.
> > > Building an Arch package from current git master makes the system unbootable
> > > with just a black screen. We did biscect this and found this commit
> > > (bb4aa6e06ee3877110a1dc0eb0d766ffac978993 in master) to be the first bad one.
> > >
> > > As gcc is mentioned in the commit message... We are building with gcc
> > > 13.1.1-1. Any idea what is going on here?
> > Could you provide us more details? On which architecture/target do
> > you run tests? Does GRUB start? If yes which kernel version do you
> > try to boot? Could you send us a link to the GRUB and kernel packages
> > and sources? Etc...
> >
> > Daniel
>
> Hi,
>
> Tests have been ran on a x86_64 laptop (but the issue has been reproduced on
> several other x86_64 machines). GRUB does not start, we don't even reach the
> GRUB menu, nothing more than a black screen at boot.
> The kernel we're trying to boot is `linux 6.3.7-arch1-1` [1] (package [2]),
> but I doubt the kernel itself is in cause as we're able to boot it with a
> GRUB package built without the bb4aa6e06ee3877110a1dc0eb0d766ffac978993
> commit. Here's a working GRUB package [3] and a faulty one [4].
> Sources are taken from https://git.savannah.gnu.org/git/grub.git [5].
>
> I remain available if you need specific tests or additional information.
>
> [1] https://archlinux.org/packages/core/x86_64/linux/
> [2] http://www.gtlib.gatech.edu/pub/archlinux/core/os/x86_64/linux-6.3.7.arch1-1-x86_64.pkg.tar.zst
> [3] https://pkgbuild.com/~eworm/grub/grub-2:2.06.r535.g6a080b9cd-2-x86_64.pkg.tar.zst
> [4] https://pkgbuild.com/~eworm/grub/grub-2:2.06.r554.gc016a969d-2-x86_64.pkg.tar.zst
> [5] https://gitlab.archlinux.org/archlinux/packaging/packages/grub/-/blob/main/PKGBUILD#L60

It looks I was able to reproduce this problem. I will be checking what
is going on in following days...

Daniel

