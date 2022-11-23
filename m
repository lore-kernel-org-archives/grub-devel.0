Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oxrXx-00049v-Fq
	for mharc-grub-devel@gnu.org; Wed, 23 Nov 2022 10:20:22 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jag.raman@oracle.com>)
 id 1oxrXt-00049U-I0
 for grub-devel@gnu.org; Wed, 23 Nov 2022 10:20:18 -0500
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jag.raman@oracle.com>)
 id 1oxrXn-0006CF-Im
 for grub-devel@gnu.org; Wed, 23 Nov 2022 10:20:16 -0500
Received: from pps.filterd (m0246630.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 2ANEYmUG010900
 for <grub-devel@gnu.org>; Wed, 23 Nov 2022 15:20:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : cc :
 subject : date : message-id : references : in-reply-to : content-type :
 content-id : content-transfer-encoding : mime-version; s=corp-2022-7-12;
 bh=sH/Q9RIddtbcAYOj/pZQTHBJnDEdPzoTFw0aeSGmlFY=;
 b=JnLagSHazidaj0Wq7STPKOk+iCPs+JyN1vGZt+vdNIhjtEQM2MzNZ8IwsL4S8GxZkWMP
 dTOmu7R5Eq2oAYXpo+jt43XgbxfBovfyRkeGP/5XijybvsXZ0Li4HdpAuK+tpI+336+6
 OyxO9efHEc1DX4FgvssMzOHkivmz9t/5BRXPo/IT4FyyJSTNcK/XaAoVUsgPwyJxKYOi
 zN4wYhf7VbjZI0WDM7r/sEl+iCANEd9AQZreEYtgwzsb/SENlLqqp8r2jUKW/8IHkp5R
 QzgT9jdG7qeQw3aHPoj4kuTJNfuWJI1qWAD40U82E3t17ezo5Qh5B/ivjl1P3UsP5AtB YQ== 
Received: from iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta03.appoci.oracle.com [130.35.103.27])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3m1nd8841c-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Wed, 23 Nov 2022 15:20:06 +0000
Received: from pps.filterd
 (iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (8.17.1.5/8.17.1.5)
 with ESMTP id 2ANDIAAT034516
 for <grub-devel@gnu.org>; Wed, 23 Nov 2022 15:20:06 GMT
Received: from nam10-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam10lp2100.outbound.protection.outlook.com [104.47.55.100])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 3kxnkcsxcj-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Wed, 23 Nov 2022 15:20:05 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=S8h2TCRnzeKAMhDP7X8Z044h7a38wIQz5mIBoOMYlaA5MgyrVAtgRxaBlT8vQtBRN1khPG6mYfOJG778blIUJuoQw9sfMHEoYDKHISWMh44dKdpRADTCnpAIU5maJCNczRSjlw/V8FDCEx7eFGYO7Wxmymfzzpw2y0Iotaty6b+fbGyUmNP/wLQjpZ6daw+23av2B8RnZYyQf6nEcookoxn64Vr7DwUeYEDpm/AZCmKu69yCmMdbXXG75+ZCsmKnrCehxTBZp27YUQnxpO+aIKWMI+2r8G3GOeV8SKVlti5b3nCnmCm8cv0BQQ5LtFW1s8N++L4pDc68pRdthrIOFA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sH/Q9RIddtbcAYOj/pZQTHBJnDEdPzoTFw0aeSGmlFY=;
 b=eOxFo2XgeCJ6mem8fHzo3goyRQPL7UXwtIuzhWH2lsBcBY00e7H9sdOhFYflQeQDdfurz5H6RsnzQA3GX6YvbmJC5dC33AprDu7tj8Bzg50aK5ZndMQZ9YvUBjeOIrebtEalI+Q05+k/Rhn9b3AmtYGiUELZbowPKXwqOf0tqoNS7o2kffkw29W44SVP+eDRJaAEYh8hf6T10pVRukvDvRIZqHBOY6RcbP5QRqH3pLdZztEGwMiFDF6JX3q4+1uaezhHuKInjHfsK2yV5fmtPz2rSzfz/Q8GpgqE+NQPp14amRLBFFYicE5vmKFpL1uZ3g13vm/5VdlWsuLrAXLDMw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=sH/Q9RIddtbcAYOj/pZQTHBJnDEdPzoTFw0aeSGmlFY=;
 b=0KINwzxktiyyz9LhArGOSUGkvTzAakrJOstAfGlBnEZ0bv0Fgb11qn9ZVFJAG0v+w8R0MAJ1Ciquhm900T9bqImcQbApuoj523PxJCKTDC8UU11oTI3qJiHf4KnJlOcRrJmMT9afI2ItFVDBMUiujqrPfMq/qZyOPBN2h6P37PE=
Received: from MN2PR10MB4013.namprd10.prod.outlook.com (2603:10b6:208:185::25)
 by DS7PR10MB5071.namprd10.prod.outlook.com (2603:10b6:5:3a1::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.5834.15; Wed, 23 Nov
 2022 15:20:02 +0000
Received: from MN2PR10MB4013.namprd10.prod.outlook.com
 ([fe80::b818:ecb:8641:57bf]) by MN2PR10MB4013.namprd10.prod.outlook.com
 ([fe80::b818:ecb:8641:57bf%3]) with mapi id 15.20.5834.015; Wed, 23 Nov 2022
 15:20:02 +0000
From: Jag Raman <jag.raman@oracle.com>
To: Daniel Kiper <daniel.kiper@oracle.com>
CC: "grub-devel@gnu.org" <grub-devel@gnu.org>, Darren Kenny
 <darren.kenny@oracle.com>, Ross Philipson <ross.philipson@oracle.com>, Alec
 Brown <alec.r.brown@oracle.com>
Subject: Re: [PATCH 1/1] fs/udf: validate length of AED in
 grub_udf_read_block()
Thread-Topic: [PATCH 1/1] fs/udf: validate length of AED in
 grub_udf_read_block()
Thread-Index: AQHY+hoMwOVSCvMAhU6dT4bzyi/ZE65Mok8AgAAHmIA=
Date: Wed, 23 Nov 2022 15:20:02 +0000
Message-ID: <A0DE5367-CE6D-444C-BA47-837100E1AAEF@oracle.com>
References: <cover.1668644102.git.jag.raman@oracle.com>
 <ad9409d1c408ba59b099261cad74d6644ddabf03.1668644102.git.jag.raman@oracle.com>
 <Y34zwoKFgYD7k2e0@tomti.i.net-space.pl>
In-Reply-To: <Y34zwoKFgYD7k2e0@tomti.i.net-space.pl>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-mailer: Apple Mail (2.3696.120.41.1.1)
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MN2PR10MB4013:EE_|DS7PR10MB5071:EE_
x-ms-office365-filtering-correlation-id: 2a843580-e6f2-44ef-0d83-08dacd663181
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
x-microsoft-antispam-message-info: xzuPHVwUS9D7++/ad7kl42SWKzQqxk9Kelk5Y+iGOOxG38pO+uz7dtHShB2Lky8DNl0dmg/5wcYknWrc2+datk+muo5FW9lpsqPgkg0Z9yukYeMV9KQjJ0Abw4V3u7WGuGYtXO8u7kNffyk8I3KrUfGAMse1hf/C5Wnw6treP0dcSGRZi11y6P1yW1cIuCduDrW4SA4mSw3ukiXT3Qn0QyNSux0eD6aTBVnmV2rmzaWv0CFSYRphf7+6vW4DLVun22Rs+ILaQVhT0L7im/wruxT+hETcztL/dH8ezqOZzIsGYGR7yt0Ps4g8JhzVrGCyynM8y+fHVUKSP2iLcK3gbCdFSmEwYr7/ckqxz5cT8WYcZh7Ej2nS5lEKv36NPIHaB8wLez+oCjJFvLI6OjY+jspYyHCZNOg9WZmPTa3m+ybA/JGF7F07G7Q6Y7yB1aRPEF9hzB38dAZDGbs8ho2UWi8SW7oKieSg1cgzdxOA23eMP/yHW93aGspCPkyOAs/GcrAdv8Ygv/WmE4At/ddPScQp+k3ovT0gikgnItloPbyJSlxfpGtGbTFauq5ROeeqOIZ0VDxweRVdwagn2OkS1DNc2lhQfm+H1dZNOGZGhHTSE+RB+z+2qc7tyyuCqrCMNv025mdTAEBpo/RxrVhtJxC/LKq2qupeOAfZKRWywO2XLS9MMBpozhNAhbyi9X/1G3VAY6hox9DI2fvZGyXoMPeJ3XFvY4DjWsEO6ZJGrZ8=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MN2PR10MB4013.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230022)(39860400002)(346002)(366004)(376002)(396003)(136003)(451199015)(15650500001)(33656002)(36756003)(86362001)(38100700002)(64756008)(76116006)(4744005)(26005)(44832011)(5660300002)(2906002)(122000001)(186003)(83380400001)(6512007)(2616005)(38070700005)(53546011)(6486002)(91956017)(37006003)(66556008)(71200400001)(6506007)(107886003)(4326008)(6636002)(41300700001)(54906003)(66476007)(66446008)(8936002)(66946007)(8676002)(316002)(6862004)(478600001)(45980500001);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?zGUf+50pVi9KH6U++V8bDZ4++2oSK3cf309rO8N96PbfZ73oK20Ifby/3rp5?=
 =?us-ascii?Q?CCqLgSxj89/H2YMM7rUrJWaTu1muCbB7t9IxwOVnFlGhECJNDKRYU9jKw0JL?=
 =?us-ascii?Q?Xs8cTZpT8T0RPhxlNiq8HcdZYZWdE1ofjcvKYVdNBIGVQ3RsaOu0cJL+ShSO?=
 =?us-ascii?Q?USQ6Gkpcl8UwN1qJZU33lFFf3zifIYJF8AeCrqAr6NA9aCTdE4vl5mALU7PP?=
 =?us-ascii?Q?/CNk5IUlJ4LLH0Xm8mZAYvFO7fNWqZglwdrzH2HCEdHrtooBExr1AAUHRn/l?=
 =?us-ascii?Q?sG2YhwKPaPs4sqzPysYvxvMBoCWlFyrOQaeyn4q/t0utu0GQOWDC6ApWIdJv?=
 =?us-ascii?Q?KrCgBsMZWA53qusrPGYT/fZF9+chvV4lXLrlGYJ3x5BvK0UWC8E7r1QNx6Mu?=
 =?us-ascii?Q?/yHV6HH+xGQqfhMRbh5AqPvQDSzX1NLFM2j7S/MEE5c1Y0D+bgZfIuoF7zNg?=
 =?us-ascii?Q?vvmhSmDV/S0nZjKq3wc6gOvpxTumUK+40jsCBIYd2D73+CEB/AMUXsNtgwQP?=
 =?us-ascii?Q?kMfRW/A8xjEDNR7YLfQifaIMASPcMffN+qPEZfcG1h2Jr5CfQHMGzOxlk13n?=
 =?us-ascii?Q?lCGewVE96tV5YYA5NXc8DGRkVc9NuiTqtHCnh/UU87ZZesZxLvYTzcmGA+FK?=
 =?us-ascii?Q?XTY9+mZiLylU/truO0yHLqToqO0vgoEwkEqb7yiqnB3kvzrEasyuBnQJhSfd?=
 =?us-ascii?Q?ghZSZyQjcgxw4movkcCb8OxBTX2+ucrJMoWMiVaj2xyu0jLzL37eRt0advfR?=
 =?us-ascii?Q?lQFDzBWy52dVI4I+++04APy7RISHSZ9ziJrGFB6ICLwfg6Wb+8kyA6nSUqZF?=
 =?us-ascii?Q?uaQTC00D7iDZvsiR3s3HG/zH/qUOtXCKtPHUmKgQDArcE/AB0koLH1FXaugy?=
 =?us-ascii?Q?cCtV+8AhCcqkec85ztlh+oJxOz1Z8gSaxZMg6df5tgu+4DSCdd0LoWpxm07I?=
 =?us-ascii?Q?rb/ixWjuReHR97BPh3EEWEmv7Ce3p1ZaxOVyI9ieGE6zywIQDtN9SJiWZ1Sw?=
 =?us-ascii?Q?YIFPVoPSjKTW0xxT53hZ/2wPidYd6hx63RKrcmD/ow7MILrF3MFDp4haYiqB?=
 =?us-ascii?Q?8dEbr7xgyK2T92K80SGNsnUQXhav054WS7UtNQEcqGDvkoK4A1IEvzEf/muh?=
 =?us-ascii?Q?wTLRTOTrm+C0wDF5VqrkyXXlwVOtcbd1F4AZnF2n9v8/eDnqwXV1wPYYeORL?=
 =?us-ascii?Q?OeIiXKyYbRsSS35xrmg/CV3B9u/tfidi0PXfb9G33hrRd4ASxaNmMB64ICSp?=
 =?us-ascii?Q?h/xleTuS+AkdSqqdj5lC7aARIJ+zBQxKvtBlbeiLWge1soX4h2oAn+wOy/+j?=
 =?us-ascii?Q?Ixv9ye73w8wXC3pfncJu5xTN/pv3tcqko1HZpSt/kuT3CEU6cOLOQoE/bN3h?=
 =?us-ascii?Q?ugnjKi6VGtB3VcOyTMwRiRtUescfnv3s8zqsppaFCjTtcGmABfXTsRaQ9ltD?=
 =?us-ascii?Q?+y4PhvxGUr8ql7W1NbDSP+9yjYKHsu+MOh+1iP9N75HKnnejjZB4P4rPzFPY?=
 =?us-ascii?Q?ikMO/n1K69IDWxalZsHa34A43VSBhJmKUYn45C476St3/V2iFulJYos+jETn?=
 =?us-ascii?Q?l6SWLsFj5rneu4DyL14bQqH3ZI3D17M30ly0vPQi?=
Content-Type: text/plain; charset="us-ascii"
Content-ID: <C887C968926B864AA02F809A140EB0D4@namprd10.prod.outlook.com>
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: 6NXzDFRt6UGlaFHpHTKkg5MbuA1Pwh3LKjdmkCuKw0Bv4yE3QPM1MAVmJSKKcUOT2jNNjVT5PymmUPbSZdfjC6TdT2z/QuHGVuFekKeX65hNpEsmAe4ThAVmJVjBmHK+rwIZmQ4JKKTKo8wBN0ANzIRO/LBQ6oQduU4+BH49MYsLxBYtA49u5zglPVbAgbIisLfk9IXXEgeKUAVmVD295UsYPKwiB2O6SGVEE7l2kXEPOb3lL0hnvnoG14ECE/bcmfM11ujs4+9vim8GMZ4KhExTwbFdI50SeMDb4vCsuNNO8UweYdiDWnxwmtQTBMcJEFJJgqaOWDn0VU75mKAWWA+p9eflzDgI1TgC6IwMoX90jEc1HMyB0g4I4FQZSpyjRGw0tCHsnjVb+6aK2vqqRopZMaYWqs9XHqmOD9DF8f0AD7UtG61fa3JIrlgZDonw6WOe/h26dBcO77FUn6wHlPlQO7CI1hv6b2FL8iCAoRdRnLxOGtfmqI8Acru6X0WpF6Fv0PXlRzuS8CA02HABTjQ6hll/Zdt+enyR68FQyoku/Pt6jgJwcvfHxZV89szBAbCun+UoDxNAvh/+G7gEkrR19WqXFPVyFpgGRTlFLqiKhUMYoARhet8q3celPpYiAsnE769kjCjHE0G2QFdkmAf9hpvzCRgKn6emfdQVj4tQeVkkjNYllMnrDMKOvFFuE2BpPT32q24CSQUvdqtCMz0nK7ilhNCjaVPkwMjivBg6mq8S80bqdY2yuuPAVWUY
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MN2PR10MB4013.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2a843580-e6f2-44ef-0d83-08dacd663181
X-MS-Exchange-CrossTenant-originalarrivaltime: 23 Nov 2022 15:20:02.7089 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: v4VbvwnvJjFG44Q8mDKllnogO1nTzELM6H8TA2SuVpLzg/NDuXKmN/hx4lyfp7Iimkr47OIfMg/N34sCeYLN4w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR10MB5071
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.219,Aquarius:18.0.895,Hydra:6.0.545,FMLib:17.11.122.1
 definitions=2022-11-23_08,2022-11-23_01,2022-06-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 malwarescore=0
 phishscore=0
 adultscore=0 suspectscore=0 spamscore=0 mlxlogscore=999 mlxscore=0
 bulkscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2210170000 definitions=main-2211230113
X-Proofpoint-GUID: smfYoeOnoA3lYmIlaei-QieoDyk0YuWD
X-Proofpoint-ORIG-GUID: smfYoeOnoA3lYmIlaei-QieoDyk0YuWD
Received-SPF: pass client-ip=205.220.177.32; envelope-from=jag.raman@oracle.com;
 helo=mx0b-00069f02.pphosted.com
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
X-List-Received-Date: Wed, 23 Nov 2022 15:20:18 -0000



> On Nov 23, 2022, at 9:52 AM, Daniel Kiper <daniel.kiper@oracle.com> wrote=
:
>=20
> On Thu, Nov 17, 2022 at 12:17:52AM +0000, Jagannathan Raman wrote:
>> Validate the length of Allocation Extent Descriptor in
>> grub_udf_read_block(), based on the details in UDF spec. v2.01 section
>> 2.3.11
>>=20
>> Fixes: CID 314037
>>=20
>> Signed-off-by: Jagannathan Raman <jag.raman@oracle.com>
>=20
> Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Thank you!

>=20
> Daniel


