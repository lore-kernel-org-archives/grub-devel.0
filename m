Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lqJfx-0001KF-KW
	for mharc-grub-devel@gnu.org; Mon, 07 Jun 2021 14:08:37 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:45514)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lqJfu-0001FL-DN
 for grub-devel@gnu.org; Mon, 07 Jun 2021 14:08:34 -0400
Received: from userp2130.oracle.com ([156.151.31.86]:40420)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lqJfq-0005s6-Nh
 for grub-devel@gnu.org; Mon, 07 Jun 2021 14:08:34 -0400
Received: from pps.filterd (userp2130.oracle.com [127.0.0.1])
 by userp2130.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 157I4UKR173803;
 Mon, 7 Jun 2021 18:08:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : cc :
 subject : date : message-id : content-type : mime-version;
 s=corp-2020-01-29; bh=Gn2eeJNRA78/GZ5d7+d1RdG0fuEa16kxuufASLUe1rI=;
 b=XDehW3BHbgXJRyPBhqmetkqybGczvXVU/vMcJujAXt897lAYMOOViN6qiLS53pmW5Mbj
 ESKqEF5qTRVstxpyvjXCv37oKBxmpIJZqn92bNJ8EhbquFyg2rKqE3JGhg8yNkUPxk9E
 hATxFU+McP+yJT2SeQHtjX7ZdrrIbz76vDX/chkZFPOfyJqOh8sJ+9TOBK+V7np0Q+iv
 DJJ6WHL1S3LsekJQdJGxE4yL+3akUaAfZg8STzPJrx7BYlynTcIfvQDe6v0acet6r7Fk
 0bOTK8Rs6UmkN7sfkLKQqUfwP6VzTnKjU/8UCHa1xhc7lWmEV9NQeXkbThX0Bijf2xtX sQ== 
Received: from userp3020.oracle.com (userp3020.oracle.com [156.151.31.79])
 by userp2130.oracle.com with ESMTP id 3900ps3t5w-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 07 Jun 2021 18:08:12 +0000
Received: from pps.filterd (userp3020.oracle.com [127.0.0.1])
 by userp3020.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 157I0wr8084080;
 Mon, 7 Jun 2021 18:08:12 GMT
Received: from nam12-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam12lp2046.outbound.protection.outlook.com [104.47.66.46])
 by userp3020.oracle.com with ESMTP id 390k1qa53u-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 07 Jun 2021 18:08:11 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=gCHiOWz0CRvYPmYoCIHh/zU+5vkUSm8XAEpdixiYmnyzUT0H8pSndF+izExIML2tqdCdpqA+n6c+YqiD/8VOjno4jkC5vimyptKkMav4i2O1kr5XBjy6L3RYTGF3Wb6P2LGkvKn0OvsJcKaOV0pYB68/vosybJVUFgPWxN0onEQi1AMt7tW1xFLBWFHhNFHKRcItXSfuQy1ihKhQUiVi7hRQkZ0WLZeLDykIzXhaJBcTxWvls9I2yyc0CLlIpkoOkWZNj9ApjWkygC59XK8dEjyEd326isdvsLZfaS1xmWuV4Tn/TyQGcFi0V+qTvpLZRbVBJpHsokb3W+miRRhMBg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Gn2eeJNRA78/GZ5d7+d1RdG0fuEa16kxuufASLUe1rI=;
 b=jqGryexZ/FopOLGMQwVctIsTJJ/w+E4BGvcET6b4oHSs1K62BsPb0TgfDYPUiBJAGZ26eKVg+8UQWBqTlfA/pHM/VFkSLTRzWftJ2qAuCgru4G5WYtBebrdWbYtp5BoLh43WXpaM5iyxYiaQ+9+nDyeDB9nR/+bFAUJKIWrN15hRedzchAJolhky1Y73X1S0EbZQFgGY3yEhjZ8U5tsJzrNt4D6AFR3Sz8V4jVMaIEeXjGt4drKDyK1/ZRiUpqVnCk+yvusTZW1p3p4/J8MaeKHTgiyuTjk7ylCBArCXuMiPabdxHGy/2X6ntGdZXi+0XFqcC2OXZZEa9N75Lol9VQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Gn2eeJNRA78/GZ5d7+d1RdG0fuEa16kxuufASLUe1rI=;
 b=BRJP3UxuFpcWI1gN6uPfE9LrDTa7aBntpdPjhP70EHT4JMYKfbpVwDrZ0vp4I784Ib8rcQDV8+sQVBGyzXCOlrsUfKeHYrs3IbCZcx/fbK7oGSnhj1bonvdvIXVMzeb7z243lpqZCqHXBbPfgY9AwfVdO35kcbSXThyjvp/dExs=
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN0PR10MB5317.namprd10.prod.outlook.com
 (2603:10b6:408:127::6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.4195.23; Mon, 7 Jun
 2021 18:08:09 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::ed56:7043:6d81:8547]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::ed56:7043:6d81:8547%4]) with mapi id 15.20.4195.030; Mon, 7 Jun 2021
 18:08:09 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Cc: alexander.burmashev@oracle.com, eric.snowberg@oracle.com,
 jan.setjeeilers@oracle.com, john.haxby@oracle.com,
 kanth.ghatraju@oracle.com, konrad.wilk@oracle.com,
 chris.coulson@canonical.com, cjwatson@debian.org, javierm@redhat.com,
 mbenatto@redhat.com, leif@nuviainc.com, pjones@redhat.com,
 pmenzel@molgen.mpg.de, steve@einval.com, xnox@ubuntu.com
Subject: [PATCH v2 0/2] Add MAINTAINERS and SECURITY files
Date: Mon,  7 Jun 2021 20:07:32 +0200
Message-Id: <20210607180734.32217-1-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
Content-Type: text/plain
X-Originating-IP: [84.10.22.86]
X-ClientProxiedBy: AM7PR02CA0017.eurprd02.prod.outlook.com
 (2603:10a6:20b:100::27) To BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38)
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
Received: from tomti.i.net-space.pl (84.10.22.86) by
 AM7PR02CA0017.eurprd02.prod.outlook.com (2603:10a6:20b:100::27) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.4195.22 via Frontend
 Transport; Mon, 7 Jun 2021 18:08:06 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 63831689-0dc9-41b0-42c0-08d929df345e
X-MS-TrafficTypeDiagnostic: BN0PR10MB5317:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN0PR10MB53179CD13980CEDC8DF263F9E3389@BN0PR10MB5317.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:4941;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: 5md5wuRUKWq9oRo8l20RZN+ZDbwZY+FRTIy9TuBypmBzfoSAKcPn71lvaOtyWxOzBzQBM0evRcRcf8nmTHMkLHaedG2oClbBNev05TidJ+cdRybUNJxZgeVNcoBYjpjx06M/DXuPx/nnwMVQpM+MWNExxzaR64l1ol0QGADeabBqkQ8jCajdMY0exWYa1Bo+HzLky25wKuYfVTz8dV5D09lJPPYhylteK8K2x9R/AA5D2StM69A1ga5Njhixy22QyXc7Bt2Ja4/jWaBXKi4b809P1a97snbXVO33TA+Ac5sWZxrP7jLsvt9yIXkC3VmdgwzRfg4jWAOCiCLKsHDZgN6tq0r7cDQ+DxEKq3GU3Ak66eqTWGZZY0NgW9s7zIqFc2Osycg69tq3pzndIm/rH0Q2pCNHIf9A7uGfkliSIH+Yf3Cbsuvyo2ncXhuqLPWQEhgKWWXX8PHQSW4EW8aKvUNUv1PirenP+49oiGC9+tFJg6hfRJEcJIDxn1OYIBfL68hFiAa/xlfWkL0hBHsPozzwF0yYoEomPOQ0hFwglExSNlX6eX3FYuCPvjfW5o1a32e8pZLTF+vUOAzuOmv2jcaHpNT51joJ9JFc77yTiM29KOLrWxIl4UQwaEpZHC7f5E8fyUu3YngloDasu3BK1A==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(39860400002)(136003)(396003)(366004)(376002)(346002)(956004)(2616005)(316002)(16526019)(1076003)(26005)(7416002)(186003)(6506007)(8676002)(8936002)(52116002)(6666004)(4326008)(4744005)(38100700002)(38350700002)(2906002)(5660300002)(6512007)(83380400001)(36756003)(15650500001)(478600001)(66946007)(66476007)(66556008)(86362001)(6916009)(44832011)(6486002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?A2RIe/ySr5avXRoJtEmaWx4fZgyNSxj5w68t+mp4rmim22ONTX2nuyhJeUoy?=
 =?us-ascii?Q?/7PweZz2hssnWoqPqT5lqMVF4NwA0NSyiwsVhK7xpnYrVCYasam3I271KzIr?=
 =?us-ascii?Q?BERGVJRwudXp2ozup5sJkbC8wU1f2wTzQIHxAHl75mM60T94ONcwuxXNejfV?=
 =?us-ascii?Q?Em4akhBi9TnMTEiceTGx2IaNYn2hN4Wq8agfdsCZUCh0QMsONS9vrQceUsL2?=
 =?us-ascii?Q?fHdvY+OC6SAIco/Plh5IqC2tX7zpTVCSZwsyCq90OOqqv7MGTf6FbUu7ybPB?=
 =?us-ascii?Q?WQJQSsNcBYyXzux4306fONSVH8Cr+RmGe/7QyIp27U7c75YxbRRlUmPFXseI?=
 =?us-ascii?Q?VFZ+mqVp4uy+Ayqk7oLx/nQXkAx8PzY7jlmP3fvjx39ysNsd8fIfDzcm5+Qv?=
 =?us-ascii?Q?VAzHidYX8z3Z1YX0wsKCBXZLz5DKqYQx4iF0oc7nEk3WlgrFmddL10lm2Ak8?=
 =?us-ascii?Q?mWfEB9gYOHNIfj/rO1uPIC+wTGe55pdjSbYHIVb4GKuIJ2JWRpNY9Nwq/8ow?=
 =?us-ascii?Q?WBBN58Du/81HRR4IcVuIIaJVrVCfb0AQfHv5s4wrBhUTmHQ39QfQSMXxXv4D?=
 =?us-ascii?Q?f1QdjkjKt6SDpYXhUB0xi7/2Vvg8l7NwRmeo7SB8y32YmdntX7nNtDBnqpx4?=
 =?us-ascii?Q?aHLGkdXwMbxXn11CE+if38pFH5+wVu2hMXgIhnY+B7XiLgovmFltmqsIzHxx?=
 =?us-ascii?Q?FGwiZcpoDRWod67IePxRZwPwUN+oa/YUn4Dro4NwzC/t79r67gYsAwSVgzrC?=
 =?us-ascii?Q?cVAyeJDBpEn1O75wtqZRAuWZ8oUjOcZXsnEF4XtXBGodHCa6Ll5sUfGZnWwe?=
 =?us-ascii?Q?BWTAXsAy46dcl1Peh5I076hLOPWJKCTZOhUsGD9Upc0elF6Q00uah/o0Bqic?=
 =?us-ascii?Q?83neYdQ0D/beCU7XDLudmXQ2hGIO37Zl8gNR2fd5u6yFI2SH9sIZLxmOehvH?=
 =?us-ascii?Q?pMjCAaMoux5zyjts0BuGRh2hGgDfxlCsSwsKuduqvAgAwBCq+pbzGY4/KSpl?=
 =?us-ascii?Q?9vnsa9ADLiVwxW7502LfyMoDNkJRQPTyttowsim+03EARSeoi3UZ5L44MH9R?=
 =?us-ascii?Q?ea2aPnBgsebHYV0D8130yetw82rILyIBm+EF7PAm+GVX3yUvtidll6mClOxG?=
 =?us-ascii?Q?fBXCkubuOiW1CP3Gkvxf9d1Lh3XRd116fxPiISMgD6zt30rIIzY7YjPFfCfG?=
 =?us-ascii?Q?aHUNK/fbOVvD5kFKMs5B0Fr/bD/X+B6agAcQkzRziOh1wq+zPK/ddNrkZ9ZD?=
 =?us-ascii?Q?+DhXroXOEIoNaC9s4flqkeG6Btt8LOcPLaUITcdtgAEcCbtJ9viNXw6CBOHu?=
 =?us-ascii?Q?8kadnx0wODdqqNs89K5WHHRz?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 63831689-0dc9-41b0-42c0-08d929df345e
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Jun 2021 18:08:08.9560 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: XowuVMfliJCFl4OrYdGaR9dbRV7HA7wrwYb1bfQ5dKmH/yRDUTl4KjgyqOIhD5KdUNTaF4LKo0TnvMqJf+AZ2w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN0PR10MB5317
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=10008
 signatures=668682
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 bulkscore=0
 mlxscore=0 adultscore=0
 malwarescore=0 phishscore=0 mlxlogscore=521 suspectscore=0 spamscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2104190000
 definitions=main-2106070125
X-Proofpoint-GUID: sRLhOVZ7BnItrcAj-DhhYCkR0HntTcMH
X-Proofpoint-ORIG-GUID: sRLhOVZ7BnItrcAj-DhhYCkR0HntTcMH
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=10008
 signatures=668682
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0
 priorityscore=1501 clxscore=1011
 bulkscore=0 spamscore=0 mlxscore=0 adultscore=0 malwarescore=0
 phishscore=0 suspectscore=0 lowpriorityscore=0 mlxlogscore=775
 impostorscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2104190000 definitions=main-2106070125
Received-SPF: pass client-ip=156.151.31.86;
 envelope-from=daniel.kiper@oracle.com; helo=userp2130.oracle.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 MSGID_FROM_MTA_HEADER=0.001, RCVD_IN_DNSWL_MED=-2.3, RCVD_IN_MSPIKE_BL=0.001,
 RCVD_IN_MSPIKE_L3=0.001, SPF_HELO_PASS=-0.001,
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
X-List-Received-Date: Mon, 07 Jun 2021 18:08:34 -0000

Hey,

I want to add MAINTAINERS and SECURITY files to the GRUB source code before
2.06 release. The former says basic things about the project including who
is who. The latter describes SECURITY process for the GRUB.

Daniel

 MAINTAINERS | 35 +++++++++++++++++++++++++++++++++++
 README      |  6 ++++++
 SECURITY    | 60 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
 3 files changed, 101 insertions(+)

Daniel Kiper (2):
      MAINTAINERS: Add MAINTAINERS file
      SECURITY: Add SECURITY file


