Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1g3QWU-0004su-Un
	for mharc-grub-devel@gnu.org; Fri, 21 Sep 2018 14:51:26 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:49209)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <prvs=2802111b79=terrelln@fb.com>) id 1g3QWQ-0004rr-BZ
	for grub-devel@gnu.org; Fri, 21 Sep 2018 14:51:25 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <prvs=2802111b79=terrelln@fb.com>) id 1g3QTZ-0001o4-N1
	for grub-devel@gnu.org; Fri, 21 Sep 2018 14:48:28 -0400
Received: from mx0a-00082601.pphosted.com ([67.231.145.42]:50940)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <prvs=2802111b79=terrelln@fb.com>)
	id 1g3QTZ-0001kc-Bc
	for grub-devel@gnu.org; Fri, 21 Sep 2018 14:48:25 -0400
Received: from pps.filterd (m0044010.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.16.0.22/8.16.0.22) with SMTP id
	w8LIeblC031081; Fri, 21 Sep 2018 11:48:23 -0700
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fb.com;
	h=from : to : cc : subject
	: date : message-id : references : in-reply-to : content-type :
	content-id
	: content-transfer-encoding : mime-version; s=facebook;
	bh=CPidfLElIwWKN6DQhJfZceZ89qEn8HtwhORTqcOU0ic=;
	b=hHgVpUJF82VVgdKcpz/woZxDqBYbJvNXcuXdw3HiVDTlqfq9dqn2CEN7lZn1DqEbtsAi
	w/jRLekvmjYs/56pvcPBdpfwODUs6uFx9xTDd9oA0VWwhESn6bAE65BS5cReyEdAdLXt
	//WOIDTMWie/7+1W1H2tZIFGHTW3YehMqAU= 
Received: from mail.thefacebook.com ([199.201.64.23])
	by mx0a-00082601.pphosted.com with ESMTP id 2mn3pagh1r-4
	(version=TLSv1 cipher=ECDHE-RSA-AES256-SHA bits=256 verify=NOT);
	Fri, 21 Sep 2018 11:48:23 -0700
Received: from NAM03-CO1-obe.outbound.protection.outlook.com (192.168.54.28)
	by o365-in.thefacebook.com (192.168.16.13) with Microsoft SMTP Server
	(TLS) id 14.3.361.1; Fri, 21 Sep 2018 11:48:22 -0700
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fb.onmicrosoft.com;
	s=selector1-fb-com;
	h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
	bh=CPidfLElIwWKN6DQhJfZceZ89qEn8HtwhORTqcOU0ic=;
	b=OnawT47qZG3GNIjk8+6Cpoz8acaBwCdccGcJSWDn/A8+nIps98gr5XskfCCZC9q/vKYCZjDCwXjctnZ9gv5OilNamN8O6GbdkpPPJGplpoNdU3d4yGnV22mFpPUTxH0B72Yw3fFjUu7uKgGGX0glrM/2+axYi9uvy0CGmr1idbY=
Received: from MW2PR1501MB1993.namprd15.prod.outlook.com (52.132.149.157) by
	MW2PR1501MB2155.namprd15.prod.outlook.com (52.132.150.151) with
	Microsoft SMTP Server (version=TLS1_2,
	cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
	15.20.1143.17; Fri, 21 Sep 2018 18:48:16 +0000
Received: from MW2PR1501MB1993.namprd15.prod.outlook.com
	([fe80::ac86:3eac:7d84:e2e7]) by
	MW2PR1501MB1993.namprd15.prod.outlook.com
	([fe80::ac86:3eac:7d84:e2e7%3]) with mapi id 15.20.1143.019;
	Fri, 21 Sep 2018 18:48:16 +0000
From: Nick Terrell <terrelln@fb.com>
To: Daniel Kiper <dkiper@net-space.pl>
CC: "grub-devel@gnu.org" <grub-devel@gnu.org>, Kernel Team
	<Kernel-team@fb.com>, David Sterba <dsterba@suse.cz>,
	"linux-btrfs@vger.kernel.org" <linux-btrfs@vger.kernel.org>
Subject: Re: [PATCH 1/3] btrfs: Import kernel zstd
Thread-Topic: [PATCH 1/3] btrfs: Import kernel zstd
Thread-Index: AQHUPm/NslXqIthjDU6ICEEHv5LaEqT7L92AgAAKkoA=
Date: Fri, 21 Sep 2018 18:48:16 +0000
Message-ID: <7130ADBC-A7B0-4685-988D-A69DFDEBFFDC@fb.com>
References: <20180828013654.1627080-1-terrelln@fb.com>
	<20180828013654.1627080-2-terrelln@fb.com>
	<20180921181025.GB29978@router-fw-old.i.net-space.pl>
In-Reply-To: <20180921181025.GB29978@router-fw-old.i.net-space.pl>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-originating-ip: [2620:10d:c090:200::5:d9a5]
x-ms-publictraffictype: Email
x-microsoft-exchange-diagnostics: 1; MW2PR1501MB2155;
	20:FIa+YnQgc0iYraJIBwFAOuJJkqqHA9+gHxmtNVgJHrSbm4QdXgug24d+th1w/xa4EVVJFUyXDHCG5yBkWUwfJJVGa+EDXAtpcTj5myVXH7faXmP+ZWWbFycTFTnk2lg1RYZMjBxRjumXDtNCPVWiYT6SvKFu7bpxqyjmfDJOKfM=
x-ms-exchange-antispam-srfa-diagnostics: SOS;
x-ms-office365-filtering-correlation-id: 355e3ec2-cce2-4c27-d7d6-08d61ff2cac2
x-microsoft-antispam: BCL:0; PCL:0;
	RULEID:(7020095)(4652040)(8989299)(4534165)(4627221)(201703031133081)(201702281549075)(8990200)(5600074)(711020)(2017052603328)(7153060)(7193020);
	SRVR:MW2PR1501MB2155; 
x-ms-traffictypediagnostic: MW2PR1501MB2155:
x-microsoft-antispam-prvs: <MW2PR1501MB2155E12B23E0003D81D435ADAB120@MW2PR1501MB2155.namprd15.prod.outlook.com>
x-exchange-antispam-report-test: UriScan:(166708455590820)(81227570615382);
x-ms-exchange-senderadcheck: 1
x-exchange-antispam-report-cfa-test: BCL:0; PCL:0;
	RULEID:(8211001083)(6040522)(2401047)(8121501046)(5005006)(823301075)(10201501046)(93006095)(93001095)(3231355)(11241501184)(944501410)(52105095)(3002001)(149027)(150027)(6041310)(20161123558120)(20161123562045)(201703131423095)(201702281528075)(20161123555045)(201703061421075)(201703061406153)(20161123564045)(20161123560045)(201708071742011)(7699051);
	SRVR:MW2PR1501MB2155; BCL:0; PCL:0; RULEID:;
	SRVR:MW2PR1501MB2155; 
x-forefront-prvs: 0802ADD973
x-forefront-antispam-report: SFV:NSPM;
	SFS:(10019020)(346002)(136003)(396003)(376002)(366004)(39860400002)(189003)(199004)(51914003)(476003)(8676002)(97736004)(6436002)(76176011)(53936002)(36756003)(4326008)(6916009)(25786009)(81156014)(33656002)(6512007)(486006)(6246003)(8936002)(305945005)(6116002)(6306002)(7736002)(2900100001)(11346002)(54906003)(316002)(2906002)(81166006)(14454004)(6486002)(478600001)(256004)(446003)(186003)(68736007)(82746002)(229853002)(86362001)(99286004)(6506007)(106356001)(71200400001)(53546011)(46003)(102836004)(5660300001)(2616005)(105586002)(71190400001)(5250100002)(83716004);
	DIR:OUT; SFP:1102; SCL:1; SRVR:MW2PR1501MB2155;
	H:MW2PR1501MB1993.namprd15.prod.outlook.com; FPR:; SPF:None;
	LANG:en; PTR:InfoNoRecords; MX:1; A:1; 
received-spf: None (protection.outlook.com: fb.com does not designate
	permitted sender hosts)
x-microsoft-antispam-message-info: NXhF527GdNsMixi+7T6a2ff6e6W2+ngWMc13TWVOUti2uKAgGC2it4gRWyHAt9k0XcdfgFoBhGlsSspIAp5h6UMcsRh8lmLZ9CXrGdTQnuUjrSTR8J6QM6xxvRjTqS6bM1M76E+pdQ/f1qgFYsIg8CBz6eyC+XjmzY4dZt0c8OuzkieBwDQplawn4XCaTd9gm2fOkOXYVFLIgKlfDGtymv71dq4LOGubg09moEcEV7bbsxzdqGspHuku55vBzv3siPHUE+OurfBtuMj3hPDhLB0XbqzDbewQzgCy2ZUE8gSOnP2XjWYckkFzgQ16c3AOxFIJD9SCnOX2lGSj00UtSDeAzbhBUx75yBWHqs37B50=
spamdiagnosticoutput: 1:99
spamdiagnosticmetadata: NSPM
Content-Type: text/plain; charset="us-ascii"
Content-ID: <3DACD54589DBD147B5DD6DC613C98D0D@namprd15.prod.outlook.com>
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-MS-Exchange-CrossTenant-Network-Message-Id: 355e3ec2-cce2-4c27-d7d6-08d61ff2cac2
X-MS-Exchange-CrossTenant-originalarrivaltime: 21 Sep 2018 18:48:16.1695 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 8ae927fe-1255-47a7-a2af-5f3a069daaa2
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW2PR1501MB2155
X-OriginatorOrg: fb.com
X-Proofpoint-Virus-Version: vendor=fsecure engine=2.50.10434:, ,
	definitions=2018-09-21_07:, , signatures=0
X-Proofpoint-Spam-Reason: safe
X-FB-Internal: Safe
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic] [fuzzy]
X-Received-From: 67.231.145.42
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
X-List-Received-Date: Fri, 21 Sep 2018 18:51:25 -0000



> On Sep 21, 2018, at 11:10 AM, Daniel Kiper <dkiper@net-space.pl> wrote:
>=20
> On Mon, Aug 27, 2018 at 06:36:52PM -0700, Nick Terrell wrote:
>> Import xxhash and zstd from the upstream kernel as-is. This will not
>> compile. The next patch in the series contains all the changes needed to
>> make zstd compile in grub. Only the files needed for decompression are
>> imported from zstd.
>>=20
>> The files are copied from these locations:
>> include/linux/{xxhash,zstd}.h
>> lib/xxhash.c
>> lib/zstd/
>=20
> First of all, may I ask you to import zstd from original repository
> (https://github.com/facebook/zstd) instead of Linux kernel?

Sure, I'll rework the patch set to use upstream zstd, and incorporate
your comments.

I'll upstream any changes we need to reduce the noise when importing,
like changing "byte" to "value" because of a typedef of the same name.

Thanks for the review,
Nick

