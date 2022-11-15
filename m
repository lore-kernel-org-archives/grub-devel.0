Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1ov0FS-0000te-Ox
	for mharc-grub-devel@gnu.org; Tue, 15 Nov 2022 13:01:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1ov0FO-0000sS-4d
 for grub-devel@gnu.org; Tue, 15 Nov 2022 13:01:22 -0500
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1ov0FH-0007Cv-8j
 for grub-devel@gnu.org; Tue, 15 Nov 2022 13:01:21 -0500
Received: from pps.filterd (m0246627.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 2AFHU6Bf016537; Tue, 15 Nov 2022 18:00:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : content-type : mime-version; s=corp-2022-7-12;
 bh=LRgml2FGrPh+ueEf5rWaCqhKc97j8i5FSy0fYRrc7Js=;
 b=vaoOOTYJKJQsSp0s6yhsbbsn/PdvMFDOmnJn9speibqmPizmWs63cqFa/bx2acZvUG5I
 cbLig43IE5ZBdQaFInV9BVgKgy1CrgpbFcVMUYLqRRczcP7I2tcPWZYtF1z3z8zeYwt6
 Ke0/utlz7Iw+A1bUATE1g24GTx5JS2noZ6R+9AXw/4z2gjYpF/Oxd2Rv0uOBD3H/MHC+
 KrNnQZZAGf5MEAHxVMOj5x/1pamxoe546xk1kLy1MNg8FE6pg+tmvhDL6EwcHm3s6hZR
 5gSx/LENhQKikHCWpuPAVie2poalcOmWFP89Nl2pGZb+D2yutC8pE0pgwO3T68IErSHN Zw== 
Received: from iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta02.appoci.oracle.com [147.154.18.20])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3kv8ykhjaq-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 15 Nov 2022 18:00:37 +0000
Received: from pps.filterd
 (iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (8.17.1.5/8.17.1.5)
 with ESMTP id 2AFGgP82010350; Tue, 15 Nov 2022 18:00:35 GMT
Received: from nam12-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam12lp2170.outbound.protection.outlook.com [104.47.59.170])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 3kt1xce5qd-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 15 Nov 2022 18:00:35 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=k+SH9Ykj1bJsprmkOiSEIpVeApn/NkXczWxctOW4b46NDsyhtnR5OVVFn0xTQD/kHvQ+WjpCI97sI0z7/Ud+POObDJC9THRowbCsMdEN8lJiaxaJF/hFjG3Q3yWn9bYHu5hB6ZlzGLma7pJbaNMAjtq9BvnxNuO7nxGePx9TXhVr1zd6SWPA5fhcs6FVPbhMZcR927qI3QK+tD3sZipAU6Hiz1oPjbiL9GW4LcNcbvdQwRQv+EDFVV5ow6KtM55Nr1TqgBkLyzAEZMTiDx7qMA7DXyOG8Y7ljVF7R0NLJRpnZRPkeAbGAYgQl7BTAwRQ6PmBwg3/a+ptkJWbjK9skg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LRgml2FGrPh+ueEf5rWaCqhKc97j8i5FSy0fYRrc7Js=;
 b=BmLrvk/rqx2ez5EmPS+djf6YzLWbeTAuS7DnYgP23B+58USDTaBvllEwlKJ4jGiOLxi/2ZhmX6ss9hcz7lXP13fJXIrgTWqeGGxKYWts7UusG3Uz64/rkE8i6mu8ZO9ndN1FCs7ddR/FJjowENjqIvJ8m0D347ElMbv6ICt7zevIA8foqhu99OGWACQDWDsTN0oKSh7ACPSpQg5ZltKUkRhRz+011vJMyosqY8ZsoF4/Dd04LgKpkwg3yXJroQml4h+92q3BZHRz9UpA4Z+x3d517Zj9lALIvs3c3TH577s6m6k/unr6p2utW86A/IaGXkb8gsdLPmIZREMTu6VH2Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=LRgml2FGrPh+ueEf5rWaCqhKc97j8i5FSy0fYRrc7Js=;
 b=mSaemoNhoZ7WFMeArZrv+iLc3KzcTH7wk6sQ5/w85WVVSY0Nini1X4GEnSbBsMXYSjXOBtcdreYoWYTVdV8NzbNNvz0/1biZdV40U5SUIUZDdv7XKo69EIa7vgfoalE7DQ6A+yf79JxKIDu4gH7dAY0ySROtSyBGhJYU+EVlWVo=
Received: from BN0PR10MB4822.namprd10.prod.outlook.com (2603:10b6:408:124::13)
 by SJ0PR10MB5583.namprd10.prod.outlook.com (2603:10b6:a03:3df::9)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.5813.17; Tue, 15 Nov
 2022 18:00:31 +0000
Received: from BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::57f4:23ef:5614:96a0]) by BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::57f4:23ef:5614:96a0%2]) with mapi id 15.20.5813.018; Tue, 15 Nov 2022
 18:00:31 +0000
Date: Tue, 15 Nov 2022 19:00:20 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Cc: 93sam@debian.org, alec.r.brown@oracle.com, alexander.burmashev@oracle.com, 
 andrew.cooper3@citrix.com, chris.coulson@canonical.com,
 darren.kenny@oracle.com, dja@axtens.net, eric.snowberg@oracle.com,
 ilya.okomin@oracle.com, jag.raman@oracle.com,
 jan.setjeeilers@oracle.com, jaredz@redhat.com, john.haxby@oracle.com,
 julian.klode@canonical.com, kanth.ghatraju@oracle.com,
 konrad.wilk@oracle.com, lidong.chen@oracle.com, mbenatto@redhat.com,
 mchang@suse.com, meissner@suse.de, mlewando@redhat.com,
 narayav1@uci.edu, nardini@google.com, nicholasbishop@google.com,
 phcoder@gmail.com, pjanda@redhat.com, pjones@redhat.com,
 rharwood@redhat.com, robert.truxal@microsoft.com,
 ross.philipson@oracle.com, roxabee@google.com, sudhakar@linux.ibm.com,
 zhangboyang.id@gmail.com
Subject: [SECURITY PATCH 00/13] Multiple GRUB2 vulnerabilities - 2022/11/15
Message-ID: <Y3PTtCjpSbg2T9LZ@tomti.i.net-space.pl>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
X-ClientProxiedBy: BE1P281CA0051.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:b10:23::9) To BN0PR10MB4822.namprd10.prod.outlook.com
 (2603:10b6:408:124::13)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN0PR10MB4822:EE_|SJ0PR10MB5583:EE_
X-MS-Office365-Filtering-Correlation-Id: 12b1c324-277c-4d52-c2da-08dac733492c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: cvKl3MCCwVF0wLT6XqhDRwTMZwpT4VqZQD3jYyyfZWgYBoDUsMzlOs4FjWHNsx8QrDRFigJjlagpxljizXhdeUGC5PM4UA0baMvOG9F90I0c7vy2YfecxrX+9f5UIrpfCG1wuZjcYOUkMgvpxXsJcg8C/pd/SCl67ae1spgXkjulT5s/2KeX+eh7TufhOgVpvEq9nHiW3+QxYDYjgSqy8i0efG3+qGOgUz+pcl4+J/vPWvmDVWlw1rragiokE/JnLs5T9KbG61hwCy7ABB3SjZuV4YeDGWa2E8HkvHxWSi19V5jflRkjF8dhb0mF7oI+NyIuiloIA09Bv+nqpjXL5jsjtSO68WguhnzoHtAWnWmn4c/q3oAgIWEvwse8ekFOglrA+9HkqO34yUiPyw3lXulqJ83J4AB5g47foOJrIJRwQei59ViCpRGbVkaSGOIaWACEMQU68b7AU1BAI0y9VXNA/jxT1rLJBq5vp3knxd5h1bNa54NJpoa6xLYGgEslfpi/vB+mI/laTP2cU4zUpAolQ5K4KjT9gtR3JqXj0HG4cIN/Lqc0v4B34BFdyhlWEGqed4s1N0jdOriMULsGnUWQtZut/nEiZE30ImnsENOigFegqHS8P4RN8c0dzOnyvXd87ligNo+nxQs032KkLEzh6tVw1vuv1Jx+GtML8YEr4ALeLXHTkMV1RWgcUvk9LNTyFVDWknrdc8cBWbvPGK9fmwLaeK2VfIaBX5ACQjxoM5nbL6+4oZG01j1ggxedl8k5mkh2xLxcPuZMOUCEcg==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN0PR10MB4822.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230022)(396003)(366004)(346002)(376002)(136003)(39860400002)(451199015)(15650500001)(2906002)(44832011)(7416002)(66946007)(66476007)(66556008)(5660300002)(8936002)(8676002)(4326008)(41300700001)(966005)(6666004)(6486002)(83380400001)(6512007)(9686003)(26005)(316002)(6916009)(186003)(478600001)(6506007)(86362001)(38100700002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?AEzt9H/uxcaTKKtD+WZ779t1ItFlBMn3til7QZqRTvg83iTmqovNd8MVKs9E?=
 =?us-ascii?Q?LWE//ltpm8Af20AaWgSd+TU9z3EYLqwniOOPxpCgF3t2A9rAfomqAwvff+m9?=
 =?us-ascii?Q?lI4An0pg7oVaF6JaPsuhJYuOJMd/+4COC+wBa1fWtYULhF4h03b1TiWTrn7k?=
 =?us-ascii?Q?PTDdUqYG+lIouosPiLn1nkccyN4xDzvXyVMY5SY+4CoZx1+CWud/I9GQIpwm?=
 =?us-ascii?Q?myyiW06+eMJiSwBoidf6BD0PpJUFpX4KDfdOJEGSAy84ncPou4KvO2KdMbkp?=
 =?us-ascii?Q?jJTHACm99S4QJWEKyNSmrh8WwFwf9TwgTLcZVNoWNXej2mtBA/CylKKLOiwd?=
 =?us-ascii?Q?5nzRx6vI5z8oCS5mzTgkg6dTkQKqWAfvWiucChTRKVbToK4tUyRAXCrS9ueX?=
 =?us-ascii?Q?yZhp+7WGhcLqhcbypugvI5ThtoeZ+aLkbztoXgu1F1zDBM8/bKBE5mnl744l?=
 =?us-ascii?Q?jY44znGblkJ78tF7yHowtqQcNv+F+JOCmsAcXW39C0HLALcXGK0CzJbTnQof?=
 =?us-ascii?Q?9/4aOg19T9lFxFNbyhotT6rMMYVNxUnpZqSbREDJwDKGFwF1ovgEOf6bkbRV?=
 =?us-ascii?Q?woxuINsLU6yw6/Fxzu3fMR2GssNf2z4PGRnAidQoJwdfBICuHc9vNxgC0fm0?=
 =?us-ascii?Q?hAgVfgH94HZ080Ls3xnFCeVik950dbJTTUTjIg3MiotUAblj11fmZHifqsbH?=
 =?us-ascii?Q?cft765C3mpSgYwzEkB0+EqatsTzyzXs1Als2sqHAWk53ORC/pc7YNRBQiBsD?=
 =?us-ascii?Q?PeGlTcBHP9L9clnPZ67TtCgyAlrYs66L2HN/+uxKTNF532ITA+osJqp/JQy4?=
 =?us-ascii?Q?9TaY2fh2Xmx8mo8MQdxFahbbUMnyXQe7f/+t+k8F7u99zlG1D9jWUJrkOWcM?=
 =?us-ascii?Q?24lR3mdj9aE5gOIrf4hKdrnG8Gdn38aCw8WhB6EyYjAcdLLa6DXzPXimLEyw?=
 =?us-ascii?Q?SX6ow0iuB/TiLPonva8KVTBGwuY8vv5dOsJg23ZDTGhEKFJBjLqc1o9XM68T?=
 =?us-ascii?Q?w2i5OtCOLUO16nAf9POiZFMI4lAleJ3GxMHYANHndzk/oUQWUplnEFcMlRqi?=
 =?us-ascii?Q?K9pxauWFOWQfkgy/oXr0tqv9oMiYJYEK0C8XooX1GYuVNAnb2I+cJZEa8Baz?=
 =?us-ascii?Q?GQJgU9h/EnIXA8B79idTOKhxyPNlHQNxM749TXFPtsbHlUIuS9KmSx7iA7Ko?=
 =?us-ascii?Q?KSPsAVEnZHSb1601a3tBOZ/TfQP/vuf/VzTy8OFNd2BT5Cq/4cI7FCPnbQl/?=
 =?us-ascii?Q?kxmlPrau5Xkui69vPx3Z3OMn2ofprwSdeXMzs79NDmrkuZIeW6XPQCivx1Rb?=
 =?us-ascii?Q?4bQBOOmoI3hSr4l8+fKz309dO9INPCLMTRDCUbfW9frqtFtGeNUshPuV5LlZ?=
 =?us-ascii?Q?14rBOuh9FnxJbUCzeuGOaUlbuI5ASEfe0l1+hh+ETMduZB5MTYbBDQpHTYGg?=
 =?us-ascii?Q?5UcPpbp0tu9IQV5ezZG62ZcNebZjFBS4ZPSjpQGqU18RRPwRr9krX96pTd+h?=
 =?us-ascii?Q?UqKbRRnMbYt9iVoVsFnOeMxr0+cAMxEGtcG79REK50C/lwIJCWVXZ+q7pf0z?=
 =?us-ascii?Q?ikLvD8iXAy62/bP9qrXpWTR63wMkX2eqT3wvEz3o?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: =?us-ascii?Q?bD7aQn4Xi4FDM/YUolD10FD9SndpZINCSy5cRKfeS1JXh7Evh4l4mhVrMFOi?=
 =?us-ascii?Q?XzeOis4ptkMF4dLTOx1bNEtVjX3ugAZ1qVRRrnP9S7wWS9sA8LxjFD7KASuj?=
 =?us-ascii?Q?rDIAg8K7ZTiNkVJOWzdja2v6sHG85pk+ubLYCex0GA8QAyEJXtLy0bcjqY3J?=
 =?us-ascii?Q?XJ7HK6Z34jfbkkDDe2cTHBDSfwBO41Y0LCJB1c4coEohbIeFq1ZOPNt4cyFN?=
 =?us-ascii?Q?8cxABGKuMir5VRCza1EU0K02vujxqeV8tb071kao80vIjXjNEnx0ALMVHKy4?=
 =?us-ascii?Q?RX7TwJOhAFVUrexAZQ15kTguf6EI6RLGTttd28SGzvUbCPh5cc1Y7dagHWl6?=
 =?us-ascii?Q?3+T4BXxK/U57dquDolHJLHSIB1hYLebrD+OebW50noGdafUYFQ0q+xuXlZQN?=
 =?us-ascii?Q?Kun7KgBo6waG15kw4ZTk8EsUQ/z7zlovYoN5MZ1NIyfgyQerj1Z1zBJ+P5sx?=
 =?us-ascii?Q?bqcnUk2MWlJ5a3qOWd1P142r6cB3LZfdLHca01i0+4bZo95zkhjfB+w25DtF?=
 =?us-ascii?Q?JTJV7/kdwBEylG8AF/tuie3Xp8hOHKvp0KKUZQn77/S+EOmhdP+fBvsD111z?=
 =?us-ascii?Q?g5o391XAAKEpZn6sxzopS51uVGxGajxWNwMiJnhbSFp81AMEUVsQUS/h0b7X?=
 =?us-ascii?Q?32KZezvSpb9Q4XLIvhT/t2pMTl3gyUHhNOTfRAGmFSnhxqnz3LJQw8EQultB?=
 =?us-ascii?Q?fQQfJoPnmUAAZMjkIYvHuZbay+e7ROpvK1fx6b94xYmmPTGTcWi+7XdzolKb?=
 =?us-ascii?Q?VuX0W1HlCl6O18nxegCvrntSQNja/8KvBw0iOQvP1hG3bHkKkK2IMZ781m11?=
 =?us-ascii?Q?96sar00dUey3T0O+mvKpmZ1itjir3RAiUSF5bOkpgZroXhkWs59M5Z/w9UPI?=
 =?us-ascii?Q?2PUcKT0bBI6Wul84KQty5AcDgpnBL3u5e22D0LC5oJKDAz5TW5nDpK9XU1QV?=
 =?us-ascii?Q?yZqtuIwV4TmRumN6aBTKrRnC7NeGUvtl8OnTm7Up7SN1N/nrVfJH0M5Vw8Y6?=
 =?us-ascii?Q?ngj54Ci9luTl27wh4Qs8+GLRsLr1SqAhITHZTrrB61u1SxuQk1LI+N7sdKNU?=
 =?us-ascii?Q?2ACZuU4hB53V+Aa+sjOmaRoalOnHCFHaHbgx0AwW5LaYKs/I42EtGpbIDNwu?=
 =?us-ascii?Q?qx7piI09owqftHuBczZ4QhZudxekG6nsTi+THyKB8hdRbHUEVrjN67P4D25I?=
 =?us-ascii?Q?UmE3UKkpFH7rqSmqkEzlWuoAKecL+c9HI/gPoJ5Aepq9AZvDi50d8HCrpKcR?=
 =?us-ascii?Q?YRBFUF0WXL9rOMBThWCQZsfTN176Yi/fO4CRTGtC4BXehZz4ICvgrzkckyZn?=
 =?us-ascii?Q?9RH9yFlbWI7SVFRWtZ4hsJuic90hHZXZn5scdRKk6aRSihBdT9ujmTaJZ6rz?=
 =?us-ascii?Q?YVYgypo=3D?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 12b1c324-277c-4d52-c2da-08dac733492c
X-MS-Exchange-CrossTenant-AuthSource: BN0PR10MB4822.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Nov 2022 18:00:31.3150 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: QHOd+QZNX2r0ncqAVaohBr3WUj2f4kA+Ec0x4FYnmFJY4HzSY2Qf6WJXs3r8W55sKac5EO9PV+/DXDrVMoksvA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR10MB5583
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.219,Aquarius:18.0.895,Hydra:6.0.545,FMLib:17.11.122.1
 definitions=2022-11-15_08,2022-11-15_03,2022-06-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxlogscore=999
 bulkscore=0 mlxscore=0
 phishscore=0 suspectscore=0 spamscore=0 adultscore=0 malwarescore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2210170000
 definitions=main-2211150122
X-Proofpoint-GUID: gdyQOZ70XkI9S3U6CKddgjijXKp2mxCe
X-Proofpoint-ORIG-GUID: gdyQOZ70XkI9S3U6CKddgjijXKp2mxCe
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
X-List-Received-Date: Tue, 15 Nov 2022 18:01:23 -0000

Hi all,

This patch set contains a bundle of fixes for various security flaws discovered
in the GRUB2 font code during last few months. The most severe ones, i.e. potentially
exploitable, have CVEs assigned and are listed at the end of this email.

Details of exactly what needs updating will be provided by the respective
distros and vendors when updates become available. Here [1] we are listing at
least some links to the messaging known at the time of this posting.

Full mitigation against all CVEs will require updated shim with latest SBAT
(Secure Boot Advanced Targeting) [2] data provided by distros and vendors.
This time UEFI revocation list (dbx) will not be used and revocation of broken
artifacts will be done with SBAT only. For information on how to apply the
latest SBAT revocations, please see mokutil(1). Vendor shims may explicitly
permit known older boot artifacts to boot.

Updated GRUB2, shim and other boot artifacts from all the affected vendors will
be made available when the embargo lifts or some time thereafter.

I am posting all the GRUB2 upstream patches which fix all security bugs found
and reported up until now. Major Linux distros carry or will carry soon one
form or another of these patches. Now all the GRUB2 upstream patches are in
the GRUB2 git repository [3] too.

I would like to thank, in alphabetical order, the following people who were working
really hard on the GRUB, shim and other things related to these issues:
  - Alexander Burmashev (Oracle),
  - Chris Coulson (Canonical),
  - D. Jared Dominguez (Red Hat),
  - Daniel Axtens,
  - Eric Snowberg (Oracle),
  - Ilya Okomin (Oracle),
  - Jan Setje-Eilers (Oracle),
  - Julian Andres Klode (Canonical),
  - Marco A Benatto (Red Hat),
  - Marta Lewandowska (Red Hat),
  - Peter Jones (Red Hat),
  - Robbie Harwood (Red Hat),
  - Steve McIntyre (Debian),
  - Zhang Boyang.

We would not be able to succeed without all your hard work.

It was very big pleasure to work with you all.

Thank you!

Daniel

[1] Red Hat: https://access.redhat.com/security/security-updates/#/

[2] https://github.com/rhboot/shim/blob/main/SBAT.md

[3] https://git.savannah.gnu.org/gitweb/?p=grub.git
    https://git.savannah.gnu.org/git/grub.git

*******************************************************************************

CVE-2022-2601 grub2: A buffer overflow in grub_font_construct_glyph() can lead to out-of-bound write and possible secure boot by-pass
6.4/CVSS:3.1/AV:L/AC:H/PR:H/UI:N/S:U/C:H/I:H/A:H

A buffer overflow was found in grub_font_construct_glyph(). A malicious crafted
pf2 font can lead to an overflow when calculating the max_glyph_size value,
allocating a smaller than needed buffer for the glyph, this further leads to
a buffer overflow and a heap based out-of-bounds write. An attacker may use this
vulnerability to circumvent the secure boot mechanism.

Reported-by: Zhang Boyang

*******************************************************************************

CVE-2022-3775 grub2: Heap based out-of-bounds write when redering certain unicode sequences
6.3/CVSS:3.1/AV:L/AC:H/PR:L/UI:N/S:U/C:N/I:H/A:H

When rendering certain unicode sequences, GRUB2's font code doesn't properly
validate if the informed glyph's width and height is constrained within bitmap
size. As consequence an attacker can craft an input which will lead to
a out-of-bounds write into GRUB2's heap, leading to memory corruption and
availability issues. Although complex, arbitrary code execution could not
be discarded.

Reported-by: Zhang Boyang

*******************************************************************************

 grub-core/font/font.c       | 163 ++++++++++++++++++++++++++------------------
 grub-core/kern/efi/sb.c     |   1 -
 grub-core/kern/lockdown.c   |   1 +
 grub-core/normal/charset.c  |   3 +
 grub-core/video/fb/fbutil.c |   4 +-
 include/grub/bitmap.h       |  18 +++++
 include/grub/fbutil.h       |  13 ++--
 include/grub/safemath.h     |   2 +
 include/grub/unicode.h      |   2 +
 9 files changed, 133 insertions(+), 74 deletions(-)

Zhang Boyang (13):
      font: Reject glyphs exceeds font->max_glyph_width or font->max_glyph_height
      font: Fix size overflow in grub_font_get_glyph_internal()
      font: Fix several integer overflows in grub_font_construct_glyph()
      font: Remove grub_font_dup_glyph()
      font: Fix integer overflow in ensure_comb_space()
      font: Fix integer overflow in BMP index
      font: Fix integer underflow in binary search of char index
      kern/efi/sb: Enforce verification of font files
      fbutil: Fix integer overflow
      font: Fix an integer underflow in blit_comb()
      font: Harden grub_font_blit_glyph() and grub_font_blit_glyph_mirror()
      font: Assign null_font to glyphs in ascii_font_glyph[]
      normal/charset: Fix an integer overflow in grub_unicode_aglomerate_comb()

