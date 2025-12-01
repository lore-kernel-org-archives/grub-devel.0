Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 5438BD116F1
	for <grub-devel@archiver.kernel.org>; Mon,  1 Dec 2025 22:32:39 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vQCRN-0007vG-D7; Mon, 01 Dec 2025 17:32:17 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alec.r.brown@oracle.com>)
 id 1vQCQn-0007sn-IJ
 for grub-devel@gnu.org; Mon, 01 Dec 2025 17:31:53 -0500
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alec.r.brown@oracle.com>)
 id 1vQCQk-0002y1-Vg
 for grub-devel@gnu.org; Mon, 01 Dec 2025 17:31:41 -0500
Received: from pps.filterd (m0246632.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 5B1MNNjx3019299; Mon, 1 Dec 2025 22:31:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 corp-2025-04-25; bh=cb7Hd6oKjyGRv72/x/r3cs2KptRvIBaVmG+qxCfoiow=; b=
 lQHq8jRhGpX5g6xKoNT+BfZVH4ZroR7CQ7LUIUbsQKK83N+Wy92Eg18t122kS4zT
 LnHsmNcKDo8mwu9UmXlh/bqC6oEtYF0lKM5ycLXrRZ/wAOHknJjoDiNAN07NPsCU
 fVuAcX2xCW3FBeTazy8uGDu6keeuAnlOM5qGLr30PQBMTvgV73Ql7aveF8jpOEfd
 KxQNVhP+fJJALxxwk2kCVKt4lI7a1fJYMePuXBS50KcB4Rld4YhQzd2csEbpeMll
 islXn2yacBeq8vd41zaZf+8yHmgZgpb51LpQo3pi3UCtWEVB4OBR9NI4QF18xqGW
 lL5V+c1rZ9DGu2GgLx4hNw==
Received: from phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta01.appoci.oracle.com [138.1.114.2])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4as845sk6j-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 01 Dec 2025 22:31:34 +0000 (GMT)
Received: from pps.filterd
 (phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 5B1KrpQn016550; Mon, 1 Dec 2025 22:31:33 GMT
Received: from sn4pr2101cu001.outbound.protection.outlook.com
 (mail-southcentralusazon11012048.outbound.protection.outlook.com
 [40.93.195.48])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 4aqq98bq1d-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 01 Dec 2025 22:31:33 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=S3ive2JNzPD15Iwxkf3d9gvyY/Dtp7mIAUf97WUGydF3gTc1rzOqT7r6aKpHW9nJRIn4CqUGZwXAHTWV96RdVolt0Xaaf2vx39k963652dmKeJt+m3U5rz4afK41h3MPxXNGuhD0xf8tZ4Km6czIqAhcFsHsrNhBGQANckZ2sZtaYMY5KuEzA7HLnYMPX53Jqj9q55u6U9UkwNgmHYDUbhDzp6vsTSmMcVw+DQWNF1/HqtmYItD+4m6LJyN5rCO1p4Odk/fDB1na4aRZW5dopB9IUpJptNj1jqSrm9uWpatMYUklzqjNq7jj/hKobbb+XtPwqyUL6Abui4S6HCvaAw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cb7Hd6oKjyGRv72/x/r3cs2KptRvIBaVmG+qxCfoiow=;
 b=H9aPG7LBUNrsfv9uTfLqcwHfP9wuHr9Gi6nbXKklUDt78MS9JmVWcUyvBYu0ZCc95htQ/JaqDUI4sQ6CVk/WiMHGxMvnrWltJcPO4rboEA9YuB8pAdXKda3qVx9kqQtlXUW7fyWsPTEJYNVVdX2MQPo3wgiKBXak8qpSwOgV6QOcJ67A0bs8H8X3cXptCoi6Lk2NJug4VL9Pa8AhSItI4NR9kGcIT99UN+mjXmIRImRg5mjdJxUFuJDSwEho3kOVCqBNBAQFa7T14KokeD1yQ0qG5Zp7pTM7/AndAaD6GbehpKj4CSs1RGQEm+wKr/lmg3iXShjP+lBD3Vli3+n1mA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cb7Hd6oKjyGRv72/x/r3cs2KptRvIBaVmG+qxCfoiow=;
 b=Os115bZPVEycxqbkQDFhUUO9IWSjrHHFHG1OOr2SZurDMwfmFT1NhKaLvks8HoXBOHHl07tRjfKdiq/VdVZQzDV8kwPok5j8ok1F15HewgukqMtV2YBPn9sJb7Ocv2jQFdfjc8EfhW8H7BkOG5y/Qd9arxtLnciLwIEo6maeQLc=
Received: from CH3PR10MB6834.namprd10.prod.outlook.com (2603:10b6:610:14a::11)
 by LV0PR10MB997589.namprd10.prod.outlook.com (2603:10b6:408:340::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.9366.12; Mon, 1 Dec
 2025 22:31:31 +0000
Received: from CH3PR10MB6834.namprd10.prod.outlook.com
 ([fe80::197b:c026:f421:9672]) by CH3PR10MB6834.namprd10.prod.outlook.com
 ([fe80::197b:c026:f421:9672%7]) with mapi id 15.20.9366.012; Mon, 1 Dec 2025
 22:31:30 +0000
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] ieee1275 : Add a check for invalid partition number
Thread-Topic: [PATCH] ieee1275 : Add a check for invalid partition number
Thread-Index: AQHcYxI9vz8zLUqp2UKfUKNDVb35Qg==
Date: Mon, 1 Dec 2025 22:31:30 +0000
Message-ID: <CH3PR10MB6834D62E7514C11A64DAB3A7BCDBA@CH3PR10MB6834.namprd10.prod.outlook.com>
References: <20251201065203.15736-1-avnish@linux.ibm.com>
In-Reply-To: <20251201065203.15736-1-avnish@linux.ibm.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_3c76ce46-357f-46de-88d6-77b9bbb83c46_ActionId=a5769c78-9fb1-429d-9f5f-55a7c3cc1a7e;
 MSIP_Label_3c76ce46-357f-46de-88d6-77b9bbb83c46_ContentBits=0;
 MSIP_Label_3c76ce46-357f-46de-88d6-77b9bbb83c46_Enabled=true;
 MSIP_Label_3c76ce46-357f-46de-88d6-77b9bbb83c46_Method=Privileged;
 MSIP_Label_3c76ce46-357f-46de-88d6-77b9bbb83c46_Name=Public;
 MSIP_Label_3c76ce46-357f-46de-88d6-77b9bbb83c46_SetDate=2025-12-01T21:57:58Z;
 MSIP_Label_3c76ce46-357f-46de-88d6-77b9bbb83c46_SiteId=4e2c6054-71cb-48f1-bd6c-3a9705aca71b;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CH3PR10MB6834:EE_|LV0PR10MB997589:EE_
x-ms-office365-filtering-correlation-id: a568ec3f-f287-46d8-ead4-08de31295fad
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0; ARA:13230040|366016|376014|1800799024|38070700021;
x-microsoft-antispam-message-info: =?utf-8?B?c1ZFaE5mbjZ2aldSc3gzRGFDNWxCdmlGa2RkaGxNcTV5a05kNGNMR0V4Tlls?=
 =?utf-8?B?TzJYUGorSnViTGlRb0dEbXU4TENPMmsvMkZZeVlGdGo4RXEwTTN0RXVXcXZK?=
 =?utf-8?B?QjF1U0twUVNrWmcwcllLN3FTanNvR3Zqa3BFZzg1WGlhYjBaVFhoa3pRTUFG?=
 =?utf-8?B?WjRTQmZHZVVLVTY4ejlMMzJtZ0taNFprZnJDTm5Uc1RrZGpoa2l3aFpiUGhu?=
 =?utf-8?B?Q210Mkk1SVZGM1pOcWtrNlNvWXNHYzJvTlpjWU1YbTFuM1VUbjZTY3drRi9T?=
 =?utf-8?B?Y3ZEZS95bDVCUnY2L0dvcXd0Lzg0M3dmTHdjVndibTFIR0hqVFhHc08yY0p4?=
 =?utf-8?B?S3M0SHJxQSs0ZkIvanpybGJYLzFIUGZkbnlUODRoQmdScU43eGFydzJjQ1E2?=
 =?utf-8?B?eENZLzlSS3RzTXo2QXB2QnBpeVdpbFpTQ3R0dmRzNzFGMXhidytSWlZBb0Y3?=
 =?utf-8?B?SXJ0dWEzbE5HMnNzV3A2ZUFkKzU4b1RtR3dLZG1VclZiZWtVYk95L2F4ZU5O?=
 =?utf-8?B?N2Y4L3VPc2FFWTlXQU1haEhRb1lyTDF0RjlneWcvODcrcFdCcUNDakNSNDVU?=
 =?utf-8?B?NlZ6dlh0ZFhwWUxwUVlubU9Fa21sSXNSK3hSY3VteW9GWUxuSUIwKzFkWTV4?=
 =?utf-8?B?bTBpaXhDbm40U2NhczRNRTM0UDFqUlZndEEyVStHNmRzWE9RcGdQS29ZMElX?=
 =?utf-8?B?TFRFdzBreFdra1c1aTN4MkZiczBxeVlucHZBN1lEbURmZzM0OTZiaGd5czVu?=
 =?utf-8?B?UGZZZFJoWkRyWW82Mk9DUmNIajZwakl1VjlrOXA0VldNbithczZGUDAySTJr?=
 =?utf-8?B?WHFBZFhVYWpobzRFejBtaWRUckI2ZGNIUHRoTFpCc0N6VDVRMmpVVVBDYWh4?=
 =?utf-8?B?TU9YVDJKLzFWWTgzTk1OOFlPS1FPR0Q2MWIya1Z1Y0JHTnhpVUNib0xnT2hu?=
 =?utf-8?B?WmJZS0Q4Z3MxMjlHTUdEWHdMZkd3SEZTeGZ3Smo5WktFQzI4ZVRWRGtFSC9v?=
 =?utf-8?B?aCtqWkRUdnFaQU1adlJWaURISG1zby9qaUpvdDdOQmNrSFdWQitpc2g2dXpn?=
 =?utf-8?B?NUR2N0E4TXBmbVZCY1JNV0ovMUI0TlBlSzRFMCttMmR2L3YzZzZYR1hqZUJR?=
 =?utf-8?B?QkVRbEFxNVljMHU2Q2VKSXNkby82ODRGa3p2dTNLeit4YXZEUzlHc20xNktV?=
 =?utf-8?B?ZUZkUFpSNXQ2R3AzZ0daY1hMZ0Z3SDRwOE5IN0wzQTdvNW4zWURIOVlwOHpu?=
 =?utf-8?B?dDVGeEcvZ1c0YXpCZmk0M0pLR0ZXUitzbFpVSmxVQVlTam8vS0FwQWcrc3B2?=
 =?utf-8?B?S1BSak8vdTloNWRRNE9HN2FxQTBwQWdzeHA5OHpGUUExVnZqK21lUzNNcW9z?=
 =?utf-8?B?c2llQXJwWUdmWTYvL0dEOTk0Rm9lTk1XN09uTnRPd0p4WHBTbkZiaEw2cFR5?=
 =?utf-8?B?Q251SVlmOUFpQmdRaUMvU2svU1VMWDB5ZTg2dmtLTTBMMWZSVU10d1VJMlJL?=
 =?utf-8?B?YVdnL29SL3JPVzhaMFRxN3BFcUN5Q0owNi9WOXErVnNLcFRYUUhsaENiZFcw?=
 =?utf-8?B?dkxRRUhtTGc3andWY3g0UzlSYU9pYUdxU1ZLbndjWkpIOE5wMVE1bjJ6NDBI?=
 =?utf-8?B?VlE1S21tUS9mcEZ4Q0J4My9GK29IL1pBQlhnQUFWM2EyUHp2QW1Vc3dUeUZr?=
 =?utf-8?B?eWRnMWw0S3kvelJhWm0yS1dkbzI4a3hiNExVREF0RHY3RWVINzJudGREQTh6?=
 =?utf-8?B?ZnhkQUFZL29LQkc4ck9FRGJvOWh3Q2JrM09KSlBJcVMzZXpuQncxWHRGOFpR?=
 =?utf-8?B?SzNDRFFxUGpWczNhN3NPOTlmTGhzcmdUazcreisxTCtXK3BJdThIVG93bjJv?=
 =?utf-8?B?ZzZsQ0x6di9VOTZXRlpoS09OUWRZY2pDWDl1RmJGR0VXbjhPRlRVSkdtY0wx?=
 =?utf-8?B?VEFXQ1QrWm5KUjFxTTZSWjR2LzFveitQVk5sNFNERGF4OWtkWjJLWVRwVFA3?=
 =?utf-8?B?dWYreW5lT2tvR3pvY2dGTGxpMFkzWnV1bzIwWVcxWGRHTTg2Z3NiRThhS1J0?=
 =?utf-8?Q?QwUTUC?=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CH3PR10MB6834.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(1800799024)(38070700021); DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?UWo2cWlFL05TM2lkVXFXMUdmR2NhTTJlY2ZjVEx1ZXVmT2Zmc0pjYW1zdG55?=
 =?utf-8?B?TmtWUnlCYVh0Y0k5ejA0eGF4RUFzSUt1Mm5UN3RpTFZsajNCU2UxOUM5cEVD?=
 =?utf-8?B?WDNtaXpaRUpnOEN4ekE0VHpJczlqbmc5VHlqYW4zV1dsb1RpV0IwSTBxR3BI?=
 =?utf-8?B?MGF2UjgxejVaWHVUUjBQbll5M1RBZXA2UE9kT0dsSmJQd0t6dk9tMGNKVVFx?=
 =?utf-8?B?QXAzeUdpUXhSaGYyQlpkM2dyNFlXeVZnLzZGcnZ2OUZ0MnRPMTFjZ3oyZCtO?=
 =?utf-8?B?azZQT1hwRm9yYXl6ajdWTkRqZC80K3FabkYxNVJIZjVhRC9Pai9aRW9JdXMw?=
 =?utf-8?B?OXM0dVVVc2hXcWZhbzZTZGdISThiTWF0S3JWR2ZtK3lnLzNHQ1c2eFJVZkEx?=
 =?utf-8?B?UVlUb1hTWXZkbkUweDlxR1NtOVFoQml2UTBIS2hsNTZ6SXpMMGJtdG5kZ0lj?=
 =?utf-8?B?bEdJNjl0U0lDcmJVYXN6a0NjTFBiWURWSVpTaVpkc1FqRWc5ZVpiQWJpY0pv?=
 =?utf-8?B?dnByZlN2bVdYL3ljaDhiUFZud01vUkljcm1uSGZaeHU5RW5MTEFkUlQwQnQ0?=
 =?utf-8?B?WmVjMSt1VG90NUNJN21Kb2JmMEJNV3ZrdUJtV1ZuMlVGak1QN1R0NkRyZjBy?=
 =?utf-8?B?UlVXcHN3MzlOMmFhU1Y4SzFSRzZXckdURXFYZVlpWGUvaytnQ29lanlWRkp1?=
 =?utf-8?B?VkZqY0dMVFBzaFB0c0luUm43Y0JpTW44RndIS3IxUURTMGJvcnpvczBTOXV4?=
 =?utf-8?B?RVlDY3NTcGk3OFpFV0RYZWNib29VaENqdUdHVnIwdG1pY3IzdGVnSEVFRjR6?=
 =?utf-8?B?MzNYOWxLQzR2R3VacCtSdGRQRDROL01mTnkzTy9HNFlETlJXaEVaUE9xUHht?=
 =?utf-8?B?NG56eis3WlUzWDBhTnZjYm54MjJHUWhKbjJ0bWVpeEdHRHc5Z1V5Sy9BNFUw?=
 =?utf-8?B?WXROU2YxWnRYbFdpWitJdzJjUGoyS2VqR1JoS1Q1d2praFI3S3lYN3RSUVhr?=
 =?utf-8?B?L1l4Q0JLTm5LV2VxNUxYWjVHbWZQeTlLb0kxYld2MWpUYXJ6SWVrMmtweGRu?=
 =?utf-8?B?cUVIdTRrZExDT2VORk5vN2JFRm5jdnVnSnJQb2xxWmpBWEpOZDNUaDRaRFRK?=
 =?utf-8?B?eFFKSlR2c085Y3pUYWxadzR0Q2dCZEIrbUxGUk9Neng2WjVjdTJ6cWQrWW1N?=
 =?utf-8?B?QkptdkRXVkVqbW42eEhhRTNBTGVxcHozR1dMbXptOHRCbTduWlYwRmp5a3VH?=
 =?utf-8?B?N2VvYkg2ZkJUVnExM3dwRnlweGEwbEhML3pkVXA5b2ZnQXMxV1BjY1YyWFg2?=
 =?utf-8?B?ci9ZZ1U4akdvWTc0YmZKTGRRbGVtL2dJdll0eFEzZHBsc0EzejYwZ0FpM0Rm?=
 =?utf-8?B?dGpqMG0wRW1WcEVqT08vRzZQK2ZFRDF6SG5hZnJuZFZmOFdGSC9WM3UwK1oz?=
 =?utf-8?B?aXU3TzliSS9JRmJISWo0TEFWb2ZleHoyeE52NjJtRlB4VitaOXg5bjVPbUs5?=
 =?utf-8?B?Z3gvdVNpL0pZTlN1MkgycDVPb1Q5QUsvMkhDSUJRZGVHKzZlcmU1Z2E3bzd3?=
 =?utf-8?B?K01LL1pyenVJVHhhY0N4ZnVydVRjSWNQZzhSQzNYTTl6SXZKZWEwUDJ5U2Vp?=
 =?utf-8?B?MVYrTDZ6MzJYdm1QQUREanM5RVNQTTlwTm4rQWJNSXBQYU43cGhVbXlCcHpv?=
 =?utf-8?B?azBGMHFRVXViMXhscFFKYmhaUFJEZStqOGF2aWNrVkJGVDVDSTVneEFQQ0RF?=
 =?utf-8?B?UkgxRHZaYVhycXpmejF5c2IxZDh2RlF4c1Q4OFBYUTBmY2JMNWRMbUlQbUZh?=
 =?utf-8?B?OVd3cnJnRXFPS1EzT01NT3pKS1R5ckNZcS9Jb2xiaURCdlZiUW1KUUJ3S3J2?=
 =?utf-8?B?dURwOTVHWU8yUVZ6UHBPL3Q2QTBTbjdJbCt1NXBlNmJqUW53NXQycWpsaDBC?=
 =?utf-8?B?TlM0bHp3bVNmYVI2N2JHS1B2ZGV4SExoUW05R2hraVM0REYzc2N0eGVJT1NH?=
 =?utf-8?B?SkNQWjVyV3ZCVGs4U3Z5clR0T3Y3ZHJQbU9sblZadG5aMzNlajJpZDA4Y3Fz?=
 =?utf-8?B?TjRBZ0ZTMEdhUnZvVkFlNU5wQmlYVHdmQitLOVRESm9jT0pBcnNSV2c4aTBK?=
 =?utf-8?Q?/kVHfcVCIyCTP8EaD/x/x+d0g?=
MIME-Version: 1.0
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: DeYI8+ghxxroJMZ6k2ahanpoz3h0LEUTJhIxkdnUIVmQEuKvV22ewsPPalQvuncRWgEO3wy+AG5wYgxqDiMpeXX7gYcWqM31jATRto9DdXC+u3FMqFRwSzYNeHpqxFv+nQ4ZLgteqcQ+1ov7e3+OoJldWtUP2l4RQC19a/DfjiUJieFsi674N4CNZWEvGo3NvjTwGXp92OsdpvgOSBYZaPYHv7F0yMWoo5vCpNNV/mgUW6TP9CGkbIXuzQ6NeKX/pX7svFjl6hWp439BXJGa1ROttvpS/FzeiiwgHUK4S72FcliOKzA1nB8HQFc8M/kWeOPr18e/vusgCr7xFlAL4BEMvONoPxEVoHI7+MKRPg7Y3a+DY6THJimkdLYae2nq76fbOpFd7OehhsfbB2p8UBpJw+hFL0Ba0tYtf0ziHbua9lijFwIMgYDi/oHyYnOR8pE2iksdHj1tBLkoV4wJj6IwN6bDyHPRWlB+migHVWFRaCw0Zy0+JxW5+BTgLCXt/Magf3GNvOjIU9bYh9GHH0Wi/4tAhCQt2O5wECD+FYdn1uObGQFV65N4o5xv6usu6C3Q5NISkOAUGVCC7ZdqQTR5VvM9a5X4ZW+GUscPZdk=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CH3PR10MB6834.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a568ec3f-f287-46d8-ead4-08de31295fad
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2025 22:31:30.1613 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: NtEQADm1LlrVqHeOvGjp/afzh8F5E8j/viNDUdVruhNNp9YzkhaITt3idtJazSfmQaluETjweJkZxgG9XZ/SDA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV0PR10MB997589
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.9,FMLib:17.12.100.49
 definitions=2025-11-28_08,2025-11-27_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 malwarescore=0
 adultscore=0 spamscore=0
 bulkscore=0 suspectscore=0 mlxscore=0 phishscore=0 mlxlogscore=999
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2510240000
 definitions=main-2512010181
X-Proofpoint-ORIG-GUID: oG308il-EptEcYHRG3v4s1DgYuDsyM1G
X-Proofpoint-GUID: oG308il-EptEcYHRG3v4s1DgYuDsyM1G
X-Authority-Analysis: v=2.4 cv=W8w1lBWk c=1 sm=1 tr=0 ts=692e1746 cx=c_pps
 a=XiAAW1AwiKB2Y8Wsi+sD2Q==:117 a=XiAAW1AwiKB2Y8Wsi+sD2Q==:17
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=wP3pNCr1ah4A:10 a=GoEa3M9JfhUA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=VnNF1IyMAAAA:8 a=0IQZNFeSzocJnNzZOpcA:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUxMjAxMDE4MSBTYWx0ZWRfX93HqiNoWK8mA
 LKwLT4+hstUhKGhSkm5sqUFqvplpWEvl0YwosDglGz/piLjFF9J8MzvQxofFv2xvCVUAXobvYTr
 tfL86+tPcH2zCiZYmnVtYlQ+mVTDU+kFYyegFfYiRg5RPWVjSs8bDAAz0hhpGwfb/d8+qiqrXpH
 ric+gdiUaX+STDgBexZP1lNp/YeXVoYlMU9ei2X8ix0tCxLBWro3FFUDkIKpa5I21lrzBIiJjA6
 qGciqj/28ocu2ow8KP2VasJl1W3cyEGQ0tf3RKWKBYwsxvwB7zZjTm6x5DUwWGOsk0XzRxnN+tU
 Nr0mpgoyQHimjBzvOrH3G3yX1nkWDN1NtkUPJM2dOk7+yLIgAiNG+BXMGxoEMVPqrLKg/l0gOTr
 vDK+UF1mmynqkWR6CrUEDZmxEtAEow==
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=alec.r.brown@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
From: Alec Brown via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Alec Brown <alec.r.brown@oracle.com>,
 Daniel Kiper <daniel.kiper@oracle.com>, Avnish Chouhan <avnish@linux.ibm.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gTW9uLCBEZWMgMSwgMjAyNSBhdCAxOjUyIEFNLCBBdm5pc2ggQ2hvdWhhbiA8YXZuaXNoQGxp
bnV4LmlibS5jb20+IHdyb3RlOg0KPiBBZGRpbmcgYSBjaGVjayBmb3IgaW52YWxpZCBwYXJ0aXRp
b24gbnVtYmVyLiBncnViX3N0cnRvdWwoKSBjYW4gZmFpbA0KPiBpbiBzZXZlcmFsIHNjZW5hcmlv
cyBsaWtlIGludmFsaWQgaW5wdXQsIG92ZXJmbG93LCBldGMgd2lsbCByZXN1bHQgaW4NCj4gYW4g
aW52YWxpZCBwYXJ0aXRpb24gbnVtYmVyIHdoaWNoIGNvdWxkIGxlYWQgdG8gYW4gdW5kZWZpbmVk
IGJlaGF2aW9yLg0KPiANCj4gU2lnbmVkLW9mZi1ieTogQXZuaXNoIENob3VoYW4gPGF2bmlzaEBs
aW51eC5pYm0uY29tPg0KPiAtLS0NCj4gIGdydWItY29yZS9rZXJuL2llZWUxMjc1L29wZW5mdy5j
IHwgMTAgKysrKysrKysrKw0KPiAgMSBmaWxlIGNoYW5nZWQsIDEwIGluc2VydGlvbnMoKykNCj4g
DQo+IGRpZmYgLS1naXQgYS9ncnViLWNvcmUva2Vybi9pZWVlMTI3NS9vcGVuZncuYyBiL2dydWIt
Y29yZS9rZXJuL2llZWUxMjc1L29wZW5mdy5jDQo+IGluZGV4IDNiNDkyZGQuLjI5YmRiNzIgMTAw
NjQ0DQo+IC0tLSBhL2dydWItY29yZS9rZXJuL2llZWUxMjc1L29wZW5mdy5jDQo+ICsrKyBiL2dy
dWItY29yZS9rZXJuL2llZWUxMjc1L29wZW5mdy5jDQo+IEBAIC01MTIsOCArNTEyLDE4IEBAIGdy
dWJfaWVlZTEyNzVfZW5jb2RlX2Rldm5hbWUgKGNvbnN0IGNoYXIgKnBhdGgpDQo+ICAgICAgfQ0K
PiAgICBpZiAocGFydGl0aW9uICYmIHBhcnRpdGlvblswXSkNCj4gICAgICB7DQo+ICsgICAgICBn
cnViX2Vycm5vID0gR1JVQl9FUlJfTk9ORTsNCj4gICAgICAgIHVuc2lnbmVkIGludCBwYXJ0bm8g
PSBncnViX3N0cnRvdWwgKHBhcnRpdGlvbiwgMCwgMCk7DQo+IA0KPiArICAgICAgaWYgKGdydWJf
ZXJybm8gIT0gR1JVQl9FUlJfTk9ORSkNCg0KVGhpcyBjaGVjayBpc24ndCByZWxpYWJsZS4gUGxl
YXNlIHNlZSBob3cgZ3J1Yl9zdHJ0b3VsKCkgaXMgaGFuZGxlZCBpbiBjb21taXQNCmFjOGEzN2Rk
YSAobmV0L2h0dHA6IEFsbG93IHVzZSBvZiBub24tc3RhbmRhcmQgVENQL0lQIHBvcnRzKS4gRXZl
biBpZiBpdCBpcw0KcmV2ZXJ0ZWQsIHRoZSBjb2RlIGFyb3VuZCBncnViX3N0cnRvdWwoKSBpcyBm
dWxseSBjb3JyZWN0Lg0KDQpBbGVjIEJyb3duDQoNCj4gKyAgICAgICAgew0KPiArICAgICAgICAg
IGdydWJfZnJlZSAocGFydGl0aW9uKTsNCj4gKyAgICAgICAgICBncnViX2ZyZWUgKGRldmljZSk7
DQo+ICsgICAgICAgICAgZ3J1Yl9mcmVlIChlbmNvZGluZyk7DQo+ICsgICAgICAgICAgZ3J1Yl9l
cnJvciAoR1JVQl9FUlJfQkFEX0FSR1VNRU5ULCBOXygiaW52YWxpZCBwYXJ0aXRpb24gbnVtYmVy
IikpOw0KPiArICAgICAgICAgIHJldHVybiBOVUxMOw0KPiArICAgICAgICB9DQo+ICsNCj4gICAg
ICAgICpvcHRyKysgPSAnLCc7DQo+IA0KPiAgICAgICAgaWYgKGdydWJfaWVlZTEyNzVfdGVzdF9m
bGFnIChHUlVCX0lFRUUxMjc1X0ZMQUdfMF9CQVNFRF9QQVJUSVRJT05TKSkNCj4gLS0NCj4gMi41
Mi4wDQpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnVi
LWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUu
b3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
