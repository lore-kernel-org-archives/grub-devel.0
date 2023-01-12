Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pFq8t-0007ie-2v
	for mharc-grub-devel@gnu.org; Thu, 12 Jan 2023 00:28:47 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lidong.chen@oracle.com>)
 id 1pFq8p-0007iP-NW
 for grub-devel@gnu.org; Thu, 12 Jan 2023 00:28:43 -0500
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lidong.chen@oracle.com>)
 id 1pFq8l-00007P-GX
 for grub-devel@gnu.org; Thu, 12 Jan 2023 00:28:42 -0500
Received: from pps.filterd (m0246631.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 30C410ml004958; Thu, 12 Jan 2023 05:28:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : cc :
 subject : date : message-id : references : in-reply-to : content-type :
 content-id : content-transfer-encoding : mime-version; s=corp-2022-7-12;
 bh=ymU+akbubawZxqpLVCq46KPhcBDNxhTHijT1qW7PLWI=;
 b=HSxAbIwb8kJTQNCGcI9J5HIFRSGg66ytwFs7RjQ+ZtLRFvfOcosACbWXstijvBVnDpBf
 8JEtgp7M0csJwtWSbcsmi9uFo/44FUZGMTMWqnmvSazbClfdL9XTE7PkfH333uKQciiw
 LHDU49Yd6yaDvB2jYF5TZ5MAuprA0iUUfusf9NlsMo4f5CGuz8M9Bg0iezOGmBoTw9qY
 WguX9vIDNv65l3i/ysNJw2r1qMOgWf+wOqIQCbRZeDaZOWcenhj0n485TKIC5sG0Rx79
 +usndeEyMNkQoFV0880jt61IgG5Tt2MeRnsRdZhePWHuos8J0ygFcsavnDSp15uJzSvB Qg== 
Received: from iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta03.appoci.oracle.com [130.35.103.27])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3n1y1nhnk9-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 12 Jan 2023 05:28:31 +0000
Received: from pps.filterd
 (iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (8.17.1.5/8.17.1.5)
 with ESMTP id 30C4c1lu021767; Thu, 12 Jan 2023 05:28:31 GMT
Received: from nam10-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam10lp2105.outbound.protection.outlook.com [104.47.55.105])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 3n1k4pqs6m-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 12 Jan 2023 05:28:31 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=gc/7Xrwg2+rs+JGgCVrfp3FKR+bm6/l8hJCZ9la4x8L/cCMbX0OmYe83ehlDrTshgzJYJUQMIVsho8GZbPuGcIY2hfDs44J1q58r+hkMbcSHtQXpSpQxFp/zkGn88ntb3Sgz08Dt8Im2FzXQ316h589D0qXFKbGHEs2t64HXgBO78Q8bnL/ZqgoeZ5SIMugMv2LxzNEytBKCXJocXMrVggr66FxaR36imaoghkC3waiW4RnLYNJTPk4TVXNtnngg4j0wMOreYq64NqCQ9DZfKJz/KiTnLv1h4e+6BtNXhWW43WOfgIg6y34V9AUFP/S+IkBsMmoeBXBWcyBF+rB9yw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ymU+akbubawZxqpLVCq46KPhcBDNxhTHijT1qW7PLWI=;
 b=Js8Oks1YfrNQeb3ylzwRl74ok9O7uC7TYVvHOgzKYl/3Ph4Nyq95OSZBJ82GcWR6+szrxZ8wpg2NfSWX5aI3xYpHe9u2hd27f3qzQjoioOqjXzVg+UUSX1B1X4xPBYerQhaegmlSr93jWqgtohQmo0Vab9MaA3HIxBGz2a/XSZDUVqqwAMQ0XmW0lSRl2Ku/MAngGh+JeQm+Y/BVI9RNzVvPGiuen3FtDQfYEJhYAR0GP/ull8RxvpOGF5qVRHPI6f8F8HruZw4ScgVJNJo/B+R608JJLYvpKcTIvBml3a9eXu9G4mdonclVut3Lb3aVTQl0ANUBM27tv+IoTlEoSA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ymU+akbubawZxqpLVCq46KPhcBDNxhTHijT1qW7PLWI=;
 b=rFVBmZ+Omtr226v4GmPh2oAS6dLiStwOxr9Cofiqlk2vueoTuJiuT/uyBrYd4987Zl7bjgLU1xIvqk4NmRjhRg/Vco+a3HB44RbJ1I8FHjoR4i/SBTf4sBd3fxFSVFmdtfkS2z2ufBWEtYmUCjHnuSvL70RNILn77f40iLBmha4=
Received: from DM6PR10MB2860.namprd10.prod.outlook.com (2603:10b6:5:66::32) by
 SN4PR10MB5637.namprd10.prod.outlook.com (2603:10b6:806:208::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.6002.12; Thu, 12 Jan
 2023 05:28:28 +0000
Received: from DM6PR10MB2860.namprd10.prod.outlook.com
 ([fe80::7a47:7bf2:e578:dce8]) by DM6PR10MB2860.namprd10.prod.outlook.com
 ([fe80::7a47:7bf2:e578:dce8%5]) with mapi id 15.20.6002.013; Thu, 12 Jan 2023
 05:28:28 +0000
From: Lidong Chen <lidong.chen@oracle.com>
To: Thomas Schmitt <scdbackup@gmx.net>, "grub-devel@gnu.org"
 <grub-devel@gnu.org>
CC: "fengtao40@huawei.com" <fengtao40@huawei.com>, "yanan@huawei.com"
 <yanan@huawei.com>, Daniel Kiper <daniel.kiper@oracle.com>
Subject: Re: Proposal v2: fs/iso9660: Prevent skipping CE or ST at start of
 continuation area
Thread-Topic: Proposal v2: fs/iso9660: Prevent skipping CE or ST at start of
 continuation area
Thread-Index: AQHZEU3YPKqlkCy9UEeXHbETagMpK66Q/VKAgACwLACABClngIAAISsAgANMTQCAASZsgA==
Date: Thu, 12 Jan 2023 05:28:28 +0000
Message-ID: <87CFA906-7363-4690-BC1B-9771F32EACE6@ORACLE.COM>
References: <230133879046361020781@scdbackup.webframe.org>
 <12539387680444945206@scdbackup.webframe.org>
In-Reply-To: <12539387680444945206@scdbackup.webframe.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-mailer: Apple Mail (2.3696.120.41.1.1)
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM6PR10MB2860:EE_|SN4PR10MB5637:EE_
x-ms-office365-filtering-correlation-id: 4781452d-cb3d-4ae6-42ad-08daf45dd602
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
x-microsoft-antispam-message-info: t7P6kKTX49PJ7YlC++CcgsKkjbcdR4YBr8og9t+6p1pPqqrdadLwzcZ6CqWpM/pTa50+HVc3y/FpqB6QnXyfJMan6aAtZgevx2JMYUmiv3rPLAZxKtJR/VSenF9Fvy0+80pwdAqSaCsQBPWyR4cdNQfk/sUvh+L9t7HG6aahPWQYvv0dSkdJAygt+qrJ+XZIGnn32rXg3RYQFNJmjfw9/C/iQ5gCJpVgvp8sn55v86mHF4hxWpCO46vHOgXA3s9V0N7yTx9zwivgPjNizzMJj68881bX7CBLl8OMnIzxhBA4JWUwIzFNfQs/KT/Sd4XL0/3eqDd5oJO5MgOdiQtNYxVWdjU2Xge6EqFuf5R43LgDLaNWtIguWdpIXg5Sumke5WYTout2hoAN1ZgEP7A6uy3+DKqoTS/ETMSIGyl66oELdUo+Ik8ulY2jHcZuAOfjMb4qpEgU3KFG5KAj0ZVMSRzo5VnavMcsXJ8j+d8ck8YrHrrYbYcrpZw/+iD+9HHkkDVAjlCX7fEeDKW51jab7L7h7J3Pja/UQJlrxDZ7U1PcNA9vC9CpZzy4yF1cqRufMJafReOAuDYLVfyukLA+ueNF634eBDZY6vC0RqJQ8gsVLoCHHiR9al31kY13qH+qVYAiWBPP4egXFGmJ1aW31EdtANDQRglaBmVqPi4YqZVejz0O98DS2DpPxTzaBIO+ftywGG3p9R2a2G65DZbrHw==
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM6PR10MB2860.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230022)(366004)(136003)(346002)(396003)(376002)(39860400002)(451199015)(6486002)(5660300002)(36756003)(478600001)(33656002)(966005)(2906002)(54906003)(44832011)(122000001)(8936002)(2616005)(71200400001)(110136005)(316002)(38100700002)(83380400001)(186003)(6512007)(38070700005)(6506007)(41300700001)(107886003)(4326008)(8676002)(66556008)(66946007)(66476007)(66446008)(64756008)(76116006)(86362001)(53546011)(91956017)(3714002)(45980500001);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?NHRFT2krN1VpMnE5b09LbG05YzZTZk1HSURETEZLLzN5NHYyTTdONHFQOTJW?=
 =?utf-8?B?ZUo0aGUvVlZuMmFaT2NsdExXc0pBdTVSakRacVB5NFFNYkkxMy81Nkw1UmZs?=
 =?utf-8?B?RVF3ZS9UQ0tWQkZ3RVdlbzdZa2JFOXZ1Tm1VZUhYTXQ3bkN0aUNkT1R1a2tN?=
 =?utf-8?B?dG4rOTh1bk5HdDdPbktUaGNVRXIvWWppTjBkWUg5dGpsRndDL0tFOHFuZ1Uy?=
 =?utf-8?B?bWg1amI3VS9EemJCYjBoRGRwaFQ1V2RxOS9ma1BxRGY2NzZCSnFHMG42MUY2?=
 =?utf-8?B?Mk9TTnVSQjVUOFlDTkxIaTljcW5jYTZMSHYwVTB5RVpIeXF0bEp4RlV0ZlRa?=
 =?utf-8?B?L1pEdEVwYXhmZW41MUVyQVNSWmx6blU5dEY0ejNkVVpoR2crbkY1WFMwbXFs?=
 =?utf-8?B?VHFrRmVscjJla2pMRTJuOE5GQ3NvK3FzdFplOXRnTUx5WlRYaE4zMW9pTFNY?=
 =?utf-8?B?UERDSVo0TzZZL2RXTW1Ca3hVQ2x0dzZTbFk2WWhKd1RZd0JjbW1EOG8vYk5y?=
 =?utf-8?B?T1B0WU9jMjBpa0VROHlIYUJybG1iQlJVS0NJUU9WQW1VZEh2QitvS2xyakY3?=
 =?utf-8?B?UFZNZkRLbHVsT2ZWaGxZWkNma3FJVkcvcll1bFFKWVErdWlRNm9XTlg1RlZz?=
 =?utf-8?B?NkQ5SGNicmNleEFHUDlvcC8ydEhOMnIvU3ZkNk9UZXhUU3E2TC9CNm9qdUxL?=
 =?utf-8?B?SDh4S0ZzcXBsREN5cTk4UGp4cE03YWJDakRYQm8vcktaL0d2YUJaR0lpcFg2?=
 =?utf-8?B?Q0xXQzB6czhUMGZ1R2VzbkNJUVdUbVN6bFlQOEpaUk93dnNFeDRHTDloYXNH?=
 =?utf-8?B?WXhVUkZvQjkrUUc1WCtnWHNQRThBLzdJM25Pd1lDWUlCMHEvbHZZT3pEWHdo?=
 =?utf-8?B?OEd5Z3BkMklHQ29ub2lVNG1TNkZjSFVnV0U4L1VoT3hER3pJNUVFbFJHUWhq?=
 =?utf-8?B?RklmcnNNMWtyL3NPVHd2UWdIRzg4dkdWbEZmTklwZTJjejQvdlhJVjVmU1g3?=
 =?utf-8?B?SEFhK3JZUTU2dnFLK280YWJaQmkwK2xrcU94RXFXZkNVbXNBRERsWjJjZG9V?=
 =?utf-8?B?bEJMRHovbkV5a05yMlRLbHM1L1hlKzVxR2k2MWNyMGRzaDJUaVcxYnZsUHhX?=
 =?utf-8?B?ODJoaU5URnJyYjRLUEkvQk9MR3l2cDZ5eW9UdGVpQWZqRmt5UGJhWUVBWTQ2?=
 =?utf-8?B?ZjFjaVlDc1Z6MVJhRlVnVUVoUUVERnBCU2p0TGR0ZFhvdzZGMG41YXdVWFNi?=
 =?utf-8?B?YWxZQ0Q2VEFUaFUwbkk3SjdnZTY5dytIYkQ1eE1vSW5qaXAzaWtScDlxempl?=
 =?utf-8?B?UFVTcFVYQUdZRmRraUVSR3dqbTZ4QTQ3Z0hsQjMvY05tQm12YjlsM3NrWHVa?=
 =?utf-8?B?Ry9ydHJXZHFURkFGRDRTNFFRWXdEREpvb0dNVDZDYlJFcGhYY1RhZDQxQ1ho?=
 =?utf-8?B?bU13WEdJYWZUZlA3YU11bmRMcmZPa2F6Y2hKUHQ4TnY3WVgxbFUyTHdxU1lW?=
 =?utf-8?B?eC9OYlRaSzRjcC9kVWZhNy9XMm41OHZJbHh5cjNkTkx0V3MvVDBSdmlwTFF5?=
 =?utf-8?B?cnp1UjFWZkNvL1EzY0R6M3ZqVjRLQmFPUVB4RXBwMmY1bGVLejFabWRSYTA3?=
 =?utf-8?B?TS9vRjZsYUpINS9jVk5JRU9BZlAvNlpCWHEzUVdmb1F1Qmh1TG5XQkZRTW9N?=
 =?utf-8?B?NkNHUHRIYy9FaFduaGlTeVduTkoxVldIN21jYTNMV1Axa1B5MklCakROT0lL?=
 =?utf-8?B?OHd4UER0NTQwcWVId2NLLzNLNUI3ZXJHTWIwT2JOTVNSQzQyVlVCa1VTM2t4?=
 =?utf-8?B?U3VtZnE3dGFHWnlwVVRkQ0xNQWc4RzRHYVg0SE55Vlk2dnQ1RWkzL0cwcUtk?=
 =?utf-8?B?UCtFbW9BSzdaZ2pTS2pUMW1HWDNHcGpBbVdydGJ1dTIxUmdDVVVidGtZYjVJ?=
 =?utf-8?B?UEEya3RpWXM3Z09VM1pqbVNaQUYrV1BDYzBkaXA2bWFaWE1KZ24xZmN0YWZn?=
 =?utf-8?B?VlFKODBWM25jTE1TaytmOGhkTU14Q2ZTcnkwcGtEZlV2WHJ1S3R2M3M5bmI0?=
 =?utf-8?B?R28wK3ZQVHh4WlQzSzBBWHJGKzFWbllsbjdhcW9tWUx3TlBicHpaMktJNmRp?=
 =?utf-8?B?UE85YVRBZEMyN3hEZjBXM2hkVGpYbVB6NVR6dVJWTFRvVUdVanh5K1p5eEEx?=
 =?utf-8?B?OUx5cHc0b0o5WDNVRkdmNElod2tXWG51emVqZ1l1UkJ2SHpCdjkrTE1kQkp3?=
 =?utf-8?B?U01lSkJvTzlCYjRONkxDK2wySFJBPT0=?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <B8992ABC9D547A4A910BD4B4E25C8979@namprd10.prod.outlook.com>
Content-Transfer-Encoding: base64
MIME-Version: 1.0
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: lEr/rFYzXIsm/NZYxQ/WIvfKfkFH3nBfwLxdDZEsK59SWlIUSJaXkL5peR4QtTdaxNc4syUPCiOaHN2xNg9S+75DZ8Sk8dqVB+ix+Q1m5NjcPNAl7nClx/G3Nk0ifiIGjkxyBmrjlLDD1bxhjrhX94rj4T4eHItplnDc9b47LyO1x/vF7FbY9TueX9SRTAFOLmzLDpCZ7veuhVu7eesL1DgN/bJQzc/7/Diisn6GJx55DQUiTaMQPLBYVUKWrpzcMmB4ioQdPucMzjYz7/VDdcGOYzryx6tdOZ13WF1ljm8boTVPXUv1v77SUxA+u/yHQFg8y2zXkivQtMvCqhdLRVbWflkSJikGJMaNyEFTRwRlRcT2ex0f+f64M+P1PMiXyI6JAet/RAiu8h7GKR3oXNF4uR+crWTMhKeydmPnZZQ6mN+pE4MJBAiHGyGl+I7RLAm2WkhmwHlK263nOthcxGI2vgEa2XQjJH5WE30jWOvDg24M4ZG1WKrPpDNVyPc+rbAn20o3AbVTRcrwwHky40U3qS8zGJw0JF4WJV9p243L2G9I/V3NDugn+QKfuHZDy11qKpjEoHtkq5QR2BwlcHhuAW4aZh7XXHkT9Ws/HPCItaVzbDd5MqKl/mIvhKusTeR6Sjo25ph/RsAMzH3tVNmeHLM0LiV6cvH4HTVU74fWJhDXuny7bvdPdyz0F6TsSFUgrMf+nzMwjOocGWrx4PrNkrokybxtmNIcoUdb6UDabkS06luQihkqFdNO+iZNehZUV3kr1w7L8oCxr1Ef6+ZxDnXYHqL3gvAUUzsmjig=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DM6PR10MB2860.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4781452d-cb3d-4ae6-42ad-08daf45dd602
X-MS-Exchange-CrossTenant-originalarrivaltime: 12 Jan 2023 05:28:28.5642 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: zyLkLJ2cpgV06OUGK7ngnPUFKMsWn3n+3rmE89D23Tozwy5xg4yaVEh1bIMV09HITVKViJi7THYtfb4YlSGC1A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN4PR10MB5637
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.219,Aquarius:18.0.923,Hydra:6.0.545,FMLib:17.11.122.1
 definitions=2023-01-12_03,2023-01-11_03,2022-06-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 phishscore=0 suspectscore=0
 malwarescore=0 mlxscore=0 bulkscore=0 mlxlogscore=999 adultscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2212070000
 definitions=main-2301120035
X-Proofpoint-GUID: niA1ym-ozw8GaGjgQZ4WTXlyI8BQ7x-g
X-Proofpoint-ORIG-GUID: niA1ym-ozw8GaGjgQZ4WTXlyI8BQ7x-g
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=lidong.chen@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Thu, 12 Jan 2023 05:28:44 -0000

SGkgVGhvbWFzLA0KDQo+IE9uIEphbiAxMSwgMjAyMywgYXQgMzo1NCBBTSwgVGhvbWFzIFNjaG1p
dHQgPHNjZGJhY2t1cEBnbXgubmV0PiB3cm90ZToNCj4gDQo+IEhpLA0KPiANCj4gaSBjcmVhdGVk
IGFub3RoZXIgYmFkIElTTyB3aGljaCBpIGV4cGVjdCB0byBsZWFkIHRvIGFuIGVuZGxlc3MgbG9v
cCBpbg0KPiBleGlzdGluZyBHUlVCIChpLmUuIGJlZm9yZSBhcHBseWluZyB0aGUgcHJvcG9zZWQg
Y2hhbmdlKS4NCj4gDQo+IEJvdGggSVNPcyBjYW4gYmUgZG93bmxvYWRlZCBhcyBnemlwLWNvbXBy
ZXNzZWQgZmlsZXMgbm93Og0KPiANCj4gIGh0dHA6Ly9zY2RiYWNrdXAud2ViZnJhbWUub3JnL2Nl
X2xvb3AuaXNvLmd6DQo+ICBTSEEyNTY6IGQ4NmI3M2IwY2MyNjA5NjhmNTBjMzBhNTIwN2I3OThm
NWZjMjM5NjIzM2FlZTVlYjNjZWRmOWNlZjA2OWYzYzINCj4gDQo+ICBodHRwOi8vc2NkYmFja3Vw
LndlYmZyYW1lLm9yZy9jZV9sb29wMi5pc28uZ3oNCj4gIFNIQTI1NjogYTZiZGUwYzE1NjJkZTg5
NTlkNzgzYmNhMGE3OWFkNzUwZGEyYmMxMjliZGVhMjM2MmI0YTdjM2U4MzQyNmIyYw0KPiANCj4g
VGhleSBhcmUgc21hbGxlciB0aGFuIDEgS0IgYW5kIGV4cGFuZCB0byAxMjggS2lCLCBlYWNoLg0K
PiANCj4gKFBsZWFzZSBkbyBub3QgbG9hZCB0aGVzZSBJU09zIGludG8gZXhpc3RpbmcgeG9ycmlz
byBwcm9ncmFtcyBieSBjb21tYW5kcw0KPiBsaWtlIC1pbmRldi4gY2VfbG9vcC5pc28gbGVhZHMg
dG8gU0lHU0VHVi4gY2VfbG9vcDIuaXNvIGxlYWRzIHRvIGFuDQo+IGVuZGxlc3MgbG9vcC4gVGhl
IGxpYmlzb2ZzIGNvZGUgZml4IGlzIG9ubHkgaW4gZ2l0IGZvciBub3cuKQ0KPiANCkkgaGF2ZSBk
b3dubG9hZGVkIHRoZSBJU09zLiBUaGFua3MhDQoNCj4gLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0t
LS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tDQo+IFRlc3Qg
cHJvcG9zYWxzIGZvciBHUlVCOg0KPiANCj4gSWYgcmVhZGluZyBjZV9sb29wLmlzbyBieSBHUlVC
IGxlYWRzIHRvIGFuIGVycm9yIG1lc3NhZ2UsIHRoZW4gbXkgcHJvcG9zZWQNCj4gY2hhbmdlIGlz
IGluIGVmZmVjdCBhbmQgcHJvdGVjdGVkIGFnYWluc3QgZW5kbGVzcyBsb29wcy4NCj4gT3JpZ2lu
YWwgR1JVQiBpcyBzdXBwb3NlZCB0byBqdXN0IGlnbm9yZSB0aGF0IHNpdHVhdGlvbiwgYmVjYXVz
ZSBpdCBza2lwcw0KPiBvdmVyIHRoZSBDRSBlbnRyeSBieSBtaXN0YWtlLg0KPiANCj4gSWYgcmVh
ZGluZyBjZV9sb29wMi5pc28gYnkgR1JVQiBsZWFkcyB0byBhbiBlcnJvciBtZXNzYWdlLCB0aGVu
IHRoZQ0KPiBwcm9wb3NlZCBzYWZldHkgcHJlY2F1dGlvbiBhZ2FpbnN0IGVuZGxlc3MgbG9vcHMg
aXMgaW4gZWZmZWN0Lg0KPiBJIGV4cGVjdCB1bnBhdGNoZWQgR1JVQiB0byBsb29wIGVuZGxlc3Ns
eSB3aXRoIHRoaXMgSVNPLg0KPiANClRvIHRlc3QgaXQsIEkgYW0gdGhpbmtpbmcgdG8gYWRkIHRo
ZSBJU08gZW50cnkgaW4gNDBfY3VzdG9tIHNjcmlwdCwgdGhlbiBzZWxlY3QNCnRoZSBJU08gZnJv
bSBHcnViIG1lbnUuIElzIGl0IHRoZSByaWdodCB3YXkgdG8gdGVzdCBpdD8gT3IsIGlzIHRoZXJl
IGEgYmV0dGVyIHdheQ0KdG8gaXQ/IA0KDQo+IC0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0t
LS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLQ0KPiBBYm91dCB0aGUg
cHJvZHVjdGlvbiBvZiBjZV9sb29wMi5pc286DQo+IA0KPiBUaGUgQ0UgZW50cnkgb2YgaXRzIGZp
bGUgL3ggcG9pbnRzIHRvIGEgZHVtbXkgU1VTUCBlbnRyeSBYWSBvZiBsZW5ndGggOA0KPiB3aGlj
aCBzaXRzIGRpcmVjdGx5IGJlZm9yZSB0aGUgQ0UgZW50cnkuIFNvIHRoaXMgZHVtbXkgZW50cnkg
aXMgdGhlDQo+IGZpcnN0IHRvIGJlIHJlYWQgYnkgR1JVQiBmcm9tIHRoZSBwc2V1ZG8tY29udGlu
YXRpb24gYXJlYSwgZ2V0cyBwcm9jZXNzZWQNCj4gYnkgdGhlIGhvb2soKSBmdW5jdGlvbiAod2l0
aCBubyBzaWRlIGVmZmVjdHMpLCBhbmQgaXMgdGhlbiBmb2xsb3dlZCBieQ0KPiB0aGUgQ0UgZW50
cnkuDQo+IEJlY2F1c2Ugb2YgdGhlIGV4aXN0ZW5jZSBvZiB0aGUgWFkgZW50cnksIGkgZXhwZWN0
IHRoZSBDRSBlbnRyeSBub3QgdG8NCj4gYmUgc2tpcHBlZCBieSBleGlzdGluZyBHUlVCLg0KPiAN
Cj4gICMgUHJvZHVjdGlvbiBiZWdpbnMgYnkgdGhlIGJhZCBJU08gb2YgSmFudWFyeSA5IHdoZXJl
IHRoZSBDRSBlbnRyeQ0KPiAgIyBwb2ludHMgdG8gaXRzZWxmDQo+ICBjcCBjZV9sb29wLmlzbyBj
ZV9sb29wMi5pc28NCj4gDQo+ICAjIEN1dCBvdXQgYSBjb3B5IG9mIHRoZSBiYWQgQ0UgZW50cnkN
Cj4gIGRkIGlmPWNlX2xvb3AyLmlzbyBicz0xIHNraXA9MTAyNzM0IGNvdW50PTI4IG9mPWNlX2Vu
dHJ5DQo+IA0KPiAgIyBBZnRlciB0aGUgQ0UgZW50cnkgaXMgcGxlbnR5IG9mIHVudXNlZCBzcGFj
ZSBpbiB0aGUgc2FtZSBibG9jay4NCj4gICMgVGhlIGxlbmd0aCBvZiB0aGUgZGlyZWN0b3J5IGVu
dHJ5IG9mIC94IHBsdXMgOCB3aWxsIG5vdCBleGNlZWQgMjU1Lg0KPiAgIyBTbyBwdXQgdGhlIGNv
cHkgYmFjayB3aXRoIGFuIG9mZnNldCBvZiA4IGJ5dGVzLg0KPiAgZGQgaWY9Y2VfZW50cnkgYnM9
MSBzZWVrPTEwMjc0MiBjb252PW5vdHJ1bmMgb2Y9Y2VfbG9vcDIuaXNvDQo+IA0KPiAgIyBSZW5h
bWUgdGhlIG9sZCBDRSBlbnRyeSBoZWFkIHRvIFhZDQo+ICBlY2hvICJYWSIgfCBkZCBicz0xIHNl
ZWs9MTAyNzM0IGNvdW50PTIgY29udj1ub3RydW5jIG9mPWNlX2xvb3AyLmlzbw0KPiANCj4gICMg
R2l2ZSBpdCB0aGUgbGVuZ3RoIG9mIDgNCj4gIGVjaG8gJCdceDA4JyB8IGRkIGJzPTEgc2Vlaz0x
MDI3MzYgY291bnQ9MSBjb252PW5vdHJ1bmMgb2Y9Y2VfbG9vcDIuaXNvDQo+IA0KPiAgIyBTZXQg
aW4gdGhlIG5ldyBDRSBlbnRyeSB0aGUgY29udGludWF0aW9uIGFyZWEgbGVuZ3RoIHRvIDggKyAy
OCA9IDM2DQo+ICBlY2hvICQnXHgyNCcgfCBkZCBicz0xIHNlZWs9MTAyNzYyIGNvdW50PTEgY29u
dj1ub3RydW5jIG9mPWNlX2xvb3AyLmlzbw0KPiAgZWNobyAkJ1x4MjQnIHwgZGQgYnM9MSBzZWVr
PTEwMjc2OSBjb3VudD0xIGNvbnY9bm90cnVuYyBvZj1jZV9sb29wMi5pc28NCj4gDQo+ICAjIENo
YW5nZSB0aGUgbGVuZ3RoIG9mIHRoZSBkaXJlY3RvcnkgcmVjb3JkIGZyb20gMTM0IHRvIDE0Mg0K
PiAgZWNobyAkJ1x4OGUnIHwgIGRkIGJzPTEgc2Vlaz0xMDI2MjggY291bnQ9MSBjb252PW5vdHJ1
bmMgb2Y9Y2VfbG9vcDIuaXNvDQo+IA0KPiBUaGUgcmVzdWx0aW5nIGJ5dGVzIG9mIHRoZSB3aG9s
ZSBkaXJlY3RvcnkgcmVjb3JkIG9mIC94IGFyZSB0aGVuOg0KPiANCj4gMDAwMTkwZTAgOiAgICAu
LiAgLi4gIC4uICAuLiAgOGUgIDAwICAzNyAgMDAgIDAwICAwMCAgMDAgIDAwICAwMCAgMzcgIDAy
ICAwMA0KPiAgICAgICAgICAgICAgIC4gICAuICAgLiAgIC4gICAgICAgICAgIDcgICAgICAgICAg
ICAgICAgICAgICAgICAgICA3DQo+ICAxMDI2MjQgOiAgIC4uLiAuLi4gLi4uIC4uLiAxNDIgICAw
ICA1NSAgIDAgICAwICAgMCAgIDAgICAwICAgMCAgNTUgICAyICAgMA0KPiANCj4gMDAwMTkwZjAg
OiAgICAwMCAgMDAgIDAwICAwMCAgMDAgIDAyICA3YiAgMDEgIDA5ICAwOCAgMDggIDFjICAwMCAg
MDAgIDAwICAwMA0KPiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIHsNCj4g
IDEwMjY0MCA6ICAgICAwICAgMCAgIDAgICAwICAgMCAgIDIgMTIzICAgMSAgIDkgICA4ICAgOCAg
MjggICAwICAgMCAgIDAgICAwDQo+IA0KPiAwMDAxOTEwMCA6ICAgIDAxICAwMCAgMDAgIDAxICAw
NCAgNTggIDJlICAzYiAgMzEgIDAwICA1MCAgNTggIDI0ICAwMSAgYTQgIDgxDQo+ICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICBYICAgLiAgIDsgICAxICAgICAgIFAgICBYICAgJA0K
PiAgMTAyNjU2IDogICAgIDEgICAwICAgMCAgIDEgICA0ICA4OCAgNDYgIDU5ICA0OSAgIDAgIDgw
ICA4OCAgMzYgICAxIDE2NCAxMjkNCj4gDQo+IDAwMDE5MTEwIDogICAgMDAgIDAwICAwMCAgMDAg
IDgxICBhNCAgMDEgIDAwICAwMCAgMDAgIDAwICAwMCAgMDAgIDAxICBlOCAgMDMNCj4gDQo+ICAx
MDI2NzIgOiAgICAgMCAgIDAgICAwICAgMCAxMjkgMTY0ICAgMSAgIDAgICAwICAgMCAgIDAgICAw
ICAgMCAgIDEgMjMyICAgMw0KPiANCj4gMDAwMTkxMjAgOiAgICAwMCAgMDAgIDAwICAwMCAgMDMg
IGU4ICBlOCAgMDMgIDAwICAwMCAgMDAgIDAwICAwMyAgZTggIDU0ICA0Ng0KPiAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgVCAgIEYNCj4gIDEwMjY4OCA6ICAgICAwICAgMCAgIDAgICAwICAgMyAyMzIgMjMyICAgMyAg
IDAgICAwICAgMCAgIDAgICAzIDIzMiAgODQgIDcwDQo+IA0KPiAwMDAxOTEzMCA6ICAgIDFhICAw
MSAgMGUgIDdiICAwMSAgMDkgIDA4ICAwOCAgMWMgIDAwICA3YiAgMDEgIDA5ICAwOCAgMDggIDJm
DQo+ICAgICAgICAgICAgICAgICAgICAgICAgICAgeyAgICAgICAgICAgICAgICAgICAgICAgICAg
IHsgICAgICAgICAgICAgICAgICAgLw0KPiAgMTAyNzA0IDogICAgMjYgICAxICAxNCAxMjMgICAx
ICAgOSAgIDggICA4ICAyOCAgIDAgMTIzICAgMSAgIDkgICA4ICAgOCAgNDcNCj4gDQo+IDAwMDE5
MTQwIDogICAgMDAgIDdiICAwMSAgMDkgIDA4ICAwOCAgMWMgIDAwICA0ZSAgNGQgIDA2ICAwMSAg
MDAgIDc4ICA1OCAgNTkNCj4gICAgICAgICAgICAgICAgICAgeyAgICAgICAgICAgICAgICAgICAg
ICAgICAgIE4gICBNICAgICAgICAgICAgICAgeCAgIFggICBZDQo+ICAxMDI3MjAgOiAgICAgMCAx
MjMgICAxICAgOSAgIDggICA4ICAyOCAgIDAgIDc4ICA3NyAgIDYgICAxICAgMCAxMjAgIDg4ICA4
OQ0KPiANCj4gMDAwMTkxNTAgOiAgICAwOCAgMDEgIDMyICAwMCAgMDAgIDAwICA0MyAgNDUgIDFj
ICAwMSAgMzIgIDAwICAwMCAgMDAgIDAwICAwMA0KPiAgICAgICAgICAgICAgICAgICAgICAgMiAg
ICAgICAgICAgICAgIEMgICBFICAgICAgICAgICAyDQo+ICAxMDI3MzYgOiAgICAgOCAgIDEgIDUw
ICAgMCAgIDAgICAwICA2NyAgNjkgIDI4ICAgMSAgNTAgICAwICAgMCAgIDAgICAwICAgMA0KPiAN
Cj4gMDAwMTkxNjAgOiAgICAwMCAgMzIgIDRlICAwMSAgMDAgIDAwICAwMCAgMDAgIDAxICA0ZSAg
MjQgIDAwICAwMCAgMDAgIDAwICAwMA0KPiAgICAgICAgICAgICAgICAgICAyICAgTiAgICAgICAg
ICAgICAgICAgICAgICAgICAgIE4gICAkDQo+ICAxMDI3NTIgOiAgICAgMCAgNTAgIDc4ICAgMSAg
IDAgICAwICAgMCAgIDAgICAxICA3OCAgMzYgICAwICAgMCAgIDAgICAwICAgMA0KPiANCj4gMDAw
MTkxNzAgOiAgICAwMCAgMjQgIC4uICAuLiAgLi4gIC4uICAuLiAgLi4gIC4uICAuLiAgLi4gIC4u
ICAuLiAgLi4gIC4uICAuLg0KPiAgICAgICAgICAgICAgICAgICAkICAgLiAgIC4gICAuICAgLiAg
IC4gICAuICAgLiAgIC4gICAuICAgLiAgIC4gICAuICAgLiAgIC4NCj4gIDEwMjc2OCA6ICAgICAw
ICAzNiAuLi4gLi4uIC4uLiAuLi4gLi4uIC4uLiAuLi4gLi4uIC4uLiAuLi4gLi4uIC4uLiDigKYg
4oCmDQo+IA0KVGhhbmtzIGEgbG90IGZvciB0aGUgZGV0YWlsIGluc3RydWN0aW9uISBJdCBpcyB2
ZXJ5IGhlbHBmdWwgZm9yIHRoZSB0ZXN0IGFzIHdlbGwgYXMgZm9yIG15IGxlYXJuaW5nLg0KDQpS
ZWdhcmRzLA0KTGlkb25nDQoNCj4gLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0t
LS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tDQo+IA0KPiBIYXZlIGEgbmljZSBk
YXkgOikNCj4gDQo+IFRob21hcw0KPiANCg0K

