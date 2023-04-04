Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pjj1G-0003he-MZ
	for mharc-grub-devel@gnu.org; Tue, 04 Apr 2023 11:56:26 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alexander.burmashev@oracle.com>)
 id 1pjj1F-0003hV-91
 for grub-devel@gnu.org; Tue, 04 Apr 2023 11:56:25 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alexander.burmashev@oracle.com>)
 id 1pjj1B-0006Vj-Pj
 for grub-devel@gnu.org; Tue, 04 Apr 2023 11:56:25 -0400
Received: from pps.filterd (m0333520.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 334DwvZP004193 for <grub-devel@gnu.org>; Tue, 4 Apr 2023 15:56:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=message-id : date :
 to : from : subject : content-type : content-transfer-encoding :
 mime-version; s=corp-2022-7-12;
 bh=45io+Bs4NLS6Asv0L2KOhkdMFzKiDjWkRYVd/1OMuCE=;
 b=qesoMPQW64vRZQkD+oTDourfQDM3dwhO3F0FbhRFOQiAM3uUOkd7QK9UYQhw0QkW0jKT
 vWJDzyRNGKqmToC+8q1yuTrnduAx4FXVdCchduxRmJVZFXBlJSTicyZBB96XTRzM2a6D
 NN8m04K0mrTys2k9piNBk+ezelfbFbbWNunHZU9tnPQN4XDOzMPdjSDQlFZ7z6+JqNHx
 1Bmwvclt/6iW3NFyoAu6RAAeW2qabxbQMiwJhKuG4nkVcNRrftaUDQdYwUAuMTmQEu1f
 VuYUCFH5JAnR7r9i4rJ/piSVumlH4QnwjF0/WUKdbLSXZnCPAYRV6fVGttcFTkggCfwU Kw== 
Received: from iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta01.appoci.oracle.com [130.35.100.223])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3ppcncx7br-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 04 Apr 2023 15:56:18 +0000
Received: from pps.filterd
 (iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (8.17.1.19/8.17.1.19)
 with ESMTP id 334Efuj2018227
 for <grub-devel@gnu.org>; Tue, 4 Apr 2023 15:56:17 GMT
Received: from nam10-bn7-obe.outbound.protection.outlook.com
 (mail-bn7nam10lp2106.outbound.protection.outlook.com [104.47.70.106])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 3pptp7b0xn-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 04 Apr 2023 15:56:17 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=a8rIkKQuI1d5S7XsM48ooA9CK37HO5JfFapdE2COiQC352sHA0JuT75yYZxIsvZHO3bDA7A5BhGAIJryfel//VPHxHGizoSOwPrpDgKyZAL/X5kc32ZSFuHEbu8VSUcnmn4UKGB1rFixILgBIBvdeYGB/N78pDcwosp1+LGc0khf2P7PR5aa8pJ1YgviPXWtKCId/3PAQ5Axvi1v/OFciWuthX2BhmGAKkNo+BjvHddbsKwnK/OaDdG7rzcbsYwpTwmFRzcyBnKf00dQyeLOeMo3qwIf1M+hp5Rv2unYv3Jh6MVzT3OMvduzHaEQzYWI9QUDaGQ86ZwrBdj4RjcOkA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=45io+Bs4NLS6Asv0L2KOhkdMFzKiDjWkRYVd/1OMuCE=;
 b=fS/WyjRl3XIGcv5xLgpG2mlI1Z0cWNPOFL1zMg02tfjbv6BgwxdMmcC8avPyaq06I9u7vaGPua8ZCHa5SLibzkoXCtInG0uBhKJ51MaSVfZK3ShFOuRUZpZhoEOZR6Uct64WJXw4tjD933O6cKApcLi1B2+Tz+xW17pfONNcl92sJy+f5PlsqXH8sEWItNXerKqLYN2aBjDA69x2DAAxYqRdfBlrr5FKHBEm5Y8QTDUZbEJS4kERyC4iNmHlUph/AaZXtlT93Bs9sNcg/AMtMg4yQFeETlVm3SWRSQlg2dGB7jnwWzoBHz9mTjSwDhH65NC1VJmdc+5nWsSAAtAjIQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=45io+Bs4NLS6Asv0L2KOhkdMFzKiDjWkRYVd/1OMuCE=;
 b=K0qm6EtXIXXTZr0ykmz45BVjHPpa9qtHpd5SHbliaEJA7Lk+I4iRycxf7m1IgYUcn5UxKPKHTwGvd6g8JFxUuuRPWN0W+ZpOeo4dsfq+5pe3J8hkQZE+RZ1vZs62nfCRywu4MKqlcvE0sbv8NeRQEp3vtMqgX3BVfdPS5PyCwkY=
Received: from DM6PR10MB3036.namprd10.prod.outlook.com (2603:10b6:5:67::33) by
 BN0PR10MB4968.namprd10.prod.outlook.com (2603:10b6:408:12c::24) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.6254.35; Tue, 4 Apr
 2023 15:56:16 +0000
Received: from DM6PR10MB3036.namprd10.prod.outlook.com
 ([fe80::ceb4:d58:c834:5de9]) by DM6PR10MB3036.namprd10.prod.outlook.com
 ([fe80::ceb4:d58:c834:5de9%7]) with mapi id 15.20.6254.035; Tue, 4 Apr 2023
 15:56:16 +0000
Message-ID: <ce9eeca8-98c2-e7f4-d4c6-3240ab0530fe@oracle.com>
Date: Tue, 4 Apr 2023 17:56:09 +0200
User-Agent: Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:102.0)
 Gecko/20100101 Thunderbird/102.9.1
Content-Language: en-US
To: grub-devel@gnu.org, daniel.kiper@oracle.com
From: alexander.burmashev@oracle.com
Subject: IPV4 UEFI grub2 PXE boot, network unavailable immediately after grub
 starts
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: LO4P265CA0188.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:311::17) To DM6PR10MB3036.namprd10.prod.outlook.com
 (2603:10b6:5:67::33)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM6PR10MB3036:EE_|BN0PR10MB4968:EE_
X-MS-Office365-Filtering-Correlation-Id: 71f72983-8e63-4c0f-9f19-08db35251f65
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: bc4PDBMecVmU+2ay4uQV+SRR1ietHsEPMSyaZChSMknA/BwEWN+V+75BsCg/4i+DXJZdE7DNMCY6YkIUXfQ7Bbx8tBhDkopCsOzOWO+cZnPlBLulAQP4EWdC5aEMUqHqU+uCfSG0CDUcECEgnwYSSWgyqtU1aXArGOuKWFw+3eHgevy07kl0DiUYrtOV2C7bM2RENLNwveSNpP479QsNbmE31xjRT3IWhFjyEajamC4SE4FSzZ3csptH3xReP4eRVs3K8NyrQ0+wVoRxb5KSlbhxosZelCy1s1kb/MniY4l5BTL54FpOnTqQ3tCzPTxMB0vfC4Bn7A29skO1XsZhDNtLXrsqu6i2g6k3IcMhKRebZLvqDGDDR1KLSlBlKDp8BvYRHoUId8HSgapqK/AIQQeTbRp8CAyTRNZEOc/W84BANpAyD+5Ac7E3wJvcfOBdmFA0eg04GL1xxlUu5/zihvldpwA6sUDhCWOG7ZysSGWBJDrK8oNp0cfyvjD1cXy0shzwyd3E35xF3OgUqdUUilq4vXlSprMwepQavXIwNCt5B4JjhfzA1kVsG+qj9dkqqPqYies+w/vFgNxrbrlPnYp2y051qHy68vjdyEgRMXUHumlCXsMVbj90I1etKgLd
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM6PR10MB3036.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230028)(396003)(346002)(366004)(376002)(39860400002)(136003)(451199021)(6486002)(966005)(6512007)(9686003)(83380400001)(38100700002)(6506007)(2616005)(6666004)(186003)(26005)(8936002)(2906002)(5660300002)(31696002)(36756003)(478600001)(66946007)(66556008)(66476007)(8676002)(41300700001)(86362001)(316002)(31686004)(14773001)(43740500002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?dUFoWFZ6ck5YQThacTN0a2FKbUlKd0E3NWdoaHlCUUZEMkFhS1lWZGRHSDlM?=
 =?utf-8?B?dng5ajcvQ3JscjN5YW9CSDlxSlFEUS9CNzBLTnN3blVGM3BzQVIrMTEwZ01M?=
 =?utf-8?B?Q3BkVVlBR2ZjUEowWlEwVlIrM1dBSy8zR01RSlhzOXlZWjhYMUMwelA5ZzBv?=
 =?utf-8?B?eVRBeE1RRlZ0MzFocnZwR0dpRE1HL1B4YTNRWStSdWdhOGFaTXEydC9OSVZ4?=
 =?utf-8?B?aFI1SXJnSW5FNVVJY1VnRVF1cUo3TFpLalJpcVNCQUpodkh3UnNzdlRXa3BG?=
 =?utf-8?B?S3dkdllPUFNaM1NtSThPTGZwMTNGN1RpemFwbG5EUXVPbytkbWtxV0FTcWN3?=
 =?utf-8?B?NUQzUWZOOHNnT0xRVEp1QkpiZytsUGVCZmxDM0dJQkM2a2VNcDZMRUIvRlVm?=
 =?utf-8?B?TWkrMzNZRndJdzlUaGhVTDcyWlVqUDNFTTMwN09MdVFJaDVLWFliU0hVYWVr?=
 =?utf-8?B?YklvUGk3UVFCTER0VXlLam5JU1ZhRDNYeGNrRGNhbGc0UllTdUdyaGZZS05t?=
 =?utf-8?B?WmtJd0FhZDIvUEZkamRsT3VjdlR6WFk1SE5UUXppYlgrQ0FVamVyUWdFb1JV?=
 =?utf-8?B?YkpqSE9WZ1RlUEJDNEV4Rlc2QnVCWDhRZlN1aHIzV0dJaUZNbVZ5aUMvNjJC?=
 =?utf-8?B?U1RoaVlBM3lXK1l0NlpTM2lhY3BQKzVvN3plb0ExQlJlaTdaS2QrYTVpa2VQ?=
 =?utf-8?B?cStzTzJSZi9seTVBYWN3eENYVFZseEROS0RBOU85S3BxZ1p0MHljU2tQTWZn?=
 =?utf-8?B?T04zSjVScytHcHdudFRoVlJJRzNYRTJrVkFwUURMaFk3ZUNqdzErbWIxZFp0?=
 =?utf-8?B?UmcvNkhUMnZDQ1BuYkRMY1hzZFFBZUtRT2tWa3NWd3NyeEYyRmlYbEJsOUNG?=
 =?utf-8?B?QmJzckE2QSthamNNeEJpc1ZTdXJVUzlPMThQZHlLTUJrbURJNjhDRjNWNGIw?=
 =?utf-8?B?Zk0yL2ZCZENzL0xoc2oxOGtkbXo2KzBIb2c2dFkvTzRwc3BKQ2YreFpJR0xa?=
 =?utf-8?B?MWFMQ0JXZGQ3bUMrYjExeXJCUnhYckx2ejVPd0pwRDBDMExnOHRXSDZhNitB?=
 =?utf-8?B?UGZ1MDFJQUoyMHNwVms1OU90ckwwdUY0TG9OaElJMmJ4RUxhR2wwTDdIT1lW?=
 =?utf-8?B?K0tZSmZXb1BBWmZvbThkY2srOC80bjQ4dGdvSytjT0Q4VGhpK2gxa1FIaHpX?=
 =?utf-8?B?ay8yeHRGdHNEREdjempRU3JSNkh0d0NXWG9Ta1NUei9SZnNFU1A3OHUzNGhG?=
 =?utf-8?B?VWRueDlabVdnL1BIcEtSMGtubjRINSswUVd0dm5uZVg4M2hFa3ZURkxEK3FP?=
 =?utf-8?B?dlZBWkJveFF4MGVNd0JXMEtsZVY1djJqSGhNMkxEbXhDMHp0R1g1SldtR1NE?=
 =?utf-8?B?OHlCWEJ4b3puQU1nRHFrYWViNXlHVmI1SGp1dmhYdHlGdDFCZWtHOVNZVzNC?=
 =?utf-8?B?VXdYUXhhVzc1RXhSTFdnMldHaDgrcFZJa1pETS9rUVlQQlI1c2ZXLzdOYkoy?=
 =?utf-8?B?cGlBbzltUE5obXdhMzZEeXVrMi9XMGZCY05qVUZLS3FicWFFSHF6UktxaFgr?=
 =?utf-8?B?eXpsdnRqNW90OGs3YWVLaXMwQktrRWlKQWQ2SmVPZytjakFNZHFkTHR3d1Av?=
 =?utf-8?B?TEovczFlNEtac0VCN2hYNE1oamZKNVBkSk1qa0YzWjBrTjNWZ0tXbzQ2WmJQ?=
 =?utf-8?B?ZHkxKzBLWlhpN0N5REJpUEl5czVSN3FOZklhaDZwZC9uRmxCUE9WVndVTWxa?=
 =?utf-8?B?WitqaHpwWHk2V1RNUi9QQVVrYlQ4enhyMHYvMXk0NitZZGlZVlNPYmlmeXZO?=
 =?utf-8?B?UnpncFRPdlhnSjZoY3Bha2VMTC9FTWxONkJ5cWF0VUpTVUxPTHBIc25ZenBI?=
 =?utf-8?B?cDVQdEVjWSsyaE9VWjhLZEJJMktkbkppSmhpb01WTW9JM3Q1UVNDYU9leXVj?=
 =?utf-8?B?SkpuTkRrVnBqSWtjWVZHeGdxenJjdU5YQ2Jwb09hODNnL2dLUzMvYXdNMExl?=
 =?utf-8?B?T2NHdDQvV0dMS1BXTmhWa2NXMDMzazFUT3hET014TlMrREFmL0Z5NjBCY3l4?=
 =?utf-8?B?N2VQazRzTXJEY1A4MnhkMDdMdXFlLytuVHJxNEduZ1VTcjl3WDBaczVScU9p?=
 =?utf-8?B?eHVpSk9pZVVudUVOZ1VVeFYwZ0hpeUhqWE01dW1mcDA0a01XMWNWRGZ4VnFy?=
 =?utf-8?B?bGc9PQ==?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: 6Hpd/qbtfZ0+lxrFxpZUtxg6yjZbLW8kCYQkf2UYW4NogyPEwJT9q8drx5E+Rp9Uz8BXA6FgcZZml9Hr4AqrZyqckFBVK913NubtEqlZ2YNn5Lb/DKTUxVT5uXrAFjh8gUYQGx2QJFVj2bid5L0GvMZ2r4deh5DC1sSIAoBb2hdplcDzknnNUcFO10vHDhD20RBzd4YynSObsr8nfERbXhVKmIhof1JEye5BNhA0ktXzutuFTm57gZuRiDuw/We9OrnYRS52qMgTe8xU3lrPhx8AxscCqwS4EKfIbwdIftlRBj1Xjida8nAJsHPDJmyZGZKLoaI9CIzI8HMiAYxL+dGkVY5+KHAXcBI+2hL/2Pb+CYcQpfurmG4U/7Xc3dP70OgnnTRMthe+KrZZDYyozHvmLXnMGj5buNj1NSkGik/YawyN7x2hnT4HPpj0MLFmZIBQZsjUduijqlHjmB0BXoMxN1eVNHODBFXun5X08GIfkbDMp1+fcshpNatUV4tHYpPb6Kc/KklxvXL+HphkkpN1Xhc4lSqeuegCbwmkbck7T0o5R131CRyYAf/MGgKCU8eiuTQ8wHfP0XXs/YD1odOqyDy5oTfs14H32Dr51rfoUFQHhUMidkLoN2fydNcQ/Zuks13DvRJfO81MrxBNXOEPuFJ04eug+YpSpNntG6d9FmT/ZhSMZQsm08pXmZrZMpIx5AteYgN1doZh02DGYOgHq6SKv7lcN06acO5uAEc=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 71f72983-8e63-4c0f-9f19-08db35251f65
X-MS-Exchange-CrossTenant-AuthSource: DM6PR10MB3036.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Apr 2023 15:56:16.2119 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: YmMSV3G2Sb/lpR+Jvw+8pEC2cdGpCoNQTBsMJfyrP01E4bi8DduIAFVDUHR1jx+LRJfHIZ+s+7yDDaONd78s07WF2BV7vszSFodwJX10dI0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN0PR10MB4968
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.254,Aquarius:18.0.942,Hydra:6.0.573,FMLib:17.11.170.22
 definitions=2023-04-04_08,2023-04-04_04,2023-02-09_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 suspectscore=0
 mlxlogscore=999 bulkscore=0 malwarescore=0 mlxscore=0 spamscore=0
 phishscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2303200000 definitions=main-2304040147
X-Proofpoint-GUID: Djwav6td9WPH5OEgAE61eTbWT_5escKT
X-Proofpoint-ORIG-GUID: Djwav6td9WPH5OEgAE61eTbWT_5escKT
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=alexander.burmashev@oracle.com; helo=mx0b-00069f02.pphosted.com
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
X-List-Received-Date: Tue, 04 Apr 2023 15:56:25 -0000

Hello!
Per Daniel's suggestion reaching grub-devel, since people might be 
already working on this.
For reference: https://savannah.gnu.org/bugs/?63245


TLDR: during UEFI PXE boot + IPv4 grub drops to cmdline, unable to get 
grub config, network is not available. We have a huge fleet of machines, 
and with latest 2.06 we are regularly hitting this bug during PXE boot. 
https://savannah.gnu.org/bugs/?63245
I am wondering if someone else is hitting this issue as well and have 
some ideas/WIP to share.

It is indeed random, it could be 1 boot out of 1000, or 5 boots in a 
row. Nature of the bug makes it hard to debug.

There are multiple machines with identical hardware provisioned at the 
same time, and it is absolutely random which will be hit by this bug. If 
you reboot the affected box, most likely it will come back just fine and 
with no issue.

i was not able to catch any abnormal traffic before it happens via 
tcpdump, nothing suspicious in tftp log, though i might have not been 
trying/checking hard enough. According to grub variables everything is 
setup correctly, so there is no issue with dhcp traffic ?

The exact loop grub2 is entering is permacycling over 
https://git.savannah.gnu.org/cgit/grub.git/tree/grub-core/net/drivers/efi/efinet.c#n68

i was able to reproduce the issue both with RHEL 8 ( rhel-8.7.0 ) grub2 
patchset and with latest upstream grub2.

bug filer for https://savannah.gnu.org/bugs/?63245 mentioned in his 
thread with intel that he was hitting that with one the latest canonical 
grubs.

