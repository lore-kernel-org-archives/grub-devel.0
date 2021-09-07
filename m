Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mNd9F-0002Mm-HM
	for mharc-grub-devel@gnu.org; Tue, 07 Sep 2021 11:36:34 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:48200)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1mNd95-0002Lb-5S
 for grub-devel@gnu.org; Tue, 07 Sep 2021 11:36:23 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32]:30194)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1mNd92-0000Td-Hn
 for grub-devel@gnu.org; Tue, 07 Sep 2021 11:36:22 -0400
Received: from pps.filterd (m0246629.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.16.1.2/8.16.1.2) with SMTP id 187EkYjk017713; 
 Tue, 7 Sep 2021 15:36:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : content-type : mime-version; s=corp-2021-07-09;
 bh=jcAuxabgh1T2uykBQqW8W7/Due7Vfn9yNB1RIgPTqm4=;
 b=ZSF/dAQIcnbWvc/506AHWo0FtcdbyVThKaZu2oaJY8iP913I4+AOWaen6do+RwjQ4AJq
 Kul+vpNBAi166xALnyIt4cOsbarthUNUdPn6LM+OAQtTqsBl06Enn3NmSxppA21l+Rso
 pcAzQPCew2qaRE7oTcnyt3XEP/JgKWyrVpabJ0tKaFSSShD3Jp8ZjpnnBpftAaHC9+20
 bYNsfo0zOx38+i5Izgmmz1DByH4G3L2MVDXy1igF1gDtOq0mUXurBPK/a9RJ2xUaZoFy
 g3frdOSk149YDP8tcXEKbz7FjtzGw9KsJq+X1eTGaSYo1zpseC42hUPHUWKCh/iju/3y zQ== 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : content-type : mime-version; s=corp-2020-01-29;
 bh=jcAuxabgh1T2uykBQqW8W7/Due7Vfn9yNB1RIgPTqm4=;
 b=JIKppdq6gvJ0iJM4yLy4lLzON9eoezsQnYo2Jy4tOKx1V4zJKXWR3IUgHWWw01+rIkUw
 zPzMNbewEadKA3kgdKJ2lN0ejf+xj0ILQRZVXRpfr+ZuJckjcppbaPKMDi9cmMZgH7gP
 5p7jXjs0uWUYVTDPgEoH9kskxG+IkqrTvQ+C/BzN5cb27vPAawG6p4SHM1wMTWh7v/3R
 dL8TO59QM5R/BVPrg/sG+lMcy/YJA1QOCwDVhR0ECEYoKzgJ9Yvr1T6ugkU04XpUYfHt
 8hf6nuqnVoVD8Z0AjxWWYivtfF9Vn2XWjWzALImNrGXgKMY94G0HL0MwErHxTs745i04 dw== 
Received: from aserp3020.oracle.com (aserp3020.oracle.com [141.146.126.70])
 by mx0b-00069f02.pphosted.com with ESMTP id 3ax0vf1qd5-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 07 Sep 2021 15:36:01 +0000
Received: from pps.filterd (aserp3020.oracle.com [127.0.0.1])
 by aserp3020.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 187FW08G046139;
 Tue, 7 Sep 2021 15:35:59 GMT
Received: from nam12-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam12lp2168.outbound.protection.outlook.com [104.47.59.168])
 by aserp3020.oracle.com with ESMTP id 3av0m4reqs-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 07 Sep 2021 15:35:59 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=LSgaKSZlEJsjZhEBSUUc+T2btP6eI771HeaSsbtFgmv7xKBHGxdhzdsJsPfUQhx+PlmjIkNMhBSnxKEghqVPtUtTM+x60xsSTDpzyNLFREjCCbVt8C4NtRZ5iGqPQNdzakACA4CEwYX7sQnbtmOwD7jbRf++lrk+6ZNihdiFcQhinLbfL9KE4OuZDblHnZLIkawR3Ju3xSfGaoJYJtAGKt++70q+/9L3N1u/JHxJOmu61NUessmg/7eiwkyXDhkLVqtFG+11XgsvgZ4xLVi2m9NnIFIHwvGK3HbktgIw/Gsr4OoR8hdWSGG8zV8onkJVwwonM9oCDL1aCQD1lHATxA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version; 
 bh=jcAuxabgh1T2uykBQqW8W7/Due7Vfn9yNB1RIgPTqm4=;
 b=X9xF37gpePsa+nKD+pXE/JcgTBDdg3EX9BnHbhqnbLb/YBLgVMhWQWsdOxmM5VTu5K1R0SKf9vrjbLqXcD+K/0/+YqTJprsl3dy84Fpa7lDfwtIRPxCXa4+NCvVa/QJGcx8yO5EQOx/RQ2C6VbO/QFvB0I6cdP/M+PU40ZwS6At6MPvBNxL1r3AtCts4RJtLwqvNKhbZbDSouad3Hh81JRNdJletUP31SX/uZ9IUmu/KXR7vUchrDd3rLUlpW3WpvNB7pPtZk9ghukqI9fTQFFu0ccpDj5MVOJhHIyOi2HMC0gCZEYi2GCJmyqzQ5mfFz6KT/vzd+09fMcTzKNRObA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=jcAuxabgh1T2uykBQqW8W7/Due7Vfn9yNB1RIgPTqm4=;
 b=LC8xsuUrrDbckRhGlCtsXboIYVBu97+b8ssnk76QMVfiPeOqfl+AsOePP+eAUw1oNEpxAB0JfA5mj85ngJ9VIZbAA5k5UCki+f/6YmIicrqlrOQcUbrk1YscAgazwR/XichB0GdczslF5XXkqGKyF+AIH9VRtMkOe4jMThJlzuQ=
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN6PR1001MB2145.namprd10.prod.outlook.com
 (2603:10b6:405:2d::38) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.4500.14; Tue, 7 Sep
 2021 15:35:58 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::d542:dea0:e49e:26c2]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::d542:dea0:e49e:26c2%6]) with mapi id 15.20.4478.026; Tue, 7 Sep 2021
 15:35:58 +0000
Date: Tue, 7 Sep 2021 17:35:44 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Cc: a.rougemont@criteo.com, alexander.burmashev@oracle.com,
 cmaiolino@redhat.com, cjwatson@debian.org,
 dimitri.ledkov@canonical.com, e.velu@criteo.com,
 erwanaliasr1@gmail.com, javierm@redhat.com, mchang@suse.com,
 morten@linderud.pw, phcoder@gmail.com
Subject: [URGENT] The XFS support was broken in the GRUB 2.06 and 2.11
Message-ID: <20210907153544.uwmbecj2a3gw7epk@tomti.i.net-space.pl>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: NeoMutt/20170113 (1.7.2)
X-ClientProxiedBy: AM6PR10CA0073.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:209:8c::14) To BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38)
MIME-Version: 1.0
Received: from tomti.i.net-space.pl (84.10.22.86) by
 AM6PR10CA0073.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:209:8c::14) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.20.4500.14 via Frontend Transport; Tue, 7 Sep 2021 15:35:55 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 294e1e5c-ea51-4484-eade-08d972153019
X-MS-TrafficTypeDiagnostic: BN6PR1001MB2145:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN6PR1001MB2145488DBFDBCD5811C75D13E3D39@BN6PR1001MB2145.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:6790;
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: Q5SoLO9YkmouCWTRhhuXCrp5EaBlI3swqDf/iVNGGqnzVgc1zqEx2qEb6bm1kWKjLC5H97EjL19BJFHpa6nFUOKgGPsKYLRfEW7mfONS1pky87EkcJpCtp9AekRNSQ1QDVok78S9KRvsuJunaLJEzpYKvSdwiK87U2Sd2eDWumsOLISi1gMfsYf6r7p1zwvw3kTxqxWw1mxI8DN/Vf5lX2e6vnX9nJ+ZFyT4m2OJTele4LZ8UdtADyGZMsOhGeUZJChcpATvVLeqqbOOd4E8UGU04leAZz3ErBjBiConV4oCvNuBY2QsXVj44eYZduFsbW+gMkfQ6Sx+d+VFt8AXch5D0etFaFJ0lewwJraBBLOa5ZIxNxLDZsCh8LrhHyzh9hiwl5JKjaXYvD8V+ArShRrEN7XULww7TeQcARK43qGolol07eS+o6Prhohj/wxPUh2p3midBsQrdh6zZbQF7Jp5rv7NvDpS3jc1rxqF8B4xjFV+aV63F/DmXu43jDeZtJ6bfkbulVN0iIdjWAQZzyU3qefkGWPu9KlvPy/qyssJnQlIqZhHU3CWZn1RJjlhdv30opQayyK/YQztnM9P7jMmFS/NK2iivMWYan4DDnevMrbu5JZA8E8yYOK2y/LQRxqu97qyQS8wzrqG358aM5zq8XQhX6Kx+NwWmnaIfEQqJTtLmPbttafqQVV9Dpv4Go3ibPTpHyXB+Caz5WOx4JvUtylWsERszsA7x6+tYEo=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(39860400002)(366004)(136003)(346002)(376002)(396003)(52116002)(316002)(4326008)(6506007)(38100700002)(38350700002)(6916009)(956004)(66476007)(86362001)(4744005)(55016002)(7416002)(8676002)(186003)(66556008)(44832011)(5660300002)(7696005)(478600001)(9686003)(6666004)(66946007)(1076003)(8936002)(2906002)(83380400001)(26005)(4623004);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?p79FYP0/D+h671wKw5uTi349AHVybyZTg0lb5rj5gctnejLNDCRJ96tO39in?=
 =?us-ascii?Q?OThvLXqrmGU4NnVDNhkv58ffFlBv3Ho978IWYQ+Qnz6g/xNqgLw+dfbYDX2N?=
 =?us-ascii?Q?oOVeBG2L5ktzFJHIgt7pk08tgb0ADWhkjggWrLL9CoA5ZcqI8aE3SXb14eHC?=
 =?us-ascii?Q?IT20XHOQSkMVayCUfZnKL3I9vUJN7c6Bt1/IrgV+ae1XaTqH955jN1G4lLjw?=
 =?us-ascii?Q?+aGoNF1CeUT9P06n+pqcATo07uwpoElmBCaOmZUTJYP7BvyfJKXHDDWV7awx?=
 =?us-ascii?Q?T6WCu1MidHhZpPNowFeOD4VKOIRbx6o5OeFzGMIkUe1O/0qUPv5Beh0SVyoN?=
 =?us-ascii?Q?OKNB4WrWm1sKNqf1RuaN4/FelheTgv8dc1p5v/5R9zkUAFunYlX00Fa7h+ht?=
 =?us-ascii?Q?OCuaozBqe/XNdA6PKaV1oqdq8EImoa+h2ljuYNdjtTHrEEwdWc4DCuCHDqoN?=
 =?us-ascii?Q?JcblJh/3hztRBQn9ppxk5vmKGKYXqWqRv/2rnD2zWXgEjJ7M5SMWI92qEKfs?=
 =?us-ascii?Q?gnwQlTpLVcvrj4tiy6B4VQGh0Z8cLgnUI4pnbbDBrGU+/oLXi1B6RnedHdhC?=
 =?us-ascii?Q?0+Qedntl8eubr5/rsKzlAMleTtbcx0Z+XApnYjOv5/tjCU1repOgv1Q7NoO6?=
 =?us-ascii?Q?LICBOpQN+5Xhj9/uMW32mtDrYpMENOeOBsb6pJvX5SeJeb6UGjLxMNUiNFeM?=
 =?us-ascii?Q?6wwduaVLE67Ki7oYucJAY9CuSUkwr6HR0196iBGsGJks/5Va0RClqxG+YhtY?=
 =?us-ascii?Q?kdRJU+7lyIeSEk/OViBZCIIhdv9kNcGzhcrhBhuF5puEeyRJRdBU91H5ZD3W?=
 =?us-ascii?Q?i8mtGWDe4ejmnRwWVK0R+z4dW5/frKtsurbcsPlddG1EqgboxSMtYvl5F5Rt?=
 =?us-ascii?Q?MxAxFmYmZlprmAUFeipLZV7Kgjs8430tyfX6F02vj95o9Cjk0f+tJmWqBpwP?=
 =?us-ascii?Q?XTjSFjfutQaII/ZgJrq3L5METeTiJJZ70lohnoxBcBKVTaWjoTP7w6Xp9yml?=
 =?us-ascii?Q?zB2yBx7K4qUuDV6g7WRAH1+qT46cFg6Eqe3HlUX5JT9HO24QqUz19TElYWOw?=
 =?us-ascii?Q?AWNs2ygISQSahqWHvSd/hFMZAcv7iQ0UMCMYR5r+KLXO5R05glhghi/N9s9W?=
 =?us-ascii?Q?Q0sToCUfXsfuyrlQHWxQ5VmH2TFPXlrK6P40/dPBO7A/EooGWJvTlUufD7TV?=
 =?us-ascii?Q?1EMVSC5A8qRyIJBLJYFLXUXV43EtnvlcDDR5F8zIGiqoZoTdHz6W/twnpvkO?=
 =?us-ascii?Q?XNmfBRisClgZ563pp3eIrX+V6fpLMOw8y69xezjOU72B5RGXGs3OfTKpcY9c?=
 =?us-ascii?Q?qYFAdUXAnHwu7Bk/bmBRlGa1?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 294e1e5c-ea51-4484-eade-08d972153019
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Sep 2021 15:35:57.8069 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: i0TYTXzLeBUZ5x0p6VQeVyuRWCPivGeEHoZy2c64KodpHYyWrh4wRuDUkDpwG080UuRHRbZnToUD+9GOJUEu4g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN6PR1001MB2145
X-Proofpoint-Virus-Version: vendor=nai engine=6300 definitions=10099
 signatures=668682
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxlogscore=969
 adultscore=0
 phishscore=0 bulkscore=0 suspectscore=0 spamscore=0 mlxscore=0
 malwarescore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2108310000 definitions=main-2109070101
X-Proofpoint-GUID: 4wGDAzlNGyQL-Zio2NFHWc2RxJzJIiVJ
X-Proofpoint-ORIG-GUID: 4wGDAzlNGyQL-Zio2NFHWc2RxJzJIiVJ
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0a-00069f02.pphosted.com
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
X-List-Received-Date: Tue, 07 Sep 2021 15:36:23 -0000

Hi,

Erwan Velu reported and posted a patch for the XFS issue which was
introduced in the GRUB 2.06. In some cases it is impossible to read the
XFS filesystem without the patch. So, please pick it up from the GRUB
git repository if you are using 2.06 or 2.11 (development version).
This is the commit a4b495520 (fs/xfs: Fix unreadable filesystem with v4
superblock).

Erwan, thank you for fixing the issue.

Daniel

