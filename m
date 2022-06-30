Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1o6u1l-0003pu-3H
	for mharc-grub-devel@gnu.org; Thu, 30 Jun 2022 09:16:13 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:38776)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1o6u1i-0003kq-7K
 for grub-devel@gnu.org; Thu, 30 Jun 2022 09:16:10 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32]:39614)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1o6u1c-0003O4-V2
 for grub-devel@gnu.org; Thu, 30 Jun 2022 09:16:09 -0400
Received: from pps.filterd (m0246627.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.5/8.17.1.5) with ESMTP id 25UCxIqb003415;
 Thu, 30 Jun 2022 13:16:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : content-type :
 content-transfer-encoding : in-reply-to : mime-version; s=corp-2021-07-09;
 bh=69M/PreeNfX8wlJD1HUGwsL1TOO1ibVVNlAn762GCGk=;
 b=h8RQ3wTxiS3S1jNxsR4hDfrwpXHc5GnysOOS27NK0igmSHHeUgCqXc06wK+5tOvdCFX/
 8I8ObVOd2rtmr68YDiGSs5sylhG1X6Bpx3z2nPWA9XDBhzl9LZJAAaptCru9GVznhajb
 h87uxrX3b0KuVzpui/ZZBp4S4aOJltURutywirgCS+GDK67GgkL23MPgMTa+4xrXA+gC
 whV19QMcGTOjzkx0JFbc/Fkt0bokwwKjFZT/+1DsPIgrHxoaVdtMjzkIOu+5w9r7jaaB
 9qN3hSLCv4ue5i+a8j3EMlbhX++qER3TAaNSOM/FNdc2+IoLyKag3Iryv7mPdKKzhNsy YA== 
Received: from iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta03.appoci.oracle.com [130.35.103.27])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3gwry0m846-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 30 Jun 2022 13:16:00 +0000
Received: from pps.filterd
 (iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (8.16.1.2/8.16.1.2)
 with SMTP id 25UDBHme038878; Thu, 30 Jun 2022 13:15:59 GMT
Received: from nam11-co1-obe.outbound.protection.outlook.com
 (mail-co1nam11lp2176.outbound.protection.outlook.com [104.47.56.176])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com with ESMTP id
 3gwrt9rjx0-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 30 Jun 2022 13:15:59 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=e81fKHXYo684kyFY7WCczV7AeXkqBboJs+FW2SiNj8G2eNXavgClyukOCiKh42hH1Tre5cmmRf+iE6nbO8/pAEEiM+Mxemx6WDyvNWgZs3rDWviLh93z3LEFSqtqVy5GQkOeGZ5rSW+54sE+s4IE3HeeR+OEObM6rPU1UI9b94roPiGA4QG9z9XM7T1BX+aJhS2QcWY1akEte5zwgV99TpMdT7xh7VLuf/Wy7xXvpKSQTFK4e+6uWLlS8D9C7aXcdTY1RwZ9LmHOkW08JkFTmgQPLiLX9PWnVGO/jxnDae+BsF3lWB1YPjcbnohttTTzS7PAH6x4AM9uVBzS4oE0qg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nxgMmVjygs/B3dMBNAxgWz0zxa1Wt2IhY6AUww3mqX0=;
 b=Nxq7MSLtfejM6ZbeuB8ZaoTnJEZS6EU0R9BLuKPNTIeuOaCbzLEiDxlTHV3HZ6CTvU4fD5XqztBQMwyVL2h9J1VypHlaRnftfsDG76ElAqvQNjr6s1DpUTXDnDxLLOOD3Yb2DF273c0UioErlFZbHYOZGAIXYJZkKPJH/QAj/fEoCPrF/kWiMxbvDEtG8utsSQvZB2NwIei1jKARPWLSxQVBQRVKdQkBetESACussH2+l489aLRsKQhGIds3Dq02mSLDBWbHLsT2t5xtVfYphhyXDzS3e2OVlBni7vXqD2njSdoVw3cqHvHpaJxSgGAg1p3J6p2sLqM0Sj6VQgtMRw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nxgMmVjygs/B3dMBNAxgWz0zxa1Wt2IhY6AUww3mqX0=;
 b=a2sQAsrjhVF2d6aaQu5qzhaUySKKExA05Z8BFBHCaY+j3bMSakbfDH4XjvWyibwa6KxBvazQzzBaVEMYCeVgC/LtXNRUbk4iDvG/zAy+RhNA0Og8lK+Kl+6wKNBjkp329JiNm8i25itT3T3V4ekePmY0HjSNHvxiseg2yXGWQmE=
Received: from BN0PR10MB4822.namprd10.prod.outlook.com (2603:10b6:408:124::13)
 by SA1PR10MB6344.namprd10.prod.outlook.com (2603:10b6:806:257::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.5395.15; Thu, 30 Jun
 2022 13:15:57 +0000
Received: from BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::adab:a074:4b4:c596]) by BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::adab:a074:4b4:c596%6]) with mapi id 15.20.5373.018; Thu, 30 Jun 2022
 13:15:56 +0000
Date: Thu, 30 Jun 2022 15:15:49 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
 WANG Xuerui <git@xen0n.name>
Subject: Re: GRUB 2.12 release, etc.
Message-ID: <20220630131549.jhbmterfe2ygup7s@tomti.i.net-space.pl>
References: <8de55d6a-3c1a-e803-b1b7-cf17c89607f4@loongson.cn>
 <83EE171B-6B86-4EB7-BB9F-9291F46AA16E@physik.fu-berlin.de>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <83EE171B-6B86-4EB7-BB9F-9291F46AA16E@physik.fu-berlin.de>
User-Agent: NeoMutt/20170113 (1.7.2)
X-ClientProxiedBy: BE1P281CA0060.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:b10:23::19) To BN0PR10MB4822.namprd10.prod.outlook.com
 (2603:10b6:408:124::13)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 8da83e97-857f-40fe-8836-08da5a9aab03
X-MS-TrafficTypeDiagnostic: SA1PR10MB6344:EE_
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: WZry3rw8fpZf9FHmO2jFG7W4klrczWYVgE2+O2vb80UOJl9upSDq85obB/tsseIXB33wPHhnmKVyNXI2rp5fDUHurhDhsS0TRHlMyEtV8hRp0qijqlDDEM6fYjbYAvfQbZkMr0UKmLrzgh+B90LcPslom1nuTK4Z1zVvfVTq5I+f0pkYV/pp62P+KBXgxYRiysYavrOv1cOrC8Cb4JVmRWbBXo4gVwmffTM8nnau7h8bJU4PPsFTBzmWAxCNtLwCxKBVeKCIsmhX3qSAXoJ5UpPj3rgWCflOJLAQBnExlqVA9PL554Nn6J7Zr3kO0OAAlRILQZKXl0DEH3pFt7Fcl69ZQ1nY5v2jheHnVhiKHxUTu7+XYDKjBC3QuoLLwvB+ZR2awE954vbh1nHnuOkbwzqxe2EW9vHAJ6cSlTVyMgKU+GbQWxeumMm0WlbZx/8bkMcKeDHGAtDEiLBbLwhXf9/a9miHFEqQ4S+BVgjPjgaxprYLKz4/PB+qqFJrV6u3pUjNuzBC8uardLN+SDulEiw/nFG212uZO4jOZtCLHBnfSjulBOn/xQRdjwzJOd3zz6DsYM7fauB5Ao2jxePG/VZzaG8506QMGeqeNzYO1hQ3sLOIs1qpNASfp41IqVAL6FW61dGXD0gcl6vZQomErdf/Qt5VLYKD7IUHqdmBFtuDtmZj+Wc45n6XOCDJAVyo6Q77rP4VC9LiGM3R9ykKhsSI93DhE0612nwiBG+ItsewM+EBcbUFzNjPP9dZN5UW9Y8Vu4z66ljeZSe8qDYOFp/ZfGrQJ7olPyxOlyYuQScED8VMkjIsWrdS/Yc2SN5H/pBs1+6FNUquEJodyYe3UA==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN0PR10MB4822.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230016)(136003)(376002)(39860400002)(346002)(396003)(366004)(4326008)(5660300002)(8676002)(66556008)(66476007)(8936002)(6512007)(4744005)(9686003)(86362001)(6916009)(66946007)(966005)(316002)(54906003)(6486002)(26005)(478600001)(52116002)(53546011)(44832011)(38350700002)(6506007)(38100700002)(186003)(1076003)(2906002)(41300700001)(6666004);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?ay+k7XwhfXUBo05NgFWPJ17XYxMXROtKXEswn9rclRij19sscKra0zSesl?=
 =?iso-8859-1?Q?0teUemVLcXgNih10cC3ui6UIgywwFvtiOponREmppq+EM/K+vEH3JKsK0W?=
 =?iso-8859-1?Q?sVGHWX80Fh9kFwKS3XAJc6HbNLQ4hm7lnsAWuBF1/y1ilILkjcdKu6OOta?=
 =?iso-8859-1?Q?ttmXzxe9Et/r1Q3ka/Wt5Z6FCBqQeCIdn/pizQ9E78Yb85Ob+5okdnXrGU?=
 =?iso-8859-1?Q?yJFzvNdNLrh6OD8jCs7Ry20PDJ8EzewLpMdV2tBsBXFBBE+oZiDVxoRhHf?=
 =?iso-8859-1?Q?Z9lv2MUYWhheQllaWhjS5ijmsDjId9VR6azSXKvxQO4RDDgEr+bgoNYYDf?=
 =?iso-8859-1?Q?P0bcU3SLVYH6IKeab51oPYeBe5D/4FjTwphRsj6a1Oz5L+LGtS0y2o2rxX?=
 =?iso-8859-1?Q?b/EIW05riVfRshQyWZ8ys492gXgSAyrciik59WNceMYkf+UvgHg/3HiVx9?=
 =?iso-8859-1?Q?K5ce5wt20F0C+XShgNxTsWB7/wuQHJYExD5s1zQyl6w89Qnjlx9cuTVSpF?=
 =?iso-8859-1?Q?FYnhDVOZShjawkxPHbOTI94IjUbxFIZxtHAC03KRj+frIxfERU+GNwPCo5?=
 =?iso-8859-1?Q?8MU3AIppJeujT6WmiSmOTr+YuI/mAt3GI2kVMU5A+31NWZAkMwOTQYpe/V?=
 =?iso-8859-1?Q?ytEpSM58pB3X8cZH7Hf2uTeud5yz8LyAX2YrmblAOdciJPlgbKZMBg/4Sn?=
 =?iso-8859-1?Q?RB5t6hfLaWZ4oOkx+KUfY5braa5JWHv+8YtmmpbKZd6GA+J672ZB17NtLC?=
 =?iso-8859-1?Q?yRowCXb1JxLB6clHf3UFRoSi/11iDLLS8oHVs+e8Ih0s1twJEQNGd+7kPX?=
 =?iso-8859-1?Q?4cMGMTsQhu7j1rLMep0vnYRAUdyFA6aFbJ4ATYmo+MbbFFGTdx/RZa1tRn?=
 =?iso-8859-1?Q?nb3THg2n9eaesQ31aJ8A4gPw8zCCAMTjG4tZVFDECCvJGciTjjZDhdMqxJ?=
 =?iso-8859-1?Q?OgUgMQcIKycTdVdGm7gqgPMdqzvEgJt0+YnR72IvrU6ZzE5IDej1dTxxQY?=
 =?iso-8859-1?Q?g/hk1+D7xHD1iOcxwa3YYgVxBYQzaY8v7qiJVovQJuv6K2iMceqm8lWzpk?=
 =?iso-8859-1?Q?G3ZhTniJ42UeZ9DMZzP/kRH+xE0A7vgZ300fHlx3MZIcjgsb4If/0tEmvx?=
 =?iso-8859-1?Q?V9vgxQGKrTNHu4kFzd7d4Q9sUmr/Llw5SpQFd1OXq10VVVBZtUJ+ovapO6?=
 =?iso-8859-1?Q?NOVwMZLXh1pVVriB2QJBYoMjz5Ci0lJUzvs8VSLu7KGEssv0hvoPpPZS1M?=
 =?iso-8859-1?Q?BtB0IinaEaNs8gjZVsZH+b3BUq1zjRFgAY0TrHEeTW+3RWHZ+dqsiYj9o/?=
 =?iso-8859-1?Q?la+XRkrDTdeuO7e6UsOVMmmKskklXtB7lLxXctC0hFiO62m8tnJMFVCS7f?=
 =?iso-8859-1?Q?Yu5nlUENuxRWWM68XKGVNaJxUCOEy9JiAJ4619yLOMC9WH3MBRA+Mbw3RQ?=
 =?iso-8859-1?Q?HfivC865nAao+nhv5sb3ukuLIY7W2KcJkfLuwtt9WljUDGNWgxFJmugHpp?=
 =?iso-8859-1?Q?s1jzgk0CdPvDZ4ephmSDGxbCTPdmHwbf+qkSog+Mjvqa54kqPBB17CCa6v?=
 =?iso-8859-1?Q?dph8M/k+kPJCQhGxTvTFRtEEABO3Jo07DtA6bwboU/Zad2P633Zwd51vgP?=
 =?iso-8859-1?Q?vYh3Vl3Upxbem/s/uTF+RVgrWcXMehxL7BeYepi7I48TjLJp+Q09l1bg?=
 =?iso-8859-1?Q?=3D=3D?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8da83e97-857f-40fe-8836-08da5a9aab03
X-MS-Exchange-CrossTenant-AuthSource: BN0PR10MB4822.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Jun 2022 13:15:56.8351 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: yeomCmKoHJ57EZMSOV3L5N0FG93wD2MDhxCLFrItdyL37JuBKmwe9bA5AV3br7mWAPh36cjPplGBuhG8+WEzBQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR10MB6344
X-Proofpoint-Virus-Version: vendor=fsecure engine=2.50.10434:6.0.517, 18.0.883
 definitions=2022-06-30_09:2022-06-28,
 2022-06-30 signatures=0
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxlogscore=733
 suspectscore=0
 mlxscore=0 phishscore=0 malwarescore=0 adultscore=0 spamscore=0
 bulkscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2204290000 definitions=main-2206300053
X-Proofpoint-GUID: 7WPxe4xKJzhrGjpNPNPEiXQoyeo71kNx
X-Proofpoint-ORIG-GUID: 7WPxe4xKJzhrGjpNPNPEiXQoyeo71kNx
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_MED=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
X-List-Received-Date: Thu, 30 Jun 2022 13:16:11 -0000

On Tue, Jun 14, 2022 at 07:01:23PM +0200, John Paul Adrian Glaubitz wrote:
> Hello!
>
>      On Jun 14, 2022, at 11:52 AM, Xiaotian Wu <wuxiaotian@loongson.cn>
>      wrote:
>
>      I would like to ask, can GRUB-2.12 add a new LoongArch architecture
>      support?
>
> It would also be great if the patches that add support for 64-bit MIPS EFI
> could be added as well.

Did anybody post them on the grub-devel? I do not think so. Any volunteers?

> See: https://github.com/AOSC-Dev/grub-loongson3
>
> I have hardware available for testing these.

Good to now!

Daniel

