Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1ppvI0-0006D1-KW
	for mharc-grub-devel@gnu.org; Fri, 21 Apr 2023 14:15:20 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lidong.chen@oracle.com>)
 id 1ppvHu-0006CG-2Z
 for grub-devel@gnu.org; Fri, 21 Apr 2023 14:15:18 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lidong.chen@oracle.com>)
 id 1ppvHT-0000WK-Dg
 for grub-devel@gnu.org; Fri, 21 Apr 2023 14:14:49 -0400
Received: from pps.filterd (m0246630.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 33LI9k8o031400; Fri, 21 Apr 2023 18:14:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : cc :
 subject : date : message-id : references : in-reply-to : content-type :
 content-id : content-transfer-encoding : mime-version; s=corp-2023-03-30;
 bh=zzwR7jv2bBDnCZNVF5g4g+ky5trPlfn06BGTSqxlM+o=;
 b=kcwTUeQdL8EoDq742SUlw0dG+szpP0W/M1JPdumSpiCo/qt9Y+BAU106ksscPHHKozfP
 jixKyNC85mtd5eVfj+BKClfAovAFAJ/qVWxXJKTmf0z93Rh/Bqtt35DmoooL0V70lGq0
 m7ea5YAuSk0BIHPQNGDr3Z6kQyp4Ns2IMmdaTm0VDCPK8GtIlJCM3C9zCC26LgZ8l0z6
 FdB6jgtE3Enc5xEb8tMPtxkEJwt8ykS4nRVUV9VObpJecsSquHb6r5n0/Esrw28caKt4
 18sBXnYpRFoHdGYAVwllPWZGCvHpfrUV5KU4UGYhNHi1oBaT2Ir1ANCcn8AaeZB8/MxZ iQ== 
Received: from iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta01.appoci.oracle.com [130.35.100.223])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3q3yh3r0bd-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 21 Apr 2023 18:14:42 +0000
Received: from pps.filterd
 (iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (8.17.1.19/8.17.1.19)
 with ESMTP id 33LGQbhp036867; Fri, 21 Apr 2023 18:14:42 GMT
Received: from nam12-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam12lp2175.outbound.protection.outlook.com [104.47.59.175])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 3pyjcg0cs1-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 21 Apr 2023 18:14:42 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=GNpRE88zAMfGX6mmnmt6MwyOj8YyVz/QkFqOG790A6xbjvlPK24PzaDlX18PsxBgX7ccFM7du9Inyycg6CXp88yVl5xTeLVwWzLSfbdhpzHWlcqY7zCC7WbcapE+7EqiAuMGo4MffVyD/vX7+HqE7nVoiXYh4zSnGn/sZH/SRhAqa0yD3UrXyaRBbaXIzLB3MOnLHVgxFjo3CClpmZkgDk+UqWKOXaOfEgseqdT6od6fET4xT6nBLitn1p4QBRyCrDKdvrXoNhCWlhMQxlIFJlkimlbSzISLRcS8nXV0GU3Ln33oaaZj7vM8i/8fXUBu+DdbU9hbC4ZwGj1ucz6e+w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zzwR7jv2bBDnCZNVF5g4g+ky5trPlfn06BGTSqxlM+o=;
 b=LNNZIlLWddKNpBQL2UM842cGQ7BtripLcot0JheSP0O/EnF+fJ7lW0w0d5hKudLX7FVpsuF2xJz7P4g7go+E7V3gwNbuEDReR+4R20SWdBzeKoQ4JP96yilnxjttDrw4RYEDUCB3JJPQu9696oVVfW/089q+SSblszT8VaJosz6TfPqUT7cJRjHq5LCB3uA8DktDE7MItJN6flpn0d3iKo4N5p16dq/UNWAyRt926pvldF9PcES3b4PzvWvDX0wlw2f/YOiAdoHNfjFqrIPSfRvDGNZm8ggMS8JI4ApOAybbTc+FjAgtPTds7g2f9ElsY5kdH2ie94MPF0ImzykKyQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=zzwR7jv2bBDnCZNVF5g4g+ky5trPlfn06BGTSqxlM+o=;
 b=EWvJbTw55bsG5LvGZGxB8LTzsFrdngSZm4aBnYTG+SVrGyte6Nep9kFk8fzmSrAt864qEiuLE8mnoiMyX+CYo/S4vv9gYlhhiFwkYZdeC/atWl5v/MfuimXceFg/8SUJcNF90+4osN2I00dMccRhrQj7ktbA/3utg5VhlXfumeg=
Received: from DM6PR10MB2860.namprd10.prod.outlook.com (2603:10b6:5:66::32) by
 PH8PR10MB6338.namprd10.prod.outlook.com (2603:10b6:510:1cd::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.6319.22; Fri, 21 Apr
 2023 18:14:39 +0000
Received: from DM6PR10MB2860.namprd10.prod.outlook.com
 ([fe80::23d7:90de:ff5d:c315]) by DM6PR10MB2860.namprd10.prod.outlook.com
 ([fe80::23d7:90de:ff5d:c315%7]) with mapi id 15.20.6319.022; Fri, 21 Apr 2023
 18:14:39 +0000
From: Lidong Chen <lidong.chen@oracle.com>
To: Daniel Kiper <daniel.kiper@oracle.com>
CC: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>, The development of GNU
 GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH 4/4] fs/hfsplus: Mark error strings for translation
Thread-Topic: [PATCH 4/4] fs/hfsplus: Mark error strings for translation
Thread-Index: AQHZc7F98gmnLH0fe0KbaUPC3bIdDq80wJgAgAD9RACAAFT5AA==
Date: Fri, 21 Apr 2023 18:14:39 +0000
Message-ID: <15FA460F-B581-465E-A715-0AA1A6A2E1BF@ORACLE.COM>
References: <cover.1682012254.git.lidong.chen@oracle.com>
 <e17fca727581b527721fdf6ff704de4a0b8b73bb.1682012254.git.lidong.chen@oracle.com>
 <CAEaD8JO4gVQDD7hi4+ZZdf1iwpW9CJDZ2rL+oaTexXKVuGr22g@mail.gmail.com>
 <ZEKLPNRY0jFi1P6V@tomti.i.net-space.pl>
In-Reply-To: <ZEKLPNRY0jFi1P6V@tomti.i.net-space.pl>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-mailer: Apple Mail (2.3731.500.231)
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM6PR10MB2860:EE_|PH8PR10MB6338:EE_
x-ms-office365-filtering-correlation-id: de957dd9-a59c-468e-1c2e-08db429445e2
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
x-microsoft-antispam-message-info: vPgf4QuCYR/Q+qGBTP23jnuPRUdH8dAHMF6+Po7FdzzuF20ZuiZHNkG70Q+hPJdi/42P8EkvNqOVatsotj/MkzFmRcXs3dMK07rNLm7e3KTkVXgWdmlUJB9l4J+mEF4G6iWaoJY3VFRG2276j+x5Eb1noyuJFd2/7DAQiC2X2rw82N7Yjf2Mi+o+u7TdINOwLyVtLTqhrS7eViFfssneLtngNaZmnNrK1LkKAubVSfdQyDIFSF5oU/jefedJh9yRb/4Vta3dVs6OE8aLv5jHSYLEhFZqaBiSMcMdG7jTlWItAqr+4Udd5rfta6eJqJypy+l6csoJqK0ldXXBcwGcKzCTEMGe0Z0mLwffbpTWTSBSc/Dar+SByQPiMbMFk0/XsNYVwxFG+lu+5Hb/vE3/QqxuwnsPbq4tIoK0bz/2goYM0Rk+sjq4kwekhaN+lj9hEKV1ksISFDMg26c9dbaOhiEbZAUiNJmOqr/9mn/N/QK3scCUb2aG092IclE2BxU4XcpLL42hT6UmCId5v3OE5kbOpU61wvMlDAshMh4XubHOXJMnG7KtHTLtyCcffWGESzPxJaj88cBpJ8xfOq6atTF+yFItzVtz7hIJIRiV6FSjSRjNdtot+hKZ03YpNGpVhD5Uog/kdPJL8tNc4Hu1nw==
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM6PR10MB2860.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230028)(366004)(376002)(39860400002)(396003)(136003)(346002)(451199021)(66556008)(66446008)(64756008)(66946007)(66476007)(6636002)(4326008)(316002)(91956017)(76116006)(6486002)(54906003)(86362001)(71200400001)(478600001)(5660300002)(36756003)(2616005)(6862004)(37006003)(8676002)(8936002)(122000001)(83380400001)(44832011)(2906002)(38100700002)(33656002)(41300700001)(26005)(186003)(38070700005)(53546011)(6506007)(6512007)(45980500001);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?QmpzV0tVYTdzUUZmL2dYT1JOQlJySDM5Y2VzT0o5clNtb25aMEZZTGlpYm03?=
 =?utf-8?B?bnFDUjAzN2NEYUM5K0pvWXNPcmpUa2VkaHVsczNDVFVubEc2YSs4eDFPdVdI?=
 =?utf-8?B?VFpWMVhDaDNRdm14enl1MDJXU2p1K251djF2cHNoTWswYzJpVGVkL09MSTFP?=
 =?utf-8?B?akNGcVo1ZFVBRzBFOXovb21zbDh0eWV4OUI3akFQVWVWOWZEc1RzQTdpeXNp?=
 =?utf-8?B?WkxVOSsvMVJmTmRQSXhycVpiQXdHK2U4TnJKUTZlYzQ5T296dGQvMmNKbmRu?=
 =?utf-8?B?alhJV0VDVHRhYkRMMU9jNExhQXllTXp1bHY0eDhMbDA4WXdIWk9TSjdDMEN3?=
 =?utf-8?B?VDhoUDlwUEt6YURLeTlkL1ZNNUFwRlVEU1VCSGNLT3BlYjlxVmtyYllLS3FX?=
 =?utf-8?B?RFUxcEh0ajhRL3A1OUlxdTNvOEMyQi9xQ0gwTVZQRlppNTZqOUpMUUdZRHIw?=
 =?utf-8?B?Nkk5UFFEZ0RjOVB0OWZtcG14dnlCRUI4NEhWRkpRM3RnMDlNb25JOVhBU21L?=
 =?utf-8?B?SUd1aXFkQzcwYy9vbGkrcHBXbHl6VGNQL242WVBMbWplb1pJRjNHTHpmQUls?=
 =?utf-8?B?SU1kYk5zU3M1UC90cWFlaVdLVFJrV1IzdEo2UWcycWVDUWdFNVN2OTNOekdv?=
 =?utf-8?B?Tko5RVdCaVUyRys1RzM1ZFQ5WjFHMWRsVHhsaStKamd5aFVId08yRk1vRDlI?=
 =?utf-8?B?VG1ZeU9HZUhXc1h2c0NBMlBOWVg3VENhN1VscE5HNEFaS2MvaGh4bG1OZ2lS?=
 =?utf-8?B?aGcwbkU3Nzh1OENuVDJGSyt4bmlvcmduS1dkTmdDTFlNQk5TWlkzQ0Y5MWJZ?=
 =?utf-8?B?WkMwQ0VZa3IyTG5NV0c1ZjBvSURBdCtybzVRbXV0eVhiWG9iMGRhK2Y4MWgy?=
 =?utf-8?B?TWlEUXpML0daclJKTkRSUUlrQURiNGlkcVdLS2RZRDdyYVByaXl1dFIyMUVk?=
 =?utf-8?B?SzBaZFF5U1l4cU5mUDRzUThvU2ZFaCt6NElremZ2NEMzaGhiWmh1MXI4aHpK?=
 =?utf-8?B?MTJpdTFXRU90M2pzWWtOSWZFcmNZc1FMQnJvK3dvOTVBbzRiV0VxOWRpVkZh?=
 =?utf-8?B?ZTB1bnpielExMTZSWjhnL1IyWWhFSzNCVXNXR3dzOEFoWDAwMGVTOVJWMnN6?=
 =?utf-8?B?RWZFYjhwNFk1ZHpJUCs0WFFhS1UyZjlTT3dJVUZ5V3NQUCtYUVlUSlRDTVk2?=
 =?utf-8?B?UDdrUVZ6ckI5V0x4bkc2U1BZdXZ6Yjl2ZWNDaEYzTUdZVWIzR1grdk5uVkw2?=
 =?utf-8?B?SS9hcFFOLzlrWkZSZjVQaDBHcjNpdWxJRlJUZVRlbUdIeDd3clplY3lkWE00?=
 =?utf-8?B?Z2EzNDkvQ3QxQitnR0ZVWGVFMFRPU3RvK1NJMDJtYU9jZEFTaEt5MWRLMHRw?=
 =?utf-8?B?Z040cERyQTNEUlRnRU5veHV6Ym0yYjI5ZmZqQm9DaGpkVmZKYnMzazhoUmlX?=
 =?utf-8?B?RkpWZzNteWExdFVKRGEwck9MakNJb1FXYzBnNE40OVVrcHVid3JoSzdJT0s4?=
 =?utf-8?B?QnFTWUNZOVJBZUFDVTZSdG4vK2NhZ0p6NEtwUWk0d25YOUt2Tnp3MjVtWmRW?=
 =?utf-8?B?b0ZXaUE2LzVnUDgwRlNwbWdIbW9sem5QZ2RWZWl5Qm1DSm56MmxRdWtCNVQ4?=
 =?utf-8?B?aTF2Ym1JVExhTm5nMDlSMHZBOFJLVXdFekxOZU9MMkJuZXYraXpOMXNYejUw?=
 =?utf-8?B?T1ZSL3VMdEpRWkdMQm8yMWozVXRrcVZobzFUdWw3T2JEWjU0aklRWW5Ja25O?=
 =?utf-8?B?MmxZZUZKeVJZNGJjaGZEWVR2YjZmcmg1VjVmS3JnbVJzLzlLdTZnNUNVU0ZO?=
 =?utf-8?B?TE1TYUNpbDBTbkdjeWhGVFJZcXhVYkIyYUpranJlUFF3VS9uSG9nUDlrVzFy?=
 =?utf-8?B?Y2JiTnoxcGlscEk3ZFFTK3VKekdOV3hYUnVxSUF4dlp6QmI4L0w0UGVYNXpa?=
 =?utf-8?B?OXZRTDdscXVEeGVhYnRsTDVpem4xaG16VGpJTmdrZHF6dUNRZkFSZFNuSXdK?=
 =?utf-8?B?M0JlOUdBTFpld05BOWlkRk5nK2JLSlo3MlJQVzdQNXdIVTFWU0tZN1I4cm1y?=
 =?utf-8?B?aUFJd0lXSlI2WTBSTm9rdjZ1eUF4amZKYVZkVVZyVitFZ3FuZ3F4dzZ0bTBw?=
 =?utf-8?B?OUhZM2ZFL0ZJQzdybDRiTXA3OWc2aVlFeDFxSnJVU1BDQjZETGxwMVdVaG1N?=
 =?utf-8?B?Ync9PQ==?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <A92E7D4B04E3074EA6868216FFC63F18@namprd10.prod.outlook.com>
Content-Transfer-Encoding: base64
MIME-Version: 1.0
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: 7pAwMtCxnHBd+DZCG0Wek88tiIB59Y7CLM1BTYUaTV86Uy2q5yGqe0Q+ELCFavtKbgEulyn6nfvHIFtfze/0XiqH1smnYWhz8oxWGxLuii+uW+UfIwe/oxkFN9YzQuYuBBuWur9tCnAP4vVBIwcIvOJSYOae/xEx11VJVwaUMfom9HRSZrHpHTVrminMivZS13YuHkz/U4GQXswKdhSnvzmMfKGnmv3aty1MDKcXqwnjEuxspMaqbE+JMz1ilOACltBtZR47/vjqjCne4xAGf5e7GK38sPLrvmM6TQ5Wv52OQcHmxp+qsnkcOIfipdluJCnfk/4Kjq1Efd/GMdTjPQfUCjVKYcRSWvtnO+96nt1CswPt27PT+w8DmTESK2W+CJlunCJZo3E28bbvbKvCGhGo/CBxYrSWzHpaWOPfh/om+ad/amJBBhWboUAW1jnRF1EXaTR/M+9Nlu5zyk8FaYZ141+0eC0W93LM0tkPC3vLYk9cWThZRRNC1sok6BzF/MSiW2gcwX76DWyy9Xlh4Cn+YSad6piivyIspclywHowtDtbx69uPoM3LNhnEcy6dITzlxLos8TYnoLk/m+zcJa+VwCeQMYNde8z3oXsBzaKdYawCIWivAa932lDSWEvWd7MNUYbEKefsuMifMOF9PJ5dmqDuZx4Ymcdnp4h0RSla+o6CQ6GTq8rkB66FYs7pXt5tvbIV4HzJ6XMdlAIlKKq8OcEtkdCYz0gSISni6nZLZiSKdQsqEbGmlxbi/SKJ9Nwcl2U/xswEKwGwkuEeA==
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DM6PR10MB2860.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: de957dd9-a59c-468e-1c2e-08db429445e2
X-MS-Exchange-CrossTenant-originalarrivaltime: 21 Apr 2023 18:14:39.7566 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: +OLS+DPF8c9sB64ZPF8nlneaYN0hdjVF+fyvh4N4CN7090YsRm+8JbjQqDpWt73m4MHElpwRF11o/fLhzF76Yg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR10MB6338
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.254,Aquarius:18.0.942,Hydra:6.0.573,FMLib:17.11.170.22
 definitions=2023-04-21_08,2023-04-21_01,2023-02-09_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 suspectscore=0 bulkscore=0
 mlxscore=0 mlxlogscore=999 adultscore=0 phishscore=0 malwarescore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2303200000
 definitions=main-2304210160
X-Proofpoint-GUID: F4hM7dCmje8RndFnZhitCW3X5lreuex0
X-Proofpoint-ORIG-GUID: F4hM7dCmje8RndFnZhitCW3X5lreuex0
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=lidong.chen@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Fri, 21 Apr 2023 18:15:18 -0000

DQoNCj4gT24gQXByIDIxLCAyMDIzLCBhdCA2OjEwIEFNLCBEYW5pZWwgS2lwZXIgPGRhbmllbC5r
aXBlckBvcmFjbGUuY29tPiB3cm90ZToNCj4gDQo+IE9uIEZyaSwgQXByIDIxLCAyMDIzIGF0IDEy
OjAzOjUyQU0gKzAyMDAsIFZsYWRpbWlyICdwaGNvZGVyJyBTZXJiaW5lbmtvIHdyb3RlOg0KPj4g
SXMgdGhlcmUgYW55IHJlYXNvbiB0byB0cmFuc2xhdGUgdGhvc2Ugc3RyaW5ncz8gVGhleSByZWZl
ciB0byBkZWVwDQo+PiBIRlMrIHN0cnVjdHVyZXMgYW5kIHByb2JsZW1zIGFuZCB0byBjb21tb24g
cGVvcGxlIHRoZXkgYXJlIG1lYW5pbmdsZXNzDQo+PiBldmVuIGluIHRoZWlyIGxhbmd1YWdlLiBB
bmQgc29tZW9uZSBpbiBJVCBpcyBsaWtlbHkgdG8gdW5kZXJzdGFuZA0KPj4gdGhvc2UgY29uY2Vw
dHMgaW4gRW5nbGlzaC4gSSB3b3VsZG4ndCBrbm93IGEgd29yZCBmb3IgImV4dGVudCIgaW4gbXkN
Cj4+IG5hdGl2ZSBsYW5ndWFnZS4gQW5kIHRob3NlIGVycm9ycyBhcmUgdmVyeSByYXJlIGFzIHRo
ZXkgaW5kaWNhdGUgYQ0KPiANCj4gWWVhaCwgSSBrbm93IHdoYXQgeW91IG1lYW4uLi4gOi0pDQo+
IA0KPj4gY29ycnVwdGVkIEZTIGluIHRoZSBmaWxlcyBHUlVCIGNhcmVzIGFib3V0LiBPVE9IIHRy
YW5zbGF0aW5nIHRoZW0NCj4+IHJlcXVpcmVzIGEgbG90IG9mIGVmZm9ydCBvbiB0cmFuc2xhdG9y
J3Mgc2lkZSBmb3IgbGl0dGxlIGJlbmVmaXQuIFRoZXkNCj4+IHdlcmUgbm90IGZvcmdvdHRlbi4g
VGhleSB3ZXJlIG5vdCBtYXJrZWQgZm9yIHRyYW5zbGF0aW9uIG9uIHB1cnBvc2UuDQo+PiBJZiB3
ZSBtYXJrIGFsbCBlcnJvcnMgZm9yIHRyYW5zbGF0aW9uIHdlIHdpbGwgbWFrZSBvdXIgYWxyZWFk
eSBsYXJnZQ0KPj4gbGlzdCBvZiBzdHJpbmdzIDEweCBsYXJnZXIgYW5kIDkwJSBvZiBpdCBhcmUg
aHlwZXItb2JzY3VyZSBlcnJvcg0KPj4gY29uZGl0aW9ucy4gRXJyb3IgY29uZGl0aW9ucyBhcmUg
dHJhbnNsYXRlZCBvbmx5IGlmIHRoZXkgYXJlIGxpa2VseSB0bw0KPj4gb2NjdXIgYW5kIGluZGlj
YXRlIGEgcmVzb2x1dGlvbiBkaXJlY3Rpb24gbGlrZSAibGludXggY29tbWFuZCBuZWVkcyB0bw0K
Pj4gYmUgcnVuIGJlZm9yZSBpbml0cmQgY29tbWFuZCINCj4gDQo+IFRoaXMgcGF0Y2ggaGFzIGJl
ZW4gc3VnZ2VzdGVkIGJ5IG1lIGJlY2F1c2UgSSB0aG91Z2h0IHRoZSBsYWNrIG9mIE5fKCkNCj4g
d2FzIGEgbWlzdGFrZS4gWW91ciBjb21tZW50cyBzaGVkIHNvbWUgbGlnaHQgdG8gdGhpcy4gVGhv
dWdoIEkgc3RpbGwNCj4gdGhpbmsgc29tZSBtZXNzYWdlcywgZS5nLiAibm90IGEgSEZTKyBmaWxl
c3lzdGVtIiwgY291bGQgYmUgdHJhbnNsYXRlZC4NCg0KIEkgY2FuIHJldmVydCB0aGUgY2hhbmdl
cywgZXhjZXB0IHRoZSBnZW5lcmFsIG1lc3NhZ2VzIGFzIG1lbnRpb25lZCBieSBEYW5pZWwuDQoN
ClRoYW5rcywNCkxpZG9uZw0KDQo+IA0KPiBEYW5pZWwNCj4gDQo+PiBPbiBUaHUsIEFwciAyMCwg
MjAyMyBhdCA4OjAw4oCvUE0gTGlkb25nIENoZW4gPGxpZG9uZy5jaGVuQG9yYWNsZS5jb20+IHdy
b3RlOg0KPj4+IA0KPj4+IFNpZ25lZC1vZmYtYnk6IExpZG9uZyBDaGVuIDxsaWRvbmcuY2hlbkBv
cmFjbGUuY29tPg0KPj4+IC0tLQ0KPj4+IGdydWItY29yZS9mcy9oZnNwbHVzLmMgfCAzMCArKysr
KysrKysrKysrKystLS0tLS0tLS0tLS0tLS0NCj4+PiAxIGZpbGUgY2hhbmdlZCwgMTUgaW5zZXJ0
aW9ucygrKSwgMTUgZGVsZXRpb25zKC0pDQo+Pj4gDQo+Pj4gZGlmZiAtLWdpdCBhL2dydWItY29y
ZS9mcy9oZnNwbHVzLmMgYi9ncnViLWNvcmUvZnMvaGZzcGx1cy5jDQo+Pj4gaW5kZXggY2YxM2U4
YTYzLi5mOTFhZjE0NzcgMTAwNjQ0DQo+Pj4gLS0tIGEvZ3J1Yi1jb3JlL2ZzL2hmc3BsdXMuYw0K
Pj4+ICsrKyBiL2dydWItY29yZS9mcy9oZnNwbHVzLmMNCj4+PiBAQCAtMTc5LDcgKzE3OSw3IEBA
IGdydWJfaGZzcGx1c19yZWFkX2Jsb2NrIChncnViX2ZzaGVscF9ub2RlX3Qgbm9kZSwgZ3J1Yl9k
aXNrX2FkZHJfdCBmaWxlYmxvY2spDQo+Pj4gICAgICAgaWYgKG5vZGUtPmZpbGVpZCA9PSBHUlVC
X0hGU1BMVVNfRklMRUlEX09WRVJGTE9XKQ0KPj4+ICAgICAgICB7DQo+Pj4gICAgICAgICAgZ3J1
Yl9lcnJvciAoR1JVQl9FUlJfUkVBRF9FUlJPUiwNCj4+PiAtICAgICAgICAgICAgICAgICAgICAg
ImV4dHJhIGV4dGVudHMgZm91bmQgaW4gYW4gZXh0ZW5kIG92ZXJmbG93IGZpbGUiKTsNCj4+PiAr
ICAgICAgICAgICAgICAgICAgICAgTl8oImV4dHJhIGV4dGVudHMgZm91bmQgaW4gYW4gZXh0ZW5k
IG92ZXJmbG93IGZpbGUiKSk7DQo+Pj4gICAgICAgICAgYnJlYWs7DQo+Pj4gICAgICAgIH0NCj4+
PiANCj4+PiBAQCAtMTkwLDcgKzE5MCw3IEBAIGdydWJfaGZzcGx1c19yZWFkX2Jsb2NrIChncnVi
X2ZzaGVscF9ub2RlX3Qgbm9kZSwgZ3J1Yl9kaXNrX2FkZHJfdCBmaWxlYmxvY2spDQo+Pj4gICAg
ICAgaWYgKCFub2RlLT5kYXRhLT5leHRvdmVyZmxvd190cmVlX3JlYWR5KQ0KPj4+ICAgICAgICB7
DQo+Pj4gICAgICAgICAgZ3J1Yl9lcnJvciAoR1JVQl9FUlJfQkFEX0ZTLA0KPj4+IC0gICAgICAg
ICAgICAgICAgICAgICAiYXR0ZW1wdGVkIHRvIHJlYWQgZXh0ZW50IG92ZXJmbG93IHRyZWUgYmVm
b3JlIGxvYWRpbmciKTsNCj4+PiArICAgICAgICAgICAgICAgICAgICAgTl8oImF0dGVtcHRlZCB0
byByZWFkIGV4dGVudCBvdmVyZmxvdyB0cmVlIGJlZm9yZSBsb2FkaW5nIikpOw0KPj4+ICAgICAg
ICAgIGJyZWFrOw0KPj4+ICAgICAgICB9DQo+Pj4gDQo+Pj4gQEAgLTIwNSw4ICsyMDUsOCBAQCBn
cnViX2hmc3BsdXNfcmVhZF9ibG9jayAoZ3J1Yl9mc2hlbHBfbm9kZV90IG5vZGUsIGdydWJfZGlz
a19hZGRyX3QgZmlsZWJsb2NrKQ0KPj4+ICAgICAgICAgIHx8ICFubm9kZSkNCj4+PiAgICAgICAg
ew0KPj4+ICAgICAgICAgIGdydWJfZXJyb3IgKEdSVUJfRVJSX1JFQURfRVJST1IsDQo+Pj4gLSAg
ICAgICAgICAgICAgICAgICAgICJubyBibG9jayBmb3VuZCBmb3IgdGhlIGZpbGUgaWQgMHgleCBh
bmQgdGhlIGJsb2NrIg0KPj4+IC0gICAgICAgICAgICAgICAgICAgICAiIG9mZnNldCAweCUiIFBS
SXVHUlVCX1VJTlQ2NF9ULA0KPj4+ICsgICAgICAgICAgICAgICAgICAgICBOXygibm8gYmxvY2sg
Zm91bmQgZm9yIHRoZSBmaWxlIGlkIDB4JXggYW5kIHRoZSBibG9jayINCj4+PiArICAgICAgICAg
ICAgICAgICAgICAgIiBvZmZzZXQgMHglIiBQUkl1R1JVQl9VSU5UNjRfVCksDQo+Pj4gICAgICAg
ICAgICAgICAgICAgICAgbm9kZS0+ZmlsZWlkLCBmaWxlYmxvY2spOw0KPj4+ICAgICAgICAgIGJy
ZWFrOw0KPj4+ICAgICAgICB9DQo+Pj4gQEAgLTI3Nyw3ICsyNzcsNyBAQCBncnViX2hmc3BsdXNf
bW91bnQgKGdydWJfZGlza190IGRpc2spDQo+Pj4gICAgICAgLyogU2VlIGlmIHRoZXJlJ3MgYW4g
ZW1iZWRkZWQgSEZTKyBmaWxlc3lzdGVtLiAgKi8NCj4+PiAgICAgICBpZiAoZ3J1Yl9iZV90b19j
cHUxNiAodm9saGVhZGVyLmhmcy5lbWJlZF9zaWcpICE9IEdSVUJfSEZTUExVU19NQUdJQykNCj4+
PiAgICAgICAgew0KPj4+IC0gICAgICAgICBncnViX2Vycm9yIChHUlVCX0VSUl9CQURfRlMsICJu
b3QgYSBIRlMrIGZpbGVzeXN0ZW0iKTsNCj4+PiArICAgICAgICAgZ3J1Yl9lcnJvciAoR1JVQl9F
UlJfQkFEX0ZTLCBOXygibm90IGEgSEZTKyBmaWxlc3lzdGVtIikpOw0KPj4+ICAgICAgICAgIGdv
dG8gZmFpbDsNCj4+PiAgICAgICAgfQ0KPj4+IA0KPj4+IEBAIC0zMDMsNyArMzAzLDcgQEAgZ3J1
Yl9oZnNwbHVzX21vdW50IChncnViX2Rpc2tfdCBkaXNrKQ0KPj4+ICAgICAgIHx8ICgodm9saGVh
ZGVyLmhmc3BsdXMuYmxrc2l6ZSAmICh2b2xoZWFkZXIuaGZzcGx1cy5ibGtzaXplIC0gMSkpICE9
IDApDQo+Pj4gICAgICAgfHwgZ3J1Yl9iZV90b19jcHUzMiAodm9saGVhZGVyLmhmc3BsdXMuYmxr
c2l6ZSkgPCBHUlVCX0RJU0tfU0VDVE9SX1NJWkUpDQo+Pj4gICAgIHsNCj4+PiAtICAgICAgZ3J1
Yl9lcnJvciAoR1JVQl9FUlJfQkFEX0ZTLCAibm90IGEgSEZTKyBmaWxlc3lzdGVtIik7DQo+Pj4g
KyAgICAgIGdydWJfZXJyb3IgKEdSVUJfRVJSX0JBRF9GUywgTl8oIm5vdCBhIEhGUysgZmlsZXN5
c3RlbSIpKTsNCj4+PiAgICAgICBnb3RvIGZhaWw7DQo+Pj4gICAgIH0NCj4+PiANCj4+PiBAQCAt
MzU4LDcgKzM1OCw3IEBAIGdydWJfaGZzcGx1c19tb3VudCAoZ3J1Yl9kaXNrX3QgZGlzaykNCj4+
PiANCj4+PiAgIGlmIChkYXRhLT5jYXRhbG9nX3RyZWUubm9kZXNpemUgPCAyKQ0KPj4+ICAgICB7
DQo+Pj4gLSAgICAgIGdydWJfZXJyb3IgKEdSVUJfRVJSX0JBRF9GUywgImludmFsaWQgY2F0YWxv
ZyBub2RlIHNpemUiKTsNCj4+PiArICAgICAgZ3J1Yl9lcnJvciAoR1JVQl9FUlJfQkFEX0ZTLCBO
XygiaW52YWxpZCBjYXRhbG9nIG5vZGUgc2l6ZSIpKTsNCj4+PiAgICAgICBnb3RvIGZhaWw7DQo+
Pj4gICAgIH0NCj4+PiANCj4+PiBAQCAtMzc4LDcgKzM3OCw3IEBAIGdydWJfaGZzcGx1c19tb3Vu
dCAoZ3J1Yl9kaXNrX3QgZGlzaykNCj4+PiANCj4+PiAgIGlmIChkYXRhLT5leHRvdmVyZmxvd190
cmVlLm5vZGVzaXplIDwgMikNCj4+PiAgICAgew0KPj4+IC0gICAgICBncnViX2Vycm9yIChHUlVC
X0VSUl9CQURfRlMsICJpbnZhbGlkIGV4dGVudHMgb3ZlcmZsb3cgbm9kZSBzaXplIik7DQo+Pj4g
KyAgICAgIGdydWJfZXJyb3IgKEdSVUJfRVJSX0JBRF9GUywgTl8oImludmFsaWQgZXh0ZW50cyBv
dmVyZmxvdyBub2RlIHNpemUiKSk7DQo+Pj4gICAgICAgZ290byBmYWlsOw0KPj4+ICAgICB9DQo+
Pj4gDQo+Pj4gQEAgLTQwNiw3ICs0MDYsNyBAQCBncnViX2hmc3BsdXNfbW91bnQgKGdydWJfZGlz
a190IGRpc2spDQo+Pj4gIGZhaWw6DQo+Pj4gDQo+Pj4gICBpZiAoZ3J1Yl9lcnJubyA9PSBHUlVC
X0VSUl9PVVRfT0ZfUkFOR0UpDQo+Pj4gLSAgICBncnViX2Vycm9yIChHUlVCX0VSUl9CQURfRlMs
ICJub3QgYSBIRlMrIGZpbGVzeXN0ZW0iKTsNCj4+PiArICAgIGdydWJfZXJyb3IgKEdSVUJfRVJS
X0JBRF9GUywgTl8oIm5vdCBhIEhGUysgZmlsZXN5c3RlbSIpKTsNCj4+PiANCj4+PiAgIGdydWJf
ZnJlZSAoZGF0YSk7DQo+Pj4gICByZXR1cm4gMDsNCj4+PiBAQCAtNTUwLDcgKzU1MCw3IEBAIGdy
dWJfaGZzcGx1c19idHJlZV9pdGVyYXRlX25vZGUgKHN0cnVjdCBncnViX2hmc3BsdXNfYnRyZWUg
KmJ0cmVlLA0KPj4+IA0KPj4+ICAgICAgIGlmIChub2RlX2NvdW50ICYmIGZpcnN0X25vZGUtPm5l
eHQgPT0gc2F2ZWRfbm9kZSkNCj4+PiAgICAgICAgew0KPj4+IC0gICAgICAgICBncnViX2Vycm9y
IChHUlVCX0VSUl9CQURfRlMsICJIRlMrIGJ0cmVlIGxvb3AiKTsNCj4+PiArICAgICAgICAgZ3J1
Yl9lcnJvciAoR1JVQl9FUlJfQkFEX0ZTLCBOXygiSEZTKyBidHJlZSBsb29wIikpOw0KPj4+ICAg
ICAgICAgIHJldHVybiAwOw0KPj4+ICAgICAgICB9DQo+Pj4gICAgICAgaWYgKCEobm9kZV9jb3Vu
dCAmIChub2RlX2NvdW50IC0gMSkpKQ0KPj4+IEBAIC01OTgsNyArNTk4LDcgQEAgZ3J1Yl9oZnNw
bHVzX2J0cmVlX3NlYXJjaCAoc3RydWN0IGdydWJfaGZzcGx1c19idHJlZSAqYnRyZWUsDQo+Pj4g
DQo+Pj4gICBpZiAoYnRyZWUtPm5vZGVzaXplIDwgSEZTUExVU19CVE5PREVfTUlOU1ogfHwNCj4+
PiAgICAgICBidHJlZS0+bm9kZXNpemUgPiBIRlNQTFVTX0JUTk9ERV9NQVhTWikNCj4+PiAtICAg
IHJldHVybiBncnViX2Vycm9yIChHUlVCX0VSUl9CQURfRlMsICJpbnZhbGlkIEhGUysgYnRyZWUg
bm9kZSBzaXplIik7DQo+Pj4gKyAgICByZXR1cm4gZ3J1Yl9lcnJvciAoR1JVQl9FUlJfQkFEX0ZT
LCBOXygiaW52YWxpZCBIRlMrIGJ0cmVlIG5vZGUgc2l6ZSIpKTsNCj4+PiANCj4+PiAgIG5vZGUg
PSBncnViX21hbGxvYyAoYnRyZWUtPm5vZGVzaXplKTsNCj4+PiAgIGlmICghIG5vZGUpDQo+Pj4g
QEAgLTYxMyw3ICs2MTMsNyBAQCBncnViX2hmc3BsdXNfYnRyZWVfc2VhcmNoIChzdHJ1Y3QgZ3J1
Yl9oZnNwbHVzX2J0cmVlICpidHJlZSwNCj4+PiAgICAgICBpZiAoc2F2ZV9ub2RlID09IGN1cnJu
b2RlKQ0KPj4+ICAgICAgICB7DQo+Pj4gICAgICAgICAgZ3J1Yl9mcmVlIChub2RlKTsNCj4+PiAt
ICAgICAgICAgcmV0dXJuIGdydWJfZXJyb3IgKEdSVUJfRVJSX0JBRF9GUywgIkhGUysgYnRyZWUg
bG9vcCIpOw0KPj4+ICsgICAgICAgICByZXR1cm4gZ3J1Yl9lcnJvciAoR1JVQl9FUlJfQkFEX0ZT
LCBOXygiSEZTKyBidHJlZSBsb29wIikpOw0KPj4+ICAgICAgICB9DQo+Pj4gICAgICAgaWYgKCEo
bm9kZV9jb3VudCAmIChub2RlX2NvdW50IC0gMSkpKQ0KPj4+ICAgICAgICBzYXZlX25vZGUgPSBj
dXJybm9kZTsNCj4+PiBAQCAtNjI2LDcgKzYyNiw3IEBAIGdydWJfaGZzcGx1c19idHJlZV9zZWFy
Y2ggKHN0cnVjdCBncnViX2hmc3BsdXNfYnRyZWUgKmJ0cmVlLA0KPj4+ICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgIGJ0cmVlLT5ub2Rlc2l6ZSwgKGNoYXIgKikgbm9kZSkgPD0gMCkN
Cj4+PiAgICAgICAgew0KPj4+ICAgICAgICAgIGdydWJfZnJlZSAobm9kZSk7DQo+Pj4gLSAgICAg
ICAgIHJldHVybiBncnViX2Vycm9yIChHUlVCX0VSUl9CQURfRlMsICJjb3VsZG4ndCByZWFkIGkt
bm9kZSIpOw0KPj4+ICsgICAgICAgICByZXR1cm4gZ3J1Yl9lcnJvciAoR1JVQl9FUlJfQkFEX0ZT
LCBOXygiY291bGRuJ3QgcmVhZCBpLW5vZGUiKSk7DQo+Pj4gICAgICAgIH0NCj4+PiANCj4+PiAg
ICAgICBub2RlZGVzYyA9IChzdHJ1Y3QgZ3J1Yl9oZnNwbHVzX2J0bm9kZSAqKSBub2RlOw0KPj4+
IEBAIC02NjgsNyArNjY4LDcgQEAgZ3J1Yl9oZnNwbHVzX2J0cmVlX3NlYXJjaCAoc3RydWN0IGdy
dWJfaGZzcGx1c19idHJlZSAqYnRyZWUsDQo+Pj4gICAgICAgICAgICAgICAgICAgICAgICAgKyAy
KTsNCj4+PiANCj4+PiAgICAgICAgICAgICAgaWYgKChjaGFyICopIHBvaW50ZXIgPiBub2RlICsg
YnRyZWUtPm5vZGVzaXplIC0gMikNCj4+PiAtICAgICAgICAgICAgICAgcmV0dXJuIGdydWJfZXJy
b3IgKEdSVUJfRVJSX0JBRF9GUywgIkhGUysga2V5IGJleW9uZCBlbmQgb2Ygbm9kZSIpOw0KPj4+
ICsgICAgICAgICAgICAgICByZXR1cm4gZ3J1Yl9lcnJvciAoR1JVQl9FUlJfQkFEX0ZTLCBOXygi
SEZTKyBrZXkgYmV5b25kIGVuZCBvZiBub2RlIikpOw0KPj4+IA0KPj4+ICAgICAgICAgICAgICBj
dXJybm9kZSA9IGdydWJfYmVfdG9fY3B1MzIgKGdydWJfZ2V0X3VuYWxpZ25lZDMyIChwb2ludGVy
KSk7DQo+Pj4gICAgICAgICAgICAgIG1hdGNoID0gMTsNCj4+PiBAQCAtNzExLDcgKzcxMSw3IEBA
IGxpc3Rfbm9kZXMgKHZvaWQgKnJlY29yZCwgdm9pZCAqaG9va19hcmcpDQo+Pj4gICBpZiAoZ3J1
Yl9iZV90b19jcHUxNiAoY2F0a2V5LT5rZXlsZW4pIDwgSEZTUExVU19DQVRLRVlfTUlOX0xFTiB8
fA0KPj4+ICAgICAgIGdydWJfYmVfdG9fY3B1MTYgKGNhdGtleS0+a2V5bGVuKSA+IEhGU1BMVVNf
Q0FUS0VZX01BWF9MRU4pDQo+Pj4gICAgIHsNCj4+PiAtICAgICAgZ3J1Yl9lcnJvciAoR1JVQl9F
UlJfQkFEX0ZTLCAiY2F0YWxvZyBrZXkgbGVuZ3RoIGlzIG91dCBvZiByYW5nZSIpOw0KPj4+ICsg
ICAgICBncnViX2Vycm9yIChHUlVCX0VSUl9CQURfRlMsIE5fKCJjYXRhbG9nIGtleSBsZW5ndGgg
aXMgb3V0IG9mIHJhbmdlIikpOw0KPj4+ICAgICAgIHJldHVybiAxOw0KPj4+ICAgICB9DQo+Pj4g
DQo+Pj4gLS0NCj4+PiAyLjM5LjENCg0K

