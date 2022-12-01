Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1p0pdm-0008Q6-NN
	for mharc-grub-devel@gnu.org; Thu, 01 Dec 2022 14:54:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1p0pdl-0008Pr-Dl
 for grub-devel@gnu.org; Thu, 01 Dec 2022 14:54:37 -0500
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1p0pdi-0003tQ-Qf
 for grub-devel@gnu.org; Thu, 01 Dec 2022 14:54:37 -0500
Received: from pps.filterd (m0246617.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 2B1IY7Gu013847; Thu, 1 Dec 2022 19:54:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : content-type : in-reply-to :
 mime-version; s=corp-2022-7-12;
 bh=FKa/qNRqxPbWoJTnvP2jW/bNSX2QwFmMz8PFlBDMtUs=;
 b=y3SIDQGPxGnDy3iZZKEij9GCg/P9UetO5AcJKrJikDJlut+SaY7BRVqxHjPWZrKt7FeY
 4ilbudwB34Wc8kS0LEUJBw72plSPd3Vy8KaS+CH2ydQLvOAr6NDrM2BsE9FMuoln6ZiK
 88vjjoDG0lLJPm4nAu1+RsorLS+mRa2N335/7BqlSH+d9/v6hgy0xGi5m3bPIEgP1lxv
 TYZEEChxF+1e6iY2GHAx2GcwvmcuTRUWVy3H/JUokyZVnI+/iRCRi1LXjrGbs/kVeSM4
 zRAYDHSZI8Vu6eETPuo3WjRlbz/cqKX/MpWSR0KhjdOPB0XH5OrSDNYE9CyO8tLhljs8 bg== 
Received: from phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta01.appoci.oracle.com [138.1.114.2])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3m6scn9xv4-56
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 01 Dec 2022 19:54:30 +0000
Received: from pps.filterd
 (phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (8.17.1.5/8.17.1.5)
 with ESMTP id 2B1I2kOH016317; Thu, 1 Dec 2022 19:07:02 GMT
Received: from nam04-bn8-obe.outbound.protection.outlook.com
 (mail-bn8nam04lp2046.outbound.protection.outlook.com [104.47.74.46])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 3m4a2n6hd5-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 01 Dec 2022 19:07:02 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=jCZ/Do/7tUJ+49cJJdpabDisObRJ3paacEvtTQOGCzuLQw/SrflKDy56Wa0UziXQ//57WcDyRWZLYLxI5QSYe+xn3hjk7k7GcLNAIcXNn1+YiPG22bsn6WzvVqg4Da3FTROf0S64/YRU0WHs3e0xphtibV/Ew3nxKyuG5nniRVTO9wE5f4PL8lnkbsWJjmwqteVaae4IgiMruaci5pzqBsSHIcnJOu9b62HHFDBeqmISeK/ySydv7EiGTbsKpd6DGx9w4I+opfUkiOrL9ZhSUhZ8XRgzyxA7D93hfLdjZioULusZW2FLBUdBV3vo/6P8bvZuUUWi4U3p/mhjk1RofA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FKa/qNRqxPbWoJTnvP2jW/bNSX2QwFmMz8PFlBDMtUs=;
 b=aGDvZTayTBYvMU5z9TkZiokED/kLjuzxpMs/eYpP8Cg0bnNxXiZkZseVEIQWVIkYxbo23V7wU6l1lV7Ovar6Q5E7mghjDy5gBio74y+0t4rDfUtKGIVAbWSSgRAG7tBmL9VdhltYRJO07Ov97Ydh6Zw49f4V/6AZAHiX9r4gL10yTJuoIyJRZEnLgEDWI9ojZPp05Ejx+ExLSxW8FDfVTaGcbdqq1MPgRwatB901Ioc60hshm5mcTe4n5mqVaYkFXVJRzXGNB/TBBZ33z9o4syibtBoTCixTDZPVPSCA2QskLlaw/iN0bCLIMEeKjUE817X5vyZKVu6tMvsJ87gWtA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FKa/qNRqxPbWoJTnvP2jW/bNSX2QwFmMz8PFlBDMtUs=;
 b=KTG3m7k4okGXzYNBDXBjAhkKCTlN13TppCxrDon2eVmbut0zykf48RpKLVX8cn9+jer6aNCvKmPwXqiQhhZwVhy5p6bhC8cp32Z4elOna0xb1NIq3+FPSmkt67ajEIN5P8azJ6YlYODNnB8ZUc0LEtiWTGNHz4T1Ho8JdXJF59Q=
Received: from BN0PR10MB4822.namprd10.prod.outlook.com (2603:10b6:408:124::13)
 by SA1PR10MB5783.namprd10.prod.outlook.com (2603:10b6:806:23e::9)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.5880.8; Thu, 1 Dec
 2022 19:07:00 +0000
Received: from BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::8781:9b5f:7205:b8b7]) by BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::8781:9b5f:7205:b8b7%9]) with mapi id 15.20.5880.008; Thu, 1 Dec 2022
 19:07:00 +0000
Date: Thu, 1 Dec 2022 20:06:54 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: "t.feng" <fengtao40@huawei.com>
Cc: grub-devel@gnu.org, yanan@huawei.com, zhaowei23@huawei.com
Subject: Re: [PATCH V2 1/4] bash-completion:fix shellcheck error
Message-ID: <Y4j7TsRtkLjrMjHK@tomti.i.net-space.pl>
References: <20221130083100.772865-1-fengtao40@huawei.com>
 <20221130083100.772865-2-fengtao40@huawei.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20221130083100.772865-2-fengtao40@huawei.com>
X-ClientProxiedBy: BE1P281CA0056.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:b10:23::17) To BN0PR10MB4822.namprd10.prod.outlook.com
 (2603:10b6:408:124::13)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN0PR10MB4822:EE_|SA1PR10MB5783:EE_
X-MS-Office365-Filtering-Correlation-Id: 50fc43fc-cdd9-47d2-988e-08dad3cf3929
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: D8fwe6nzaZf6X/07yJR7E2a3tFsZaru15cRZZf93RPcPobGc0dNHCVrROpIiYEudgDaHn3aR4voeH6nlW1vqBpQDUaJhSgIKPjR6g0su9l/j2kb01/rdXq+vYulknL7GtrRkMKv7xFW+Ksqfly47V3znEfX7ocp6rhxUxSfJIuLEO8R3tnBs2VzezxXHUZawJdakKb8HsMBd3nliTk/pWcKXOjKs+MqcJpBk5pURRo3VOA+SpgyIg6GpiMNQmGysaMbzYWQx8W1ExAc0So81G0G2uwV771HGVqkXuNGdVkWeWLLEMMUvCalNfmVUujXtrp2zk3mLavpymCEbRfk7KkRi3PnOHdZbBgbQBauR3BYSrT/QP8A04iQQKOLN2rC/tjub7IXmtW51ejNDMze4f9CghQxlKmeXm0A5jGrAy1qAdRil6E8UUvBaNH+X71WY20ToW2ESV2JbzavB/ZE+fMgQmXUYv+RB8vDzKbYFzYtw335ILoQzvzjP4TPbqFjrb2VMUMOLc3UQLrqIhuz1hM0Kh+DQ9sMh4pld9xDncgRmHKiclgBuBkCtU0e7X0ahlOxxrs5upI/Vemnh6sHBcNUsp2q35CD2OTiQJnIDeyK2EtiKW9gYimVCTaNz3i/seMMNCQL4B3Biix44aTkZxFhH1RXKCGaj82JkUS/+8N8=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN0PR10MB4822.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230022)(136003)(376002)(39860400002)(346002)(366004)(396003)(451199015)(186003)(86362001)(6916009)(6486002)(316002)(38100700002)(2906002)(6666004)(26005)(6506007)(6512007)(9686003)(4744005)(44832011)(478600001)(41300700001)(5660300002)(8936002)(66556008)(66476007)(4326008)(66946007)(8676002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?A6P6B2u4Hcljoni/0kKR9WqLINrq4PKja36f6Dle4pEdWM1Ank/Q6m7aEzU2?=
 =?us-ascii?Q?Hn9jwYxaK3xDBhaF1RNJNeu5ibwFhl2sagBX8+xQzXgDvA4GCSqbrb7A3ceL?=
 =?us-ascii?Q?UqvnpeMMerb2Ex7QfENPglLxwbyk2gZKz4xs3aotaWgPBRsu5VwSZq6QJZQQ?=
 =?us-ascii?Q?6o7HD7tsZAEcI1CBADq7e06dP/q1rLCutem2tFQbvDy7gAfia+neBuzy34fm?=
 =?us-ascii?Q?UU4UL0IXzLClEs0w7ijhr3SlgpY4ki7e05cLLoFjr3+7HERn0wGv7vM67NLB?=
 =?us-ascii?Q?vyjHhDmIAKXAemQG5xHhcddIai/BKxfUpi+l1v+z7xdPszPqE32QceVzCC+Y?=
 =?us-ascii?Q?PaWr0Vecw6I+ZfOFk+NRPpfH1k9vbP4f/oamaB6fgnH4eEQWR4mWrlxG6btF?=
 =?us-ascii?Q?6TuKS8ZreMthm+QJW3f+tUTWBpdpEY8c9EmIA6Nsgv8miIzl8tleKWPQPgUH?=
 =?us-ascii?Q?gFc92o1Kyw3bVj76xJXWbeeoXJvF6yzI+/PHRXG9jaft1Udge7k8ztSiHpAl?=
 =?us-ascii?Q?k310ysonyQKIZ31haoD7jvWX1b+OA/ZJwzt6o29qbzT1GnH5BGPVNsNqEe9D?=
 =?us-ascii?Q?0psgBdmBiUyXcX7NemkcaIeYajZ3jPyyVOmOZ+ipKbjY50irIqGBkJH26JX/?=
 =?us-ascii?Q?E9IrdKby8HedjsXZ4KSuxCKZoZ033C/gwoKCIH8QdJlkv7ZYijXruoaV5/Ih?=
 =?us-ascii?Q?LG7iSNtPksXa4l3a4r5u/Me7opqwb5XeOftP3BVp2ifnDQJlqN3UudWLs38S?=
 =?us-ascii?Q?7e0SAjlByrcTOWckCmhecccf7lKnJkbGR9QREeEQkplev42r7/JyZdBfcUHX?=
 =?us-ascii?Q?0DyVamDZae7m5eYTWeJYIKwUHiRcUkWGV+tpzsNeeazwvicRf02WOKvaiBii?=
 =?us-ascii?Q?7jcG+ZP2qg0NA1FCKXYlwe4rs2J4qiB7iDAhdp5sTMLlPPUlXsqIY7AHT/8I?=
 =?us-ascii?Q?TdiGvmbvcoTwYcYii1tzYOowlXXVDfI32inc/QclBMawLQ5azqJI+kix6OMt?=
 =?us-ascii?Q?924GXXXojfUDxjBEdj+KdqSGsTQDMOxu3r9bfdGw0MhVMl9SUVfAmJyGslJ/?=
 =?us-ascii?Q?d/r9ixoQ8Kg+iEkcB4thLmyMDqtsIrZYAf9uCTEQ6BOKyZZggBviTMPfPqp3?=
 =?us-ascii?Q?q1E7tLfOc4iu1oOo5yoIWsssncjn9YptGVLVImLC15zF9f+9MRI9XkiuSbsH?=
 =?us-ascii?Q?YooaQr9Eu9kmzFdv5yoTV07p6uw1wRVZzJuWmnTBLz+oalDf2ZflEPUanhwn?=
 =?us-ascii?Q?mLHudp9l6HfwukFQsbPHUgf8+kX0DjbTGAxQQR7PFkZe/ynuzSDVN0ozgE7h?=
 =?us-ascii?Q?CFVeCet1eCX0SGZlGmPh1Vnqk2Q7P9Ekm6L5nof0b6+jjwomU5bc92kc8wxM?=
 =?us-ascii?Q?wLSjoVLRQJzJ+nzK2ElsUm0pB34J2yCWF6TtXNmtH8zrnu2g4z9UXZz41SzY?=
 =?us-ascii?Q?JFqC7G7C06wmNQsCObvrzN+vrE9RJSvovmmKVQbD8Uvr5iWS+FEUC5sJDcKi?=
 =?us-ascii?Q?iW+ZQFIjmXLm1Mp5iGiGfgNQrYUHB/b00hvvMBu4MyMN5QqO7a7tYz1SIrOO?=
 =?us-ascii?Q?4t0o57NuSlalP/dlTnThhTwBTlXoiI6QJF+HO5uW?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: T/tGu6F+ehHvvVBNNnfsaxURV6DBuE+lemrFl8jSqFZ/cPirMuOVVw95fxfovZKYBk051/lAs0Autn2eaLthjKJ7/EfIA7fku5v4rxHrTaXgU9DziRBCAykpFWi6Jaibqe7jHZZei4/+Ld2A+1mgovfRhVS4ARj3y2YfQB6jUWTT+iz3dINTLptibq3qmxNcaX7EjMYtzyBiQ8xGpuFdkShjPoxv3rDfD1E8nZ75Adusmen4ltP+WFuCjEH+6T7T8bYdkx9G+S0Xi7WScUNR+poP8HRR/Kn2E/sPzBs+gvT9mIly3VOECjwkRyo++iau0ZcHGYZQHUjde+ZmTzvpvdiqNGB85Osa/o7d3mlSoUTa6m8RwieVSXHEI/t5qU7bRcijMQqtzHs3CctI1nhmP1AI5DLfYrnmpzY8iv+DFm+Jrv+6P0CRO762Re/ydhaulhtAg/4/2v+Wal/qZcKeaZdbqZB83bnvCf4rFB36huexJ+GYx93w/pCEDuxAGQRSNx6rTLclUnljwYuGNOktO3QjkkZEBUaWTWLqwKnoY4aA2JLeFstUPWDCNiewK6L03G78E2rChSwKm1gfKoGcuNpyfDyW+Yyr17wCz1tkXSHMJ1zS21Cz9DWgvsocdOvf2qHp7xMhDurOF1pmt+JQdcNDC0QO6cinnaa7180r8vYUI5GIkWyMYXD4o960E3idVVG1DlFvaeO+VuuTzBhmTgPOvmZUyhXkR4hy9E5ptFsfpT5VETbT8rYm31oPBgZrTI85IfALxEwpbNbLQy1rDy9+VpRWfuWZgff46zelRP8uCf1kwSqrda7HTXTFzTQzT1BZxELzztHqyu7Xb2B+Kg==
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 50fc43fc-cdd9-47d2-988e-08dad3cf3929
X-MS-Exchange-CrossTenant-AuthSource: BN0PR10MB4822.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2022 19:07:00.5032 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: uZiHPkAKot5G6sTwk8ojLp9FYXPU1HCf9qDENpTBoY7OLflap/ZMVc6WCJ9/dKfyN6jkpzgUT+6MSHJvLu7zlg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR10MB5783
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.219,Aquarius:18.0.923,Hydra:6.0.545,FMLib:17.11.122.1
 definitions=2022-12-01_13,2022-12-01_01,2022-06-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 malwarescore=0
 mlxscore=0 bulkscore=0
 suspectscore=0 mlxlogscore=999 spamscore=0 phishscore=0 adultscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2210170000
 definitions=main-2212010145
X-Proofpoint-GUID: Pt0Xg1pOvE9S1gXsVTzH1BKFvs-jJmjx
X-Proofpoint-ORIG-GUID: Pt0Xg1pOvE9S1gXsVTzH1BKFvs-jJmjx
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0a-00069f02.pphosted.com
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
X-List-Received-Date: Thu, 01 Dec 2022 19:54:37 -0000

On Wed, Nov 30, 2022 at 04:30:57PM +0800, t.feng wrote:
> SC2070 (error): -n doesn't work with unquoted arguments.
> Quote or use [[ ]].
> In grub-completion.bash.in line 130:
>              [ -n $tmp ] && {
>                   ^--^ SC2070 (error)
>
> ref:https://github.com/koalaman/shellcheck/wiki/SC2070
>
> Signed-off-by: "t.feng" <fengtao40@huawei.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

