Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1e2t6k-0002p9-Rm
	for mharc-grub-devel@gnu.org; Fri, 13 Oct 2017 02:06:06 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:55117)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Dennis.Chen@arm.com>) id 1e2pYu-0004Jk-DZ
	for grub-devel@gnu.org; Thu, 12 Oct 2017 22:18:57 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <Dennis.Chen@arm.com>) id 1e2pYp-0002wI-FJ
	for grub-devel@gnu.org; Thu, 12 Oct 2017 22:18:56 -0400
Received: from mail-db5eur01on0074.outbound.protection.outlook.com
	([104.47.2.74]:39392
	helo=EUR01-DB5-obe.outbound.protection.outlook.com)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <Dennis.Chen@arm.com>) id 1e2pYp-0002vX-18
	for grub-devel@gnu.org; Thu, 12 Oct 2017 22:18:51 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=armh.onmicrosoft.com; 
	s=selector1-arm-com;
	h=From:Date:Subject:Message-ID:Content-Type:MIME-Version;
	bh=ld+fUdGAGK19SnK04CxeVmVCp0nmCwepke+rSvy01X8=;
	b=jje22LSj0jalMdqVvDLQUola6kVKPV18ieVLuTRfTdZmZYMn2ThJdTXwZ6VqRUYE8wLNai0X/hZzvIqXxnO5d/Hhf7dvf8FAJhR1Y2+oJIu0QU13jZCPsdTmYdL65P80338eht9GNVZzyjO/rrHDbsz2FZsJIp15nJxZYv50jp8=
Received: from HE1PR0802CA0019.eurprd08.prod.outlook.com (2603:10a6:3:bd::29)
	by DB5PR0801MB1525.eurprd08.prod.outlook.com (2603:10a6:0:3a::19)
	with Microsoft SMTP Server (version=TLS1_2,
	cipher=TLS_ECDHE_RSA_WITH_AES_256_CBC_SHA384_P256) id 15.20.77.7;
	Fri, 13 Oct 2017 02:18:47 +0000
Received: from DB5EUR03FT017.eop-EUR03.prod.protection.outlook.com
	(2a01:111:f400:7e0a::201) by HE1PR0802CA0019.outlook.office365.com
	(2603:10a6:3:bd::29) with Microsoft SMTP Server (version=TLS1_2,
	cipher=TLS_ECDHE_RSA_WITH_AES_256_CBC_SHA384) id 15.20.56.11 via
	Frontend Transport; Fri, 13 Oct 2017 02:18:47 +0000
Authentication-Results: spf=pass (sender IP is 217.140.96.140)
	smtp.mailfrom=arm.com; gnu.org; dkim=none (message not signed)
	header.d=none; gnu.org;
	dmarc=bestguesspass action=none header.from=arm.com; 
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
	217.140.96.140 as permitted sender) receiver=protection.outlook.com;
	client-ip=217.140.96.140; helo=nebula.arm.com;
Received: from nebula.arm.com (217.140.96.140) by
	DB5EUR03FT017.mail.protection.outlook.com (10.152.20.114) with
	Microsoft SMTP Server (version=TLS1_0,
	cipher=TLS_ECDHE_RSA_WITH_AES_256_CBC_SHA_P384) id
	15.20.77.10 via Frontend Transport; Fri, 13 Oct 2017 02:18:46 +0000
Received: from dennis-ws.shanghai.arm.com (10.1.2.79) by mail.arm.com
	(10.1.105.66) with Microsoft SMTP Server id 14.3.294.0; Fri, 13 Oct 2017
	03:18:22 +0100
From: Dennis Chen <dennis.chen@arm.com>
To: <grub-devel@gnu.org>
CC: <nd@arm.com>, Dennis Chen <dennis.chen@arm.com>
Subject: [PATCH] video: Allow to set pure 'text' mode in case of EFI
Date: Fri, 13 Oct 2017 10:18:17 +0800
Message-ID: <1507861097-16783-1-git-send-email-dennis.chen@arm.com>
X-Mailer: git-send-email 2.7.4
MIME-Version: 1.0
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-Office365-Filtering-HT: Tenant
X-Forefront-Antispam-Report: CIP:217.140.96.140; IPV:CAL; SCL:-1; CTRY:GB;
	EFV:NLI; SFV:NSPM;
	SFS:(10009020)(6009001)(39860400002)(346002)(376002)(2980300002)(438002)(199003)(189002)(50466002)(106466001)(5003940100001)(478600001)(50986999)(33646002)(2351001)(246002)(36756003)(77096006)(104016004)(356003)(6666003)(4326008)(189998001)(48376002)(86362001)(8936002)(47776003)(106002)(72206003)(305945005)(5660300001)(316002)(50226002)(26826003)(54906003)(8676002)(2906002)(6916009)(16586007);
	DIR:OUT; SFP:1101; SCL:1; SRVR:DB5PR0801MB1525; H:nebula.arm.com;
	FPR:; SPF:Pass; PTR:fw-tnat.cambridge.arm.com; A:1; MX:1;
	LANG:en; 
X-Microsoft-Exchange-Diagnostics: 1; DB5EUR03FT017;
	1:XzXoH6Dm+QtRf0KWZKO0qBl67odhdKLqbOV97UgssVIA18keBZPKO9Ry29WB59RH0TWOqHyIFaHb888mf4KeXyw/zC5JXzvf9fRr3kImqOXtLcACC4oMO0/ujwbwJ6N0
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: b8488c78-53df-438b-0cf1-08d511e0bbfb
X-Microsoft-Antispam: UriScan:; BCL:0; PCL:0;
	RULEID:(22001)(2017030254152)(8251501002)(2017052603199)(201703131423075)(201703031133081)(201702281549075);
	SRVR:DB5PR0801MB1525; 
X-Microsoft-Exchange-Diagnostics: 1; DB5PR0801MB1525;
	3:evXOk93oS5VhBCt93/lx0PmoMUuEssTJbkB4t3MFvG2Q6tCzzIVtMIzfBtUO//eYj7AHdvKiH0ryrihsA2XK0xmTixfOjnJLBSXbpSx9xSmQbsOMwIgxOpho1vx1hMPX+CqSe4TPyKzNqPbuN4YZs//pwF+RfMRZZfOXmeoHH8Ov0VOls+rgS1Yat5fJrIcs9ro9XE3orf+4bhFyh/KHt3RIhfDG11v65jbPa12KWANjYQGiTL0KLCYoYOyc6CXf1gESzJ7/1704KFNEtsN9V8tUiWc+6H0B4c/MPa2FJcE0YyTid956KRn06JZy9LIxGejy6Qhl//Majkl3XWyECFApe04eLUTvw/6jkAFWEJY=;
	25:x0kt23aVwSi8XcCGC0ZAnDjysaQjEFrQSsCOVPlGdN6YWhUUwhfIeX3n0wvVDc0X/zG2OOBWpgaVUUHIvk6zM1eW4p8Dpfuylja0++jt7DwyIFbb8OeHf+c/e6KgEOkfXxduE/NqG1HTAEJPjtjKhpUFjg32QzN3rg1GrSr0QqqZKZjALuYQp/h7+aeDjm6NkT9dWH0kVSI0nc9MeTX9mJ+QOqFlWu3zPKYwQ5Hcn/bq82ec7lwW2/ydtqeVmmJVZqsnOhh2KdwEKc1Zrn2V6SMxYyqGlzZZbCUSQbxzv2lQtDuev3ZmsfOeijsyk7kAnNnTXWuQW8zToIk0+qIC4A==
X-MS-TrafficTypeDiagnostic: DB5PR0801MB1525:
X-Microsoft-Exchange-Diagnostics: 1; DB5PR0801MB1525;
	31:QLnMpyty6dHbYiv+i2h0E4xSGvrF6NXAvTN8djrlutPPa9gJp1plf1k8U4+9VECQ/kV09CnpDFjSa6FLFFj5InI59Xw5D9rOOW6U2+DJM7Tku4XAC4qI3Caii85Aeg3eMhk05WZDAUn4uzpRvqGCfWhamfzU0zB/c5wzsGCHbbXFEH8CQqWngPk5jqhtWi2udlzA+FLXnRYj4mIqsL84d/HxRgin6Gs/o8Uq+KcqHwE=;
	20:rCVpW8BtXDGn9VrEJqWo7mna8QsZ/KrpJEc3WH8Ggr3/NFNHN31gZN3GNMmN6LVd0ogapSdHtik7NeViqQiYd79/83JvYxBX725hnsdtosBHqbWuS5sjp1GErdtqOvZXXCK8mQNGi7j2ZmtMmt7XZkKwA46u72LOuj+uxkVCJASF4wr4Y4RIqkq9/hstyZhiRkGiTYzviegaJPgET2CJ60dUZHvsm5pUCaTpU/GtgmtjP8ky76zUnA6BwL/psY1B;
	4:CDtolC4o6PLtY8cvo8V3rsXnvy5cc0K+Gy/U+rRe+tYbdUGhF8Cr918ZM/Bni5MmKNIZIEuEAn8lUrnemhULJfPZBzddMfOLQXU4XjVKNqlRkg/apH259YJQdgyfXo7AFNLn5H8FTe+3fF5HdYFNtZRl/8YpoMwVHEN7mQ5WCgRF0+Lr1kMcXOtgmRbiV4Qb/U9WK17JHW9aRsm/TPd9LKvP2/JgZ/B+wue7339h7S+ghtWxWguTKkPMOD5zGTy+/0eCPGba4OxO7+WDKvsANiGGlrwXz9ibZF2oEhBQFzY=
NoDisclaimer: True
X-Exchange-Antispam-Report-Test: UriScan:(180628864354917);
X-Microsoft-Antispam-PRVS: <DB5PR0801MB1525ABEF9D4018808E14471EFE480@DB5PR0801MB1525.eurprd08.prod.outlook.com>
X-Exchange-Antispam-Report-CFA-Test: BCL:0; PCL:0;
	RULEID:(100000700101)(100105000095)(100000701101)(100105300095)(100000702101)(100105100095)(6040450)(2401047)(8121501046)(5005006)(10201501046)(3002001)(100000703101)(100105400095)(93006095)(93004095)(6055026)(6041248)(20161123564025)(20161123558100)(20161123560025)(201703131423075)(201702281528075)(201703061421075)(201703061406153)(20161123562025)(20161123555025)(6072148)(201708071742011)(100000704101)(100105200095)(100000705101)(100105500095);
	SRVR:DB5PR0801MB1525; BCL:0; PCL:0;
	RULEID:(100000800101)(100110000095)(100000801101)(100110300095)(100000802101)(100110100095)(100000803101)(100110400095)(100000804101)(100110200095)(100000805101)(100110500095);
	SRVR:DB5PR0801MB1525; 
X-Forefront-PRVS: 04599F3534
X-Microsoft-Exchange-Diagnostics: 1; DB5PR0801MB1525;
	23:lOLWUIRQvAbY/y/HnWbBMUgY/YdKuOQI8Sf+WKHBkE1vms7ax2HDRTUyqsry4CN/5jWGpyi+8+zeM7PhfO2aBQa5ta6IxuBKsmhcecJAvd3Bb0BS2Vgql3RHB1v+0oOvGEwYFE/URA83fpiplCBk8+boXtEcsyGHN5/O3oRGlw7N+Ty9sPnopvuLlk9WaQjxP+Z/GSYOfWnNpP34Ezbtkg30gdBhmZXUpH2XHE2rJmoyq/64Xb8brJ9my0esiV542H8Ps5Ul52nwZd7e/qurGCmUpmIlPmHSDqz8zgZlpLyWNzRXvgpaHZpV21tUtGkOB1XOg0pVaWqQlQ8OOGXWtYt1QQI2uthTRr2mHdd4REqWoLkyhXi+iORtPEu6cEZ5P97o3zlgFtB7Du3soYVBncuIwQnr5MtMq8vC8aJN48izx/sgyu9WGVTd20ztbuq7l5P0/SoYt3D6JRmYavqWih86oSNqZJUauAvlVS5By2ZnQpr+uQJR83Xwc/TKOlMnzTPdgsV4Kvp0x1K9C09Yf9QG6TEHg5nu+k8s6cEPyX9m6Odca/Y0FHog/kIwYMzSk7H9F4dqd0kSoSzyRutdFOIyiad0+A70SGKHIywXr5Fe7yD48WNMGP67d4+PFfGXzFHo8pXNyVOQie1QKjIFcoTCT7jBWxm3nPhJUTwaW0yNrefoXRSWa6cHXy5xB3Mkz1FtRfrhyiFBE6ZKYjRbffLPXDymdxe7jVacTZRYghzZDublryRop5/EtalPBXL8n4kQbKbeBVcwVygejbngZj5xPSYdHZD3WXCByjPBqj36lVt2W0oKP2Glsga0/VvxT6xPyTeITQ9yWfBlnScln/s0myvYCPFt7kg582H2ArM2ZG4w0bSJUni+oIrCrhM5ZmyvL1M+hODeNypkBDktG+Su62m4FpXDA8KXj3vxKGM=
X-Microsoft-Exchange-Diagnostics: 1; DB5PR0801MB1525;
	6:4cmdJk4SAwqD4dJW5exfLhgzsSigwaS1JlzkB+3f0rukfRJLTHn6mV5Ab6uoWkyLcsYeJ+yVAhlbXAB372sqJLkNi+BWpoX3sRkotMzbN2W2YtM4JIev7EQ56Mywjft6kj9rkj/26v0eFUXLIV5iRb2WPFM34DD/Yv0zHvkvovT1wVHJKDt4Q52cxBJWIpFqudNiIL3K88SfG4ciRpokIKVQDHJBjRcMy3ZCPJD4cnQHuGfTy08votTYDR4XL8TgJyPVM9VkTRTq4uru/NpSXVV/h8fa+EidlGoc/iIianJXst3cKlPxflncgyiKsc+4agGVC+346htTvVna8qKrnA==;
	5:DDGgFW9IhI5Xby1kmRr/UiauBDR191Jyx9JRmo/Gl2cJ+iOF5zubfNQcTU3uD8qqd4F46oDXaFZeK/21JSBl/8MEctXHSfsIjjnvjxDM6gdLvx9r8CrGm5lbUfBjOP1cSeIJcm0nvb4mnzuaiTfCeA==;
	24:X0w90A1jY8FSpcFd7FXLlxLwMLejq/5xjR4BRLZDb+x4UJrlQoKj7MmFjWuTseaeSlWTCAkY7aN1g8myRn7LiJzbeVBJFjb0Ta/QkPZkASE=;
	7:7XXRGoMLE0xJhqUbEjJJm6K4hG2AvA8HvDg81OzlSYe7NwxbbC9w6VX/uuKQl1giCWD57Y8HNlw7XmFYmJizW95ab+X6EYhC4f2WH8S4Piun1+ZqyYcC89BBTdQmFYTKPonnWxYilYIfq7wkY1sh22CmEj1q6Mz+cRz5mPVcWLpbrsiI6I5jUBEKuAOIClPuoacFrUMjjIAIm8ZSIMya8UTmrfhpa0y7kCpkbU2t1Ns=
SpamDiagnosticOutput: 1:99
SpamDiagnosticMetadata: NSPM
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 13 Oct 2017 02:18:46.4588 (UTC)
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d;
	Ip=[217.140.96.140]; Helo=[nebula.arm.com]
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB5PR0801MB1525
X-detected-operating-system: by eggs.gnu.org: Windows 7 or 8 [fuzzy]
X-Received-From: 104.47.2.74
X-Mailman-Approved-At: Fri, 13 Oct 2017 02:06:05 -0400
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 13 Oct 2017 02:18:57 -0000

Current code doesn't accept a pure text mode when booting
from UEFI firmware on i386 platform, this will result in
below error message even we already have 'set gfxpayload=text'
configured: "no suitable video mode found". This often happens
when we boot a VM which UEFI firmware doesn't include 'suitable'
video modes.

UEFI spec doesn't tell it will not support pure text mode explicitly,
if GRUB2 strictly forbid this mode that means UEFI has to provide
a so-called 'suitable video mode'.

Signed-off-by: Dennis Chen <dennis.chen@arm.com>
---
 grub-core/loader/i386/linux.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/grub-core/loader/i386/linux.c b/grub-core/loader/i386/linux.c
index 5fdfea3..8cf1086 100644
--- a/grub-core/loader/i386/linux.c
+++ b/grub-core/loader/i386/linux.c
@@ -49,7 +49,7 @@ GRUB_MOD_LICENSE ("GPLv3+");
 #include <grub/efi/efi.h>
 #define HAS_VGA_TEXT 0
 #define DEFAULT_VIDEO_MODE "auto"
-#define ACCEPTS_PURE_TEXT 0
+#define ACCEPTS_PURE_TEXT 1
 #elif defined (GRUB_MACHINE_IEEE1275)
 #include <grub/ieee1275/ieee1275.h>
 #define HAS_VGA_TEXT 0
-- 
2.7.4


