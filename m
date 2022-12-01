Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1p0pJN-0003RO-IS
	for mharc-grub-devel@gnu.org; Thu, 01 Dec 2022 14:33:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1p0pJ3-0003N9-WA
 for grub-devel@gnu.org; Thu, 01 Dec 2022 14:33:31 -0500
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1p0pJ2-00066E-1P
 for grub-devel@gnu.org; Thu, 01 Dec 2022 14:33:13 -0500
Received: from pps.filterd (m0246631.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 2B1JP86G016842; Thu, 1 Dec 2022 19:33:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : content-type : in-reply-to :
 mime-version; s=corp-2022-7-12;
 bh=k87jkQm2Alw4rGC/0tWg1Mx0omV/Fy12MdCw5fXHyrQ=;
 b=Ug8k348N+Lgl5COkX9NgloolkJbV3PLAhe69/ynAxJfNsoeAGTp0zzR08Vd0/xItZ5Fe
 1E74nAKYjhhi4JyOKe1ydcDJJhW3AQcXhTGRX96mpIOT5js9t26H5xDNlKOkzhCqrYKH
 P07/iSIK8aLNMdoZ/vvayJ5BLe+sgLd568pM5VTPhM+tl2gpylpv88Dig0Q6wblUrX5Y
 H1gDlZp9zy6ZOaR5fIHaOyB2WhH0jNhnPhoTswtXQmR4LU46N+NRBfbkYhK7H8xCexUW
 fth3E8fWNmqdGEsXVLoNvyBbVLgrgVVY8Q/b0sgyWloG6o6P7lif2beBTvogoGi9Xghf Aw== 
Received: from iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta02.appoci.oracle.com [147.154.18.20])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3m39k2xnr3-10
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 01 Dec 2022 19:33:08 +0000
Received: from pps.filterd
 (iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (8.17.1.5/8.17.1.5)
 with ESMTP id 2B1J9e4a036828; Thu, 1 Dec 2022 19:20:44 GMT
Received: from nam12-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam12lp2176.outbound.protection.outlook.com [104.47.59.176])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 3m3c20rc16-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 01 Dec 2022 19:20:44 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=mKrlbdMpw9KpGiYtywjAg+DEQbHNoJcQUllvSRYqJLAoTwMpDYBzhjyo68opCWc+JK2rvlwoWJS28avyjCUY/4N6BEqfDPUnmFEPgXtuxTCFx2anjwRpPi6LKswAUkEsCAfQduATcSQa2wNWy31gRMMvSZOjLwg+q3Q4oyB3CfF1NzN0zsEklJMDPMKTPULTdklCHuTpR02mYgBrKAGO1u2GS5IcaP2BHl4FFfgJTwI3IORvUnyitQ/39QGdXO0f8wfGrzqJLshYK/JdFIoLfSOTtyqjA0hOjDZZAh2ayk4fYMLfH1PxVQWihIkqo3ZDFoxs7jb1LXweTw5b8MelqQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=k87jkQm2Alw4rGC/0tWg1Mx0omV/Fy12MdCw5fXHyrQ=;
 b=U9WLhHmaHfaMYX7SE+aDzZsgyZkyTCKiM7+xbHysso87CUTd0BgKW19klf8XE6HIiGZd7M6eQDR/qkfOJKTGoaFwFPA/DgGnhvUSuEj0frjg5aaggXr14Y87/Vb7FrJ72KmQqYweORagD6uaFQo/crH0lyeI6EvEYyQaSI2ar+FgkjIpjOSOseah/ZpJv7xdcDhGgGDyWzzyQtaWjEwHLUyYd0tmrmW7wh0EF2I1Y+2ANOgu+is2XZZNkgKQqHeeUS7Y5jmtcNxor8H5n/zr4okJ8jzNxzRpTBegkz5oTg4C+C80it9tdTNKe85ScxObZDOdDrx6yK3dzZvFV4UV8g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=k87jkQm2Alw4rGC/0tWg1Mx0omV/Fy12MdCw5fXHyrQ=;
 b=D/bAcx5HCXbYOCQalsy1IQQ59Hqeg/yJSAhrYA6XJ63mImD8OfD0dfYoHlm0LbHH7G+10kia1pT127sHUWx/B60ceNkvfH1kRiBFIh5sJpIxT5zfMi4/Q5+ZFk/aefy3UtJ1YMtRAAjOS7jW5Cyp0IJtif0ODxmsE5N8ir8eRS4=
Received: from BN0PR10MB4822.namprd10.prod.outlook.com (2603:10b6:408:124::13)
 by CH0PR10MB4956.namprd10.prod.outlook.com (2603:10b6:610:c9::20)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.5857.25; Thu, 1 Dec
 2022 19:20:42 +0000
Received: from BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::8781:9b5f:7205:b8b7]) by BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::8781:9b5f:7205:b8b7%9]) with mapi id 15.20.5880.008; Thu, 1 Dec 2022
 19:20:42 +0000
Date: Thu, 1 Dec 2022 20:20:36 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: "t.feng" <fengtao40@huawei.com>
Cc: grub-devel@gnu.org, yanan@huawei.com, zhaowei23@huawei.com
Subject: Re: [PATCH V2 4/4] bash-completion:disable shellcheck SC2120-Warning
Message-ID: <Y4j+hGVCnGE3mQVw@tomti.i.net-space.pl>
References: <20221130083100.772865-1-fengtao40@huawei.com>
 <20221130083100.772865-5-fengtao40@huawei.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20221130083100.772865-5-fengtao40@huawei.com>
X-ClientProxiedBy: BEXP281CA0005.DEUP281.PROD.OUTLOOK.COM (2603:10a6:b10::15)
 To BN0PR10MB4822.namprd10.prod.outlook.com
 (2603:10b6:408:124::13)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN0PR10MB4822:EE_|CH0PR10MB4956:EE_
X-MS-Office365-Filtering-Correlation-Id: ab20c466-6c23-421c-9762-08dad3d1231d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: 9mOY5SZlMYvrkDGAV86wu7rlnDb9Ir2E6BY+S0od90URaEZCCE4s+ac/rXCN8W1eXqzqLbG7zg0tyvw2hZU9cCVZqmTujGxgnoScJ3arlmBG89rmagOtzOOW5FEoOmnH8TKJ11L4BmHPM/Md/JQZxO6xxRnYUYHVmXXXLTuYRI+mrgPerSnVa0QFpKmhNtQKLl/YbQaprTlbGHydy2iBSJvaDVm4K4lkYSJor7FKFyXp8Qr/GzwUCfB6CtD2KmF5As0J/wJ9XxODG8u+VMp9J/62C/9r+OsMH59t+/TNHfyuKN6gmUzVKqLPaD7MmQ4p39WEDcwextcryyMDCkI8QnKGaQrrUg4PSR+8fBzmEkZTilYX2PV4yP5GReIlKdYGI40S3KMzqnzpIMcpI6o4IfA0MtL287ehYh1Su5nW/CIDUuFkuE6a2omOed/G79Pu1jeiuisnQFzBXeMNFeJ7vGQ5JOLwj3kHK+ccg3Uc9Q5OjdHicqqbYfKUw1ETytqYv/0VGo9f7ILxp839p8tlWbqkKN9bja5NqUbJ57HZs7svLRCRcpkf5aPeW5J6NZ68A/m7WN7dk94jJcEn0L6gADeqxSWIsBOio/sknHNS5DBWE1BVjZWo1SMFx+lA+WpB4TX+TZHoDwfV2lGOJs3Mp1Kyxj+TtUPGz68bXb2ISDmZkiPXcGEgxreURRc1jT47iQ9/tHMeD3wNXLivyRts+w==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN0PR10MB4822.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230022)(366004)(39860400002)(396003)(346002)(136003)(376002)(451199015)(83380400001)(86362001)(66946007)(38100700002)(8936002)(4744005)(44832011)(2906002)(66556008)(4326008)(8676002)(66476007)(5660300002)(41300700001)(6512007)(9686003)(26005)(6506007)(6666004)(6916009)(316002)(186003)(478600001)(6486002)(67856001);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?3qON3Sod1ENNDWI0a01iaXBRIBbREAEUPu3kpejxkCtiQijA/ZifQyACf6FV?=
 =?us-ascii?Q?BQIsuBXMI4F1tM6p7ft+DdSBUs6uwqk6GKiOZAMGypiG/GNApIfqNQJCE1fA?=
 =?us-ascii?Q?4QVoL/RlvISTTan2aoDW24rxaKvKMZtgY9uo4OpDlTT8pXOV+3qKTPGSLAgM?=
 =?us-ascii?Q?t3ymha/Gqr7Gn8RGGbVv1SGvahoif8pWRhVaSwlA7F35iSW4dRGVETlpQGG0?=
 =?us-ascii?Q?zbr4Kg3cPcUAFTpEwmJ1F+ngXYUl/Oa7/v4m7abPXlQ+byx15QBMG4dhM7Pt?=
 =?us-ascii?Q?AAeDuRy9uFZaLN1LNucsfHQXAt5fdLAzmkVTd/WFyVs8iuX/8tP8f7hmqBk8?=
 =?us-ascii?Q?VEOM4sABLPGrEBWYtWr+Ax3AkzuiPWqbMsEBJsVuAhaJPxme/fi3KMtvOgG/?=
 =?us-ascii?Q?tpU3CHU3a6BtrxMV0IdF2FwEjxl+hs0n+aPyRmtmOq7/B2cudf9Bq247XSBa?=
 =?us-ascii?Q?4moJw784cfnm382/DClRRomADyAtCzANqDkxa4W7WqeaLMarFFVs6fRe8BML?=
 =?us-ascii?Q?UcdE90zABZIQudaRCKUl1vt0iBGFVxlRU2xgNXOaIEUppE7oUp08bfoLewP3?=
 =?us-ascii?Q?4HHkNYv13hnYJmbSPEwCLWl9fB2o0JVTmJnj5lAAXtU95vbsoghY++8jaaiV?=
 =?us-ascii?Q?PtR9fmE+ho6SsJRX+UWSOJ+XXpB2HspJv4MQfXUggdo7iMWBkjvWlH2uLZ6x?=
 =?us-ascii?Q?8fNuGV8woZR4E7jRkjruvMTwFt/1Wno20emWXoVutDcN5c2wrX16szQbAe7H?=
 =?us-ascii?Q?S7rA3UIpamPMA5xWTgn/oe55MTzA+9cIpVtA1GsvwmarIFXZzy+d82SFwwC6?=
 =?us-ascii?Q?xc7aT2Wu/d3Rrw4g5yQd2fCvKXWyvSto6OwfzWSM5WyVH5fuTrUNMu+6pidt?=
 =?us-ascii?Q?mcsOtOWEX5Rd4DafjJ8f/h+NeIbepKWDeiVcHOi3riMXQAfXrvL+2rFeo2Xu?=
 =?us-ascii?Q?H2QBuAhThotOd5r89fxuFNtv9mDeDnfn70hMFtR0YxTb/NbSgHy9pvrStiBn?=
 =?us-ascii?Q?TUpZSg/UFv2fb5h2+Zdeqm2X+k1+xf2UbUC7h60WK22MCAtlTSelaKI+Rroi?=
 =?us-ascii?Q?2cARHc5pNbGCxpNejbOBcu+h72HWR7F9w6epKVGvfigA3mZ+WDqJ9J/3mE3/?=
 =?us-ascii?Q?Txe9qN67VeZZj3FWGlEcSs/1skoTO5R0fLoIK1f61Yl+ThjuHYT+IHNzR7Vg?=
 =?us-ascii?Q?J8szfPWVLajFO5ZKO5XvQBprATwnhKVIW9sl3buT/wGqBabykT+XZkpilOn5?=
 =?us-ascii?Q?U4/CbJJ/MxRwdJuF00cKGS7//uhagETAp4hu4HuGCOTSgUUV/+FD0nIdWjPZ?=
 =?us-ascii?Q?hRhC8MP2IIlMEBj1m7uJodRaKbIlsb2FwQlq/u/jHNN8wbstA8DNNeIhK4N8?=
 =?us-ascii?Q?PCIvbHV6BgoaAIAEpRpDm638VVgFecJG/gHaE6GISeB0p2CxxjD9k4IhOee7?=
 =?us-ascii?Q?A+mluKd/XBOpHazyqv1LOOSQ/48FROImZaRVxplzImA53BxkNkVebMBWtgLp?=
 =?us-ascii?Q?wMAO5tj1nxcIv1QMOO8QDMQBuSRNe2cXTAVeYHt6p3uIrV+476O8yEec9oDE?=
 =?us-ascii?Q?KFfmoLK12vyz9YmqMW9mGSvozM6zOB2ybhWOA6Vs?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: 6Lv3h1ase8NDzu9EiW98R3nPbcYi9On6r+kT1dVE6YmIb0uMbxvisIwcToQ49WGymbF4xhBiAF3oEomQSC9xrOi060adnCPmooBTLn/aMNGK2lBCppo9dtGY+UZjAHOVAmTHBSkj+ASabUh/QUphuOc3AkpKKpl8OhDTjNpp3vFkUUH3CWcov/QLSB2DwFYnXK+yn034/Q3Bzzq0p7ZsRPrtlA9v7N51T+PW6Yc9FMde5A9q7znzCu0dRZ+VRkiWJaQ2vVpVUoF52WQep2/v/tilRTgvJ8mmKBP4pKaZUuRrRL2RO/fHA1oKJ3fuHQIwIgLWzlqR8XHcMD6bbtRuvAeNeT2gZL/Ufb6USL42VuyOpKgAIyHuCGEK2+nGR76cBpV21zBwRbNylzdu5fAPN3S04LBetrf8F/geQV8O0ZRx4B7TPR+MEwR2FPWLBNSKYNIZcj2nd2cntxrThncGHGsUM/Wrc9yae2A8JwnZkw5qA2B0ok70bqLAQjhbvaVD2TE2M6BQw8/1p3BVEEsy13TOV3CQF1brc7l6wi3FBobxlWmGqOnu08DwD6CbdpyNUHqOxzmx1I9cBnEigJMQg1JqJ2zbpTxQt5qv+egOPQzDp7OeiwiDtQPJ/s+9knm/XNCA+sVaP9CYZtoCasbH2Wml1ApcnQLWqBRxmMLuHygFM7YjbkUtVOKLoicQdACXKxIgiEIs4NaKzAzsRzrdWrhOIRUXuZjJ2ag9DYvN1faYl7ZAw938WLvx2GUh8pU7vCyXKvE4QpxptFCXBGcasY8pro7am7BTu7CKn7ZPLZv0NKsb0a0OinzS/b3fBvxZ2NEDiEtZVa3qHGea8KyPOw==
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ab20c466-6c23-421c-9762-08dad3d1231d
X-MS-Exchange-CrossTenant-AuthSource: BN0PR10MB4822.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2022 19:20:41.9769 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: i8Es48u0eIuIoN0RL8k3d74Aioeh+NZAcylhB35A46cbladnFimpgqaO9DPqhXeJ1luEC3pV8xS+LDmTE4K6ew==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH0PR10MB4956
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.219,Aquarius:18.0.923,Hydra:6.0.545,FMLib:17.11.122.1
 definitions=2022-12-01_14,2022-12-01_01,2022-06-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 phishscore=0 suspectscore=0
 bulkscore=0 adultscore=0 mlxlogscore=644 malwarescore=0 mlxscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2210170000
 definitions=main-2212010148
X-Proofpoint-GUID: a_v-p5I0hkd7j8yWuZfXcfjUq7X7cwZ6
X-Proofpoint-ORIG-GUID: a_v-p5I0hkd7j8yWuZfXcfjUq7X7cwZ6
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
X-List-Received-Date: Thu, 01 Dec 2022 19:33:32 -0000

On Wed, Nov 30, 2022 at 04:31:00PM +0800, t.feng wrote:
> In grub-completion.bash.in line 63:
> __grub_get_options_from_help () {
> ^-- SC2120 (warning)

Again, what the warning means?

> SC2120: the current code meets the exception and does not need to be
> modified. So we disable it.
>
> ref:https://github.com/koalaman/shellcheck/wiki/SC2120
>
> Signed-off-by: "t.feng" <fengtao40@huawei.com>

Daniel

