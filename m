Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1ov0VN-0004Si-8c
	for mharc-grub-devel@gnu.org; Tue, 15 Nov 2022 13:17:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1ov0VA-0004Pq-8K
 for grub-devel@gnu.org; Tue, 15 Nov 2022 13:17:46 -0500
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1ov0V5-00025V-Eh
 for grub-devel@gnu.org; Tue, 15 Nov 2022 13:17:39 -0500
Received: from pps.filterd (m0246617.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 2AFHq7Eo022508; Tue, 15 Nov 2022 18:16:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : content-type : in-reply-to :
 mime-version; s=corp-2022-7-12;
 bh=Svt/wNk68/MJf6JFl+We1r4/yH4ON8ztgxSfwgAEYUY=;
 b=Cc0HBXUWLgtByUq3+3tyytw27UVv3j2iHkgxEtTxmH2r2pOnoxWdB56bKxxucalXCf18
 8+WT6vp8EpNI5luhLlqDY3qxsV4zhMFyWO2O5j9hwuXLKKZA3NAb0PVEMcrZ1fU5SSKu
 E9WhaQ34RhNW4DvmpueQXhuReCGaP6uQGfSxYWTJxNgaxG3GO0Rb+Hxyuc0LynNC+kSn
 WbKYjUP0pHuqfu0/k5RTb7u3k66czIwAMr6AbvJ9QF4OJPZIC24x9IXnvm1hTORsWz8l
 eDne0v5vWGljpKE/JCRbURKSpLWsrTgT+VQKJGn2Zk9OL81SwZ6G359oByggos7RcY2Y Ig== 
Received: from iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta02.appoci.oracle.com [147.154.18.20])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3kv3ns2cnk-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 15 Nov 2022 18:16:54 +0000
Received: from pps.filterd
 (iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (8.17.1.5/8.17.1.5)
 with ESMTP id 2AFHNBmC010281; Tue, 15 Nov 2022 18:16:53 GMT
Received: from nam12-bn8-obe.outbound.protection.outlook.com
 (mail-bn8nam12lp2176.outbound.protection.outlook.com [104.47.55.176])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 3kt1xcf1jf-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 15 Nov 2022 18:16:53 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=SI1ZSaCo2sQWe20Y/VLkqQdzPuXkc+dUIUx5aNAMZLDpn5hbxS4qu2xMx+aFQvsxi0WfZvgEZX0Se8/8DgP8KgpyU1ynbxrq4akRiEZQEAMq5xLuQ1RPJFGKeEJzv9C9WspynRCAeW5xIgD1H9r2fgMwzaDdH0PjnGyUmMK2JyxB5CXtI/zNmvE3znMiqLOiHGId6MSwWRcMcQelArhFwcZ7pYxPAxwvoUC3baueXB6+uDtZkJSHrSP8KZU40FDc6GaZDzaw1sKXSsse+mgSkVGkxeePxulWfkGw08Mg9xa7BwxKsLJq90NP8K9BSE3n/2bqj6jO52Z00kzmP/qGWA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Svt/wNk68/MJf6JFl+We1r4/yH4ON8ztgxSfwgAEYUY=;
 b=OtAYcg0Q1XJivIdhxxS/d+LfnE/SrrWkShgjz15GGcKkBtGYPhDTPHRQEbkTRw+nEY88GKFKyyfr0ndnJL/TTLUD/Db3vVhfnKh9g6F/jUebQ79nGZAWh/jr309VKoC3MGfv7eJCJRx8Vv+CWhRQkfrmdxXNXTdwKG/bk8Lr75NB3+jn+Ozju+49BkpmDC6xtrHpo1vVQSHJZ8UsXyqAGPV+Ai2JLhUTJcLeCSSBtyOKfKeTaSQJQmv97CV6yVGmOr97vG5QeAC2Fgpy+jB302pO3YieFl9nQh1/gOf8lcQY8Y2dFk2+WVXkzWBG+h7n8QUl/G/DWh5jCWQjkueu6A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Svt/wNk68/MJf6JFl+We1r4/yH4ON8ztgxSfwgAEYUY=;
 b=BpID3BzK7Ab0+TxeY61B52HRRdj9FRvmZmqSTw/ARVbGS3JJigrrFltOxj6j0/mYclGMcGVmDL5gJtX0pMuQadnZ0imQGAGl7kpEO0sPJmHLTU1H+SrGN10tH/ijNlKqQRvTpSXVzYxZ8+oKN6HWlRM7XpH9azqFmTdKUPqttCo=
Received: from BN0PR10MB4822.namprd10.prod.outlook.com (2603:10b6:408:124::13)
 by SA1PR10MB5885.namprd10.prod.outlook.com (2603:10b6:806:234::22)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.5813.17; Tue, 15 Nov
 2022 18:16:51 +0000
Received: from BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::57f4:23ef:5614:96a0]) by BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::57f4:23ef:5614:96a0%2]) with mapi id 15.20.5813.018; Tue, 15 Nov 2022
 18:16:50 +0000
Date: Tue, 15 Nov 2022 19:16:41 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Cc: 93sam@debian.org, alec.r.brown@oracle.com, alexander.burmashev@oracle.com, 
 andrew.cooper3@citrix.com, chris.coulson@canonical.com,
 darren.kenny@oracle.com, dja@axtens.net, eric.snowberg@oracle.com,
 ilya.okomin@oracle.com, jag.raman@oracle.com,
 jan.setjeeilers@oracle.com, jaredz@redhat.com, john.haxby@oracle.com,
 julian.klode@canonical.com, kanth.ghatraju@oracle.com,
 konrad.wilk@oracle.com, lidong.chen@oracle.com, mbenatto@redhat.com,
 mchang@suse.com, meissner@suse.de, mlewando@redhat.com,
 narayav1@uci.edu, nardini@google.com, nicholasbishop@google.com,
 phcoder@gmail.com, pjanda@redhat.com, pjones@redhat.com,
 rharwood@redhat.com, robert.truxal@microsoft.com,
 ross.philipson@oracle.com, roxabee@google.com, sudhakar@linux.ibm.com,
 zhangboyang.id@gmail.com
Subject: Re: [SECURITY PATCH 00/13] Multiple GRUB2 vulnerabilities - 2022/11/15
Message-ID: <Y3PXiY/Wzd7HAPw+@tomti.i.net-space.pl>
References: <Y3PTtCjpSbg2T9LZ@tomti.i.net-space.pl>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <Y3PTtCjpSbg2T9LZ@tomti.i.net-space.pl>
X-ClientProxiedBy: BE1P281CA0017.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:b10:15::8) To BN0PR10MB4822.namprd10.prod.outlook.com
 (2603:10b6:408:124::13)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN0PR10MB4822:EE_|SA1PR10MB5885:EE_
X-MS-Office365-Filtering-Correlation-Id: 4f5ab983-171b-48d2-2bf9-08dac73590ef
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: 5yEHDTpBzuNxvbXaF3fFePBkryCPIby3oqPqiKRWtuVFhlXpC2rzm8XSK2V+2Djdk5pAdwSzURBxLVKRmlvU0G3EwJ6Z3LgO8pJsSji7GzloRy/lt+fvqifWGupf7mnFpJR6zqwmmsnBqpz80aDCm8VkTpa1BAf9UvnyQNH2Y0SUIb2tdc5yeKkqKgKmCTlVxT84SJ7NdSICIurtGTILxGfrzTQZs2xJsC1ajnPe87nlOxmxahITO1pXtZNtHzBi0v4OPphPyQ/tVqFkA2KP2dBIJ0U6wf4n+IcKcHqMLAIlqpGn0CKN1+84BFq/rC4YKVSjN2goO1+8vCKAvQjSS0XzKPXqTa2GDqEtwI4aYygyxmkJdDYqPtUZCIo6UJctIGZHdL3PwyT96OtGhovjDZIDhz2t44Tk1wwmqo/lZ1ED1ODmbM6S8uYwUQpYwT+7P2RYcDsp9MdfZWrlkytvSC9N03oSSAyWemtvjPtzBNXvrtxABbQ8tMpErRsb58B9YXJTOupFaLpitlO8+btCdQ6OD/j5Fdifhkcub9BEIx17dDXRlkoNRhYsaX4aBg2bbzWDRCkgqx3Sl5HxyD2tzJJ/LlOu5nZwB4vMh9F6tfrOvwgV9bwtw5wY3dl08A5vNGmz+x3foSf5rU0ZsNwOBYBaJzElt7dW5qM4mHisw7pk9qBkumWg5wjtHPi7U3oW1yxT4YnOm4r4ATUkXwl5v/dLN1rDIfAEiV44RaAuvqih7Y9i5cdmzSc+BGqs0kkEknJTQ2MRlcnXCv4J6YQCCA==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN0PR10MB4822.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230022)(136003)(39860400002)(376002)(366004)(346002)(396003)(451199015)(38100700002)(86362001)(966005)(66946007)(6486002)(66556008)(6916009)(66476007)(44832011)(15650500001)(8936002)(7416002)(5660300002)(83380400001)(4326008)(8676002)(2906002)(6506007)(478600001)(316002)(41300700001)(186003)(6666004)(26005)(6512007)(9686003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?FdDhiGYuomdhg0WLdD9i8+YpBf7SkSRMisHxJrXY1xnFDCIydCF7e5f+TDG4?=
 =?us-ascii?Q?e27+9oS1f8NXn5U52Q5Pq+EHimFEN+vKJhRUdCVxDuv3Fh2U/V5dlix7tq8n?=
 =?us-ascii?Q?V8Oqc4RxEO16ha6MHReYad+Bo4FEpCQiNUh0ej5rR8OrN4v35SbIa1B7hfUB?=
 =?us-ascii?Q?J164EWOOeg4UaltuHHe1j1kFoCkkmpTYK/UvFR/ZSgMVUvGf7O/oGns3W3Sm?=
 =?us-ascii?Q?btbmI1WPn4k1f6mmhqPwxcB0Y3DAMwTW1b2Hz+9fK/9JBDmzUgIfTvREn1dw?=
 =?us-ascii?Q?pAZ8O7uPzXhmgnUgpaQiTdKJweblnTZ9yRTS+XgjbuuhCUqgmaZT0Wn++9vO?=
 =?us-ascii?Q?BNQ95HymIyorLU0/50fChmZQDWRdqap8Xc3BXEhYF3WU1yxrOUmBdzDI9MOA?=
 =?us-ascii?Q?+2+SvX27HB4hbYA+eoq8mcRURM0s3k4yJ65MBL3tr6e9DkGrQqncv/1cykJ7?=
 =?us-ascii?Q?ZqHrcwo4uUrfvMjT5LJO4VsnB9jCx8i1InFOILhJ5QlwT+BeCT9Mjr62lnQY?=
 =?us-ascii?Q?R/4SIKtiHZadQFvNCF2t4kSHKJVMaL5HrIU9nMNsURMAyD+OPMXPTYZGzk4w?=
 =?us-ascii?Q?M7avVZMomHfWwRJaWsarW2sREfRNUFJqxMBH0q8RTeknIFgh2Ax5hIlzgvBP?=
 =?us-ascii?Q?B0YNiyHFhcJQpDxzDmQKSJyM//l5lq6ueZS0qHznvKOp5ca3uJv6+RM+NIWB?=
 =?us-ascii?Q?Jg+U6VymSsrXLff2vzTceokPyNtoE+fIAZOEDVD8cWvsWy6QYhcFFRFLOtTx?=
 =?us-ascii?Q?4qHSRJGg/W1WeqF6Y0tFvDMIxC5OGbLU/UVlTPP1RWNd4FDsZmUcDUU2Yl7G?=
 =?us-ascii?Q?0vJ0WesRC4VOUUPtBGXB16e7hP3SALmVssO1BX5HQYqE1kWI/Qxp0GmV82b6?=
 =?us-ascii?Q?X/iWzH+b65CdBsspIXCyptAHRP35tn9duGSuarmhd6wAu8k9s6hL4Oj+iUj8?=
 =?us-ascii?Q?3k/8trGfDsxdqIJnOYln31WWwy/fjtdYmQsS4dhPAVFwvkKNRQJTSG/pAE/o?=
 =?us-ascii?Q?xCqPEPeFxx0BnpJfzo6UTj0WhjzufT6UZZfIriBUJgVO2V+LtQpyiwc7bwkt?=
 =?us-ascii?Q?3N8hvAK/BohCFR6VgLni5vvSimSOhYW1ke03U9tOriqU+1MBa17Le4wE+Gib?=
 =?us-ascii?Q?N1PQln/OHBqnqyen3enU0BABaDr1+cSOL6tZqOH1SQ0LB4E4E8jOt0VF33s1?=
 =?us-ascii?Q?8iPp+mTCPu1tFM+U/VBpjmSUKGPj+wHy9Th0ejv4UmGbIels2HiXAzyv98SF?=
 =?us-ascii?Q?DBrRThsarSA4QQbNDbsUeBOHZPOYaam+DABe9rI4255MLErhO9N5A0yZi04O?=
 =?us-ascii?Q?RZfZffuF3yJ7aZfH0EzlNfPKJbNXn3lkvfuVHVZPnXTIXF9IvQbXy8OcnwyA?=
 =?us-ascii?Q?bPOjWYug/dRM61Yvw2yzr/9ViWM5NJiSZ9+cBs2jH/2XYYzqkzr/p9aXO71C?=
 =?us-ascii?Q?9Gmi0KpeAQBm5a38HpsMIS5avep02AN2J63nOtFwtulD6c8ZP8eW6nh2wajz?=
 =?us-ascii?Q?HjcpJlNPyKDQQ0PjQ4PRt0Qy/yG0y5vMkm5IE+010jCFBKQmOMMC2v40DIOR?=
 =?us-ascii?Q?n8ru1IQ7Bo4tLCaiToQGmPMPhFAYlbTjDP91lIuv?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: =?us-ascii?Q?6TonpTJWBbLHWZ/tiGTnJhUqcqoYh8Jb40eJPsWlzc+dM2mfdMa+LXzxh1ae?=
 =?us-ascii?Q?tXXu+DCwNrigOfDIbQqGJXyfZFGVee4h0jtT4R1/1F19m0e2WNNRLniByMhK?=
 =?us-ascii?Q?AiTHVGy+yrgfiK8sARPmBq335M8lNRx7UkHg72cune4i9A+5EBMIFKwHxgVP?=
 =?us-ascii?Q?KiCvCRSLL3mUUvncV6niI/B20phECcbjn+qID8rHlFTGa0YH1zKTHYNR+LAl?=
 =?us-ascii?Q?ieUXPcLYDhEJa+9x4lNo0awZ3URaNmxtTM+ttLi2P0+dXyO/3eRYBZx35HXN?=
 =?us-ascii?Q?z7OZ1fN6Gb563ql8Eju8tm3IK9csv+6cMbuT9ofY7z4GvPMFQDyzY/nlCBjV?=
 =?us-ascii?Q?ntymDa9337Hh6VQAfAKiyvHFRvqrvjBdUepow3VV2txDOnX1HcWRwmqgK0bG?=
 =?us-ascii?Q?e8MpwhCog7Vy4pfT21DWFNlfCi6LZNiRey7qMTC8Ik3slaAQhQYl3azEQ3nQ?=
 =?us-ascii?Q?j+WnQiaZTR6iHptF4aykBQGTZKQ5hlemr3w57/TJjOFTXAp1OOLq+kw7FVpU?=
 =?us-ascii?Q?iKNH1/wdqwvv2t4m6JoaEagV2RuXHo1Daa49dG0KZ36EsYAxfak8hbRNyXTH?=
 =?us-ascii?Q?n7ls9tZwIa9VWPg9l1nKje2dfrdlS01g3o6TKSVNMVykgBzTaMAmQf5ImI4g?=
 =?us-ascii?Q?DG/YaPESIFyYx7bbpo+P7e7szEqZQW+LtX4PLsWRAk1zv7NRdi2lvghAiMRn?=
 =?us-ascii?Q?+AVt7GRTSXKgqbI9vl++qn7hhkxXei9rXo0Sbcu+j5gkKaqQAkmWEXoNQB1R?=
 =?us-ascii?Q?ETypBOpauyUSAoWrDOd5fGz7H9NPLb0dXV+vaxEuBydnswhblUhkm4qc/woI?=
 =?us-ascii?Q?46rf/weyN+4/3SsxqHX40v1+3/Th+7akvf8NsQQt/ymJ7xZ8WRFtAHfmVn+g?=
 =?us-ascii?Q?bbNYjAwYNA1f9NQs7ntj14JdiHwBXkfq75ICAONBI3SdoBbMp816fZo4vnj7?=
 =?us-ascii?Q?fATNennjsBD0Vc9ZFGa3OERt4Att6fKMuIKT+vv+smhBbh6srXGgJWGumXS4?=
 =?us-ascii?Q?AB7irvZZnUSpfB4HAFt4G92ZOAvQ6U3djcblzTf0GbTItaz9R6K+0RSLdm80?=
 =?us-ascii?Q?CeQWTB2fwm6dgG0xoTECtpqbu//3Xb0k981DW9ET0XCRziLd4Dzebjo3vYxa?=
 =?us-ascii?Q?pRg2maDKSftxFhK5VogP4jWjnboYd/bM0lYxKOok8pe53FRuzA6hbdr1G1+P?=
 =?us-ascii?Q?JyzAq579Sm4sZjlW1uE+8lpmqHSXWISe3PzBpyo87ZFgSH0JoT1Ezgx1P87i?=
 =?us-ascii?Q?FpIL5eDe0gW73TVrgx/MUzJHHF3SywHeoeOt81YNBqemujmmQYrGIkuJ7iQ9?=
 =?us-ascii?Q?TB4MAMicfWEJNqx403gQDsz2ekdz7rj4idyIfOOKJunHQfoXHjGj/sNLUFdr?=
 =?us-ascii?Q?PkUapO0=3D?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4f5ab983-171b-48d2-2bf9-08dac73590ef
X-MS-Exchange-CrossTenant-AuthSource: BN0PR10MB4822.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Nov 2022 18:16:50.6697 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: onXWk9kNECZVKeHMMnTNanK+bqA7nOpcaDVIOYlHzlUua2U9ZgcczGZMYgDbbSpbXlFulUtFtEdo2YAxkm9+IQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR10MB5885
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.219,Aquarius:18.0.895,Hydra:6.0.545,FMLib:17.11.122.1
 definitions=2022-11-15_08,2022-11-15_03,2022-06-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxlogscore=999
 bulkscore=0 mlxscore=0
 phishscore=0 suspectscore=0 spamscore=0 adultscore=0 malwarescore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2210170000
 definitions=main-2211150124
X-Proofpoint-GUID: 6POn_KhlSbZlLyWMMRmWpOd-ZJAA5YuK
X-Proofpoint-ORIG-GUID: 6POn_KhlSbZlLyWMMRmWpOd-ZJAA5YuK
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
X-List-Received-Date: Tue, 15 Nov 2022 18:17:49 -0000

On Tue, Nov 15, 2022 at 07:00:20PM +0100, Daniel Kiper wrote:
> Hi all,
>
> This patch set contains a bundle of fixes for various security flaws discovered
> in the GRUB2 font code during last few months. The most severe ones, i.e. potentially
> exploitable, have CVEs assigned and are listed at the end of this email.
>
> Details of exactly what needs updating will be provided by the respective
> distros and vendors when updates become available. Here [1] we are listing at
> least some links to the messaging known at the time of this posting.
>
> Full mitigation against all CVEs will require updated shim with latest SBAT
> (Secure Boot Advanced Targeting) [2] data provided by distros and vendors.
> This time UEFI revocation list (dbx) will not be used and revocation of broken
> artifacts will be done with SBAT only. For information on how to apply the
> latest SBAT revocations, please see mokutil(1). Vendor shims may explicitly
> permit known older boot artifacts to boot.
>
> Updated GRUB2, shim and other boot artifacts from all the affected vendors will
> be made available when the embargo lifts or some time thereafter.
>
> I am posting all the GRUB2 upstream patches which fix all security bugs found
> and reported up until now. Major Linux distros carry or will carry soon one
> form or another of these patches. Now all the GRUB2 upstream patches are in
> the GRUB2 git repository [3] too.
>
> I would like to thank, in alphabetical order, the following people who were working
> really hard on the GRUB, shim and other things related to these issues:
>   - Alexander Burmashev (Oracle),
>   - Chris Coulson (Canonical),
>   - D. Jared Dominguez (Red Hat),
>   - Daniel Axtens,
>   - Eric Snowberg (Oracle),
>   - Ilya Okomin (Oracle),
>   - Jan Setje-Eilers (Oracle),
>   - Julian Andres Klode (Canonical),
>   - Marco A Benatto (Red Hat),
>   - Marta Lewandowska (Red Hat),
>   - Peter Jones (Red Hat),
>   - Robbie Harwood (Red Hat),
>   - Steve McIntyre (Debian),
>   - Zhang Boyang.
>
> We would not be able to succeed without all your hard work.
>
> It was very big pleasure to work with you all.
>
> Thank you!
>
> Daniel
>
> [1] Red Hat: https://access.redhat.com/security/security-updates/#/
>
> [2] https://github.com/rhboot/shim/blob/main/SBAT.md
>
> [3] https://git.savannah.gnu.org/gitweb/?p=grub.git
>     https://git.savannah.gnu.org/git/grub.git
>
> *******************************************************************************
>
> CVE-2022-2601 grub2: A buffer overflow in grub_font_construct_glyph() can lead to out-of-bound write and possible secure boot by-pass
> 6.4/CVSS:3.1/AV:L/AC:H/PR:H/UI:N/S:U/C:H/I:H/A:H
>
> A buffer overflow was found in grub_font_construct_glyph(). A malicious crafted
> pf2 font can lead to an overflow when calculating the max_glyph_size value,
> allocating a smaller than needed buffer for the glyph, this further leads to
> a buffer overflow and a heap based out-of-bounds write. An attacker may use this
> vulnerability to circumvent the secure boot mechanism.
>
> Reported-by: Zhang Boyang
>
> *******************************************************************************
>
> CVE-2022-3775 grub2: Heap based out-of-bounds write when redering certain unicode sequences
> 6.3/CVSS:3.1/AV:L/AC:H/PR:L/UI:N/S:U/C:N/I:H/A:H
>
> When rendering certain unicode sequences, GRUB2's font code doesn't properly
> validate if the informed glyph's width and height is constrained within bitmap
> size. As consequence an attacker can craft an input which will lead to
> a out-of-bounds write into GRUB2's heap, leading to memory corruption and
> availability issues. Although complex, arbitrary code execution could not
> be discarded.
>
> Reported-by: Zhang Boyang

Ugh! Zhang told me credit goes to Daniel Axtens here. Sorry for this
mistake...

Daniel

