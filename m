Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jaU4w-0004Hi-Mg
	for mharc-grub-devel@gnu.org; Sun, 17 May 2020 20:56:26 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:35590)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <diego.cecchi@studenti.univr.it>)
 id 1jaRcL-0008E5-VD
 for grub-devel@gnu.org; Sun, 17 May 2020 18:18:54 -0400
Received: from mail-eopbgr80080.outbound.protection.outlook.com
 ([40.107.8.80]:38275 helo=EUR04-VI1-obe.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <diego.cecchi@studenti.univr.it>)
 id 1jaRcD-0002wf-Pv
 for grub-devel@gnu.org; Sun, 17 May 2020 18:18:41 -0400
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=gof/FdjTwCqP4p7wTqXBwxbCuD7vQExgz8RbyvkWe1rnSY3MYFN4N+/zQZBbWfhmeNQjJDq6XuzpK6DuTqMQJVmO+WHJSqYbKFZBhc0sc/BsEWXiGHT7IU8rKLLu2wDOuw3847c2HM4pTp4aXTRzE8sDXjSuvNWUpcRvOS7S4sMeoKjNJlCqrxbvst9RdUXjp/4OwusX/X4nZzYIlhsr5Y49SUqxfeZN6ppsb5OwScqdV6vNnvnBOcayIoYSrnNafrLG6mBp51qgJvUEzuYdzQZfJLdLCa6ocqUz4Z3la2yMwapOmFVuzC/CK8SF7Bggy5oAvsaBEb1qVDRX4Wy2Aw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wAzE/f3HJLQtK2ygR/qHViElOnkfaCL77+vLWbqVFQk=;
 b=Or32rGK2sGq6/PRHEda0J5SPS9kY3m5R7kIrxKCU2oaA68tKDOAjAGaUQEE9qWewLMcs5u7lDF0+0qwk7OxN22PiarDOgTuQPE5fCNouwqlNMeD1CmbdBFbFAKojhMMq+Cmg7hcFzG5iNrYDzm5TTjsPmO/CX5S4H+287CeW00vu8VhNq70Ix5zYat3UhIzXD5zb3gCiLsvksNEw7z9gWiXCYJ+L6/FNsd/a2zhBSxgu88hk6RLt7LwPUomHT/1KW7JSVabazZE5VJeEBT0PJMcY+nIsJqmdtNjct3Hf0mYYVV7l8A3LJRvon8wlBgv/Pa2jHk/N1IVsbPdXvx+Mdg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=studenti.univr.it; dmarc=pass action=none
 header.from=studenti.univr.it; dkim=pass header.d=studenti.univr.it; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=studenti.univr.it;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wAzE/f3HJLQtK2ygR/qHViElOnkfaCL77+vLWbqVFQk=;
 b=npMJaUFWuOjmTH7Y1eCDewmPGFQLWQQgmiZs6a1TEF178aGh+64ieh3Y577x0mCkHJEJ414iUHRQtf1v1wM6S58dLdpOxjmZbCR7iKGVfBUcjJ7tpjO+wzUS53FFypDR3YV4T3ys4j3jJo6xMinC7TWgOktCsCnKxwuo1GFEN04=
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=studenti.univr.it;
Received: from DB7PR01MB5323.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:87::28) by DB7PR01MB5224.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:56::11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3000.27; Sun, 17 May
 2020 22:03:29 +0000
Received: from DB7PR01MB5323.eurprd01.prod.exchangelabs.com
 ([fe80::5089:9496:f744:81bf]) by DB7PR01MB5323.eurprd01.prod.exchangelabs.com
 ([fe80::5089:9496:f744:81bf%7]) with mapi id 15.20.3000.022; Sun, 17 May 2020
 22:03:28 +0000
To: grub-devel@gnu.org
From: Diego <diego.cecchi@studenti.univr.it>
Subject: Merge request: Linux entries title style
Message-ID: <494d811f-1158-5600-ca3b-0cfd9958dc1f@studenti.univr.it>
Date: Mon, 18 May 2020 00:03:27 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:68.0) Gecko/20100101
 Thunderbird/68.8.0
Content-Type: multipart/mixed; boundary="------------BD34CA5A516D0892ED879387"
Content-Language: en-US
X-ClientProxiedBy: AM5PR0201CA0001.eurprd02.prod.outlook.com
 (2603:10a6:203:3d::11) To DB7PR01MB5323.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:87::28)
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
Received: from [192.168.1.2] (151.62.231.218) by
 AM5PR0201CA0001.eurprd02.prod.outlook.com (2603:10a6:203:3d::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3000.20 via Frontend
 Transport; Sun, 17 May 2020 22:03:28 +0000
X-Originating-IP: [151.62.231.218]
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: ab0c058b-b324-487e-afed-08d7faae211e
X-MS-TrafficTypeDiagnostic: DB7PR01MB5224:
X-Microsoft-Antispam-PRVS: <DB7PR01MB522446EEA4D7580B2CC2A88FD8BB0@DB7PR01MB5224.eurprd01.prod.exchangelabs.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:565;
X-Forefront-PRVS: 040655413E
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: 5pvV/tonQH89+4NvFo04Ng+FCRUnKLxopEgjGbTrlRSah5vXB/NIEDnP2YbehrtO95eFIC9wwhs+fFCEfOmLtgw/s2IYe+noqjXfp0Y1jsoHj4q2uNR4cWjwGsowo1qDZbU3Ow4JYB0wa8wTtFxUDk4WHvryODt//dOd7x4CwJlis6fDD5F0A7/xjMyBrcUQlYje2Psbfd/O4q1MLk0cTWbcgEdM/5oTHvfCjfiL19ooRY26jjs2Zka7WR1vovUquW40YZyDdsMWxmfdLj/gAh12DovYe/HKwcL0gr1UAYZoQcjJxoAR6J+Q+ButawkzlL/TT8fKNQHtpU62SiMZdOxqsoo4fixl+Q5ry6Eb+6jUSzdOrgl4yA58s+d8Re1CZpdPNN3MLE497FgH22TPGngGHfYtTbf5XTv8ckbzz12x+d2rMbhkUJGWymUHYQPRlj20HXEDRjKP79hOSksgl6z/vVE/d8aJwYnjljVJKIZj807jUb+CWIMpThkZb5wH
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DB7PR01MB5323.eurprd01.prod.exchangelabs.com; PTR:;
 CAT:NONE; SFTY:;
 SFS:(4636009)(136003)(346002)(376002)(396003)(39850400004)(366004)(956004)(8676002)(478600001)(2906002)(6486002)(66574014)(8936002)(2616005)(16526019)(6916009)(66556008)(235185007)(66476007)(66616009)(31686004)(26005)(5660300002)(66946007)(16576012)(52116002)(86362001)(186003)(786003)(31696002)(33964004)(316002)(43740500002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: civGSWUHVoGDvhMM5rBjsmkRVtM5I7qHxyCsh4GJJcUpLyu3gNQF5a6By35ugTxYHSh2HOZUJB0kYnXtC1+a1oenlbBcsHhB0ybUKABryleWJE0G8aFeSFLA9t0rtBl1xDsStynveJlHhbNFu9Q/JlwofUq5Dl7XB1rk/wnV+qUJMJUpX0qVuyDVN+fxleHitwI+6beWieFuhhVU3aesK+Be2660UKsPDQNKJ+Jr/17vouTWaUHD+tYKx70IcVG24AATMcYsWowhbyLbNuF2N/rcUkbw10/JQ9UKRDY2GD62gXlQg3gcEJoTHa8l1bU+Pf/I6nOwILTFCsnZyLiZEk3Ul45MVFp8vTvdMyaggDWq23f9pNzmSjSe39Yt7bWLJz5UnUAOO6UVGx8AxuGK9+XSi2oxk9d9Xzrrst9YDhCLAo9cVWPKPmDSjtvZYAvukzmdWmGuTb+AQajeD5tSG1YP2T+6kSGkPMLillgnoQk=
X-OriginatorOrg: studenti.univr.it
X-MS-Exchange-CrossTenant-Network-Message-Id: ab0c058b-b324-487e-afed-08d7faae211e
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 May 2020 22:03:28.8953 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 761a3691-dcda-4008-bb83-b7d2988264a3
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: q5B4xi9ITuLJS2SobCizSJcpEL32pdxck+64C1e48KkYf68IEw1yO9QpK7+MzQb9yub4+2ERsFiR0WXNR2aYWOsacVGKfSMZS84SeeIP2rQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB7PR01MB5224
Received-SPF: pass client-ip=40.107.8.80;
 envelope-from=diego.cecchi@studenti.univr.it;
 helo=EUR04-VI1-obe.outbound.protection.outlook.com
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/05/17 18:18:31
X-ACL-Warn: Detected OS   = Windows NT kernel [generic] [fuzzy]
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DC_PNG_UNO_LARGO=0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1,
 MSGID_FROM_MTA_HEADER=0.001, RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=-0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001,
 URIBL_BLOCKED=0.001 autolearn=_AUTOLEARN
X-Spam_action: no action
X-Mailman-Approved-At: Sun, 17 May 2020 20:56:22 -0400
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
X-List-Received-Date: Sun, 17 May 2020 22:19:03 -0000

--------------BD34CA5A516D0892ED879387
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi,

I made a little change of /etc/grub.d/10_linux to assign, IMO, slightly 
better titles to Linux entries.
(Note: in the screenshot, the menu lacks of fallback and recoveryentries 
- the change is not involved in this.)

Do you think this change can be merged to the main code of GRUB 2?

Best regards.

Diego


$ diff -a .10_linux.bkp 10_linux
81a84,103
 > linux_entry_title ()
 > {
 >   os="$1"
 >   version="$2"
 >   desc="$3"
 >   if [ "$version" == "linux" ]; then
 >       if [ "$desc" == "" ] ; then
 >           gettext_printf "%s"      "${os}"
 >       else
 >           gettext_printf "%s (%s)" "${os}" "${desc}"
 >       fi
 >   else
 >       if [ "$desc" == "" ] ; then
 >           gettext_printf "%s, with %s" "${os}" "${version}"
 >       else
 >           gettext_printf "%s, with %s (%s)" "${os}" "${version}" 
"${desc}"
 >       fi
 >   fi
 > }
 >
95c117
<             title="$(gettext_printf "%s, with Linux %s (recovery 
mode)" "${os}" "${version}")"
---
 >             title="$(linux_entry_title "${os}" "${version}" "recovery 
mode")"
97c119
<             title="$(gettext_printf "%s, with Linux %s (fallback 
initramfs)" "${os}" "${version}")"
---
 >             title="$(linux_entry_title "${os}" "${version}" "fallback 
initramfs")"
99c121
<             title="$(gettext_printf "%s, with Linux %s" "${os}" 
"${version}")"
---
 >             title="$(linux_entry_title "${os}" "${version}")"

--------------BD34CA5A516D0892ED879387
Content-Type: image/png;
 name="grub2_screen.png"
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="grub2_screen.png"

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
JgMAyJPJAADyZDIAgDyZDAAgTyYDAMiTyQAA8mQyAIA8mQwAIE8mAwDIk8kAAPJkMgCAPJkMACBP
JgMAyJPJAADyZDIAgDyZDAAgTyYDAMiTyQAA8mQyAIA8mQwAIE8mAwDIk8kAAPJkMgCAPJkMACBP
JgMAyJPJAADyZDIAgDyZDAAgTyYDAMiTyQAA8mQyAIA8mQwAIE8mAwDIk8kAAPJkMgCAPJkMACBP
JgMAyJPJAADyZDIAgDyZDAAgTyYDAMiTyQAA8mQyAIA8mQwAIE8mAwDIk8kAAPJkMgCAPJkMACBP
JgMAyJPJAADyZDIAgDyZDAAgTyYDAMiTyQAA8mQyAIA8mQwAIE8mAwDIk8kAAPJkMgCAPJkMACBP
JgMAyJPJAADyZDIAgDyZDAAgTyYDAMiTyQAA8mQyAIA8mQwAIE8mAwDIk8kAAPJkMgCAPJkMACBP
JgMAyJPJAADyZDIAgDyZDAAgTyYDAMiTyQAA8mQyAIA8mQwAIE8mAwDIk8kAAPJkMgCAPJkMACBP
JgMAyJPJAADyZDIAgDyZDAAgTyYDAMiTyQAA8mQyAIA8mQwAIE8mAwDIk8kAAPJkMgCAPJkMACBP
JgMAyJPJAADyZDIAgDyZDAAgTyYDAMiTyQAA8mQyAIA8mQwAIE8mAwDIk8kAAPJkMgCAPJkMACBP
JgMAyJPJAADyZDIAgDyZDAAgTyYDAMiTyQAA8mQyAIA8mQwAIE8mAwDIk8kAAPJkMgCAPJkMACBP
JgMAyJPJAADyZDIAgDyZDAAgTyYDAMiTyQAA8mQyAIA8mQwAIE8mAwDIk8kAAPJkMgCAPJkMACBP
JgMAyJPJAADyZDIAgDyZDAAgTyYDAMiTyQAA8mQyAIA8mQwAIE8mAwDIk8kAAPJkMgCAPJkMACBP
JgMAyJPJAADyZDIAgDyZDAAgTyYDAMiTyQAA8mQyAIA8mQwAIE8mAwDIk8kAAPJkMgCAPJkMACBP
JgMAyJPJAADyZDIAgDyZDAAgTyYDAMiTyQAA8mQyAIA8mQwAIE8mAwDIk8kAAPJkMgCAPJkMACBP
JgMAyJPJAADyZDIAgDyZDAAgTyYDAMiTyQAA8mQyAIA8mQwAIE8mAwDIk8kAAPJkMgCAPJkMACBP
JgMAyJPJAADyZDIAgDyZDAAgTyYDAMiTyQAA8mQyAIA8mQwAIE8mAwDIk8kAAPJkMgCAPJkMACBP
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

--------------BD34CA5A516D0892ED879387--

