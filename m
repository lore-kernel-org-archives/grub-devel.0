Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1q9oXM-00032M-3A
	for mharc-grub-devel@gnu.org; Thu, 15 Jun 2023 11:05:24 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1q9oXK-00032C-Tj
 for grub-devel@gnu.org; Thu, 15 Jun 2023 11:05:22 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1q9oXI-00053s-Ls
 for grub-devel@gnu.org; Thu, 15 Jun 2023 11:05:22 -0400
Received: from pps.filterd (m0333520.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 35FENovQ025262; Thu, 15 Jun 2023 15:05:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : content-type :
 content-transfer-encoding : in-reply-to : mime-version; s=corp-2023-03-30;
 bh=d6bVMAf1gqfCMI5g1K3LptfRV+mz9jE6oZ2VnwsOPts=;
 b=CXVXOaxKwoq6umoUL1TpGCfsuBmcuQL02g1hSWG5A67DA0DWdHuiGKM8j/6reVQVIVBE
 r3tq6XuhTqEwqsFQgn69St/eV3L3JUJ0x073RhvGR6vd8RZ1uCpRofT+dhxjox/2t6T+
 bHuhJKBtfrdIQ85SbAZS07/BmbxipxQaxHU+oILvGtqCbH8KcrurV7LCVUCAB1luW0Cj
 4E9ttm5X4hIPI85EcO26fxrCunmVv5ZcBLDLwN3j/I87uJ6a+wSCgWx85iXTgZFC6ecl
 bkD0+l6oQ1k/R7mc/EAE593Vmo1DWG83MzDWWDWZxep7wfuJOJMGqea/9679Z71iAEOD TQ== 
Received: from iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta03.appoci.oracle.com [130.35.103.27])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3r4h7da9fq-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 15 Jun 2023 15:05:12 +0000
Received: from pps.filterd
 (iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (8.17.1.19/8.17.1.19)
 with ESMTP id 35FEtRRX009448; Thu, 15 Jun 2023 15:05:12 GMT
Received: from nam02-sn1-obe.outbound.protection.outlook.com
 (mail-sn1nam02lp2043.outbound.protection.outlook.com [104.47.57.43])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 3r4fm7b9hv-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 15 Jun 2023 15:05:10 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=FB9KTqoGGhxQ+uAfqQCrJOIIxK5kKg3OL9e4A+vIknOrc13uFHZXUGgtV8V6VOAWKBT2dPxB3TMww3JxBPA2oqnz5FbOD1tEmUyy2VdqBuTGyyLFS1gkQ5uR7lWMh+8xsc+nknz4pamHoeK52mY22E4JMqabC2XVyBSA5yYH5MXP9antyxsYJJK7GH5KatEQlU8shUtgS6BQgquZLh215eT4qVzGA/hOWttMsJUzkFVNWlzAJsKqDLjeaOStPj3WlTvVba5WfAxo2wKO7fR9YHUZ45Xnrjtqu8IlSrIvIIKWQLI3MHQMvcCLoJp1vG3/NA/T6sh4w7Lndqe0jBaVlA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gQ/aP19XMync5xfPR4TibDbPaHaBY/devu9YlQmCVio=;
 b=VwzSL4EmNLIlJwAJmaGL8UGwVSjZFTgz4RrkcbC1zvJ1J5iXRD849/bpQMh3hMkDOJ7Cbq3ahCkwgrO8Kdl50MsFN5GqZYmGxqn+UixOF5AsBG17bmUwYJwOQtfOpuRX+nMN+/9U4CAHlDixSce2JmPCC5hxr+J2FXDzsmnKfRhuMkILy1pdMnVlMMuqEYblejjNnwhWGCuwoNs5DiedzaWt+AR6tuaBoA9yFKGHc41vpZ9ZWarHEknJyZozBcEhKMyV+kke6ZZ0mAHuazNhSKeM2geW2pfz6VdGrzIn3QJf1EsMMUfLMaRzxw80lweVJv7ALUSAunYEYFhCyO11hw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gQ/aP19XMync5xfPR4TibDbPaHaBY/devu9YlQmCVio=;
 b=ryeOLB0hHUfLCN6uyqLl+xevV23QCO4xRpe2RgpgyF19LWj71I63+L/ElDILY0I/yAUNV/9bNepVhZBxtIpCk5iu7dbuOErKbYOQQWc6mbkkuAacBdLxq+qB7qg1NRk/x0setmhmK0vc6bbLQ4/9Cunb6Ie7wohAJnxYgD+YpcQ=
Received: from BN0PR10MB4822.namprd10.prod.outlook.com (2603:10b6:408:124::13)
 by CY8PR10MB6563.namprd10.prod.outlook.com (2603:10b6:930:59::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.6455.46; Thu, 15 Jun
 2023 15:05:08 +0000
Received: from BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::86ed:de25:a973:cae6]) by BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::86ed:de25:a973:cae6%2]) with mapi id 15.20.6500.026; Thu, 15 Jun 2023
 15:05:08 +0000
Date: Thu, 15 Jun 2023 17:05:01 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Robin Candau <antiz@archlinux.org>
Cc: Christian Hesse <list@eworm.de>, Ard Biesheuvel <ardb@kernel.org>,
 The development of GNU GRUB <grub-devel@gnu.org>,
 Glenn Washburn <development@efficientek.com>
Subject: Re: [PATCH v4 3/5] efi: Drop all uses of efi_call_XX wrappers
Message-ID: <ZIsondJJsDD10q4I@tomti.i.net-space.pl>
References: <20230523153145.822782-1-ardb@kernel.org>
 <20230523153145.822782-4-ardb@kernel.org>
 <20230612191953.740546c8@leda.eworm.net>
 <ZIdslzoT4Ke6N/67@tomti.i.net-space.pl>
 <706ea8ac-16c3-4985-b6dd-f8c3326b712f@archlinux.org>
 <ZInZnxU6+hoIXKzC@tomti.i.net-space.pl>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <ZInZnxU6+hoIXKzC@tomti.i.net-space.pl>
X-ClientProxiedBy: BE1P281CA0217.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:b10:88::20) To BN0PR10MB4822.namprd10.prod.outlook.com
 (2603:10b6:408:124::13)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN0PR10MB4822:EE_|CY8PR10MB6563:EE_
X-MS-Office365-Filtering-Correlation-Id: bd4bcea8-b39b-4eb8-9f29-08db6db1e886
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: bqMCvB4GcqO8OXi24G1azO1EPJRJ3rh439RnJDUq77/A1OTbvAkJ7RnsctBnDBRe2wbpHIeV2dE9jSS5pWe5Ppa+u/NfrMSI0LpInSOkCj6Bd4C+86VDuf1pN7elSD4Zi3a0+YwarYVhzt3D1fePcvTNKNFeHYfZoiI/WcOt7uNGW4aMzBS5K+L6jhgndlaN+jVHTt3RF6RoJMCgdKyceK/jRFVBVA6urf4S3EFomcXjjjHcfRQp1uOoHQgzOwEUuFu5R6N0mNdYTVkPdlWG7asHa2sHx0f43hzPUGwHfkCp6Q6Vrcobd1UCbd4Dhnny7BKifv6omXVkgBqXxl/xweKll/YRSVXxRNEZfvqASsGx75hJZayQhFKZqVGfsJNKgUWMQbNq2JU+km/m+ZPRMIqAbMiM0PKIOXBw8gk4PzkqT3o+VClR1SuyMwFVj/xWpsG+EY9ylHFSP8NClbUeFBhgonMhKCfUvLW+19ZHheky9/wTUM/qpbQ7iBPsrnD4fej1PdY6hw/wOmr9SQo1mwAZdDp0LKQVToFZtYGRgQA=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN0PR10MB4822.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230028)(39860400002)(136003)(376002)(396003)(366004)(346002)(451199021)(8936002)(2906002)(5660300002)(8676002)(41300700001)(66574015)(44832011)(83380400001)(6916009)(66946007)(66476007)(316002)(66556008)(4326008)(186003)(6506007)(9686003)(6486002)(6512007)(26005)(86362001)(966005)(38100700002)(54906003)(6666004)(478600001);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?fSXMvXcRI3LlNJfzZJKmLqfw34CeJ4m6jlIcypKuKsL+BeWeSD11ZlG+Ty?=
 =?iso-8859-1?Q?la0zJc8MikH7Yta4+/fPhXFiV5nx6jnQmVapShji3Tib6PYOx3UfcJlVO0?=
 =?iso-8859-1?Q?qlYc5TBc4UAPsUQMWJHR9WgWMlIAKYDxnjpKvu8AkB+T/gFdE2dMe5P2zx?=
 =?iso-8859-1?Q?+G738yzVMVlDGdqqpdcdOspndY0Wm8WbRYZ9f/oD6k+RWxFKnwAaNOHEj2?=
 =?iso-8859-1?Q?056x2BNOopR9/ulgwnQPCRAfMzOQNGKZ3MFiSdZyAF2Aa1O91ynZ/cBI8K?=
 =?iso-8859-1?Q?ZFE15x0NsN514gUCmS0A/+9VxuprIe3I60C9Du7fBgcmGHCNjeOYY5nIly?=
 =?iso-8859-1?Q?lJ5LGOiUhFxor5OYovlApp6qRIp2g92jSIgEPE+Bl9l32wkSZhjiXO8fNV?=
 =?iso-8859-1?Q?8lZM0g1W7tS+4ATnx88w3w9HAdW3H/fbdr/2ZhUu6oizkQ4khpAPkAFOF0?=
 =?iso-8859-1?Q?OJr3l1iTBZ0hXMNnytKCz2LfR54/zzY/C+emzIQWL/+FjbIy68alJTYUTM?=
 =?iso-8859-1?Q?imoFw0kMAdX+bBjRmayZPza61zkDrhJDutDdMsh0Xr6XTFPCBT5OTOEyc8?=
 =?iso-8859-1?Q?Y7GGn6RxY0qRwO6CYnRTTPQ3e44eSWI0Km1eXTghR985qPePL5N6nkiP3R?=
 =?iso-8859-1?Q?x7N7E3+r7+uTLaDcHxk3o87nJzA42ANXMEZKBZypeeKjrqS2UPthce7bli?=
 =?iso-8859-1?Q?nz3WyOIjcxJOUaL2SStCiDTptiEaVg1GeQPW80VbchfJsZjFLsVgfiY/yg?=
 =?iso-8859-1?Q?ZUUU95w8h0E4K22E1k/1fJyGksa3g54getI2sv7AwSZHI9HIU6dkIASgrH?=
 =?iso-8859-1?Q?FFEyWkjrgf0r7mN+Z6ejVHQmXxrWef6vfWxJDmhmJ5EpfJDWVSjaozvcYj?=
 =?iso-8859-1?Q?/O41aSNkahZsh54j472QtIdz/z5n1sxnHdyw9KbJ2m5vMS6/LuN9VI7uLQ?=
 =?iso-8859-1?Q?2AR92IJAUKC2qutYbbje48ij+ZEAWwneHnqE80VN6BSkmiOlU6VrIt06vM?=
 =?iso-8859-1?Q?U+FTNWCwiZOyPI89p3GEtGrxA38J57hVFVTYHNkEyuSAFpKsPuBKgv4PQJ?=
 =?iso-8859-1?Q?zv/BAsjlkL4JeZUIyDJm7vds3Aa338Dlh4AIPDYh7LwLOQXPCclDVoJo3R?=
 =?iso-8859-1?Q?BBI1lBOkvsF7FEER3/V0mXkjp4Rq1XtwHTE3TMpKllZZ9lDYrqIHDRFMIr?=
 =?iso-8859-1?Q?OKgMCJD8lkeyCZcVfT4TIsR0ETpge1X661j2EsUTbmJjwQqz/WMNCO71+J?=
 =?iso-8859-1?Q?Hf2vm05ETz9WYEdbdiBWxhPonYYDGaCxIlha75GPK+lj6EFtLxCFQrRdag?=
 =?iso-8859-1?Q?5nuF8qoXRfl15UYXJ3iRdQEGSy5zTuXc3LJmCHkJo/wPVqwxSgCPGkqvLx?=
 =?iso-8859-1?Q?EkRYMJpQFP21yEyQ4yPuWfR3tURU4GoiCIlKWscNPKCFmXJWW9CXvlvqhf?=
 =?iso-8859-1?Q?IVieIJImrKd4z2lnzkUScfBVjXU62Q9oPojSBCRnAZCMEv3IPW4PSUet2e?=
 =?iso-8859-1?Q?fehzb6T5/sUy1hnsSFFD+A1KomiNwEJurOlr+cl3+5wZ9FwNfTJF83702I?=
 =?iso-8859-1?Q?yYE6ujEARyxQe/KZ3fnl8kbbitM+lBF0BSBDmEQPs4XLVJUtmCdPxo98e0?=
 =?iso-8859-1?Q?7ulaK6LcRXqNfz0+hvoxO16diZn9tlx+Ob?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: QNvo4NPVrtxon1/Jqhs9uo93bxTeFTqo9YCiTEJ3Sl4olbbkZsdNgoyIBm83THtGrbetxBcMvsSNCjsxL7+TmgEDcObNd9Z2lvjt76QxWQxsc9tbRJFA3QLdxnsAnHKPcrYrpuTy+PxppGsuImVN5CuH1veqXlAk/0JsRhhitqUwRwgIVNdCLzjhSXdXYd15mlZCTGbKJ5G2CXJQ+Pr4+6/5l7gZ+pFcE6E3lCeBCzEyEuX/Zj9gmM3nHYT3fEWaWjtGGsGkzaYMlPWgQhZ8d5t6H8dHL7OQcwexW8sSgDc/4asCJIPU/pa7dDO7jTaAQdpDS6rAko/BpToedFtl7AKKBzYai9k13DHCuK3HKRFEc6AtcVz7tbk8BorX3H/0ppzuuAar8Jh8lGIiAQFPo/mD8IGC/AmhWcdc+lXsn4JXyMJGA1TIQKtBO3fdcVYXP7au55OmkZNe85lsDo64V2mIaStbYGlbY+eIj6QG9RYo47VwSoaEILKkiiosJ8RqyHWG2huWujNHmc5hhxeEnNvHox/LvLbnNTZ7jVlqPE+cFKd0cpukDUQnIMJC3Xn0RTuX5kFU5r6BQK+JC298cmK/FUl7+9Ae0QsYFF5DQSI39gsDRVCF0wkr5f9YHK67Q7aEMszKfX7HmTqRfuJdcEv2MAi3Yve5GlCrRE2h+xwH6FEjN70YhCY6rY6wy8KZs+okH/QRzAWgEXw0/34noiYKG0ZeLdZ1cRyUmNN3AL24t2ZXqwmDZ8N35+eWQ1TIIhrCPgY6j6VT2abOIzhEUdIZfpNjlxcrLAuo7lr6fm5dFQ1PfnC9/aWSJWd2IMaffegxivc7waVG3GWGnkGXnfFohbwLUB0POsdAubFCqBE5iI3zvpShEdyiHpEANrz5
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bd4bcea8-b39b-4eb8-9f29-08db6db1e886
X-MS-Exchange-CrossTenant-AuthSource: BN0PR10MB4822.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Jun 2023 15:05:08.2688 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: mXY4s/n0hIQV7GcpC9F50TIz9VPlV16P2oh9AtoFj27gAa98n/kZInLfCyRacYPWbmkkwDAtawBBbgVDYZ5/9w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR10MB6563
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.254,Aquarius:18.0.957,Hydra:6.0.591,FMLib:17.11.176.26
 definitions=2023-06-15_11,2023-06-15_01,2023-05-22_02
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 bulkscore=0 phishscore=0
 mlxscore=0 suspectscore=0 malwarescore=0 mlxlogscore=999 adultscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2305260000
 definitions=main-2306150131
X-Proofpoint-ORIG-GUID: 3TTM3qrWZNCu5dvbPNHz29B2sPynKi-x
X-Proofpoint-GUID: 3TTM3qrWZNCu5dvbPNHz29B2sPynKi-x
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
X-List-Received-Date: Thu, 15 Jun 2023 15:05:23 -0000

On Wed, Jun 14, 2023 at 05:15:43PM +0200, Daniel Kiper wrote:
> On Mon, Jun 12, 2023 at 10:53:09PM +0200, Robin Candau wrote:
> > Le 12/06/2023 à 21:05, Daniel Kiper a écrit :
> > > On Mon, Jun 12, 2023 at 07:19:53PM +0200, Christian Hesse wrote:
> > > > Ard Biesheuvel <ardb@kernel.org> on Tue, 2023/05/23 17:31:
> > > > > Now that GCC can generate function calls using the correct calling
> > > > > convention for us, we can stop using the efi_call_XX () wrappers, and
> > > > > just dereference the function pointers directly.
> > > > >
> > > > > This avoids the untyped variadic wrapper routines, which means better
> > > > > type checking for the method calls.
> > > > Building an Arch package from current git master makes the system unbootable
> > > > with just a black screen. We did biscect this and found this commit
> > > > (bb4aa6e06ee3877110a1dc0eb0d766ffac978993 in master) to be the first bad one.
> > > >
> > > > As gcc is mentioned in the commit message... We are building with gcc
> > > > 13.1.1-1. Any idea what is going on here?
> > > Could you provide us more details? On which architecture/target do
> > > you run tests? Does GRUB start? If yes which kernel version do you
> > > try to boot? Could you send us a link to the GRUB and kernel packages
> > > and sources? Etc...
> > >
> > > Daniel
> >
> > Hi,
> >
> > Tests have been ran on a x86_64 laptop (but the issue has been reproduced on
> > several other x86_64 machines). GRUB does not start, we don't even reach the
> > GRUB menu, nothing more than a black screen at boot.
> > The kernel we're trying to boot is `linux 6.3.7-arch1-1` [1] (package [2]),
> > but I doubt the kernel itself is in cause as we're able to boot it with a
> > GRUB package built without the bb4aa6e06ee3877110a1dc0eb0d766ffac978993
> > commit. Here's a working GRUB package [3] and a faulty one [4].
> > Sources are taken from https://git.savannah.gnu.org/git/grub.git [5].
> >
> > I remain available if you need specific tests or additional information.
> >
> > [1] https://archlinux.org/packages/core/x86_64/linux/
> > [2] http://www.gtlib.gatech.edu/pub/archlinux/core/os/x86_64/linux-6.3.7.arch1-1-x86_64.pkg.tar.zst
> > [3] https://pkgbuild.com/~eworm/grub/grub-2:2.06.r535.g6a080b9cd-2-x86_64.pkg.tar.zst
> > [4] https://pkgbuild.com/~eworm/grub/grub-2:2.06.r554.gc016a969d-2-x86_64.pkg.tar.zst
> > [5] https://gitlab.archlinux.org/archlinux/packaging/packages/grub/-/blob/main/PKGBUILD#L60
>
> It looks I was able to reproduce this problem. I will be checking what
> is going on in following days...

Here [1] is the fix. Please test...

Daniel

[1] https://lists.gnu.org/archive/html/grub-devel/2023-06/msg00092.html

