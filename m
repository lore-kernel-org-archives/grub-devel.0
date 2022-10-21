Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1olqjU-0005Z5-Ge
	for mharc-grub-devel@gnu.org; Fri, 21 Oct 2022 08:02:36 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1olqjQ-0005Uo-IQ
 for grub-devel@gnu.org; Fri, 21 Oct 2022 08:02:34 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1olqjL-00073w-KC
 for grub-devel@gnu.org; Fri, 21 Oct 2022 08:02:29 -0400
Received: from pps.filterd (m0246629.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.5/8.17.1.5) with ESMTP id 29LBxqY5007602
 for <grub-devel@gnu.org>; Fri, 21 Oct 2022 12:02:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : content-type : in-reply-to :
 mime-version; s=corp-2022-7-12;
 bh=6YzDLwxKXIhY9PCtAJjrNhbypUTkE8b6CnZevskVVLE=;
 b=KtO4CzENP11y6r9io0xu16TNgy0q3W560yizyBYVOl0EqqGDIwFnwJP5BeQIkPu/7eia
 wgfPvnROuPWrBYlOXq1l8eeXdvkKBFQtCi18NQSKLwzVVGW0qi0DHHWH5kTIVcr+uOnC
 9JoUlQDYjsaGwf6R/BRCMiIq3bimlz1XrvJycozoPXpTgi/up+OXSfzyrOVCp/bKWVXf
 KX8K2+lADTTCK8iLjZ4OLcCN4TGQFdn/fqukQnlxriCctP+E1M//wFKbgGWF8NbW1gBS
 J/U5ySBEjv0LFl8mzHiyFQXuuqSo2bzBjPznmvgMhY64EsgdsXERz7uE37C7BLMk/eoV 1w== 
Received: from phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta03.appoci.oracle.com [138.1.37.129])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3k9awwbf2h-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Fri, 21 Oct 2022 12:02:21 +0000
Received: from pps.filterd
 (phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (8.17.1.5/8.17.1.5)
 with ESMTP id 29L840Mm014743
 for <grub-devel@gnu.org>; Fri, 21 Oct 2022 12:02:20 GMT
Received: from nam10-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam10lp2106.outbound.protection.outlook.com [104.47.55.106])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 3k8hu9pmsr-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Fri, 21 Oct 2022 12:02:20 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=JxoRhMHOfhecspr17h2hcXmgG8SX9t6GvcbZi97CrGp5A41Rew9qdlF3ILBHrD7kIJb3VG5TX0nhILFPPPt50Yh/ZnKzQ+Qzs0lrPPnaT8L+jWRwDlrB4LkA0Lzr76Vve07XUBW/Lh1jvT7BlPFSJ1+kIyD/7THIHqjq53qD1yvjSiUlKbvWEauPUwMnh1AGXSGbDvT20wQbg7xhkA+nfItZwfsK0DYO59UP8pp+MfWhF+5nNA3onskV5q8UpgWnEKcZxPX2ETl3FI1ELphD6Pa9UbeJGBUlmURwAr/ZUVhscfRPyOdUo/3uM7lFnfmwZLH412FerkhMhyri60tnMQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6YzDLwxKXIhY9PCtAJjrNhbypUTkE8b6CnZevskVVLE=;
 b=PAcoT8eQkcvcBZDTWPR3l30Ffo8I+j6sxPCo02NhtTOeQDfp6ExV+F6udiWdQZtC2MyZNmithv5IcTGAHPji4K+oRHJ57YUtzFvaKTZW13ltAPgUxGGZdIU2PTkOKqkLbSG9p8hm+MKI/t7DTHf8BvoOL9RoKUa+VgPkT0ZXTTN72dLyQdDBwkT4ZOKzz2Z9AqXzJS8gOTyJf5PJdoqxWCUCzD2VjqrbCjTUhgIWHONrHkBPoeOXbYsqwBMXXJPrgP78LBJ1qe9m9ayslMUlvTbFQ6tUeI12xLujc2P8UrAGsyMpwXnXues5jyDe0ToFF56m7GLH+Mj8lP8nHGoMOg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6YzDLwxKXIhY9PCtAJjrNhbypUTkE8b6CnZevskVVLE=;
 b=kOEK2BKnuZXOYfnfSbE8mt98Ls51SUFZ/Tez03uYeBmrfBVb+cs0g8uyc4h4XTYyIBjI8AJxLkmuhOT8hRPOY6bconKKOyO1RLVn1DGOLuXBQ4wEtTXE+Rh0Uk/ob/9jBtleuGvuHxKK+qnV5aa+kyfiRNBNJVpe/MlvGIrfg/s=
Received: from BN0PR10MB4822.namprd10.prod.outlook.com (2603:10b6:408:124::13)
 by MW4PR10MB6394.namprd10.prod.outlook.com (2603:10b6:303:1eb::5)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.5723.32; Fri, 21 Oct
 2022 12:02:18 +0000
Received: from BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::57f4:23ef:5614:96a0]) by BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::57f4:23ef:5614:96a0%2]) with mapi id 15.20.5723.035; Fri, 21 Oct 2022
 12:02:17 +0000
Date: Fri, 21 Oct 2022 14:02:12 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Alec Brown <alec.r.brown@oracle.com>
Cc: grub-devel@gnu.org, darren.kenny@oracle.com
Subject: Re: [PATCH 0/2] Fix Coverity untrusted loop bound bugs in jpeg.c
Message-ID: <Y1KKRDoJlwQQkL1t@tomti.i.net-space.pl>
References: <1666300274-2151-1-git-send-email-alec.r.brown@oracle.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1666300274-2151-1-git-send-email-alec.r.brown@oracle.com>
X-ClientProxiedBy: BE1P281CA0062.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:b10:26::20) To BN0PR10MB4822.namprd10.prod.outlook.com
 (2603:10b6:408:124::13)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN0PR10MB4822:EE_|MW4PR10MB6394:EE_
X-MS-Office365-Filtering-Correlation-Id: ac156997-0856-494d-444e-08dab35c1950
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: fKMENNYMAu+NspY6gmdcYnAOl/EdHzUplbhUR13DaJPQkmtGzQTMUpleRjsVLkB0D/NsRLyZBj/n8uYpSgqMVUmTR6DcIFyycalaz/wdgOMnNOVcWBkgWjiLLbuvDMS/HQvSlZ8RNYZ3KjPjn1emanTzEtLAdouDfSNgCDNcjGjMfzkZMQ/HtuRTFRXF0TbBCJM4akytOEgxNWkGKIRm2W5GHmUdR8Powy2vVa70pi14AL2rWty+Eeof0QuSfFANbFFye9j06eMQ+d+L2cxThtAWyx8wD3DP3OG7NWhrNuC0oOYnIrx5+kBJLJZW2l7TzHdQRA8Qj28/FHjD4gfpoS5XssnSnpfEXJYoSxtEWQL1dGXUOhz44ADe+d8azSFz/GhIEERHuPaXIgPzAbsY6u8+B4ohTl1b0/9wBJ+aPXxe7a1wv07jomp7NovZ0nQLpMD2wyHns/TrbL27NpIbVSnEaebTVPCzSX2qenwEbwnepMaqoNGQi3+nL5Vt9mWH5G+Mn2swCApLiMFldiwyYWc57QkF88z6hFxN+n2bqA3p/EgPW6r2rbJrHNaSyTz0PF3mXwIvSJ9TCDoO++tk3vPFsykGJlnWCPmBsDtr9pKf7v3j6Mp5Odi6nrhnVo5ByHFiQGIY2WhBgJH8LG22w2JJEkqLPLP5uwlfYIeGn0Dlbt1pFiS1e6Vc3nJXnatOB++MzKcNYkDIzVZZk2DtoA==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN0PR10MB4822.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230022)(39860400002)(346002)(376002)(396003)(366004)(136003)(451199015)(66946007)(41300700001)(83380400001)(6506007)(6862004)(6636002)(5660300002)(66556008)(316002)(8936002)(86362001)(9686003)(186003)(6666004)(44832011)(4744005)(26005)(4326008)(8676002)(6512007)(107886003)(66476007)(2906002)(38100700002)(478600001)(6486002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?98j/olQ+650IWjv7IeguUVB35T0q/TNnHm/DQddfYOEr6LMbRayAKZzXBHg/?=
 =?us-ascii?Q?fRNWlvKtBBxthz1rYLJApKA9kv7gcIIWErpVClY30NJISsz6QrYXlDpjdQMA?=
 =?us-ascii?Q?2VEYLIcYdGmGjPvl0l4y4blK3IrYi2RBscRRXQSbo8pFwkt+INQB9e6eF14Q?=
 =?us-ascii?Q?Cpt6ABpSioEd4p+3tAE8J1cF+fE7Q/gOtBKD8TNClVHmyXjIcTrg44VRJtLk?=
 =?us-ascii?Q?yZ2a0guS5j3N5XMdjve5nAkHDiJRBdvS8Qww9+VYRx2D441FkW6Xy9NgE68K?=
 =?us-ascii?Q?5i7FHSRoygVjuscXjYJKILaS3jOcT8cyACdkh25ev24LuSOZwRIkAShYJRcR?=
 =?us-ascii?Q?+RlWm1DJ4yEVnMuqTOHoEsWE7jM6JkK9ISKe8fuJ1Fh0v8exEhaMlV/HJCNB?=
 =?us-ascii?Q?JcfYtjNsYVkC9BgPss4UEusW0d7pLYlbMlck4qKZuhzcBFyIc/bhL05bb2up?=
 =?us-ascii?Q?Yq9wH5r8qOha0DtRRuy5qEMRemV0xpCDmTPR3DvuD9FQ8sqv+2A3jwCbMAvP?=
 =?us-ascii?Q?RE3qBfeMlof0vf0xfMEjnSN1YgmN7++rumesIHFBtEmRZayr08ZFPiEquMH2?=
 =?us-ascii?Q?XI10Kkp62ssDeWwODoxeN3Q7wYwxLLDZCKqiD7xVxZ36BtUXX0tY4ykyZo6x?=
 =?us-ascii?Q?3SoVnoCk1CYJXtsvNIiB9bHbAfW3RRUuqqDih3xl1pL1KzOfMueyWd9Fo7QZ?=
 =?us-ascii?Q?kIpKFtjPqomDpvErOInIB8PBWr0NmNfPIZ/sKhFaQHfezznz0HTUmdl2UVUE?=
 =?us-ascii?Q?LmFj4oW1I9D4O42yFgYdbpb2SN1jOGBsE6D4Niri8Yd9JZuQU0tQRcqXO8vW?=
 =?us-ascii?Q?9475cJyQ7BmOnE5nEwMgFbpnu79sZbTUyGru9ml99H+fO3+RK+NHtGU/d8Zy?=
 =?us-ascii?Q?kxK56aj9U3lDxzQgxc8VJ5BXSGOkedCtpiHSkPvEOuRD9HvicNwnJ03NLO7U?=
 =?us-ascii?Q?comslSUZHb12OQZexvPVUVwgzDTEXDoFOZqdU8aS8bOYpnfAMgumhsMaA4gp?=
 =?us-ascii?Q?VQaWpOfszJAnd2gPq/zSrYuZ0rpQ8dAGa8cLwHYX0sAhMsJWK0CC5mWbYGpO?=
 =?us-ascii?Q?FPLkeube42olGoGSVVfQP2dMoDRl/XkP3xe4IT/WecbnkJvphXw84rqetHFi?=
 =?us-ascii?Q?oI2O/LvxTiCfeUub2fasQdi8XwMe+Hhrras0l8HQ+kY6i5McVxsU8Gd5aV+L?=
 =?us-ascii?Q?M0EIYn/YqUVXix2KkzlC0NG6BsND+6dlmLdP9doMsuBe5a7Qb/ik8F1p4JT5?=
 =?us-ascii?Q?ukaM5COXUUBy52VqnH0Nbf3PtQranoDdtmfhl+X5MF9ISSDBZ8MZsE6yIcGR?=
 =?us-ascii?Q?4QhzVvK2VC4/aX25iBBTYghD9LVKNsa8IJkJgmzqk5+Bxd7hbtd2//5C9Av4?=
 =?us-ascii?Q?Yvn3wfYENXXZ3kKum01BO9bmoAuEJLJ19S6L83PgI9+qCBkEMLpVXFk0KK/B?=
 =?us-ascii?Q?I8bR48hggfi4g/HHXRxUfs0X0mzA86vx48PCjIfhVaStAWsR/g4T3ZzAILDk?=
 =?us-ascii?Q?ZUGHbMd0JXXtJGsYmzStWIGhw76Eio8hXU7vPKL6vyUqCcm4ms8JITlhrJpf?=
 =?us-ascii?Q?wBtod8f6YcrO6c6mdaIO81bl4nwK6UvmQvLHizdr?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ac156997-0856-494d-444e-08dab35c1950
X-MS-Exchange-CrossTenant-AuthSource: BN0PR10MB4822.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Oct 2022 12:02:17.1275 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: laqXE6ADGe4mgLN3VRiZ4gGFh5Zp5jbeB7+17NiDcUmlmiEWuJxy4Ta0sce8Oj45DptaisH5mVt8dJfr4Kp7Iw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR10MB6394
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.205,Aquarius:18.0.895,Hydra:6.0.545,FMLib:17.11.122.1
 definitions=2022-10-21_04,2022-10-21_01,2022-06-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 bulkscore=0
 mlxlogscore=762
 malwarescore=0 spamscore=0 suspectscore=0 phishscore=0 adultscore=0
 mlxscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2209130000 definitions=main-2210210071
X-Proofpoint-GUID: sMCES-NoQnhtoHoq-neOONnIfYEoVnyj
X-Proofpoint-ORIG-GUID: sMCES-NoQnhtoHoq-neOONnIfYEoVnyj
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0a-00069f02.pphosted.com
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
X-List-Received-Date: Fri, 21 Oct 2022 12:02:35 -0000

On Thu, Oct 20, 2022 at 05:11:12PM -0400, Alec Brown wrote:
> In grub-core/video/readers/jpeg.c, Coverity identified an untrusted loop bound
> bug. After resolving this bug, a private Coverity scan identified another
> untrusted loop bound bug in a different function. Since this bug only shows up
> after resolving the first bug, there isn't a CID for the second bug.
>
> The Coverity bugs being addressed are:
> CID 292450
>
> Alec Brown (2):
>       video/readers: Add artificial limit to image dimensions
>       video/readers/jpeg: Check next_marker is within file size

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com> for both...

Thank you for fixing these issues!

Daniel

