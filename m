Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oVTwP-0005Fx-Hv
	for mharc-grub-devel@gnu.org; Tue, 06 Sep 2022 04:28:18 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:53628)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <GLin@suse.com>) id 1oVTwH-0005DA-Up
 for grub-devel@gnu.org; Tue, 06 Sep 2022 04:28:12 -0400
Received: from mail-vi1eur04on0609.outbound.protection.outlook.com
 ([2a01:111:f400:fe0e::609]:60583
 helo=EUR04-VI1-obe.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <GLin@suse.com>) id 1oVTwG-0003jm-7R
 for grub-devel@gnu.org; Tue, 06 Sep 2022 04:28:09 -0400
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=gjFT0PlT9dCW5CuNXsEk7Dnsoe62s54d2J/aoDTDel1Sx3CbIUPxo8vZJ/aX59JRStI5bCoZZPMQ0n4yOw7o3CmzqB0MnYKMGW72K/kJqZ53k3P4G4bgPaJkUZoA2cD/YCmPK1afEgQ1DH3NSx1XGdv5Ct9NB2PVch3dp/e1kHPebetbrzmq2SUDFX1j1HizNWUcyCx9+eGgm5DreM8vwSs2UaVV+WaqFLs6fkZLvtGaEdMUHxf0Pq46g24Yt8SxTvPYeqQrf9l0VhluPeeAtT/C2ld8W4/RUcS0i7AIpjxswoRLfjV8GxTP74JV5T3kd77qZdgVo2oR5FquO45VaQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tSIOrUmN6gxvSJWcMRidZNNWge4A5T3gCbNVfwjcyeE=;
 b=ORUneT/d+aJ/RMkes4Ibj/a/746FDMdYrrM8wKJUuiLfIt+cqy3VDDfI70m6lvYBp0TzGbGGgGPCdFJplxoDknBBapDEurrh/vyOsQVSBoh6U0EyomLgjQ3F/Cm9mluNkDwBEZsn9m7LIeAnJwz9SN4ExJX4+6XtR+fvyCmvwMwQE9DBtUghJCKchKZYmuq/BQA6V8jR6TxO4f9hGfxogntlXO3ub2t7Ad8Td0hrR/5DaHV/oGB8JEIubsfwhKXMOlygyt5O9lhc8KIsiGt6Yp958zVbQ/HO4djJzMjChZTBCraCr2yN9Olg5ODdT6UzHUqJdS7kCz7bktNbs0ITzw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=suse.com; dmarc=pass action=none header.from=suse.com;
 dkim=pass header.d=suse.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tSIOrUmN6gxvSJWcMRidZNNWge4A5T3gCbNVfwjcyeE=;
 b=oQQapu11Q9mvVl+cSM+D/jL6o5x99mPk/7nuVGh6a8pFYuQ1WIkh1/Gqz8E2FYuuOELr02pO7qrx/z6eWVSa+3ydhlQFRaHaXoyvh42XEr8BsWDqhJKE32XEETeO19aM/CNjni11PnE3NSUXOZZXOCY4oCQb65DKu4H7HOCcGzUIvw0B7oMR4mRVoWsjuqdbXHdF4t7a6jHTv8b9gbI6LrWiLY8mZWvNlZ5MeBw9vm78j8XP2ONK4UogONin0wbbAHAq/lJV+xnnu9etHoi38hVldcQFRHsKxHf1uRKAdXKKIUvfSlRd8tVb78/R1Wswf5BwbfdGU/YOQvedLthEOQ==
Authentication-Results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=suse.com;
Received: from DBBPR04MB6140.eurprd04.prod.outlook.com (2603:10a6:10:c7::18)
 by PR3PR04MB7404.eurprd04.prod.outlook.com (2603:10a6:102:8f::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.5588.18; Tue, 6 Sep
 2022 08:23:00 +0000
Received: from DBBPR04MB6140.eurprd04.prod.outlook.com
 ([fe80::3c9d:640a:1d48:fc6a]) by DBBPR04MB6140.eurprd04.prod.outlook.com
 ([fe80::3c9d:640a:1d48:fc6a%4]) with mapi id 15.20.5588.018; Tue, 6 Sep 2022
 08:23:00 +0000
From: Gary Lin <glin@suse.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH 0/2] Adjust the default heap size for EFI
Date: Tue,  6 Sep 2022 16:22:54 +0800
Message-Id: <20220906082256.1277-1-glin@suse.com>
X-Mailer: git-send-email 2.35.3
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: FR3P281CA0059.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:4b::21) To DBBPR04MB6140.eurprd04.prod.outlook.com
 (2603:10a6:10:c7::18)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: ea692093-2553-45c6-b515-08da8fe102d7
X-MS-TrafficTypeDiagnostic: PR3PR04MB7404:EE_
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: Cge+6IvyrWRbbQfrrBAKX+8GiwyNw8/rd1aftVEWhSZwuGgyXPN6um4xk4WONwHj2kz3i4Bcae9cZNjuVpTs6PNHkOi2DYN2OEoPTpKj331afE/+j25gdNhHyj2eVInXUy9UkWJWIS3RUOFqhR/Q+f8qv7ScI2gDk61ADleZY205wF+JndNuUqrUihPbcHWbkejHUEu1TBTEye1JSIsxc6Anfa4kOaXF4NEbsmNxx2iUXjewxcXGukJiiUCWJ5lRlpAAKYia7HwVsELL4OyFr/VaxEkgsHnzFYJPU+8+tkH8YBWNZP2I5Kr5jUu9UDIBDR1sc3UhnzX7HWDAjkVYbukuo366F1i13i++G0+ajkN0x5lAggtwnydwns/1iCB6/6+KcpiLExU1XRyrCxcYkVllyeaOGYzRMsKDY5v8WOvQGZ1m8TW+19fmCSQFBLi5xbCA9ClBiIKXNxNSF2c34mO9tSyaDdmHJpxKBjWrPfc57zwTw5xTCzK1r7n+VxgNtivDuad5wxwqSg/e64KEMkzkNQQfOfT4PD16luSGnWtckD37w2tE0dtzM/cypCu/fe5zARjo8QLdw4qs4PCnDMP63xHNR9NJ45jYj+237XGrh2IJXgJktk0u1Xel8xEtcupnmqRDxySqoOUBBuSztkPrCswu2BGEnNEvJhowARXdYpydXHdyNHpSY0FaRnP7yYC4wTU7bt8xI9Dh3gsHZA==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DBBPR04MB6140.eurprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230016)(366004)(39860400002)(346002)(376002)(136003)(396003)(186003)(6916009)(1076003)(83380400001)(316002)(2616005)(26005)(6486002)(2906002)(8936002)(36756003)(478600001)(41300700001)(6512007)(5660300002)(8676002)(6506007)(38100700002)(4744005)(66946007)(66476007)(86362001)(66556008)(6666004);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?LiwGRE7QMbNBQpPfcJmj3t0hSaOiJM6Yahj6eUof891n8/+5no8PYYqVUEgu?=
 =?us-ascii?Q?bx/+N7QwcOQUWkLm2n1rXpXP68h/fJmNcIKNTF+PQSGdH4ecZTEwxGt9vpRl?=
 =?us-ascii?Q?WFwN8iFTQOUJ6RTdFQc6mJlz1oKYU73ZCpaKeBaRBeBeFAm2xdDkSVvYVhW9?=
 =?us-ascii?Q?I57mfZouZ3nYG3mEn5BVXLj6XqyxaBF2eBoDgcxXa1D1Ix8vRpNay24Rkzfp?=
 =?us-ascii?Q?aGfW01X8VL2hZ0P8a0jx6Y9gDhwd6e2LnMERaD7S5rK509kRu1DIvitxM9Py?=
 =?us-ascii?Q?IkBzIiQny0j12MnVRSO1qYD2iHnHuDIwXbVNY3AzHyxizWbs3qodQmSVJx69?=
 =?us-ascii?Q?qMZ82XP4YiLAyhdfgTEIh8NTAINDJ+yCcTOg1H/h+ZiskZGB1dGhJMKjeMv1?=
 =?us-ascii?Q?m5hGusfHkuiZFFR2HtwzL7x/ufjpE47m74/n0J2pL8VLrubDuZsGUk3uhdPI?=
 =?us-ascii?Q?8IqtcRhAAoHKCZGRAiN4ebwLv3ZxCzmkDqtLjEORAfjNt+MUB8BT/QVFPioQ?=
 =?us-ascii?Q?FgWjbAa6JCpUcIi+UfXl94zh/STjk+70qKzttseG9fqpFuPHoREZUAjB4v19?=
 =?us-ascii?Q?FZzUCytZ++DBfNQffofipmq9Os7nd9XL/MfK53epbEEP3z7Fxw24C8KBuR5r?=
 =?us-ascii?Q?nJry0MOAVHf+7o4t4rRxZWgki/hRYb8mLTHGt7okWMFNdd799cErkwzhgFkB?=
 =?us-ascii?Q?hkTieVNZmEliCM/gEUSpFhsoIN2LinwI9JrEnMGAa5AmaGWlGnKSUBWFuvZX?=
 =?us-ascii?Q?XKuXR6zPYJwGy+iWlqO/cY16najkzezfPIVkZWE7EK5DbD0RtKqowKYB72aa?=
 =?us-ascii?Q?ue01XgHRRmnd3P8ngZtrWz44h132czq5aoKwYcWTnGYcG9GoQvfH4kDZp1Ym?=
 =?us-ascii?Q?3gHZ9AYU3d1jlqADcqjKJhq8yix+XvAYkjQ/P378FtoeH+oItXpOwq6roVev?=
 =?us-ascii?Q?nrnbwOPYRBcbOSROUHBpCJfINlszfKm5Z18acWI4phdCXx1QV4zBSEinmCTX?=
 =?us-ascii?Q?q+hEnXbye10KQBLiKGfavt/RNI3VqtDGaEZUs8pyMCD38EcnszO5UqI3YPOK?=
 =?us-ascii?Q?5ngJxGx7lJb+TlaSWeO0eLX8GYYRq8ESnyTxy/SnjZrHoD/SUZnCta7H/KTP?=
 =?us-ascii?Q?bEBL+Cv7WJVQJlUO2uwrb3XgXdQv2VA5Dx6obuQZT/4lq5FAZSGsbIvvtx/d?=
 =?us-ascii?Q?97ksXAio3YtmivI3IWEFtjb5jDszDzCgax9AI+HOaXlBZVoTu+f0JeQsJ+uj?=
 =?us-ascii?Q?h42J27T9kZ6v8pv3FENMPx1edadB+7l2XLswaNnE1Gm4LrtSX8FPo0XYGbWE?=
 =?us-ascii?Q?Og7RWfEyAAMth23bFTTtJ1BvRiOGxYn+8+EUuc8pLEf4YfN+S16lYgSkve8X?=
 =?us-ascii?Q?kif1+AvHDvzd71WL4NJe3ILb+9Qxq44Tf7LMMAqPwshJcanY/hXUP8AeWI/y?=
 =?us-ascii?Q?2aTu9xf8TCf0s2/3j+BrFdUn2RwmLT91NBCHT+AL3rnUE61ny+LOrt6ZvPdF?=
 =?us-ascii?Q?ImUDB77BMV7xodX+gKPykh7OZmydhmBhijrjNvz8d97oRkVzSZ9S3sPJLQ3C?=
 =?us-ascii?Q?FUP4y6EMoJ+8L2d4wvs=3D?=
X-OriginatorOrg: suse.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ea692093-2553-45c6-b515-08da8fe102d7
X-MS-Exchange-CrossTenant-AuthSource: DBBPR04MB6140.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 06 Sep 2022 08:23:00.6638 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: f7a17af6-1c5c-4a36-aa8b-f5be247aa4ba
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: mr2thg7uSGqgE8Y7M/p8pQGlZ1TfITiGNB24kH9TUsosbiBhexH5MJcQLu2PFRGZ
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PR3PR04MB7404
Received-SPF: pass client-ip=2a01:111:f400:fe0e::609;
 envelope-from=GLin@suse.com;
 helo=EUR04-VI1-obe.outbound.protection.outlook.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_PASS=-0.001,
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
X-List-Received-Date: Tue, 06 Sep 2022 08:28:13 -0000

The current default heap size (1MB) is too small for some cases and
causes noticeable delays when loading files. This patch series
reimplements the previous heap size setting to allocate a larger
heap to avoid the some possible delays.

Gary Lin (2):
  kern/efi/mm: Extract function to get the filtered memory map
  kern/efi/mm: Allocate the initial heap based on the available memory

 grub-core/kern/efi/mm.c | 134 +++++++++++++++++++++++++++++++++-------
 1 file changed, 112 insertions(+), 22 deletions(-)

-- 
2.35.3


