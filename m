Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lH9Mc-0002HL-RM
	for mharc-grub-devel@gnu.org; Tue, 02 Mar 2021 13:03:18 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:33124)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9Ma-0002CN-VR
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:03:17 -0500
Received: from userp2120.oracle.com ([156.151.31.85]:40694)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9MY-0008PM-Rs
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:03:16 -0500
Received: from pps.filterd (userp2120.oracle.com [127.0.0.1])
 by userp2120.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122HxJ14188170
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:03:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2020-01-29;
 bh=Q4wOqfV254qj3aYmrEiCq0q4o2GCwFtdNkRyypuRA0A=;
 b=O7vmQngknoAPQS8YPqnV33+sqG5ae1QpiXnepgAuGEADIAKY7FwQjtJHNVk3/fOKsrGY
 GqoO0dFeYENKcfXtdEbvqmtf7C8t9N4Lxlbz3tVoqHRVfdGVpzyEuaESXOK3covskF1x
 awHYnhs+5iIHYOAInJG3ds6ir+g1WgSBNRW93Ro5JqsZ5za3H4an9vF5QSgd0IANYfrs
 2kkM1ukwRWTSt+aUnKPObnZxJrwehVmT3VsLWv9xPxFX2UdvnsXAqArGOL/vPY6qrE7M
 PTHqkwwSz/4ZtKo64uQFo0ifW7xU7LHo1bU+ufsUJ5joJhINwpBLvJMlmDR1OOlFfx8V OQ== 
Received: from aserp3030.oracle.com (aserp3030.oracle.com [141.146.126.71])
 by userp2120.oracle.com with ESMTP id 36yeqn0jt2-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:03:13 +0000
Received: from pps.filterd (aserp3030.oracle.com [127.0.0.1])
 by aserp3030.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I13DP135214
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:03:12 GMT
Received: from nam10-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam10lp2107.outbound.protection.outlook.com [104.47.58.107])
 by aserp3030.oracle.com with ESMTP id 36yynpgna0-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:03:12 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=cFzypBU0w8u7XDIJnzOwpfJUerbasrPkNZV5giKaInuhr8PYp6YTGVCyfNCQd46Mnq+2cuwQ9Zr0i0x0katFEnbxCCHFj+1QoeR2EYyf1cu2noBDbveLrMxOl8r9T2H2b1C+6raKRyyTjZTkcKDwGPNEp4G2DtAWhcsGF4Wx9vO1d07eVgk9+dDuFEBOqY67PaQ3/6yAdzYXLgMk8eS5FPu9TNg8YD/EbLEbKzmCYdMIME9q/G0aChCw03eaVmykzXa5oLKp3MXpv1cpKOGaYm2hhpQH02OPB2W1oqZJ7EVF/8xddKcewL4GCpGhjYqsQHgPQVQtz7WL+DYqUeaZFg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Q4wOqfV254qj3aYmrEiCq0q4o2GCwFtdNkRyypuRA0A=;
 b=Tco3fjsmnTZ4SmYhG4aAD6S53Wg6wg8/titmNt/fW3mv8NNxC7f9dZAFcjQIeaMODhbIiRer50YiOt5y0WN+6b5qXse8aHpd8m2rJfQEzNjCU/msOQqG4cQA30vj2TXsgbqiY2h7VW5rOgXI+OOGGhjzl3Hsuq9IzXSV6Q7J7ny3NzUl4KBZsDLRpxVFnDW9jwL9fs5JmNmfqFqb0VSzG6p2ItfzijqiPLILy1M/AiCClkap9ZVPWfTIlH5OTJXGBbQAXJd8yK/ddty1Uy2Za1tjt7cQJdAFB0ewX87Ma/vG3jz5ZaHpkjWI2EQa4gjt/acbrC3F1D5e18SzTfyvJg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Q4wOqfV254qj3aYmrEiCq0q4o2GCwFtdNkRyypuRA0A=;
 b=CLL0O6QgX8MV9z1QzWOQX7SYNWxiFfjqNlgOQA0mX3rszMDZkrMHkYFPJQm3sF6JynpJ3X83VRCbhkIqJPmUmKx/j4krDTB2d+wuHJ+Oz34fAixPkbK9cTkzaHK8/pMVzKNnM9DgFR0S9wH5kvRR/d/Z+9PCR85z1lzQEmEZYqI=
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN6PR10MB1380.namprd10.prod.outlook.com
 (2603:10b6:404:45::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3890.19; Tue, 2 Mar
 2021 18:03:10 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5%3]) with mapi id 15.20.3890.028; Tue, 2 Mar 2021
 18:03:10 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 034/117] disk/cryptodisk: Fix potential integer
 overflow
Date: Tue,  2 Mar 2021 19:00:41 +0100
Message-Id: <20210302180204.23887-34-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <20210302180056.zq4bk2w2cuqhbvx3@tomti.i.net-space.pl>
References: <20210302180056.zq4bk2w2cuqhbvx3@tomti.i.net-space.pl>
Content-Type: text/plain
X-Originating-IP: [84.10.22.86]
X-ClientProxiedBy: AM6PR0502CA0048.eurprd05.prod.outlook.com
 (2603:10a6:20b:56::25) To BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38)
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
Received: from tomti.i.net-space.pl (84.10.22.86) by
 AM6PR0502CA0048.eurprd05.prod.outlook.com (2603:10a6:20b:56::25) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3912.17 via Frontend
 Transport; Tue, 2 Mar 2021 18:03:07 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 3d1dabba-0343-4351-ec38-08d8dda56f0e
X-MS-TrafficTypeDiagnostic: BN6PR10MB1380:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN6PR10MB1380BF771971D4E422759938E3999@BN6PR10MB1380.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:1265;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: tIx8hHMFWvAy1YvnGQSihmLxlhUBSCsoqcKLLWgBrOz5E9KZTbmNW5HFFYZSttEo8hdMQ7jbGR06xDBTYkK2D5OdMsHw5g2JAi5I0q2YP7iGijk+pb3pkLkH4QEsrNjzNQkQXWk8KwTcciAf0nEtCF2yNtFxW5pe/OkSxe7QYe6ByecJClBUDTdaSJDqkEM9aQCdEVcr8UcWnL6MjG0mVqgz6CREPZgiU9xczdWydCsWPMYfFUWZqGHZRDXVNtpGlo12ubvKcVrvj1NRbFuksF25VbDa63lgEQTRaNs/h6mE8b6rP24HGg+7OOcgQZki2nmEAwIafqTb681VA4nGIPyNRyTZPIpJaE5fnXIbAmSWPHYrQx1as6FuxbKqKuO6NaST8V3AKqMpZVwgl0Ht8ntulba5+CTKrbL3RB5ZS+q0dFxZZjDwOaIZOxsEX9+BEESwpbpbAbazaMI2k6DQ4bhljxuujAJcGwYExOdhuR2V2N3V/2cbXM9K+Qfjdp6CfPScBP9xq3Jt/GkjOi4Rng==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(346002)(396003)(376002)(136003)(39860400002)(366004)(956004)(6486002)(6666004)(2616005)(16526019)(86362001)(6512007)(186003)(83380400001)(6506007)(26005)(52116002)(44832011)(478600001)(6916009)(316002)(8676002)(66946007)(36756003)(1076003)(5660300002)(66556008)(66476007)(8936002)(2906002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?KSou+oqBghq+ZEn+21P8/VfFcvzhN0O+8GnkjYzFijXAgv4XZwns1kG0p95i?=
 =?us-ascii?Q?RNwLN9ynPamK9jPTk0wquCTlfg6Fsm2jtbGYyNR5yJIXHcng9FhZ1m9ODQbH?=
 =?us-ascii?Q?BKE9xVKoALh7xYxpayAf8dkYM3AEyi7bvEqnfqKP+h/b2GiyF+RN4YTcQ3MY?=
 =?us-ascii?Q?CUEcWZtuXQ2jo1cEkMZtzDT0mkojrih7uHYtjcT17h9hXCMw7EjW1Z3NrShP?=
 =?us-ascii?Q?D5K38xcuLbEvJEcEgtcChtI530UO+VwgX7c1kg0/EqA6C/QRjNCWjHoq3Yl+?=
 =?us-ascii?Q?TX/0egwD+VWYcH3vhKVZKzODv/3Zix+J/GKlqgHiS0mECjjLUNn9uCW59rmz?=
 =?us-ascii?Q?RxMm6ADgR7h10ftZKlZuL9OziBlNc5O1/ZwhmGWW6ZEuuwzpik+h0DFkoPhW?=
 =?us-ascii?Q?9gXoSs73mrhaYRcTxRfzU4rKX4UNBCSxmmvpjTLsRArQrUhXivTliMOfHsI3?=
 =?us-ascii?Q?j4Meb5HtlyhYM4LdMQ6yaMyUS0O37nGxeWH0YHw+WH0FO+VGGNPpVRqezcqx?=
 =?us-ascii?Q?Dl2iOwmPyhMhG1bPKp0f9vIEd2k0ba4p6U3eXqC3FlsEEe7yzJYcZXPIzzw9?=
 =?us-ascii?Q?31PbhQvQVKDViBk5qdAen5dGXKOxBo2aEZtwiQK50rtErHpUutI/KRaWmW9+?=
 =?us-ascii?Q?Nl+9LCA4i19ZF7wluPGQcq01Bzcdf/Ckh5nvcTDriLLYBk9dNcLT4Nw3bn6Y?=
 =?us-ascii?Q?+tfP4nQbG/gRpM+rzUoizeGTYIaBaSCJli5GZ/mRY3xKXOoukoFpkHJKYTCv?=
 =?us-ascii?Q?lQGwlc2lBMeIJZOZsVE73cRORAkKW2I9uF8dVNUpUTYR9sChtdXiwJxQNlEi?=
 =?us-ascii?Q?KLRwCd5pwlirCXuyljaFlI/l8vh0oK4hcgCdNT1SiTOVGxVLn7oTq9CBmVym?=
 =?us-ascii?Q?+J8z2yGpp33UjKT2cV5X5+5XF6VzJY4Sz7uVHzMcbzNJoEmm2Lw0CbVJiZ+X?=
 =?us-ascii?Q?QnKiAz0Afu341enK3jEuav2GA+g7LzTS0HvjZzmLiaZN7hAHKqVuUGOLI/Xt?=
 =?us-ascii?Q?DJSNtewo8O31Hk1GVPr03hA4KyWNLhI0mF5BEpgLEieNjnSdlna2/Mumbt/v?=
 =?us-ascii?Q?0SwLTQ5XvJ6CIO2Ki3ir5PB490NiuGsfkYN3xIwzqZhlx+Pqd2BW7QQcfhPY?=
 =?us-ascii?Q?YvEjzljO54HDVtfwJrTgT3FhF1US9wC/V0NXAm5ofZri1OBrhI3J1M/OMMCg?=
 =?us-ascii?Q?prZIktoNxX496Pogjkxth4Uh/VbD759a7oh1XC7v7w/LkxWmgUvY9WvuvwxC?=
 =?us-ascii?Q?IaqyQ4k+2UrOnWzU0TEf4TPD/AeJ1ypLFOZHV+QQlVOs1dz2TIyu9XFd4YJt?=
 =?us-ascii?Q?yzk6408LLWEhCKMKc70vsPVA?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3d1dabba-0343-4351-ec38-08d8dda56f0e
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Mar 2021 18:03:07.7155 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: EPWNN0EmvjFrYdxPQ0jmev7+3IbVGeJOLC9D6xkxtTkSXiI5ry7I4pRAHIf09qZBEiCXwOj9CfPeK+5aqibVHw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN6PR10MB1380
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9911
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 mlxscore=0 spamscore=0
 bulkscore=0 suspectscore=0 mlxlogscore=999 phishscore=0 malwarescore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2009150000
 definitions=main-2103020140
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9911
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0
 lowpriorityscore=0 clxscore=1015
 priorityscore=1501 mlxlogscore=999 suspectscore=0 malwarescore=0
 impostorscore=0 bulkscore=0 adultscore=0 mlxscore=0 phishscore=0
 spamscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2009150000 definitions=main-2103020140
Received-SPF: pass client-ip=156.151.31.85;
 envelope-from=daniel.kiper@oracle.com; helo=userp2120.oracle.com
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
X-List-Received-Date: Tue, 02 Mar 2021 18:03:17 -0000

From: Darren Kenny <darren.kenny@oracle.com>

The encrypt and decrypt functions expect a grub_size_t. So, we need to
ensure that the constant bit shift is using grub_size_t rather than
unsigned int when it is performing the shift.

Fixes: CID 307788

Signed-off-by: Darren Kenny <darren.kenny@oracle.com>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/disk/cryptodisk.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/grub-core/disk/cryptodisk.c b/grub-core/disk/cryptodisk.c
index b62835acc..41866c62d 100644
--- a/grub-core/disk/cryptodisk.c
+++ b/grub-core/disk/cryptodisk.c
@@ -325,10 +325,10 @@ grub_cryptodisk_endecrypt (struct grub_cryptodisk *dev,
 	case GRUB_CRYPTODISK_MODE_CBC:
 	  if (do_encrypt)
 	    err = grub_crypto_cbc_encrypt (dev->cipher, data + i, data + i,
-					   (1U << log_sector_size), iv);
+					   ((grub_size_t) 1 << log_sector_size), iv);
 	  else
 	    err = grub_crypto_cbc_decrypt (dev->cipher, data + i, data + i,
-					   (1U << log_sector_size), iv);
+					   ((grub_size_t) 1 << log_sector_size), iv);
 	  if (err)
 	    return err;
 	  break;
@@ -336,10 +336,10 @@ grub_cryptodisk_endecrypt (struct grub_cryptodisk *dev,
 	case GRUB_CRYPTODISK_MODE_PCBC:
 	  if (do_encrypt)
 	    err = grub_crypto_pcbc_encrypt (dev->cipher, data + i, data + i,
-					    (1U << log_sector_size), iv);
+					    ((grub_size_t) 1 << log_sector_size), iv);
 	  else
 	    err = grub_crypto_pcbc_decrypt (dev->cipher, data + i, data + i,
-					    (1U << log_sector_size), iv);
+					    ((grub_size_t) 1 << log_sector_size), iv);
 	  if (err)
 	    return err;
 	  break;
-- 
2.11.0


