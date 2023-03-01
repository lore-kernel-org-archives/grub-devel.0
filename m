Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pXIl6-0007pU-Ap
	for mharc-grub-devel@gnu.org; Wed, 01 Mar 2023 04:28:24 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <MChang@suse.com>) id 1pXIl4-0007mB-OE
 for grub-devel@gnu.org; Wed, 01 Mar 2023 04:28:22 -0500
Received: from mail-vi1eur04on061a.outbound.protection.outlook.com
 ([2a01:111:f400:fe0e::61a]
 helo=EUR04-VI1-obe.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <MChang@suse.com>) id 1pXIl2-0007Gn-Qt
 for grub-devel@gnu.org; Wed, 01 Mar 2023 04:28:22 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=MRwQselSYzC5kSeqi3xUZlrhWUoxVO7p6OLbHcBVqiQoQQXvuR0ug9UHFMTQm3tGCZXRNS+yHUoscmPzArmKHgCe4+3CuPhMNQAz6DWu8vd/cItD3Oz+tMPj+ezCLv5EobD4okU43C/XgL4WtvEb8twt/EjsTx5pHnuebG4B8awhy5RRQ7OCfWmsT/Z2P1z2xilooaFUJtJAbPFkVEUDarS3zb6y4oOC7TVAAjmuerhVRSMIj3KNsmzj9iEZEEcqOsYTHNFlhyFfGIY0J0DwEMwbwhFivBLmVmbfpz32tto0IoQh3gR/KI3qNM1UA+Xu6C2hYkCAcCxaKtYWXYrHEQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mUw9nGZ5F3kv6ble+TaCUT+gCTMID4m5UNuopE+IZXs=;
 b=YNpn8Yb2juuLSBA13tFh0PA0bitgavKbwinIbWmN//V3JMRIMnpXxqEHVCVmoktQwS/g0zYHjvuLmrI9Jzc6QYUwToAmMml9qZejsFe/zvuMLILe+P6qqbtn6o58yEYAsY8WcrvOXw8hBSn1QEysQFfqUwLVCd2RvByVdGGJSCnNPUtEELvaRY54JayTHvrtuYILV1NxH2wtFw0hS1k4cwHrcmZkoLQ4WwqJ/dPlqRNHJTVPBaqgDGOoXKY/CI+BxSlep0qvlXfsB4rskAWpab8CmqqeRYhS1PP39Wr7L80xeLmkOR6WjmkvV9Rx3fX5ebJ07y3MWygGTBjRNFxqNA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=suse.com; dmarc=pass action=none header.from=suse.com;
 dkim=pass header.d=suse.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mUw9nGZ5F3kv6ble+TaCUT+gCTMID4m5UNuopE+IZXs=;
 b=KkLA21l05paoOeYDYSAGXmo/24LmTMdo1eWAgD1F9mIlg/7EP9R/NJFj10wEe3nTUyRkLKZ0pjIxRmfAW2SYF+6i8DHTZSDZbh//xkfB70MDVf9qAj5BTiDP7W14jNP0vFufrZsMx+96Wg3tU7S3rCqWPMOo1yEb4U7lgAzhlgyPdZwhCq5tIIpTgIlcAN8tRqbnVKiBZdY79GQxqOyi5rgDcl9Pv9zPm34imYMbCzFAzJNRwKiqguyCbYK7s6+XKw7caoZ5PmuWytFuNlwYSOk+85VAGisItcPKZQOY5n7YWZqKjpa8NRc06Q31eP4vn+5m1ulIEDubbDWWHmGkZQ==
Authentication-Results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=suse.com;
Received: from DU2PR04MB9081.eurprd04.prod.outlook.com (2603:10a6:10:2f0::13)
 by DU2PR04MB8807.eurprd04.prod.outlook.com (2603:10a6:10:2e2::23)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.6156.18; Wed, 1 Mar
 2023 09:23:12 +0000
Received: from DU2PR04MB9081.eurprd04.prod.outlook.com
 ([fe80::f24e:f7d1:14f:b945]) by DU2PR04MB9081.eurprd04.prod.outlook.com
 ([fe80::f24e:f7d1:14f:b945%4]) with mapi id 15.20.6134.029; Wed, 1 Mar 2023
 09:23:12 +0000
From: Michael Chang <mchang@suse.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH] devmapper: Fix build error on 32bit host
Date: Wed,  1 Mar 2023 17:23:08 +0800
Message-Id: <20230301092308.14589-1-mchang@suse.com>
X-Mailer: git-send-email 2.39.2
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: FR0P281CA0077.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:1e::16) To DU2PR04MB9081.eurprd04.prod.outlook.com
 (2603:10a6:10:2f0::13)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DU2PR04MB9081:EE_|DU2PR04MB8807:EE_
X-MS-Office365-Filtering-Correlation-Id: 3ce0e098-c691-4441-0f11-08db1a36945f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: hdj2S+O36k7DeAfeSk9yhGJ1eiu/enTqYZTN7/1hB6Ool/jiaKEBY8gjzY5+Jbzb36NcJmAJ4mCf07jNBH3eLI73c1OiLh2fkanVVB/ehLEhzMLeWKGlMXKmmFCaELU4Z13l4X2DoXSjwA73G1HuJgQGaTqpQzIJgW7ECXnoVuUjuln9oCy5HKgdJgb+k7BHSqw17+TV8wV8dlf6up/xfFIo2tmnAfmern5J54swIxWzEZFYuAoHNFE963hRHSmo39Aui6EU2KPNzPYS3Yj9HTZ5IpGfg1fwJS3iadx48Hfugk7Sh5l9GjFwY7Zcb2LTptxTM4R/5iolWMKVbQsbo2kCn77eaSu8uMrwS+V8u7e7nO/8UmhP+PJhLGn9QcePmkmAj8v8V4w89XH9WHu91DSqRWi+TsenPI8rpAXB0g5uGObKiVwjdIR5O+CCcB+bpLqod8IeFn9Bpogev1IAtdLxlQb/xOk8pL9X8PHZ8YRon9nN6nth607b2Zw3To07HOaCapJxs3Nl6X36lGHTiDbVaBiwqOQd5azaYzBeV1ZZRsmeDXxzOxd2RVctq/JxSMkA59C2AUgIpK0GbQw/6j1iUZJWo7umjNqw1bE60iVPd72TL2LW4GSfnNdri/ACuiw8gua9x/Fk+1ld8wpKGQ==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DU2PR04MB9081.eurprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230025)(136003)(39860400002)(376002)(396003)(366004)(346002)(451199018)(316002)(2906002)(5660300002)(36756003)(8936002)(86362001)(1076003)(6506007)(6512007)(66476007)(66556008)(66946007)(186003)(6916009)(8676002)(38100700002)(41300700001)(2616005)(478600001)(83380400001)(6666004)(6486002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?5cY5+1Z5iuNu9D7Wkcyzmq/UBZqIbcoTTRhq5umbAlTTtk+xywX3Lfleib8/?=
 =?us-ascii?Q?ASayKdmaHRevFxhIKqM42DEO9cfybbzMq+IrdP4N4AxeTi5KL7l7uMeGWc2j?=
 =?us-ascii?Q?l+IHTioKZ0BVGXoPYGnnw0pwuRn5+SoMWqui1uPmVVqGwQeQSeGr84oYiArz?=
 =?us-ascii?Q?CDFaWX+xWq3RcIt/CxwXhvI7dKok1+1juTsUa4T3ZveHttlPXy7WpjU8+zQS?=
 =?us-ascii?Q?3LU/x+8OvwqBIxja3b4QKFzWOFqOiP2L5ap4AfoFPjq/9eGM9p1Q/ws81KV/?=
 =?us-ascii?Q?PyIiDeuYEPYT6UOmHZoQF/5mt6gh9NjjvOMCwlsmreAjCKRhVsFIJvIBYi6t?=
 =?us-ascii?Q?1Ydb67foHVoD266rry01D9yaRYVki+B0sI6QTm7TIG01wv42YAif4Jetr0Hi?=
 =?us-ascii?Q?VJ27O60FeyJPlpkIdinAsaFSWqbz9Cn2gO6PNuGssXGnMdJSXfsuNj6wYY+R?=
 =?us-ascii?Q?oOf0Ds0suCZR0VDsa5z5FHyj0tP6a7liddItbNOwk3riuwmKBCOHpRz1uSXN?=
 =?us-ascii?Q?bOvdQLuWJzcHpf4lqcWtuE4Y71scGlosuAggyqzUwYxKAYqOvQRcPpdsFD3D?=
 =?us-ascii?Q?GnQqzJXDdpm45v+uu+JGspsRKcOpVFohygRsxrogv3YiU0l4m6HIr4EpnYmt?=
 =?us-ascii?Q?TuQuQUTq+43y7u08sXFsKmJVQUlf5ApMU551XdToOBPDkA3C4ugYWQ5pO0b5?=
 =?us-ascii?Q?FJHiLMcUzNmX7buDomOux33ObUDU0emCIw/4QPwKhp8YbDe5714Q7ePKGivn?=
 =?us-ascii?Q?U5yNvJ7jwObWBDctOYRgJYkHd4W+uFLmHIXssyUnKT/4yNyh9vQIrav0qBTm?=
 =?us-ascii?Q?6JkBfMqOb+qw0c8OKdAWj7269rWIfQkdhGfUyu8ObA8e/tHvlXsFQLhCSuOT?=
 =?us-ascii?Q?n46dtnKkTo7whgVOWCyxYPQpExveb7PtTK/mTB7Jb/ft94vf1gbMYOxqn8cE?=
 =?us-ascii?Q?gp65UsEMerUM/mmv6kO/UsBpJNi6ycvQw1nouwfH25Pn99WWgYDYYovlaVZP?=
 =?us-ascii?Q?EFxxzwD0DdRAAhruXGGOqKWLn1ul/ash8okuhaYgGRfgNjhEVqNTdfMMevhx?=
 =?us-ascii?Q?v9OzQkgqhSzR683xCsaPNPO40hstcS2bJzkkwVYn4XWiaPP7y1uEwCmlwwcv?=
 =?us-ascii?Q?nXWnFD4BfuztRRg4LsyoAImaKCTEYvMHfuFvf31yVs2adU1CGlHZrmcKv4uW?=
 =?us-ascii?Q?rdK9I+o7gnRZJf9Y5KmUgxNlLf4568a5urYZgICqej1C5bA1vU1aDqY2Z1uL?=
 =?us-ascii?Q?u+HDAbySFjFZMPDbuWk6OB9jtFSbTo3SmhgX7Q/Tf/SUT2P7g1r/YXETVjsl?=
 =?us-ascii?Q?GEZP1r1hd6k6o8jVbP92M6ESjS//VV29wmabRKwk5Gq5DfT3f4KK2iBYYCef?=
 =?us-ascii?Q?nPPW+MZQ+9WY4CK4Cl67xDBomgDNB0W1huPNdzfH1xPFSRJTTIrmF94O+oCt?=
 =?us-ascii?Q?PxbWb6a/3MGnHpqSkpHaFfDeQnc16mn9sOEqrsWGLr9vsq4PKNDTPq/OtScg?=
 =?us-ascii?Q?rqE37BKI8NDL6ajycYNZexdPptFH+m81xyag9Tb+0aarNbnOUIEsqBl8irhK?=
 =?us-ascii?Q?NDX6hmjm4Jjj8I906Mr1wtQjuobbpN/O7T84b9CJcMnRH3VaDCUbI5kD4grr?=
 =?us-ascii?Q?zqUqE4dBcLSLo/cBCgAbpchoWhpIdURSD6wc2Bnqn3bD?=
X-OriginatorOrg: suse.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3ce0e098-c691-4441-0f11-08db1a36945f
X-MS-Exchange-CrossTenant-AuthSource: DU2PR04MB9081.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Mar 2023 09:23:12.3964 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: f7a17af6-1c5c-4a36-aa8b-f5be247aa4ba
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 7Jkjix+69hnPF+YZ+ZqTc8zCNv9EwHeVmt2zZsdDbbi7vTAMCoLrL901vi9vJ+GU
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU2PR04MB8807
Received-SPF: pass client-ip=2a01:111:f400:fe0e::61a;
 envelope-from=MChang@suse.com;
 helo=EUR04-VI1-obe.outbound.protection.outlook.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_PASS=-0.001,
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
X-List-Received-Date: Wed, 01 Mar 2023 09:28:23 -0000

The gcc build has failed for 32bit host (for eg, i386-emu and arm-emu)
due to mismatch between format specifier and data type.

../grub-core/osdep/devmapper/getroot.c: In function
'grub_util_pull_devmapper':

../grub-core/osdep/devmapper/getroot.c:265:75: error: format '%lu'
expects argument of type 'long unsigned int', but argument 2 has type
'int' [-Werror=format=]

../grub-core/osdep/devmapper/getroot.c:276:80: error: format '%lu'
expects argument of type 'long unsigned int', but argument 2 has type
'int' [-Werror=format=]

This patch fixes the problem by casting the type of calculated offset to
grub_size_t and use platform PRIuGRUB_SIZE as format specifier.

Signed-off-by: Michael Chang <mchang@suse.com>
---
 grub-core/osdep/devmapper/getroot.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/grub-core/osdep/devmapper/getroot.c b/grub-core/osdep/devmapper/getroot.c
index cc3f7daff..a9e8784f2 100644
--- a/grub-core/osdep/devmapper/getroot.c
+++ b/grub-core/osdep/devmapper/getroot.c
@@ -262,7 +262,7 @@ grub_util_pull_devmapper (const char *os_dev)
                                  params);
               cipher = grub_strndup (c, seek_head - c);
               if (cipher == NULL)
-                grub_util_error (_("could not strndup cipher of length `%lu'"), seek_head - c);
+                grub_util_error (_("could not strndup cipher of length `%" PRIuGRUB_SIZE "'"), (grub_size_t)(seek_head - c));
               remaining -= seek_head - c + 1;
               c = seek_head + 1;
 
@@ -273,7 +273,7 @@ grub_util_pull_devmapper (const char *os_dev)
                                  params);
               cipher_mode = grub_strndup (c, seek_head - c);
               if (cipher_mode == NULL)
-                grub_util_error (_("could not strndup cipher_mode of length `%lu'"), seek_head - c);
+                grub_util_error (_("could not strndup cipher_mode of length `%" PRIuGRUB_SIZE "'"), (grub_size_t)(seek_head - c));
 
               remaining -= seek_head - c + 1;
               c = seek_head + 1;
-- 
2.39.2


