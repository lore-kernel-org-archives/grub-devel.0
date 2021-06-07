Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lqJfv-0001H4-CI
	for mharc-grub-devel@gnu.org; Mon, 07 Jun 2021 14:08:35 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:45512)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lqJft-0001EB-Qm
 for grub-devel@gnu.org; Mon, 07 Jun 2021 14:08:33 -0400
Received: from userp2120.oracle.com ([156.151.31.85]:38742)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lqJfq-0005s5-Nj
 for grub-devel@gnu.org; Mon, 07 Jun 2021 14:08:33 -0400
Received: from pps.filterd (userp2120.oracle.com [127.0.0.1])
 by userp2120.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 157I4j0F049527;
 Mon, 7 Jun 2021 18:08:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : cc :
 subject : date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2020-01-29;
 bh=9n7ChsjJvzY53dPttpsqQVk2bTI83kzoY/RbaBskvKE=;
 b=gJIdkoVZtsj5LxOQ0pY3BStpSTfqanNt6shVD2ib5psslkjSziQjr2y+i/c1jiIUQ42t
 VNA7fCWEE7wF780iXknsq1xU1lgVFH8MCBVHjbCLTtQMgmpTKXxQLMc83OjDymvDkjNY
 k4Pidk5wYr4XPxiXN7zO5Vy8ovni88AG6B+NXVlouLq35Vx1NQtmBBmiD4nigVBXYdzF
 bB5+2smEPGnLxuFdJNJ9gUETPc312x6lO3e3I/GZL4JoWcQSnpotD0NqWcuVTRkRvSCm
 j/rZmi+J93vNU7prBvljSMLOdK52hIYl3HQMwld1KPR4gSWhjnP41wbDfDakJACIegcf 5g== 
Received: from aserp3030.oracle.com (aserp3030.oracle.com [141.146.126.71])
 by userp2120.oracle.com with ESMTP id 3914quja06-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 07 Jun 2021 18:08:20 +0000
Received: from pps.filterd (aserp3030.oracle.com [127.0.0.1])
 by aserp3030.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 157I0nGN083659;
 Mon, 7 Jun 2021 18:08:19 GMT
Received: from nam11-bn8-obe.outbound.protection.outlook.com
 (mail-bn8nam11lp2175.outbound.protection.outlook.com [104.47.58.175])
 by aserp3030.oracle.com with ESMTP id 38yyaa9pqm-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 07 Jun 2021 18:08:19 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=kGIyGnT9dg5PUQWRmIR/TMUBtASL2JKErIwk5vqnzvqxMps6dNSdzuNOIUfNsYJ7fMEGzA8TVX6neOQjNe7d5Gy4VoyGCzKF8oF16gHEo+oC5kWyGLVp7pUxfdlJOgn19FAbsdBzWIgWcvWGwUYah2Kw/BH68tj90SGgjbRkXlQWi8dsP6D9TtIHZelIgqk2UrzJsCgk0zlDeKuYV6d3CXFkL4BuRVG7K4/eY9JgpEgqpJIBQ4btmMo1vD9sqFuMb3qbwuhOh9TK8X+blgTGFQCj1ZYWvjNUierHXrDrxSZnzjy/bkcrqhBigpXBEEehVP5p1KdPfFek5uhsRwPpag==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9n7ChsjJvzY53dPttpsqQVk2bTI83kzoY/RbaBskvKE=;
 b=AonPRSxMcN3llqKknJXh7BiTMTZkrXvn77KJFpHvUOxhxUHbwcWEj0UDNPNy/+8oKBnN06IGW9/3vO//KY9O9hN1rZcsThnOyP0OctuPJtF0c7EegL4fmt/iVkev61wDjfKit46AbLmkoBmaLTxKHKro19nHZX5U7fkpLv2DSny9hE6vOymoePDWVHxPug5OvubGzaE1RR5GUSX7bLkkuD+wJ8WzAqsCLBHfgA2i6vdE5KGj+oWdi16fQZvdqH01SG5wqGikocx42b90jwPpB5tDDzSOF79/Y1r2Uv2sZJ7bPveG0qB9kfD6ZUPu58RfI3i/LkKJwBdK26Uvwyc73Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9n7ChsjJvzY53dPttpsqQVk2bTI83kzoY/RbaBskvKE=;
 b=XXleYuYUkEBTbqdfuKn4nyFM/kaBSjxW1v00641tw/raXRC8s8Ok4BDK2PZnue/mw5RbEeq01oTS58ZYUnkDH+1X2qBCroS22/5ac4+GaE6ASAj1bpuuf2STrI4jQ0PO1H7L+JMG3dvzVwfMKUPUczX92mSXnka5J2K4tUAHLFM=
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN0PR10MB5317.namprd10.prod.outlook.com
 (2603:10b6:408:127::6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.4195.23; Mon, 7 Jun
 2021 18:08:17 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::ed56:7043:6d81:8547]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::ed56:7043:6d81:8547%4]) with mapi id 15.20.4195.030; Mon, 7 Jun 2021
 18:08:17 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Cc: alexander.burmashev@oracle.com, eric.snowberg@oracle.com,
 jan.setjeeilers@oracle.com, john.haxby@oracle.com,
 kanth.ghatraju@oracle.com, konrad.wilk@oracle.com,
 chris.coulson@canonical.com, cjwatson@debian.org, javierm@redhat.com,
 mbenatto@redhat.com, leif@nuviainc.com, pjones@redhat.com,
 pmenzel@molgen.mpg.de, steve@einval.com, xnox@ubuntu.com
Subject: [PATCH v2 2/2] SECURITY: Add SECURITY file
Date: Mon,  7 Jun 2021 20:07:34 +0200
Message-Id: <20210607180734.32217-3-daniel.kiper@oracle.com>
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
 Transport; Mon, 7 Jun 2021 18:08:15 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: a43bb46b-a4d6-4726-c888-08d929df39d1
X-MS-TrafficTypeDiagnostic: BN0PR10MB5317:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN0PR10MB53176A5665BA76513AC45F2BE3389@BN0PR10MB5317.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:10000;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: dYeyHTAbxwSuJ/tDoSSKEK1950nMdJGdY+zzxr7MXb5TzsJYKLN7ogEeSnSD45kJ995OYljKIV83oeIaaOveFRQxOfFE+wBaRite3w5PNTnC/S1bZvsEerIpScPRrzN22CiCjTNY/89LrzWV+/Qg9b4Xzh+3sTsIuw0E1QLfjNr6D7ao1hi67D4EiWORwftuSPX7DcZ5/UuSO1b3pxVoH3mWZv9bD+oVu824VLhC1YvFKHxAUEuCvQz/Su9Q1rWS9sisuI4hHFWn8fjMTAGh3vnlZq451tUq/pUZKqUFljA0oWltt6LzBAQ7mhZaMWD8fq1ZatVSU3FeN32xJN1SxZ9tVNETAacDHO0Pdkr70HG3Q6QyZdfOib/NM6U7hZBTSKRsHn4VxiwNigMWENvBqTvqe08cTpnjwTYVA5r9zDO8kFDtPq0l5Ybwt7vRT+blbVedHwGf2N0ydyNpN5nPpAkq+A3ej/C6lu0VibQ98HTXKgjLnUjshEkgoHs9N/iE9x7toASOnbMQw2ZVajcjeKwBgCGNULRKgqhxVUwBsg37XxHJ2vTHBAOtQ4ryHXZwpFM9bwzsAdKnoQ4cUOh/AOEjG04l4j6dw7nPdt6w7RMtyel1SuarRvvh5/ByoAidBMcuMhHLyz54OojvwzyjL2jyn93YfG8l6zCAYxWfMFyqvM9o1sVx+vSngNQGCCWSJVulmcOk/PzJObcf0gQ84LK0HyYsMEFT8+l2QxAXws2GNGeZpID3uYZD3ON04Bt5jDmQBJ3SlP69TvKsxJ9HsmHbjPVXjkOQBA+AlhT7G7CJGAzeKEvrEcF/UtoXw/Sy
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(39860400002)(136003)(396003)(366004)(376002)(346002)(956004)(2616005)(316002)(16526019)(1076003)(26005)(7416002)(186003)(6506007)(8676002)(8936002)(52116002)(6666004)(4326008)(38100700002)(38350700002)(2906002)(5660300002)(6512007)(83380400001)(36756003)(15650500001)(478600001)(66946007)(66476007)(66556008)(86362001)(966005)(6916009)(44832011)(6486002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?iyDSeUgOpMWLrt/8tMgdOOpPCpJwComQ7dRvbDYuk54xQbXoeZe5B0W/Wn9L?=
 =?us-ascii?Q?IYDnEI/08kOJUG5zvKKGbEjgM6ODypJvXweoukT7zfTaQrUkOXAb9hYoVR2d?=
 =?us-ascii?Q?jH52XQQRu+GnJQ6bI5rKoFah3iA4YvrA/ieGZJRI1H3iciHI9OSET/hzRE0y?=
 =?us-ascii?Q?vd6Gw/lG0jun917rbnVM1lTj6y8wAvY6K51hTbw1WvEV7pWHo8tUhByIMxho?=
 =?us-ascii?Q?iEjLT/291v0mbpQ5nzvGT/FSkB0f9acUrgI04YmJ//KjMfvWFuhqlSKVnIAY?=
 =?us-ascii?Q?Hnh60ZBqw5x4ZmclAtKeiTgzQFv34MXU8R0bIUXKKS1IZkRSazlaZw5Lzkdb?=
 =?us-ascii?Q?q80a9YyKe/MhMZrJMrlM1d1Q8VV24o8L/5i9WQFJpcslz8q+EoAzczfOQGF4?=
 =?us-ascii?Q?9dnyVUNisutujB+8hPfh1xnd2v/nXFvgCbeGTIkKAB1XeCJSWcIFvRAq0tnf?=
 =?us-ascii?Q?EPRBULSuzDTi0QAU23PH1eKyjd83HZZn2HAy6Wak7xIFNQ7ydvu+h7QPwkat?=
 =?us-ascii?Q?ZbrrrACCFeXiuMBznV2ecQHSAwMNY27w+67N6YJp0TVhbcuBfwOEJ6Nn4xan?=
 =?us-ascii?Q?aHR9aGhyPFOGNWEITnCuMX64kF2/IfSZc64rCx1FS9ECOJYoLgW2QEBJmFDd?=
 =?us-ascii?Q?OQ8RM75ptqUgLAYgKL6lWbIcHlRi8K7P3phxVeB417NG3k7pTCOQ2kTU7SqH?=
 =?us-ascii?Q?9r024wbAkcAYu9XoFCVpwr0q9vmger82947WpKvbBlnEzqx3CQCbX+D3Jbyo?=
 =?us-ascii?Q?Y3HIgFCa1Nv3yoQ83IxBl3Seb0K7BBbVbda1x3W3H2cVz1RwqZbP6GHFkg80?=
 =?us-ascii?Q?B9nA3kS7e1aEGQZG5aii6JMuxRSNw5Dox4SbRxMicgwu2VQgCh9GCJQTQ5p+?=
 =?us-ascii?Q?cl/q4rBWnQKRRcnM8HlbcbhLbxME4M6WGJB171jVHHBlApjsFy5aIDJwiZ6Y?=
 =?us-ascii?Q?z3kltKqEHFJb0dsjPqBnOxgIxC/bBDFBC3DyOOGgE++XuHXkJz7WJM6I+Fvp?=
 =?us-ascii?Q?GpxVweGh95BHw4h4qxPN4zeatQIdPvIpiuf/trytGu817tHS7L8hDvsZRw9T?=
 =?us-ascii?Q?juwwYRevCYcOFPs30xy1umkrw9SIZghnWihDO3b52oKVRut9EUObrDO36eV1?=
 =?us-ascii?Q?UPHPizignh0+IHpQl0IQg/cZWkLPzspFyjRn+AAbkTl2byyW4uh+yWficJwK?=
 =?us-ascii?Q?uc75VIOLTIkN9Dm/dHxsTM+A4EseiOjP1CNl7Sgmv0xpjKxroTSMl6qpvIVu?=
 =?us-ascii?Q?RN0n0fWQSx+cDc7V01QwpT/Wu/lKiD4zozXqwfn1HTuhCGzgUhY9vjumAro+?=
 =?us-ascii?Q?5W49491AY7j3ElrDkVkFMofX?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a43bb46b-a4d6-4726-c888-08d929df39d1
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Jun 2021 18:08:17.5850 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 584m8/aOjpFeWNQWmefwCqUr53hciek3xpN7URtN5L4ER6TDPCVWSeNpc/EjF52z0i49AP+wvdZaHwLMjq25ew==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN0PR10MB5317
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=10008
 signatures=668682
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 phishscore=0
 malwarescore=0 spamscore=0
 adultscore=0 suspectscore=0 mlxscore=0 mlxlogscore=999 bulkscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2104190000
 definitions=main-2106070125
X-Proofpoint-ORIG-GUID: 3ADihpQbMVxNsjXovS_Q4CR0YFWQvUGK
X-Proofpoint-GUID: 3ADihpQbMVxNsjXovS_Q4CR0YFWQvUGK
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=10008
 signatures=668682
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 impostorscore=0
 phishscore=0
 spamscore=0 malwarescore=0 clxscore=1015 lowpriorityscore=0
 priorityscore=1501 adultscore=0 mlxscore=0 mlxlogscore=999 bulkscore=0
 suspectscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2104190000 definitions=main-2106070125
Received-SPF: pass client-ip=156.151.31.85;
 envelope-from=daniel.kiper@oracle.com; helo=userp2120.oracle.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 MSGID_FROM_MTA_HEADER=0.001, RCVD_IN_DNSWL_MED=-2.3, RCVD_IN_MSPIKE_BL=0.001,
 RCVD_IN_MSPIKE_L3=0.001, SPF_HELO_PASS=-0.001,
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
X-List-Received-Date: Mon, 07 Jun 2021 18:08:34 -0000

The SECURITY file describes the GRUB project security policy.

It is based on https://github.com/wireapp/wire/blob/master/SECURITY.md

Signed-off-by: Alex Burmashev <alexander.burmashev@oracle.com>
Signed-off-by: Vladimir Serbinenko <phcoder@google.com>
Signed-off-by: Daniel Kiper <daniel.kiper@oracle.com>
---
v2 - suggestions/fixes:
   - mention the SECURITY file in the README file
     (suggested by Paul Menzel),
   - improve some wording in the SECURITY file
     (suggested by Paul Menzel).
---
 MAINTAINERS |  4 ++++
 README      |  4 ++++
 SECURITY    | 60 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
 3 files changed, 68 insertions(+)
 create mode 100644 SECURITY

diff --git a/MAINTAINERS b/MAINTAINERS
index 9eff2b8ab..45e870c78 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -8,6 +8,10 @@ Here is the list of current GRUB maintainers:
 
 The maintainers drive and overlook the GRUB development.
 
+If you found a security vulnerability in the GRUB please check the SECURITY
+file to get more information how to properly report this kind of bugs to
+the maintainers.
+
 The GRUB development happens on the grub-devel mailing list [1]. The latest
 GRUB source code is available at Savannah git repository [2].
 
diff --git a/README b/README
index b1aa79723..49ce15ea3 100644
--- a/README
+++ b/README
@@ -9,6 +9,10 @@ GRUB 2 data and program files.
 
 See the file MAINTAINERS for information about the GRUB maintainers, etc.
 
+If you found a security vulnerability in the GRUB please check the SECURITY
+file to get more information how to properly report this kind of bugs to
+the maintainers.
+
 Please visit the official web page of GRUB 2, for more information.
 The URL is <http://www.gnu.org/software/grub/grub.html>.
 
diff --git a/SECURITY b/SECURITY
new file mode 100644
index 000000000..2d2267858
--- /dev/null
+++ b/SECURITY
@@ -0,0 +1,60 @@
+Security Policy
+===============
+
+To report a vulnerability see "Reporting a Vulnerability" below.
+
+
+Security Incident Policy
+========================
+
+Security bug reports are treated with special attention and are handled
+differently from normal bugs. In particular, security sensitive bugs are not
+handled in public but in private. Information about the bug and access to it
+is restricted to people in the security group, the individual engineers that
+work on fixing it, and any other person who needs to be involved for organisational
+reasons. The process is handled by the security team, which decides on the people
+involved in order to fix the issue. It is also guaranteed that the person reporting
+the issue has visibility into the process of fixing it. Any security issue gets
+prioritized according to its security rating. The issue is opened up to the public
+in coordination with the release schedule and the reporter.
+
+
+Disclosure Policy
+=================
+
+Everyone involved in the handling of a security issue - including the reporter -
+is required to adhere to the following policy. Any information related to
+a security issue must be treated as confidential and only shared with trusted
+partners if necessary, for example to coordinate a release or manage exposure
+of clients to the issue. No information must be disclosed to the public before
+the embargo ends. The embargo time is agreed upon by all involved parties. It
+should be as short as possible without putting any users at risk.
+
+
+Supported Versions
+==================
+
+Only the most recent version of the GRUB is supported.
+
+While there's currently no bug bounty program we appreciate every report.
+
+
+Reporting a Vulnerability
+=========================
+
+The security report should be encrypted with the PGP keys and send to ALL email
+addresses listed below. Every vulnerability report will be assessed within
+72 hours of receiving it. If the outcome of the assessment is that the report
+describes a security issue, the report will be transferred into an issue on the
+internal vulnerability project for further processing. The reporter is updated
+on each step of the process.
+
+* Contact: Daniel Kiper <daniel.kiper@oracle.com> and
+           Daniel Kiper <dkiper@net-space.pl>
+* PGP Key Fingerprint: BE5C 2320 9ACD DACE B20D  B0A2 8C81 89F1 988C 2166
+
+* Contact: Alex Burmashev <alexander.burmashev@oracle.com>
+* PGP Key Fingerprint: 50A4 EC06 EF7E B84D 67E0  3BB6 2AE2 C87E 28EF 2E6E
+
+* Contact: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
+* PGP Key Fingerprint: E53D 497F 3FA4 2AD8 C9B4  D1E8 35A9 3B74 E82E 4209
-- 
2.11.0


