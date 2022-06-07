Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nycbh-0008Hi-65
	for mharc-grub-devel@gnu.org; Tue, 07 Jun 2022 13:03:05 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:37494)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1nycb8-0007jC-P3
 for grub-devel@gnu.org; Tue, 07 Jun 2022 13:02:30 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32]:2530)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1nycb6-0005Sj-VN
 for grub-devel@gnu.org; Tue, 07 Jun 2022 13:02:30 -0400
Received: from pps.filterd (m0246629.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.5/8.17.1.5) with ESMTP id 257F9SA9010581
 for <grub-devel@gnu.org>; Tue, 7 Jun 2022 17:02:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2021-07-09;
 bh=RGFseOvvc89j7mgl7yTo6ySyMJMf+mkHZQtqQPXkuZQ=;
 b=TQVJjquORjcHG0MoBnX9bXj1QLhTZg0DPdZlcpZv9SXg4p//Je7AJfpAWHAadCuADrwW
 5hTCbx/wV2yvUctYDsws/AeLY+kUKiSFVUIrXLnO4HNIj91jqVQATX/3am8hy9N7nH5G
 p5TGSZWnOowhjgJ04QrI053umdxZ7/kPUataxZK5i3UC48x1xOLXfsXMVo/IdtcsNkSt
 RQYiMLzh29v0WIXj4mgFQSkNIMfAWZhR1kbJIlLA0F9B/k8Yc5TSrW/Mi7aqUcBeiwLq
 LhwrnG4nwNl2uUmVdoeqP+YCgq7B/lHfsuCOpHW20+gEuMUpqX5YaZHvdXdnM8UhGg7w yw== 
Received: from phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta02.appoci.oracle.com [147.154.114.232])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3ghvs39ue8-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 07 Jun 2022 17:02:26 +0000
Received: from pps.filterd
 (phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (8.16.1.2/8.16.1.2)
 with SMTP id 257H0WYd035766
 for <grub-devel@gnu.org>; Tue, 7 Jun 2022 17:02:26 GMT
Received: from nam10-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam10lp2103.outbound.protection.outlook.com [104.47.55.103])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com with ESMTP id
 3gfwu2qyfu-2
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 07 Jun 2022 17:02:26 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=loQmveOlAOHBsj4earS1W6aINOced9z/ZbJMijD4aclsb4v4Lpg95eDvXcELgGAUnf0zpXfRuebSuHpnAz+GTwiBPUHY84gOrWBQeWNgdmQYf1ztyb2F12Axi3T8XLKIiUq/N3wGAh4n8LFX/BgqUBbzG+OIlTRh0m9yaDDkCfSn3FSmS3tiV1H5FTWyTGdBT0zjkrQ6GOHZssDvFvq8DW+3lvTeB4Ocy4eY1CtZCg5x1kIUf8v/RKq910LrcMwTBJUBwuuxt5UuJt5sbQOoD9WknetKPsLJgZbI9ThBM8fbyoEp6X+mUbDJKcItJYhh8qpe4lEH9KzehZPF7FAj7g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RGFseOvvc89j7mgl7yTo6ySyMJMf+mkHZQtqQPXkuZQ=;
 b=dt+jdVnMgD2jo2ogRwm4ayIQXDwYFFQM850KZsfKqe1vQK/L+UnkVqdDIXjKI0fvURvkfHATMf5ugTIbfHHujxeCpTRfXmoO4boK13Mpfy8fddu+yUi3gOIJUIoW0Aj2cc+P+Zcer9aVIjQhbUZoCkwQo3zpMKFtGgUPeE7KvY8ZUWUBvKWUItJltrzAqAsuNL2C5aedRNagalZqtD6hivu9xvL+BQ7rFgPb2+5UzWbErP76jfVeb28VXkkOvk+t/gk3BtcTuauwClXuhSlUAEMphe/NYBtjTIbU5GfWkCWK5pNBj/xkiJcyNXet1uJWUzp8znEIiUIx7QiQvPmSHg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=RGFseOvvc89j7mgl7yTo6ySyMJMf+mkHZQtqQPXkuZQ=;
 b=0TXJKWDFf1cd8Wl9C/R3j7svSwOPgfQQNz+a0jcC1pJ+lVwXUAjZyBw4TcuBR3+nkeg7DaA+m2JKGmI0MMUjnomaVKNgL4Om7JxXa8wMhzyUK+thjbCpA0jzrV7Gx2ZIxG9iRgoCsIe2fpfLxdlZzGSkv8h/NsZJiwn0n6vHJOk=
Received: from BN0PR10MB4822.namprd10.prod.outlook.com (2603:10b6:408:124::13)
 by BN6PR1001MB2180.namprd10.prod.outlook.com (2603:10b6:405:32::23)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.5314.17; Tue, 7 Jun
 2022 17:02:20 +0000
Received: from BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::b83f:8a21:4959:6d3a]) by BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::b83f:8a21:4959:6d3a%8]) with mapi id 15.20.5314.019; Tue, 7 Jun 2022
 17:02:20 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 21/30] net/tftp: Avoid a trivial UAF
Date: Tue,  7 Jun 2022 19:01:30 +0200
Message-Id: <20220607170139.19968-21-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <20220607170032.cnhkkxtnsvrzg6te@tomti.i.net-space.pl>
References: <20220607170032.cnhkkxtnsvrzg6te@tomti.i.net-space.pl>
Content-Type: text/plain
X-ClientProxiedBy: AS8P250CA0004.EURP250.PROD.OUTLOOK.COM
 (2603:10a6:20b:330::9) To BN0PR10MB4822.namprd10.prod.outlook.com
 (2603:10b6:408:124::13)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 5f9d68db-aaf8-47d5-2e14-08da48a77bd5
X-MS-TrafficTypeDiagnostic: BN6PR1001MB2180:EE_
X-Microsoft-Antispam-PRVS: <BN6PR1001MB2180B29F515DE8FD9FCA0713E3A59@BN6PR1001MB2180.namprd10.prod.outlook.com>
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: 56m7ORRPW3Pk8QVDTjwxiFOnyymAk6wr8DFJgELVN8vdQZ0ZoKZt+Q3qHDldDhMo6ddEbG6wTutfrIxv48K9xgRCGUyaazjxCZuI4WeUg9pLxp5qE5aCLyQ3yJpupVpIe0G8giEHpBuLBR7hyDJWVhgisVj+Gp45JKaZCtfIiCRQxoODAfc7TxF1wsVdzyEnNL8PkHKCNfHMaTCLMR2WWJIZMOS+4nTfk8c77ar5AzzT4saF1p2nOBnFTKgwM1ilguIAZUls/K8w9LSY692nkmLhm7YUZl/C8SQCPikIgXASVW3xVxAqkMPlnZy2XqluZy8a/xD8Y6XsbY3g7mhx68n/xamIiHdaKVpkaRbZGAouC46pTS3aZNJTOwLfqmeG0OOxud/fIGZEMIztqcavLeAWjIw/lyzSxIRG764hXQu058f/ubi6brPtGeybxPC2wnaMR23vAbZqC6WOhPL4z2ILQrHuxp5Kvi3yvFB7VdZNMPtVJ4iPDpMQ/aQU3tY2isOIlamJN9kxfrzADn2nlHOwb0pWJhH89XsISv8f1xlKp538LL889e3hjUhwkHwUByZ5DU26MvwmACI0Y4JwsE6FvacRfzFVMTSHg8QS4MrrVBTS20iMTD+qIPagRhfZLTxyDehXXmS6/jvQEvilStKv9wW/ttPB/K0/1R68ZVbwIbCvSrCoLFMvGYVEBl6Trp5V3XwU/eLYTwDxQsoHDw==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN0PR10MB4822.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230001)(366004)(186003)(2616005)(26005)(8936002)(52116002)(1076003)(38100700002)(66476007)(66946007)(66556008)(6512007)(6666004)(6506007)(2906002)(15650500001)(44832011)(8676002)(36756003)(316002)(6916009)(6486002)(508600001)(5660300002)(38350700002)(86362001)(83380400001);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?/+jM4VpobCqUpaE2Gz+4Dt/rQsuWSormsuLjrGPiugWpBRH+26eXwsZHaTH5?=
 =?us-ascii?Q?2TNVv8bYWuaubz8bVYbHJHregYYC1d9nFFm3sHRu1E8t8NiBo5/InqLvvcLG?=
 =?us-ascii?Q?YoLLlwxxa+3kmKpv0DHvTV3fTCT58cmNcgvhiRbiqkU1i9AAGX603FmgVI0r?=
 =?us-ascii?Q?Ly+QuUc7CecBzpvLqVe+lWpMxJPBUGxyDUoDJYkmtMi2B7mYwZlx/Q2VQ33A?=
 =?us-ascii?Q?pLn/V5DFhNi+MGjY/W5/6+p7dWvMpxy0cg3BXpB263KCjqRhucJao/jM+lcv?=
 =?us-ascii?Q?Fk3U5KX1Xb+Z0atbdxCVfkTG2ayLdjXx0+gq+JelLWg6GVXorMObo931GPVl?=
 =?us-ascii?Q?LOG6KhdQL0jbdnOP6J6VtX9yLk/DYhjWo4k4qzpJjzIMnMGvJfEfMRgLAPZY?=
 =?us-ascii?Q?dhY8xKfuTswfonn99pIsLiNVT+UD+qmFxtwXJ2M0dShS7bCniKd6ygIM0nV8?=
 =?us-ascii?Q?FBOiVFO9+cE6QC84n8vQTx0eCUbWsZjVKW3IfLCsbaRuW3LKph5GNuXrjql8?=
 =?us-ascii?Q?saB3TnW3NcAVtGV+LZa8F5LT+f3yFTA+Wl83hlUUsbMUKuoI8aSqewGwsp0V?=
 =?us-ascii?Q?OjRGGdZgiZxqqnaCU0xsEv84ve1C0eHilIIoqoqrxZSnqSg64KpalE0a6LNi?=
 =?us-ascii?Q?XE8toj51OSt6ESGsctqv989EWY/sla/8JrU43Om1sH9sPyeBzU13ySjxMQ0X?=
 =?us-ascii?Q?MTY9gssRKpWAlrjjMLyHnBq/DHxzUWJ/nP/cS7qYmSiMkNdPCmxA5iJfTq3h?=
 =?us-ascii?Q?xESfBd78A/X0oDgRhqu/chaNlh732Ej18klEXxN1pI6d8Hz7hnSzb3lpjtml?=
 =?us-ascii?Q?hy37GHkuXm4AntwqXXu3u2w1Q69v6gAaoTXOeAKLrDqNFp4bl22BDTUV9f9G?=
 =?us-ascii?Q?XZD2a7bvKmVyMZgvA9xNfQU9gkjyspmdypdnLMwmx446HHieZSpIrrlSOV9M?=
 =?us-ascii?Q?HNqvwpcDMu54D5o/rtY8IHvuboHhyuvjAoAIywLshdL2u4CyxK+QhkyQPwdx?=
 =?us-ascii?Q?U1yEkgi81TSPii9g7pA/+cNsWQcBVo0JfsFVON6TiEjrMXBHMkVXM4Tgx1Ly?=
 =?us-ascii?Q?6ovJREeCDTTPPUFk1lCrclfwZDuyQY5NHFYIwmRYYIjx4N9JZvsOd22oWo4E?=
 =?us-ascii?Q?grOVzMr5H2kjcd8EKZqocF7QMvGinoZ4Jfyhx6WQ+fNtMHaZzMuVGION8V+X?=
 =?us-ascii?Q?5eI+U5alonwH4pEi6V/HdLsAZizupcybp5a3ZcHtHCzxevJS+2YoCpCS5qsi?=
 =?us-ascii?Q?nXoI2EEQIaD94HDDhJNueavMGrbBwBi/oD3+3tcRzGvY+xVQpWWKjdEnzr27?=
 =?us-ascii?Q?tva9yCfkEzDA3G+XQAzzsU/g/3X18ybqWBMtnhDs8dbvtHkAJXxC0wjAbA9A?=
 =?us-ascii?Q?6MM0UCCBt1I2XY38UxWazG3j77fVwZZwOpwB59o5bTEtM6NsHESvxkjoYG80?=
 =?us-ascii?Q?UmQoxY/sI32nILtZ/5CP/4cbBndALTNO5iv3s3lJMgQGvUE8wlUueJrOpvG2?=
 =?us-ascii?Q?Jw1uvK8yhn9gWDX+kFDgbM/NluxWiy7vD27knEhekhnjuYBdklG/XYzxukBw?=
 =?us-ascii?Q?sZsyZTmt/l676FHoTnQoqJt9vNISz+ISjtQCB0x+FuBWQKOQDHh2hYh+adxl?=
 =?us-ascii?Q?g07DjzubPPXHTFZQZhSK6wKaoLLMeCPkUEI8Eh6A9f4XbDjoqBFWBHDyh8Ji?=
 =?us-ascii?Q?BWkoYEp7sIfpp3hIjc0sRKBXB5Qz+d8o+7A99X0xG0ps8l9daf1eBEskYz29?=
 =?us-ascii?Q?fKJrqfL0o+YmqBeepF0ABQJYPTUNQK0=3D?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5f9d68db-aaf8-47d5-2e14-08da48a77bd5
X-MS-Exchange-CrossTenant-AuthSource: BN0PR10MB4822.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Jun 2022 17:02:20.2996 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Cyx2B9iswDzgeC0MDx/FN0J3FSdGR7TdEsStMYvXYM+r8icCYsRb0oof0dWYcw1QgCWmrcgrmfolORXZHNoQdQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN6PR1001MB2180
X-Proofpoint-Virus-Version: vendor=fsecure engine=2.50.10434:6.0.517, 18.0.874
 definitions=2022-06-07_07:2022-06-07,
 2022-06-07 signatures=0
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxlogscore=935
 spamscore=0
 adultscore=0 suspectscore=0 malwarescore=0 phishscore=0 bulkscore=0
 mlxscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2204290000 definitions=main-2206070070
X-Proofpoint-ORIG-GUID: 6LLNOyosT99UidwsixWoPrjdcu_J3h8t
X-Proofpoint-GUID: 6LLNOyosT99UidwsixWoPrjdcu_J3h8t
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0a-00069f02.pphosted.com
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
X-List-Received-Date: Tue, 07 Jun 2022 17:02:31 -0000

From: Daniel Axtens <dja@axtens.net>

Under tftp errors, we print a tftp error message from the tftp header.
However, the tftph pointer is a pointer inside nb, the netbuff. Previously,
we were freeing the nb and then dereferencing it. Don't do that, use it
and then free it later.

This isn't really _bad_ per se, especially as we're single-threaded, but
it trips up fuzzers.

Signed-off-by: Daniel Axtens <dja@axtens.net>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/net/tftp.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/grub-core/net/tftp.c b/grub-core/net/tftp.c
index ee305e18a..7dbd3056d 100644
--- a/grub-core/net/tftp.c
+++ b/grub-core/net/tftp.c
@@ -251,9 +251,9 @@ tftp_receive (grub_net_udp_socket_t sock __attribute__ ((unused)),
       return GRUB_ERR_NONE;
     case TFTP_ERROR:
       data->have_oack = 1;
-      grub_netbuff_free (nb);
       grub_error (GRUB_ERR_IO, "%s", tftph->u.err.errmsg);
       grub_error_save (&data->save_err);
+      grub_netbuff_free (nb);
       return GRUB_ERR_NONE;
     default:
       grub_netbuff_free (nb);
-- 
2.11.0


