Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oyTMG-0003ye-KK
	for mharc-grub-devel@gnu.org; Fri, 25 Nov 2022 02:42:48 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <GLin@suse.com>) id 1oyTMF-0003yS-7o
 for grub-devel@gnu.org; Fri, 25 Nov 2022 02:42:47 -0500
Received: from mail-vi1eur04on062e.outbound.protection.outlook.com
 ([2a01:111:f400:fe0e::62e]
 helo=EUR04-VI1-obe.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <GLin@suse.com>) id 1oyTMC-0005NT-Sb
 for grub-devel@gnu.org; Fri, 25 Nov 2022 02:42:46 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=EIZAR8mXWy78WlZH10CnV45/TAPD3HcKaK3AfDYNWhO2TGsjdeHsnjbnSWH3vLlP7u/Xy5VywuuthblpQjNFpXixg7oolDAKIVXOUTGWPGQUeC9tarmjRqDjngJTBPezqcf29drS6N+6QxKqicSGMv2eTsO+RV4zhr0AejWWIlZTmIMo4yB8YYhWw6jWkJPf/XT4s+EkxlI1ZkLJmai5OukX7Gyl9l71mRp67WLVwTOrlcNm51N+MxGFZBJapkkbjFcD9YHCjDHzl8aVDyrDjjECjaaGcw8iKazZygjYTX//N6KgLVgoSYOL4RnZBHa8sPQMPNtX9djjtpIrd+Ao8Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=S08TZAxvJvJMAYYNtO1eEwaX9F58c7edH9QUBtfHMyU=;
 b=BokEVAhvq//CnV3tyX63Q0rsNxZBq5t+15frIAxpQfCBJRHCzFShCc5FupXPH3nE6XZWlxxGb/VM6fYyMfJ0PAYqpuuqsElfTIjiBcDbv4IC7QYeLiC2qdfA4jcxhrKIYWJ7ITqgLSr4NeF9umfDANatgG5aEcpPcyFSCeHxOo0W8ueAEXNVoVLz5g1NtAKd06Hca1K8+LWjpnoprWagoIaqgTY7xfwHXXPtUM1Rt1fjI3X6m3s4m6BAzCWGvPaKwBld0xmAEMzwEZehhWuLs9bd7WXEVy1FUFzNAm+ycDUzjSptK38r+QWTnvdyR3au6LRbJByrLSLAYwupEWmi7w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=suse.com; dmarc=pass action=none header.from=suse.com;
 dkim=pass header.d=suse.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=S08TZAxvJvJMAYYNtO1eEwaX9F58c7edH9QUBtfHMyU=;
 b=PpYdkElckXk42eoH2GxydKCmOaBmzzTSUM3tDC31+zSWE9OGQMm4uHCkKwz1kkWxfiicyrVi3RHthdrRTFsOUq643h+C8AnHDwwRb4AwNGA0l142NQ1UhJj3Fx6WjmZlc6+OhcBYuD3aiWHZg+5Q/tvL+F8J+iwSY843nQJyA9n7YJ6EnYUj39b8eA9q21A2FlnCFkZgD8U0w4gUIXupugsvP/BqSelXF2eqDdnTfR6V2apz8Q/rmYK166RLSvjTA2L6wr1Eejae2oDVj2zbWUXDWhV6N+7vGCYcPFO1aSp8vJoJnCfFy+X+mgF9hFOFbc4EA8FlGq8sJ59K+FDkxw==
Authentication-Results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=suse.com;
Received: from DBBPR04MB6140.eurprd04.prod.outlook.com (2603:10a6:10:c7::18)
 by PA4PR04MB9440.eurprd04.prod.outlook.com (2603:10a6:102:2ac::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.5857.19; Fri, 25 Nov
 2022 07:37:39 +0000
Received: from DBBPR04MB6140.eurprd04.prod.outlook.com
 ([fe80::c3d7:a3aa:ceaa:6acf]) by DBBPR04MB6140.eurprd04.prod.outlook.com
 ([fe80::c3d7:a3aa:ceaa:6acf%4]) with mapi id 15.20.5834.015; Fri, 25 Nov 2022
 07:37:39 +0000
From: Gary Lin <glin@suse.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v2] loader: Ensure the newc pathname is NULL-terminated
Date: Fri, 25 Nov 2022 15:37:35 +0800
Message-Id: <20221125073735.23638-1-glin@suse.com>
X-Mailer: git-send-email 2.35.3
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: FR2P281CA0063.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:93::19) To DBBPR04MB6140.eurprd04.prod.outlook.com
 (2603:10a6:10:c7::18)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DBBPR04MB6140:EE_|PA4PR04MB9440:EE_
X-MS-Office365-Filtering-Correlation-Id: 55ba96f6-2ce9-465d-de90-08daceb7edad
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: Y6ozMwiQ/+47z2cwnoFYn0meS2p22ozDc6V1VVQlNmoX9Y0y2iEGEtwvvykna0pjvXakeQCE9zmXod5nicAxoL3Wbc4WEsampssNcftrPPU3TDkKEciZO38XhbXR4rXNHYtX/JP8S886hWogRbpBGozTxXS1EeB3S+K8GpSVAzRrR3+7eliQiY6Ufu4IGid1XHf+Aqlui6Fe75dekYV6RyOW67GuT9mxBwOV+hRuusOFUCcS+kUA+b6PA2PKrt4nldWUAj/SC9x4k7jW4hwatVv8lZehljsRzcQ5AO1Ub69E/JbIEZCyGzS0QnO+9if7k8cnxOfc71NW3SJ/lRRsoHsWevKeu3xqHPAQvXkRhilmnHucaUawlygoSbo/m1hlINUMesGzJDagI6bCOz6+YlHKH9ZPaTs4jEpdRTPj6UyEtjUPOvNS8ZJu4HiO6cPbEq8aBGYZS0FyMkcC8HuiE7HbXYVmlZ9ShN7rQwC1CJ0iMnqi6eQXWLSjbHnMlcnGbXRGAktnRMtTVgF9NO8ylunSZTiF6EpzKiIsoWh2IWX3sPtM45iymG+NydpdAHnZRxEgsey8ItNxAKHGaKO/JKbb1HlDt3NxHfPeCe+d0tCiQ49bw81vwFIiUzVUkErE
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DBBPR04MB6140.eurprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230022)(346002)(376002)(366004)(396003)(136003)(39860400002)(451199015)(36756003)(86362001)(6666004)(26005)(6916009)(6486002)(8936002)(5660300002)(478600001)(41300700001)(2906002)(316002)(66476007)(66946007)(66556008)(8676002)(1076003)(38100700002)(186003)(2616005)(6512007)(6506007)(83380400001);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?MPiWuRDRgC0NH+q1JrLOFSuooR6iW1H2uw8r+tLVQ0B/zxdsg2rQOKI1Dq0P?=
 =?us-ascii?Q?vC4OY+4aq6+hkMlW2VbU1h9cpoCFxxWWGywKfzYUCYJFXx+1qxgeEJYh70x7?=
 =?us-ascii?Q?azoeKGhf1pOt943Cz7HT1iH/Fut78lx0kVH6toa1ssx1FJZfCGt7zcc7TuPy?=
 =?us-ascii?Q?6cTjcUcCa5DyAk2BN5XxEtQNan3Ldw0w4wvpi6lZbr+m/bA1JbO6T+sIATwg?=
 =?us-ascii?Q?apedQcenktdSxb/fayLBDA6kjs6dOVez64feHrIw1TPaUTeGRSPmTww2RRtU?=
 =?us-ascii?Q?NMUDXyRSP619/WvjSCgZfBLMcBNRCx//vRkL4pf1I1J4heTusgF8zj92bu7z?=
 =?us-ascii?Q?h9uP04oZ9htVBuHBo82RiLjt1IJjB8gMjyZxjFrkqIxwC2DhJmfviVm/s9tc?=
 =?us-ascii?Q?2EiUIBvgvPBOuz8K1exZxXniYdpQRD+yWN4npid8n3Q2P6dadeMtYzxcV05r?=
 =?us-ascii?Q?veUrEilTV0/pAm2kDjmMGzrVD2D986yNJmxIZQTh6kJtT/nTOolsdZ/aquHx?=
 =?us-ascii?Q?p98suSIJc3D7h3ryIvDuNVRkP+C66TR3nwkB3CphbS3qaLG0ze1ApmVXrFeO?=
 =?us-ascii?Q?LFxzTWCcutMyjJHkTcNT9710OuyBWrXgzuwI4qj+dGNLVbFdTcJhSmuW/mCy?=
 =?us-ascii?Q?UO35OTeGr3vy3LtTrBs0nmYozjkbeWz6Xawb03rAva7hVq9yCc5G+pLcOI1K?=
 =?us-ascii?Q?Py+Ters0FSPHiAoamRnAQj6nByA/FPghinfR3wKl1+mR8MJplCJzG9LQnfLy?=
 =?us-ascii?Q?7BvKJekECBZbgH2oXDgzcg2qIcbqCbedqPFgYIF6A7xswlj6N3zoLBksIAK6?=
 =?us-ascii?Q?OeBNrWcwnDJG6EL9ogZv+sTzBqlL7nAZKJ9HSgSrZxKsGBC9/F3e6YSYDpdQ?=
 =?us-ascii?Q?3mq2pZUhuIyyG6V4+e9XGT19Q2kRLu9TCSEOAqpwFuPyOVb/gg6jDHb634bq?=
 =?us-ascii?Q?y5bDKPHppuRpLQWiuhZRS+UvQTHYum6vSCroM0lJts4YMQ61q1zV1V51kDnb?=
 =?us-ascii?Q?hJrg9SYifqL3UxPqziQET/SN10+Gg3YkDYhpGWSjSw3TlkF+H7LuOh5l4Pyb?=
 =?us-ascii?Q?SKxswtQCN9S7eF0eWIRxuqqk4zMQUuWx+tUf4rLWEneF29Lrc0q8tF+s3FAM?=
 =?us-ascii?Q?QjN8uRAp6pJhNZbM9G4YSfHtoOBnd/WleKhV8FDTelBJHe8C57+uLHucq4VQ?=
 =?us-ascii?Q?G8jZo5K1RwSa7Twa70CZcfDrIlGoIWFQOlrjGUP0SOngYZlow6Kc8tcA6Y5S?=
 =?us-ascii?Q?1Xes4LC3hn8QVVmXos18QvQ9QR0RIWHn3wdk1JoUtpvEODkgel9uune97BTh?=
 =?us-ascii?Q?nN4aZY3uHGMc2e23G/zQ5Ma9VBFfch2qTlhUOlbCbGvTB+ePw4K6cKYSYwBK?=
 =?us-ascii?Q?f6mz/KwsaI2SzhuYDsEj46Qn4FOJi3zVkAZz6TbtD0LjTxZuz8E5WLw+iNB1?=
 =?us-ascii?Q?7UJ47ah0ZHN8fjqxqHKnyCNTIJ6zRJ87TKDz1/p3jfmY6pLC371gcXjsJiwo?=
 =?us-ascii?Q?7uvl6RrZOjyUArCkwBd1w+Ks1mhcZ4xuMEaeYwVH8LCOXS9ilgPvuCozNuRA?=
 =?us-ascii?Q?yjyFc4qIi5rkhEPQ89w=3D?=
X-OriginatorOrg: suse.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 55ba96f6-2ce9-465d-de90-08daceb7edad
X-MS-Exchange-CrossTenant-AuthSource: DBBPR04MB6140.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 25 Nov 2022 07:37:39.1403 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: f7a17af6-1c5c-4a36-aa8b-f5be247aa4ba
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: JR/FE+NezSdWoQdZaRcRZTauoKAfV36fmTxiCsDkD0BFC7OapQM4oQyN33j77QYG
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA4PR04MB9440
Received-SPF: pass client-ip=2a01:111:f400:fe0e::62e;
 envelope-from=GLin@suse.com;
 helo=EUR04-VI1-obe.outbound.protection.outlook.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_PASS=-0.001,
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
X-List-Received-Date: Fri, 25 Nov 2022 07:42:47 -0000

Per "man 5 cpio", the namesize in the cpio header includes the trailing
NUL byte of the pathname and the pathname is followed by NUL bytes, but
the current implementation ignores the trailing NUL byte when making
the newc header. Although make_header() tries to pad the pathname string,
the padding won't happen when strlen(name) + sizeof(struct newc_head)
is a multiple of 4, and the non-NULL-terminated pathname may lead to
unexpected results.

Assume that a file is created with 'echo -n aaaa > /boot/test12' and
loaded by grub2:

    linux /boot/vmlinuz
    initrd newc:test12:/boot/test12 /boot/initrd

The initrd command eventually invoked grub_initrd_load() and sent
't''e''s''t''1''2' to make_header() to generate the header:

00000070  30 37 30 37 30 31 33 30  31 43 41 30 44 45 30 30  |070701301CA0DE00|
00000080  30 30 38 31 41 34 30 30  30 30 30 33 45 38 30 30  |0081A4000003E800|
00000090  30 30 30 30 36 34 30 30  30 30 30 30 30 31 36 33  |0000640000000163|
000000a0  37 36 45 34 35 32 30 30  30 30 30 30 30 34 30 30  |76E4520000000400|
000000b0  30 30 30 30 30 38 30 30  30 30 30 30 31 33 30 30  |0000080000001300|
000000c0  30 30 30 30 30 30 30 30  30 30 30 30 30 30 30 30  |0000000000000000|
000000d0  30 30 30 30 30 36 30 30  30 30 30 30 30 30 74 65  |00000600000000te|
                                                                  ^namesize
000000e0  73 74 31 32 61 61 61 61  30 37 30 37 30 31 30 30  |st12aaaa07070100|
                   ^^ end of the pathname

Since strlen("test12") + sizeof(struct newc_head) is 116 = 29 * 4,
make_header() didn't pad the pathname, and the file content followed
"test12" immediately. This violates the cpio format and may trigger such
error during linux boot:

    Initramfs unpacking failed: ZSTD-compressed data is trunc

To avoid the potential problems, this commit counts the trailing NUL byte
in when calling make_header() and adjusts the initrd size accordingly.

Now the header becomes

00000070  30 37 30 37 30 31 33 30  31 43 41 30 44 45 30 30  |070701301CA0DE00|
00000080  30 30 38 31 41 34 30 30  30 30 30 33 45 38 30 30  |0081A4000003E800|
00000090  30 30 30 30 36 34 30 30  30 30 30 30 30 31 36 33  |0000640000000163|
000000a0  37 36 45 34 35 32 30 30  30 30 30 30 30 34 30 30  |76E4520000000400|
000000b0  30 30 30 30 30 38 30 30  30 30 30 30 31 33 30 30  |0000080000001300|
000000c0  30 30 30 30 30 30 30 30  30 30 30 30 30 30 30 30  |0000000000000000|
000000d0  30 30 30 30 30 37 30 30  30 30 30 30 30 30 74 65  |00000700000000te|
                                                                  ^namesize
000000e0  73 74 31 32 00 00 00 00  61 61 61 61 30 37 30 37  |st12....aaaa0707|
                      ^^ end of the pathname

Besides the trailing NUL byte, make_header() pads 3 more NUL bytes, and
the user can safely read the pathname without a further check.

To conform to the cpio format, the headers for "TRAILER!!!" are also
adjusted to include the trailing NUL byte, not ignore it.

Signed-off-by: Gary Lin <glin@suse.com>
---
v2:
  - Fix the indentation
  - Add more details in the commit comment
  - Comment grub_strndup() in insert_dir()
  - Add the missing size adjustment in grub_initrd_load()
---
 grub-core/loader/linux.c | 27 +++++++++++++++++++--------
 1 file changed, 19 insertions(+), 8 deletions(-)

diff --git a/grub-core/loader/linux.c b/grub-core/loader/linux.c
index 830360172..2b5c42f74 100644
--- a/grub-core/loader/linux.c
+++ b/grub-core/loader/linux.c
@@ -127,12 +127,23 @@ insert_dir (const char *name, struct dir **root,
 	  n->name = grub_strndup (cb, ce - cb);
 	  if (ptr)
 	    {
+	      /*
+	       * Create the substring with the trailing NUL byte
+	       * to be included in the cpio header
+	       */
+	      char *tmp_name = grub_strndup (name, ce - name);
+	      if (!tmp_name) {
+		grub_free (n->name);
+		grub_free (n);
+		return grub_errno;
+	      }
 	      grub_dprintf ("linux", "Creating directory %s, %s\n", name, ce);
-	      ptr = make_header (ptr, name, ce - name,
+	      ptr = make_header (ptr, tmp_name, ce - name + 1,
 				 040777, 0);
+	      grub_free (tmp_name);
 	    }
 	  if (grub_add (*size,
-		        ALIGN_UP ((ce - (char *) name)
+		        ALIGN_UP ((ce - (char *) name + 1)
 				  + sizeof (struct newc_head), 4),
 			size))
 	    {
@@ -191,7 +202,7 @@ grub_initrd_init (int argc, char *argv[],
 		  grub_initrd_close (initrd_ctx);
 		  return grub_errno;
 		}
-	      name_len = grub_strlen (initrd_ctx->components[i].newc_name);
+	      name_len = grub_strlen (initrd_ctx->components[i].newc_name) + 1;
 	      if (grub_add (initrd_ctx->size,
 			    ALIGN_UP (sizeof (struct newc_head) + name_len, 4),
 			    &initrd_ctx->size) ||
@@ -205,7 +216,7 @@ grub_initrd_init (int argc, char *argv[],
 	{
 	  if (grub_add (initrd_ctx->size,
 			ALIGN_UP (sizeof (struct newc_head)
-				  + sizeof ("TRAILER!!!") - 1, 4),
+				  + sizeof ("TRAILER!!!"), 4),
 			&initrd_ctx->size))
 	    goto overflow;
 	  free_dir (root);
@@ -233,7 +244,7 @@ grub_initrd_init (int argc, char *argv[],
       initrd_ctx->size = ALIGN_UP (initrd_ctx->size, 4);
       if (grub_add (initrd_ctx->size,
 		    ALIGN_UP (sizeof (struct newc_head)
-			      + sizeof ("TRAILER!!!") - 1, 4),
+			      + sizeof ("TRAILER!!!"), 4),
 		    &initrd_ctx->size))
 	goto overflow;
       free_dir (root);
@@ -297,14 +308,14 @@ grub_initrd_load (struct grub_linux_initrd_context *initrd_ctx,
 	    }
 	  ptr += dir_size;
 	  ptr = make_header (ptr, initrd_ctx->components[i].newc_name,
-			     grub_strlen (initrd_ctx->components[i].newc_name),
+			     grub_strlen (initrd_ctx->components[i].newc_name) + 1,
 			     0100777,
 			     initrd_ctx->components[i].size);
 	  newc = 1;
 	}
       else if (newc)
 	{
-	  ptr = make_header (ptr, "TRAILER!!!", sizeof ("TRAILER!!!") - 1,
+	  ptr = make_header (ptr, "TRAILER!!!", sizeof ("TRAILER!!!"),
 			     0, 0);
 	  free_dir (root);
 	  root = 0;
@@ -327,7 +338,7 @@ grub_initrd_load (struct grub_linux_initrd_context *initrd_ctx,
     {
       grub_memset (ptr, 0, ALIGN_UP_OVERHEAD (cursize, 4));
       ptr += ALIGN_UP_OVERHEAD (cursize, 4);
-      ptr = make_header (ptr, "TRAILER!!!", sizeof ("TRAILER!!!") - 1, 0, 0);
+      ptr = make_header (ptr, "TRAILER!!!", sizeof ("TRAILER!!!"), 0, 0);
     }
   free_dir (root);
   root = 0;
-- 
2.35.3


