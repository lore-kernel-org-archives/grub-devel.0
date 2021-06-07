Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lqJfv-0001GS-3P
	for mharc-grub-devel@gnu.org; Mon, 07 Jun 2021 14:08:35 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:45502)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lqJft-0001Cd-CC
 for grub-devel@gnu.org; Mon, 07 Jun 2021 14:08:33 -0400
Received: from aserp2130.oracle.com ([141.146.126.79]:44944)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lqJfq-0005s3-RT
 for grub-devel@gnu.org; Mon, 07 Jun 2021 14:08:32 -0400
Received: from pps.filterd (aserp2130.oracle.com [127.0.0.1])
 by aserp2130.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 157I5UwB057310;
 Mon, 7 Jun 2021 18:08:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : cc :
 subject : date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2020-01-29;
 bh=s1KeDIrmJcI+m+xe53GMG+6HlQ/5pxBYGUNy1lfZROM=;
 b=rG7Hl6lFT4U8HTOmvgbHad6cVsx3MBFBVCOgpiSK99RKhR7s8jg5OoKsSkxXUemGgmZO
 GfbeUCY4cMAp2a5v7YF4+GQdCR5oetuLWuD30fEdr8YLWkwNA2MNfOD2FwgQ8vOygATM
 +Epa13S24wp9xMlA0L8+tIJ15H4c6S9F56WccKmzNBsy1oNxiYsgMlhhVz8CBRY4eKBV
 8R/O+6UYFOSA6pr/J34dGAWiyPmho4AbkEtRRgaPHVJ2/vGxZ3aJ7fPkDIDJW6SUiFVH
 Z6BGAHAagc8eHxfB660SOp3qUu31iP2Y9ARfidECDrnmej1kGa4fCwF7KK4LFKVgoVdF Yw== 
Received: from userp3030.oracle.com (userp3030.oracle.com [156.151.31.80])
 by aserp2130.oracle.com with ESMTP id 38yxscbv41-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 07 Jun 2021 18:08:17 +0000
Received: from pps.filterd (userp3030.oracle.com [127.0.0.1])
 by userp3030.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 157I0JTm044955;
 Mon, 7 Jun 2021 18:08:16 GMT
Received: from nam12-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam12lp2045.outbound.protection.outlook.com [104.47.66.45])
 by userp3030.oracle.com with ESMTP id 38yxcu2p6q-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 07 Jun 2021 18:08:16 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=kskMvx3e7XvN/7Jsq917y2Lwsb9j/haneWWH2ir2eubWG1yaOKbPhE/52N/hPo7ltbNbwJyXawpuxcsD0UGnqsfYeRG/RkNZYlbC1p9fmpifDoEhz0M90ZfzM2cN6apsaGDD40Aw+Mbad3f7pJO5u5mWhQ+4fjRCY3xF3FXsWuiojOF5p1XAu4R9kPKwXF5tUfcogUqONFzkwPkNXuQlKVpVw8XQncivA/JsU4t2jcYfFacxY+W+qbB5AinXfGinkrED5eJxLSyK6VY9acaGyTNw861nCbYh4VksGl5haO9w2BqQQv7LfqUxd16MCZULFCd9PdyWv4rptULMNiv/Kg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=s1KeDIrmJcI+m+xe53GMG+6HlQ/5pxBYGUNy1lfZROM=;
 b=hFQk/hLVdjzFpewXD8tmCGpFfaiTq6RhxHQ8YW1Q0puc344k/c4CafG4sEF1g6MdoiqmL0Udm9WYdKihq6QQmdqg2v/y7fic+W+IiIObWeIIoId8ARcFGgfwk9Ra5yX8FxB0Kh35u0rcPbwWECwZt/8xd6MgraVZdxNtCXbscCt+0ONkJUnVYTWaCYqcyBmcJEfFoYmly+U4ickKdTacBP5dTjJ3k0GwlOGEmvAxeDQqhzs5ZOvEidPAQ73Dpe7GLf8jmpCDMdFeRifVo+/t5oNNoldSD1QL9ha3g/WhX5Ai3ZVpD5dDl3Kj8fKJ98jpd5Z520GIobQqLhIiGkRtTA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=s1KeDIrmJcI+m+xe53GMG+6HlQ/5pxBYGUNy1lfZROM=;
 b=nPnJh/FW1Rde5ELf9wIwuTE/XJQsdCjvmrAv4EfVIByqfnvZNgETp2cahJvvtmiw9udixuc6KlZARHMR6iDAXtS8lRkpfrJm1kJPQjj5EdHmBiaOC3xKH2yoNuENa4eECeEAbaGjMAJn4tcUo94SysocrP3zURcmJ3zoigkf64g=
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN0PR10MB5317.namprd10.prod.outlook.com
 (2603:10b6:408:127::6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.4195.23; Mon, 7 Jun
 2021 18:08:14 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::ed56:7043:6d81:8547]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::ed56:7043:6d81:8547%4]) with mapi id 15.20.4195.030; Mon, 7 Jun 2021
 18:08:14 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Cc: alexander.burmashev@oracle.com, eric.snowberg@oracle.com,
 jan.setjeeilers@oracle.com, john.haxby@oracle.com,
 kanth.ghatraju@oracle.com, konrad.wilk@oracle.com,
 chris.coulson@canonical.com, cjwatson@debian.org, javierm@redhat.com,
 mbenatto@redhat.com, leif@nuviainc.com, pjones@redhat.com,
 pmenzel@molgen.mpg.de, steve@einval.com, xnox@ubuntu.com
Subject: [PATCH v2 1/2] MAINTAINERS: Add MAINTAINERS file
Date: Mon,  7 Jun 2021 20:07:33 +0200
Message-Id: <20210607180734.32217-2-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <20210607180734.32217-1-daniel.kiper@oracle.com>
References: <20210607180734.32217-1-daniel.kiper@oracle.com>
Content-Type: text/plain
X-Originating-IP: [84.10.22.86]
X-ClientProxiedBy: AM7PR02CA0017.eurprd02.prod.outlook.com
 (2603:10a6:20b:100::27) To BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38)
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
Received: from tomti.i.net-space.pl (84.10.22.86) by
 AM7PR02CA0017.eurprd02.prod.outlook.com (2603:10a6:20b:100::27) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.4195.22 via Frontend
 Transport; Mon, 7 Jun 2021 18:08:09 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: c1efa63d-8c7e-4ea7-0e6d-08d929df3680
X-MS-TrafficTypeDiagnostic: BN0PR10MB5317:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN0PR10MB531787667A82FF58948A54E7E3389@BN0PR10MB5317.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:6790;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: RnR1KgNY+BjK7O8pns5Ogb0v4s3nN+rO+SCFuset7shOzqliwa4jH+KK+Kubfx/ioG6gyQQ3THI6kaql+sqTuzaOCobHvEjnRanJ5L5Fa4P/my5UNLJKzS+qVJKBz/h/iltQYCE94byTwQpFDOnG5B+dMgupwSwsRxiOglV0XDpA+fYCzPWFJ4FFHmSl5tSGtBMCg4099mcUa8d50zL0YFa7tPcbVt+oCmfr86q5fHg6uxVwsmiN5aI5LvKq462CfegU9D6/h/Npo1WUTi0L+ciQTvuidjSkt9AZISBSRM/035XqGwpqSDBS5AFC+iAb+F/zDzMuAwcv20K2M4slCjTzcnyjigZ+g2nM4IsMA4q191FrzxT/EcHVu/cs/1duilllW09fBqcKi6v5P6ov/HSRIaoXt5v/11/oQeD0m9tAN+dmsVo5Pwm71L4facpAi4WsSI5UssCrXqcoQ1wd/XeTBMmoXyN0IFMWmtxhJRrZLqo331INWg5iGRODcsFmAaywfTL32Mc2t5PnqjL40pNcoIdiNNYYYbpUY4WWXlydLRaeqAquhbYfRXK0LZhPp2SQXcHlBqIp5ildFSZs3Zm3oKYgK2I8Vv0kcz+MiCguE1EWThwJlSreWfJ/7K1OjYUTV4d53+7gWm9wIFbiNYgRmWZRezBA2XbwX1IasKl3JP6ePGKVsQkDv99cLJyiQHopOzZ/OY5z+FHY4lEs1/3KwHqgVKLPYo77B5tmazStwI941SIIah65L3vpQKtZLwaEWif+dhvnDx/2y0GHHnlD8iaJ0LeHXApLfyLb/0v4/tHhQhlUjSn61XIeMz6n
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(39860400002)(136003)(396003)(366004)(376002)(346002)(956004)(2616005)(316002)(16526019)(1076003)(26005)(7416002)(186003)(6506007)(8676002)(8936002)(52116002)(6666004)(4326008)(38100700002)(38350700002)(2906002)(5660300002)(6512007)(36756003)(478600001)(66946007)(66476007)(66556008)(86362001)(966005)(6916009)(44832011)(6486002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?QeXbywnz7gWXn9VVDSTO+i7IdS64vPpbUG8JZSER8lBXPImSip7TT1ZsEoGe?=
 =?us-ascii?Q?dm83sLzW1ChdTQsRvBqs65wVDFlXPrMZG/1zO7Mwq1X6geuk4hqPX2RXC7m8?=
 =?us-ascii?Q?QRo29mUr1FO0lc6+XYCUe1SlkZTYP7aYgN7+Cu5HCy0gDo7NhrGsmJYjFUk7?=
 =?us-ascii?Q?H7ekIWdAoeukOM5/TP8Qb3yfGnknwtAbjuDbCffhTWXdy7BHZ9NNFf0KmkuI?=
 =?us-ascii?Q?M2ri9pOCi7JnJg9aJTCiIUDX6NpdDMiGd7w09p4sn8daWAho70VjPVk+mhLS?=
 =?us-ascii?Q?hBsxS57QpeECdag6dV0zhUCJL2pRHPVPNxEmT4psGgl9odFNL6J5Ge5pLUty?=
 =?us-ascii?Q?MZIuHX26waJN+ekNAkoEKj4Hj7PO65dGLlgnuMYwSTjek7kUkqkB0zVCGeU3?=
 =?us-ascii?Q?Zoc2JWP6tsT29e8AdXe5ViX8L2ZhSsgXy+DTWfCCl/C2pWCWgITQK4U1QDPt?=
 =?us-ascii?Q?pvJ7lgACuybSuDK7VmiLDhlI1m1E2eBOLrRmar8HQZE4TEOLRmxqaRneQ4my?=
 =?us-ascii?Q?1TMKuNCU4BzyEatKm0JWDJ7sB688f5ZQYiGM6m4yzCth44PD+9Fo4eanjHER?=
 =?us-ascii?Q?YLw0GZwu8nCm97UdL1ufhiaCnIgFf19lSCINYy3i/x/XQNIuWqkg/+XYVX8h?=
 =?us-ascii?Q?ZE3oMKBsuJuIQNTcrWqjQb77v4nEfWBdMMeyenxyImddCG/idUfcgG/ajetR?=
 =?us-ascii?Q?yhY05s44QoKfEV4VS0fUku+9xSMiqr+KKmFJq2DcFap4UBE5zfKRRfktjEEW?=
 =?us-ascii?Q?OhPzfFKIBt8i099okxhMJgO+hzOwD80L/yGQO9uiqiH9koV3/lXnEWfNGXTe?=
 =?us-ascii?Q?KSUTAIbfTGQggqIUwps6Ijbpnm7Wr2PPYUhuE3/2jjDS0uKIvujP3wJZFsLM?=
 =?us-ascii?Q?/GFAMb2hx6MsuaK8/FeJETDTuFgrlSB+QNkdvnlb0onLgwuDLMIRxheA40LH?=
 =?us-ascii?Q?RPwPUE4N1QtoFyuc6p8vaF5bchB/IGq+Y/kBjEDJmaiv/+DucGowARWBYpX2?=
 =?us-ascii?Q?cm7zaZYmHEeW/YZu9hhpSaHxSKjkjiZN8GDE8h0+W6yocm1Gm9SI1COJ/OWR?=
 =?us-ascii?Q?toSMfwzjIgbmzAS5QGZSSo2igzrmbwnmC3gFAbFRHrYpFW8K1JlVWJbgxirU?=
 =?us-ascii?Q?IR+9UxxFGDMJ6bNysqNjYBURW58k/acwfc2Uu823qCfPTakPECa5kbzPC+xW?=
 =?us-ascii?Q?kxUg9qYHk5XkcgySdSwk3RAzaOBBExQuUeYrMkRypKsAa+DK3lzaCiU22q6a?=
 =?us-ascii?Q?pkvz+z3/zJfhPKkd8/82ZYOqZleQR9+tC/WCq7/H2qG8hauG8qkqrCIne4Ca?=
 =?us-ascii?Q?/OWegZhsZfVY2KKIQ/7fQc3x?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c1efa63d-8c7e-4ea7-0e6d-08d929df3680
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Jun 2021 18:08:14.4598 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: HBGtrYAnJJXWHfpfLPE/xZr1dyRp6rSVC6demhiGu0i9ee0gBLRoZdl4hRNTq0s32Dn3aGlMy71LG5JkTvHwNw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN0PR10MB5317
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=10008
 signatures=668682
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 phishscore=0
 bulkscore=0 mlxscore=0
 spamscore=0 adultscore=0 mlxlogscore=999 suspectscore=0 malwarescore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2104190000
 definitions=main-2106070125
X-Proofpoint-ORIG-GUID: 9afx0ffFQwYcpTDjJYfEKmAnJhBKQN6n
X-Proofpoint-GUID: 9afx0ffFQwYcpTDjJYfEKmAnJhBKQN6n
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=10008
 signatures=668682
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 impostorscore=0
 lowpriorityscore=0
 phishscore=0 suspectscore=0 bulkscore=0 spamscore=0 priorityscore=1501
 mlxscore=0 malwarescore=0 mlxlogscore=999 clxscore=1015 adultscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2104190000
 definitions=main-2106070125
Received-SPF: pass client-ip=141.146.126.79;
 envelope-from=daniel.kiper@oracle.com; helo=aserp2130.oracle.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 MSGID_FROM_MTA_HEADER=0.001, RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Mon, 07 Jun 2021 18:08:33 -0000

The MAINTAINERS file provides basic information about the GRUB project
and its maintainers.

Signed-off-by: Alex Burmashev <alexander.burmashev@oracle.com>
Signed-off-by: Vladimir Serbinenko <phcoder@google.com>
Signed-off-by: Daniel Kiper <daniel.kiper@oracle.com>
---
v2 - suggestions/fixes:
   - mention the MAINTAINERS file in the README file
     (suggested by Paul Menzel),
   - s/http/https/
     (suggested by Paul Menzel).
---
 MAINTAINERS | 31 +++++++++++++++++++++++++++++++
 README      |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 MAINTAINERS

diff --git a/MAINTAINERS b/MAINTAINERS
new file mode 100644
index 000000000..9eff2b8ab
--- /dev/null
+++ b/MAINTAINERS
@@ -0,0 +1,31 @@
+List of current GRUB maintainers and some basic information about the project
+=============================================================================
+
+Here is the list of current GRUB maintainers:
+  - Daniel Kiper <daniel.kiper@oracle.com> and <dkiper@net-space.pl>,
+  - Alex Burmashev <alexander.burmashev@oracle.com>,
+  - Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>.
+
+The maintainers drive and overlook the GRUB development.
+
+The GRUB development happens on the grub-devel mailing list [1]. The latest
+GRUB source code is available at Savannah git repository [2].
+
+Users can ask for help on the help-grub mailing list [3].
+
+
+List of past GRUB maintainers and people who strongly contributed to the project
+================================================================================
+
+Here is the list, sorted alphabetically, of past GRUB maintainers and people who
+strongly contributed to the project:
+  - Andrei Borzenkov,
+  - Bryan Ford,
+  - Erich Stefan Boleyn,
+  - Gordon Matzigkeit,
+  - Yoshinori K. Okuji.
+
+
+[1] https://lists.gnu.org/mailman/listinfo/grub-devel
+[2] https://git.savannah.gnu.org/gitweb/?p=grub.git&view=view+git+repository
+[3] https://lists.gnu.org/mailman/listinfo/help-grub
diff --git a/README b/README
index 685b01657..b1aa79723 100644
--- a/README
+++ b/README
@@ -7,6 +7,8 @@ See the file NEWS for a description of recent changes to GRUB 2.
 See the file INSTALL for instructions on how to build and install the
 GRUB 2 data and program files.
 
+See the file MAINTAINERS for information about the GRUB maintainers, etc.
+
 Please visit the official web page of GRUB 2, for more information.
 The URL is <http://www.gnu.org/software/grub/grub.html>.
 
-- 
2.11.0


