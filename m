Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cdiwi-0005eS-TC
	for mharc-grub-devel@gnu.org; Tue, 14 Feb 2017 14:39:28 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:44069)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <skenton@ou.edu>) id 1cdiwg-0005dT-G8
	for grub-devel@gnu.org; Tue, 14 Feb 2017 14:39:27 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <skenton@ou.edu>) id 1cdiwd-0003gw-QT
	for grub-devel@gnu.org; Tue, 14 Feb 2017 14:39:26 -0500
Received: from mx0a-00272701.pphosted.com ([67.231.145.144]:40244)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <skenton@ou.edu>) id 1cdiwd-0003fA-F0
	for grub-devel@gnu.org; Tue, 14 Feb 2017 14:39:23 -0500
Received: from pps.filterd (m0107983.ppops.net [127.0.0.1])
	by mx0a-00272701.pphosted.com (8.16.0.20/8.16.0.20) with SMTP id
	v1EJakka000719; Tue, 14 Feb 2017 13:39:21 -0600
Received: from nam02-bl2-obe.outbound.protection.outlook.com
	(mail-bl2nam02lp0081.outbound.protection.outlook.com [207.46.163.81])
	by mx0a-00272701.pphosted.com with ESMTP id 28kpkrbj7g-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-SHA384 bits=256 verify=NOT);
	Tue, 14 Feb 2017 13:39:20 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=sooners.onmicrosoft.com; s=selector1-ou-edu;
	h=From:Date:Subject:Message-ID:Content-Type:MIME-Version;
	bh=f+qOrYagKoIjxcSEAj2+UioCqFM141My1VmKp8yDnrg=;
	b=L5lK7m017H0kIQc4vaNE9jWBRQjv/FMJew5eL1YBwHPN0El5/OYMMbLvMOWkta/2HNinveNpfimDaCiE991+aaaibyWD24hktjmlIQn9tpbJ/L+oBN7Su/bfZbxsD2TKJhmoY1uoRWaLUbB0ZRjNPYAmivSWkDGrKO7owNwhHRE=
Received: from [192.168.1.12] (68.97.3.132) by
	BN6PR03MB2690.namprd03.prod.outlook.com (10.173.144.9) with Microsoft
	SMTP Server (version=TLS1_2,
	cipher=TLS_ECDHE_RSA_WITH_AES_256_CBC_SHA384_P384) id
	15.1.888.16; Tue, 14 Feb 2017 19:39:16 +0000
Subject: Re: [PATCH 1/1] add --partuuid to probe
To: Andrei Borzenkov <arvidjaar@gmail.com>, The development of GNU GRUB
	<grub-devel@gnu.org>
References: <20170214180035.3461-1-skenton@ou.edu>
	<b2fbe8cc-6f66-64ef-9464-78a0d91354c2@gmail.com>
From: Steve Kenton <skenton@ou.edu>
Message-ID: <84ba2661-e272-716c-52f7-79059a37dfbd@ou.edu>
Date: Tue, 14 Feb 2017 19:39:13 +0000
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:45.0) Gecko/20100101
	Thunderbird/45.7.0
MIME-Version: 1.0
In-Reply-To: <b2fbe8cc-6f66-64ef-9464-78a0d91354c2@gmail.com>
Content-Type: text/plain; charset="utf-8"; format=flowed
X-Originating-IP: [68.97.3.132]
X-ClientProxiedBy: DM5PR17CA0005.namprd17.prod.outlook.com (10.168.112.143) To
	BN6PR03MB2690.namprd03.prod.outlook.com (10.173.144.9)
X-MS-Office365-Filtering-Correlation-Id: 291212b3-233c-49de-142a-08d455112994
X-Microsoft-Antispam: UriScan:;BCL:0;PCL:0;RULEID:(22001);SRVR:BN6PR03MB2690;
X-Microsoft-Exchange-Diagnostics: 1; BN6PR03MB2690;
	3:N0SojhGKg7ui+nPCmLEZXk4DdqOnYfb32xrgfM7UtErztquTBmupI/0T/M6pNeDQL7HcAHkn6Wc0+XGB9TpRU+lxKb6GJhA0phwpJsViRRSLnJydVl0ifevsZT4IZSAFPwjpHKHz1i3TPc8zAfGvdzaIfvzEyeXJAr0fF/gSkVtQCT++11Rk0PrRBDpegjP0xitf9PzkCyQG5dcn5m+QC5aY/kSYEjxq6wFfnnuTDqr4mC4f5MRx9jzQvm/BZLDUpnDy/d1vK3lt38xnFVIPYg==;
	25:valNZnZ/w+WC6T+vyhVnBBXUTZ03Y0ILecSRvCbBCwva5lNGOylcgHWlkjd0hBba7wjUBsNNGq2/Q70PXgGX5qFSDCuQGkH9jUdwumcgA1ICczyF/joGf1TQqwFcX4dFVvBPN0ZfJGIKOqdBGRujjkhua19NGonbZXIXU7s/1ArVtJpozb8VRkkT/599lnzsOijG1oSASWpr/pTiYlsq2lIDeorei1JqcSrz0vn5wGr4Q55Wthdy+1kwLt70nsl6Qn8Jcd0SipihOWgYdcHfMUorLFaSsZAiSBVwGAXmGSAEvMVDFi6t/AKgSNWdg7FxZ+8f9ZPZfY993SBKr18flRgrQknWfhyMsvL/amwlwIB7IgsrBQA7HG0XLw51LmI54EUCdMZY8D+KDotBzOpuS3LRCHoItMO82mU0wTFRwl2o9AhR9VT1+2nLeCAQCt86jaWGKXDZGvBW1CfkuwZx8g==
X-Microsoft-Exchange-Diagnostics: 1; BN6PR03MB2690;
	31:i2FwrLOiiXYSyzz3n/ok3Ol5mYrPrYj10hOuH4+Q8/p0CiJVTJt9MhoKam0oW1QLMSZ37p3flnDbu2hlmkEyftO0Hr4WkEKOfKK+XpuCAzwhv4vmJWVW5YaKNeOW8ELOjHUcHwP+lnrtxno0kcfEB6Lkxf+pOqwuHB5L1GI9PRGW7t77CyEQQffAGKQ2NaQQk7l5n6kReRME7IvQKPlxwxu/X41H52q+hIJ5NXR6NmgEGMz13OyktsLhVy0L5HUWYM6UwmoVMQF9yviGBwgJhhQcgWdpygbxWE9+05MsbCQ=;
	20:2IcKRWSvhTWeIeMHMwCfJ6GvuwSpJNz4KliaSrlUOcQfmhUSxIZOrdunpVhAe9/wXeIsvFKYHA9WWu8xIndJUYB0RQ1A3l/bvgvDA9FE4SAMseB/04H2UuuoaSSko2K2p9zOcZBHOfoYE7k0gGHcLP2Uyg+mMOxlJ9pI1m6R3gFhJp7djGxb5bPVoXZU+ODkW95LkE+VKAJ86eNktTXIcmltiauz5P2CQl5mSK6xc4UBUttlqYflWyh1Z3yyatE6M5yb34SqznABsl/EIwmsNXdmat89G2vJQER9iCHRVC/SkdlOSDspVqChVj/ruvtOcytm0Xdvt3rM9Ms5ayNrcpf9D3v/x/BCVUCLrKDazC+gjxW1L2p46TaSbO3/56wyyazo6UnmakyRtcsgojzJsuqJ1mDo5aA+04EEWMchS/iSkEHeWRtIZpjHzT/d7oyEhg6JhDoChXPNLyOUGAE1YXxhJhbrr8GFIQv+R62zMtg7xF7TlkFOWi8kVKFvMnwD
X-Microsoft-Antispam-PRVS: <BN6PR03MB2690FD81FFB4AFC5D1E394CFDC580@BN6PR03MB2690.namprd03.prod.outlook.com>
X-Exchange-Antispam-Report-Test: UriScan:(179259710895377);
X-Exchange-Antispam-Report-CFA-Test: BCL:0; PCL:0;
	RULEID:(6040375)(601004)(2401047)(8121501046)(5005006)(3002001)(10201501046)(6041248)(20161123564025)(20161123555025)(20161123560025)(20161123562025)(20161123558025)(6072148);
	SRVR:BN6PR03MB2690; BCL:0; PCL:0; RULEID:; SRVR:BN6PR03MB2690; 
X-Microsoft-Exchange-Diagnostics: 1; BN6PR03MB2690;
	4:6ozqsQeMFdfJiUtQ8lyWg/QKadvuhdH66KFcejtN0CU+UN12Q3+nx2VsVwLGPC+qlvm4I27vg7qGpDUhF53jr5w36QFh/pA5643OV/curH4tPVvBq2wRrFkwlDexqhicJ1BFP8ZZCXzYCopdD5t+3kxYxt/obWpzJa15eUtHOd5ejGuKJFeiRkCWaS2e6/9QpbaDyaw4g8Qx3zEqlX9k5yu+MjNj6zbw11URaKc/wHxlkr79mahCJUqTOSV/ZqFOFS8WeIy6+wLGQynZsT8XWnCDm+PtBpgRygZvD7vXRYaEf980rny2b0Y/AHMm4YFHJYt93hXS430aRY+h7Hotot2BaefnNvvhbYx6djd2b2/tackPQ4OPJE1zFPQK7HcND/IQztFgnPYTryQ8Kfsgfo5nC/X/u5Fl07JqXEVxKrcKUT6cv15D5utH34uLHg1dklqWeKJnwl6jGKugxJcShVMVmMCMmQG6+w/GN2AsRGRdnHx8vg/wfMFUC4M+DTH4M1Q+N5K8u0CoyBHYQ8bE7JGdHjdrKbnda+Ryb6c0wI7oCDOhnqJs8MCMXKMnDQDjYm4Zlk9EZ/ImXQugqR8fMRhggbCdaK+CkqTk8Crhlb/tGdHVNFiL1NQIm3gaSTZhLDxFestYj5+RBCs/PP81/A==
X-Forefront-PRVS: 0218A015FA
X-Forefront-Antispam-Report: SFV:NSPM;
	SFS:(10019020)(4630300001)(6049001)(6009001)(7916002)(39450400003)(24454002)(377454003)(199003)(189002)(2870700001)(88552002)(97736004)(90366009)(77096006)(25786008)(117156001)(50986999)(2906002)(68736007)(65826007)(6246003)(53546003)(75432002)(81003)(38730400002)(33646002)(4001350100001)(189998001)(53936002)(86362001)(2950100002)(6666003)(92566002)(6486002)(81156014)(106356001)(305945005)(31686004)(42186005)(36756003)(105586002)(23676002)(31696002)(64126003)(345774005)(3846002)(47776003)(101416001)(229853002)(5660300001)(83506001)(65806001)(65956001)(66066001)(7736002)(50466002)(6116002)(76176999)(8676002)(81166006)(54356999);
	DIR:OUT; SFP:1102; SCL:1; SRVR:BN6PR03MB2690; H:[192.168.1.12];
	FPR:; SPF:None; PTR:InfoNoRecords; A:1; MX:1; LANG:en; 
Received-SPF: None (protection.outlook.com: ou.edu does not designate
	permitted sender hosts)
X-Microsoft-Exchange-Diagnostics: =?utf-8?B?MTtCTjZQUjAzTUIyNjkwOzIzOlNmNExuRGZCUXNyUFZVUURpRndqblpiaDJq?=
	=?utf-8?B?ZlBrb2RTZ2hBTERLWDYyZUxRZTYzUWo4REJOZW5EWmt4b0V0SlloVnhucjJj?=
	=?utf-8?B?Q2JjZUcvbVVXbS9QdzZNMlU2eit2RDN3Zm1IY0JzeWtrMkN4clJ2bXBvUVhs?=
	=?utf-8?B?RTZKa1Q3T0Z3YnM4UFJCaVVlMXFvSHNxSkw3UFpCSXBkcGNQMSs1SnhtTEN3?=
	=?utf-8?B?bVMrSWpsb3cwUjNqQVZCMHVKNHVvUzhCWjh5QjArQ2NhcTJmOXA0MHBTUnV5?=
	=?utf-8?B?MDZDcWt2SWpXNUlmbExDdm9UUkJxTlJvdXY5RzFJT0R6aWo4M2xSblFzSHpk?=
	=?utf-8?B?N25kelJiZFFlNm5wWEwvVXJub3RjbmhoWGFPSEU5R3BiWjNSZ3VXbkxDY1hu?=
	=?utf-8?B?MXpxdU1VNHdrMitIWTk3S1VTWkp4aFA2QzRjdVErQUkxR1NZLzJETnJESy84?=
	=?utf-8?B?T0ZEbXBkSmZFQjdzeEVLWUhKY0YvbHFIRHRkVEhsTWE0MndSSkM4d3ZCNXRu?=
	=?utf-8?B?cDBNV0NHRSt4TTNSOXFQaWlXRVZBZUlFMFIyb3pyL2c3ZGlEem5aUHpNcmlD?=
	=?utf-8?B?ZUdTZDlSZk1CaEFQRTBtVlg5MEdvaTRNSUZEUld0ckJFNUhWRy9henpJeHlS?=
	=?utf-8?B?Vk1TbldadDVWc284UVBEaDZuY3c1Vnh1WDNINkJOdFBSTXBhdXJka1lta1Uy?=
	=?utf-8?B?ZXBNaEpKdTBWVi95U29kY0JWM2t2Z0hEVlRoaDVlVWZUNDZvZUluMTlDOTlm?=
	=?utf-8?B?QnhWYUVqR2w4ajB0c1FDcmlOcmVadVRnVUtKeFoxaWY2bnBwZHZZa1RFQnpk?=
	=?utf-8?B?SnlSYURINlgzT0RWRzN3QVRRZjNxbmM5V3RENS9hZkdFZDFnVnZiemlYOTlF?=
	=?utf-8?B?RDRtR3ZtSlJJVjkwN2oyYkRXWHRYNTA0TXo1QjlRaGY1K1VFOHBHWm01RnAy?=
	=?utf-8?B?eGVubkQxdDZYSWNCRjRBQUxqb2xvUkxHTHNOTkkrWDUwamw5TmdGQTNRdVhI?=
	=?utf-8?B?OEx0OEJjMkFhR3RaaUtuK1E0TktCQWxocUhKR2lHWmdYV2lVUVkxdndDSGJy?=
	=?utf-8?B?QWtvOWczSlltRlcyL0NVYUdXblhYemd3bndSd3RRQ21tZHdJdnM4TS9iZHFE?=
	=?utf-8?B?MUFrdWloL1R6THhySXdQaVN5dEZHUmlsc0pDQjNEdTlVNGs4d0cxNXU2VzhF?=
	=?utf-8?B?QzBPVnNYU1h4WU9WWFgxWDlBTWlYeStGM1RVaVdqSW96a0VGVzBzOTRmUFF2?=
	=?utf-8?B?dkVQalYrLzFyWDFOS1B0Q294YXZ2LzIrM2FYdXJRQ0dUMEs3NFhDMDNySHJz?=
	=?utf-8?B?akNkMlFFdGpmUExEUTI0SEszc2l2ZGJla216ajMrOGxLYzg1bTBZRnByVHBn?=
	=?utf-8?B?MldrVHRyVHhOcy9CMEpBQXB1TDhmMjRNWXhqRUlUQUR4NTkrU29JcXIyZDls?=
	=?utf-8?B?K0xtcWIzWEZnRXRNYWEwVndaclo0bWZacjQ3UUYwQXlTTHNURE03WmdNamtP?=
	=?utf-8?B?VWNWWW01QU5UTU4zMklIK1FzYjdHV0tPK3lOUUc2Y2h1bjMwZkQzd09TMUdj?=
	=?utf-8?B?OHRlNnhZbE81T2dzYmZKM0tzbFpFT3JFTkFUY0dBSllJTVVIZFZDUm0wRG9h?=
	=?utf-8?B?SXA4NGdmNzVtTHhreUJaRnlMRnZMbzJKZlFFWElabUxTVmR1Zk1XV3BoOENE?=
	=?utf-8?B?VE1HcldmTnJrOUlKL1FOcU91N05QZUxVdlFDSzIvLzVHajI1L1VvcjZJOEJq?=
	=?utf-8?B?cDFvNjhvU2lVWmx6YlFOdVl2aWlkamYweGd2Y2R3biszUE95WS9iejhHaUNl?=
	=?utf-8?B?OTJqT0NMMGtGSEE5VER2Z0xsZDM3c2Q2K3JITU5LRmpuby9iY1psWXE4KzAy?=
	=?utf-8?B?UmxzdStGd2hkckpMemVPUnRQcTBWRklUeHFwTGs5L3BvcXJlbjJKVGJ0T1Bk?=
	=?utf-8?Q?w6jqDDWdMbAMYzSUY/0JDdH5YBxfQA=3D?=
X-Microsoft-Exchange-Diagnostics: 1; BN6PR03MB2690;
	6:S0jlbRyhnNDEeNFQbua6D33rUkfycZ4rA1UZB9K5SJtjPrp69qO3p1KNQV+1ULLmWpdNnbAfP6sJf9eBsmTGY0v8Lqko3b1ikm5iZrf4QRZFlpItpnQNk5dtn5wE7PJC5lPD+WC0by4ecRwyQBH/z+hKEcKgv/COdECavSl+qjcJcA26zyg0+2xDQdDr86ilmEwp5pp3Ytk4FDuLccQLOxSXoDwyu9PiV4R/gBGAoX9hlPq0UvncZbz6U77bSDdq6KTTxQTPYjEgTJRkHZSlGEwwEphE4vrjn1eS33zhwa+7QK8LSVqG3MwAAwtJ1QIyeNN/R+5rqVgd/7d7ZwsJXYORyz5dMIfcMzTUCGSh1rvr6oQs093CHv+ouK1FOjA8PMAFEkeiENyKIS6IaB94pA==;
	5:1sh8pPuESNNn2k9jy8+fm15oPYYfcHcL97Z+OLbthDBH1CxXm3vIkxVv7BsXtbQZnZQrI2OmnG1syUdv06zqYLisFO0NHsDgUBIyretemDmLFRx+OD+wJXsJtXVLJ+EqIi41jO0i14965MS+38eqxA==;
	24:q1vshP23HYUbLfVBTROSHpanZi3nWXx94RSQpPjtFH9iIHP/iYlZXeW+HBMlbWTR1fJ+KhhuOKo0fff9J2bhPBpbNVyZuMDANr5Vy8loaVQ=
SpamDiagnosticOutput: 1:99
SpamDiagnosticMetadata: NSPM
X-Microsoft-Exchange-Diagnostics: 1; BN6PR03MB2690;
	7:+Y5qUTdpqurgOluvqL5tDR+h8zc+WewYon0JftUqsszD74IBk2BW8vt3xIcWsclSeCW8oVLPds2bZSvcBtUw5ND3X5VHr6waz1+aie51J++DPFXcA8wbE80asejF8TOD3o061R+Pwm5FzaUm/SKVUL2Xq1ALJAxUqsJ6NbwtNS1b3TvWoiP4alfk5BQIKhS1rA0YKtC/3H6Ad8UkSqb5nj8JY8MrtoSqQ9Eq3WpgfSOxZtd2C4V3dC3xLFl2eLnrCa1j/o81UV8azLj1xD/rIpWGFZd85EWC97WQzeU1AyMhIg8w1oBpTqOcgh29s9Eu7zfbzlV2w+YmFifeSESJPAVub/dz60ZtU8+Efbh9oCzxxB61jb/GVPzznkO18+qY1yIsFAwbL74UdEUMC7J33hbVFhuo23B35lUmq7kEiqbdFc00JX7GsT+cqLuJSMslJXxd0pK4nPIpArpoPlzcFUBJ6/ylyemRjW7u7U6G9FgUnKGclJZ6l7bJznVzYXOQNdjmcz+Xpo50VrG1tegn0A==;
	20:2dREOTY6j1uK0SV+vwi1zowPQbt6PZBACKDb8Enes7Zwxy2UseJG4uZUwfUNj8a/N93TdJOgMaaL1IKhtESFfeglCw309IeAXPvSTXDtJj6Al2MWGsgN/xy90GgHxlWaJfprlbaGCCC//o9iGojh41OozRxECDnkOB6JpHpeM2s=
X-OriginatorOrg: ou.edu
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Feb 2017 19:39:16.3205 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN6PR03MB2690
X-Proofpoint-Virus-Version: vendor=fsecure engine=2.50.10432:, ,
	definitions=2017-02-14_12:, , signatures=0
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
	priorityscore=1501
	malwarescore=0 suspectscore=2 phishscore=0 bulkscore=0 spamscore=0
	clxscore=1011 lowpriorityscore=0 impostorscore=0 adultscore=0
	classifier=spam adjust=0 reason=mlx scancount=1 engine=8.0.1-1612050000
	definitions=main-1702140188
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by
	mx0a-00272701.pphosted.com id v1EJakka000719
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic] [fuzzy]
X-Received-From: 67.231.145.144
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 14 Feb 2017 19:39:28 -0000

Nick,

What is the state of your patch set? I think mine is much smaller if you=20
want to roll it into yours and resubmit. We were told all along to wait=20
until after 2.02, which should to be very soon, so it looks like it's=20
show time!

Steve Kenton


On 02/14/2017 07:12 PM, Andrei Borzenkov wrote:
> 14.02.2017 21:00, Steve Kenton =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>> Support both EFI and NT Disk Signature for passing to kernel as root=3D=
PARTUUID=3D$val
>>
> Yes, I guess we need to add it finally. Unfortunately it is too late fo=
r
> 2.02, but it should go after in release. There were also patches for
> grub-probe and we also need to support it in search to be on par with
> filesystem UUID. May be if you could prepare consolidated patch set it
> would be great.
>
> I apologize that it tool so long. Thank you for not giving up!
>
>> Signed-off-by: Steve Kenton <skenton@ou.edu>
>> ---
>> It's been six months so I thought I'd resend this so it does not get l=
ost
>> in case I get hit by a meteor or something before the next release
>>
>>   grub-core/commands/probe.c | 53 ++++++++++++++++++++++++++++++++++++=
++++++++++
>>   1 file changed, 53 insertions(+)
>>
>> diff --git a/grub-core/commands/probe.c b/grub-core/commands/probe.c
>> index cf2793e..3afc8b8 100644
>> --- a/grub-core/commands/probe.c
>> +++ b/grub-core/commands/probe.c
> Please also add patch for manual.
>
>> @@ -45,6 +45,7 @@ static const struct grub_arg_option options[] =3D
>>       {"fs",		'f', 0, N_("Determine filesystem type."), 0, 0},
>>       {"fs-uuid",		'u', 0, N_("Determine filesystem UUID."), 0, 0},
>>       {"label",		'l', 0, N_("Determine filesystem label."), 0, 0},
>> +    {"partuuid",	'g', 0, N_("Determine partition GUID/UUID."), 0, 0},=
 /* GUID but Linux kernel calls it "PARTUUID" */
>>       {0, 0, 0, 0, 0, 0}
>>     };
>>  =20
>> @@ -154,6 +155,58 @@ grub_cmd_probe (grub_extcmd_context_t ctxt, int a=
rgc, char **args)
>>         grub_device_close (dev);
>>         return GRUB_ERR_NONE;
>>       }
>> +  if (state[6].set)
>> +    {
>> +      char *partuuid =3D NULL; /* NULL to silence a spurious GCC warn=
ing */
>> +      grub_uint8_t diskbuf[16];
>> +      if (dev->disk && dev->disk->partition)
>> +	{
>> +	  grub_partition_t p =3D dev->disk->partition;
>> +	  if (!grub_strcmp (p->partmap->name, "msdos"))
>> +	    {
>> +	      const int diskid_offset =3D 440; /* location in MBR */
>> +	      dev->disk->partition =3D p->parent;
>> +	      /* little-endian 4-byte NT disk signature */
>> +	      err =3D grub_disk_read (dev->disk, 0, diskid_offset, 4, diskbu=
f);
>> +	      dev->disk->partition =3D p;
>> +	      if (err)
>> +	        return grub_errno;
>> +	      partuuid =3D grub_xasprintf ("%02x%02x%02x%02x-%02x",
>> +					 diskbuf[3], diskbuf[2], diskbuf[1], diskbuf[0],
>> +					 p->number + 1); /* one based partition number */
>> +	    }
>> +	  else if (!grub_strcmp (p->partmap->name, "gpt"))
>> +	    {
>> +	      const int guid_offset =3D 16; /* location in entry */
>> +	      dev->disk->partition =3D p->parent;
>> +	      /* little-endian 16-byte EFI partition GUID */
>> +	      err =3D grub_disk_read (dev->disk, p->offset, p->index + guid_=
offset, 16, diskbuf);
>> +	      dev->disk->partition =3D p;
>> +	      if (err)
>> +	        return grub_errno;
>> +	      partuuid =3D grub_xasprintf ("%02x%02x%02x%02x-%02x%02x-%02x%0=
2x-%02x%02x-%02x%02x%02x%02x%02x%02x",
>> +					 diskbuf[3], diskbuf[2], diskbuf[1], diskbuf[0],
>> +					 diskbuf[5], diskbuf[4],
>> +					 diskbuf[7], diskbuf[6],
>> +					 diskbuf[8], diskbuf[9],
>> +					 diskbuf[10], diskbuf[11], diskbuf[12], diskbuf[13], diskbuf[14]=
, diskbuf[15]);
>> +	    }
>> +	  else
>> +	    return grub_error (GRUB_ERR_NOT_IMPLEMENTED_YET,
>> +			       N_("partition map %s does not support partition UUIDs"),
>> +			       dev->disk->partition->partmap->name);
>> +	}
>> +      else
>> +	partuuid =3D grub_strdup (""); /* a freeable empty string */
>> +
>> +      if (state[0].set)
>> +	grub_env_set (state[0].arg, partuuid);
>> +      else
>> +	grub_printf ("%s", partuuid);
>> +      grub_free (partuuid);
>> +      grub_device_close (dev);
>> +      return GRUB_ERR_NONE;
>> +    }
>>     grub_device_close (dev);
>>     return grub_error (GRUB_ERR_BAD_ARGUMENT, "unrecognised target");
>>   }
>>


