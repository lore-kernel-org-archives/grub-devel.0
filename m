Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lo72q-0000Md-6o
	for mharc-grub-devel@gnu.org; Tue, 01 Jun 2021 12:15:08 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:35956)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lo72p-0000MM-FU
 for grub-devel@gnu.org; Tue, 01 Jun 2021 12:15:07 -0400
Received: from userp2130.oracle.com ([156.151.31.86]:50362)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lo72n-0002ON-5J
 for grub-devel@gnu.org; Tue, 01 Jun 2021 12:15:07 -0400
Received: from pps.filterd (userp2130.oracle.com [127.0.0.1])
 by userp2130.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 151GBQ8R157478;
 Tue, 1 Jun 2021 16:14:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : cc :
 subject : date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2020-01-29;
 bh=PMDD6spO99Fg67AuZ0t5Q1tBoJmuoBJ/S/4JyTmxsDE=;
 b=xc3guS9pAgZgKjikIinaPvmrK+mykxVjp1hXGqZS2fSIE+FJ0A6eY2TmIBzhB+YFkdUh
 9hVL7dm9HT/0YwvnyItCSKKnoUaW6BD6wUcHKuufV3JB+s4Vjj7625UlB/fYIvkntp4j
 8sh5QM5IbWSDWIKfcszXg2lOBmzEIJxgJnATBQpbS/bBRXW1dm1g3GGoJpHg4Jbvakyp
 38a3t3/0xh7CgISK0KAXqm+PNqA1JWfOCpbpmFV74y5HzgRVwD8mSWHlVBBfIe8q4TIS
 sJPEitJbpgW8MNYPuuwH/Yjn/3+I131+NzWHlX6t2z0F4zHVj8zydwTFMLLRq7aJ5lyy sw== 
Received: from userp3020.oracle.com (userp3020.oracle.com [156.151.31.79])
 by userp2130.oracle.com with ESMTP id 38ud1se3a1-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 01 Jun 2021 16:14:53 +0000
Received: from pps.filterd (userp3020.oracle.com [127.0.0.1])
 by userp3020.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 151GAcWf051877;
 Tue, 1 Jun 2021 16:14:52 GMT
Received: from nam12-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam12lp2173.outbound.protection.outlook.com [104.47.59.173])
 by userp3020.oracle.com with ESMTP id 38uycrdy6j-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 01 Jun 2021 16:14:52 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=JrjSb/6Mst9tnba5UcpVE0n3EfANmPXTdrZB8+EimV+Wa0lT/WXh5h7lse2SYCZ0O0GE4T6r82hSetudHAMYwmcumrftn+o64fp2nu0UumNkzxY/mxgtyD2G8CLYIlr2ZFqVCPvYdpqA2Q+IKKI6kltf1mXI9xWjjyeD9YsX3eYp//PGovCpAlbhypsqNEkOPRa/l9LWRIdmIRG8IHDUaM0CL9hO2IjfAUATUe3fJZMyYch5mFaXlG53/l1Z9uifl81o5FecEZCANj0H2/22SxhM5A+VD1qZOHeKbl83QWdnqRdSShPVbnGmyVwKnZl3lIq9ycaj821IjUQoqPA5WA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=PMDD6spO99Fg67AuZ0t5Q1tBoJmuoBJ/S/4JyTmxsDE=;
 b=DWrmWp0RweppUC+1bZ6j/JwlcQdiLZde6zULg1O6d5B8zQHRYiTM7SFMLTLZNKqLKoYSF4V6H3x+hkkWLJLkkZNN5Eu6gIWd4kYOPs/3NOQ8cg+Jlwamb0hLvn5Fat6aG6bLjFXDeecYHFSupFEiC4qLI3BsS0Bb8ElWch8RE6KXbG8qjlbihamElPZ8fR+jmuZ1t+I46Zjb7plVx6vyO2daqPJ+91ei+Uk3ZLmlrJYXuc3pKxF++7B5HEulIAPLg1j8muu5sua9CTtZHzyLVj/mtwfV8XIPT/Fr6F+2xfehUVFpP+7DTMzeIwpEaGyhBSYW7YG1b6hGh3zVNzR8gA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=PMDD6spO99Fg67AuZ0t5Q1tBoJmuoBJ/S/4JyTmxsDE=;
 b=xgBJrMhySzqXDb+cxdcAvLq4SWverr2kwsxCV24vybgs57G1kZ7FJQxXBP/Ex8tywQoEdLoUU2rsVNpMWfm3fd2Fd+sFL2yns1RTK0pDQSRwOW10JTqVC8UxVeBO7k5w2X66We/0xULOcuJ79KZI5C9FY1FzO+d7Kh6JnqUmG3A=
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN8PR10MB3361.namprd10.prod.outlook.com
 (2603:10b6:408:d1::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.4173.22; Tue, 1 Jun
 2021 16:14:50 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::ed56:7043:6d81:8547]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::ed56:7043:6d81:8547%4]) with mapi id 15.20.4173.030; Tue, 1 Jun 2021
 16:14:50 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Cc: alexander.burmashev@oracle.com, eric.snowberg@oracle.com,
 jan.setjeeilers@oracle.com, john.haxby@oracle.com,
 kanth.ghatraju@oracle.com, konrad.wilk@oracle.com,
 chris.coulson@canonical.com, cjwatson@debian.org, javierm@redhat.com,
 mbenatto@redhat.com, leif@nuviainc.com, pjones@redhat.com,
 steve@einval.com, xnox@ubuntu.com
Subject: [PATCH 1/2] MAINTAINERS: Add MAINTAINERS file
Date: Tue,  1 Jun 2021 18:13:58 +0200
Message-Id: <20210601161359.20991-2-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <20210601161359.20991-1-daniel.kiper@oracle.com>
References: <20210601161359.20991-1-daniel.kiper@oracle.com>
Content-Type: text/plain
X-Originating-IP: [84.10.22.86]
X-ClientProxiedBy: AM6P191CA0070.EURP191.PROD.OUTLOOK.COM
 (2603:10a6:209:7f::47) To BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38)
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
Received: from tomti.i.net-space.pl (84.10.22.86) by
 AM6P191CA0070.EURP191.PROD.OUTLOOK.COM (2603:10a6:209:7f::47) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.20.4173.20 via Frontend Transport; Tue, 1 Jun 2021 16:14:47 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 9219c122-508f-420e-6404-08d925186188
X-MS-TrafficTypeDiagnostic: BN8PR10MB3361:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN8PR10MB33614E39D2763EDAF6DDCE61E33E9@BN8PR10MB3361.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:6790;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: q39aN9UvV0GpHbx5k49N4Q6IjZQdWpknVWZfcQTFLLuV36pRT5+UglTmH+NWS917wDWHmvV7VpP6AY6aRcyfC6BB/IJVb0OP994W/vz1SfqK67sbjeNwV6iEfp/RHzFUHgxYvdXYm66Q1qeFvuqcnDihLJ3XwUwKyxFaZgtdg9jCTpMuHi+7jo6QBLerJ+8S27DgIo3HpZ52VUj8WQMxyXriX6HN/fnt565TsTaWZcNFLsKWgz8ao+X+thedROV9TIaEYFBwrdq1bWV7k/8gD9YCZv5ud6QQtIfhPy54EegwzKO05E8am8W7MmHt4fIiQv4xiUVB4YgcmAGakyUpOTp6wD/mCeizTnCRbDLhjrkRHoy8P5zOkUyPWImD34E0MFh2JcWKLTcidyzoESIDdRpu43VZDdys9j+54RXGS8JU6FfiwdN5G8dbUk5cNy5VEqEwXL81ATmAlR1g1S3NSix62BEKJLVVbuuzdHiSoxsuVQGNCaTLtIAkyeZxxvSaj1nNqnztt8cBsSEaR0LpOrXDw2i+YyjFDsE5ovGVVxnj7JOJIG7r2lEqNlxBo2GYtDUfAPMsB+orbb7FNCqCuRoTrsl6Sjp/sXQobpfpTnYlCKACv3X4E1wjiJuYbaZUF6QpgTz2XnmV/77YxVU9hnsRhVBNP378Tt4ZJw/4iPIXEtTYphsjuE7Ak3l08n5xaT8CAMoRTxv+JfggOcGiCbusouwDUKzS4GWmGOEXWfm+cGqtt75YCvVH41x7xk41waW+ehgfjVlS1AItJIB16KPFW1Fv19OnSdPlb5AvWezw37yq3QtIDZpG2CPtl9mm
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(396003)(346002)(136003)(366004)(376002)(39860400002)(2906002)(478600001)(38100700002)(38350700002)(52116002)(6506007)(5660300002)(16526019)(6486002)(6512007)(2616005)(44832011)(6666004)(4326008)(6916009)(8676002)(36756003)(1076003)(316002)(8936002)(966005)(186003)(66556008)(66476007)(26005)(66946007)(956004)(86362001);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?gyLdWxzX4EBAmFrdqDDdOUwBdq2s7hg5agdZvkYoG6rFVA5/umeOVJoud20q?=
 =?us-ascii?Q?1T/IhoiFTJ/81K1QIuffOrXkqoOYOO9HyB4NQnBcxg9eneuAmdhoxE0V0zG1?=
 =?us-ascii?Q?NYVhBKornLeumSnv0WtQmd75ZF2HLer03F9A+RklrShHIY1MKNnJndd6cdmu?=
 =?us-ascii?Q?pTX9iqJvG6Rsr0UPYvJ3RN1rQ8mxjjOOf0ri96++3vKScnZVryp9agOOk+uf?=
 =?us-ascii?Q?cbVyZec8GDw0RoRY1+lgA2onjaCgGd1HSAa61hLAWtAXsnTSw5r0jqzCSTQZ?=
 =?us-ascii?Q?Gog+h+4oMrZ+qSmOgDNIbfmAZPKDBg7/MEC2F9rxqcmXtLiqIE7k+C4mQFUR?=
 =?us-ascii?Q?Dc/3V3dJV5rWFQ9dnCTAPpqPEiMSVs9Ns9Vpp6sWhDpni3VjRddTJMf03HTX?=
 =?us-ascii?Q?jBgpe6u15Nhsh50465zY9lxQgR1DYkqj7zMqvBI+3RnNTnH6HUr6JZaa2FWc?=
 =?us-ascii?Q?Vs7KzI0BwMP74FWZjVRJaEx0beq5WMxRT5FDgdx3o8ax+pZtnKGHfhEzGayP?=
 =?us-ascii?Q?4ePspiSWOHYbiqpAnPBsuu1ZB1hiDxEoS0XK9Oq6ubaIpy9LF4M6nCDfgv4j?=
 =?us-ascii?Q?cUktMLRUbeR8S2FcAw1CFddhIqh2N6jPIAPpRjHBIO65xMXrsZPnmlP8SRin?=
 =?us-ascii?Q?HYeGzt5CxN2wm0mQB0vQoUTTuEiiW66IPydKFJ5Gaao/v7vzo+G8/JVXr2Jk?=
 =?us-ascii?Q?IywHyu9p/KUkZ7cku6EkDNwo5p8e9LGnSsJXtVNXmp7EWIhlfzcIURmZLt+a?=
 =?us-ascii?Q?fXlPJMmCXlPk3LoJtUO3Lsue7Ox3MVwDwGhTzoAg4DD+oTuDKJq9CfiuF5Qg?=
 =?us-ascii?Q?YKxpOfpEWO/wIG6tU/uPtlUu5s778JdMC2JAWKeM2CTGL7RbxMJXkt7GWwK9?=
 =?us-ascii?Q?iXpQkZEI3ZVEdI1QgHiTfkfPoETP9pTTE7HtotjV8Ouw9q6Y1hPI7oXb9VMM?=
 =?us-ascii?Q?ipMvmV4Clnv/Uxaeuk+a3giVr2EZeNMsL7hVdh19mdmeSMfkbvRlQoanN+yI?=
 =?us-ascii?Q?y47MCGYOpeT1Jh6Psf3J6a5kw+vx3X8enR1nnqTfdhnN0aKPteuA5mBSIxEh?=
 =?us-ascii?Q?Dx3wRZAY8yQTBcwlPNFd1bFA6yDun8oJcsuKNxnn4eQj0nWo3IzxH2IA9hU+?=
 =?us-ascii?Q?24xCrTGB/A2DsbFiBm0Y4oWnRg4dRj6y8/SjlDr2nTlhvwd4AD50YyC+gLiW?=
 =?us-ascii?Q?i3eC9clup6PN9VKZf2gk5UgNrpnWk2//s4DBzX8IFjX2j+ZsuDCjDcsUUuYL?=
 =?us-ascii?Q?Qt7kTfGc1xs8IoeXeTZ1D0qGXDvV3yHQk/V6kWkmzpUNNrlKzZJR8CTv9rAw?=
 =?us-ascii?Q?WZoVN20s1E0s+RwACZh17jUu?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9219c122-508f-420e-6404-08d925186188
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Jun 2021 16:14:49.9194 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: KjJ4dNtdU03IgBfBbFvsJwBWDFPOaIYYzfTPple3lcWOYY0fRiPtiWOduJKBhVGhvhKQphskgndHydrqW8l39Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN8PR10MB3361
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=10002
 signatures=668682
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 spamscore=0 malwarescore=0
 phishscore=0 mlxlogscore=999 suspectscore=0 bulkscore=0 mlxscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2104190000
 definitions=main-2106010110
X-Proofpoint-ORIG-GUID: 5sqhLw0T88qPFmB5OTsgsdfMfwr0j8jJ
X-Proofpoint-GUID: 5sqhLw0T88qPFmB5OTsgsdfMfwr0j8jJ
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=10002
 signatures=668682
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxscore=0
 priorityscore=1501
 suspectscore=0 phishscore=0 lowpriorityscore=0 mlxlogscore=999
 malwarescore=0 clxscore=1015 spamscore=0 impostorscore=0 adultscore=0
 bulkscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2104190000 definitions=main-2106010110
Received-SPF: pass client-ip=156.151.31.86;
 envelope-from=daniel.kiper@oracle.com; helo=userp2130.oracle.com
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
X-List-Received-Date: Tue, 01 Jun 2021 16:15:07 -0000

The MAINTAINERS file provides basic information about the GRUB project
and its maintainers.

Signed-off-by: Alex Burmashev <alexander.burmashev@oracle.com>
Signed-off-by: Vladimir Serbinenko <phcoder@google.com>
Signed-off-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 MAINTAINERS | 31 +++++++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 MAINTAINERS

diff --git a/MAINTAINERS b/MAINTAINERS
new file mode 100644
index 000000000..41fdf5a04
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
+[2] http://git.savannah.gnu.org/gitweb/?p=grub.git&view=view+git+repository
+[3] https://lists.gnu.org/mailman/listinfo/help-grub
-- 
2.11.0


