Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lFh1E-0005up-2e
	for mharc-grub-devel@gnu.org; Fri, 26 Feb 2021 12:35:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:51396)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lFh18-0005tT-NS
 for grub-devel@gnu.org; Fri, 26 Feb 2021 12:35:08 -0500
Received: from aserp2120.oracle.com ([141.146.126.78]:42648)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lFh11-0003Am-T9
 for grub-devel@gnu.org; Fri, 26 Feb 2021 12:35:06 -0500
Received: from pps.filterd (aserp2120.oracle.com [127.0.0.1])
 by aserp2120.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 11QHYP3R008267;
 Fri, 26 Feb 2021 17:34:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : content-type : in-reply-to :
 mime-version; s=corp-2020-01-29;
 bh=4w3CcblB/mGUN9YHywdJMGy6DgShCi1Q/uKT2KsV87o=;
 b=gf09JI7B7irYeZieOuHluIibKV7v/qjTnKA1yi/+TlsDVGz4glwSVEk6nbG0XOFM8Uci
 Uy84QSWe48ED/W1Ul/0RwpHvYyDMTFsAWj6fpi1pGk7G4l/mlbu+5CQHkWHSmFHoetxp
 aZoVRCGi2TjAe8ftZTw6wD+tB6uAnkrR1A3BnSP5NnCXbAkkLEXo5YRS4iYpOr/ijzIZ
 PP+pPtDGbJXMGz80GmKI2BnGTuSq8aF2ktRAogceoN0PpyIXRK5cPrgLSyAZtA1n3kG7
 MQiy3afBUxh69GY2Uq1lvh6UqHIyyYEvzj5QLNDF0gZnmuWKED++5KkXf3umcpbq6YDT hg== 
Received: from userp3020.oracle.com (userp3020.oracle.com [156.151.31.79])
 by aserp2120.oracle.com with ESMTP id 36xqkfa9km-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 26 Feb 2021 17:34:42 +0000
Received: from pps.filterd (userp3020.oracle.com [127.0.0.1])
 by userp3020.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 11QHUJlh004674;
 Fri, 26 Feb 2021 17:34:41 GMT
Received: from nam10-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam10lp2103.outbound.protection.outlook.com [104.47.55.103])
 by userp3020.oracle.com with ESMTP id 36uc6w5nh0-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 26 Feb 2021 17:34:41 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=GrJYFvpnusncDNhfa8wkEx3Ubwb/n5zgvWxcyARWvx01hCEh9LQL0hjj6wZr9Hc9JFsWddNX9G96G6nHObEvpwkjeev+9yEYl+Gzc241Q27s3qFc5YrhtlFTytR/1rqLYo7FIi5I4fW4WtnVeZ1JGOaGZIMx58pYqKMWEZjyVU1fCndc+RjHSJOX5FIMpWSCxQUGbDtRUo6jxfOE8HKK30muNprzNWCdj4cgMr6oUEIeCEGbYNO9e3zZeBAiorKHEoiB0dN6/0LajTW1ZeJI2p/ycgtKeZaOEIBXvG3MUcWaHqkSOqqMXpMJMtDUxLedwLc3FJRg4BkcxDqJwPgy7w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4w3CcblB/mGUN9YHywdJMGy6DgShCi1Q/uKT2KsV87o=;
 b=gLw2ZytvA27SydGkH72LZCiKq4BnRAeogoS63CBNzv93Dyq20RXdgYdBDUWXfMApO138tbH6VBY6IoktCkWfCO2kSYfJ5/2IFZfgEqLUBZBKKRl5U5kki800KO8JNm5ytwEz3K3OzUNI++SkxVYjFxV9VGiYIJ4kFZh0qG5uNcUMqusB4btVMUIlCxQvO3N0fo1cG4YTeyDkM5A134Y0RbKWskPI1FjtLx3WdtGQKjFmU95o6qUQywK2pegfDzOmQAZvc6yvwECOVuSGZLhxFAud+uQItRp+rYP67bqi9G7p6nGxh+aL/aKOmq3Rcj1JtDSN+CN7WzE2QFWsqPvT9Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4w3CcblB/mGUN9YHywdJMGy6DgShCi1Q/uKT2KsV87o=;
 b=e/FLl1NBr52BhWFHAHx4Ia8JiLJ5LWeA79B1z1hsxHoepHiHWfohaf4wbkGdyYZASxYMw37anMvMQa8CMqt8bQEPWKFxNqtnp4Fk2DvEe7OKcMLmr8ivsS+6hj4QUsPq3qdtSAo9RQVkD/oK5XZBmgr3n8yIeEUaI6qZI0Xf3jk=
Authentication-Results: suse.cz; dkim=none (message not signed)
 header.d=none;suse.cz; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN8PR10MB3508.namprd10.prod.outlook.com
 (2603:10b6:408:ae::32) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3890.20; Fri, 26 Feb
 2021 17:34:39 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5%3]) with mapi id 15.20.3846.048; Fri, 26 Feb 2021
 17:34:39 +0000
Date: Fri, 26 Feb 2021 18:34:31 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Petr Vorel <pvorel@suse.cz>
Cc: grub-devel@gnu.org, Patrick Steinhardt <ps@pks.im>,
 Paul Menzel <pmenzel@molgen.mpg.de>
Subject: Re: [PATCH v3 1/1] docs: luks2: Mention key derivation function
 support
Message-ID: <20210226173431.bhbty4xujz4qs7vg@tomti.i.net-space.pl>
References: <20210212070700.19177-1-pvorel@suse.cz>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20210212070700.19177-1-pvorel@suse.cz>
User-Agent: NeoMutt/20170113 (1.7.2)
X-Originating-IP: [84.10.22.86]
X-ClientProxiedBy: AS8PR04CA0179.eurprd04.prod.outlook.com
 (2603:10a6:20b:331::34) To BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38)
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
Received: from tomti.i.net-space.pl (84.10.22.86) by
 AS8PR04CA0179.eurprd04.prod.outlook.com (2603:10a6:20b:331::34) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3890.20 via Frontend
 Transport; Fri, 26 Feb 2021 17:34:37 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: b747c028-0290-4db3-6f78-08d8da7cca9a
X-MS-TrafficTypeDiagnostic: BN8PR10MB3508:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN8PR10MB350860EA13EDBE5C9FF6B46BE39D9@BN8PR10MB3508.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:3631;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: oTBFGoJRJBAl/AFqZU3PKwSmfitnXWYb/4aDlRM8h7dqqsjv+3+bZ4G2lVkqIjbvoYjyRUlFsCF7GKIYxRfXqE3mGBy1FmdKO/VYACryXlAkegB0uiKT0s62qHejWYtLdSUsKJ++0pFQ4/Ohw2gyVQ2sKt+Lxkc7Kl8UU9HaZTw12hmF72D9RgCswSlOshfhBpt2Wx2rnASDx+8eWvGFySr1q601uHGkQrMwXMeO3R1sUmpe4W6Qd0vx/j712pH3h7mNoiO05o8s+UIkQDZj8xTkykLQJsWNVMhFX8GWkolVwloRbGvamzOxbQpkCxAylRnOkQU4ejWLV0fDMcQTngIyfN1sfwXaVyuS+Iyul5fHIaJIduCDTQXq8uZZeE2JW1Hyli7nhpmQACP2vZo24bY/O88R6AuQzdy119fMU1lxYDbw0mZEzmY/BIzrq+R6WlrvnIUBzUyW19nGApEsLT57P2z5uNiUaSKKMkWrJSDBnt2BYqSCkSbffUZblWtywJggHkxo7u+LvIndJ+GFTw==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(136003)(39860400002)(396003)(346002)(376002)(366004)(956004)(4326008)(2906002)(5660300002)(66556008)(4744005)(66476007)(66946007)(16526019)(6506007)(6666004)(26005)(1076003)(52116002)(316002)(44832011)(186003)(7696005)(8936002)(55016002)(8676002)(54906003)(9686003)(6916009)(478600001)(86362001);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?fArzHi5oGzyujxZyFPS9rO5VOPKBvJe3aDpaSJtum6bWknFGuFadxQqxasI9?=
 =?us-ascii?Q?4QPy5ClMP3J66ZsE7Tuk6wiEqb8KzS8k8UcGJcA7W3FLvy5f45ckaqSdseH9?=
 =?us-ascii?Q?f/YdweL5z1PJeXIAjSbvAapsiFckbnUWkCIU4OucpsAbUx/xuNp8oS6+n+qE?=
 =?us-ascii?Q?N/MPUD63tr8sh3ZfLo0hEhixd3kYfyEQqyVAlgKyEnAxzWwXETCuI5qxt1/1?=
 =?us-ascii?Q?GjQQ2IPKDtW2aymdojfcnXWsFjVpCuCTkUtfbpt2sAG6s7s+U1gdgQHQHMcZ?=
 =?us-ascii?Q?JHWwOP3P0na7aWUr960bvX3/7W2GJINXvbOnhPVwSZkX5GpqagaXdoqS4hyx?=
 =?us-ascii?Q?OT08dOLrj/HNFyQkU4y5PGd/d0JdSQ1gPJuuLGn5HNEAu3bAaDnkvhgiHSHr?=
 =?us-ascii?Q?zqL5fdp7BWNnstmwjMIxhRP8sy/I/fyWKQLfxYxuE4h5qruaDceRR1XQDXA9?=
 =?us-ascii?Q?L/HgeS0lt6rF8++oe67IMdhOL2QnpM+5o0BbBdDY0qtLjBcWQ+tmvdV1AfQf?=
 =?us-ascii?Q?K08eqIekMA04eMxHe0I1qpUTjWIvgLYAZhEnldTlNrIOhI3vf5t0GKHN+15z?=
 =?us-ascii?Q?pSicruJxZq/CafwN/yP4A7Y7B9S0WSJPtVSXtLky7gBTLmKRMBcZPoFg1YA5?=
 =?us-ascii?Q?g4n430Szi5wsVvlpKuGBDIzXix/bpD+dfJO79xMx0aJ1JIV3OvQvffSTNHp6?=
 =?us-ascii?Q?DJiLdvQULZQDQWLHisedVOl9v+oGWSICP0D/i3BRHF6152XZeSqpFaykbJRi?=
 =?us-ascii?Q?TZJR8jB49xRw9zTGiSWUunVFOoZz8SNI8x//ssx2ya9rKG2jnWwJtxx8b/gK?=
 =?us-ascii?Q?/YmVtBQNHAk9sfSuuuGXMSninCKvKpqscxT/UzLRRpz/65NKTyMOrizn1olZ?=
 =?us-ascii?Q?kw+mX6MQ6NUwTGmAXhu9XDLgGukWfdQdxZzZ1K2vwn7RRptWUFXW9h7Yp07U?=
 =?us-ascii?Q?IyMV1xZPeCM6D5tUpRx113ni7r0PFaZ4yn4mO2euJIKvrYKuOF635ZRrE+a7?=
 =?us-ascii?Q?kfuPOKv4cvXo+uCt5hBIbvyeTWCDCAXgVY54UsRhzGPNgEgRcGXVPSJNuKbi?=
 =?us-ascii?Q?bG+SeZqQKXSOGhiPthmhjXhF2sSx02LJujtDV2IS3t4dI5ig+hYZIeu2QhKt?=
 =?us-ascii?Q?WFrLN7aclGM/3hbUN3n/h+vKZEQH8d2SnxN3ZgRnwexmtowBGxVcZvXklMXG?=
 =?us-ascii?Q?zhfY4kaI+HI0kHyOQbEXl+7um6t2n8inGGsm8JLOfNYpQb6wzYxCZIzpkmdz?=
 =?us-ascii?Q?YKBVi9qLeG86+lNlntjZS2ppAGlwzCcuq6pAdmgYyQqSSrK++k+LaLTRVZ1b?=
 =?us-ascii?Q?nShErk8KW45hdWiCUT8BmtEP?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b747c028-0290-4db3-6f78-08d8da7cca9a
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 26 Feb 2021 17:34:39.1868 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +X2TSviNYsJCcuycujxMzhHQzNp1xCNh7fvk69CXci5NPdTjA3GggN0MMLfZF4oNyGzT5FC2Hq0LOyi+SaoPGw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN8PR10MB3508
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9907
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
 mlxscore=0 spamscore=0
 mlxlogscore=999 adultscore=0 bulkscore=0 malwarescore=0 phishscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2009150000
 definitions=main-2102260129
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9907
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0
 lowpriorityscore=0 clxscore=1011
 malwarescore=0 suspectscore=0 impostorscore=0 phishscore=0 mlxscore=0
 spamscore=0 mlxlogscore=999 bulkscore=0 priorityscore=1501 adultscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2009150000
 definitions=main-2102260130
Received-SPF: pass client-ip=141.146.126.78;
 envelope-from=daniel.kiper@oracle.com; helo=aserp2120.oracle.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 MSGID_FROM_MTA_HEADER=0.001, RCVD_IN_DNSWL_MED=-2.3, RCVD_IN_MSPIKE_H2=-0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Fri, 26 Feb 2021 17:35:08 -0000

Sorry for huge delay but I am very busy...

On Fri, Feb 12, 2021 at 08:07:00AM +0100, Petr Vorel wrote:
> To give users hint why Argon2 (the default in cryptsetup for LUKS2)
> does not work.
>
> Reviewed-by: Patrick Steinhardt <ps@pks.im>
> Acked-by: Paul Menzel <pmenzel@molgen.mpg.de>
> Signed-off-by: Petr Vorel <pvorel@suse.cz>

This should be other way around. Anyway, I will fix it. So, ...

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

