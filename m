Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1piIVP-0004Me-3d
	for mharc-grub-devel@gnu.org; Fri, 31 Mar 2023 13:25:39 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lidong.chen@oracle.com>)
 id 1piIVN-0004LI-6N
 for grub-devel@gnu.org; Fri, 31 Mar 2023 13:25:37 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lidong.chen@oracle.com>)
 id 1piIVK-0000dW-0V
 for grub-devel@gnu.org; Fri, 31 Mar 2023 13:25:36 -0400
Received: from pps.filterd (m0246632.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 32VHNx7h021407; Fri, 31 Mar 2023 17:25:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : cc :
 subject : date : message-id : references : in-reply-to : content-type :
 mime-version; s=corp-2022-7-12;
 bh=YlhPTswtve2G6Ex8W2UkSODlrAD0cJJILq/xrSpUxOU=;
 b=RdnshgLKtt6bhx+HSFFhpYXKeUdQVY4mZlbmDfWnE2Mi/+sx+MflRd+199PBE2ixf9h8
 Y0hhzJfXx6Z1w3NtLGyKrv0EK1SVMsLwCg/biybxfz0BTbvkJPeawCLHZAJC+5TtDudX
 cBs/DRnbA78aaznW7IZbJNhIbTH1ZZ+vtm6CeymE9RSei7WukWDc4nGkMdz2JXppRUix
 ApEuKWMNvta0+J/jIDzh3EFCnzPaWK6fiUYIq8MjPk9xM7OW0GT0em5VEMZTJHPr1KAX
 Cy29Nqc5JSe+7QuHL+fou0rBrr8emB22YcQCeTSJdb48gZWhJDTiKu1Bi34+Bp6jcPZ7 Og== 
Received: from phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta01.appoci.oracle.com [138.1.114.2])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3pmq79ek0j-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 31 Mar 2023 17:25:27 +0000
Received: from pps.filterd
 (phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (8.17.1.5/8.17.1.5)
 with ESMTP id 32VG01AV029458; Fri, 31 Mar 2023 17:25:26 GMT
Received: from nam11-co1-obe.outbound.protection.outlook.com
 (mail-co1nam11lp2168.outbound.protection.outlook.com [104.47.56.168])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 3phqdbmnwx-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 31 Mar 2023 17:25:26 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=LAV2Sr196fzlte5rSTrzhbt80qFNmKdZPEA6xS4+eHBwg7xPR//i3QL6O+Ov2cmDF9jyziGqlLOH/OSd/qFB9x5yHKFFWc+zS93raQu5Z2AjJAhZlvRO18rELRm0Npmfb6isQY39LebpvoTcVI6mUL5Kn0+bCrdhr7oCFVxyqeftqHC3Hozs3QPoj33YAe7CObU4XXCdgBLLMnN0tJ8ZQHduTURPhoeCyJ5+w9biOXXmSTDJH/DhXxC1n7NslksAdg3DGNdVuvmPaMWla6BxTAgJg7wfUJG5rmc5djJrQWVyL/rL4ewq1NXoUTXxv+BwMMlaNYjl8kWgnGB2IZuIvg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YlhPTswtve2G6Ex8W2UkSODlrAD0cJJILq/xrSpUxOU=;
 b=Zn3oRbLG+XzC2dsiMA7ZdlYIoIX9DZWol9KgKU9jxUTLr8V966oRlH66jjNLhJ6lFeVzK2owA1KxTYQT4qrcpzu//zm/50UOrCTNuLt5hZpOMcXxTxPRxTrCgLEJx0yElMLN6rHSA3DnuRJuIYyvz6MGSBIXylCNHsT7a64fVFc0AE8W/zQNmI1EMVIn0rL5Z97W3Bza4OOlSIB5KDeZ7I9L6mAezi+j1niU91VjRC/81m6x2lJvfIbLCCfJ5QbhUaa/ULPUayHHvNIIorXqulTZdPjWNZFHrCHoRx+HT/e3IcPThTF0JXC8GQWxxVBegXvs87/EChh0Kxk3Fm1d7A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=YlhPTswtve2G6Ex8W2UkSODlrAD0cJJILq/xrSpUxOU=;
 b=X7+Ue9cLhU6nX0WNHfD4Us+s+N8y3wgK83MeEgcZz6oAPNaip1uacr6mewgF//oG3G5lw6fQAHPbYdIGmOFnKW5j4OKlk7k6jMF8nHyfO7OA7EpSve7EK3JE4OAOCCzZxMvcwbo70HNVtBr8KCod884J3LX08SJq5Qld9taYU84=
Received: from DM6PR10MB2860.namprd10.prod.outlook.com (2603:10b6:5:66::32) by
 CO1PR10MB4500.namprd10.prod.outlook.com (2603:10b6:303:98::18) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.20.6254.23; Fri, 31 Mar 2023 17:25:24 +0000
Received: from DM6PR10MB2860.namprd10.prod.outlook.com
 ([fe80::67e2:191:a488:d8f0]) by DM6PR10MB2860.namprd10.prod.outlook.com
 ([fe80::67e2:191:a488:d8f0%3]) with mapi id 15.20.6254.021; Fri, 31 Mar 2023
 17:25:24 +0000
From: Lidong Chen <lidong.chen@oracle.com>
To: Thomas Schmitt <scdbackup@gmx.net>
CC: "grub-devel@gnu.org" <grub-devel@gnu.org>, "development@efficientek.com"
 <development@efficientek.com>
Subject: Re: [PATCH 0/2] fs/iso9660: Delay CE hop until end of current SUSP
 area
Thread-Topic: [PATCH 0/2] fs/iso9660: Delay CE hop until end of current SUSP
 area
Thread-Index: AQHZURXcVj0hYbMYQkGXZhw2iq9wuK7x/m8AgCNK5oA=
Date: Fri, 31 Mar 2023 17:25:24 +0000
Message-ID: <3AF7898D-A8E0-4F24-8A05-A0979D8D3634@ORACLE.COM>
References: <20230307165651.733429-1-scdbackup@gmx.net>
 <D5D37685-7C89-4854-8275-167C6846E340@ORACLE.COM>
In-Reply-To: <D5D37685-7C89-4854-8275-167C6846E340@ORACLE.COM>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-mailer: Apple Mail (2.3731.400.51.1.1)
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM6PR10MB2860:EE_|CO1PR10MB4500:EE_
x-ms-office365-filtering-correlation-id: fdaf12c9-9f79-418e-145b-08db320ce9b3
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
x-microsoft-antispam-message-info: d1A/U+1ImGKrIfZ19zbGjJe1DaqzOdT52eAlldP/+Nvq1W26vY4MvRWpd/lb1BVSsCgPwX6YoePYW6uaQHAqB94w9wn1r2w+E/AloEmcveL9bpn8Wyeb7zg9aK2zPPDTVZoBdYKinBMW8YNm7WmsD9X8rTjuhq3dpbj/xMQP9OzNPfkIk321wq8wc6AL7nGIO4wlchHPchWQ+WJGXGeAklnSmkMKK9d4HG5FjsyOWESOxw341CjgmhCP51uCPlMUMjlcVdk64pvb9jrv69brXJuDL1T4LLwiFMZ1xMrfiy7LJjHsby+xAQm5uJIW5iWe1zbwT3LpjZeUAOiOAiW1cZKPgnD7rfc80sHPKAooavr/VzjdQ6Q8v9JESjpEIIDHP/SH3g7U2At77LmM1E7otzZdo6Wb1e69qugCDApB7bDnWYoAl4byGrm3eIl6QSZBw3kEMNQ5fsgdSxT741oCZUR1a7T9pUh9yfmZNTA6+8tglwUQOrTsYXLh5CuTyKOilFR2freUwO4B6cHdiHVQXXdg9tWIdTjEmX4q9+o4x3XVOV5z4yDSHsAgP/VhcCSzBc4zdSzypoE7EoMGyJIqHPaqmjKQlxLgysfeVvNE9mM9+bwaowdDJ0IIYFzQv5zSJmCAhFBQmNJZr9HwKZDzYg==
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM6PR10MB2860.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230028)(376002)(396003)(39860400002)(346002)(136003)(366004)(451199021)(6916009)(54906003)(8676002)(66476007)(6486002)(66446008)(66556008)(76116006)(91956017)(66946007)(64756008)(316002)(4326008)(33656002)(36756003)(6506007)(26005)(6512007)(2616005)(122000001)(38100700002)(186003)(83380400001)(41300700001)(5660300002)(8936002)(478600001)(71200400001)(53546011)(86362001)(38070700005)(2906002)(44832011)(45980500001);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?ezxLVtQpJALnyOMMpYqXmsSd891M/mfM9QrGomOr15qNl7szgDKOWlxelkmY?=
 =?us-ascii?Q?e8UUVeKEONxraynXT+xMKXMjOvWi48RMGHM+4N+kU33L5DekMd3ZDY52zOxz?=
 =?us-ascii?Q?aARQyWRfBUYr6sY0IKihJuAlqJvNTT2ad4I9lBRHnR2SZ+9gfGBYJZcOMMf9?=
 =?us-ascii?Q?2rBBhAM763WjijbW1lx5ZEopNRU+0SpRMTMLGKv0t6vHQcY98iPAlvhwochX?=
 =?us-ascii?Q?mFgpx8IsZ3YORDdEu9MF/81CkSWev1lmQyhLGoLeWA75goBP/nlqzmjPhf58?=
 =?us-ascii?Q?pXgu2WVrjJ29GOmiYDhmkt/bDPwlZm8g+GAMoVUnzQ7l22J9Bzh0hkeErWB7?=
 =?us-ascii?Q?ztHXhiAZ98ZmSMhGKZz4NBpXc6isOJqtqERt8mhRTKnsJW7e2k1LT6sfBvLT?=
 =?us-ascii?Q?83ViHfk7QiJQLheY6bozjkycb5DMIgcj6I4dLVNnhjk7Cxrb8guGdls6NcTF?=
 =?us-ascii?Q?h5ZQQPoZ+P6ImlGgnZ2a0w6xZY+/BBC0tC9FEOwbODDpgR5woRd4+sWpf/cG?=
 =?us-ascii?Q?3C8hoNKtySlJtecPRDAIwDWTnP3P+AnHt2F+NsAqN3xMsSMuPADW8oBUBK4W?=
 =?us-ascii?Q?GRLh14ssLcZRDDT229vcAjNsWPwGSTpS7asUHms9TM8yA3+ivrJuoxUuUIM5?=
 =?us-ascii?Q?d+fn+4+VljAtLNhY5MdDiLzLW0/qfX/JOItok2rTzEHbldqbUErQKaa+sEEc?=
 =?us-ascii?Q?r+B4BkicAha6FmUaeUnjvSnqzeaolg1F5zIvzlanH47OYT8+18HZ3D18VCk9?=
 =?us-ascii?Q?WahanceWGlA+Gpk/pEbzV3SX71FYdgxE9DX10zvH7ffhkczLhMYyByVimtGM?=
 =?us-ascii?Q?GT4tkdlwkIRbyFTagU6nl3uI92JNz8EGHDQt0b0CPJPhgY5Khuz+tp6yMHZQ?=
 =?us-ascii?Q?o6Y5toiHDBTOjPOjf2H+riQvhy1mMajVQMPNh6HC3xvmWh0Cx8344GNhEjih?=
 =?us-ascii?Q?BlIkPyaeJ1WUCmijC2neXvwx6M9nPl6sohtk9tXcSox9Npq1uNkrL+AwpITL?=
 =?us-ascii?Q?IuARqmhFBT8SFpjBoxTPcgcnF01d5I+IBGawc0A5TubNEmb6fFXnIfgGQ1tJ?=
 =?us-ascii?Q?Pq8cJWhCQMQvOBft1NZatNXtNzu8TfmFTGEtjrcNwdwyGBZqAQFJcfP6cdty?=
 =?us-ascii?Q?17WWDuFuvDB/a+5n+Py4ZtWKeDiF4z4YoUprbst61q4S4rGE57ycSSmSJEIx?=
 =?us-ascii?Q?s6j/8ozOInkA8UhO7ozldjD1XiaWFZ/uA/IEJ+iJ6uqTZ0A4PE/UZFXsJf5n?=
 =?us-ascii?Q?+gMNGX8M7OYxc536HcrZQ16y5I8Ub1t5j2bwR7xMNAIuB+qt4IJfmlmBPRot?=
 =?us-ascii?Q?usZy3NIJN3S/vFNa+8Hj5e+XVzHH+da8QbzFaU1AMUkRMG/FZBiB9v3X/ir9?=
 =?us-ascii?Q?fyfeAJsOjTtYMsX5hgUpGUQKJ5UkQik9HKAexqSRXRNrZ1wgClnA3R8idBtl?=
 =?us-ascii?Q?/cJ/tDNzFezu/gqkAi3b5Tk8gqY9+3EZ14ASWSdm48fg2hC0qO4MaUhrFur5?=
 =?us-ascii?Q?jdVIqNpJ56UcHHQC8YpWl7jRmHC42cedwaUf091Q2r0hWyYKtUa2Z0YYg02N?=
 =?us-ascii?Q?WXoPXGKnLx8N7kWimw19AZYMYzpW6OtgBVOFNrx2xqUGAVGyXopbU4Sgh6OY?=
 =?us-ascii?Q?2g=3D=3D?=
Content-Type: multipart/alternative;
 boundary="_000_3AF7898DA8E04F248A05A0979D8D3634ORACLECOM_"
MIME-Version: 1.0
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: jIf8D6JcryjrdzjIsF4/ipy+jy2Cf/gX/efdgutvwI1ficWjmQS/w+fiI9L3lowDx+uSpi3HqGDmA3U1CQtGQUMwVMcgDeLI5UYjR+oRTPJDt+acUctWqBlrgBDtWiIea8GbEdC+pKuKCT51qie6srkFzZT4OIlBoU6NXsSnLjK3QuOKMgYFZF5D12mWJmR3kFatupwlJWw56AwTFFIbsIotnh2N3p1Dk/umODa663ISxRIBIIAsYP3D541FZoEmOii4k/1swX+X4IRF/qs/x5ZD17oLi3qiRG/JRGBkB6IRqYM0EeUM4q6mMpxkH1ZGR975jcjw6fPjx08enhAbG3pE3iWvhgy0sh2t5493ZUfgguKHrdycvj6QM4OSAl3nLvRsJNgYqEg3pf9N3/rgq7sL8dvXlQg4YDeBgpZ39ikrEanpj+5kyS488WEiGVlXYGpO+Iar0VijNWnauT54A4yOlYVal/e0O+CkG0p9eQzrcTt8F6czpEt/Yq9ogrDgc32vH2id14KK6kQGpGpiEKn/4BbflScQSNwNG8cqEmuAJNZiL1c/1GkK5vw36nlTGwNYpZd3jaARG/57sXLCimy4HwnhmuVkZ/VgCITHuvvwmqCpcr2VNJ/DbauAul57772YIz9rvh+Mu5wnZSWcTetKq8HZeEKrk7W+j2Ly1LGZvktnPFrrTFs3DxkVTcQqxuuK8qHHzao8+D0uWAZkqGm1ck3UIOZZcxM6wVvYtnrqqFvI/1/aHbQb0yy1FRq81ov7BzBc2QEerfXwY5TMjfBzv2kEwC+G9VNaqffJbTOHtyB2IfcMstyGorMoMelK
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DM6PR10MB2860.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fdaf12c9-9f79-418e-145b-08db320ce9b3
X-MS-Exchange-CrossTenant-originalarrivaltime: 31 Mar 2023 17:25:24.4305 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 4KGWTTQPpO0vDzmLoWAcJf9+tkzS/bjPPVHsYacvOouo4w17Y8SjCXtTsiXvCrxgKCvZvmjyOOreNTJ4dIQsyQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CO1PR10MB4500
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.254,Aquarius:18.0.942,Hydra:6.0.573,FMLib:17.11.170.22
 definitions=2023-03-31_07,2023-03-31_01,2023-02-09_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
 mlxscore=0 phishscore=0
 malwarescore=0 adultscore=0 spamscore=0 mlxlogscore=999 bulkscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2303200000
 definitions=main-2303310139
X-Proofpoint-ORIG-GUID: 72Mf7sDj-5yEU03wyysELDvhOp8AUtfS
X-Proofpoint-GUID: 72Mf7sDj-5yEU03wyysELDvhOp8AUtfS
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=lidong.chen@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, HTML_MESSAGE=0.001,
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
X-List-Received-Date: Fri, 31 Mar 2023 17:25:37 -0000

--_000_3AF7898DA8E04F248A05A0979D8D3634ORACLECOM_
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable


Tested-by: Lidong Chen <lidong.chen@oracle.com<mailto:lidong.chen@oracle.co=
m>>

On Mar 8, 2023, at 10:28 PM, Lidong Chen <lidong.chen@oracle.com> wrote:

Hi,

Thanks for the detailed instruction for running the test!
The patches look good to me. I ran the tests with and without the patches, =
I got the expected result.

Thanks,
Lidong


On Mar 7, 2023, at 8:56 AM, Thomas Schmitt <scdbackup@gmx.net> wrote:

Hi,

SUSP 1.12 says:

The "CE" System Use Entry indicates a Continuation Area that shall be
processed after the current System Use field or Continuation Area is
processed.

But GRUB rather takes an encountered CE entry as reason to immediately
switch reading to the location that is given by the CE entry.
This can skip over important information.

The usual ISO 9660 producers on GNU/Linux write the CE entry as last
entry of System Use field or Continuation Area. So the problem does not
show up with their output. Nevertheless, Linux and libisofs obey the
specs whereas GRUB does not.

As demonstration i crafted a small ISO, where the CE entry comes before
the NM entry which tells the Rock Ridge file name "RockRidgeName:x".
Linux shows the NM name, nevertheless:
$ sudo mount iso9660_early_ce.iso /mnt/iso
mount: /mnt/iso: WARNING: source write-protected, mounted read-only.
$ ls /mnt/iso
RockRidgeName:x
$

GRUB does not see the NM entry and thus shows the dull ISO 9660 name
(which is actually "ROCKRIDG.;1"):
$ ./grub-fstest iso9660_early_ce.iso ls /
rockridg
$

After the code change of my patch, i get:
$ ./grub-fstest iso9660_early_ce.iso ls /
RockRidgeName:x
$

A new code block in tests/iso9660_test.in verifies that the patched code
is in effect:
make check TESTS=3Diso9660_test
detects the old code state and shows that the new code still has the
capability to cope with endless CE loops.

-------------------------------------------------------------------------
How to create an ISO 9660 filesystem where CE is not the last SUSP entry
of a file's directory record:

 # Deliberately chosen names
 iso=3Diso9660_early_ce.iso
 # rr_path is longer than 8, mixed-case, with non-ISO-9660 character
 rr_path=3D/RockRidgeName:x

 # A dummy file as payload
 echo x >x

 # 250 fattr characters to surely exceed the size of a directory record
 long_string=3D012345678901234567890123456789012345678901234567890123456789=
012345678901234567890123456789012345678901234567890123456789012345678901234=
567890123456789012345678901234567890123456789012345678901234567890123456789=
0123456789012345678901234567890123456789

 # Create ISO with the payload file and attached fattr named user.dummy .
 # Make it small with the most restrictive ISO 9660 file name rules.
 test -e "$iso" && rm "$iso"
 xorriso -compliance no_emul_toc:iso_9660_level=3D1 \
         -padding 0 \
         -outdev "$iso" \
         -xattr on \
         -map x "$rr_path" \
         -setfattr user.dummy "$long_string" "$rr_path" --

 # Cut out the NM field and the CE field from the directory record
 # of $rr_path. The numbers were determined by looking at a hex dump.
 dd if=3D"$iso" bs=3D1 skip=3D37198 count=3D20 of=3Dnm_field
 dd if=3D"$iso" bs=3D1 skip=3D37218 count=3D28 of=3Dce_field

 # Put them back in reverse sequence
 dd conv=3Dnotrunc if=3Dce_field bs=3D1 seek=3D37198 of=3D"$iso"
 dd conv=3Dnotrunc if=3Dnm_field bs=3D1 seek=3D37226 of=3D"$iso"

-------------------------------------------------------------------------

Have a nice day :)

Thomas

Thomas Schmitt (2):
fs/iso9660: Delay CE hop until end of current SUSP area
tests: Add test for iso9660 delayed CE hop

grub-core/fs/iso9660.c        |  84 ++++++++++++++++++----------------
tests/iso9660_early_ce.iso.gz | Bin 0 -> 709 bytes
tests/iso9660_test.in         |  24 ++++++++++
3 files changed, 68 insertions(+), 40 deletions(-)
create mode 100644 tests/iso9660_early_ce.iso.gz

--
2.30.2




--_000_3AF7898DA8E04F248A05A0979D8D3634ORACLECOM_
Content-Type: text/html; charset="us-ascii"
Content-ID: <67A4D7F166A05A4DBBC8AAC2226E1B90@namprd10.prod.outlook.com>
Content-Transfer-Encoding: quoted-printable

<html>
<head>
<meta http-equiv=3D"Content-Type" content=3D"text/html; charset=3Dus-ascii"=
>
</head>
<body style=3D"overflow-wrap: break-word; -webkit-nbsp-mode: space; line-br=
eak: after-white-space;">
<p style=3D"margin: 0px; font-stretch: normal; font-size: 15px; line-height=
: normal; font-family: Menlo; color: rgb(255, 255, 255);">
<br>
</p>
<div>Tested-by: Lidong Chen &lt;<a href=3D"mailto:lidong.chen@oracle.com">l=
idong.chen@oracle.com</a>&gt;</div>
<div><br>
<blockquote type=3D"cite">
<div>On Mar 8, 2023, at 10:28 PM, Lidong Chen &lt;lidong.chen@oracle.com&gt=
; wrote:</div>
<br class=3D"Apple-interchange-newline">
<div>
<div>Hi,<br>
<br>
Thanks for the detailed instruction for running the test! <br>
The patches look good to me. I ran the tests with and without the patches, =
I got the expected result.<br>
<br>
Thanks,<br>
Lidong <br>
<br>
<br>
<blockquote type=3D"cite">On Mar 7, 2023, at 8:56 AM, Thomas Schmitt &lt;sc=
dbackup@gmx.net&gt; wrote:<br>
<br>
Hi,<br>
<br>
SUSP 1.12 says:<br>
<br>
The &quot;CE&quot; System Use Entry indicates a Continuation Area that shal=
l be<br>
processed after the current System Use field or Continuation Area is<br>
processed.<br>
<br>
But GRUB rather takes an encountered CE entry as reason to immediately<br>
switch reading to the location that is given by the CE entry.<br>
This can skip over important information.<br>
<br>
The usual ISO 9660 producers on GNU/Linux write the CE entry as last<br>
entry of System Use field or Continuation Area. So the problem does not<br>
show up with their output. Nevertheless, Linux and libisofs obey the<br>
specs whereas GRUB does not.<br>
<br>
As demonstration i crafted a small ISO, where the CE entry comes before<br>
the NM entry which tells the Rock Ridge file name &quot;RockRidgeName:x&quo=
t;.<br>
Linux shows the NM name, nevertheless:<br>
$ sudo mount iso9660_early_ce.iso /mnt/iso<br>
mount: /mnt/iso: WARNING: source write-protected, mounted read-only.<br>
$ ls /mnt/iso<br>
RockRidgeName:x<br>
$<br>
<br>
GRUB does not see the NM entry and thus shows the dull ISO 9660 name<br>
(which is actually &quot;ROCKRIDG.;1&quot;):<br>
$ ./grub-fstest iso9660_early_ce.iso ls /<br>
rockridg<br>
$<br>
<br>
After the code change of my patch, i get:<br>
$ ./grub-fstest iso9660_early_ce.iso ls /<br>
RockRidgeName:x<br>
$<br>
<br>
A new code block in tests/iso9660_test.in verifies that the patched code<br=
>
is in effect:<br>
make check TESTS=3Diso9660_test<br>
detects the old code state and shows that the new code still has the<br>
capability to cope with endless CE loops.<br>
<br>
-------------------------------------------------------------------------<b=
r>
How to create an ISO 9660 filesystem where CE is not the last SUSP entry<br=
>
of a file's directory record:<br>
<br>
&nbsp;# Deliberately chosen names<br>
&nbsp;iso=3Diso9660_early_ce.iso<br>
&nbsp;# rr_path is longer than 8, mixed-case, with non-ISO-9660 character<b=
r>
&nbsp;rr_path=3D/RockRidgeName:x<br>
<br>
&nbsp;# A dummy file as payload<br>
&nbsp;echo x &gt;x<br>
<br>
&nbsp;# 250 fattr characters to surely exceed the size of a directory recor=
d<br>
&nbsp;long_string=3D0123456789012345678901234567890123456789012345678901234=
567890123456789012345678901234567890123456789012345678901234567890123456789=
012345678901234567890123456789012345678901234567890123456789012345678901234=
567890123456789012345678901234567890123456789<br>
<br>
&nbsp;# Create ISO with the payload file and attached fattr named user.dumm=
y .<br>
&nbsp;# Make it small with the most restrictive ISO 9660 file name rules.<b=
r>
&nbsp;test -e &quot;$iso&quot; &amp;&amp; rm &quot;$iso&quot;<br>
&nbsp;xorriso -compliance no_emul_toc:iso_9660_level=3D1 \<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;-padding 0 \<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;-outdev &quot;$iso&qu=
ot; \<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;-xattr on \<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;-map x &quot;$rr_path=
&quot; \<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;-setfattr user.dummy =
&quot;$long_string&quot; &quot;$rr_path&quot; --<br>
<br>
&nbsp;# Cut out the NM field and the CE field from the directory record<br>
&nbsp;# of $rr_path. The numbers were determined by looking at a hex dump.<=
br>
&nbsp;dd if=3D&quot;$iso&quot; bs=3D1 skip=3D37198 count=3D20 of=3Dnm_field=
<br>
&nbsp;dd if=3D&quot;$iso&quot; bs=3D1 skip=3D37218 count=3D28 of=3Dce_field=
<br>
<br>
&nbsp;# Put them back in reverse sequence<br>
&nbsp;dd conv=3Dnotrunc if=3Dce_field bs=3D1 seek=3D37198 of=3D&quot;$iso&q=
uot;<br>
&nbsp;dd conv=3Dnotrunc if=3Dnm_field bs=3D1 seek=3D37226 of=3D&quot;$iso&q=
uot;<br>
<br>
-------------------------------------------------------------------------<b=
r>
<br>
Have a nice day :)<br>
<br>
Thomas<br>
<br>
Thomas Schmitt (2):<br>
fs/iso9660: Delay CE hop until end of current SUSP area<br>
tests: Add test for iso9660 delayed CE hop<br>
<br>
grub-core/fs/iso9660.c &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;| &nbsp;84=
 ++++++++++++++++++----------------<br>
tests/iso9660_early_ce.iso.gz | Bin 0 -&gt; 709 bytes<br>
tests/iso9660_test.in &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;| &nb=
sp;24 ++++++++++<br>
3 files changed, 68 insertions(+), 40 deletions(-)<br>
create mode 100644 tests/iso9660_early_ce.iso.gz<br>
<br>
--<br>
2.30.2<br>
<br>
</blockquote>
<br>
</div>
</div>
</blockquote>
</div>
<br>
</body>
</html>

--_000_3AF7898DA8E04F248A05A0979D8D3634ORACLECOM_--

