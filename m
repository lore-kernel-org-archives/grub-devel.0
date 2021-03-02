Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lH9Nl-0004p6-Fs
	for mharc-grub-devel@gnu.org; Tue, 02 Mar 2021 13:04:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:33770)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9NZ-0004Va-Ga
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:04:19 -0500
Received: from aserp2130.oracle.com ([141.146.126.79]:53686)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9NP-00007V-K6
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:04:17 -0500
Received: from pps.filterd (aserp2130.oracle.com [127.0.0.1])
 by aserp2130.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122HxFK8041373
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:04:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2020-01-29;
 bh=Z/KXbW6I6lkrwmYv9vMJ9ZEGvwAKeWzAzrV/9ld2MWk=;
 b=zFIUsWVeQ27a/2hp0WIYFVVruw026xuDZbr416jTaI1cYeMT0R24+kVb7fE0DTmXmXHD
 TDhapGyhBEQPL4w1afSACeGWlt5FrSxWh0kZaEYf0xXlJ1IeK3sC8eDMiz9GrH7VHYi+
 9QPvr+QjwWjJ8rX94mkJeFNvtBdlnJ+NDUG4QS6N4JGWn4/o1V95AWv0RR+0lYgOM1Rv
 GF7dl3wmJVchRUv4pEtAmG2xs1ehcoH/9jKWvHlTQgtlkMVtHYbBFXEedkF0D1m7eHz9
 lFRxsDovK5/v4iuTcQLXg8B57PKKhT7tOM0nwA9r1GKe+Lc3wItuxuN68rr/HxnDQnEg yA== 
Received: from userp3030.oracle.com (userp3030.oracle.com [156.151.31.80])
 by aserp2130.oracle.com with ESMTP id 36ybkb8r0q-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:04:05 +0000
Received: from pps.filterd (userp3030.oracle.com [127.0.0.1])
 by userp3030.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I12s8173242
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:04:04 GMT
Received: from nam02-bl2-obe.outbound.protection.outlook.com
 (mail-bl2nam02lp2051.outbound.protection.outlook.com [104.47.38.51])
 by userp3030.oracle.com with ESMTP id 37000xc0px-5
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:04:04 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=D8s6D4VoY3f3hYmkdRU8lHjL+VpJzwgW75a4fPCfe0jMnUGNY+fx0/FXz8JdcDKdG7yMDCtXEAuC6AUnHlWRTaLGPP6Sjux5YYk4BYFIH2hb6Zd/1IwWHdC3z/hsNZLBzDOuwGpHBZf6iOoVU5ED/MG19GEJJzAu8Ku6qda74NAhoj9zyPHC7c0Z8hSusGSyFHR7wDoBPW+ESkMqhhX0w58I19gxR0bsJJvnNLs2mBQPAFXyYpTq6e8YHiNPiZtJxwNKLhk+RE0FQs1R9RZx63umh75sNoSPQHBSza1+BUJktBx/oFZOD+yeEA7VkdHWbScCs0ZT5rxQlrUQSab73g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Z/KXbW6I6lkrwmYv9vMJ9ZEGvwAKeWzAzrV/9ld2MWk=;
 b=jrirYNCgrV1Q5Qr9GUeYckTIjpRHHFZDATB+ckhjb5K/E6tS1UnERmrOz3CUkP+xVDGse6fP/6LCN4f/HwpmqTfIaQejXiRasg/9+uZKtPLO6RKAZCZjaJXsQ22WaA0LOhOlVe1VBrGBR6pmUv/UwLBCnSMJnPY36yc0/QXFECLm1/ctrJDcezRulhSpEYgOeXXZZMUofrx8RefxIKxm90LqWVsrMjn2pw1lCSrfqE9PzM+VvODT82PUjYeOdaoo3OxaauxqdrCJLhP4fAeFPyHdWh6BvM2LuETj4mNbSAPfaUJu1ojzqu0B8PnKjkDv9DcFRdfSTLpW1CJMNYcv8g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Z/KXbW6I6lkrwmYv9vMJ9ZEGvwAKeWzAzrV/9ld2MWk=;
 b=VffyJYupAK+O4nRlmjbQnLwWM5GQOnZUSTX6pmqmZvY3oM5eeuZet50mCTJLlf5FwNSLsGQi9WiRLAJ50FjNufj23XU8LxAfyXo21KOyIflM3WmcP4PbNhWe4brzVqfSZhC9gYUo1DnFd2+FhQKjYpcDfPqklGBfbX1sshPx2xk=
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN6PR10MB1937.namprd10.prod.outlook.com
 (2603:10b6:404:102::18) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3890.19; Tue, 2 Mar
 2021 18:04:02 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5%3]) with mapi id 15.20.3890.028; Tue, 2 Mar 2021
 18:04:02 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 063/117] lib/arg: Block repeated short options that
 require an argument
Date: Tue,  2 Mar 2021 19:01:10 +0100
Message-Id: <20210302180204.23887-63-daniel.kiper@oracle.com>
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
 Transport; Tue, 2 Mar 2021 18:03:32 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 05d03c0e-44a6-461a-59b0-08d8dda57e24
X-MS-TrafficTypeDiagnostic: BN6PR10MB1937:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN6PR10MB19375058CF0BBFA634C6E814E3999@BN6PR10MB1937.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:4125;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: BleHrUUn4l07nndO+DYpqgkSfhg5c57SqEYHcnuk6BGfxISGfDzS0gHNA1z5nrvdDihSp7a0Y6h/fF756a3sxLHD7P6H55oiap+nYSQVv83BrLIwO4QaNcDbTC+9jdGRuCO7UYz+1LzD7iXb/moKHrIEjlBRaV+cMBym44sHxOpKWaXodnGf1C36uhE2yZOXNhvJDgOV7994jnyptTeO693ktt083Ht1FK5+RprJPj5pt4DTkFf7mtB/ILoVBUliCoJOyXCBeMGsdvlBWrnjNdqAS+7ZWvLkEknQq/MS/GCnTl7PF0PrGsIvrhbvUGrzQyeJjiqN2LW0U60Vbe1Nk/QwrZtqZeLySKfKT2vmO6ZHWryYqCzaGolghBQl2BD0i2EVF1tWv6KywE5Aqk6s6N0Y+30QXR3Iyr6QvO1vsCmbd4e53iQFxJthus3AxL3U5zkGsfCcQ1jTDTPGW9UaJb9lyv320QwnzogovwSRjgFNicRNrqv0dEgYhvqy86kF1sUq4d89q9HoJhLGsTyTUA==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(136003)(396003)(346002)(39860400002)(366004)(376002)(8936002)(5660300002)(6666004)(6506007)(186003)(66946007)(6486002)(66476007)(2616005)(66556008)(8676002)(6512007)(26005)(6916009)(1076003)(956004)(86362001)(44832011)(2906002)(16526019)(478600001)(36756003)(316002)(52116002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?t04pamboDkQIb+OghoRy9D6XTROYNA0Aa6ikYmFyH4Qzd3dsTUAC4EXqQjEj?=
 =?us-ascii?Q?kZI4w++gvM7amMKYJaMrpniczDKdJU1cxoCbF/POsmGPbWNDZVl72PfgNqYZ?=
 =?us-ascii?Q?/kF07822WGQrooJu0FPDrbrh0eoJNIsIr8OKqIAOZtk74jQNrrW40fxGSdiX?=
 =?us-ascii?Q?cVao0SBa+DmOghFhovjufCDY/uZ9LCIlURV8VDBUcp54Rps33t2tD33uNL8L?=
 =?us-ascii?Q?ugkTsGEULDyVkWE2PnL4xnIMixC0YGjYZ8mslcBkbjH6bsGjaBDYG+JoyG0P?=
 =?us-ascii?Q?YCaiM3qLb9hHLintJrEosmsbB+ZrXdAR9GPEsvMEG4MlRM3kQK8YJpIghTBM?=
 =?us-ascii?Q?R0rGa6xGzW5E91Hp/D6Qg19Xm2kSzGyVdg2vNFXGw3s8kzbvfit7nBwHakiX?=
 =?us-ascii?Q?nsrHse03bXbLrd2x76KCdHJ5jxsgI1iV9F3RTtfn1rs4gacRBiLDcP2paZhR?=
 =?us-ascii?Q?iYBY1oOL4mhWBgWiyqpdO5aWdh44hQrr9IkLMxDDNZ3YKuNWuMpcgrAB5lsF?=
 =?us-ascii?Q?+uK3i2pwS7uLyvtQSSuc0o97jUcBsf/jAh55TAbD4vTimhFaSzWJGPd78Ztt?=
 =?us-ascii?Q?J93cdgKIG5TeRqtCIg715l3oerEOexY9XS98CUpx872wqtD4ZlI1rNzQDFOk?=
 =?us-ascii?Q?gvpY2rx7HD/PQJobNsXskjjnfsKQXXq4JVmPXtUxH9y94F9KZZKiVr6EBzLq?=
 =?us-ascii?Q?/yHKiJAvWk8LggRWCUEaHHNw25WuK5gZPKCJYP09hcPHzymkfoZLJwpHzlnI?=
 =?us-ascii?Q?vhAokMfLQqhQKle08Lo8KzulFAxXDN3ng/4Q6lE2ThsIWRU6qe0Haj4iLsl+?=
 =?us-ascii?Q?z5hx4QnaJcWcPlz4x45HIiWXlEI0A7lsXW+t4DTMRENxrTbc2DBoBRSAgoj0?=
 =?us-ascii?Q?8m6+KIdHtYtvloBL2sBG8xdIS4838/gLMA9IE5M2vllEMUNNTYnfb930nEVK?=
 =?us-ascii?Q?psfODqzKCKJvoJluDbtP6zF0KTGzigi7qZVidoznLaMozjlPpZcC652nXODO?=
 =?us-ascii?Q?J9UGmPdBbqQfAHXJFQ1ULab0qLUNHg4AUlQcU4qNFPSGWxHv4z/sYXB6g4DL?=
 =?us-ascii?Q?W2UgmpL8We4JTIhvNsf0HXs5poQLna+9rLeQks+vCIlKk5QjOsALBkNYjyO2?=
 =?us-ascii?Q?n80QYJzVNfHoBLRBZJSzgxJLJXbxP9soG2l1CD6yv7VgHJCWSPDo6wpSO1HM?=
 =?us-ascii?Q?E5ImFqBT4OWgCUDw66lBimtiCeKEevPBuWBcDuZSUGUt5VZNscJg5TPbBOdh?=
 =?us-ascii?Q?JNrzT44m6Hn6RNID5fnpB7XWBOxHeX8Gi89NUHC2WzoqpBKrdHQAm+pmrLFu?=
 =?us-ascii?Q?9QcCXLJYQiIy3hsVE6lZv5Hj?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 05d03c0e-44a6-461a-59b0-08d8dda57e24
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Mar 2021 18:03:32.9758 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Qiaehz+sjGxbi4ImMiJY216+h+uEJ0Vuigvmv1SXFXeMzn+d/4U81KqT1LHp/9ZYTFvrhgbNSeLMEJ4mAlEzXA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN6PR10MB1937
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9911
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 mlxscore=0 phishscore=0
 malwarescore=0 spamscore=0 mlxlogscore=999 suspectscore=0 bulkscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2009150000
 definitions=main-2103020140
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9911
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 impostorscore=0
 suspectscore=0 phishscore=0 bulkscore=0 mlxscore=0 lowpriorityscore=0
 clxscore=1015 mlxlogscore=999 adultscore=0 malwarescore=0
 priorityscore=1501 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2009150000 definitions=main-2103020140
Received-SPF: pass client-ip=141.146.126.79;
 envelope-from=daniel.kiper@oracle.com; helo=aserp2130.oracle.com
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
X-List-Received-Date: Tue, 02 Mar 2021 18:04:19 -0000

From: Daniel Axtens <dja@axtens.net>

Fuzzing found the following crash:

  search -hhhhhhhhhhhhhf

We didn't allocate enough option space for 13 hints because the
allocation code counts the number of discrete arguments (i.e. argc).
However, the shortopt parsing code will happily keep processing
a combination of short options without checking if those short
options require an argument. This means you can easily end writing
past the allocated option space.

This fixes a OOB write which can cause heap corruption.

Fixes: CVE-2021-20225

Reported-by: Daniel Axtens <dja@axtens.net>
Signed-off-by: Daniel Axtens <dja@axtens.net>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/lib/arg.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/grub-core/lib/arg.c b/grub-core/lib/arg.c
index 8439a0062..ade82d5dc 100644
--- a/grub-core/lib/arg.c
+++ b/grub-core/lib/arg.c
@@ -299,6 +299,19 @@ grub_arg_parse (grub_extcmd_t cmd, int argc, char **argv,
 		 it can have an argument value.  */
 	      if (*curshort)
 		{
+		  /*
+		   * Only permit further short opts if this one doesn't
+		   * require a value.
+		   */
+		  if (opt->type != ARG_TYPE_NONE &&
+		      !(opt->flags & GRUB_ARG_OPTION_OPTIONAL))
+		    {
+		      grub_error (GRUB_ERR_BAD_ARGUMENT,
+				  N_("missing mandatory option for `%s'"),
+				  opt->longarg);
+		      goto fail;
+		    }
+
 		  if (parse_option (cmd, opt, 0, usr) || grub_errno)
 		    goto fail;
 		}
-- 
2.11.0


