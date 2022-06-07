Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nycbb-00084t-J1
	for mharc-grub-devel@gnu.org; Tue, 07 Jun 2022 13:02:59 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:37834)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1nycbR-0007wJ-Qw
 for grub-devel@gnu.org; Tue, 07 Jun 2022 13:02:50 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32]:8130)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1nycb9-0005Rf-J1
 for grub-devel@gnu.org; Tue, 07 Jun 2022 13:02:48 -0400
Received: from pps.filterd (m0246630.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.5/8.17.1.5) with ESMTP id 257F98FV014268
 for <grub-devel@gnu.org>; Tue, 7 Jun 2022 17:02:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2021-07-09;
 bh=K2aqv4ThhBgWoX4gHtR2gT3UqeoDzn7i9J73YqH4/dg=;
 b=apb6SMWQ7+FM9cyiPsU24knGdWnL7npyqc0VGwjKhEdWofTJoqy7bL+dzhsnmUf1b6+M
 fRL24IHjkeUcMOkUXoXsbMg8HkVKghtBgCOSPKsZzMqppHk7DBmc0GmJHyUbwE+1mjjD
 6opymsNwzw1pFtHtTmjT6juNrFqcUNNyXmSB+43p/KJ8yNiIQGyMfffSIE7U0MuvqQHc
 I6e3wU24VTk5VZTz1ivEiWvt5jLCufJhKGJvbFwjIZcToC1z9PJrvNYeWL33HSrLfMz4
 QtMsaOkj8xizUCH5BHzf49vzvqFwrWCN3hajI2HRavwRC5s6JPhU9bLPYnYOM+yB7hLd mA== 
Received: from phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta02.appoci.oracle.com [147.154.114.232])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3ggvxmvm0w-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 07 Jun 2022 17:02:20 +0000
Received: from pps.filterd
 (phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (8.16.1.2/8.16.1.2)
 with SMTP id 257H0Wjs035791
 for <grub-devel@gnu.org>; Tue, 7 Jun 2022 17:02:19 GMT
Received: from nam10-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam10lp2106.outbound.protection.outlook.com [104.47.55.106])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com with ESMTP id
 3gfwu2qyet-2
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 07 Jun 2022 17:02:19 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=aHmnRHJ4Q142IXjXlY5w1lPwks3IebkR/VEbzlGnd2OV0iQbL6oA0UFdNT33yyz1uTHsPNQOBiDLW6GhcN4pBch5kZ91KYZ+PUvguMPEAf1rC5TYnnMt2QgOEh4XmZ/KThoWkmSCjAxITrzyLRRQzS+JCAotk5HRvnc5jACJx8Yp2n8MxRrgLnY99MtWiFVHV0Pqhw3ithXDyo1/WU6mY80NwFWn1MWEE1bn3OwDGppor1EbK6UWAP7Q03xCGMFc83Wppn7gH41CLvzz2cfk7ee0+z6NVEY9XdhwvtYlmLvTzFFzKastcMKOS0WRfffMZC6MgS+HgTZTn1XySsm44Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=K2aqv4ThhBgWoX4gHtR2gT3UqeoDzn7i9J73YqH4/dg=;
 b=jekWaR5XJnVDJzH4tHG6kWREYTba+DOL/80WY8ZKIqhVO2V813YezrpoLrJcc2zH/gTtiOj5E1eLFPjDqeJp9nfV/Be+QVTdTaBvqE2Nt1D7+YA3fNJQ4ta5T7k2C6F1P4jc1RYVHKghunqm36xdKBZC8DIBUolTcHr2bs1CpdRdHgqSEzkEwiLw7F5jC1hn1fcTHK26fdhfF9Q5ptNBxg6aQFW51kgNtpY7bMQjImKn7k88HbJ6oYCkMiTMNitLUbZQB2spwVgxWqOA/1fB6ZaCftBApKWUe7DdEfm5aSp7g7S/PoHinyIRwExZf4MVKXtx86znf6hNUw6vfaj04g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=K2aqv4ThhBgWoX4gHtR2gT3UqeoDzn7i9J73YqH4/dg=;
 b=M7ZSncLtTkXBkupXH/dUkRXRtT1CyUnSvpc1eAXj9HQMSNz3uVODICoTGIfoCcvh7t3XRtBncCS77EZhKE2ISUlcHfEjB/NP5sNPhS4S8NYQPGCNaHjY/6gp9nFBUZ7kcs+Xj/fJ5qDhGbJAe7QgCvxoyRjZs8nOubwFRfXeaPM=
Received: from BN0PR10MB4822.namprd10.prod.outlook.com (2603:10b6:408:124::13)
 by BN6PR1001MB2180.namprd10.prod.outlook.com (2603:10b6:405:32::23)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.5314.17; Tue, 7 Jun
 2022 17:02:17 +0000
Received: from BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::b83f:8a21:4959:6d3a]) by BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::b83f:8a21:4959:6d3a%8]) with mapi id 15.20.5314.019; Tue, 7 Jun 2022
 17:02:17 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 18/30] net/dns: Fix double-free addresses on corrupt
 DNS response
Date: Tue,  7 Jun 2022 19:01:27 +0200
Message-Id: <20220607170139.19968-18-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <20220607170032.cnhkkxtnsvrzg6te@tomti.i.net-space.pl>
References: <20220607170032.cnhkkxtnsvrzg6te@tomti.i.net-space.pl>
Content-Type: text/plain
X-ClientProxiedBy: AS8P250CA0004.EURP250.PROD.OUTLOOK.COM
 (2603:10a6:20b:330::9) To BN0PR10MB4822.namprd10.prod.outlook.com
 (2603:10b6:408:124::13)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: a2bd536c-b7c9-4dce-be2e-08da48a77a3a
X-MS-TrafficTypeDiagnostic: BN6PR1001MB2180:EE_
X-Microsoft-Antispam-PRVS: <BN6PR1001MB2180D67FCA431E3E01A70872E3A59@BN6PR1001MB2180.namprd10.prod.outlook.com>
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: Fz0hKJL2/cSzIL15WYahaqka1/RxgyuXkcNYmTAA1BWkDkMv6Fca96kexh7adbb/r/liZwT6ldZF9BNCuxZmn6OagLlDxipZm7iGqh1daMoygwq3Gv87KwdIvfbn+7RatUYm9NACkAAdlDDeGBwp2jAQTUggIVsqgWacyu9d/W9zu8hGyGPmIviPTTe4Cmih0Rh/tFKRTnqR2BtHcQL7FxFK+1tPtbM//N6kiR9tchR+/2xZqjgB03EG0w7qv6G8ANc1QR+1BJlHUUfBM3SzP8LSpZvJUWkdgpjhH9pmp82jJ16Fb9kJxbwHYzRiFx08eMVmNspQ8tYiUcHCdDjzkQW3I6Ejp0vxo8OUUho22tr7ZZmghka8gB3dqOA99mn40aZlqtasadx/V+pTSBjjgZKNtcAHUhZ0qEU0gbBr7AmdCvTgAfpfhOpWPQSxStYmN24gfijh8t9VtAgzeE/hVmaK5Nd2EgNl6cqnhJzhUc9/FH1VzfJJ66SjQbkqZDankBSbkjkGMBf5vkOoJPCu42IcLk9SGBRtnGGjeiVJ689YzkeB1zuuv4IYna6jseSaweAaQ/87tqGcYSz5vNICgJU/BCogi6mkunwPXn79v/76MHijy6z4SQoHjf8+YhkbvkXPj7q+q8DiB6b81Bk6XntgsPRTpWUakdikr+WShvk2hDVYqP10tQf/xK3cMiGmzP41Gfzl4Tfhv8Bojc1ZGQ==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN0PR10MB4822.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230001)(366004)(186003)(2616005)(26005)(8936002)(52116002)(1076003)(38100700002)(66476007)(66946007)(66556008)(6512007)(6666004)(6506007)(2906002)(44832011)(8676002)(36756003)(316002)(6916009)(6486002)(508600001)(5660300002)(38350700002)(86362001)(83380400001);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?y7WIQkkqVxXgd8Y0ygRIL1tH7qZhvOkZU0bmUSBKs3CqmREht6VJ6qL9N4Z5?=
 =?us-ascii?Q?pyHcTSAA7eeX/9uqlf8DK/iuMec5cN1n/+29NLb/ZX+3h66pVhJsOstg6Yla?=
 =?us-ascii?Q?FqbeYzJskOWD3uNPvfBRbo6h6CVWqxPV91baf1PMCWoX19eMKjcnQLH+1TR4?=
 =?us-ascii?Q?ANExBxqjvgG1dMV4flFpIcv5zZv2iUJ4DPINnwCB9Vky3zt+a0bhAylMjSvT?=
 =?us-ascii?Q?1I3oQ7A4hb6fGVtbayh7aNGEF+ib/6VQBRyEBrWJ5Hlt7LPmJSVZskwALkP3?=
 =?us-ascii?Q?9UDKbcousSjHIT+5qOrLeirdcb4/td4QK2FO//vqa+ZXtxtnP4l1HgA+Bc6o?=
 =?us-ascii?Q?nkegqka+juMZPA3kAqwn1JZd+drNjZqyxWNMP+yu6vhKb5BvxdGnzMe4tL4F?=
 =?us-ascii?Q?XT8RL3fvjZ6Lqy4aYUo5KPkelaZ8IGDB2+HUdhk3SGQNXIeoGcvtIO1OSYpe?=
 =?us-ascii?Q?yeDuUvQjGT48UGq6+vS7aR/SYKwzHEumfXG4C5LQl1vn4cKa1y83BHq2DXhy?=
 =?us-ascii?Q?puOOUwPkKuUsKlSxCPTiJROc/1zqNXGIaVeDSkfSm2tgavKfocUyhUFHhmP6?=
 =?us-ascii?Q?gwDaJl9TpwTT3dOFHPTzBfBB/ZfqYmm4CAW0mxjkHah9abJMEdvIMt4gp4yt?=
 =?us-ascii?Q?hn5kW8zmJlinGopguH2JDFMyHftV4wbqbxva2o1HdY5bimErvxldO1x2difE?=
 =?us-ascii?Q?9pjaj+62CtRQgvTy3Gn8F7HOtR9IWX1rwPf9kqQ7fwwylhazgv3opLJjaLo3?=
 =?us-ascii?Q?JfVf8UEaxUKxyKRNSfX53b3gAB4ESsbEj5uOQ2IKXqbjv/G/eaFpKZmNCClx?=
 =?us-ascii?Q?DuKSrXTsORj391E59rrjvQAsxWIG5p9/uPfHNKkfES+izxx4f9tMDCtsxXl3?=
 =?us-ascii?Q?EcFFregEtt2ZhgJjbbgvGg22Onk6HLT+ewUV1unhFwtL6HpiTsJ9449YRf3c?=
 =?us-ascii?Q?nPmTXIL8AYOiVOro+YvIX9KLE6WpTMBapQYsfN6zksRQqVzhagKjq1UuzjvD?=
 =?us-ascii?Q?UcwSye9MVOOjpPcF7L0a/XRCh6cUjjMnGcWh0F6xNtUw7dVBfudttAwaemkK?=
 =?us-ascii?Q?05WCKuyXUo/x3GYYfc36xsvWRqlhemwyW9ZeJ7o0u089wh/m/F7Ib+IRSTSN?=
 =?us-ascii?Q?i/brAFlVbr3hvERjQF9FM1IbkVH7bxf+V7nlAOb1bw13X1lS9/vSvg+yDQaK?=
 =?us-ascii?Q?UNmE1escgVNmzoEDgGdLGF0sepMxgPZ/tE68PB7qe+Hf2IZvcaM6GC2QQmrz?=
 =?us-ascii?Q?uEVZKen3cVf8Juk4+c+8geY7xw9pFgjDXYnenUHsttNrff4jNnluMAmQt5/b?=
 =?us-ascii?Q?6NPURlEl3R2O0BSEUpc7gUJAo+0splcm0EjbWmy9ULvdIuAYHHGfbFl3clzZ?=
 =?us-ascii?Q?zNaWZDnp6CCFqkJHyuYG9HJ7ZLXCLlS77YNW1DHvdlTRowPb2vhbGCs9n2H8?=
 =?us-ascii?Q?PjAdpZKnI8sZGXqO6qjgNzgZBkL+BtcGCiTQEeeuE/wrYEMz/b7YRJ3TJuJ+?=
 =?us-ascii?Q?1adc8VFqJXlX+4iesluV04qqmSwv1D9TbzYjctQ8PGthgWS3urzAMC4A0H8Q?=
 =?us-ascii?Q?6mcCWAp9deiq+kDDcMhoVykd1HRV7h+gzwuqhOSacJIi6vqKAldapjMUgsol?=
 =?us-ascii?Q?NKT2x5oJKMRClIPirTvSkkOZ+UJMhtLf7laqZBrR7XZeypCVkIzmMFjhwNBY?=
 =?us-ascii?Q?owi7j+frYYZCbZHmgPrHnJdrrtDUVtcEqV2vpQIaQR4N8lLw3pBiTQ5Nk0qE?=
 =?us-ascii?Q?WFlzxVL3wLtk1RYqi1qT1Zt53i9CgLY=3D?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a2bd536c-b7c9-4dce-be2e-08da48a77a3a
X-MS-Exchange-CrossTenant-AuthSource: BN0PR10MB4822.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Jun 2022 17:02:17.5160 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +6qMIR8HFJImacNW+y5Ilhx8LPHU50sHPzKnIbgrwsPhFdO7jRPZ3VUh5ebKETDKxOXAHz4RIjrbNx3asfOkpA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN6PR1001MB2180
X-Proofpoint-Virus-Version: vendor=fsecure engine=2.50.10434:6.0.517, 18.0.874
 definitions=2022-06-07_07:2022-06-07,
 2022-06-07 signatures=0
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxlogscore=983
 spamscore=0
 adultscore=0 suspectscore=0 malwarescore=0 phishscore=0 bulkscore=0
 mlxscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2204290000 definitions=main-2206070070
X-Proofpoint-GUID: 88syIjTIg6r4l7cOSuLtUCAKUskWbql_
X-Proofpoint-ORIG-GUID: 88syIjTIg6r4l7cOSuLtUCAKUskWbql_
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Tue, 07 Jun 2022 17:02:50 -0000

From: Daniel Axtens <dja@axtens.net>

grub_net_dns_lookup() takes as inputs a pointer to an array of addresses
("addresses") for the given name, and pointer to a number of addresses
("naddresses"). grub_net_dns_lookup() is responsible for allocating
"addresses", and the caller is responsible for freeing it if
"naddresses" > 0.

The DNS recv_hook will sometimes set and free the addresses array,
for example if the packet is too short:

      if (ptr + 10 >= nb->tail)
	{
	  if (!*data->naddresses)
	    grub_free (*data->addresses);
	  grub_netbuff_free (nb);
	  return GRUB_ERR_NONE;
	}

Later on the nslookup command code unconditionally frees the "addresses"
array. Normally this is fine: the array is either populated with valid
data or is NULL. But in these sorts of error cases it is neither NULL
nor valid and we get a double-free.

Only free "addresses" if "naddresses" > 0.

It looks like the other use of grub_net_dns_lookup() is not affected.

Signed-off-by: Daniel Axtens <dja@axtens.net>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/net/dns.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/grub-core/net/dns.c b/grub-core/net/dns.c
index 27c5f4142..841ede51e 100644
--- a/grub-core/net/dns.c
+++ b/grub-core/net/dns.c
@@ -667,9 +667,11 @@ grub_cmd_nslookup (struct grub_command *cmd __attribute__ ((unused)),
       grub_net_addr_to_str (&addresses[i], buf);
       grub_printf ("%s\n", buf);
     }
-  grub_free (addresses);
   if (naddresses)
-    return GRUB_ERR_NONE;
+    {
+      grub_free (addresses);
+      return GRUB_ERR_NONE;
+    }
   return grub_error (GRUB_ERR_NET_NO_DOMAIN, N_("no DNS record found"));
 }
 
-- 
2.11.0


