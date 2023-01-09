Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pEmfu-0001oi-1g
	for mharc-grub-devel@gnu.org; Mon, 09 Jan 2023 02:34:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lidong.chen@oracle.com>)
 id 1pEmfl-0001oO-6V
 for grub-devel@gnu.org; Mon, 09 Jan 2023 02:34:22 -0500
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lidong.chen@oracle.com>)
 id 1pEmfg-00035D-Rn
 for grub-devel@gnu.org; Mon, 09 Jan 2023 02:34:19 -0500
Received: from pps.filterd (m0333520.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 30973wWe017201; Mon, 9 Jan 2023 07:34:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : cc :
 subject : date : message-id : references : in-reply-to : content-type :
 content-id : content-transfer-encoding : mime-version; s=corp-2022-7-12;
 bh=lB1DZ1rPiWNSptg3FcXo8+4qjN9MRrb9ZLeuFa7Vt68=;
 b=NE1q5rmRc+G4NfzKgr0xW/GOWPt8saO9W0f8Yk2zMgtsAWQee6E9SHTG31n7IEy4Stzo
 0vn+S8vGkKB5pDja4M5kRBeGM84VuKsQkxMXn2tjVl3klBBWh/+U3MZyKJgn3ZyF/Lc1
 3ve8EHce1SnkZz4T0NknnyoDl0lNwFWYlGOkn++IYIfoVP5tszn0Li65crJwYITbfCCJ
 MHqBR9MNoPkj4mfvUBBbqqdwaf04rGnODnUIkU6s2HgWJ+rD7ybub62JETO6G9fb7tMx
 25p50X+ImLfbhHLkjUqolmqLatu57j9ktRha9SNXRFF5tPc5134Rknhl8SPanvhcEEVS 0A== 
Received: from phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta01.appoci.oracle.com [138.1.114.2])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3my0sca19w-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 09 Jan 2023 07:34:10 +0000
Received: from pps.filterd
 (phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (8.17.1.5/8.17.1.5)
 with ESMTP id 3096xMLh000811; Mon, 9 Jan 2023 07:34:09 GMT
Received: from nam12-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam12lp2045.outbound.protection.outlook.com [104.47.66.45])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 3mxy63mp43-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 09 Jan 2023 07:34:09 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=IutSByFk1vp4jBT0SYYWP9hNEUBUMGwfp3jn9xzs40eieUWkdSlxxEwg2n/75xUvgPKrAhEsD9bEkM0ctBmQeodi2LomH6Rrg+VLY7PeNDf5tHmbJ4MXLbWJ7ADfBV0CmqK6jd2FAFjCOSl9d8+0kN06rmg80P2WKdZlJPFdbnC/C2L0RoMWKF2DlF7mchRonUe10vsP+HOhtmS0iM7fn2Uwkj3IE3eN/x26bjMEH0i1QBraHWZlEujY/BsZOEJck5OayLYC7zHSsO/DbnlHkrl+bzUHIkChJF3h2tc1UYhYEdKVvSsGLWXiLuzsiJn4Blgbr9B45zBzRo8BA8TeIw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lB1DZ1rPiWNSptg3FcXo8+4qjN9MRrb9ZLeuFa7Vt68=;
 b=AUktZFgbv0uAUTiirt5f9AcAm6K9desJIW/kD3Th/lvpsiTlfo0pYINkpN1cItMA8Lhmk1WYJNHv2s3lcHBGa1bKMCVip8Ez+vk89LbwMBotEtFQsXDpbcaAhY447ov892t6x4vpplxe6JWbswj/i9P9bA+anJq6EoWcgRd7dvVU3/zuWrZfdvmG99t5l1NDKuTrp0DQMTL7E/+uENvuefwwqmKGAeABz15iqEkVBA88hOJl5E+sFJAmVyhYaZgyHenfIyLR0gGFxjlSrZGTPP6nXz6vzxHSpf/6H8BJnYW3pgWNkRLLcyG579qEddP+5R3f6tXfA7uCjTFljLoLgA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lB1DZ1rPiWNSptg3FcXo8+4qjN9MRrb9ZLeuFa7Vt68=;
 b=RdIaR0TReXa29aXdfrlrkuDD4ibyaYLj41oYPVIy8v5OJSAXsb0pszlEMArWIDiYdcly7RzWdqHeHMbeqheRR6UvFPosVLatya//Mm6vcsROlW9GkquNRQjZHIhw7g15DYeQ6voa1DRWPF9vBulFMv3t2wJNe298Mj2iV3V23jY=
Received: from DM6PR10MB2860.namprd10.prod.outlook.com (2603:10b6:5:66::32) by
 DS7PR10MB5037.namprd10.prod.outlook.com (2603:10b6:5:3a9::23) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.20.6002.10; Mon, 9 Jan 2023 07:34:07 +0000
Received: from DM6PR10MB2860.namprd10.prod.outlook.com
 ([fe80::7a47:7bf2:e578:dce8]) by DM6PR10MB2860.namprd10.prod.outlook.com
 ([fe80::7a47:7bf2:e578:dce8%5]) with mapi id 15.20.5944.019; Mon, 9 Jan 2023
 07:34:06 +0000
From: Lidong Chen <lidong.chen@oracle.com>
To: Thomas Schmitt <scdbackup@gmx.net>
CC: "grub-devel@gnu.org" <grub-devel@gnu.org>, "fengtao40@huawei.com"
 <fengtao40@huawei.com>, "yanan@huawei.com" <yanan@huawei.com>, Daniel Kiper
 <daniel.kiper@oracle.com>,
 "lichenca2005@gmail.com" <lichenca2005@gmail.com>
Subject: Re: Proposal v2: fs/iso9660: Prevent skipping CE or ST at start of
 continuation area
Thread-Topic: Proposal v2: fs/iso9660: Prevent skipping CE or ST at start of
 continuation area
Thread-Index: AQHZEU3YPKqlkCy9UEeXHbETagMpK66Q/VKAgACwLACABClngA==
Date: Mon, 9 Jan 2023 07:34:06 +0000
Message-ID: <3E68809E-2A2B-46AF-8F09-40BB0FC42D60@ORACLE.COM>
References: <2988551A-FABB-4DA9-897D-2E4D9A7AAB47@ORACLE.COM>
 <21649387804808124315@scdbackup.webframe.org>
In-Reply-To: <21649387804808124315@scdbackup.webframe.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-mailer: Apple Mail (2.3696.120.41.1.1)
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM6PR10MB2860:EE_|DS7PR10MB5037:EE_
x-ms-office365-filtering-correlation-id: 9f2813a8-faaa-4634-9326-08daf213e3f2
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
x-microsoft-antispam-message-info: SBXmTzyTQlCNmx6Ykje2ufc9RTH3p3maxyHwjAacLfHSDF6aO49kjXqYKWCYoRsdtlM6ijAWRr5mNAsHr7AQyhWMLBYJnEdwDbEbvgVx/rZfqeciVIyt/LCeIRv0vf0wS77w+FfcD19prC9qHaWErcPNQe1GFmyzNeM0xaRgorNeTXKPys5ttOWSWwC1pKsZEhv1hKAsFhRoJnAk1sdP9QCwSfSFgSk3z49eWOJHA9tPrv3vJFBJ4znhWrOqceeWPhpg/u6uxI4GJVtFFZwbIlNp1G/jMvz2j9pBbxLN4lvwQ3fh5F2BYxz1JB3LP8n8kfd/7p+qxRskhaFUXWa5qypQr3IE5hhz5pP4VySefcE1iYFs2sJQsvwBB4zliyVpunJ0FGNwGy7CByMtlBosBqW3FAWZvq5x7vOjjKFqYKVbDn2OusudnQAYvz6FO491XIVQl6gkldAVmc9e3hmEI2whdqm/WtEgWD7+YZYgjfQV4U6kg80jNZpM6WSQyEJ0iPqWMvzivsHQqcUqlF/SpaWhWOcYLFpzTBJc+47QoRZ2LXPbPhvdT8kyWafdbNL8cZYTLxojl4wrgve0/YYU2UCe/BOHyP6W0YOYiOozdF7EZxX50I34jJGTPLNhvQjTFKYhfFu+HPlv1D11taH9CcwrNMWZZSxYJ9WgCjYb+bNH6y6BiDtUETZllJvZOhOzidpU2/dAI4OaVSOKG/+NFb2xXfTNuNp/mhqMMuTy2eU=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM6PR10MB2860.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230022)(376002)(346002)(396003)(366004)(136003)(39860400002)(451199015)(2616005)(33656002)(316002)(5660300002)(44832011)(71200400001)(6512007)(186003)(6486002)(38070700005)(478600001)(41300700001)(54906003)(66946007)(8676002)(91956017)(6916009)(66446008)(4326008)(64756008)(66556008)(66476007)(76116006)(8936002)(83380400001)(86362001)(36756003)(122000001)(53546011)(6506007)(38100700002)(2906002)(4001150100001)(45980500001);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?VjQ3NW03UVV1ZkZSLzl3Zk94bTRjSzNTRWZybC9jNVkrZE5QTTlOa1MxQ2RD?=
 =?utf-8?B?T2ErQzZ6aC9wc3NqcGY3NEdTclM4NlgxNkh0ZlJFbGxyRklNUWYrL0FHS3Vk?=
 =?utf-8?B?ZzRnSk5kMmFLSG16aS9TS3FKa3N4SndmcGE5OXhmRWE3VDR0dHFTLzh2M2g1?=
 =?utf-8?B?TXpXMjBCbTQrRm9PQjc2RG5JNHdUQ3hkeWRVd1BISFFKUzFCbEwyZ1IzWFJ1?=
 =?utf-8?B?ZWxxWURweUVsamd4emFLT0xzdzdHMUJ5Z2VsSmZlS0JZU3FVa3F2MXdTUGtB?=
 =?utf-8?B?OW5wNFhNajN3MDRyaUdnNVpvV1dlSG54emJkSnVpYklGZ05vWmRFTFNsbFp0?=
 =?utf-8?B?eWxnTWtMaVQyUmg5cHkvVHEzVzFFaFo3RU9QaWF1WDlwVzQ3THRyUlBUZUN6?=
 =?utf-8?B?VlFkOXczL1Nza2lleFpnaitMVS9VN3hVcVdKYzkyNUZhL1FJSEJIb0EyRUFE?=
 =?utf-8?B?b0xySlNDL21nbWJ4MlNLWFlnVTc2Z2sxZFFJQ1h3TThheUpjUVVVbUxGOE9y?=
 =?utf-8?B?WndYZC8rcUpjRDhobFFwaGVqU2NwYTEzWmUvODZhcjFTcmd4dTc1RHVKY0lP?=
 =?utf-8?B?clVxaDNjWDhGZzVuTjZXSE9iVGYrS0cwNDFCTGNseXRHUkl1Zzk2elpseUlw?=
 =?utf-8?B?VG9TZ1EzNE4xMkdaVk5YbEQzRUVXck5uTjdlNG5XRUhEMWZlczRhYXVBOHZu?=
 =?utf-8?B?M0kxR0tRQVVOY0ZvWHVLcU9iSkhlMWdnNkZRcnJkWGE0N1dycmxnVWdscDRY?=
 =?utf-8?B?anQrajYrSWpyL1RZaDM3MG15ZzhPc3daUnN5MlRPU1JJRHpZSGdoT01YZG5s?=
 =?utf-8?B?WnJUSkFNSzVIZ2F2eGZKZnFsUTd1MWE2MWU2cHhSdmtTa1lYdk1uVmRmQVlI?=
 =?utf-8?B?bHpIRU5xZmllR0FjQUE0SWFmVlRvd1ZvaVQ0UGt5bjJEbDQ3ODJ5UEp0ZjBZ?=
 =?utf-8?B?d2hVNENTaERtekNkT0hPZldhdzhzTmdQdGw0TGpiQWRWbUQ3UHhwTHpFQ3Q1?=
 =?utf-8?B?UUJnRjFmRFIxVTVyaXFxZWhybndVdG1DYXVpYXM3ZWoxYnZVNVI2UHhNSkcy?=
 =?utf-8?B?V3FvTzZXL0JWdDUvNlQ3ZXFIRitMZStpNmtWek53bnV6S2R3M3g0T2lTY09E?=
 =?utf-8?B?Q0NZUXNQRlYyQlRJMFJrYUtocGlOeHBrcG1jWWRtRGlNTFpSL0RrUElnSUlK?=
 =?utf-8?B?dFJTYmdobHZZVUxKZzBNM2ljcEhRNlhyL3VkRitlNS8xL3MxQm5FdXJMOCtv?=
 =?utf-8?B?cnVoRDFmVG5XdnYyMjZQVXppaDBpckFLQ2dBQkIyc3JVaDkyVjV6ejZPU2xs?=
 =?utf-8?B?QXI1V1krcEJYNmE2MnZPWXQ2SjJqNUd0M3RRcnlpS1BWUUw4NEZ0NFJPbml1?=
 =?utf-8?B?aUNxTk5TcDFjbWtaMUpoRnR5T0dwcFRyZFRHeVJ3T2RaZWx3VEh4azZLa2xh?=
 =?utf-8?B?UkdzYlF6eWVJT1I2Y3BZMDFkU0tRTi95UFdFUWRiNjVvaVFuVWFBLzJHeW0r?=
 =?utf-8?B?SVpadk5iOWpkelJ2RGJCNlYzQktIb29Cdkt1eGJUMDVqOGU3eXNmc2g4NVlY?=
 =?utf-8?B?Q3VjYmVCM0hPbmJicUVHVWk3Q2hXV0VRR21DcXNJSFJ3cXVGSDFhSktKSGRL?=
 =?utf-8?B?L2t1bGU3ZEsyT1BuazgyU0xpMXRNQkI1ckdsaDNjeFVMRnVMUm5VNTlSWVlX?=
 =?utf-8?B?WFRWemJQNUJhZXpEL0d5R1VhNDZ0S0VpYzlVelVtdmtYUDY1ODh6ejJpc3py?=
 =?utf-8?B?TERsVXlNU0JzMU94Umd6R0ZUYXZiZk93TzdyTVIyc1dnMmdsMUttcXpDeEda?=
 =?utf-8?B?WFdwMFBheldoUWFkaFZmQ0IwYlZsYUo0NkJYeHR0TzkzbmZSMm8zNmJ0eWlT?=
 =?utf-8?B?Z3EvMXF3bWlMTTVPZFZEYUxoeElJK1prMTlEU3U5K1A3U04xamExdDcwM0Rx?=
 =?utf-8?B?bG8rRTZMNGNwY1cwNkkrWDlRS29JdkJoVDRjOWhJMWJjOVZXVkp4RjBvSDlR?=
 =?utf-8?B?YVpFZWx1SVVZVFYweUxRSDVITTd3TG5NMVFJd3h2cWdCNGZwT1E0NFk0djhu?=
 =?utf-8?B?bjBxNWd6aUJxQlczNWdtdGdUUnF6SW5aczNEWHB0ZUF5Y2VBc3BJZEtGamlN?=
 =?utf-8?B?dUllTVZqdFR3V2pBWjh5SDRZc3c3aUNYdnNtdWI4VVcwU0UyRTFIRU5XTUFW?=
 =?utf-8?B?L1B1WDZoUmxEUzdFSldyU3VRNE4wWjBkSjZUR1ZSUFR0WlRLVkNaK3NDM2p0?=
 =?utf-8?B?Y1hDdzZRQUpiSnF4QXJVVkxWcm1RPT0=?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <9ECE10D85B78D54EA43DE0D443DD25B2@namprd10.prod.outlook.com>
Content-Transfer-Encoding: base64
MIME-Version: 1.0
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: R2ebcHWMcOQT/HG/acfZP6g6dgZrjXAp214DLP5Hpo/SLNvNx6dUn/JLzMAZ6GsjCuRCAgS7sRaZe9T+xjijPKmXvWGZT55JDydXZMgZrmKjwqTxkZodpJF5bXFVIL/5xIsxW3G8t7za177kWBb5VLZppVkZWEVzhc2M34fba04SizsQjq2Zrq+H116xqztH3XoMqOW4Cdf0FggjThj8w/HP89f3vCMvuqKvUTVPDNmuFcUwVebs2mpTwB/wy/ObXeOsvux1MWJFIzTWeyotNVUoj/NAWgHP3eS1aDpGE+GpoAInj3bZ6F4vDkp5+crNezoKfebA8mAUiq7yYp46UTuLYzvM/eCZv4ns3eklk35KOXXc1MvrUb2dEeyQb/xSwcvwZJwZzMrvC8O6SFsiLKQVTS3VZnRd4q+Sg49isy1BWn2D7emzEuhZ2qNHOb5yoBjVPbzCyhK4kRviOhHi7WBnfXarbFmq/Ok+ttfparl8/R451Ddc/YMeIMggg8mGaC1DieHnVqnO1sZ/Xt8lINCR69q1vgB4/+lgBA53C2u+WxUVt9E55ivI2Ym7zl9lQZXTLmphFqi847u6IRuM8pVp8n/uEf3rULAZk17bLLqhhuzpwiAeLIDzmhSluXdiANlOJl3kd8p/QGuUNnorbfIGV6xMbFXv4WyEc0dIiQAqmF0Ko6HEfj335Adh4h5Dq+ea8oMUHEqAUAqWGRAekL7o10KwN1idtIlH+RgmcJ56NBRdRbU5iyUFfj0u5awwVQ16s1TEdWdnFm8KNdLgdLLoyr8w9Xqxo/S9PIx3wf6u37x4GPj77HNTFD9O5V90
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DM6PR10MB2860.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9f2813a8-faaa-4634-9326-08daf213e3f2
X-MS-Exchange-CrossTenant-originalarrivaltime: 09 Jan 2023 07:34:06.8347 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 9jLr9uw4butJr9iqcw6B93XJLh7kgyrIsWtO3mF8MWaxt4M7ztT6wNR8CymuGDo9hsnWUbD3jhu97MGxvKfagg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR10MB5037
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.205,Aquarius:18.0.923,Hydra:6.0.545,FMLib:17.11.122.1
 definitions=2023-01-09_02,2023-01-06_01,2022-06-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 phishscore=0
 suspectscore=0
 malwarescore=0 mlxscore=0 adultscore=0 spamscore=0 bulkscore=0
 mlxlogscore=999 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2212070000 definitions=main-2301090053
X-Proofpoint-GUID: ngMqfkugNzQCyxHYXAQjsFgPFsolWUzt
X-Proofpoint-ORIG-GUID: ngMqfkugNzQCyxHYXAQjsFgPFsolWUzt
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
X-List-Received-Date: Mon, 09 Jan 2023 07:34:26 -0000

SGkgVGhvbWFzLA0KDQo+IE9uIEphbiA2LCAyMDIzLCBhdCA4OjAwIEFNLCBUaG9tYXMgU2NobWl0
dCA8c2NkYmFja3VwQGdteC5uZXQ+IHdyb3RlOg0KPiANCj4gSGksDQo+IA0KPiBpIHdyb3RlIG9u
IEZyaSwgMTYgRGVjIDIwMjIgMTA6NDI6MTMgKzAxMDA6DQo+Pj4gSWYgcHJvY2Vzc2luZyBvZiBh
IFNVU1AgQ0UgZW50cnkgbGVhZHMgdG8gYSBjb250aW51YXRpb24gYXJlYSB3aGljaCBiZWdpbnMN
Cj4+PiBieSBlbnRyeSBDRSBvciBTVCwgdGhlbiB0aGVzZSBlbnRyaWVzIHdlcmUgc2tpcHBlZCB3
aXRob3V0IGludGVycHJldGF0aW9uLg0KPj4+IEluIGNhc2Ugb2YgQ0UgdGhpcyB3b3VsZCBsZWFk
IHRvIHByZW1hdHVyZSBlbmQgb2YgcHJvY2Vzc2luZyB0aGUgU1VTUA0KPj4+IGVudHJpZXMgb2Yg
dGhlIGZpbGUuDQo+Pj4gSW4gY2FzZSBvZiBTVCB0aGlzIGNvdWxkIGNhdXNlIGZvbGxvd2luZyBu
b24tU1VTUCBieXRlcyB0byBiZSBpbnRlcnByZXRlZA0KPj4+IGFzIFNVU1AgZW50cmllcy4NCj4+
PiBbLi4uXQ0KPj4+ICAgICAgICAgICAgfQ0KPj4+IA0KPj4+ICAgICAgICAgIGVudHJ5ID0gKHN0
cnVjdCBncnViX2lzbzk2NjBfc3VzcF9lbnRyeSAqKSBzdWE7DQo+Pj4gKw0KPj4+ICsgICAgICAg
ICBpZiAoZ3J1Yl9zdHJuY21wICgoY2hhciAqKSBlbnRyeS0+c2lnLCAiQ0UiLCAyKSA9PSAwDQo+
Pj4gKyAgICAgICAgICAgICB8fCBncnViX3N0cm5jbXAgKChjaGFyICopIGVudHJ5LT5zaWcsICJT
VCIsIDIpID09IDApDQo+Pj4gKyAgICAgICAgICAgICAvKiBUaGUgaG9vayBmdW5jdGlvbiB3aWxs
IG5vdCBwcm9jZXNzIENFIG9yIFNULg0KPj4+ICsgICAgICAgICAgICAgICAgQWR2YW5jaW5nIHRv
IHRoZSBuZXh0IGVudHJ5IHdvdWxkIHNraXAgdGhlbS4gKi8NCj4+PiArICAgICAgICAgICAgIGNv
bnRpbnVlOw0KPj4+ICAgICAgICB9DQo+Pj4gDQo+Pj4gICAgICAgaWYgKGhvb2sgKGVudHJ5LCBo
b29rX2FyZykpDQo+IA0KPiBJIHdyb3RlIG9uIEZyaSwgMTYgRGVjIDIwMjIgMTM6NTc6MDQgKzAx
MDA6DQo+Pj4gaSByZWFsaXplIHRoYXQgbXkgcHJldmlvdXMgcHJvcG9zYWwgb3BlbnMgYSBwb3Nz
aWJpbGl0eSBmb3IgcmVncmVzc2lvbg0KPj4+IHdpdGggYSB2ZXJ5IGJhZCBJU08gaW1hZ2UuDQo+
Pj4gVGhlIGRhbmdlciBpcyBpbiBhbiBlbmRsZXNzIGxvb3AgYnkgYSBDRSBlbnRyeSB3aGljaCBw
b2ludHMgdG8gaXRzZWxmLg0KPj4+IFsuLi5dIFNvIGkgbm93IHByb3Bvc2U6DQo+Pj4gICAgICAg
ICAgICB9DQo+Pj4gDQo+Pj4gICAgICAgICAgZW50cnkgPSAoc3RydWN0IGdydWJfaXNvOTY2MF9z
dXNwX2VudHJ5ICopIHN1YTsNCj4+PiArDQo+Pj4gKyAgICAgICAgIC8qIFRoZSBob29rIGZ1bmN0
aW9uIHdpbGwgbm90IHByb2Nlc3MgQ0Ugb3IgU1QuDQo+Pj4gKyAgICAgICAgICAgIEFkdmFuY2lu
ZyB0byB0aGUgbmV4dCBlbnRyeSB3b3VsZCBza2lwIHRoZW0uICovDQo+Pj4gKyAgICAgICAgIGlm
IChncnViX3N0cm5jbXAgKChjaGFyICopIGVudHJ5LT5zaWcsICJDRSIsIDIpID09IDApDQo+Pj4g
KyAgICAgICAgICAgew0KPj4+ICsgICAgICAgICAgICAgY2UgPSAoc3RydWN0IGdydWJfaXNvOTY2
MF9zdXNwX2NlICopIGVudHJ5Ow0KPj4+ICsgICAgICAgICAgICAgaWYgKGNlX2Jsb2NrDQo+Pj4g
KyAgICAgICAgICAgICAgICAgIT0gZ3J1Yl9sZV90b19jcHUzMiAoY2UtPmJsaykgPDwgR1JVQl9J
U085NjYwX0xPRzJfQkxLU1oNCj4+PiArICAgICAgICAgICAgICAgICB8fCBvZmYgIT0gZ3J1Yl9s
ZV90b19jcHUzMiAoY2UtPm9mZikpDQo+Pj4gKyAgICAgICAgICAgICAgIGNvbnRpbnVlOw0KPj4+
ICsgICAgICAgICAgICAgLyogRW5kaW5nIHVwIGhlcmUgaW5kaWNhdGVzIGFuIGVuZGxlc3MgbG9v
cCBieSBzZWxmIHJlZmVyZW5jZS4NCj4+PiArICAgICAgICAgICAgICAgIFNvIHNraXAgdGhpcyBi
YWQgQ0UgYXMgd2FzIGRvbmUgYmVmb3JlIGRlY2VtYmVyIDIwMjIuICovDQo+Pj4gKyAgICAgICAg
ICAgfQ0KPj4+ICsgICAgICAgICBpZiAoZ3J1Yl9zdHJuY21wICgoY2hhciAqKSBlbnRyeS0+c2ln
LCAiU1QiLCAyKSA9PSAwKQ0KPj4+ICsgICAgICAgICAgIGJyZWFrOw0KPj4+ICAgICAgICB9DQo+
Pj4gDQo+Pj4gICAgICAgaWYgKGhvb2sgKGVudHJ5LCBob29rX2FyZykpDQo+IA0KPiBMaWRvbmcg
Q2hlbiB3cm90ZToNCj4+IEluIHRoZSBvcmlnaW5hbCB0aGUgQ0UgY29kZSwg4oCYb2Zm4oCZIGFu
ZCDigJhjZV9ibG9ja+KAmSB3ZXJlIGFzc2lnbmVkIHdpdGggDQo+PiB0aGUgdmFsdWVzIChoaWdo
bGlnaHRlZCBiZWxvdykgdGhhdCB0aGUgYWJvdmUgc3VnZ2VzdGVkIGZpeCB0cmllcyB0byANCj4+
IGNoZWNrIGFnYWluc3QuIFNvLCBpdCBsb29rcyBsaWtlIGl0IHdpbGwgbmV2ZXIgZW5kIGhlcmUu
DQo+PiAgICAgICAgIG9mZiA9IGdydWJfbGVfdG9fY3B1MzIgKGNlLT5vZmYpOw0KPj4gICAgICAg
ICBjZV9ibG9jayA9IGdydWJfbGVfdG9fY3B1MzIgKGNlLT5ibGspIDw8IEdSVUJfSVNPOTY2MF9M
T0cyX0JMS1NaOw0KPiANCj4gVGhpcyBoYXBwZW5zIGJlZm9yZSAiZW50cnkiIGdldHMgcG9pbnRl
ZCB0byBuZXdseSBhbGxvY2F0ZWQgbWVtb3J5IHdoaWNoDQo+IHRoZW4gZ2V0cyBmaWxsZWQgd2l0
aCB0aGUgZGF0YSBmcm9tIHRoZSBjb250aW51YXRpb24gYXJlYQ0KPiANCj4gICAgICAgICAgZ3J1
Yl9mcmVlIChzdWEpOw0KPiAgICAgICAgICBzdWEgPSBncnViX21hbGxvYyAoc3VhX3NpemUpOw0K
PiAgICAgICAgICBpZiAoIXN1YSkNCj4gICAgICAgICAgICByZXR1cm4gZ3J1Yl9lcnJubzsNCj4g
DQo+ICAgICAgICAgIC8qIExvYWQgYSBwYXJ0IG9mIHRoZSBTeXN0ZW0gVXNhZ2UgQXJlYS4gICov
DQo+ICAgICAgICAgIGVyciA9IGdydWJfZGlza19yZWFkIChub2RlLT5kYXRhLT5kaXNrLCBjZV9i
bG9jaywgb2ZmLA0KPiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgc3VhX3NpemUsIHN1
YSk7DQo+ICAgICAgICAgIGlmIChlcnIpDQo+ICAgICAgICAgICAgew0KPiAgICAgICAgICAgICAg
Z3J1Yl9mcmVlIChzdWEpOw0KPiAgICAgICAgICAgICAgcmV0dXJuIGVycjsNCj4gICAgICAgICAg
ICB9DQo+IA0KPiAgICAgICAgICBlbnRyeSA9IChzdHJ1Y3QgZ3J1Yl9pc285NjYwX3N1c3BfZW50
cnkgKikgc3VhOw0KPiANCj4gQWZ0ZXJ3YXJkcyBteSBwcm9wb3NlZCBjaGVjayBzaGFsbCBwZWVr
IGFoZWFkIHdoZXRoZXIgdGhlIHN1c3BpY2lvdXMgbmV3DQo+IENFIGF0IHRoZSBiZWdpbiBvZiB0
aGlzIGNvbnRpbnVhdGlvbiBhcmVhIGlzIGEgc2ltcGxlIGhvYXggd2hpY2ggcG9pbnRzDQo+IHRv
IGl0c2VsZi4NCj4gDQoNClRoYW5rcyBmb3IgdGhlIGNsYXJpZmljYXRpb24uIEkgY3JlYXRlZCBh
IG5ldyBwYXRjaCBmb3IgdGhlIGZpeCBhbmQgYWRkZWQgeW91IGFzIHRoZSDigJxTaWduZWQtb2Zm
LWJ54oCdLg0KTXkgcXVlc3Rpb24gaXMgaG93IHRvIHRlc3QgaXQuICANCg0KVGhlIGlzc3VlcyBh
ZGRyZXNzZWQgYnkgdGhlIG90aGVyIDQgcGF0Y2hlcyB3ZXJlIGZvdW5kIGJ5IGZ1enppbmcuIEkg
cmVzdGFydGVkIHRoZSBmdXp6aW5nIG9uIA0KdGhvc2UgNCBwYXRjaGVzLCB0aGVyZSB3YXMgbm8g
Y3Jhc2hlcyBhbmQgaGFuZ3MgZm91bmQuIFNvLCB0aGUgcGF0Y2hlcyBmaXhlZCB0aGUgaXNzdWVz
Lg0KDQpGb3IgdGhlIG5ldyBwYXRjaCwgc2luY2UgaXQgd2FzbuKAmXQgZm91bmQgYnkgdGhlIGZ1
enplciwgSSBhbSBub3Qgc3VyZSBob3cgdG8gdGVzdCBpdC4gDQoNCj4gLS0tLS0tLS0tLS0tLS0t
LS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0t
DQo+IA0KPiBCdXQgbWVhbndoaWxlIGkgdGhpbmsgdGhhdCBhIGZ1bGwgZmxlZGdlZCB0ZXN0IGZv
ciBhbiBlbmRsZXNzIGxvb3AgaXMNCj4gbW9yZSBhcHByb3ByaWF0ZS4NCj4gRS5nLiBieSBhIGNv
dW50ZXIgd2hpY2ggYnJlYWtzIHRoZSBsb29wOg0KPiANCj4gLS0tIGdydWItY29yZS9mcy9pc285
NjYwLmMubGlkb25nX2NoZW5fcGF0Y2hfMgkyMDIyLTEyLTE1IDExOjQ2OjUwLjY1NDI5NTkyNCAr
MDEwMA0KPiArKysgZ3J1Yi1jb3JlL2ZzL2lzbzk2NjAuYy5saWRvbmdfY2hlbl9wYXRjaF8yX2Nl
X2ZpeF92MwkyMDIzLTAxLTA2IDE2OjMxOjMwLjIyNjY5ODU1MiArMDEwMA0KPiBAQCAtMTc2LDYg
KzE3Niw4IEBAIGVudW0NCj4gICAgIEZMQUdfTU9SRV9FWFRFTlRTID0gMHg4MA0KPiAgIH07DQo+
IA0KPiArI2RlZmluZSBHUlVCX0lTTzk2NjBfTUFYX0NFX0hPUFMJMTAwMDAwMA0KPiArDQo+IHN0
YXRpYyBncnViX2RsX3QgbXlfbW9kOw0KPiANCj4gDQo+IEBAIC0yNzAsNiArMjcyLDcgQEAgZ3J1
Yl9pc285NjYwX3N1c3BfaXRlcmF0ZSAoZ3J1Yl9mc2hlbHBfbg0KPiAgIGNoYXIgKnN1YTsNCj4g
ICBzdHJ1Y3QgZ3J1Yl9pc285NjYwX3N1c3BfZW50cnkgKmVudHJ5Ow0KPiAgIGdydWJfZXJyX3Qg
ZXJyOw0KPiArICBpbnQgY2VfY291bnRlciA9IDA7DQo+IA0KPiAgIGlmIChzdWFfc2l6ZSA8PSAw
KQ0KPiAgICAgcmV0dXJuIEdSVUJfRVJSX05PTkU7DQo+IEBAIC0zMDcsNiArMzEwLDEzIEBAIGdy
dWJfaXNvOTY2MF9zdXNwX2l0ZXJhdGUgKGdydWJfZnNoZWxwX24NCj4gCSAgc3RydWN0IGdydWJf
aXNvOTY2MF9zdXNwX2NlICpjZTsNCj4gCSAgZ3J1Yl9kaXNrX2FkZHJfdCBjZV9ibG9jazsNCj4g
DQo+ICsJICBpZiAoKytjZV9jb3VudGVyID4gR1JVQl9JU085NjYwX01BWF9DRV9IT1BTKQ0KPiAr
CSAgICB7DQo+ICsJICAgICAgZ3J1Yl9mcmVlIChzdWEpOw0KPiArCSAgICAgIHJldHVybiBncnVi
X2Vycm9yIChHUlVCX0VSUl9CQURfRlMsDQo+ICsJCQkJICJzdXNwZWN0aW5nIGVuZGxlc3MgQ0Ug
bG9vcCIpOw0KPiArCSAgICB9DQo+ICsNCj4gCSAgY2UgPSAoc3RydWN0IGdydWJfaXNvOTY2MF9z
dXNwX2NlICopIGVudHJ5Ow0KPiAJICBzdWFfc2l6ZSA9IGdydWJfbGVfdG9fY3B1MzIgKGNlLT5s
ZW4pOw0KPiAJICBvZmYgPSBncnViX2xlX3RvX2NwdTMyIChjZS0+b2ZmKTsNCg0KSSBjb21waWxl
ZCB0aGUgY2hhbmdlcy4gIEkgaGF2ZSB0aGUgc2FtZSBxdWVzdGlvbiBmb3IgdGhlIHRlc3Rpbmcg
Y2hhbmdlcy4NCg0KVGhhbmtzLA0KTGlkb25nDQoNCj4gDQo+IEkgZG9uJ3QgYWRkIGEgc2lnbmVk
LW9mZi1ieSBiZWNhdXNlIHRoaXMgaXMgdW5jb21waWxlZCBhbmQgc3RpbGwgbmVlZHMNCj4gdGhv
dWdodCBhYm91dCB0aGUgbWF4aW11bSBudW1iZXIgb2YgY29udGludWF0aW9uIGhvcHMgYW5kIHRo
ZSByZWFjdGlvbg0KPiB0byBhIGRldGVjdGVkIG92ZXJmbG93IG9mIHRoYXQgbnVtYmVyLiBXaG8g
ZG9lcyB0aGF0IHdvcmsgaXMgdGhlIGF1dGhvcg0KPiBvZiB0aGUgcGF0Y2guDQo+ICgxIG1pbGxp
b24gc3VmZmljZXMgZm9yIDIwNDggbWlsbGlvbiBieXRlcyBvZiBTVVNQIGRhdGEgcGVyIGZpbGUu
DQo+IFlvdSBjb3VsZCBzaWxlbnRseSBiYWlsIG91dCBpZiB0aGlzIG51bWJlciBpcyBzdXJwYXNz
ZWQuKQ0KPiANCj4gDQo+IFRoZSBjaGVjayB3b3VsZCBiZSBhIHNlcGFyYXRlIHBhdGNoLCBhY2Nv
bXBhbmllZCBieSBteSBwcm9wb3NhbCB2MSB3aGljaA0KPiB0aGVuIHdvdWxkIG5lZWQgbm8gb3du
IHNhZmV0eSBjaGVjazoNCj4gDQo+IEBAIC0zMzYsNiArMzQ2LDEyIEBAIGdydWJfaXNvOTY2MF9z
dXNwX2l0ZXJhdGUgKGdydWJfZnNoZWxwX24NCj4gCSAgICB9DQo+IA0KPiAJICBlbnRyeSA9IChz
dHJ1Y3QgZ3J1Yl9pc285NjYwX3N1c3BfZW50cnkgKikgc3VhOw0KPiArDQo+ICsJICBpZiAoZ3J1
Yl9zdHJuY21wICgoY2hhciAqKSBlbnRyeS0+c2lnLCAiQ0UiLCAyKSA9PSAwDQo+ICsJICAgICAg
fHwgZ3J1Yl9zdHJuY21wICgoY2hhciAqKSBlbnRyeS0+c2lnLCAiU1QiLCAyKSA9PSAwKQ0KPiAr
CSAgICAgIC8qIFRoZSBob29rIGZ1bmN0aW9uIHdpbGwgbm90IHByb2Nlc3MgQ0Ugb3IgU1QuDQo+
ICsJCSBBZHZhbmNpbmcgdG8gdGhlIG5leHQgZW50cnkgd291bGQgc2tpcCB0aGVtLiAqLw0KPiAr
CSAgICAgIGNvbnRpbnVlOw0KPiAJfQ0KPiANCj4gICAgICAgaWYgKGhvb2sgKGVudHJ5LCBob29r
X2FyZykpDQo+IA0KPiAoVGhpcyBvbmUgaXMgYWxyZWFkeSBzaWduZWQgb2ZmIGJ5IG1lLikNCj4g
DQo+IA0KPiBIYXZlIGEgbmljZSBkZGF5IDopDQo+IA0KPiBUaG9tYXMNCj4gDQoNCg==

