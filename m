Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nWhqj-000832-KY
	for mharc-grub-devel@gnu.org; Tue, 22 Mar 2022 12:59:13 -0400
Received: from eggs.gnu.org ([209.51.188.92]:59904)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1nWhqi-00082s-TE
 for grub-devel@gnu.org; Tue, 22 Mar 2022 12:59:13 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32]:31818)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1nWhqf-0002X3-D9
 for grub-devel@gnu.org; Tue, 22 Mar 2022 12:59:11 -0400
Received: from pps.filterd (m0246627.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.16.1.2/8.16.1.2) with SMTP id 22MGdM6J023195
 for <grub-devel@gnu.org>; Tue, 22 Mar 2022 16:59:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : content-type : in-reply-to :
 mime-version; s=corp-2021-07-09;
 bh=bStPav6LXA5bgR1Sv52BHBt3DXGfLX5i5GOC2YuYRvU=;
 b=1H5fmUGu9qOFsar0yoZZH51NIVPrpLgbk3ItOXNzvcnaAP5k81iFZYZwcHdbCdcToo4J
 KdErQ/uBrmSmyMkYSh94bkQmdI5ndXMVKh+8Ewq/INIg/Pj/zAPuQFfjiw7jMrS0shr9
 bMyf0wB/1OgFosNGkPjej3e5IVCxUqtk4G2k47CSqml6sdEOh2Xj6MG/C1uR0JZ9cP+8
 j3OR1qB6x5yO+zdb/T0dvNlKiEv3yt/18S2abi/EDJ3GoLMAU9zxeRB1ggCaX2+JQV5f
 LeN2W3FSrNa2FlzWfv/kqZmeTRZjp33+3yUSMQX8zcGv0eGmFfyaoU2+urUAD9KXLJdr 0g== 
Received: from aserp3030.oracle.com ([141.146.126.71])
 by mx0b-00069f02.pphosted.com with ESMTP id 3ew5s0q5gm-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 22 Mar 2022 16:59:01 +0000
Received: from pps.filterd (aserp3030.oracle.com [127.0.0.1])
 by aserp3030.oracle.com (8.16.1.2/8.16.1.2) with SMTP id 22MGkCTV114040
 for <grub-devel@gnu.org>; Tue, 22 Mar 2022 16:59:00 GMT
Received: from nam04-bn8-obe.outbound.protection.outlook.com
 (mail-bn8nam08lp2049.outbound.protection.outlook.com [104.47.74.49])
 by aserp3030.oracle.com with ESMTP id 3ew578v68x-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 22 Mar 2022 16:59:00 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=c57fYKEU7AhDQJHZjQaBRke9EiNwAkwUpu4ixBW7FBL9/vNJISwqmSNNFI+D34gHex5BmzQ+WxNfwgxP0jeTLbaN+6CWKz5ReKoKOG7HTFwQnTyRkl4XDFKlIpbXZrHlorFE8o/UeNCwpVI8U0IXkqRcJv+4vY7ikAKkvNUcWRYT3ClSAB6Y4BuSBkVjc9gfC34eaP7usd4ls9cl2ttbYwFq3c1XX0j5tfMlVwjrMArVER6ZmnD7p2iVTHAmOVp5AoTXKDJgirbUg2KEhXp1rx2yYHyYspoUoNzuqVwd98E75T/l7yjSW1RZtitIxv2ps9qgYDnppUlUZIB1MH+xqA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bStPav6LXA5bgR1Sv52BHBt3DXGfLX5i5GOC2YuYRvU=;
 b=Y7/MPuKKbFbXId+wyR9P0j1ebAvRm/fSUs7pC2Iwe5VbQf5JOpNYs34hU+zEtUaS2f3N39CE0MNL5Z9hB0dRrm9dN9sCszL81t5qo51J0AYhz+5rAokzvvWPR6hRND7UJEYGpWAQOvSmcKw3chtrtBlMRYsCN8dVWVWtfdK8rLjE8XcOWENmsT8H06eLGliIFkszP8Yx3nUGY/74fzSOqQP8AJOhRMhbwsUp1dQPM2p36f0Jt13k0M7SfGr5FRjr6T2qvmpDxkkM/BYT7VMyhA9ZbcKWg1z/+7xJNtzFsuvcshbrlMBlsCGKDV3br2JTXxXlCgneTj9fgMON68ETjA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=bStPav6LXA5bgR1Sv52BHBt3DXGfLX5i5GOC2YuYRvU=;
 b=J2is7pnOpnlxs/XRq+L9RYAlX1evFn+ebXIyDlFdDGNi5BMTwt6YHAMcJ1ENv3ZvbvOs1xNwC1XIytIz9FtC3W9VJ/Z9nnlFM1Q6ilRxSBUlFMZ3aVHdv54fpiz/z+ng+rJSGC3QvFI8lOtPoFUMGtzZLT8R0CxO4Jy7JGsdVys=
Received: from BN0PR10MB4822.namprd10.prod.outlook.com (2603:10b6:408:124::13)
 by BYAPR10MB2934.namprd10.prod.outlook.com (2603:10b6:a03:85::22)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.5081.17; Tue, 22 Mar
 2022 16:58:58 +0000
Received: from BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::13a:62fb:671e:c7b7]) by BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::13a:62fb:671e:c7b7%7]) with mapi id 15.20.5081.023; Tue, 22 Mar 2022
 16:58:58 +0000
Date: Tue, 22 Mar 2022 17:58:50 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Darren Kenny <darren.kenny@oracle.com>
Cc: Alec Brown <alec.r.brown@oracle.com>, grub-devel@gnu.org
Subject: Re: [PATCH v2 0/7] Fix coverity uninitialized scalar variable bugs
 in grub-core
Message-ID: <20220322165850.4sjebfkzfpeeavo2@tomti.i.net-space.pl>
References: <1647844142-20619-1-git-send-email-alec.r.brown@oracle.com>
 <m2h77rmrc6.fsf@oracle.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <m2h77rmrc6.fsf@oracle.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-ClientProxiedBy: AM6PR04CA0036.eurprd04.prod.outlook.com
 (2603:10a6:20b:92::49) To BN0PR10MB4822.namprd10.prod.outlook.com
 (2603:10b6:408:124::13)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 599c2330-4ede-4f83-ddb1-08da0c254176
X-MS-TrafficTypeDiagnostic: BYAPR10MB2934:EE_
X-Microsoft-Antispam-PRVS: <BYAPR10MB2934D641EF96AABFBF057DB2E3179@BYAPR10MB2934.namprd10.prod.outlook.com>
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: P8z4bvKYrj22E8klTU7gTRyeBMAj5pnceqPaSSA3K8zGqFUVXLGUhKTTYpy/FtgNJrl4BfI5dRdXcLq4J5doOyeKAph9EjEEykBqCjMo75gGNuFRCTupK6Uo23Fzorc/4LsCyQeqVNiS2eO90x/Lx7CX1TWO6bzR/92yqXD4+veYIWWD/DL+C9e2dIgSBpQVP1m4l4IVqvN6D+rCx3XfkO1UYq254uqR/A0HoWV9Ti+2QxH0kx3qxJN1CP6COzrdY2QtmpqDgh7xlfDBBAEvz+LuOdwxwTTk36R9/vBdw704K+sJ+RyIBcBOYF4sff3/kHOU8lLQp8KDzfuExlEPxgm8pzCMMDd9/knTZBwc3IG+Atth15JGKbR53R2rZ3MHoExyxto/Rv1jjuwsnnLqCSj2BC9EnDLbJPS+BOlhyLfUKqGYWZZrMnhuVaJgcYzumvjc0btrNhkw382lD9v7imtnzFYcuuhEWfbCUv545S9QrQq5I2B1HljSmMOYRA4QoD1nJst+U1KGoLgcU3/GFH6+lXTouJyMdh4Z/sl65ok5XN6gJH25W+gjHA5J1DpM8j7QlblnLzzZVF6ExLGx0OP7+5ZHM9UqzC89u9Bdh32EvN+/pTxbLED7f69nIjrwqS9K0i01H4Ws7IyY6eUSmDHn+2cHrQUkDCkC6gUZfJvBUYEuKqcS74CXNDYrvTlJ
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN0PR10MB4822.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230001)(366004)(316002)(6636002)(558084003)(6512007)(38100700002)(38350700002)(6666004)(9686003)(6506007)(52116002)(2906002)(66556008)(8676002)(66946007)(66476007)(6862004)(86362001)(4326008)(8936002)(1076003)(186003)(44832011)(26005)(5660300002)(6486002)(508600001);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?7bKCANPc+A5wrdLtILzUHuo8quBIPqWZQJ0leG4mwEw6U87XaURTEpTaJZNf?=
 =?us-ascii?Q?ShXg/dYkYaxQv29a1pmqCuSothN/lb1fBJxtS7EJn5eubdhn5SYqg/UgVUXL?=
 =?us-ascii?Q?Q3ULu6p7ZoLz1pknr4csJ19TW1A7J55pT/5buHHK7z7y3XeMV6yHIYv0Jd/J?=
 =?us-ascii?Q?vkiVhsasgOxk1XXB5QVSUURK7E32tpcN4bpHq+YtddIyRBHTFvpNaes0ZdRG?=
 =?us-ascii?Q?DLZhQbmyp3hK9UvJ3x83mN/YvIwvJq3SCaVwqsNJuCyX6+NqgJqyq4xqEhpm?=
 =?us-ascii?Q?2oVfZzXdhteTskG+7kzg+dyus80MUwiCMFDxHkJi1Hi+gy64Z3t/D1z8l0d+?=
 =?us-ascii?Q?3RITvCagJ7r8J50GBmoPaU3iljFyG8tytaQF5Q90wp5o3C42xzZ91lvQp6Sz?=
 =?us-ascii?Q?gBPMmUGNOA/Mu6E2Y9fmoUCwFZBjShtrt6w9Dq1PbyvZ6npifqzd6eSgUCX4?=
 =?us-ascii?Q?0/tRrhR3us8nhzzDtaWNKUFgN9e9e+PRe7HwinA93HwO2BmBVzJKdHPylw+d?=
 =?us-ascii?Q?GYE1A3hm8x4dvxDQSn4/H2flQ/hWtMjEI4+PfFQ0AzaT3AWF+zbr5PFXFfk9?=
 =?us-ascii?Q?8JdK58ITgKxtRoSsPNFtPore+7eOKnqXzPAmQWnL68wWNs+ofbMMaSF33lXB?=
 =?us-ascii?Q?LpNY4HW0zkIjmw4oMYKYVIbnN3aGhbkD2NjQjTrWSI5mp3oq0itOSaahJ7JD?=
 =?us-ascii?Q?n/eEFrpRB08k/hFHdreUad1ivG4xt0061WsGdI+gvXnJcJlREP/XdawaXVG6?=
 =?us-ascii?Q?iUs1poAeyGXC7NuDHjKqwm5R6LRq1JswQfkZj/pdisajH/ma4ujpQdUzSM7F?=
 =?us-ascii?Q?G0zK8+kmWVwpHcIXMyKj4mMJZwqfmJZR4o0Vz1vweM+YevAxYvxGvY97zmzG?=
 =?us-ascii?Q?7MVUBBeuk02/SGQtp4YKgntN5AU+KODgZ9N2kv7vvQnJacVop3BM0ZBnSiaA?=
 =?us-ascii?Q?iptD+ns0ZUD7brAOlCh6KGeP/rGqGZf+3LF8XtprKu+5uaq890JpQOXk0jRv?=
 =?us-ascii?Q?Lvu6QedJXOITzblUP4/VhfgWT6dnk97aAtnJA7Pyg4Ie5Iq8vFFIZdoCaqp/?=
 =?us-ascii?Q?G3aq5AC3Q3d5UThQRSR+dzs+auyaj+nFlleuh2C//olKkGvm8lKn8H7jBf3u?=
 =?us-ascii?Q?fNKxJJ8YnQ0Tq2Imgk+Od+xInH9xJD1D6IlsqBC5BNjmlI1Z+JiuDXL/pNfO?=
 =?us-ascii?Q?DSRjIv95f/IycFlzbskJlFgCYki4SjjrNn2q3gHk+xjQmLphXEIJg8pY4F5k?=
 =?us-ascii?Q?7L0UvRpZSttLrMHyYnlwq4bfkVYb8jPXmEDsdBYYJWZIDXGp9UviDSOFOGzA?=
 =?us-ascii?Q?+Btlq38VqkCKv/uzP5PTvkIDju4anrA2xLtkba0kS1CmZN0W28E1c0G+Uv6W?=
 =?us-ascii?Q?LSp+TwM6kx2vos41Bx28G3V98AAVzzLoeT+metMQN57LRN+BpktVZUPcmRMo?=
 =?us-ascii?Q?bsg1bG0xO1dY9eNKuzlYElJEv+GSQPkC?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 599c2330-4ede-4f83-ddb1-08da0c254176
X-MS-Exchange-CrossTenant-AuthSource: BN0PR10MB4822.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Mar 2022 16:58:57.9710 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: cZS1CjiIWuD10bgam3z4v2VCFtJxYL7tiAkUEVuguLJIq/urLqkFnQf3B+GoKQRRWnfunxHPx4KPKr6gqYfWHQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BYAPR10MB2934
X-Proofpoint-Virus-Version: vendor=nai engine=6300 definitions=10294
 signatures=694350
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 suspectscore=0 spamscore=0
 mlxlogscore=861 phishscore=0 bulkscore=0 malwarescore=0 mlxscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2202240000
 definitions=main-2203220092
X-Proofpoint-GUID: _KnbyvJYfKbTP8zhIUZlLPSB-6PiQvM9
X-Proofpoint-ORIG-GUID: _KnbyvJYfKbTP8zhIUZlLPSB-6PiQvM9
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0a-00069f02.pphosted.com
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
X-List-Received-Date: Tue, 22 Mar 2022 16:59:13 -0000

On Mon, Mar 21, 2022 at 12:18:33PM +0000, Darren Kenny wrote:
> Hi Alec,
>
> These changes look good. For the series:
>
> Reviewed-by: Darren Kenny <darren.kenny@oracle.com>

Same for me, Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>...

Daniel

