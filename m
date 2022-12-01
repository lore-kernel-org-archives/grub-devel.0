Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1p0p1w-0005ZU-HW
	for mharc-grub-devel@gnu.org; Thu, 01 Dec 2022 14:15:32 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1p0p1u-0005Yw-7k
 for grub-devel@gnu.org; Thu, 01 Dec 2022 14:15:30 -0500
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1p0p1r-0006wz-EM
 for grub-devel@gnu.org; Thu, 01 Dec 2022 14:15:29 -0500
Received: from pps.filterd (m0246631.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 2B1ILQ7g024309; Thu, 1 Dec 2022 19:15:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : content-type : in-reply-to :
 mime-version; s=corp-2022-7-12;
 bh=3YOHeoU4EOy+GjFSZo1Iy/e+2AI2KjKK5fFR8a/SXA4=;
 b=b7N+WGBeoID14OCvyfmvCbmFMw55wOaatOqTIY3lucfXmoFY9zfgv7mTBa1rYma3V3D4
 n3QUzJ0mxzpsNYTXOEGKrntJHvnXiPp5aIDsJaLdbFytKHw0QmjUtOv1I6v5cSm9jaJV
 HxEJ00N35WTXYeUX93TeUU6gi1PsVpiiVOa6FA433uQ31G57tDqVvlgDllEjCVP0IoQF
 VRcLVrVdjqP7kZ7DPel1VX49QpTxE5uyvr+d4B/MY91JRHpibS44YBxcAZqpl3WCugn4
 JMOzHahsanaABGiu0jO5rx59ldnfejga9OYBKxLYF5vzXjX5Voi4JFq27aMre7LaNm5+ hQ== 
Received: from iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta01.appoci.oracle.com [130.35.100.223])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3m39k2xmae-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 01 Dec 2022 19:15:22 +0000
Received: from pps.filterd
 (iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (8.17.1.5/8.17.1.5)
 with ESMTP id 2B1JBvlD000849; Thu, 1 Dec 2022 19:12:28 GMT
Received: from nam10-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam10lp2104.outbound.protection.outlook.com [104.47.58.104])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 3m398hw7kj-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 01 Dec 2022 19:12:28 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=gT56Sw47HRRTEid5LKEzSEY2YTCGoxhNvJgHQ0AlkiJeS87BYa6TnvWDmFh3lsK2UHKUJXUVPZ0G0qB1TbqqLrhau9nHG4FBbZJfLla1opDsoQM0vmdADRaffhX7loUkPozvAI7vG0Qwg6WxPR681qlm5WxntufFHpYphaqowsTDcAX8jbjtkvviHFrpMnAOVcfg0xPleCwVpSMwGNkfkHcU8iTmGFXwB2/o61eB/BuXZzP/mqB3KwzWmBk73mjv2VUU95Q5nHJi9Knc3wzUTe/2T2PVBp1bWrx1uh5Y7CQXvSrznn3ZH1JmZoSMJbiZ/jwCIahEsDgktq+GgFYgpw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3YOHeoU4EOy+GjFSZo1Iy/e+2AI2KjKK5fFR8a/SXA4=;
 b=TfpGfIk9MaebxrPDN+c/YTVis7kdd9P86j5rsmbijSs0ZBuz4liqMWt/4Y1rvXD3Wt2/D+BHigM6znhPyLNLCFq+FFCie9mL8Of2mKTM8KY6eb1xZgCeW+eAwp6xwHX2Ah3bORcwp/t/NbeFXKvRGuvnsLIXWM8i64m71zFY58+WjgnQnKS5/x4qWr+WdVd+CJpM8kv2pIpmOInU8IVIYQitsjiSTHvhBIflYZ///SEiqvSWl4QrRVjGW1uTX1UCX+g//Qvr8H1R/6VfwHiF+SqZLgg5/4iHZD8Ll6hdfwYr4frzQnX17b3RLe4eCx43AW+Ww2AFCQANZuUXs6sGNw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3YOHeoU4EOy+GjFSZo1Iy/e+2AI2KjKK5fFR8a/SXA4=;
 b=B45jxmTSyfIWlNNz/irj/IOb5ukI8o+qFj2vZubPbOwXNW5NfNp4LM/4Wo3sSmL18kQm9OdYokv9d1av0RHQk+ZJWIjGPDj5ECnKZEc7B9sKSHW7aKL42e5hi9I30z1SMhGbx05CNYW5kpYAqVBFkilHBxAvw1Nsr0QPywayvVs=
Received: from BN0PR10MB4822.namprd10.prod.outlook.com (2603:10b6:408:124::13)
 by CO1PR10MB4593.namprd10.prod.outlook.com (2603:10b6:303:91::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.5880.8; Thu, 1 Dec
 2022 19:12:25 +0000
Received: from BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::8781:9b5f:7205:b8b7]) by BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::8781:9b5f:7205:b8b7%9]) with mapi id 15.20.5880.008; Thu, 1 Dec 2022
 19:12:25 +0000
Date: Thu, 1 Dec 2022 20:12:18 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: "t.feng" <fengtao40@huawei.com>
Cc: grub-devel@gnu.org, yanan@huawei.com, zhaowei23@huawei.com
Subject: Re: [PATCH V2 2/4] bash-completion:fix shellcheck SC2207-Warning
Message-ID: <Y4j8koGvP/ig+bdJ@tomti.i.net-space.pl>
References: <20221130083100.772865-1-fengtao40@huawei.com>
 <20221130083100.772865-3-fengtao40@huawei.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20221130083100.772865-3-fengtao40@huawei.com>
X-ClientProxiedBy: BE1P281CA0040.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:b10:22::13) To BN0PR10MB4822.namprd10.prod.outlook.com
 (2603:10b6:408:124::13)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN0PR10MB4822:EE_|CO1PR10MB4593:EE_
X-MS-Office365-Filtering-Correlation-Id: b4617d6d-1f9d-4d2f-ebd3-08dad3cffa7a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: mcxmptCT1ySD1U0jUVir7d827Kf0QXuaefjYcPIo4CcllZ/RqbNvVVud+PPuIUNWqj2c+NRnUMVhn46BljCl2BRXgXFLZOXLJsg5qFHG2SYuRfUgbYf3Syy/wuldSOC70OJ6W8odE43ko/sprAZ5zUG9lV2SCwM8GwN8s5DAvucXfjOab6lGr/7s0YEErfw/zeatsuQGd+C9/mXQluYqYM2U+sFNntpQ2Rh+lWQjMHOUJBZYzz5j6qNmyz6/lHbW7LIQpkVMAvNUcBbLInz6wsqp6eUI/wS2jNUo3zy+36QnOc3ZgHfPKxTVj4Eiep2AHPxFUz4D9GPG6qXDfWkpkA/BQ8B5K/HQr3/7u0kEE6YN9qHY+Q3UdTYSw5Pie7blJg31UOIxSZdqPXPk8PcYUDc3ZShtQCmkq94i2PPP0jxydIUQYmBIXUfXFzXvLPpAiiw/ugyYnZAm2Ohb7ADdL6JxCevKOs4Liemspa8SSt3iUPRqDCCpLCJr9+iCpGZIObQZW0JN1nYt4Mn2+18krFaX0jT25j/c1ARQi+0LV2wxnjw/2TtlCW8Z721iaMY6MaQbHN176MCHrAW95I9hOMlT0yEKFc7FmmGsCseu2mot1vSuC7uVRe4knyjb9y7tZcigpFhTQEDep2bOaLpuMLZHJtyUH2yurfJV84Z+1qA=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN0PR10MB4822.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230022)(366004)(346002)(376002)(396003)(39860400002)(136003)(451199015)(86362001)(478600001)(6512007)(6506007)(6486002)(9686003)(38100700002)(26005)(186003)(83380400001)(44832011)(5660300002)(41300700001)(6666004)(4326008)(8676002)(66946007)(66476007)(8936002)(6916009)(2906002)(66556008)(316002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?EHbt9MRbgvLlR6//iQdqFrxLoSSluUxDa3gb0SH3zDubuKe0aGLKwcEbqkka?=
 =?us-ascii?Q?IawwPM2haG6xMhpHc897lK5ClNkS6YMMIBx6JBWpOtMnsjjwKyLINpbfgDFs?=
 =?us-ascii?Q?OIEOyFSOPrCs9QzqPGZetGKW56zOBbQTnk7Byyg7Ry28dHW+cU7fHY1i8y/w?=
 =?us-ascii?Q?NSZFjNNLGWOzs29SfDuh5RPqq37qFjkFf6C7Rd/TKKu53vIjuM8WDCS9kHBQ?=
 =?us-ascii?Q?Qj03UTgLFyQhuQ1NoQf9zUdvINmGL7kUtNfesq+kWDlLecJMvFoizgGZzkDY?=
 =?us-ascii?Q?gPVJ+qID4SgWtNXPdqVQ2V7smuq4EaViTiRZRay8IwOKwRWtA3K9DwxFCblj?=
 =?us-ascii?Q?WJeXumizR7jHBNY/HlDPi9qw4XZVSdyeSdJkeIrIudyySMMbn370SIQcNKzY?=
 =?us-ascii?Q?Yx2mTeCPa2O66METSnIivZCcs9yGjZ2ZlpW0kAc5D41Cx9Rh0/Z7SLyax4CX?=
 =?us-ascii?Q?nESO30XsmjvasxacXvK5vcWUPX/+TG4mJWHFxvkYAyDZA5a/K/QfDEx3MGK/?=
 =?us-ascii?Q?yDva0cOH6s3LhPM1M6Q4QZZXBed3hb7KhPhLT/JcLzNagJpFifO+f2aW9Gng?=
 =?us-ascii?Q?N2Tf/ukfWSH6Q4W0ENHSO6VcudCvzbQF8JLUQHR8VWPOzb/HR8nkiZBEU+OM?=
 =?us-ascii?Q?c2i7nZvdrMjPjr/Q4RYM+NPo+Ln0rAVnMkKql+Ah3KTNgA43U5saao2vngrm?=
 =?us-ascii?Q?Qngm732gtvmFNj94dEO+V4tVdT46pw4HfXL3eVXpzWx6cD4F3j+Kcdt6s/Gk?=
 =?us-ascii?Q?n8BEBysGKsCh95DCnmfQcE/i/F80tVLg6rZxys1lBfc6eEutyjNAY5VQHjnB?=
 =?us-ascii?Q?DfQvq6c1pFaBpINKlh6dJI4WO5iE3InP6Sz/IEhb6WcV1O5XZFWPbcYubjXJ?=
 =?us-ascii?Q?gvLQ6Sop8tImJdTkEIclatdOd1ZgsfsYLGu2l6sj7j8fsy5Mtj1c5Px4pvAr?=
 =?us-ascii?Q?Ig2hLAQptNC8R03sTd4jWPPoC4g18VR2sypZ6SxDMz2SmpQJoXh2JjCXC618?=
 =?us-ascii?Q?7hWfkt2dwIolimxXDT3EceheVQyFDgyQOXVEYxH3qmXtMoAg/4qD+x2Gc4A7?=
 =?us-ascii?Q?3R3fC8QRNC9ccVGpAAAvjpBu0d03duzb+lTrGJu13OGtA/P26DOBlpDMJ1+F?=
 =?us-ascii?Q?1AclEpD16oAnrkFz5wpeX61+V0VqxXBfE+CdwBAN1F9KcXlYQ/MqDd7IrC+u?=
 =?us-ascii?Q?+kEO0fFxWsN7Q26m6ugojMoeCOsq6Omda64Pxe8Q4yx2EPoWcZLhc+dHGZCv?=
 =?us-ascii?Q?d3Jq6AvpzpYPpx/USvx2Mu73ImScVG45aHP/Ml2V2rNQnAxVkekemt8grPy2?=
 =?us-ascii?Q?goOB/IHGGXSEN+mMimmTzyRxj85j/PKuTDQrWZOFhKCFgtKTBDEiicjx1UjY?=
 =?us-ascii?Q?mbCHsF1Rt8kBnZQ6SJoYTi+HDz09z8em4Y/IIEep10s7JU9ykFiMvTNBdglH?=
 =?us-ascii?Q?Qs1m4A97xA1PDPdGKORGh6eRkwPt9rlv0n1StoZPps8Jy0PawEqGrQ0GrpHt?=
 =?us-ascii?Q?PT2khpCSebGupa0Ev6JHdxE6T/OuLrNYdkRJFhWcX8JVDsKD5ShT9p2KxQ3r?=
 =?us-ascii?Q?xZRRHtxb4N68TrPnDBRz/1sGuMXsFExfLIxcdHv6?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: vfC8HfOE3Z8PB1F2j3tcQv40+f5VWLSPGTCZcfkCwPv5hgq4++iOd2kDzTr45HEfZfGdGgoaoBnay/8XzOnHQZiuMKOABACWsgs1z5OoHtb82UHyfwSbpfW1b8pF/hzQ2CR3f0g1ehBWnyrm6TyC1n9AFOc3oHbsh1ZwDDaE3Lce/IBbzoLCIJrLcTVBrUGsn4EyZbwXqq9Vbw1otPbwVIsTBXAsyIK281pEs+po5/7t9YbABXezo+7aMW/6zzpomJCfwx8xC7vjTiwKVSTlYezbcbJA7L4MOLppVBg239vI/LOehGn+sG5VRLWiKDVeJvliNMvUQenijYk2u1U684teYm3xVOICQ0v2uVXDm++7L46LfMxVnmoRRBAO7TKQLGO9w6jOlJjGjXCEfcXP0iJ0b7ESWElqI/w2kds9QQDmLcJeQfLkXcKhwuaLMxnKmLWALmq78foFIwayHc2nImYLGgk5pdtjfvqgze02E8b5FS1D5H8BVWvP8YRn8bOl33/ly8mnmeKOJBgCVvaCi2uPQiptUZLAvBDaMIDQUeRmmC2KTEnsiYAWW6JePFSnj+F1Bjf+Lb+PxjpPiA9qDjlOrJNnjx34psfv6gZTvApWUiaJuGdRGzHei9wIRmnNre/hPUM/nEnJBK8q0mAKdiSEdQIcJX23dEILYGvGaoGbLqLyswd6SV/DjdrjaMuCEaEqxYo6UQwls89QfNjkVHWG4ZdfZ+XlICq243uzXDifAxEKi/1fgHcUMtl9EeHrQiEJZz1haDyIDi8otXrhL7/ZOcgZAWGHNNGm7e1z5shkmH8wVRZPCNVHpWYRyd2eikUSuQABKvm6Y60j6FRBDA==
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b4617d6d-1f9d-4d2f-ebd3-08dad3cffa7a
X-MS-Exchange-CrossTenant-AuthSource: BN0PR10MB4822.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2022 19:12:25.5567 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: V0MpTti2t/nuFhoezoO1o56l73ontbOowvwtzd1CFLOB5mJgodI5JKWuVyiNCLbnjuC3oTuPzN2TZAZVAvowIA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CO1PR10MB4593
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.219,Aquarius:18.0.923,Hydra:6.0.545,FMLib:17.11.122.1
 definitions=2022-12-01_14,2022-12-01_01,2022-06-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 mlxlogscore=999
 spamscore=0 malwarescore=0 phishscore=0 suspectscore=0 bulkscore=0
 mlxscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2210170000 definitions=main-2212010146
X-Proofpoint-GUID: snqvm8qwn70jZT4hW4ckbumCFJKrXXaj
X-Proofpoint-ORIG-GUID: snqvm8qwn70jZT4hW4ckbumCFJKrXXaj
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
X-List-Received-Date: Thu, 01 Dec 2022 19:15:30 -0000

On Wed, Nov 30, 2022 at 04:30:58PM +0800, t.feng wrote:
> SC2207 (warning): Prefer mapfile or read -a to split
> command output (or quote to avoid splitting).
>
> In grub-completion.bash.in line 56:
>         COMPREPLY=($(compgen -P "${2-}" -W "${1-}" -S "${4-}" --
> "$cur"))
>                    ^-- SC2207 (warning)
>
> In grub-completion.bash.in line 119:
>         COMPREPLY=( $(compgen \
>                     ^-- SC2207 (warning)
>
> In grub-completion.bash.in line 128:
>     COMPREPLY=( $( compgen -f -X '!*/*.mod' -- "${grub_dir}/$cur" | {
>                 ^-- SC2207 (warning)
>
> ref:https://github.com/koalaman/shellcheck/wiki/SC2207
>
> Signed-off-by: "t.feng" <fengtao40@huawei.com>
> ---
>  .../bash-completion.d/grub-completion.bash.in | 34 ++++++++++++-------
>  1 file changed, 21 insertions(+), 13 deletions(-)
>
> diff --git a/util/bash-completion.d/grub-completion.bash.in b/util/bash-completion.d/grub-completion.bash.in
> index 93d143480..4749cbc64 100644
> --- a/util/bash-completion.d/grub-completion.bash.in
> +++ b/util/bash-completion.d/grub-completion.bash.in
> @@ -53,7 +53,10 @@ __grubcomp () {
>          ;;
>      *)
>          local IFS=' '$'\t'$'\n'
> -        COMPREPLY=($(compgen -P "${2-}" -W "${1-}" -S "${4-}" -- "$cur"))
> +        COMPREPLY=()
> +        while read -r line; do

I think the "line" variable should be local. Same for other variables below...

And I think it would be nice if you add a patch which marks all existing
functions variables as local.

> +            COMPREPLY+=("${line}")
> +        done < <(compgen -P "${2-}" -W "${1-}" -S "${4-}" -- "$cur")
>          ;;
>      esac
>  }
> @@ -116,24 +119,29 @@ __grub_list_menuentries () {
>
>      if [ -f "$config_file" ];then
>          local IFS=$'\n'
> -        COMPREPLY=( $(compgen \
> -            -W "$( awk -F "[\"']" '/menuentry/ { print $2 }' $config_file )" \
> -            -- "$cur" )) #'# Help emacs syntax highlighting
> +        COMPREPLY=()
> +        while read -r line; do
> +            COMPREPLY+=("${line}")
> +        done < <(compgen \
> +                -W "$( awk -F "[\"']" '/menuentry/ { print $2 }' $config_file )" \
> +                -- "$cur" ) #'# Help emacs syntax highlighting
>      fi
>  }
>
>  __grub_list_modules () {
>      local grub_dir=$(__grub_dir)
>      local IFS=$'\n'
> -    COMPREPLY=( $( compgen -f -X '!*/*.mod' -- "${grub_dir}/$cur" | {
> -         while read -r tmp; do
> -             [ -n "$tmp" ] && {
> -                 tmp=${tmp##*/}
> -                 printf '%s\n' ${tmp%.mod}
> -             }
> -         done
> -         }
> -        ))
> +    COMPREPLY=()
> +    while read -r line; do
> +        COMPREPLY+=("${line}")
> +    done < <(compgen -f -X '!*/*.mod' -- "${grub_dir}/$cur" | {
> +        while read -r tmp; do
> +            [ -n "$tmp" ] && {
> +                tmp=${tmp##*/}
> +                printf '%s\n' ${tmp%.mod}
> +            }
> +        done
> +    })
>  }

Daniel

