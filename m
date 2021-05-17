Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lig75-0001iR-Gp
	for mharc-grub-devel@gnu.org; Mon, 17 May 2021 12:29:03 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:34178)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lig73-0001ZF-JH
 for grub-devel@gnu.org; Mon, 17 May 2021 12:29:01 -0400
Received: from aserp2120.oracle.com ([141.146.126.78]:60612)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lig71-0005a5-EX
 for grub-devel@gnu.org; Mon, 17 May 2021 12:29:01 -0400
Received: from pps.filterd (aserp2120.oracle.com [127.0.0.1])
 by aserp2120.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 14HGStRL129103;
 Mon, 17 May 2021 16:28:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : content-type : in-reply-to :
 mime-version; s=corp-2020-01-29;
 bh=RoagbjS+ktv3uOAAvAw5AM7WaTAX4Q/mLTq4Doqc4NQ=;
 b=G23yhAIAHqFzDV+63kfCBS3cUwA5bwHjc1xEtaXyt7nonuhiuBkCFui61L65/LkS5NbL
 TsIJqGhK+2ZQ60nQlgwhpF2jLRJAlsNdbLTl16v1wuTyvbzbKCIylWbfA4VtovNOkl2f
 o/BulXqdeEZ3zaSaXQHRbC7P2rYgY79h8HrqKomQsr2o7uaKgO9R29vcu5wz8lq7LAg3
 FQStsUG/PV7TFdvoMbeid7NASH1jEtcOGLzfP6Uj9GtYULZwKKtwT2eeqIkSTBNUKSfh
 u396V7ULVeSJQnjYay0HwGRaA3IcPKEWURP+2GfHmE+oDwwbWXn9+vhZ3QuqGsjltxGG Kg== 
Received: from userp3030.oracle.com (userp3030.oracle.com [156.151.31.80])
 by aserp2120.oracle.com with ESMTP id 38j68mbs80-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 17 May 2021 16:28:57 +0000
Received: from pps.filterd (userp3030.oracle.com [127.0.0.1])
 by userp3030.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 14HGK09c110799;
 Mon, 17 May 2021 16:28:56 GMT
Received: from nam11-co1-obe.outbound.protection.outlook.com
 (mail-co1nam11lp2174.outbound.protection.outlook.com [104.47.56.174])
 by userp3030.oracle.com with ESMTP id 38j3dtfuf8-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 17 May 2021 16:28:56 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=ZtjPiS0WfxqjdIaQXFl05Y43NJwEVxljrBIu3tF6VlBtPJSsts+rrhmyC6hf6tSgQ2f97YiBtjzhmL2z+yPAxbvcLXz2LV7xVEjDHJaRQ3qOmNRr4re5+wbT+8T6e+c1lxuTAD6t0lMadYa+0p4Eq21eXtAK/aDmLaq6kAOZ5vC21MNgounVohKNO3UU8IFROqcRaH8uJb2kpRTFoBfA+slzzNietTDd1odN0QgGyhtr95djWZIHRDFGkptTa8VDwVBgkAN8EJssc7F2J49EGj1mV1oKuTYs3byZJIMqPnl0CHrl8v05THu5Ehz6aV1p/On4wPSvWBLKzkLIGOcwug==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=RoagbjS+ktv3uOAAvAw5AM7WaTAX4Q/mLTq4Doqc4NQ=;
 b=MXvOaVet4Ztn2f72bVZerZPWLKauKd7UAZItooUBo5O727FcH4jwt6kj7OSFtCPNN8ZeGoTYuZpFUK5sp2pH91OKFycnUlfIqI/A/w/2TMOJvbibmXF1pUISquM9wt61mzPJGhG0d0Srk52QfLkG8IwZgIb119FFRLM0G81i1+Lyzav23kPySjKjp9YzXzhx9xkscjE2JpAltvnQNtHKKkB3sIvLlNrH8K9jyDLOyL1GG0cZMfT9ojdTjPaKKdVAV8YvYdqfVcnwT3tGZBze+vMY6UqRUQfD1VQ4tueyNRn0/wh1z+gtyiRk1DdbyJY86gcNGUYHiaqDqIoBBtXXXA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=RoagbjS+ktv3uOAAvAw5AM7WaTAX4Q/mLTq4Doqc4NQ=;
 b=f+KVUJq0RUP9viv/PKkj1k+pTOTBuaMhPupO/Y+H9EhUG3Khxf5muP3vXspapSpd8QbDDxYY7D5qTNZynHMzkImPh3PxUrXND3mJe6S2idFmRzrKTLm+Hp4javQioz9HR2NuqWj7gT9UF7/BeT3+SI1m2h27iZOSEgjj0QUnoSg=
Authentication-Results: linux.alibaba.com; dkim=none (message not signed)
 header.d=none;linux.alibaba.com; dmarc=none action=none
 header.from=oracle.com;
Received: from CY4PR1001MB2230.namprd10.prod.outlook.com
 (2603:10b6:910:46::36) by CY4PR10MB1751.namprd10.prod.outlook.com
 (2603:10b6:910:b::10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.4129.26; Mon, 17 May
 2021 16:28:54 +0000
Received: from CY4PR1001MB2230.namprd10.prod.outlook.com
 ([fe80::71d1:56f1:d7fb:bb8f]) by CY4PR1001MB2230.namprd10.prod.outlook.com
 ([fe80::71d1:56f1:d7fb:bb8f%7]) with mapi id 15.20.4065.039; Mon, 17 May 2021
 16:28:54 +0000
Date: Mon, 17 May 2021 18:28:46 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Tianjia Zhang <tianjia.zhang@linux.alibaba.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] kern/efi/sb: Remove duplicate variables efi_shim_lock_guid
Message-ID: <20210517162846.262f3nrldxcadyfj@tomti.i.net-space.pl>
References: <20210517125730.54387-1-tianjia.zhang@linux.alibaba.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20210517125730.54387-1-tianjia.zhang@linux.alibaba.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-Originating-IP: [84.10.22.86]
X-ClientProxiedBy: AM5PR0601CA0030.eurprd06.prod.outlook.com
 (2603:10a6:203:68::16) To CY4PR1001MB2230.namprd10.prod.outlook.com
 (2603:10b6:910:46::36)
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
Received: from tomti.i.net-space.pl (84.10.22.86) by
 AM5PR0601CA0030.eurprd06.prod.outlook.com (2603:10a6:203:68::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.4108.25 via Frontend
 Transport; Mon, 17 May 2021 16:28:53 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: b2a50215-e962-4de4-2117-08d91950dcbe
X-MS-TrafficTypeDiagnostic: CY4PR10MB1751:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <CY4PR10MB175106928A4121906BB469B2E32D9@CY4PR10MB1751.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:2331;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: xNYijdMM8tcbqkxo7vMoLTE4unzO4JVGhQfKtreaXekPMWKhmRN2icn/3qOrbwjS/V2fSOk8Y2nMR1TJ1lJvOzSMvM414I7Bo44G4qv9dcK2vIXmbGRPNNY2q3pSLsTsmQ2Hz91FzbLpO5W6vRKaegw3/Zp4SmkUiSxzzKu2jp97WmCwjUjfW/y7ExfP2tHTx2T3Ec2N3DdKjpqy/+QNH7kqxTdv9yXXPe59LTzeYIoSf725Fk/S7l55218X5cHKwno2VYGigWkHeCMwFiLcIoNid3ZQi8C5i5yj+SP+2lEArgNCxAroNJylQTL1R1MJ10NYSQsLxqyHT/iryeTH793cA8FynNJp1nIQ5DvNRiC9E/ak4mkc2jcJhbJl+Ce/+jlWVBwY/YbEJ9oMqynpG+4D1z/RYU3bmHZ5TMn133c122BK6sE/UfRZMZ9BNxpo5hVY/ozOz6PzlQ7bnEn9tOTdd3TG0Oov20YVV3lDBkwn2p8waHsn8fSR+EzR7SybsDPs1+VqkWhAdrrFQf0BdEdTHW/Ru4hgTSPFJj7TH1I9DPZGxQTfAASyU01v75HF6GiewBjnqt3X/B3A8e1iXKSqEPEzU/5HwNhHcirzT6lYNXLx2a4Uxjqx0HWf2eZbl9qDNNGBRRMo/KdMcyaVwg==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CY4PR1001MB2230.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(39860400002)(366004)(396003)(346002)(376002)(136003)(83380400001)(6506007)(38100700002)(1076003)(26005)(44832011)(4744005)(316002)(6666004)(86362001)(9686003)(38350700002)(66946007)(4326008)(55016002)(956004)(52116002)(7696005)(2906002)(8676002)(478600001)(8936002)(6916009)(186003)(16526019)(66556008)(66476007)(5660300002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?VwBPGOW7Hq1clTYDHf8W/a3+/z0lvqS4Y7/9C8lcceYY4l0p06eW9hA7E7jG?=
 =?us-ascii?Q?+svipjvz8WyaukzXOK6hCpPrnsU4z1VmF4ogjvJBiB4rUQ77h30F/y8b3Ycc?=
 =?us-ascii?Q?VFBVkHKJ3DNzPd2BjldXhnyA1z9zbafOdhGdZxA0ppm6eedtFzwIZyISUtBa?=
 =?us-ascii?Q?9m8iGs5RiP24m+KXEh8DZiu5HgvrwO+6HSDXkUpg01Fk/rggxDT52ODcN+s7?=
 =?us-ascii?Q?z60k/BKJCi6gieP3UutvhofgcbVPK4XA5/YPPMyTsaNb0LqPips/bnq6WQKt?=
 =?us-ascii?Q?VifR1g7j04cO7O5TV+x+EYjeQOG6CSzysWntUOktPV+DJWnWcJ/Z6VKm6Tbj?=
 =?us-ascii?Q?1GxSTb/TmsK07bvfMIIm8n2SA436IYqzM5O6MtAjvBQYQ1+HAN4E35u2cina?=
 =?us-ascii?Q?NW5TQ2dWWH73wLX5hhDdVO7xRnLNd7dCDGor0Vi4Va4eXlXSzDHmxe12ODi7?=
 =?us-ascii?Q?zs2IA6cZpb2tH4A2Cw0VeWhTSRd1Z19BfWmKB1aFWIZNgDsxIRB8yu5T7lJL?=
 =?us-ascii?Q?NKgpWgib/6UXc5tfyf/btQ0dUbTiOt6ALkKK8gwKxrdrJWTRNbDkwq567vpB?=
 =?us-ascii?Q?ayMUcnvGX4aXmgMkqKTD5s5Xp8K11esSV44lZUvFdepVjoXre1JBuDDCCwhq?=
 =?us-ascii?Q?8Aclbg7ZaYk4AL/XHldZ7KOITM8NGNgy5l4+Us2ygawWczvhjS1g2b3Qqzt6?=
 =?us-ascii?Q?Urq51L/q2/6KxBtLTUpjx8ItBin0DaB/i/K4u8Up2kTT+LUXGRCy8DFVJ+Pi?=
 =?us-ascii?Q?0wQyK3oY4wlwyrWNsxGm1iA7sMG0i1Y11pyFBquD5golbhdN5bkEeEjsxWgy?=
 =?us-ascii?Q?3JuVsrBbE2y8r/uWFnQMqDZDo+FXIrrUQfGO3EOApTTygOeyTpjroGPHQDJD?=
 =?us-ascii?Q?9YGP0kBkeikxhOK8muu2BYacLLv4T0qMhJrKesvyJxXe1LPQjy76UvYuci9W?=
 =?us-ascii?Q?r5y9/GC2Lyw5wefVCWM44I6R4/GB1F+E70W31MLpBhMNxW2dW8wdhoKEUG4o?=
 =?us-ascii?Q?zP8qDaOqELqH+kEEpvOlK984vR+bHTIsQI0rtDaBqTlIpVkP2n9hiwJlLGGI?=
 =?us-ascii?Q?kn0bL8OxHouCRziliqxL1K+Wk/bo7L14mjQlE6PYaK2AoNIjWNLw86T1VtcK?=
 =?us-ascii?Q?188AKfhFw/kWGl/Cm8g4L/IajNlaQBqYD0CAc0oLWE54k1UsYImE+G/JNb5l?=
 =?us-ascii?Q?cgbrIQsL/h8jFhv5dmAe2DXryn8BABsvtUDLMHFLQ2rtyQV68HXrDRtSJQmX?=
 =?us-ascii?Q?X8g9QXFJL/lgRb1Y76Vlz7J3YZ3IysO1LeuSnK+4P6cayN1BsWsLKxTSZowp?=
 =?us-ascii?Q?Ks11TgPJVYWMEkXlkDMLxUjD?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b2a50215-e962-4de4-2117-08d91950dcbe
X-MS-Exchange-CrossTenant-AuthSource: CY4PR1001MB2230.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 May 2021 16:28:54.3322 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: uT4hOnWw3eqmeJQGS0sCEyypIDyXNaZ/+2m0C5rLgCBNQPuFVxhQOAfhye2bGOiTnUqftChMqP0GihADBZ5lvA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY4PR10MB1751
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9987
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 bulkscore=0
 spamscore=0 mlxlogscore=999
 mlxscore=0 adultscore=0 malwarescore=0 suspectscore=0 phishscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2104190000
 definitions=main-2105170112
X-Proofpoint-ORIG-GUID: SCfnDSUzcmS6cFEUCr8xG8rX-8eb_vz5
X-Proofpoint-GUID: SCfnDSUzcmS6cFEUCr8xG8rX-8eb_vz5
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9987
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxscore=0
 mlxlogscore=999
 priorityscore=1501 impostorscore=0 suspectscore=0 clxscore=1011
 adultscore=0 bulkscore=0 phishscore=0 spamscore=0 malwarescore=0
 lowpriorityscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2104190000 definitions=main-2105170113
Received-SPF: pass client-ip=141.146.126.78;
 envelope-from=daniel.kiper@oracle.com; helo=aserp2120.oracle.com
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
X-List-Received-Date: Mon, 17 May 2021 16:29:02 -0000

On Mon, May 17, 2021 at 08:57:30PM +0800, Tianjia Zhang wrote:
> The variable efi_shim_lock_guid and the static variable
> shim_lock_guid have the same GUID value, only the global
> variable shim_lock_guid is retained.
>
> Signed-off-by: Tianjia Zhang <tianjia.zhang@linux.alibaba.com>

Good catch! Thanks!

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

