Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qEVF4-0005Ae-VE
	for mharc-grub-devel@gnu.org; Wed, 28 Jun 2023 09:29:55 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1qEVEx-0005AC-Hv
 for grub-devel@gnu.org; Wed, 28 Jun 2023 09:29:49 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1qEVEu-0000Pg-MB
 for grub-devel@gnu.org; Wed, 28 Jun 2023 09:29:47 -0400
Received: from pps.filterd (m0333520.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 35SBT1Z6015522; Wed, 28 Jun 2023 13:29:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : cc :
 subject : date : message-id : content-type : mime-version;
 s=corp-2023-03-30; bh=T0pDv5HkIQCCiY/dhyZxRPDboif0jFcUqlcz/f+QHeM=;
 b=r6IJesXiJ8ua53WIKGE6ueCvtxU9x+cwq/5eeAs+4H1VPP9v/HJMsi2zH3uTrGVOCmJa
 6aJmvleV4bKhJmhzLt302IkIgoG4gb9dCM6T0hIzxbjecsNeXMjCK2Hnofbjs5mVmZe6
 RgP77mPvoEYg6518xenwjE2H7X6dCDwexfqs81joQE7x5fJpbHstcbKaeJetRU2xhmQW
 E0gvl9r0qZMl5CyrLW9z1Bm8JRxLj3+pv49CpuQh88UVHJ2ZiCIyrxuDJqP4tAAGvDew
 KpbIClRqOnVXCFjtubozyikW19MDuWK5CVLF3PLOgfxSw6RXA3X4EAeMIzekBOic+4zv rQ== 
Received: from iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta01.appoci.oracle.com [130.35.100.223])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3rdrhcqk5n-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 28 Jun 2023 13:29:38 +0000
Received: from pps.filterd
 (iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (8.17.1.19/8.17.1.19)
 with ESMTP id 35SDI43H003985; Wed, 28 Jun 2023 13:29:37 GMT
Received: from nam12-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam12lp2173.outbound.protection.outlook.com [104.47.59.173])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 3rdpxc15c4-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 28 Jun 2023 13:29:37 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=ejPfZzZIvzEp+1zMSOkq3W4ZyHBJRhKHrK6G9rrf7GEg4WR93xVC8Bsqnaa3YIQlpMpZnHejVUWe9zDfz9YRKMhsTzRQHaFyTCiwWrTkOtriAIKQp6PyEs9n7I79l6FmuT7eDinhfxVStpN2NeP2ZOd8R9NHdjfkrcVcPJo69IbJMV41fKKU4g/HG9zadB7LjRWc3/f/5IBBIWIdS6DTWfBzPsbUmg3jmaJEs3AS1qjbB6bWVuxPXPE3YupPNBNuSNPbG7lc+y8lJuOBjWT8DQJw0JnUP24HK4wq7ojQ2HO/V3AYRxbbwT/MoD6OTjk9amZUYnmlUKq0f7S4NzEJFw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=T0pDv5HkIQCCiY/dhyZxRPDboif0jFcUqlcz/f+QHeM=;
 b=fX0S502w/c0F7IcAKio1E2uQo95tdrWwb/kLPVK25DfBfYk6E/NxJBo/TWNSJpOSwcuSaRMpaUwFypC7SWOJybjngxUvtfQBcTW6xoJ3ZKBeZOHROCOKUpDa51wZqxci+6QQmlvY4UEXP3IglTGBjUrlufnF214Fk+urOEAF/ObIE+UrNLeaEksKueIY/F66eSl+EN61XR0DMf4wG6rLLXaj2qfR8thGHuf9/r7xIELlHKBRijJmYge+UBFKNZIUOnV7XabUDIlCPryaRk/XdjGvcRs4xOhdTpOaQ9JEqWB2rY/Cztk2OoU7Gzv150oBus/LkZjFzLfjb1Ud/eDFSA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=T0pDv5HkIQCCiY/dhyZxRPDboif0jFcUqlcz/f+QHeM=;
 b=fp8rvUWgNUpBaqzBK4bFLZT0ylYHj4DhTqJtwRnCdNp8qku+91AvbYoXWiC89BcbkP2WrvmATLRh5flExEN/zf5Ip4gQJ/2H14PKPElYZoVMD5UuNYCR8/QnjazWmnUyhJW76gwARktdbdHYerP7vfNqA6X8xhHPEga8wynvgCA=
Received: from BN0PR10MB4822.namprd10.prod.outlook.com (2603:10b6:408:124::13)
 by IA0PR10MB6817.namprd10.prod.outlook.com (2603:10b6:208:43a::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.6521.26; Wed, 28 Jun
 2023 13:29:35 +0000
Received: from BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::86ed:de25:a973:cae6]) by BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::86ed:de25:a973:cae6%2]) with mapi id 15.20.6521.026; Wed, 28 Jun 2023
 13:29:35 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Cc: ardb@kernel.org, development@efficientek.com, dimitri.ledkov@canonical.com,
 julian.klode@canonical.com, mjg59@srcf.ucam.org, pjones@redhat.com,
 rshailu.yash@gmail.com, tobias.powalowski@googlemail.com,
 thomas.frauendorfer@gmail.com
Subject: [PATCH 0/2] efi: Secure Boot fixes
Date: Wed, 28 Jun 2023 15:29:13 +0200
Message-Id: <20230628132915.28651-1-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
Content-Type: text/plain
X-ClientProxiedBy: BE1P281CA0344.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:b10:7d::26) To BN0PR10MB4822.namprd10.prod.outlook.com
 (2603:10b6:408:124::13)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN0PR10MB4822:EE_|IA0PR10MB6817:EE_
X-MS-Office365-Filtering-Correlation-Id: f2b67b12-2071-4933-0b65-08db77dbb6c3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: C46yQoglEKXDct31t5VyLTSGh99ka95AJ+LQOGHeX0+xmR/kC8oicGUBDgsdbJS8DttGB3Vx9UnODGRUUkt5NWR9Nam/zudcl8OhHyJET3NlPh5nFjeyupbetO5YnwtpJfBqqdn12H4EOudjura98N/0TM79SjYleSoz3MXyhqwnxLO2IzjXyK1FZtBFSYG8f7VPPymgASvkLRieRlLFCyOn2NLLLRPyBSNM9o9ImH7yLhEUryKriw7Qy6PIkqO9IJs1K9QOBF//3onTN/VRaN6E3G9MMNIdkPeVfLGkjMImugAxhd3TTweIn0gVg/2D7Yhypsf20e5LAfuMagk17yw8037yTB38+y9kOew/k3E0BNiDVe8Q91Rc9j45ukTmnmKT5F2miH2AAuBzoQbgVqcMdQBEairvoy0Q6TpLKHR8sa39nf9rScsY2uK3O4OELuuVt+bt/i1BqHkbDxFzR1ODTTHwH9qm9sl0tzKIfNOHb6wO+KC4PXgjZQ/4Kd6IOBRBEAhc3MZcPhoP2Xo8uwMgueNWnmNN0KDdEZKU0Ybaz6iQYxV8mpLnMWrQpSVN
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN0PR10MB4822.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230028)(366004)(396003)(376002)(346002)(136003)(39860400002)(451199021)(26005)(36756003)(6916009)(44832011)(5660300002)(7416002)(4326008)(86362001)(8936002)(66946007)(66556008)(66476007)(41300700001)(38100700002)(316002)(8676002)(6486002)(4744005)(1076003)(6512007)(186003)(6506007)(2906002)(478600001)(6666004)(83380400001)(2616005);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?mQcd/eoBYuPDEC3SaAkiTGRPSEjhgte+V0py5kyrNBxzlTePxSDGdd1bU+SJ?=
 =?us-ascii?Q?2SsmXsBt5RipHj1QTSs/hAQ8QOZoRMsUsybXB2y0QkkOlHBOeht7G0/EenNr?=
 =?us-ascii?Q?rQ8fbfJUYulOYCnkYXyswu7kiX+tqm0g1KlAGD6KOVu2QKxN0Bb+X/dhM4nx?=
 =?us-ascii?Q?dO3qI8qQw8yvTVdMs5S8RLJ/A4iT31nLCfOO7whBanYnNUQG27F+LmreIT6/?=
 =?us-ascii?Q?gtvv1hF6Y22nwtoID1Hm9zVLUzVixDH34acMIvsix+Qf8sCRX2mSJ5XjwXTe?=
 =?us-ascii?Q?9xiG+VBqI0yG/ouP70hzV9MXv7Dq72hE7XHs7LLydstP5r1/r84AQHNMF23U?=
 =?us-ascii?Q?m58D8hRdHJlm/JJAr3pXrkdTq+66OlcWRHxlJkP1qye3yPWW39suoXb3PCAj?=
 =?us-ascii?Q?KxYmYruAG2plOHwFSUR69hgjev0qS81VDqKzL0uJSC6ST8C0De6iQPHlTdPI?=
 =?us-ascii?Q?KcZMP/Z/RR8lpgQ8nLUl6xufcySFPxOLDk2+oZKQQRl7mMxgelbx2MuT9brm?=
 =?us-ascii?Q?5zdI5jIQxBM8da/UhJd4U4w25F97iuB5+TVlgmqRSc3/shvmCAx4G0gT+qe/?=
 =?us-ascii?Q?/eLEubPG14C4DQkrM0m+eFv0ZwXEMme2/BatH5RSdSr+uPX9xvLdeWaABDqW?=
 =?us-ascii?Q?B0dDQWpht9eKzY9WlztdwM4BRAtVmw6WtaJo3lV02iC4i7pZorV0PMQ6el5D?=
 =?us-ascii?Q?b41Kdgv0HeUshwFhL10Am1l0S4gls/5trrjdu5XPqTQEkPSSM9mkolgpbOXJ?=
 =?us-ascii?Q?amdCIw+H2lshP3mN7XgzMP0kKsB3mUwcIK9tlox+vAsVPNww+pqU56icXzeq?=
 =?us-ascii?Q?4yO6kIqEI4a9gWyMf3BUMEXJD7C+lpX7QC1jacGbhn+8+3uC+q1hzMSYGqRC?=
 =?us-ascii?Q?VogUV8WTbWAgnlmyhC+/nduZLN1vrlw2YJWplIKdNbOi6bpuJLrg+Sf/4h1j?=
 =?us-ascii?Q?o0Eltd7tyZwqH2DJYcTbKbO7GdAp1bvNg+lJd2SV82k6gyplPAJIgBA5dpom?=
 =?us-ascii?Q?IZqBWAx2XJz8Ddk7HZR8ytooWbtn0pZJAQWcmzFiyJEB73mJAFREIm7TFvPl?=
 =?us-ascii?Q?LOGp+6Pp5DK2ju+HnYRLLNM2XP5weSJu4iqyChFAbYOLJxQCiYw5xwNYjTrt?=
 =?us-ascii?Q?OKtQJO0PyNjLVbJ6FHNDyXKvQI22eRIVUwUN8OIGNqKvMp+na75HJdu4NbFt?=
 =?us-ascii?Q?NYksmLN8LvR2wtqhHio+NfjmaRHtHooP/AQNV0hlEvuEaLiKwZiEqvXpX0dG?=
 =?us-ascii?Q?lGLrnOCYhhSrFj8JCCYj+9FVe9EwEJsqaqIciEW960kF7nkR0khQubq6RxtN?=
 =?us-ascii?Q?LH2tvlpn2rzj1BMhGulu13Jdnr35PtwSIJzvT0biRBaM7gsVVBqx8jFQpmVG?=
 =?us-ascii?Q?uPTy10K2I+6hlzEn2KlrG9yJfOleQ57zw8LizSKs7WmtZP4M1jIExJYmQHCZ?=
 =?us-ascii?Q?IuKsJg9nvqnHJ6Xx+pqRvUhMIlQA1lJWXNhIhnMO1WTiqMyeo2HR60Glwu5s?=
 =?us-ascii?Q?Nw55pf94oFVtPBj+Wdgvh/pvB3s/hAZWsToIYFaRAiC7EbkgROr6fDRTKZl/?=
 =?us-ascii?Q?RiCWMnG6Ke+WIO468OIOAlhvo/Dtf39I/YgVSswV?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: =?us-ascii?Q?4gdUm/eGJZZTfuzgphiUXQQn//aT4yjWD1aw3rFMin4uP8V7dLuKaP97AGuz?=
 =?us-ascii?Q?F8cCpokD3T06+5oo3ioiNLW78y6iTR6zVlWq6O6z1mv/GxEoWpKHh8Pw2yvG?=
 =?us-ascii?Q?mR5dx/GzQz7g7WGyrXD8evtRLUO/yqxPKfg3j8QPXtykNyh3um8iSbreBzrh?=
 =?us-ascii?Q?moFVl6oVQKG7Vwqkxt7FidP+MeNrFNX9NU789KaY/xJoLwdNpzGo+CtWF57n?=
 =?us-ascii?Q?MnZPpy8aLW8gVcH6SAJuxy8uc+n7r1xSo6kABHVV4Ou45UsMPTmZeRfEObSd?=
 =?us-ascii?Q?Ml2IEe5f5NlWnl8mC1KzIwq6DRdxSWd8eLDgG/mWkh83kwDOll84vuywb7kr?=
 =?us-ascii?Q?5bk9pH8FEmGYazxpqlHijvmwfvvwN8zDvfa+0r6TUdWM7n/RnuN5Zme0eNb7?=
 =?us-ascii?Q?sP+xKNYHNcHCbAXWkk+JlwC1vUmI02zUQ55yZgYg0cArh6Is+/BgUJgA+k9C?=
 =?us-ascii?Q?G+r0+00zcq3KN2Rt6S6bPl1vG/wSYo3f+k8hIyxD8Cia5DtLP7UcpPzqCvPZ?=
 =?us-ascii?Q?GgVTBFGE6MiBzizgRr0mFHlwp/4kut9aIrQoU0OfBPQ505DuOsbKbNBDkQ9q?=
 =?us-ascii?Q?r77nC6xg9UyaCkQer1hUxy5KobRrgZn3ex9qG1DKxya7UcGADa5KvcFRlRvi?=
 =?us-ascii?Q?ydh5+tLdxQ1+1k7I8iN8gPpITi1uP9qWKFTXOysSa+i7u6ZRHYf96mUsgtym?=
 =?us-ascii?Q?n/kGQRxRnKssPrG2fOip0AszX1CgBkZtim/UZ4yvHPF2yazq8omp724/44UH?=
 =?us-ascii?Q?upBMJFa1qiEhBugi48ZLLiaFEaNEm92HqVrcenlwUZQ40lfYEYYKUdMBmQFA?=
 =?us-ascii?Q?rS5/6YSL2vGcH4oQm0hFctp7GuVVKShdUTLUwWJtCfA733wSq2o/TxeVU3LT?=
 =?us-ascii?Q?OBD26KuHODEAGuyEINOor8+JSEIfHAfS6lctt4+O8oaitaDRNm4p3zBWhz3C?=
 =?us-ascii?Q?vAQn2XFPIf7StHjA1bZ+OlTLOjroV6Qk5upnz9BZPjU=3D?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f2b67b12-2071-4933-0b65-08db77dbb6c3
X-MS-Exchange-CrossTenant-AuthSource: BN0PR10MB4822.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Jun 2023 13:29:35.3605 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: kIAAzUHH2xwU3V6TMlJIwECn1Q+0nXAE/Ag7kNM0UI27BDUghHGbFacRcs9hh0txfAI6GyK2dwdLULRR/b4jvQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR10MB6817
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.254,Aquarius:18.0.957,Hydra:6.0.591,FMLib:17.11.176.26
 definitions=2023-06-28_09,2023-06-27_01,2023-05-22_02
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 malwarescore=0 mlxscore=0
 mlxlogscore=882 bulkscore=0 spamscore=0 phishscore=0 suspectscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2305260000
 definitions=main-2306280120
X-Proofpoint-GUID: CMUoZ_jcMFneos74S44KsMepaFn6wuAd
X-Proofpoint-ORIG-GUID: CMUoZ_jcMFneos74S44KsMepaFn6wuAd
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0b-00069f02.pphosted.com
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
X-List-Received-Date: Wed, 28 Jun 2023 13:29:49 -0000

Hi,

Here are two fixes for Secure Boot issues reported recently.
Please review and test.

Daniel

Daniel Kiper (2):
      efi: Drop __grub_efi_api attribute from shim_lock->verify() call
      efi: Fallback to legacy mode if shim is loaded on x86 archs

 grub-core/kern/efi/sb.c      | 10 ++++++++++
 grub-core/loader/efi/linux.c | 13 +++++++++++++
 include/grub/efi/api.h       |  2 +-
 include/grub/efi/sb.h        |  5 ++++-
 4 files changed, 28 insertions(+), 2 deletions(-)


