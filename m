Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fzoe8-0001VM-DJ
	for mharc-grub-devel@gnu.org; Tue, 11 Sep 2018 15:48:24 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:49373)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <prvs=27929e7f43=terrelln@fb.com>) id 1fzoe6-0001NX-1G
	for grub-devel@gnu.org; Tue, 11 Sep 2018 15:48:22 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <prvs=27929e7f43=terrelln@fb.com>) id 1fzoe1-0008EY-0I
	for grub-devel@gnu.org; Tue, 11 Sep 2018 15:48:22 -0400
Received: from mx0b-00082601.pphosted.com ([67.231.153.30]:53536)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <prvs=27929e7f43=terrelln@fb.com>)
	id 1fzoe0-0008Dv-MV
	for grub-devel@gnu.org; Tue, 11 Sep 2018 15:48:16 -0400
Received: from pps.filterd (m0148460.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.16.0.22/8.16.0.22) with SMTP id
	w8BJiBoC031550; Tue, 11 Sep 2018 12:48:14 -0700
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fb.com;
	h=from : to : cc : subject
	: date : message-id : references : in-reply-to : content-type :
	content-id
	: content-transfer-encoding : mime-version; s=facebook;
	bh=jjaad0JheSktK0v26xRhxlfoW5VcG1QIdcoH53ncUiE=;
	b=bQAAQFlZzbPKf+E2Eu6RkDrXsEvxoqJJOyrIqi5wWOdFcze7+DtiIAb7rp/KOKLLUP7l
	TixHAaNrf/CKJM5ZL6TdJY3GwdB9QHgzvzUBapAHrqxj0YCXaob9G53yoKXU4ffqJI5H
	21bPptBzAAmjWcDszKTYRsTdx3abSCqeiz4= 
Received: from maileast.thefacebook.com ([199.201.65.23])
	by mx0a-00082601.pphosted.com with ESMTP id 2mejnvgamf-1
	(version=TLSv1 cipher=ECDHE-RSA-AES256-SHA bits=256 verify=NOT);
	Tue, 11 Sep 2018 12:48:14 -0700
Received: from NAM01-SN1-obe.outbound.protection.outlook.com (192.168.183.28)
	by o365-in.thefacebook.com (192.168.177.28) with Microsoft SMTP
	Server (TLS) id 14.3.361.1; Tue, 11 Sep 2018 15:48:12 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fb.onmicrosoft.com;
	s=selector1-fb-com;
	h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
	bh=jjaad0JheSktK0v26xRhxlfoW5VcG1QIdcoH53ncUiE=;
	b=A4WcvV8kl6GfWmY4MOk1SCGxDW/Q4bNSf7obrh/JTJp9zc2vNJfw/TLB7xbr7eHUZDtzbKM8+VhqKjkMpu0oyWzw0S6SvKR3yyaQosGgmMnxagMjoaopFfTYWszV+lY7+tO6HLgOt4hVH+FMr+6D/QUXGx2k9FuYZVG6097g57Q=
Received: from MW2PR1501MB1993.namprd15.prod.outlook.com (52.132.149.157) by
	MW2PR1501MB2170.namprd15.prod.outlook.com (52.132.150.154) with
	Microsoft SMTP Server (version=TLS1_2,
	cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
	15.20.1122.15; Tue, 11 Sep 2018 19:48:09 +0000
Received: from MW2PR1501MB1993.namprd15.prod.outlook.com
	([fe80::ac86:3eac:7d84:e2e7]) by
	MW2PR1501MB1993.namprd15.prod.outlook.com
	([fe80::ac86:3eac:7d84:e2e7%2]) with mapi id 15.20.1122.019;
	Tue, 11 Sep 2018 19:48:09 +0000
From: Nick Terrell <terrelln@fb.com>
To: David Sterba <dsterba@suse.cz>
CC: Kernel Team <Kernel-team@fb.com>, "linux-btrfs@vger.kernel.org"
	<linux-btrfs@vger.kernel.org>, "grub-devel@gnu.org" <grub-devel@gnu.org>
Subject: Re: [PATCH 0/3] btrfs: Add zstd support to btrfs
Thread-Topic: [PATCH 0/3] btrfs: Add zstd support to btrfs
Thread-Index: AQHUPm+16hgMWVOpwkKjdq2Ao934qaTq9iQAgACdtgA=
Date: Tue, 11 Sep 2018 19:48:09 +0000
Message-ID: <527ACA61-023A-4AD3-A5E3-8A07F2347E81@fb.com>
References: <20180828013654.1627080-1-terrelln@fb.com>
	<20180911102340.GD24025@twin.jikos.cz>
In-Reply-To: <20180911102340.GD24025@twin.jikos.cz>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-originating-ip: [2620:10d:c090:200::6:50b4]
x-ms-publictraffictype: Email
x-microsoft-exchange-diagnostics: 1; MW2PR1501MB2170;
	20:fcj5GnBr6q3+QIWpUfSl0x4k1y8ugMY9XCzV8AyHiOEx7k70uwFJQfNhqMjQahWk5CRqw1lzVxv3zzdDQyPOVqjYG3TWXsi6Y8MqqOJyL+9/XJBfTuzJHOSY0JoXt5057urNP41QULavmVGV8MA6rRFv+GYDJ3cHDHl4bc4S8bU=
x-ms-exchange-antispam-srfa-diagnostics: SOS;
x-ms-office365-filtering-correlation-id: 0dee0d78-7fba-408f-bd84-08d6181f8069
x-microsoft-antispam: BCL:0; PCL:0;
	RULEID:(7020095)(4652040)(8989137)(4534165)(4627221)(201703031133081)(201702281549075)(8990107)(5600074)(711020)(2017052603328)(7153060)(7193020);
	SRVR:MW2PR1501MB2170; 
x-ms-traffictypediagnostic: MW2PR1501MB2170:
x-microsoft-antispam-prvs: <MW2PR1501MB2170CD0E9A9DB782CAC177D2AB040@MW2PR1501MB2170.namprd15.prod.outlook.com>
x-exchange-antispam-report-test: UriScan:(9452136761055)(788757137089);
x-ms-exchange-senderadcheck: 1
x-exchange-antispam-report-cfa-test: BCL:0; PCL:0;
	RULEID:(8211001083)(6040522)(2401047)(5005006)(8121501046)(823301075)(3002001)(93006095)(93001095)(3231311)(11241501184)(944501410)(52105095)(10201501046)(149027)(150027)(6041310)(201703131423095)(201702281528075)(20161123555045)(201703061421075)(201703061406153)(20161123558120)(20161123560045)(20161123564045)(20161123562045)(201708071742011)(7699050);
	SRVR:MW2PR1501MB2170; BCL:0; PCL:0; RULEID:;
	SRVR:MW2PR1501MB2170; 
x-forefront-prvs: 0792DBEAD0
x-forefront-antispam-report: SFV:NSPM;
	SFS:(10019020)(396003)(346002)(366004)(136003)(376002)(39860400002)(189003)(199004)(53754006)(316002)(305945005)(14454004)(97736004)(446003)(68736007)(478600001)(256004)(106356001)(6436002)(6116002)(105586002)(53936002)(7736002)(54906003)(6512007)(81156014)(81166006)(4326008)(6246003)(102836004)(8936002)(36756003)(25786009)(86362001)(46003)(186003)(33656002)(5660300001)(476003)(82746002)(6506007)(83716003)(53546011)(2906002)(2900100001)(8676002)(229853002)(486006)(5250100002)(6486002)(2616005)(11346002)(76176011)(6916009)(99286004)(17423001);
	DIR:OUT; SFP:1102; SCL:1; SRVR:MW2PR1501MB2170;
	H:MW2PR1501MB1993.namprd15.prod.outlook.com; FPR:; SPF:None;
	LANG:en; PTR:InfoNoRecords; MX:1; A:1; 
received-spf: None (protection.outlook.com: fb.com does not designate
	permitted sender hosts)
x-microsoft-antispam-message-info: +4MKpIMI3kM44rKxV/bViuls0BOSIOvJll38YGaEq7Eb0nqvCIxbdgSCUpsQEXvHsGeSXoSfXIt9c+nxaCiFEkEW11cw3gZq6OUcOJMcPPRyueddGVUmpvuun/ODy4lhmHlcVHMFZKuoF1nodsUlEkQSwYBflc4wPojuPXlaGlkzAnJ3pYyE19T1VVjNk2gOIddBfft/ouDgol8EZRicH32ghUcPw/5VuTKWZIYE5AtwkvTuF3SXJj2/SCAPoBTW/+P4OqPkTniCAfPjDXvArCH3N/O1zibo9jBJJ82MPiaAgWBw9uPn5B7Ep7YbzxVw0kZoq9z0kqWLvVumpitR8xfvaLUIoYu46imZ3+t1Qws=
spamdiagnosticoutput: 1:99
spamdiagnosticmetadata: NSPM
Content-Type: text/plain; charset="us-ascii"
Content-ID: <ADC4A0B62418CC4F976006E2126BB6D3@namprd15.prod.outlook.com>
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-MS-Exchange-CrossTenant-Network-Message-Id: 0dee0d78-7fba-408f-bd84-08d6181f8069
X-MS-Exchange-CrossTenant-originalarrivaltime: 11 Sep 2018 19:48:09.5720 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 8ae927fe-1255-47a7-a2af-5f3a069daaa2
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW2PR1501MB2170
X-OriginatorOrg: fb.com
X-Proofpoint-Virus-Version: vendor=fsecure engine=2.50.10434:, ,
	definitions=2018-09-11_10:, , signatures=0
X-Proofpoint-Spam-Reason: safe
X-FB-Internal: Safe
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic] [fuzzy]
X-Received-From: 67.231.153.30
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
X-List-Received-Date: Tue, 11 Sep 2018 19:48:22 -0000



> On Sep 11, 2018, at 3:23 AM, David Sterba <dsterba@suse.cz> wrote:
>=20
> On Mon, Aug 27, 2018 at 06:36:51PM -0700, Nick Terrell wrote:
>> Hi all,
>>=20
>> This patch set imports the upstream kernel zstd library, patches it to w=
ork
>> in grub, adds zstd support to the btrfs module, and adds a test case. I'=
ve
>> separated the importing and patching of the upstream kernel zstd library
>> for ease of review.
>>=20
>> Thanks to David Sterba for starting this project! I started my patch fro=
m
>> where he left off.
>=20
> The first patch did not make it to vger.kernel.org mailinglist, which
> suggests that it's big, and possibly too big for merging. I did only a
> prototype to make it work, I'm afraid the patch won't be accepted.

Hmm. We need to import zstd into grub to use it, so we will need a large
patch somewhere in the stack.

The first patch is a copy as-is from the linux kernel, and the second appli=
es
all the patches I need on top of it. I kept it that way for ease of review,=
 so we
don't lose the handful of lines changed in the sea of additions.

Could we skip the first patch and replace it with a set of cp instructions =
to follow
for the baseline zstd files? Or is there another way to go about this? I'd =
really
appreciate any advice here.

> Your follow patches clean it up and IMHO go in the right direction, but
> I think this needs to be done from the beginning.

Thanks,
Nick


