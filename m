Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pNizE-0008T0-GC
	for mharc-grub-devel@gnu.org; Thu, 02 Feb 2023 18:27:25 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lidong.chen@oracle.com>)
 id 1pNizA-0008Sl-E3
 for grub-devel@gnu.org; Thu, 02 Feb 2023 18:27:21 -0500
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lidong.chen@oracle.com>)
 id 1pNiz7-0007uh-Tc
 for grub-devel@gnu.org; Thu, 02 Feb 2023 18:27:20 -0500
Received: from pps.filterd (m0246627.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 312IDmsD027117; Thu, 2 Feb 2023 23:27:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : cc :
 subject : date : message-id : references : in-reply-to : content-type :
 content-id : content-transfer-encoding : mime-version; s=corp-2022-7-12;
 bh=8zpTxIIMkGW+IwVsKEgv2l0jw8dfAitCDQtPJEN36BA=;
 b=scHWzndxugQfZyOcdLP/xrMazeSRt4p8iQ3L2Oq5jT4oq07FaBmHj90J+NAA0y2m0Ccx
 dCIdGIczoC7HWnZq9XJpmYLKnFA6tfFUb5hLhCBW9MkuPmOa8NuVX2XRT6dxhcggqdZ+
 aB6FdLAoU8/jdQtHK0i28/Zf8aktPADkwr6C+ktnEZqqwepy3pl6x7S+/yvmDJm4Q6ev
 ZTX5u+yciJRnmUf+4px9q56JAkLlNsmIV4CkYePGjuhtEW/eCjjPmg1vndVwOvTR3cQT
 OhIaYmCrXVuAwxgjRY0HpY5r5dZyzDZ2QMIL/7aamTvLoUXsHI6/TKBc9hQ0zQr1iqZt pQ== 
Received: from phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta03.appoci.oracle.com [138.1.37.129])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3nfpywm6f3-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 02 Feb 2023 23:27:10 +0000
Received: from pps.filterd
 (phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (8.17.1.5/8.17.1.5)
 with ESMTP id 312LJkQe040833; Thu, 2 Feb 2023 23:27:09 GMT
Received: from nam10-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam10lp2102.outbound.protection.outlook.com [104.47.58.102])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 3nct59re8v-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 02 Feb 2023 23:27:09 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=i5G9XjhOBLWgAwjPOVJ9VMKCM1+WnJmuTTPwIlTUiEdF/I27Bb+sNXigj9UG7mk4iXAC4yD30rR0vTamM7uobDo8NX8vuFSyQ4sV+LNjQsv3fiJEreWtcpz8BZ4fPQk4Ns0KncB6AiIlfQv60Rnc1IIdJowHRuZ7cQ0aOkT0jFSIwzyUrOTKbcnYeBKjQzcJdSumzG82q4ch993bPAUII6Wb2o7y3TsvCQH6QvkKGYm1m2g1nj0U6pAUnfABJTBEhX6tp5h2FqRW0pAOFPFocibapmsKgG/TSSqOoYegnBcUH0ptVbC884FppTIpGEtht94uTkZRoypBQVy7M2JyTQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8zpTxIIMkGW+IwVsKEgv2l0jw8dfAitCDQtPJEN36BA=;
 b=Jgjw8tuBMTF/+/OZZiaD5gQOXC6dOJpLeIce5qyaoZC6T/1P3JNGKPqXfXvv/MXvgP6yASOIm4W3LcCz7jcpM5JviSH7PHUvjG68IIUOcJr3AxwZA9uC1g7IVfiTucLxGCYalREz3wnKbECDFHFGaRF3zY0LV1z48rv8Hay73PFoDEqgcfi5IzlUY+H6MhYJw9kEpJafKsDra7BcEYsFBc4UUsPL1szHOq3pLXpu/+K10pOfCI1EkxEajMNPDE/M61DtW9YZZtCuGwf890zV05FYncGdXd3VYuN+z5grmO+W0VQNpcYuMe+lt+VvQY2TjjaY5+kpUHMGjvgfL43UXg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8zpTxIIMkGW+IwVsKEgv2l0jw8dfAitCDQtPJEN36BA=;
 b=w1uiZ8KLBSFWJIRDG1lSE5nGD7dNDnV0JJDmXSEkmUxyGfUf4kcQxLimlfpznEMBsniWtfpjp/bQDNBlPVnzdSyl6XoA5rWNk3R0AwHQNkvMjGHgXE8JnIYLOIUqCDDHhZLxqYEXw8ymAjW9GUNLurtoln24+tT5i2FZe7RAkiI=
Received: from DM6PR10MB2860.namprd10.prod.outlook.com (2603:10b6:5:66::32) by
 MW5PR10MB5692.namprd10.prod.outlook.com (2603:10b6:303:1a3::8) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.20.6086.7; Thu, 2 Feb 2023 23:27:07 +0000
Received: from DM6PR10MB2860.namprd10.prod.outlook.com
 ([fe80::6841:3192:bb7e:ba59]) by DM6PR10MB2860.namprd10.prod.outlook.com
 ([fe80::6841:3192:bb7e:ba59%3]) with mapi id 15.20.6064.019; Thu, 2 Feb 2023
 23:27:07 +0000
From: Lidong Chen <lidong.chen@oracle.com>
To: Daniel Kiper <daniel.kiper@oracle.com>
CC: "grub-devel@gnu.org" <grub-devel@gnu.org>, "scdbackup@gmx.net"
 <scdbackup@gmx.net>, "fengtao40@huawei.com" <fengtao40@huawei.com>,
 "yanan@huawei.com" <yanan@huawei.com>, "lichenca2005@gmail.com"
 <lichenca2005@gmail.com>
Subject: Re: [PATCH v3 1/5] fs/iso9660: Add check to prevent infinite loop
Thread-Topic: [PATCH v3 1/5] fs/iso9660: Add check to prevent infinite loop
Thread-Index: AQHZNz2U1fMQL3/v6U6+tAs9hec6+K68TT2A
Date: Thu, 2 Feb 2023 23:27:06 +0000
Message-ID: <17D57F09-033E-4D23-80D7-71C34B723C49@ORACLE.COM>
References: <cover.1674238184.git.lidong.chen@oracle.com>
 <81879d1fead0c199cbfaf12ff548e0f02784549a.1674238184.git.lidong.chen@oracle.com>
 <Y9wQmZjnBJsgxpRb@tomti.i.net-space.pl>
In-Reply-To: <Y9wQmZjnBJsgxpRb@tomti.i.net-space.pl>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-mailer: Apple Mail (2.3696.120.41.1.1)
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM6PR10MB2860:EE_|MW5PR10MB5692:EE_
x-ms-office365-filtering-correlation-id: 6c1193b5-f786-4bb8-50ed-08db0574ffea
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
x-microsoft-antispam-message-info: Hj8a/CC9CAI0b9Zwp6ohuAQTekwmdsUQQSHAUBaMm+WunGp26vZjgs6G3eQvLSpRZux3lG4FavoNPVrpk+mS/qo70YO+hRbKfG3FcrAuszzzhyNABuoRcInyBJG4fctDospoDEcKFnkZ7dXonXBBZ3NO2W6owI4VbAn+p7WTbwbyJWPUbKgBrEjj20FKfqO5zIj/Q1QOXbPlQzeu/YYKCCnN+v69iHnv6iyxYJJyMti7GiCi8peTlLK+0m0Kitu06d2HDBsb7R4k3ygU705P4WQfhRtn1dnJOPLvLFPB/SbeKPSJF3LYS59GxKbcGxf+udVGgUSVO+uemF1QsCv+nS6VVRAJq0XeeaFFqVLYzX96fflLVbWWlOS36eTN5qQ4vR0gvhMgoVFCyXpf0ZClEQQy5FpAcOqt+HgwvzW1H6jtFiu6d3vrU1nEDo5/P81oCASX9shPRca5r+8Tibxa66tGPXjsvs+iWNfzPeLXWDz4GVxFHOEEynsdA4obT5XxdyT+1vy3467oK4dzaHnsSrFaIBRzm0/BLL7nLXPiS9M7bLvnvEpaGvFcGA5QxUXT+7BGPi48TtrCY+YQX3qp/KHXWMtHRPNoSc3xjo7eUTuaIUrAd8yUTStOgGJzge6oL3vEXYdwkRrbSJaJ+6DeTJUdU3HzqQn26i2beXs4bsqGwFOlzEYQu15Ksw92629yB2gNTFWwWGN2PJiH24ArGO4BIjwSWYs7fYDWYR1Ew/M=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM6PR10MB2860.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230025)(396003)(39860400002)(366004)(136003)(376002)(346002)(451199018)(2906002)(44832011)(36756003)(122000001)(38100700002)(6512007)(2616005)(186003)(91956017)(86362001)(76116006)(66946007)(54906003)(6636002)(66446008)(8936002)(6862004)(41300700001)(316002)(64756008)(6506007)(4326008)(33656002)(8676002)(66476007)(66556008)(37006003)(5660300002)(53546011)(71200400001)(38070700005)(6486002)(478600001)(83380400001)(45980500001);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?K5D5GwwZeFWuWtsgwP44O7P6sZKNAfrgQOjsZPvE0HAwlAYq+4gbTC/8lZho?=
 =?us-ascii?Q?gELRn7zg3Fo9u7xAPNht7VqT0od8tmOAPvnOIzzVXCbdWpoquf8wl7AS3IJW?=
 =?us-ascii?Q?9TgfzH+Hx8XXJ9y+kSmI0ORfH5D/13AJ7+HRqbS04EQQ8DUhrZtaHPfGA7PD?=
 =?us-ascii?Q?Dw/lMDE73YAv6NsvLCrOC2W8utDxCSEhQeYddEMVwXjY4am71yPYY5mjiHMj?=
 =?us-ascii?Q?VCKiFH/TdpN8c9GHOLcasWffFKrO49+ZkkRbm4E/NxOsCGS5h2gw7pfr50lU?=
 =?us-ascii?Q?MI58VBgqrMvqHSTCbpOVUuL1AenfEGgsYZrDDpHAdPNI4OrL0AKMtb6n84kb?=
 =?us-ascii?Q?0fmJwpul3yE+leDIz0c7qtN5su1fgzIVRkDybKfLQzW71DplzFgDK4yeZIYa?=
 =?us-ascii?Q?W2KgH35YJ1X8KRePafdRrxsXYzvrgEG4vunh9Bnqq53ibLCh2h8H9afvpilQ?=
 =?us-ascii?Q?RA5wJ63mhgidRcBMT1SiMJFNzpWygtlmhLTt/ifldrHnL3lvYMkpFQ3f+nRS?=
 =?us-ascii?Q?7I0vsAk1uNnkkOBQBXCIPR6MlxPvRF8syDVmduef3H0V0FVdwIdN5dIH++IJ?=
 =?us-ascii?Q?KfO8DwfWaDeoWLZqJQXDMqi7jaDw/PwGSNO7qho8Qvy4cyYujt4tsJZzpi6z?=
 =?us-ascii?Q?90ufYVnfMwdS/4x1Lu/34LFNeYgl5qu9ce/knxdtqVOfPiAANQvaQXlHskoW?=
 =?us-ascii?Q?QNEXaAP6drGNthLkBbYkKYile1pWJpw2Q5S2e/lCx0hpP8NQnF7YsL2SGqmO?=
 =?us-ascii?Q?064jt6iKiWBlKxw9mgUacFUQ3zmLgY+ThpM2F5dUDArWmSKn9KhXVnzZVf2q?=
 =?us-ascii?Q?b6ARXyesHxkVXT4bEkKhrqB3cXUIfEpckR51GMbwmPpPk3XlM0TbxD/wJUCt?=
 =?us-ascii?Q?SyqC/oZjZvmLfaXlgJhXOIljfYUkCbF4+JfGMHMi5onQPtAxwFl5PI7FTqZb?=
 =?us-ascii?Q?GyM/Qn5bZQ1H0ZwZj+PLkLMgx1u0jUhxTclJmXVLVGqbunydfTTmtjmKR1w7?=
 =?us-ascii?Q?2LNjE4AcgsVJDV8gH7GjxIPypjPfZgRYpCgfH6SXvOHmp3F0O3046y5j3C8z?=
 =?us-ascii?Q?zMhnRLxX6Erf+xsykis5f4k5ccQb9LS8aJ2ImkktbArWnY2zm9w+jsstJnyV?=
 =?us-ascii?Q?jdWOFQLpY3NPf8Eb+TFFxiYcnuoAyZBlggTPohmLp0lWFGt28fazRZ3zj2dL?=
 =?us-ascii?Q?eFXoTrEBLnDZYcOvK9BZI2LwbVI8LHZd3Qz0Ydgqz2JfkpvMIQ3sdkrVupmI?=
 =?us-ascii?Q?7RWMt7LvHodL8ONXJIix/mFItE+PWMZ5grtmJvOm+eMzCwqc83ONw1B/d1H6?=
 =?us-ascii?Q?hoO3O120O06emBOOKgjiIxohRuO6KZwcqcaW9XYOGkMXdv1F3hHv2tu440Vz?=
 =?us-ascii?Q?73WBxQwRMADelkyeSGqoZ/dIsEvnaJzCHztNrLFkLc+Tc6ktZFurOTwVjMm0?=
 =?us-ascii?Q?hRG5oTStfphkOGQ3mvrj9mev39yAlzVsnsN9Xyu5wr7ONi9aqaySao2Siekx?=
 =?us-ascii?Q?EOvv3+NbuQ9QYmdWmgnu8yOp+H+69d3EQhLd/+pgUTBrnPuqoiTMpd6SgxMI?=
 =?us-ascii?Q?S0aeofDx5bygBPIiWUq8cJ12WvT/LsD26N4ozb2nseidhiofT8b8gbCijjDb?=
 =?us-ascii?Q?/QUAhzmcDjLExa2fiGgRiKyBOYzTWztijVjEi5IFK4nyxzFy1T+6sNpZfPJd?=
 =?us-ascii?Q?ln/3LQ=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-ID: <4B97F6459AE00A4E8976BF9BE1E3CF4C@namprd10.prod.outlook.com>
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: Pif00Fo7b+ymnE7ZUS01powjboJQFgcORQNsLkMCUUbCXP/2g3DMjeRMcujLSfgXbhsOkYoAfQJwLSR4seSILBSWiYF0HDktWUsE2fwFbyB5DMyLumzNHqmMjldq0hwTgInv4RHzNnHTP+U+KDif8POmdWrlnaolBQ4JcUav7nXDofGn0W+54rT6uEIBgToD0G6YNVWge9lszjSDrGPRh+StjxBgn5rczPAYIhu2l4YpUx12XNAPI4iFwGRegTRSBlgv/zxyzAewhlE/MnM6eoQ6bPRQXGbnVQU2X+7Ux8Ib9D8z6airarg/bpOxx2/1WqgFSJhD5RrF8bVkd2/Nbxe/pDsft9T3qgyYSQlrAsz3J6FLTCES9M7vNKIerKGcAMjaGrtGhguGFIWB54gDE00aqj38TURYeXxP6SnH9CAyebCKx/0swuJuWFEuRn0r0jeP/zWVNSm8pHD65fDVhvJeFWULDyCZciXvRxNyv5/jW2SUyziYbnMoN0SwVZxQd91oza3Si7ZfsViJAd3hfyclIiwRsmkvy9EaCV+Ok8SCaFJWkAifnaDdK727JccMbRNU2P/H+sDPhGZKV0E4PXpKEyxWyxXxzjDhMcdWV8EF15fHuZgkDxazDO00+HtYZYh50aKBMLjs4bXp1SDPYhCHlZtFFWBrDFQ9uEgmHbn4I5ojKCV33a34usMcSr5RHG7aMnboZ4i2TJ143doMJ58Oi9mBugS6jCCBJDVr5JYNzJTnQjJRbe/RNLC3HLV6sdCBWgInf2RrfjKLh9OrmZkzDO049xWDA/4wlF6RkIsKg4GB45DC2wW1jfq628Zb
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DM6PR10MB2860.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6c1193b5-f786-4bb8-50ed-08db0574ffea
X-MS-Exchange-CrossTenant-originalarrivaltime: 02 Feb 2023 23:27:07.0323 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: mz95shjBhJ6gbwFvwujIRl6yvj4Il9+VijXUWg2TQGRh9Z5V+mkXWZObfAzE7xjKYrwTIgm0Ud2AbGM5FNOoqA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW5PR10MB5692
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.219,Aquarius:18.0.930,Hydra:6.0.562,FMLib:17.11.122.1
 definitions=2023-02-02_14,2023-02-02_01,2022-06-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 phishscore=0 bulkscore=0
 suspectscore=0 mlxlogscore=999 mlxscore=0 malwarescore=0 adultscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2212070000
 definitions=main-2302020207
X-Proofpoint-GUID: kXCUB-SKtmrs_kKeEbX547sKhH9hZ2o5
X-Proofpoint-ORIG-GUID: kXCUB-SKtmrs_kKeEbX547sKhH9hZ2o5
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=lidong.chen@oracle.com; helo=mx0a-00069f02.pphosted.com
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
X-List-Received-Date: Thu, 02 Feb 2023 23:27:21 -0000



> On Feb 2, 2023, at 11:35 AM, Daniel Kiper <daniel.kiper@oracle.com> wrote=
:
>=20
> On Fri, Jan 20, 2023 at 07:39:38PM +0000, Lidong Chen wrote:
>> There is no check for the end of block when reading
>> directory extents. It resulted in read_node() always
>> read from the same offset in the while loop, thus
>> caused infinite loop. The fix added a check for the
>> end of the block and ensure the read is within directory
>> boundary.
>>=20
>> Signed-off-by: Lidong Chen <lidong.chen@oracle.com>
>> Reviewed-by: Thomas Schmitt <scdbackup@gmx.net>
>> ---
>> grub-core/fs/iso9660.c | 21 +++++++++++++++++++++
>> 1 file changed, 21 insertions(+)
>>=20
>> diff --git a/grub-core/fs/iso9660.c b/grub-core/fs/iso9660.c
>> index 91817ec1f..4f4cd6165 100644
>> --- a/grub-core/fs/iso9660.c
>> +++ b/grub-core/fs/iso9660.c
>> @@ -795,6 +795,15 @@ grub_iso9660_iterate_dir (grub_fshelp_node_t dir,
>> 	while (dirent.flags & FLAG_MORE_EXTENTS)
>> 	  {
>> 	    offset +=3D dirent.len;
>> +
>> +	    /* offset should within the dir's len. */
>> +	    if (offset > len)
>> +	      {
>> +		if (ctx.filename_alloc)
>> +		  grub_free (ctx.filename);
>=20
> The Coverity discovered this hunk was leaking node memory. I have added
> grub_free(node) call here and it stopped complaining. Now patches are in.=
..

Ok, thanks Daniel!

Lidong

>=20
>> +		return 0;
>> +	      }
>> +
>> 	    if (read_node (dir, offset, sizeof (dirent), (char *) &dirent))
>> 	      {
>> 		if (ctx.filename_alloc)
>> @@ -802,6 +811,18 @@ grub_iso9660_iterate_dir (grub_fshelp_node_t dir,
>> 		grub_free (node);
>> 		return 0;
>> 	      }
>> +
>> +	    /*
>> +	     * It is either the end of block or zero-padded sector,
>> +	     * skip to the next block.
>> +	     */
>> +	    if (!dirent.len)
>> +	      {
>> +		offset =3D (offset / GRUB_ISO9660_BLKSZ + 1) * GRUB_ISO9660_BLKSZ;
>> +		dirent.flags |=3D FLAG_MORE_EXTENTS;
>> +		continue;
>> +	      }
>> +
>> 	    if (node->have_dirents >=3D node->alloc_dirents)
>> 	      {
>> 		struct grub_fshelp_node *new_node;
>=20
> Daniel


