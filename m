Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1onlGN-0007io-6m
	for mharc-grub-devel@gnu.org; Wed, 26 Oct 2022 14:36:27 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alec.r.brown@oracle.com>)
 id 1onlG4-0007fQ-T7
 for grub-devel@gnu.org; Wed, 26 Oct 2022 14:36:10 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alec.r.brown@oracle.com>)
 id 1onlFw-0003EM-4v
 for grub-devel@gnu.org; Wed, 26 Oct 2022 14:36:08 -0400
Received: from pps.filterd (m0246630.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.5/8.17.1.5) with ESMTP id 29QGUQM4001643;
 Wed, 26 Oct 2022 18:35:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : content-type : in-reply-to :
 mime-version; s=corp-2022-7-12;
 bh=xN9Wd7x5jZpRvTATQm5M7oUzPEJsv8c9g7vaJ6wLRpc=;
 b=VNiUucyP2WEj9uB92BtFS6T3r2m9oSbX0mUE9xAO6k+Q22T6IcfTadCPzWNLI7lB2fer
 ihTAdoMvGtt14a3nP1YMcIeZZvfkHE49rrT+Df1fLeCcGoxWqatcUZUvdWoCCnGqsfrb
 Uc4heiDFuQ4BPihjwrO9Vrd3/oXPLdh8lLrQD8C6ufg3rE2UBAQPckFQlWecI525eCVX
 im4dqIGhdMB2iplCEmtwlv8v36jKQ2VtrqJ1DVwbZUMoOM8s/n2SKq1BcqRsXgnTjkiM
 z+N1AJlqEe+fx4GS46fEYfDP4/7iR1Tf5ORG+0JnRzW6enMygxedOtInFD+sBcj4K46+ rQ== 
Received: from phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta03.appoci.oracle.com [138.1.37.129])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3kc6xe6rr7-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 26 Oct 2022 18:35:54 +0000
Received: from pps.filterd
 (phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (8.17.1.5/8.17.1.5)
 with ESMTP id 29QH7RGX009554; Wed, 26 Oct 2022 18:35:53 GMT
Received: from nam11-co1-obe.outbound.protection.outlook.com
 (mail-co1nam11lp2177.outbound.protection.outlook.com [104.47.56.177])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 3kc6y68jdg-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 26 Oct 2022 18:35:53 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=atyJumkja+2OiVlaUUUstcLuSeL2N3IT4ZGpkVYE1VYw3KFa//Wm9zQNXumxG2nfPq7RFnHCJjRYVG+BFOF2H5GyVLOCC6lu/o4NsAY1m/K6V0Ff/71ijyBrkMfTSsKbPsMc2iDn9S4TH9d3yCXCbDjFSqESrQPRlNzxlmr5vGLsTe7YZgMECh5pdF2aTZ3uH82Dd3hsJoDB+GRKQM4POSG5IISp5CE8HC4kGCu0RwGNYXKSVpzhPViESf2H1V5fFFFilVHIRnCdzqF5an21nf+xP/Nnx01V4+fPoVRvQs9asaj9YqUpKzYao3exE9BS51qD53I0ktxR1op/DLkP9Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xN9Wd7x5jZpRvTATQm5M7oUzPEJsv8c9g7vaJ6wLRpc=;
 b=Nc6k/6fx93n2YMCZsJqPvBPJYD5q8rJofywoNAiwjwvaUp72G8ENZtrJbDOVCLa27wPup/jgHCwzMwWkhSR53jsftG+37tpEZGOQ/rZBVFz66JlwT9nniY97EYcPUX1QMmxr0Fec+pAHUY25kv8QdpC9FjQ119LPPghp6+ee4FaDcZl6wPp5Z0/g3Zr84KU5DG1/Mc/NuhVqwIfG+xAqvkPdmqgTBa6PKYK/8eOpzgiiEHT28fpyImEXpbekLqybmp5RwngztVRUNYF+YK4v9AEuqsmO7qNWIMfCabReOGlcBbdvqwClq+WKqjDOfzp7hC4c4l3UqpGQkPCYl7y5zA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=xN9Wd7x5jZpRvTATQm5M7oUzPEJsv8c9g7vaJ6wLRpc=;
 b=gTI7dPS02Rx0HVup5NSyVg8qbvM1m+JEerCgOCpoyYXIpK/qKtf3nZS4k9r9EwNu7RU/iyo57d74tA0dHYuXjhonhUsBMQnPPDBqkympRd/MGN/41tdQe/8mc/fBDl8zeAAnntsbXDj4GMkm6QaCaJTfnI6CmwpfVhVzEjMvfx0=
Received: from DS7PR10MB5974.namprd10.prod.outlook.com (2603:10b6:8:9e::10) by
 BL3PR10MB6091.namprd10.prod.outlook.com (2603:10b6:208:3b7::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.5746.23; Wed, 26 Oct
 2022 18:35:51 +0000
Received: from DS7PR10MB5974.namprd10.prod.outlook.com
 ([fe80::f0e:cf3c:b204:e30f]) by DS7PR10MB5974.namprd10.prod.outlook.com
 ([fe80::f0e:cf3c:b204:e30f%5]) with mapi id 15.20.5723.033; Wed, 26 Oct 2022
 18:35:51 +0000
Date: Wed, 26 Oct 2022 14:37:49 -0400
From: Alec Brown <alec.r.brown@oracle.com>
To: Daniel Axtens <dja@axtens.net>
Cc: grub-devel@gnu.org, daniel.kiper@oracle.com, darren.kenny@oracle.com
Subject: Re: [External] : Re: [PATCH 2/2] video/readers/jpeg: Check
 next_marker is within file size
Message-ID: <Y1l+fXvqydJXDXYH@alec-orcl>
References: <1666300274-2151-1-git-send-email-alec.r.brown@oracle.com>
 <1666300274-2151-3-git-send-email-alec.r.brown@oracle.com>
 <87y1t9jnct.fsf@dja-thinkpad.axtens.net>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <87y1t9jnct.fsf@dja-thinkpad.axtens.net>
X-ClientProxiedBy: DS7PR06CA0030.namprd06.prod.outlook.com
 (2603:10b6:8:54::22) To DS7PR10MB5974.namprd10.prod.outlook.com
 (2603:10b6:8:9e::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR10MB5974:EE_|BL3PR10MB6091:EE_
X-MS-Office365-Filtering-Correlation-Id: 8d0cd7d5-692b-4efa-7b54-08dab780e8ab
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: fK8m561M0Qjo3TnvUzkZ2OkRrbdhmxRXCOnTVYBSJCPzgFPehrCBaV3mKjwJ6qW775TA6GRv/WaTyFUQsVmBZVdW4TnnB9PtbrcXMz9WiN3BuhztpLauOqbhOtA2QU5Y7Q7mntfAVGiY9oYPx9WUs9TpY69yc6YwSeQ3ENi9le08DLoQNNYPC6FSw1P2k3BXUN8ssU6ST609wh47DYUkZIxLJehmKre/B80h3sX10LXIiUHW5Qzd78f1TBnE/qBMn9AQPdcoFshLa2cUjuPVeKwZv4rLNQ4dJDAb1OaW8uabVAYvV0EzZpGYvUVrvLnkGeGhwHm3XcFp8zsGPL39jv9WlJfifjbcpo63C4T2Bm6ILrmouIxzLpzRBNyKyaR3Btn7ArzeMRdXdZMPng8kWMQs+rhThStHbEmI0FKohuB5qh848wExDnnfog1kcxnXMoZrnkeEi1qi6naQ/aRzq6gj8xs9cqexXxeHEyyaC3LcAsLloTmjUcDfteJNcng36D0tjEJpAdqYsrD474DBffo6AeA6gBd3IaOVkgvTLxLk7hEiHL9HagwanmJIArfxtmJh1tDq73SiD/rOyqYths8GM+HJvH6OJu4tDKptz75//W6FGq/rJdKSkRTXKhNecgE+trD9WQTBDUGgljAWOL7Cp+mTwEQsORFRvOjsQjDLE+keEo9wWjT14Qtiddr3s8wWpAGwQXNOts4sKLyRUbst1qUW6ySWgoguHlshB51xW8LA90449PHl/WJEUr3N7tz+UBxGfO15fNPdrILt9w==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR10MB5974.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230022)(7916004)(376002)(366004)(136003)(396003)(346002)(39860400002)(451199015)(8676002)(4326008)(478600001)(6486002)(83380400001)(33716001)(2906002)(316002)(9686003)(6512007)(8936002)(86362001)(6916009)(41300700001)(966005)(38100700002)(26005)(5660300002)(6506007)(186003)(107886003)(66476007)(66946007)(66556008)(67856001);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?ju2BdAYsx89SkRRbfje08ryO2ZrT+JSpKUMgQ6l6Khhy2ekaL/RqO2pKX64V?=
 =?us-ascii?Q?GKmyrYikKD+ru3uAl5ymLRrdBLiV7hAGdiL9dUFGneC2u7c3qIbEiGyacHPx?=
 =?us-ascii?Q?EseTLtXEyUV0WRAMR2HfxbQJ0Cv7lz6L8FY0wNjBx2VA3CDldj07Qkr4F6Ni?=
 =?us-ascii?Q?tbawrrLwod8Y2Xx76Cgqx6tNWP3a10b6m7P73O14woAP8Zlm4/axm7w6/aRU?=
 =?us-ascii?Q?Qcavqd9GurBPe3dxaC2ts7UP8P3cZElYpqsYeog18w2vXc+MnUJKxyUaMHlU?=
 =?us-ascii?Q?OJFF/eoqvv8zPwIXb5m+8szGKdENIYRjhhHfuLg7hX3ffEf/RDz0iElSSUa3?=
 =?us-ascii?Q?MfHOqVdCIjqtJemk5hig5nPzSpN8T3Ue6LDzWbnnsr/KhzVpvc2GqFoYlA5h?=
 =?us-ascii?Q?omyjUUhx7buBBjP70FL9L3A96NreIC4b1jcHH5y/QigYXxiaF82WPp163NG2?=
 =?us-ascii?Q?Jc92XE7DPnbyiTAOgGO6oC1XCMaXMBgKBRaCVe8Bf3WBOqNIJXLcHMnhdoCE?=
 =?us-ascii?Q?QsN08faQANbXCgCKsmko2dWF3AiHa8k8JcWPUO+m4EeUAXmxAE4kHzTvz8r5?=
 =?us-ascii?Q?tgjnz3Fk+Jxt9xljQXAkwTa9NfIVqFopANg9L9+irCJi9abEVvf9MOdowYSr?=
 =?us-ascii?Q?fRTohFyYS18oHw83FpN3/0nWIsNX2NdQWrL28ewipfy8l4eobtrSdLDh2Cf1?=
 =?us-ascii?Q?QnyqetGT7POBALxayDpqoWi3iooCn6ln2C1i5HLjLy+L2k/HFkLyRadKqfX+?=
 =?us-ascii?Q?w3n9TRngnBVa5WeogIqZzBM7569rfcOelAZSqFpsK3oBX/SBv+atkSw2P3z4?=
 =?us-ascii?Q?Javxs5xfNj1dWTTuHg4wD6EDo+vy1x5x0A9N0UCT4SUJVOjAEcW0V2DEdsKr?=
 =?us-ascii?Q?69q9MeVK6xflqBLwmkHohsU29/eazSEPyeIhvgl0+DKK53538rKTpKbT8/En?=
 =?us-ascii?Q?gUgHY34qoTZ2CbuPbQBYpr4bjGlGBmzlshTLKECstasBY/dA+l8O09/iA/fN?=
 =?us-ascii?Q?Wd4o68dXYqdBNDw/PyWqVoMFY97CiN6TTobcqQaJ7xkvpIVNWGQKKDqkk4gw?=
 =?us-ascii?Q?KaD3qemUW+n0/9uWBoDHbgNOYnyluW6lrsuky7/J9MqMU/tjqUjf4qjxsqGz?=
 =?us-ascii?Q?kY2qHCiO2M70QjPnVAzkoXS0Qo/TA41CtHDg88W99VtbQhrxoGXRi1CsdyMn?=
 =?us-ascii?Q?Rsq+yB14xHwdxaztbXTehhUFX8GfFLa+aVLoGMc6NU/kILlr9c/QZl5zVsXO?=
 =?us-ascii?Q?s2n7yMgarBaYn5xrZsek4UwBNigq6BuxTP3L6/Uyha90V/EkeGUO7E2eeYUr?=
 =?us-ascii?Q?p9MxdNFvhmTaUjcq1Ubk+taOAgb3UwBEjG9rOYZF2BadYcNPZtWxOM7REtxQ?=
 =?us-ascii?Q?tiAC8Y122sMm522Q37JQ75DO+jPw9RDiGk+u6721W11VF1QA3vEkAo5Md91n?=
 =?us-ascii?Q?SxEeQnTgaMZ4c2tJ07D4smjptLha68ncyftRbMZe9wDeGVYV5m98mRlF+s4O?=
 =?us-ascii?Q?85Mf/56CDWSIkInCwpF7SwmEzGXfNCNgZP1K1Dms2kjozZ6kiZ8ybCsDzWY2?=
 =?us-ascii?Q?nO4wQ0ZAokQNDuJ4EQUthD2I3LyoJQ4+Sc0dujsi?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8d0cd7d5-692b-4efa-7b54-08dab780e8ab
X-MS-Exchange-CrossTenant-AuthSource: DS7PR10MB5974.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 26 Oct 2022 18:35:51.5939 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: caPXIVNp6jjWZdSecwiCoWS8O24HX6zTXvjToh4AAK7WemUUFQLEzoZjA29dITqnyiPXssVYm8UUimZitnpWng==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL3PR10MB6091
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.205,Aquarius:18.0.895,Hydra:6.0.545,FMLib:17.11.122.1
 definitions=2022-10-26_07,2022-10-26_01,2022-06-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 bulkscore=0
 mlxscore=0 phishscore=0
 mlxlogscore=999 adultscore=0 malwarescore=0 spamscore=0 suspectscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2209130000
 definitions=main-2210260104
X-Proofpoint-GUID: rjB2Ydy7OQDKgTKvBU0qvByn78xAfIMq
X-Proofpoint-ORIG-GUID: rjB2Ydy7OQDKgTKvBU0qvByn78xAfIMq
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=alec.r.brown@oracle.com; helo=mx0b-00069f02.pphosted.com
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
X-List-Received-Date: Wed, 26 Oct 2022 18:36:19 -0000

On Sat, Oct 22, 2022 at 12:52:02AM +1100, Daniel Axtens wrote:
> Alec Brown <alec.r.brown@oracle.com> writes:
> 
> > In grub-core/video/readers/jpeg.c, the function grub_jpeg_decode_huff_table()
> > has the variable next_marker which reads data from grub_jpeg_get_word() and
> > then uses it as an upper limit in a while loop. However, the function isn't
> > checking that next_marker is within the file size, so this check is being added
> > to the function.
> >
> > Signed-off-by: Alec Brown <alec.r.brown@oracle.com>
> > ---
> >  grub-core/video/readers/jpeg.c | 6 ++++++
> >  1 file changed, 6 insertions(+)
> >
> > diff --git a/grub-core/video/readers/jpeg.c b/grub-core/video/readers/jpeg.c
> > index 0eeea0e63..c0f95fbf9 100644
> > --- a/grub-core/video/readers/jpeg.c
> > +++ b/grub-core/video/readers/jpeg.c
> > @@ -199,6 +199,12 @@ grub_jpeg_decode_huff_table (struct grub_jpeg_data *data)
> >    next_marker = data->file->offset;
> >    next_marker += grub_jpeg_get_word (data);
> >  
> > +  if (next_marker > data->file->size)
> > +    {
> > +      /* Should never be set beyond the size of the file. */
> > +      return grub_error (GRUB_ERR_BAD_FILE_TYPE, "jpeg: invalid next reference");
> > +    }
> > +
> 
> This is a good idea. I briefly wondered why this didn't lead to issues
> detected in fuzzing. It'll be because the code reads byte by byte until
> we get an EOF and then the loop will bail. Your change is still good, I
> just wanted to double check that you hadn't accidentally found and fixed
> a more serious bug.
>

I took a look at the code again and realized I made a mistake. There is already
a fix for this issue. Turns out the branch I was using to develop my code was
outdated and this patch is redundant. My bad.

Alec Brown

> The fuller context:
> 
>   while (data->file->offset + sizeof (count) + 1 <= next_marker)
>     {
>       id = grub_jpeg_get_byte (data);
>       if (grub_errno != GRUB_ERR_NONE)
> 	return grub_errno;
> 
> 
> >    while (data->file->offset + sizeof (count) + 1 <= next_marker)
> >      {
> >        id = grub_jpeg_get_byte (data);
> > -- 
> > 2.27.0
> >
> >
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > https://urldefense.com/v3/__https://lists.gnu.org/mailman/listinfo/grub-devel__;!!ACWV5N9M2RV99hQ!IlmVbvmGcbJZqlfowZKaM9HBO2MzpJDPrCjfmlLWmsN8tlaAmt5iNq5JZTiU3rQor7YXKdCwTYpAAQ$  

