Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1o9Whw-0003Eo-HX
	for mharc-grub-devel@gnu.org; Thu, 07 Jul 2022 14:58:36 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:55614)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1o9Whu-000392-Mh
 for grub-devel@gnu.org; Thu, 07 Jul 2022 14:58:34 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32]:26688)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1o9Who-00020o-2U
 for grub-devel@gnu.org; Thu, 07 Jul 2022 14:58:34 -0400
Received: from pps.filterd (m0246631.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.5/8.17.1.5) with ESMTP id 267H1lG8032438
 for <grub-devel@gnu.org>; Thu, 7 Jul 2022 18:58:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : content-type : in-reply-to :
 mime-version; s=corp-2021-07-09;
 bh=dILx0LFoWdiaBjfZ+YBb4IN0TXjcNcep2svi00Q4x8U=;
 b=B0BvxZ/BEqEOrryUDQtOoGE4sQMVzpcmUOWU9u1bBTiieYCi2ESDVOYBQmNVLY2gxal4
 QS0LLTdHAhdINJG1MA7Ry9cDsvX8li+YFe+aI3HRSM1cka2kKYo0SJEQNWEiRUgy4niP
 Nxqv+bwjWNbv2DLq63tZ7een6LvGw+4nB6UvDUc2itd9e3YM8ACuRKYzN98KyQLP7q72
 93ymN4McnGYPWbDFc88Jj/xbLSR+I35yVE0efh/LZ6qUD8irUhzucD6CJP8AlE7hP2Y0
 HecKZ0oP3ULlvrjUbbvy2W2EEpnYh0iJmIybsYRYJyow7NHcu5Bh6UYt1+KeNLvuO+Ut 1Q== 
Received: from iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta01.appoci.oracle.com [130.35.100.223])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3h4ubye5pe-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Thu, 07 Jul 2022 18:58:24 +0000
Received: from pps.filterd
 (iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (8.16.1.2/8.16.1.2)
 with SMTP id 267ItMAR030209
 for <grub-devel@gnu.org>; Thu, 7 Jul 2022 18:58:23 GMT
Received: from nam10-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam10lp2107.outbound.protection.outlook.com [104.47.58.107])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com with ESMTP id
 3h4ud6xmvb-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Thu, 07 Jul 2022 18:58:23 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=LkroNgXuPdF/hu8NJ7rkBRn/itNgySaVbKCEI7I2goHS24lW9vDM9kaE36EooyDLfvfPqq3NIVKy+3SNN6rxpWvBkSW2Vib/iPnOM1Bip6kquJxuJRL6HS2iD1wuYrIojIsLZysK1f+kcYfPHqisak6H+fflpPLWi9s2w1Jx6TaMgBDP2C3li7XcSqQ3cMZxhAWXfIh79E7uuPh3cJf1pDeeFL1MeAjQzECiUU/5zcqlarvYZ8zscCrgixGLuxkHrUrd667HL5ZJrwlgRjm6fyIYSbSgNccjBNnCuDWDlZB55QOQwRftDY7qk1t8Yx5Wm0MGJcVt2ArFCxUpqPGXYg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dILx0LFoWdiaBjfZ+YBb4IN0TXjcNcep2svi00Q4x8U=;
 b=T6X50QhmOVn+fdDYqAjX2pgtAGW2YtmDBJlU+7u9U2xZalmk2ix1dx/HtR9riWOKL5XdUTrgtkRt45x3vf6r7jvIOnMfzgukWO5FtySiFe2qWuVn22AlGu9yen+38mZvXdUGCG1VhHdlEPtgcVfApbsjFP0gAmzcNWbwBd2y5f8mPXVamhjUDn+bXBWp7BLK1jRjGqhnfvQQ1hotJb8Wy3awExrh+C9UKTquAMANszKdsairvJfvdge3KFdEhXrbNl7hdcnl0ULEWbp99f4RJYYHMjF72+bcu+2Pcn4tMvwNzwLKi9N30WvOu50CUvwvZBrWXyFdodQEtJk0zArSXg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=dILx0LFoWdiaBjfZ+YBb4IN0TXjcNcep2svi00Q4x8U=;
 b=KXL/ZTmwPvGTJoKA9TYCapZrXIgzvXuPNQ6OKbfDXKVxwx5hje3C9FOiJXxpczu/H0VPwFvIFF3OHLYMFGLKAdKj8S+9ZGTJlSHgiUM0Ojqhl+DWwGJSWCG+MS2TZo4wPHikPSlC0tPmpD9Bl1sw2bIdGmK1b4WGrUaQm4FEU0E=
Received: from BN0PR10MB4822.namprd10.prod.outlook.com (2603:10b6:408:124::13)
 by BLAPR10MB4994.namprd10.prod.outlook.com (2603:10b6:208:30d::7)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.5417.16; Thu, 7 Jul
 2022 18:58:21 +0000
Received: from BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::304d:e8fe:7007:ce6d]) by BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::304d:e8fe:7007:ce6d%7]) with mapi id 15.20.5395.021; Thu, 7 Jul 2022
 18:58:21 +0000
Date: Thu, 7 Jul 2022 20:58:14 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Darren Kenny <darren.kenny@oracle.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v3 1/1] mkfont: Fix tainted loop boundary issues with
 substitutions
Message-ID: <20220707185814.kl5yfu27f3gudpit@tomti.i.net-space.pl>
References: <6472e33b848b2f52a97400244d8098f035cc6f1c.1657204212.git.darren.kenny@oracle.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <6472e33b848b2f52a97400244d8098f035cc6f1c.1657204212.git.darren.kenny@oracle.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-ClientProxiedBy: BE1P281CA0064.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:b10:26::12) To BN0PR10MB4822.namprd10.prod.outlook.com
 (2603:10b6:408:124::13)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 03a0603b-2308-488b-5202-08da604aa981
X-MS-TrafficTypeDiagnostic: BLAPR10MB4994:EE_
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: LaX+2rt/SVPJ8e8yK7k4LflhQLtcojIHuFpcqwyGjlRHQpewflxLAnevE/+oh3avtsNEhFI+zofvv+ixG48Riort1h8AcnfqSoqNINoHzHv4yAIKWI9qBi31/8aWkUNhSsAzru5SXXeokZjHjcCiM7w7XCGNfe/VcmQoGJKqkKKTA94Rb5JB6SUsxdJYc/nD1HsYP+aETaMfPkATCCNgh6nzaq6v9wfr//vgDP++a5tPY9OqpL6MLz+7OBW6CRBiwsjbVX0UILKiSFax0AU/h0HczDwFdl/jMSJHZ+e0Y0GP4TUTvMB3xc58JHwVdL8mhw72CjiNUfcnV+XEkZfjjbOFW75wdjmK7Ty5O1XY4X47xQ2TQyCEms/enartBje9vfnJTuWp9S/uieorRYiRQC+Zmx88uzPfAKKkhU7sut4iIg9UFY4xf+kqvn8jN6NPwhNg4jpoCUG06ypyagAUR0uXZkJHds1jfwNpDOaQrJEQXl1GkF2sjJlmLazQvKVI1LSq/DE7n2Iv7oFpKlusugk3nTl2OKkq7AxzHbFo7mxBJWbYIEjLNPGOhOO3ko/jVXrtMy3sywjNL/WkLs4DxQstrfouWmD7nluiKUPXoHF2OU6ZTgUgCbqnYC46+eIALwP3aJr4/03pLHpPWJ2sSgJC0b+dF40hmW9EM4zh7Wq8pgJh4z5MvxFDDUqhu3lA6wb+71HLlhygUqoN1dPIqpiUZNXjzP6vO95ZHPpIEnl7HsdIKOSs7FtXrVYE/zE6ys3Qw+8bc58l1VYxsEqdCKOXEse1Gcfmd3RfaIWX3xlbCJ+rUTDKYUmyK2D9NbM0
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN0PR10MB4822.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230016)(396003)(136003)(346002)(39860400002)(366004)(376002)(6636002)(6512007)(9686003)(8936002)(83380400001)(52116002)(6506007)(6862004)(5660300002)(26005)(316002)(2906002)(478600001)(6666004)(4744005)(44832011)(86362001)(38100700002)(4326008)(41300700001)(38350700002)(6486002)(8676002)(66476007)(66556008)(186003)(66946007)(1076003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?IURjRsPENvilrWuuU2O+5h5iVwhCNxGvFzQD6OaxZrUtOLlxE0Wb1HvUs90Z?=
 =?us-ascii?Q?MrLlMsMnKATBlI7R59GgkW9zUKZ0MD2vnKjuP47NubQMdinaQif/zgAkjolb?=
 =?us-ascii?Q?Owh3kNLDQDCra1Qq2Q0XWxmP0eqD0kFLftAxM5emmMLK2JQsfCfPwHMDJE7Z?=
 =?us-ascii?Q?5fY2V0LjSCZXisJamImFuJO3xtoySZZBKcYurzOfwg6aXGF/CCB8X2RWmAmE?=
 =?us-ascii?Q?HTNZK/9F4/9bysYcAh0n/lW5yJQiKnxNno97VgIQadEqY459Y0s5TwA/sawY?=
 =?us-ascii?Q?GpWlVULP+mNjsNwUAvpJgQHa4J2284zsfD2z8W1ovP7RzVagYqt6rXEYs2+e?=
 =?us-ascii?Q?sGEs5q5pjfokpLZ71Gbvfht6siVbe49dZvP/euohoXYbRLNxkMYe0Q1BqH0e?=
 =?us-ascii?Q?lUn/0C0fg1TeLN//V885HYVYsErDxQOzWQPGgOFCucIzqER+f20TbH8kUGcC?=
 =?us-ascii?Q?V+g9gc/Ly6P02+CeQaaBSnqQqso5NGvH7puH+CF4a+chZgESoVgeeNuuRYyV?=
 =?us-ascii?Q?DiKnc0sZ8vxexcXG8e7zY2UzYG6f7NBhn3GG5PnerB4VFXTw00cMVHG/4gvs?=
 =?us-ascii?Q?RjHTWExHAWEjSt0LY3VRW98Dr3Mb+XR+me3NOc4Sz9ovFDivcZdyPlbYMfLM?=
 =?us-ascii?Q?ZWWEIkKZPq0XLiulpa2LGGFmZQe6VTCHyEOXIyr3VayqowmhD/Y/x5l+ey7x?=
 =?us-ascii?Q?xk1ilzWhd+oQ/3f7nVFpG4X9UVVZB0nELe6UlUaXBVs3JNdq/TJbKxk/5FMy?=
 =?us-ascii?Q?kF6uvrJGWi5fNLhwW7dZDNhcwTsqZFx2JN2j0DHwDT15qA1vsfs5SWICjYEc?=
 =?us-ascii?Q?PQYAwya8tiYITeBTRVO1MuBQoQ3ukK18zH21jGdyNAyoPqWq0RnUiRTBDUsk?=
 =?us-ascii?Q?sdL9b4lxyPUm+Va10xIB8aVdSFmuAfrdGFaTFiMHPH3RsVOPRwX0goeNbEpy?=
 =?us-ascii?Q?GZCj/1YmvJAPJAdQ8jZhS+P0dYJwqhR1gUHJgGkBFzeCSUXqej82o/D+j6k9?=
 =?us-ascii?Q?eO8HtnMX3MZBDO/JJeUhvMREfNmBaYzOpOZDWYMhTdfQ7S59ng5c4bxVl4XI?=
 =?us-ascii?Q?rxq2ditpK0WGY5vnLgTzcl7/XKioom4OSsVBd+tRbUycwjHfLOo+1wmXu8P6?=
 =?us-ascii?Q?3mvV6BfE72Zki9/nKtC1xMiXfhxNGrCUoBl4THlNvMGBPJ5kDxSItU4fa96l?=
 =?us-ascii?Q?RSAI2qjCUDL+b6oMK0fwhZZA+kKHawILuauSzwMdYavNHMcYMhuZvy7c0njM?=
 =?us-ascii?Q?bLXaYk+LilFsihTu5ZZJGrHzl+PWHIuDLu2aOI6XqBGegkCYT16MEMPcEhIV?=
 =?us-ascii?Q?wUwGOQ5kjJGS1Of8otqCTTz5nXRRWRWM9DtnDvfh2DsRzA1cgM24QguLQf9G?=
 =?us-ascii?Q?SsStuUnB6H3aILcSa6DYFSY/+4KXdYLhBBMIvBq18zlibnV/1CG4OeiTN5Uy?=
 =?us-ascii?Q?eYsuYBjIbtqg5mZYi4x6+NqyVNIFYq7a9Jtjqu/8H4fhi4yyXca9tc+Pph9V?=
 =?us-ascii?Q?H2UM35OalRW4ZN44lHPL6+L9iaabtktFmiUWcAccj8xFMxT0qFlpXMu9wra2?=
 =?us-ascii?Q?ZYNOB6hqzlhzG5gZbzMlYik5i9nnbN7WGzuiG7L8?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 03a0603b-2308-488b-5202-08da604aa981
X-MS-Exchange-CrossTenant-AuthSource: BN0PR10MB4822.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Jul 2022 18:58:21.6517 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 95JWmIfEgGI+x93aItaIUVyOSbTlUpuZVpJn2kKNEDsj6SdPmVjTGn1sEnqI5oFA9WG5FLDntI1Jx6tlwwrujQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BLAPR10MB4994
X-Proofpoint-Virus-Version: vendor=fsecure engine=2.50.10434:6.0.517, 18.0.883
 definitions=2022-07-07_15:2022-06-28,
 2022-07-07 signatures=0
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 bulkscore=0
 suspectscore=0 phishscore=0
 mlxlogscore=999 spamscore=0 adultscore=0 malwarescore=0 mlxscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2206140000
 definitions=main-2207070075
X-Proofpoint-ORIG-GUID: e-czUbaq8E8z51O_0PLhcfx3tJk7aau0
X-Proofpoint-GUID: e-czUbaq8E8z51O_0PLhcfx3tJk7aau0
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
X-List-Received-Date: Thu, 07 Jul 2022 18:58:34 -0000

On Thu, Jul 07, 2022 at 03:34:38PM +0000, Darren Kenny wrote:
> With gsub substitutions the offsets should be validated against the
> the number of glyphs in a font face and the memory allocated for the gsub
> substitution data.
>
> Both the number of glyphs and the last address in the allocated data are
> passed in to process_cursive(), where the number of glyphs validates the end
> of the range.
>
> Enabling memory allocation validation uses two macros, one to simply check the
> address against the allocated space, and the other to check that the number of
> items of a given size doesn't extend outside of the allocated space.
>
> Fixes: CID 73770
> Fixes: CID 314040
>
> Signed-off-by: Darren Kenny <darren.kenny@oracle.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

