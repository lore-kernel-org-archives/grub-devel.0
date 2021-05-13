Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lhBql-0007xl-4u
	for mharc-grub-devel@gnu.org; Thu, 13 May 2021 09:58:03 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:51902)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lhBqj-0007x3-Ez
 for grub-devel@gnu.org; Thu, 13 May 2021 09:58:01 -0400
Received: from userp2130.oracle.com ([156.151.31.86]:51560)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lhBqh-0000cu-6O
 for grub-devel@gnu.org; Thu, 13 May 2021 09:58:01 -0400
Received: from pps.filterd (userp2130.oracle.com [127.0.0.1])
 by userp2130.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 14DDoDKZ025091;
 Thu, 13 May 2021 13:57:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : content-type : in-reply-to :
 mime-version; s=corp-2020-01-29;
 bh=CpVh0a5OU9JZUgaXoVAXJK39Q2tJRgQ2o2SptxciLHE=;
 b=y23tI+yf3oSrPPu2ErzJ4wgouvCcJvVaMmdjiliICnyOdlff4nKLQc/HQfcZSsK9xi7G
 npuHgolSwK6m7uXuVoKip+JwWlprZbdyFwFMjk9kawoxqqSSwv/JwOOseMraNvO6Jevl
 CaubAX0v0HhZ2gYld6txu8J2845sysvBZfFiQuk5nJQV6brv33upMwYr/66J1y6RzY6l
 jFW8Yi9PmA9EuZG9R+rGaUxX/H1sITCMS2OkbT2T5fgs2oASvEuL48kYcI8jt4wltHeD
 3wjSLNSPlZa8ReLM/vm3mR+9+k2lNsmt3FCcGDlUjCn1o7XnJRIRYRSMxu9fKxkERUvs 0g== 
Received: from userp3020.oracle.com (userp3020.oracle.com [156.151.31.79])
 by userp2130.oracle.com with ESMTP id 38gpnd9rey-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 13 May 2021 13:57:48 +0000
Received: from pps.filterd (userp3020.oracle.com [127.0.0.1])
 by userp3020.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 14DDo7mF166716;
 Thu, 13 May 2021 13:57:48 GMT
Received: from nam12-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam12lp2177.outbound.protection.outlook.com [104.47.59.177])
 by userp3020.oracle.com with ESMTP id 38gppg7n3d-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 13 May 2021 13:57:48 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=EY+WQ9jfW+0GjczY2E5eHTYB0KzeXlm9gjesze3RPQIuCfNi9bQFolFDxBYP+LMdlw19A1Fjkwx4m5HB2yU15IN8PfSfQpLJ0VHJ1GnCHE6fwfASgtLdPTldLZIdDehwYFQWc4Sq+pNOdwvHcLmX2dhmY0B4i7aLaIBvDrRJNymv9ShGjKHgiVSDfTkSh/NL6uryTtMUr0kp//o+JUCXeU4hxWkytEGiVtWv6pJEYpB82yBqK6xmuxv85YfNeazAMvq+AATV9Rw6uHDWfIHsjzXSjlTVvKAQFI1cSyOU9lWb+XWJSNdD/ZP4/LapW90ZLDKgyejKgCSJtEYUEoyP5A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=CpVh0a5OU9JZUgaXoVAXJK39Q2tJRgQ2o2SptxciLHE=;
 b=lpJKucD8zU25CBkGLOOrlUgwqXboH0LSLCB1ooUTBNILJUbbBuXvFfse6XZUCe9A8lrG40cXZoX16C9gBillAaAIS7Fw1orsQw8gdrROjLHNp87RoPV4ksGQwxo0R6Gv+Pa97YteZaia9fLk5wEIhHNhAs880jYo44H/CtEsyp7ji5BT2vN4araxvmqbe/Hd/CrKCJFAuxQ/edWBzPC4IRCWfEqaPSlUPujOLp3Jdn/RAJxAsHwQAjJEat1iDsWEPen4bL3E0vSol0r/EyigtGMIXCGvMzHGNBe9vcmwrbp4xIJSPZiNwLcsppuwkjCF30ROq5DyPtApzPfrzD1SlQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=CpVh0a5OU9JZUgaXoVAXJK39Q2tJRgQ2o2SptxciLHE=;
 b=leekFUa/KCLBPhdjKzm6Fy8aqA0TraNBUxI3Rs00rosDtTPpAZ6jOzEbZSxYqmuQ0t2GjjR8bNqd2YksEnW6UOualMKh5ZmlyWr5tqvr5n0EXrZ14UsFnQp8UmiPk1BLqGDBiKdSQr4BaqyJC8Ix2IdqrzTcoXdomDaIMLAm+Bk=
Authentication-Results: redhat.com; dkim=none (message not signed)
 header.d=none;redhat.com; dmarc=none action=none header.from=oracle.com;
Received: from CY4PR1001MB2230.namprd10.prod.outlook.com
 (2603:10b6:910:46::36) by CY4PR10MB1398.namprd10.prod.outlook.com
 (2603:10b6:903:30::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.4129.25; Thu, 13 May
 2021 13:57:46 +0000
Received: from CY4PR1001MB2230.namprd10.prod.outlook.com
 ([fe80::71d1:56f1:d7fb:bb8f]) by CY4PR1001MB2230.namprd10.prod.outlook.com
 ([fe80::71d1:56f1:d7fb:bb8f%7]) with mapi id 15.20.4065.039; Thu, 13 May 2021
 13:57:46 +0000
Date: Thu, 13 May 2021 15:57:38 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Javier Martinez Canillas <javierm@redhat.com>
Cc: grub-devel@gnu.org, Carlos Maiolino <cmaiolino@redhat.com>,
 Eric Sandeen <esandeen@redhat.com>
Subject: Re: [2.06 RELEASE PATCH v2 1/4] types: Define
 PRI{x,d}GRUB_INT{32,64}_T format specifiers
Message-ID: <20210513135738.i6i6izvf4744jhfr@tomti.i.net-space.pl>
References: <20210512154616.998242-1-javierm@redhat.com>
 <20210512154616.998242-2-javierm@redhat.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20210512154616.998242-2-javierm@redhat.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-Originating-IP: [84.10.22.86]
X-ClientProxiedBy: AM6P194CA0008.EURP194.PROD.OUTLOOK.COM
 (2603:10a6:209:90::21) To CY4PR1001MB2230.namprd10.prod.outlook.com
 (2603:10b6:910:46::36)
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
Received: from tomti.i.net-space.pl (84.10.22.86) by
 AM6P194CA0008.EURP194.PROD.OUTLOOK.COM (2603:10a6:209:90::21) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.20.4087.50 via Frontend Transport; Thu, 13 May 2021 13:57:45 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 0103653e-f2c5-4887-9e71-08d916171646
X-MS-TrafficTypeDiagnostic: CY4PR10MB1398:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <CY4PR10MB1398BB0D1CF274AEE2DC4F1FE3519@CY4PR10MB1398.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:3631;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: da0/H/4J7ofSb57Fyq2I9tU8DyZi/zxMupM1QmOc8Ku2SnU2gzL09jvCOT5/ksLc4UOQmigy5RM7SdPp6lmlZS4MDHIjhlUMkBbSC32DcKOqvjtJbsjhboDt8FYYdeTo53fB39SV0H2WjE/AgGNfpnAfuVSBPeB5MjLWnPxmBJYlhXXELOOHsgbDQxXMYjhRLY/OYLdUyKmZLiQmUZiZ6sfo3TwFvjBs5CCU5HzsuqYqIuv3pUiGMFa1KR4e4VmIDvyRI4pU4DoxghXsADsbCImDtStbxfhbN1HxTP/+fM3kMt+Caiw+LhSNifGtuYDu9NEcJCEXTFTQJD/k7SIR+oDD/Wb3v+L1sU/PZ0yxkLSkRSE8Iv2gcTHLTp63EPcmBaL5kcBoZZnWJFt0Es2dc5r8R0c3LYutB7YA5tcRyNYbKAV52j1mmfvaL8L5qNdYoVhObmZm3AOq/oxLFMA7NKiKWujBwJnaUiBwjxZ/Co4aw/6MYmeOpWDn5j8kqXDRjoS0dfx1ZSPsmk/LehmtMJkD9ZZcyOkQyk2Yl3KEqs6YKEQhbicmWzqvSZWvTh7hLFrmSgEkwqzzzuOqC+wPBKLQ2J3dNAX8pgNTmkif4e5DbhKTJ/4Q676LqFqHhuTkuRcD3+wVGHZa2B/XRa0EqA==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CY4PR1001MB2230.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(136003)(366004)(396003)(39860400002)(376002)(346002)(38350700002)(86362001)(38100700002)(316002)(6916009)(16526019)(54906003)(55016002)(26005)(7696005)(52116002)(6506007)(5660300002)(478600001)(44832011)(4326008)(1076003)(8676002)(2906002)(66476007)(6666004)(66946007)(956004)(66556008)(8936002)(186003)(9686003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?wzgITj7y0vjkipTqe5vwOVf8Xigv4Lwd7Qsd0pTUKntyJFlnzKhYIe3fxTVH?=
 =?us-ascii?Q?0rEnn5GNIYylgByf9w6uL8pxKEXx68oh+YJqe/kzEgEYwbGhMv34yjnGCeQ6?=
 =?us-ascii?Q?XQ7MPqrtmC+uQ1lstIStEwD+oJPzuRoy8KqDhaO/xUNSwbfQGMXSe32aMBdn?=
 =?us-ascii?Q?VwOFegINY/0Km7nuu/DeWUG0xhJtJxs71S4KdX9qHC8rKkht3VEemK5QsvSZ?=
 =?us-ascii?Q?RMwnQ/1qw8ZkaRRUBnNzm7iC4yt0U0sCrO8dLoVUK7oiktQCm18kYA3W2ys1?=
 =?us-ascii?Q?RwO8jiDeEASbZJsdk8qQ7SPw55Uslnz4riHnDqvvUmjglnDp9xbFub5d0wbw?=
 =?us-ascii?Q?SafSmlpX+4UcVaxa3B3x/AX4pWwwCqIDbl37P63bdAOHNjKYR0u0IxFzmM3v?=
 =?us-ascii?Q?wkjq/JEc/QyiCAG7dlvDPOMUXaC8cYn0t+/1yLcO7Q8H9zSPdavrf+3hNMq5?=
 =?us-ascii?Q?epXPIQszL6lQVRn0R2gSIspQwH9dI4wbTPMFUkpvvZSltmwAdrAEQV4OE1tV?=
 =?us-ascii?Q?TeQzC7GYhVAbei0GoXhiTK967b9gm43CMBZp4It9Wo6DbOdPnXg17QXjY1Pc?=
 =?us-ascii?Q?g1gubd9ajWJhW4kYBHhq2W/HYLDC6rO82+0LIAjCnGVK87FnlS5wX8dQbv51?=
 =?us-ascii?Q?hhv/JmXuwFEeMFapb4Q4Ed4J+dvM0ypWhCdzVnLlSNu/l+kx98DfdzNXP7su?=
 =?us-ascii?Q?oEz37sMSckU4QpoY84YV9+WUWCn1EyeoLT8gJySMtth6aCiKiDimQpfEWOqj?=
 =?us-ascii?Q?dK258K6+wea1hBHj99YCByqYhxYRsUewP53qlbes2YhlhnWn6Ji49fO1gDv2?=
 =?us-ascii?Q?g6p2TpCyaLEsvlwfS4qyZI6YHNvWsWe0o+Qnl0AbWpLE4F5F60VkP/meHnL4?=
 =?us-ascii?Q?qvClY0uVKqPddYAGZ2yTWiSjxJSir7Jp/Hm1ZAXHDiMw3WO+9eaSZAYtg8c3?=
 =?us-ascii?Q?9Qua90uQuqAlcBx8dmjEaLaxrGYz2FdS/viyuF+x20M8EfnRDo2Trt3ZhG+O?=
 =?us-ascii?Q?+pYI1wZ5gl7hPDy1oq3kJ+hQ1kY4SSNCJCH9u8eW2n2XylvIquH9VN6Fjihl?=
 =?us-ascii?Q?7Hd1rY/OMn9m6csbGGcUds/4l8haRYJjnmNAA14itcMQtsa+ly1Nv6SsJot7?=
 =?us-ascii?Q?wmUtprHawbF1JJxEXsRUHcgrmN2MDansJDlqRttAUP6ZPmr/4bHYRAgvAz1B?=
 =?us-ascii?Q?0E7q+MUhkY7nJskGSwgmz18BpI4DOJXr8abhbgmbk+jQVGcGFNq6exFP5Y+r?=
 =?us-ascii?Q?gE7x4kL4zTdra3Usjy5oXi520YmguwTlqn70zf1nKTSncSVdmUw8MtSmVtD2?=
 =?us-ascii?Q?oY9LsTfx3FXjOkWaGeRYbsc8?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0103653e-f2c5-4887-9e71-08d916171646
X-MS-Exchange-CrossTenant-AuthSource: CY4PR1001MB2230.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 13 May 2021 13:57:46.5747 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: O/gdS6UckUk9E3ksYV0ThYmPoniogaMEqIkHWzy1E71cVWchbHvL3g5/rFIFadltpKTQokLkluRJ1G93jRVJEQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY4PR10MB1398
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9982
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxlogscore=999
 mlxscore=0
 suspectscore=0 malwarescore=0 phishscore=0 spamscore=0 adultscore=0
 bulkscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2104190000 definitions=main-2105130103
X-Proofpoint-ORIG-GUID: MowYxRKTd-E2FvAVtIJAjbLnSnx6o6aO
X-Proofpoint-GUID: MowYxRKTd-E2FvAVtIJAjbLnSnx6o6aO
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9982
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 impostorscore=0
 phishscore=0
 priorityscore=1501 suspectscore=0 spamscore=0 lowpriorityscore=0
 adultscore=0 clxscore=1015 mlxscore=0 bulkscore=0 mlxlogscore=999
 malwarescore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2104190000 definitions=main-2105130103
Received-SPF: pass client-ip=156.151.31.86;
 envelope-from=daniel.kiper@oracle.com; helo=userp2130.oracle.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 MSGID_FROM_MTA_HEADER=0.001, RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 13 May 2021 13:58:01 -0000

On Wed, May 12, 2021 at 05:46:13PM +0200, Javier Martinez Canillas wrote:
> There are already constant macros defined for unsigned integers but no for
> signed integers. Add macro constants for format specifiers of the latter.
>
> Suggested-by: Daniel Kiper <daniel.kiper@oracle.com>
> Signed-off-by: Javier Martinez Canillas <javierm@redhat.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com> except...

> ---
>
> (no changes since v1)
>
>  include/grub/types.h | 6 ++++++
>  1 file changed, 6 insertions(+)
>
> diff --git a/include/grub/types.h b/include/grub/types.h
> index b36b26a79d4..f460ef18c71 100644
> --- a/include/grub/types.h
> +++ b/include/grub/types.h
> @@ -86,10 +86,16 @@
>  typedef signed char		grub_int8_t;
>  typedef short			grub_int16_t;
>  typedef int			grub_int32_t;
> +# define PRIxGRUB_INT32_T	"x"
> +# define PRIuGRUB_INT32_T	"d"
               ^ <---- s/u/d/

Though I can fix it before commiting...

>  #if GRUB_CPU_SIZEOF_LONG == 8
>  typedef long			grub_int64_t;
> +# define PRIxGRUB_INT64_T	"lx"
> +# define PRIdGRUB_INT64_T	"ld"
>  #else
>  typedef long long		grub_int64_t;
> +# define PRIxGRUB_INT64_T	"llx"
> +# define PRIdGRUB_INT64_T	"lld"
>  #endif

Daniel

