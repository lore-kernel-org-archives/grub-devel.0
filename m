Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1o6wlp-0006Z0-Hw
	for mharc-grub-devel@gnu.org; Thu, 30 Jun 2022 12:11:57 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:36096)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1o6wlo-0006UK-Id
 for grub-devel@gnu.org; Thu, 30 Jun 2022 12:11:56 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32]:3708)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1o6wlj-0002w2-QH
 for grub-devel@gnu.org; Thu, 30 Jun 2022 12:11:56 -0400
Received: from pps.filterd (m0246632.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.5/8.17.1.5) with ESMTP id 25UEsaAK019338;
 Thu, 30 Jun 2022 16:11:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : content-type : in-reply-to :
 mime-version; s=corp-2021-07-09;
 bh=jIuYRdUza0wKwArT2eGVmskW4KqRbuLL84i6eAjF1JE=;
 b=g5bTEwmDeib+5JHKhd9Zi5lGNI76xOsj3fSx/UqBTukYS/izhVo5nWUgh4etGbTNZY2v
 DDoMiqyUV/73Wfbxc/h7+Hp7wFhMDtBPLwIJlj7QRsFQ9wJ6wUTFKHjQ0ZApRuS5wNeZ
 k/pNAZRM8yPd4QmJHGyEfi5z9gymqw6T4eoTKc+gN4ICV3rJTItK+4WL2CX2VIFadM0E
 KcuAShU3chUPyJa+ug5eACgwoKMZ+2Gtehfh8ctZ8A00fzzlmCg4YRsfdtM8MrQrI9Yc
 XqvgpDTVbHL5KjL+lrK3dkuYzkH9iqcvimkEq8k2kQrJkUyDnNIrWdYxoMPkTENHCB5f eg== 
Received: from phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta03.appoci.oracle.com [138.1.37.129])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3gwsysmpvt-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 30 Jun 2022 16:11:46 +0000
Received: from pps.filterd
 (phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (8.16.1.2/8.16.1.2)
 with SMTP id 25UGBjT5020168; Thu, 30 Jun 2022 16:11:45 GMT
Received: from nam11-co1-obe.outbound.protection.outlook.com
 (mail-co1nam11lp2173.outbound.protection.outlook.com [104.47.56.173])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com with ESMTP id
 3gwrt3vanw-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 30 Jun 2022 16:11:44 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=VWujUaC7/hf4u1LQFJpG2Nn2jUG06W5U3X6QM9HBMiYwhYCcKHWEW2D3QPwilXi5Tb1lEIA64IHVL5E8far5HJGk6GTAt9D4754i4VqJDiOWUb8fktAbQse2wk6XY4HjAX44pwQyXGWv+vV7Od3yzMbghKtCmpPX8p2a4pR7PlLHg36xIOE4YlGCc9t1Y2/IEchnFtr7VbX/vxNyLwO3OfALLEfIWX1C3CmSAnVoIS2iJ63AnPv3LjkYifUua5f6Qed2AESDcm6IF01IH1lBv+V5Tu7ZBRuP9mdxvLwjJoZmdbNCQ4UaBeCaHM/PynPHjjCWsO1epYhqR4rilruQWw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jIuYRdUza0wKwArT2eGVmskW4KqRbuLL84i6eAjF1JE=;
 b=aZ4wtrrajCTvWueY6ljCoz1hzveg6bhkjFUQoAUJrmjTMX6pkJD6oz1PEIyPzV0BAvhL0zbkmGKo/OEtSPI1FT5ZO+9RQb/Ap1E12cLdn5+MqWcelR/XIKRjlmOTJ/jkllH2g1LiH0DvkcVjJ/2x05+zJy/UPmgpC8WEkHcsuHgbfipDC81NpM72/xK9KnTd6xe7DSjCmUKKXQu0rTk6NPfE1tKBo8avRReVnDg0VB/iNDMqVW+/hACn6+4C2KA2wn2pNRFQ+tnXgT1gtWPkw2LuEtwrc90FISLYuXiKSOyohF8Q7plTMbqnrvvtz3trB/izKJMJ9ic7IxT+BlQxrw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=jIuYRdUza0wKwArT2eGVmskW4KqRbuLL84i6eAjF1JE=;
 b=rsTJj2NPtUtF1SjOm3MssXEu3GO886Qiaj8XTWTgDJF8r4qgJX4ceq0EASdAn2STBIim4+lmWESkDltgGAB9kwqiQ7IYk3WCEsMm1xkb4LhWoQCDEIlWqHLKa9zmVEjrLookV+lCQxboCTRgVaq3FelrwZW13MS8/n1drAjyBmo=
Received: from BN0PR10MB4822.namprd10.prod.outlook.com (2603:10b6:408:124::13)
 by DS7PR10MB5069.namprd10.prod.outlook.com (2603:10b6:5:3a8::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.5395.14; Thu, 30 Jun
 2022 16:11:29 +0000
Received: from BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::adab:a074:4b4:c596]) by BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::adab:a074:4b4:c596%6]) with mapi id 15.20.5373.018; Thu, 30 Jun 2022
 16:11:29 +0000
Date: Thu, 30 Jun 2022 18:11:23 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Cc: michal.zygowski@3mdeb.com
Subject: Re: [ANNOUNCEMENT] System Boot and Security Microconference at the
 Linux Plumbers Conference - CfP is open
Message-ID: <20220630161123.5ooway77wi5r5j3x@tomti.i.net-space.pl>
References: <20220601193244.3bw3eessd5rckcq6@tomti.i.net-space.pl>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20220601193244.3bw3eessd5rckcq6@tomti.i.net-space.pl>
User-Agent: NeoMutt/20170113 (1.7.2)
X-ClientProxiedBy: BEXP281CA0005.DEUP281.PROD.OUTLOOK.COM (2603:10a6:b10::15)
 To BN0PR10MB4822.namprd10.prod.outlook.com
 (2603:10b6:408:124::13)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: ea60be8f-c123-45e5-8320-08da5ab330dd
X-MS-TrafficTypeDiagnostic: DS7PR10MB5069:EE_
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: QoHKRFYEe7igCIGgNRBDHmol9Ms9RRZcHLp/x0ik38odPYDtstHhnPCWwk7JX46OehOkNEbDNHT0CqAB6CMXY4H5FNuViZCOm7NuukY1JBSbGYaK113sdq6T6QUkqr3K11xTq67EkqpwTeF8o+N3biotj81G2VmGMTQ6GWKh1Co965un1Lwj0giGD5OneuFWD1NntN+4B4zCYE7IUwYghwUFMwtElCvFCusCEvT4eB2n5NhpbSn83J+UHCQr/lzfgPETUkg0AqvAPmSX9KxPKS5McJV6GBEQSCnZlgk3zQdYStmUs4W5LzSi7p9TzDG9rEWEWLuJD/INKoZFbUeTdhk9ksp7Kvho0qDRrYaVzwXVnQ2rOBMY7sJCYuAg5wYZNQC3YEAR9KlLVMsBkHmCGASoGmuWcrW2ihmZ2nHIHr3BZSX6VxYLXImfgedclbUnpEXcaMRhAZxuflDiUbluFrtb63GRuksNi28hhefpyhIkZwVOEpCactgn5UXqV6pK2+ba0epjA6R34/+cgm7D3BjpcFpHJBZLZUVYNw0kUupBDxh1YaE5Vk2rSEkk/urk362G92o7folGhzKS8roU2+8ZnUmKhEoz3TSo0rQuWBMNjPQPQihFsArQeTOnKCy91P9Nfm1Tyr/zg+pVh38NfEKJM+iMNrXvoroTnO6d6jS57J2QKA/6eEtXLwsiIrRv4/IzJPNuPrq5hZLY1i9gooyYsskqT3C/kpjNuCozcCM12mboD/BjmO27QkXdczdQUUroRAn+Jj26FXXtZYlhpk3uIx95WYLG2YkB3r3rCw+0RUTOFuHhbr2vlS7v3E7VRFtars01Jpp35yYrRkmSsA==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN0PR10MB4822.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230016)(136003)(39860400002)(376002)(396003)(366004)(346002)(41300700001)(38350700002)(2906002)(6666004)(86362001)(38100700002)(186003)(66476007)(316002)(66556008)(66946007)(44832011)(8676002)(4326008)(15650500001)(6916009)(6506007)(9686003)(966005)(6486002)(5660300002)(478600001)(8936002)(83380400001)(6512007)(26005)(52116002)(1076003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?kbE1+gyJz43BjPR+JmyNDBEQUxSGHqF4HgrcGncS9rYAGhiyVLUJN0iiiumb?=
 =?us-ascii?Q?G8rCPs1Pl1Mc0NAg7apOjqIrtk8INzACZsDnToW5jgmS+tCui1vaiAfD4bL3?=
 =?us-ascii?Q?+r0B1GT0YzTBTwy9sofeLiAKDRWyBCTcJNGgOAGyepRuy228Yl3Z8/zHT2HB?=
 =?us-ascii?Q?yP3erX4sqeTCesbPcva1Jzl6RXoxJHgCQynUxtsJyVFJwwMthGgkAPb52DGJ?=
 =?us-ascii?Q?5WzmSXOlz2UZg1uHc2xzSZlq3UzCH+mvTGt2F4WYN2oj0D+G1R90/veDu3zp?=
 =?us-ascii?Q?vryeWMEqpiBHP5ektab7CksoyS9sxzxXLOwojrmfZBuqH6caX53yxypkC5yw?=
 =?us-ascii?Q?GLZSbn8AsVXlMqx/I4fz+dS6AWr1OhZ9dMSva+WWc/o11IuDnwPQJ+bk6kFV?=
 =?us-ascii?Q?mzAqYfrw0fm7XUmiISbh5lDtKislZzhENuf53uTGYNeSKTbezTgCkDJ0gbM2?=
 =?us-ascii?Q?tXDqsPwjJbNubWjNJJ6gbgBqtbbbY8BknogGWBMMXIxjaABbcfRlFzJnmWe/?=
 =?us-ascii?Q?L7PktbWRr3TAavUWGAQNUSUww98bMhGtqc4AMyTJwAjrAdov4jtDAMwp3aBU?=
 =?us-ascii?Q?eHHCpiSqz8M4r20eVu+721TwOL2gNmxrqmC9e4gmy/hUiI7cL9FxkSY5hL0E?=
 =?us-ascii?Q?R47bD+UvpDe7migGYKgegO7pFMMHz1gAf4bt9n59++Q3d6M5KsolYKMvzMQO?=
 =?us-ascii?Q?moMJczzzE0/nzGnJTgdchiebE4XNq+/A9KV4JZYu6gwH9vih12+7cbC3qdxJ?=
 =?us-ascii?Q?E/mEdbKhqA/SQzKWo1X2QbIrUuVl9DKQmBnbmBTkNjsi58srv5DbbeBn8hpf?=
 =?us-ascii?Q?haq2MJGNr2jgty8bDJwiUBgtTmWTX9a84dlFisrLMCv72fanbWs8KbsUsX67?=
 =?us-ascii?Q?Oi6U171pqLZnyho2tFSMsTnJCNDqfF3gvmq912ODKQIEgXurliUXYIK+ixnx?=
 =?us-ascii?Q?4nuWrCx3QMwJo2WTZW72VhaODlmqvwlHq/Wza7nJC7wEduPjZtDgimPA2A5W?=
 =?us-ascii?Q?XwpvKuUF2De+So1YwRzS7PTpjmGnMppVY4o5VFzOd6TnN5CxnrLHV7448jQa?=
 =?us-ascii?Q?yrU0A/qhXjr7bJI+fsBSG3YNbKhNe/WF10u7DZCauAdDvXgcf+eXtiyjiPnU?=
 =?us-ascii?Q?KNusXIoFpAAiIyyKma9i2/ewEA+k06cVZvAelOxZWl7ADqP2dwX6Fz3LARzr?=
 =?us-ascii?Q?bEKnwuCnm2QCxZrnZRuCAyC2f912dxIBUp8Kawo8ogEvqp0O6IaxTNvCwsnf?=
 =?us-ascii?Q?WwzdYfRg8dIYig3npcvXeAOy6lJnFm9RaSLNJQWWsD7WhLAiwlJ0RTj+uOv5?=
 =?us-ascii?Q?JB/QLTNnNZvx0c6UKng3nILDOu1t4l53THpUvp8W900Veri08cYYAnfXFc3t?=
 =?us-ascii?Q?XMZ78qGkijuGmUZ/zJXCzxZWdjETKB45WrrOPhh3pThjoaoe0kFGVL43ktpN?=
 =?us-ascii?Q?7agC4jr+begsYhAqEJ2l6iPZ63ypv+pZQf9aex0GvVR7r/f5Ak1TOaWViecJ?=
 =?us-ascii?Q?aUvgeog4HKuGEpoCJfqK3BL+hXiccx8nnfiLCIDcQZHt+7gS3z2R6UgbdGV2?=
 =?us-ascii?Q?jwl7M/Jzvs3PWt8OMOs6h9Hfc8KvtBMMRo6XiOxL?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ea60be8f-c123-45e5-8320-08da5ab330dd
X-MS-Exchange-CrossTenant-AuthSource: BN0PR10MB4822.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Jun 2022 16:11:29.3534 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: CkeJGgp5jQ9AWJHn0sfEKmtXaCMbc/sdxVauYvvJ8pN/ROzVV0DbRgnmVshPxkc/4EOosU5MiHa6mBhGpZhyQA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR10MB5069
X-Proofpoint-Virus-Version: vendor=fsecure engine=2.50.10434:6.0.517, 18.0.883
 definitions=2022-06-30_12:2022-06-28,
 2022-06-30 signatures=0
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 malwarescore=0
 spamscore=0 bulkscore=0
 phishscore=0 mlxlogscore=824 adultscore=0 mlxscore=0 suspectscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2204290000
 definitions=main-2206300065
X-Proofpoint-ORIG-GUID: VZIWFyHErXgdYnwzRMfTjCBWjD2OfcJ_
X-Proofpoint-GUID: VZIWFyHErXgdYnwzRMfTjCBWjD2OfcJ_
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
X-List-Received-Date: Thu, 30 Jun 2022 16:11:56 -0000

Hey,

On Wed, Jun 01, 2022 at 09:32:44PM +0200, Daniel Kiper wrote:
> Hi,
>
> It is our pleasure to inform you that System Boot and Security Microconference
> will take place again at the Linux Plumbers Conference this year. The conference
> will be held in Dublin, Ireland. Though you can also participate remotely if you
> do not want to travel. We opened the call for papers and want to invite you to
> send us your proposals of a topics to discuss which touch everything around system
> boot and security. Please remember CfPs should focus on things currently under
> development and seek for input from audience to solve problems in innovative
> projects on which you are working on. More details about the Linux Plumbers
> Conference you can find at [1] and about System Boot and Security Microconference
> in particular you can find at [2]. You can fill CfP at [3]. The CfP is open until
> 10th of July 23:59:59 UTC. Please do not forget to choose track as "System Boot

Just a kind reminder deadline for CfPs is nearing...

> and Security MC" when you are filling the CfP.
>
> If you have any questions please drop us a line.
>
> Daniel
>
> [1] https://lpc.events/
> [2] https://lpc.events/event/16/contributions/1157/
> [3] https://lpc.events/event/16/abstracts/

Daniel

