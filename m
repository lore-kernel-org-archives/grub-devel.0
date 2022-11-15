Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1ov0Gr-0001hX-D3
	for mharc-grub-devel@gnu.org; Tue, 15 Nov 2022 13:02:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1ov0G4-0001M4-92
 for grub-devel@gnu.org; Tue, 15 Nov 2022 13:02:04 -0500
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1ov0G1-0007Sn-19
 for grub-devel@gnu.org; Tue, 15 Nov 2022 13:02:04 -0500
Received: from pps.filterd (m0246629.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 2AFHvR75008985
 for <grub-devel@gnu.org>; Tue, 15 Nov 2022 18:01:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2022-7-12;
 bh=MmcTNh/Luf3PCdz/TDakQ07pyOCpZhu+tJ3bNvq14hY=;
 b=EpAY5v6zXHImOh+lwbeMO0unWeo92bM6veuZeLIMdZ14ouAPsmJD/morsts8+PRDBTWw
 sqWzzGLOBsMpQTMGCb6JJd4ndLBMZfMX5F4PFD/1DM5mKmJ8SnvMBakArQil9QWjqMue
 9+bd1gEoMExYUo88QcRIjxVlJXmiQy3+z9xvywwUUGqvPq4v2SyVa0gidviMjAnbFl0z
 dxha0XjAImoGaU7T5k7zhfXinUV0qBhQtGz1EtTmGC0SEGANH7MQJoScq+ZQN27UWRjL
 h/+oN5S7vprF0/agDXCvDTaI7Kg5yzM7mOyjG0IK3v81kfOJsRZWg1AS+gSBdK5B+dX/ VQ== 
Received: from iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta03.appoci.oracle.com [130.35.103.27])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3kv3jsj9sr-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 15 Nov 2022 18:01:59 +0000
Received: from pps.filterd
 (iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (8.17.1.5/8.17.1.5)
 with ESMTP id 2AFHrPD8004843
 for <grub-devel@gnu.org>; Tue, 15 Nov 2022 18:01:57 GMT
Received: from nam12-bn8-obe.outbound.protection.outlook.com
 (mail-bn8nam12lp2170.outbound.protection.outlook.com [104.47.55.170])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 3ku3k6xjbn-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 15 Nov 2022 18:01:56 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=gw9v37Au/+F0Ulysn/gfnYdp/uUcpgG5GNuSiIiT1svL0kh8A5P6yqZ/vEKo00sqljtydAwbXErZVg2iJoQsEXa9qG787JnZl9ma1Tx6YeKAFC9b6hN02JnAtnPcTRbswFA0yXydsIe7b9sKBVrXEf8IDkfynNnQD/953lxjBN+WMJr5bKXyBN738pjAya3SDCFJxNclXYbv3TxAB4VwfBwHuFyddHBqjz3TiYgm41/v+cD6GY5EF4MNTvbX+l8KVq3STpXDodnyIuMe0vCXXNcq5jFD5QFNZzovV0q5LHCBqOB7tlkerSxNDAGpRpZ0tZN4agZLNqTajKxnI1xAgw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=MmcTNh/Luf3PCdz/TDakQ07pyOCpZhu+tJ3bNvq14hY=;
 b=GkJ7jHAhez0hKcH66Bfa22W3efRNVo+LjX8aJAvfZcLWcQbII10mPcYm15DjUJWAN0IrJk0BKlZnVEh694xS8TLhbFVZ3O8Uw9Y0hkBy+7jZRnvA4HYdi+6C189W6vExTxh5L/FRFX4K1Qo2lNXoSc6ln+SVjF2o9zRsORNGSy9WGhtLgQ9BTzCp8E7j8YdBOpGAlwstGkuo04HhLoqXdTISLWfQqRk9vA38wMnGkjYw15YPgilEVhX3VcUv1783eq04YlPGTmOCeSeSrq8fvnUqpjX8iXkA8N5a1zXw5K+y8nFbbDkyCRzRAYA57EPtdpv9GJeWMeJXeTb6736M3A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=MmcTNh/Luf3PCdz/TDakQ07pyOCpZhu+tJ3bNvq14hY=;
 b=CQ94ceguJ5J8H1Au9gJh7xxq+/wZqlYhE/8gesunaaqsiFMCD23x3KcjyODnJAEj0dhpD369ozXZEFoMQWe45XmsEC/46iNdecQ4tF4PI9Tm1q/MF3VTWXSz80fLjg8TGCaNweTBMVzl3QidBebmP/xuOzFQ2Zx44P/WRKrn4Zg=
Received: from BN0PR10MB4822.namprd10.prod.outlook.com (2603:10b6:408:124::13)
 by PH0PR10MB4711.namprd10.prod.outlook.com (2603:10b6:510:3c::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.5813.17; Tue, 15 Nov
 2022 18:01:55 +0000
Received: from BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::57f4:23ef:5614:96a0]) by BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::57f4:23ef:5614:96a0%2]) with mapi id 15.20.5813.018; Tue, 15 Nov 2022
 18:01:55 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 11/13] font: Harden grub_font_blit_glyph() and
 grub_font_blit_glyph_mirror()
Date: Tue, 15 Nov 2022 19:01:08 +0100
Message-Id: <20221115180110.26303-11-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <Y3PTtCjpSbg2T9LZ@tomti.i.net-space.pl>
References: <Y3PTtCjpSbg2T9LZ@tomti.i.net-space.pl>
Content-Type: text/plain
X-ClientProxiedBy: BEXP281CA0012.DEUP281.PROD.OUTLOOK.COM (2603:10a6:b10::22)
 To BN0PR10MB4822.namprd10.prod.outlook.com
 (2603:10b6:408:124::13)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN0PR10MB4822:EE_|PH0PR10MB4711:EE_
X-MS-Office365-Filtering-Correlation-Id: c1c17bf3-9d16-4932-3f47-08dac7337b5d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: XQlvWmy38BLDi7n0erBQQD+J1nUCis2Xk4a1jt5W2fyzvszaiwdxqPrhk1vR76i69X2q9DkUZYhq5X4YScV1RkhROz+OI4PYd56D9NEvf5fR3E4o+VlC9VTw7VuqsW5TNAd7aZHYu6fVlDGGtP82NI2yR0DuQ949mQOGPm12PVwXz39XYB7ZxO8heUrY6PhXObYuSM35ZRCAtTGZfYpL5/GkGSheup0bc8KD/yID5AUJrTgpKcJhJqLk+ExCisHD33KcOaV4lXgRQ/AEEvl1aeg2Dpo9TYrkAdBNoy28pX2eLruBWpnxK4uPa3OqBBqibC5jflN5rid/aDGDKiJvTmsKKY9GHP+zNRUKhXFlhDAWHOnOEk+gUvlQfdmPneRW+1DqNq93CrGSJ9qIHSswioSuTIogjeHD5uTYCydd0PCsa+T4BZ+qwGzHy2+il4rFsFMVC6hajIjkSCPjvrKhVOKjyeKNMde05nT1N3g9umKZ2Bj1tRIG2GRwJB0XZBGWK81aTRejOElSLqS9zYcDRWkWrweMKN9WW3PmRWlrwat8sccPRAUre5BIB+3BaU/vC2qdg7BdF3Zvxrb4mrLYyR+TglGoHuH3DCHzT6Fxc8HNmbtq5xZEipy+OcqGPFGCCTrzeLDJvMlxiNPLGQbAv6HwJ1qTLwC5SvO4cHDkgRAwRo5rUuGDoN8TPw0y8f2vUAsTg5+lHtKFXkWBsKu2gA==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN0PR10MB4822.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230022)(366004)(376002)(39860400002)(396003)(136003)(346002)(451199015)(36756003)(66556008)(5660300002)(38100700002)(86362001)(2906002)(44832011)(186003)(15650500001)(1076003)(66476007)(41300700001)(6506007)(8676002)(66946007)(6916009)(316002)(8936002)(2616005)(6486002)(26005)(83380400001)(6666004)(478600001)(6512007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?Iqtk9L1+uIBtLjTPRI6eubkkq2I8e6Wxlq5rWNeETdsKj+1jyIdoBc5AXVDw?=
 =?us-ascii?Q?abNgmXLoJqVVmw1BquhREu+lbd0ZVNv3k9JpVLyaF/U7sUiQIvbDYhKalEIS?=
 =?us-ascii?Q?KQ7/fzcoSEAveZmpA+4UTPv2RnsabpCbJJd79Fie1wVF9wUPhQ+gi35lavBm?=
 =?us-ascii?Q?iMg6ZZVrB3STbNPfRQ9HEDJ9gobtYwNOW3zi6pLE0hR3CRNi8oNAAsOFcnR5?=
 =?us-ascii?Q?g47BroZX4isN6SzxKVEyFX4v2/RmZiyKDOwHJ6l/pAwHao/2KZ0PK3p6B8yi?=
 =?us-ascii?Q?yFBbV3mMPei1foPxVLsJr9ap+dhbb0Pja2/SP66DXcyU7KzSwy5S8srgmpn3?=
 =?us-ascii?Q?1Qbfd2ugOu1R3ocAhJPJrL2UvtZqO50y8W6yDVW9nE4DXD/lDW3iuMLsbG6L?=
 =?us-ascii?Q?CSYZRnE5yTMr9KKHuIrR0MUjAOJuXSeOsLCWvizqG6oDHry0WvB7eHCUGBx1?=
 =?us-ascii?Q?99OE5D1p2GV2JMOfcrMXyZHScLb1CkG5uywafFawKoaMkmaTnA2s9cchcycX?=
 =?us-ascii?Q?Ba3N8UQLOdLOn1Pgh1NF//7n/pP4KemUlYDFo0vwIJAPIyF9uy9fmSbV8Z1M?=
 =?us-ascii?Q?DDEyU4qhEG5zc6uDtJEqUiBidEp7ChWNsQhgXIhJyqxqwK653qcXh5eJ1qJ+?=
 =?us-ascii?Q?pTJPgCAIB0UZum8+QoERsDs6VSm+2+YfoYoebmyBhsOItgvQIb6E3BBs1sAE?=
 =?us-ascii?Q?GrzhJ71DT/rvIbRvQIlwGlHEpaKzIKhL7Rd7n0c8Fg/PenTQtBFaESf56xJl?=
 =?us-ascii?Q?dbBmSk+oYmLCq9mkAIIYPd/e5RE6GGLfCGaE9IX2wjTBFbR0Tqp9tk2IB8/N?=
 =?us-ascii?Q?Y08SbdxjPND4wiyl5JtrsRFb6fYiTZH4XPJNdQJyYzSQjuq+oJc1PZW3S/aF?=
 =?us-ascii?Q?a6bC9DQkFd+RV44H9hRMZyOM9p9K2GuZwPFNfTEUXQ3ytbaS7SlTe3sZsVSO?=
 =?us-ascii?Q?WkkX3yKYHBRwfmk19vNM0r9XMAW8PGhyYvIKVQQD/vDx9JcPJC1gS6VzqJIZ?=
 =?us-ascii?Q?h+0m1cL/U4+cKyT5t/LTfmmxU7+atshutrRzxHy/54q503jErjCBJoxL4469?=
 =?us-ascii?Q?mto1nAZnkFYiHZ+5YIR1jTf9v9fQpgevtvD9vLJw0vAMBj3P3ijm+e7spDDS?=
 =?us-ascii?Q?wNNNVBanNsAUyZ3pEUwudhOwJNar+wvhEgTmGUxLQH13Ve6dgTmvt2cYDZKj?=
 =?us-ascii?Q?V50TC0cPuPf0WNtdgbddmkKWxJkpQmszhIgON6My48Bz48SF90Moh+W+iXUd?=
 =?us-ascii?Q?7fYMErAIqizo2b2i5jn1mKI2uKSl5+WMNgFBsf7I+bFQwjwzVS8EoIPqsBfE?=
 =?us-ascii?Q?7EhhjWaMZq2qexvq5+jlz6FuxC/1h9TBrG598WRgoPcF1NW5R0c2k8fGqhDB?=
 =?us-ascii?Q?zoVfUfkNxzx9GtGsn8S959utrtJFmQfGW4wdVIbOnvtOFUViP7zXbwJXJ5W6?=
 =?us-ascii?Q?fGSScpmJIvNzTsff/5Ig5Mdyiv+11h83IgASGp6FCpjklCZBBHpseINH5tWJ?=
 =?us-ascii?Q?URN5QBlOhBg9yFVM78+03mg8OemRuRD5LK7wPlTGMLfARqtWpZedQ6GxOJYR?=
 =?us-ascii?Q?u5BC++U+IIotWeGT9U16RxG1uifawoikO4rPMN+P?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: FpEsleXf15o8QfXydRlspzz2ZA+4+4xMcTHoI8QSTss0g+2agpCCb4ev9OlxHkDGd7KTsrP2pudi1OO34mG78CXQB8Ye1XDaIPYsRFRcqwZ99va7Jh4KWPYiWTzTkfTjUbWplyIOWjwy16dWDZ03Gc9Tt71F7nl4y9gXDhtaImOb41iWeVc/w9tNocOH2INtTZt+lT2sprPmE1OPfjjcfUroxVDMJ+Z1t1qjHp7EC0Kfy+I6PyeRDRPxSBEfjbdihnCol68hXaZlKQi5uKYQHR+D96DXtkJOPJNcjvcWdNIPeJlvkPFR7jNDEsP35ExUFP8P3i9swUfnWEYnwVenc5aElrd2X9Y2BLxN1rlHmyEMe7kuzaK8SBrONhUAchAfFIGQLcKN7ec1IugC9iJatNW4R49tMU/ZxX5MwheKVaRhgRKTdvwdyVJtOmLZD+I7SexC96xzCxVzWy0uJZUPpnOUtnVf4LLLhxyqghqynQdnwB23EAnbsnfS/nfqqV23GAhaAE23D/5cEDpjxQlkyAPz6jlF9dwPB7qBX8jovEy2rnVD0nmT8ouUbwCgj6PBV5sQH7QACeVv89v60gKhoqtT+bn7pOJKhVSw7kjh0LTVyYR6H8xrVxZ4tOrxAyPvn/+MEZ+sX9/mzLsAy8OAGzq61fgGTcKmWoW3clZk07GxJbyvw/LOG8ShoM8ejiVxZEEhiC9Ytpi1YixzYEIopzkEF4hlk36cUygvxKdZC+aakoNR80oIZCeA1IYkeNEL
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c1c17bf3-9d16-4932-3f47-08dac7337b5d
X-MS-Exchange-CrossTenant-AuthSource: BN0PR10MB4822.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Nov 2022 18:01:55.5033 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: c/8djh2zZWM1Jj5+GKVhUBohWs7I5AIdfrrykpuCTGcW4Vlwlu3yJCJYd/jSyRnT8qXrrsJa/8LpOkU1xZsCfQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR10MB4711
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.219,Aquarius:18.0.895,Hydra:6.0.545,FMLib:17.11.122.1
 definitions=2022-11-15_08,2022-11-15_03,2022-06-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 bulkscore=0
 mlxscore=0 adultscore=0
 phishscore=0 malwarescore=0 suspectscore=0 mlxlogscore=999 spamscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2210170000
 definitions=main-2211150122
X-Proofpoint-ORIG-GUID: jLsfk6rYstTBRCoppUBzkxbQRPJrhxO5
X-Proofpoint-GUID: jLsfk6rYstTBRCoppUBzkxbQRPJrhxO5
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
X-List-Received-Date: Tue, 15 Nov 2022 18:02:05 -0000

From: Zhang Boyang <zhangboyang.id@gmail.com>

As a mitigation and hardening measure add sanity checks to
grub_font_blit_glyph() and grub_font_blit_glyph_mirror(). This patch
makes these two functions do nothing if target blitting area isn't fully
contained in target bitmap. Therefore, if complex calculations in caller
overflows and malicious coordinates are given, we are still safe because
any coordinates which result in out-of-bound-write are rejected. However,
this patch only checks for invalid coordinates, and doesn't provide any
protection against invalid source glyph or destination glyph, e.g.
mismatch between glyph size and buffer size.

This hardening measure is designed to mitigate possible overflows in
blit_comb(). If overflow occurs, it may return invalid bounding box
during dry run and call grub_font_blit_glyph() with malicious
coordinates during actual blitting. However, we are still safe because
the scratch glyph itself is valid, although its size makes no sense, and
any invalid coordinates are rejected.

It would be better to call grub_fatal() if illegal parameter is detected.
However, doing this may end up in a dangerous recursion because grub_fatal()
would print messages to the screen and we are in the progress of drawing
characters on the screen.

Reported-by: Daniel Axtens <dja@axtens.net>
Signed-off-by: Zhang Boyang <zhangboyang.id@gmail.com>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/font/font.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/grub-core/font/font.c b/grub-core/font/font.c
index 3d3d803e8..cf15dc2f9 100644
--- a/grub-core/font/font.c
+++ b/grub-core/font/font.c
@@ -1069,8 +1069,15 @@ static void
 grub_font_blit_glyph (struct grub_font_glyph *target,
 		      struct grub_font_glyph *src, unsigned dx, unsigned dy)
 {
+  grub_uint16_t max_x, max_y;
   unsigned src_bit, tgt_bit, src_byte, tgt_byte;
   unsigned i, j;
+
+  /* Harden against out-of-bound writes. */
+  if ((grub_add (dx, src->width, &max_x) || max_x > target->width) ||
+      (grub_add (dy, src->height, &max_y) || max_y > target->height))
+    return;
+
   for (i = 0; i < src->height; i++)
     {
       src_bit = (src->width * i) % 8;
@@ -1102,9 +1109,16 @@ grub_font_blit_glyph_mirror (struct grub_font_glyph *target,
 			     struct grub_font_glyph *src,
 			     unsigned dx, unsigned dy)
 {
+  grub_uint16_t max_x, max_y;
   unsigned tgt_bit, src_byte, tgt_byte;
   signed src_bit;
   unsigned i, j;
+
+  /* Harden against out-of-bound writes. */
+  if ((grub_add (dx, src->width, &max_x) || max_x > target->width) ||
+      (grub_add (dy, src->height, &max_y) || max_y > target->height))
+    return;
+
   for (i = 0; i < src->height; i++)
     {
       src_bit = (src->width * i + src->width - 1) % 8;
-- 
2.11.0


