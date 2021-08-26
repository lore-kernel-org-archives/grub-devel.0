Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mJJm5-0001pB-Fi
	for mharc-grub-devel@gnu.org; Thu, 26 Aug 2021 14:06:49 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:58308)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1mJJm4-0001kU-8H
 for grub-devel@gnu.org; Thu, 26 Aug 2021 14:06:48 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32]:30402)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1mJJm1-0008UW-SV
 for grub-devel@gnu.org; Thu, 26 Aug 2021 14:06:47 -0400
Received: from pps.filterd (m0246627.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.16.1.2/8.16.0.43) with SMTP id 17QI117U014512;
 Thu, 26 Aug 2021 18:06:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : content-type : in-reply-to :
 mime-version; s=corp-2021-07-09;
 bh=/GeklPd+TfjY7lqp4VoQO0ZQVCqzwnasiUZnssUB4iY=;
 b=NXgtqdQmr4D3L05jDSV1T59W0SzqwY1IaPoYX9WzRgCMSFFyotrR9Ynd3RTVo1j/c1dh
 TgEQkJ34jfRqtxWIIk8GbDerdG8r9nl9iMqazzZ9Cqi+0VmpW7HGYq4IiXpB+pMEYU0p
 oCP9HfxhsQy6pnGP/aHBttM4PQFBLvEc3T8uHA+JvgDOgBUKA4/7jhPPXHBN7PhQidXo
 dqvEbwbRF23PtT1VznpczK/7KX2N2RLT7NtFnadzZc/0xIAR8mBqZTwZQy2DzWinzPBb
 SSP4xnkOMFvtWLtRWVMBWWvsitH0p5GuhL3Mmzl/63HGqYF/C1EE70W+Ov0blqdVgjoB FA== 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : content-type : in-reply-to :
 mime-version; s=corp-2020-01-29;
 bh=/GeklPd+TfjY7lqp4VoQO0ZQVCqzwnasiUZnssUB4iY=;
 b=GDi81eQGFB1cBGI7lkYxYW195bIUBgD6bbehx4UswbhuhUaY0pOns42jTjZMuuAzC7Vl
 7+mgnYIvrMgfrQbGexvGythaOHI+GH+q438e10v/jVD0wgUaT/F7Me9Kj+U9aLz5f9jj
 RBIrbk5PN/K0Wx/XHabVq7ataUQj5Rw1j6uwGjgivaHkyBj9ao6jK2eQdu0vIPsF6fqm
 Joa+/jyuAm6karqvEqEJgjhxJb7OJvu8ppKP4cbtJgW/liBfkSgp0F38QU833mlhg8iu
 +8i+gY9/lBcCX3odDVG2URxxvOtlpZdcOgn8JLqOIy9eWDDJ/l4gYdooIZJ/frWz/D89 PA== 
Received: from userp3020.oracle.com (userp3020.oracle.com [156.151.31.79])
 by mx0b-00069f02.pphosted.com with ESMTP id 3ap1r5hyey-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 26 Aug 2021 18:06:38 +0000
Received: from pps.filterd (userp3020.oracle.com [127.0.0.1])
 by userp3020.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 17QHvVe1162722;
 Thu, 26 Aug 2021 18:06:36 GMT
Received: from nam11-bn8-obe.outbound.protection.outlook.com
 (mail-bn8nam11lp2169.outbound.protection.outlook.com [104.47.58.169])
 by userp3020.oracle.com with ESMTP id 3akb90g98a-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 26 Aug 2021 18:06:36 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=j/D8b3qyb6RXWeazwwmYk2cYxUMGQXAyKkUMm7ixaytbOFTAkw1Y1wtbLI6VGdEN5LyVmdYa+tjtepZep0BXk45Okrnqn5OaP3Lob+mCblWol38SiPCKigiEmS85cjz2iaSyyjLAEEp1IToObR/Fzrzy5ZNTznX5UNawKFs8p5P8unXVRneop5RXPHTLimII4UeG2iWGv5PeNhhpZypRwWvwgQ5TK6Z++RpDDhZ2bn4gvSX/qHqqDaqNdt1jWgYfKPgKzB5A/ol1OtQs/DIk4bGUMv2yPL9n9gC/IwCYHgW0+NnnE5lQBtpVzIfL5ZEbUP5O4DgRjox35fyysZ7lkA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/GeklPd+TfjY7lqp4VoQO0ZQVCqzwnasiUZnssUB4iY=;
 b=lm1nK/gRmjf0/rrSerwlNqrY6/WU7yMrri4uRNft/2pNKJizLVMuxeOEdtStmKeQhjGrTS9qyG0X8pqHCUxetAf6t3jOWTUTRbR9GuVcmfsvbOO9ezHGfoE6VjUl2nvaB5S7juFacQwqRDye73s00mYniAfagdgc3AVRnHAqA3u3bfMTxGar1RJx8WR0XLWdSLqB52t/3+ZxNy+4ZNqGxA9SS48IhJmKugTfZ0Q1ZC97BzIDlul8wFYGcz1b0AaVp+DJTpkGo6MxJib88xeXXpclmql5m0ZD3cpycKcL7EexqnF0Pm2tEAzGDuvfe+vRMMpKneyz5zH3axnhRzukfQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/GeklPd+TfjY7lqp4VoQO0ZQVCqzwnasiUZnssUB4iY=;
 b=w7/tY8By0yZhnacEgpzLYKVlMhjzr3+HoaHTviwJsS7RlyofEM+gj6q/kN+S8TvhADskjdufvzn8q/s9T+xn0h6f6t9sjhwiNYUemSljx71Tn8huIdgaHWcNUD4SHfog6iG4XH2op7bZF3bfCxSdgS/Wklan/+SyDRlvA9v81S0=
Authentication-Results: cyberdimension.org; dkim=none (message not signed)
 header.d=none;cyberdimension.org; dmarc=none action=none
 header.from=oracle.com;
Received: from CY4PR1001MB2230.namprd10.prod.outlook.com
 (2603:10b6:910:46::36) by CY4PR1001MB2358.namprd10.prod.outlook.com
 (2603:10b6:910:4a::32) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.4436.23; Thu, 26 Aug
 2021 18:06:33 +0000
Received: from CY4PR1001MB2230.namprd10.prod.outlook.com
 ([fe80::e0a6:ce87:61ef:b0ba]) by CY4PR1001MB2230.namprd10.prod.outlook.com
 ([fe80::e0a6:ce87:61ef:b0ba%7]) with mapi id 15.20.4436.024; Thu, 26 Aug 2021
 18:06:33 +0000
Date: Thu, 26 Aug 2021 20:06:26 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Denis 'GNUtoo' Carikli <GNUtoo@cyberdimension.org>
Cc: Patrick Steinhardt <ps@pks.im>,
 Glenn Washburn <development@efficientek.com>,
 The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: v7 for detached headers and key files
Message-ID: <20210826180626.a7l6vax6zt2au4mt@tomti.i.net-space.pl>
References: <20201210091459.11154-1-GNUtoo@cyberdimension.org>
 <20210818003026.50c526af@primarylaptop.localdomain>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20210818003026.50c526af@primarylaptop.localdomain>
User-Agent: NeoMutt/20170113 (1.7.2)
X-ClientProxiedBy: AM6P191CA0082.EURP191.PROD.OUTLOOK.COM
 (2603:10a6:209:8a::23) To CY4PR1001MB2230.namprd10.prod.outlook.com
 (2603:10b6:910:46::36)
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
Received: from tomti.i.net-space.pl (84.10.22.86) by
 AM6P191CA0082.EURP191.PROD.OUTLOOK.COM (2603:10a6:209:8a::23) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.20.4457.20 via Frontend Transport; Thu, 26 Aug 2021 18:06:32 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 656993c0-3e2d-451b-d830-08d968bc3ce5
X-MS-TrafficTypeDiagnostic: CY4PR1001MB2358:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <CY4PR1001MB23585FD0A5EBEF8EFC3EF425E3C79@CY4PR1001MB2358.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:6108;
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: B9Yz8e3iVLlzuca0OhWjP0AaocrhxtPsWOD1u/wxJeolqqjQXHyT0eLcTJztdoxlKT17zWv414S3j2sQohjP9doIRCqzWuls5H3xxhYqVBPGTXzcEVdZObA1BOT/xEghWEQn78d502RKyyxgkv76CRQ+OCZKppwLeBWR19oyziOwCyV2LlG7Q2H6dZ9oQRYl5FMU2TzjEwRLYyStLgA6hhLNua2LNumuaQ/yc9qJn0W3dWkSKARAiorhsnEphDdqFFJSAeqS6CiUpFanEnSaD5L/LOgtMknt+VZ8frnJG8yomazCWAPRirK+0erDMK0Zi2JqzkNKfE4XlbQ6+3CrzTslt05uDV8TDDkAj5wHQbf3Z26nhzwkrnpfI4a4u4+sf1VdqZKFXOCzaK5KxxarBhGjZq39cpXAkspjQRf183Bzy7FYkonl0/MBBXazgoMthJ91MHYBCW+I6tC0XefZAD1f9+BQxcDHomiGlm4gr2oQe/o0VhC0Q6TIwJtaB+CG7y8NILk4fYIYMG85XEpUTS+P3Mzj7w9hrh5Z0r7LhGpaWkp3Ycnxmi5AjD5wALgzySSvt52D+CjqaKlEozZ+Re7b/HxSPlIx2ZYyhmTY+fkytGmTc/rAoeNpsHs54QhJIvYlU3aPNrt7AuRfU2TLkBCpdH021kOh9KEOeIDImu6qg/HOgLOi1MPLKcHo3D4yWfF//7RM66DUdA/68NZuAg==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CY4PR1001MB2230.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(366004)(376002)(39860400002)(136003)(346002)(396003)(186003)(38100700002)(956004)(38350700002)(86362001)(54906003)(478600001)(9686003)(6916009)(55016002)(44832011)(5660300002)(316002)(8676002)(66946007)(83380400001)(6506007)(4326008)(4744005)(7696005)(2906002)(52116002)(8936002)(66476007)(26005)(1076003)(66556008)(6666004);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?OEtktm5IU0PNTFJfUBktVULRXFI7Ak4/hlcBen+gYR4K7sVyBa5bE9OmMjeW?=
 =?us-ascii?Q?E2d/KNwUo5QmK0D4MskLqhXSVLS8kOPKESePX8hrSQPDo74RHneB+i8TzEJB?=
 =?us-ascii?Q?nLxVEOhmI6OQ81OH6HybT9ANSSUu9VoVkr4cmIDcGcbyP0Rn0yhsRqA42iXP?=
 =?us-ascii?Q?fj7+YDb3+vYVjPdQXgc1Q1Y3ApBkl9pGPQqGc3lvl8AgzSCRwNkP86gHQkp2?=
 =?us-ascii?Q?crKed95DllFnymxVcrNkx6oSpA0kgw5r9m2llwabdqO1Zw/SjWgEKNsEj2pb?=
 =?us-ascii?Q?lpl33y7pAPGRySBb88qMDXhMu8xXOfP2DJHqRjVz1ge3yfnmjYcNp2dbpd7/?=
 =?us-ascii?Q?7JnQZnrEqMgugr4LkK1c693j1tCC+hv/6QlY6BAtUfrgXzxKH7IBSfEPPFwi?=
 =?us-ascii?Q?muP9pVu3TP6iPgKw/W9OhBepvaRv250wzpw/X7p1A1swOIZ7AxV450n+TF1T?=
 =?us-ascii?Q?8xmZuAkSR+A8lzWX/aU4mEFMX0EFBK5VOpy6weVqmociQlRg1tFJb0oY17L0?=
 =?us-ascii?Q?khIxVwmoolXt+KcOeSUD9csGPPkBzwuT6LY9mtV0SluTiz6iFiGNCJFfiDm+?=
 =?us-ascii?Q?ZOk9LptHS85iGIgbXAppfa4RnIZTdMAQZUUU8KvWYjWuGNBuhxv+Sj3VVMOd?=
 =?us-ascii?Q?9jUPPb3WlHToCFtLUJ9fA1AwDTahSi0gRQNgdKVN6V/Sj0Yy86Oi6LmG/w/X?=
 =?us-ascii?Q?dl1e3zDVxmoqXkiQIuQfOM5D7durfGijxWEI42mkRxqF277KlZhPcwFg5B5d?=
 =?us-ascii?Q?RoGEsnvCKG6IBReZPhYyR5A6/WEJeOCrVKf5QKp+O4YSRLJKTEX4NxAk9hj+?=
 =?us-ascii?Q?+jSZGGT6yeEm0BRiSO7LfAZtejUNS6ab7XxJ8W0i1ouiBi6pRpNpVSJeXQcT?=
 =?us-ascii?Q?YfenQinby0UsGzkz9DlrrA4KPq/aZID/xVUhL/DbksjNIdtmIlXddixH1N/3?=
 =?us-ascii?Q?kdD8dOxPCvRH1raMRDzkKxL3kW3rT+R4fa4Uwax4yqBHat5hOMIhoxcLPOMt?=
 =?us-ascii?Q?MEkJaTkMjQludszh0A2P58DeWAELpo++ywabnsPJWNWXA7T2rgMa3MuWX6Di?=
 =?us-ascii?Q?/uwYkxoXNtEyi0VfP57qMvqEUcKw9CKp9UPG12q2kggJg0odOWrfrodpyeb7?=
 =?us-ascii?Q?LI8mkn/cVnfPksikfBG6BooNLWFRS4l36z/yfj0ww515WTodGRZ27qwtCTdi?=
 =?us-ascii?Q?+dFgfwjmhLTOt9/kBwkQkUeOCcI63irAQg2SYGqtHKwKdVkGsYxhorIcugRo?=
 =?us-ascii?Q?+el9xrwF96xjyUHYZxtH+gR3uJkrahHmgUTBdZswB4W2NMIvXoMxULDE9G+1?=
 =?us-ascii?Q?QjAKOg8CD4skL+6ZLp9ncV1I?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 656993c0-3e2d-451b-d830-08d968bc3ce5
X-MS-Exchange-CrossTenant-AuthSource: CY4PR1001MB2230.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 26 Aug 2021 18:06:33.6014 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: pxIFZz0g21y9qZaPBPD7TXB/IXvKzogTFVrN7JyaZ1hPp7NbDIt4UfQA84pGBchR8vzF4XGx3HkV0hRoAcPIkg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY4PR1001MB2358
X-Proofpoint-Virus-Version: vendor=nai engine=6300 definitions=10088
 signatures=668682
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
 phishscore=0 spamscore=0
 bulkscore=0 mlxlogscore=825 malwarescore=0 adultscore=0 mlxscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2107140000
 definitions=main-2108260100
X-Proofpoint-GUID: 9RNXFGUvqKTmsHo1rIMtj1RbOqUrWpOU
X-Proofpoint-ORIG-GUID: 9RNXFGUvqKTmsHo1rIMtj1RbOqUrWpOU
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 MSGID_FROM_MTA_HEADER=0.001, RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=-0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Thu, 26 Aug 2021 18:06:48 -0000

Hey Denis,

On Wed, Aug 18, 2021 at 12:30:26AM +0200, Denis 'GNUtoo' Carikli wrote:
> Hi,
>
> Since the last time where I sent this patch serie (December 2020), GRUB
> 2.06 is out and many of the security issues have now been fixed, so I
> hope it's a good time to ping again for this patch now.
>
> So far all the concerns found in the previous reviews have been
> addressed, and no new issues were found in the v7, but it still
> needed a more in depth review.
>
> The v7 patch set also still applies on top of master as of today.

Adding to my TODO list. Expect a review in the following weeks...

Daniel

