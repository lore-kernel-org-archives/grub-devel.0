Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mcX3v-00041t-8F
	for mharc-grub-devel@gnu.org; Mon, 18 Oct 2021 14:08:40 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:60506)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1mcX3s-0003zx-Qb
 for grub-devel@gnu.org; Mon, 18 Oct 2021 14:08:37 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32]:30094)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1mcX3p-0005nJ-5r
 for grub-devel@gnu.org; Mon, 18 Oct 2021 14:08:34 -0400
Received: from pps.filterd (m0246630.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.16.1.2/8.16.1.2) with SMTP id 19IHfmQI018514; 
 Mon, 18 Oct 2021 18:08:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : content-type : in-reply-to :
 mime-version; s=corp-2021-07-09;
 bh=68pViX2P8o+gVWsJDXGGV8hqzpwUuiYZUlVErphaPCs=;
 b=UY1cFhQy3z16ZM3nkliva8lhG7VrRD8kbZNxvyt4dExYyO0CQLVfk3n8Ae6IqIz7RdeL
 z44RqAX5+tY1DmAHERLWy14looc9y3iGi3Vn2kjNCJqWvOJHeqFvizqtDd4H+WH2D3p9
 NHTuGTNO8wjNlDadJF7rP1ti8Mm5i9bvFODh8K/fk7jAJ5AMgO2r45dhV/VnqznvDGJZ
 1uloSrUiPsyXkCLAMuao1C6vUGbbmpSglbyYdmTyk8B8pxwJm1jDmcV5kW26I5GO+o7B
 ORndZaPtPAsmRc5trFq3Dl7tNQ8dy8RMWoOVdY3HM7eN5UCJ7E6PoyapxiwyCqAx93vs FQ== 
Received: from userp3030.oracle.com (userp3030.oracle.com [156.151.31.80])
 by mx0b-00069f02.pphosted.com with ESMTP id 3brjxn5q5n-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 18 Oct 2021 18:08:31 +0000
Received: from pps.filterd (userp3030.oracle.com [127.0.0.1])
 by userp3030.oracle.com (8.16.1.2/8.16.1.2) with SMTP id 19II5SRl024460;
 Mon, 18 Oct 2021 18:08:30 GMT
Received: from nam04-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam08lp2175.outbound.protection.outlook.com [104.47.73.175])
 by userp3030.oracle.com with ESMTP id 3bqkuvwrcw-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 18 Oct 2021 18:08:30 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=GPK6q8RulTcevMnNSg2EjLsfzblxAXhTgOzrxZ8nzgxDxxmgeD4Gnwxqtk+77fXGVGLdiMrxQHqYJoESJnSIcVJiMG7ZxjX+xYkVgfY/fPXyVk4hbBcuxPn+bk81SSNJug5xLra3qBu7/hc4+/vnzEW+dkp8fqjV6fLYueT8rsNWweLjEpjj+cpngUpMclAy4ofh8rNYj7RWB92+V+P3LoHIySDH6bNOaSZFrAtOZeDcSthszdAcvMiQOZznrVJ/nM8HrytDO3y5280izrmqwsRTw6KtzViMtIofGUhVKnHiIIELbimAlrpCXqh7BpdWngu1wblUNXRtY5M8BZb5eQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=68pViX2P8o+gVWsJDXGGV8hqzpwUuiYZUlVErphaPCs=;
 b=QVdlXJu0rFkeibjngQob/L+8V91XVC5kw9pV6Z/5XeOmoZDmG60I5EDBtkCtxt3lM8/GhG+TKb799m0qX+I3DZddkQQbpIPbTHOrxP8ZGYguwObCzXUgeds+B2YzNeB7gvR8RLjzh+A2apzDrxiz/k1Sh2iYs8f2JGRZCJ0nmBDdyLhzYje4D4rymRySaaXvKfQl9GEnXHMR6yzDAccqBohDqOlxyU1ftxq3WWGTNGgf5iVYlYaGvZa+OKKH4NOvQQBkzJeJamyy5NBsXG/WAtC9tFMXvHfWcGiccgZwGQ4WmErbxVpJSGsnyDuz4q09CyTUPwV7VGXupBql/CpJVg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=68pViX2P8o+gVWsJDXGGV8hqzpwUuiYZUlVErphaPCs=;
 b=zpROi4wLustVF1KgPcgbt2L5GlSb/yuT8YD/iAKw8NwNmzIqp7l+CsShxgeySM/qnH3/O+l36KPNzGM8/FeneIqD4xyQc4EmdbnY8Vt30zQktEuR+K1kuIkkKEkR9TOASfpa6QmkQpl5/es8p3/ViYmYFjV+bF2kH2T8g9SJf8A=
Authentication-Results: efficientek.com; dkim=none (message not signed)
 header.d=none; efficientek.com; dmarc=none action=none header.from=oracle.com; 
Received: from CO6PR10MB5426.namprd10.prod.outlook.com (2603:10b6:5:35e::22)
 by MWHPR1001MB2192.namprd10.prod.outlook.com (2603:10b6:301:35::28) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.4608.17; Mon, 18 Oct
 2021 18:08:28 +0000
Received: from CO6PR10MB5426.namprd10.prod.outlook.com
 ([fe80::8ce2:5d61:63af:eb84]) by CO6PR10MB5426.namprd10.prod.outlook.com
 ([fe80::8ce2:5d61:63af:eb84%9]) with mapi id 15.20.4608.018; Mon, 18 Oct 2021
 18:08:28 +0000
Date: Mon, 18 Oct 2021 20:08:21 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v2 0/2] More test fixes
Message-ID: <20211018180821.ztkimukjqgzfmywk@tomti.i.net-space.pl>
References: <cover.1634244868.git.development@efficientek.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1634244868.git.development@efficientek.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-ClientProxiedBy: AS9PR0301CA0052.eurprd03.prod.outlook.com
 (2603:10a6:20b:469::7) To CO6PR10MB5426.namprd10.prod.outlook.com
 (2603:10b6:5:35e::22)
MIME-Version: 1.0
Received: from tomti.i.net-space.pl (84.10.22.86) by
 AS9PR0301CA0052.eurprd03.prod.outlook.com (2603:10a6:20b:469::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.4608.14 via Frontend
 Transport; Mon, 18 Oct 2021 18:08:26 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 3c205b25-cf8f-4efd-fd9e-08d99262491a
X-MS-TrafficTypeDiagnostic: MWHPR1001MB2192:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <MWHPR1001MB2192E86FA07E6796F3C6B4FDE3BC9@MWHPR1001MB2192.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:8882;
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: 7wJeG1ipCdNLRX5mcTdHW9tQ24o6vXCOTnvHzY6TCWdW9bxjP665DfDmhFphuakz8Vu4KDxjJk6cX9P8qVxEGjDQNAFFLkbnh6sR3LiqklglXHxZTmGhSowKUaHvbCrOTjASUmh+K4Zz0zUFvD7H+e2ySOksW2oS+053zaXir8FWEN7CA9p2jRP3EbiDlPj6NtiSlSf+t5uR7IvxKFFAVbSxrYlrcY7v1APmqEZzjliXatAhDlG+ZvoJDyG0gf0PKNgj35u/8isnFoK3BFfiKZ4PNudEwQurjTwXQveW/ww/wx1dKuBwwWB9NIsdZ4A/2kE+ab6FDyeOdTf+VxlPO7MTm75o3D6j8Kg4PmAHU19eRWqezRkvT6MNv5R85a9h27uLbbEIIoKv7XWtRwD5I8SdVQTX5yrK2Oxh/loG6cSfYv3gVO2l66ql45QLSZHW2xiWvNL7ssNd7nXT/TSiQv57e/1WxeVjALOJykOL28J1G9Z0k7wfWDXF2Uqv+OPHEEKEFbHVUu8UXDo2X769wn8UxGJi5sCHvqD0XQARkBtF/5iTMBc4214HSK//FMwomf+1DtPEfLYRlKTV7V/hT1pG/Q05ta//8zvzzO4M52pR0QfaH6AaozbFlBqMYWgDBeugynM6t7d8N5Wok/Bi5/ASZLCQlXKK1i8pCTBipCj2R3ZV5XsnUbSKHYnyXleLAavUeYMLjkcyU5Ju9DgpCg==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO6PR10MB5426.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(366004)(38350700002)(4744005)(38100700002)(8676002)(55016002)(8936002)(1076003)(83380400001)(3716004)(6506007)(66476007)(66946007)(86362001)(26005)(508600001)(9686003)(186003)(44832011)(956004)(4326008)(5660300002)(2906002)(6916009)(7696005)(66556008)(316002)(6666004)(52116002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?/ZjMRkd1J7Yi+ZinQsjYIkUQtBIZ3Cuboca1yXRn3xUC962hnK9nEBJ62w/f?=
 =?us-ascii?Q?2BEUNX7wO5lp5P7EQb5uyOas035SkEekPp489dlV3jSicYV/sAr9YWN0Reks?=
 =?us-ascii?Q?VuBOVk5Wwph5w+kQIyWr5uykNuvR7+T5GFN7ItvJ54BAN4Mw/UbRb6UF+KcB?=
 =?us-ascii?Q?Zl4CkzWmlMyycDxG5AbwAAE2vbij71tqvudjf7dQPgmGYnHhXF0k5fIOzX6f?=
 =?us-ascii?Q?KpWbUAp5GHCmkNaCwhIshaUguAb3LynvpQYYe6fP5VUBHiudhFkPo1OVWIU9?=
 =?us-ascii?Q?4Eb1GGNH/hex4v6Ve55HIRYA/tDkVv7iM3mla19EKz0H1s8DkHZ4/G/LAqsI?=
 =?us-ascii?Q?X7aBvXWx6RASR1ELpTR+JvIdcu87LnVky2Y0Xv+XBX3qpXhpshbSnZWARlih?=
 =?us-ascii?Q?bI7M7YONaGpXMtj8XyEDAyxHiNELH+/rPpBrWTi6+S999NGvcBwv8ozJjL1G?=
 =?us-ascii?Q?bRuwJI9uS6Gl19A7GT0HA8uVyF7q6PT3uYRymlD5Q7EBLmBXV6JxquGYCmvp?=
 =?us-ascii?Q?hzpOyMdBpPANL1mCohFYsG8bpgu61AqaNwOwP1HNhaUAxstAnKAgZEwxq5Ov?=
 =?us-ascii?Q?fmXpe8y0GSguMWGWL6UJEGQGqmQ+CjkXmP/+nkaQobFnyvJDuPnd+gkv8f0Q?=
 =?us-ascii?Q?C/8BwRv31i2PxepreYFtE61Zyk+1ZnIIr9iPMcil6AoH2HAgdIRgJ7/oZq7H?=
 =?us-ascii?Q?N/cqN41FzexQ+avcgHDZPOw90tbr3hE5Bbj1SG8HY0wq3W3v578PCGR1PRDn?=
 =?us-ascii?Q?P7ZJLMTuZh+F4MRVoATR4UcRAYbHE9/quvs0niIYxuQ+4Ywrbbe6eAMrVcm/?=
 =?us-ascii?Q?YlBPKgFpAN4XDkpn6n9qBG1f0Vl+UFNtc6vk9j4I5Boi5TQmZOX962BAMsmj?=
 =?us-ascii?Q?HloumBAkLyw+91e9tnU0bIODLtWwjM9df9XyhbXDpbtL+aWkmtGRrq99ZrjJ?=
 =?us-ascii?Q?4L0tKpZX7TmJQAwD8haRI14uJuwHBedPQXe1XgCArT9+OeoQrhRfHXnb8GuD?=
 =?us-ascii?Q?7mw4S8FPlD3TOlWSc8NKiXbC/UmS++nyMVt1RG7wjFul5FsjyUGRzyyGgkmM?=
 =?us-ascii?Q?KKUsj1RKcWI5OpubTQOLCXHdKLH9mLzdscoAEDjT0Ej0PL6fNQ35rRtZF5JW?=
 =?us-ascii?Q?GedcLC2NYDz3m+CrXJZoemQ/wg5keB1ZoD8YlTqs/0RPelnS2MbiVdC2lso5?=
 =?us-ascii?Q?/bU3kfKIUxX+87wkRYp57E9sMJGGct0jDv2MCcHo5xuzOuEKLMzCF4EEntap?=
 =?us-ascii?Q?C5+uX9hJdqsS983k6ZHLmSCn/7QySRALaADrh/rk7/emS1O4oP0LeKBX9faZ?=
 =?us-ascii?Q?iEU9DYkXeo67rc54oH2vQQFu?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3c205b25-cf8f-4efd-fd9e-08d99262491a
X-MS-Exchange-CrossTenant-AuthSource: CO6PR10MB5426.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Oct 2021 18:08:28.1995 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 5tj+9Hr35vg4TZsUn73YSSNsb4KhupvQHDJ8P/vunYgfIg1U0QDQr8y7fIWhjP4aTqpDVP69L8Lxt/aD266jyw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MWHPR1001MB2192
X-Proofpoint-Virus-Version: vendor=nai engine=6300 definitions=10141
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxlogscore=999
 suspectscore=0
 malwarescore=0 bulkscore=0 phishscore=0 adultscore=0 spamscore=0
 mlxscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2109230001 definitions=main-2110180102
X-Proofpoint-GUID: fy8SRE0m4NJYh7bWlifsqnrUbIUwoHpx
X-Proofpoint-ORIG-GUID: fy8SRE0m4NJYh7bWlifsqnrUbIUwoHpx
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 MSGID_FROM_MTA_HEADER=0.001, RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Mon, 18 Oct 2021 18:08:37 -0000

On Thu, Oct 14, 2021 at 03:58:06PM -0500, Glenn Washburn wrote:
> Updates since v1:
> * Rebase onto latest master
>
> The first patch changes the test exit status from skipped to hard error, for
> tests which fail due to missing dependencies in the environment.
>
> The second is a trivial patch to parameterize all uses of parted in the
> partmap_test.
>
> Glenn
>
> Glenn Washburn (2):
>   tests: Test aborts due to missing requirements should be marked as
>     error instead of skipped
>   tests: In partmap_test, use ${parted} variable when checking for
>     binary

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

