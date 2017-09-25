Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dwgi7-0005vO-0L
	for mharc-grub-devel@gnu.org; Mon, 25 Sep 2017 23:39:03 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:33587)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <intermediadc@hotmail.com>) id 1dwV6V-0006pT-Sq
	for grub-devel@gnu.org; Mon, 25 Sep 2017 11:15:31 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <intermediadc@hotmail.com>) id 1dwV6N-00062D-0W
	for grub-devel@gnu.org; Mon, 25 Sep 2017 11:15:22 -0400
Received: from mail-oln040092069086.outbound.protection.outlook.com
	([40.92.69.86]:17390
	helo=EUR02-VE1-obe.outbound.protection.outlook.com)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <intermediadc@hotmail.com>)
	id 1dwV6M-00060U-JS
	for grub-devel@gnu.org; Mon, 25 Sep 2017 11:15:18 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
	s=selector1; h=From:Date:Subject:Message-ID:Content-Type:MIME-Version; 
	bh=7hJgPDa5AqzYtyautCd+McOnwaFypyknDHwyPbructY=;
	b=dQ2tVhknKssGQOYD3kAM/dY6M9pfSXin/twKykzF90z0yCDGWT2/3w2rZyY8e/Ja3S90w+cd3+HXa4zbgF0lCmqzN2BWgijwOgYah+5Cu4wOPFu0f2YhvtvnXXYe3ijiYlMHw8Tj3FQDz0ufGhY1hz53+MvXEzPdUHKLWtMskux9UoPfnNQ6+QdFHCN+85x4tPACCRZioBMTaZlvsDiyEXAXZwiYKpc66l0Orsh7RG6RY53GIM8QdiHNsDdUBGOLRLmrgoXd4zS+YwpmJitelfpVIDLeqCAQLc4hElPbR2HaUSASJt9S9aM+3UgdHt9pnq2bbhJco9H8bOP4gGwvow==
Received: from HE1EUR02FT045.eop-EUR02.prod.protection.outlook.com
	(10.152.10.54) by HE1EUR02HT073.eop-EUR02.prod.protection.outlook.com
	(10.152.11.148) with Microsoft SMTP Server (version=TLS1_2,
	cipher=TLS_ECDHE_RSA_WITH_AES_256_CBC_SHA384_P384) id 15.20.56.11;
	Mon, 25 Sep 2017 15:15:16 +0000
Received: from AM5P194MB0132.EURP194.PROD.OUTLOOK.COM (10.152.10.54) by
	HE1EUR02FT045.mail.protection.outlook.com (10.152.11.238) with
	Microsoft SMTP Server (version=TLS1_2,
	cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA256_P256) id
	15.20.56.11 via Frontend Transport; Mon, 25 Sep 2017 15:15:16 +0000
Received: from AM5P194MB0132.EURP194.PROD.OUTLOOK.COM
	([fe80::892b:d6fd:213a:9ee2]) by AM5P194MB0132.EURP194.PROD.OUTLOOK.COM
	([fe80::892b:d6fd:213a:9ee2%18]) with mapi id 15.20.0077.011;
	Mon, 25 Sep 2017 15:15:15 +0000
From: luigi burdo <intermediadc@hotmail.com>
To: Lennart Sorensen <lsorense@csclub.uwaterloo.ca>, Frank Scheiner
	<frank.scheiner@web.de>
CC: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>, "Daniel Kahn
	Gillmor" <dkg@fifthhorseman.net>, Mathieu Malaterre <malat@debian.org>, 
	"Milan Kupcevic" <milan@physics.harvard.edu>,
	"debian-powerpc@lists.debian.org" <debian-powerpc@lists.debian.org>,
	"grub-devel@gnu.org" <grub-devel@gnu.org>, "matorola@gmail.com"
	<matorola@gmail.com>
Subject: Re: debian-installer: please default to grub-ieee1275 on powerpc
	instead of yaboot
Thread-Topic: debian-installer: please default to grub-ieee1275 on powerpc
	instead of yaboot
Thread-Index: AQHTMtRLZaO5NDPHU0+1r8GIbKmscaK/SpSAgAActICAAB+6AIAACh8AgAA8KYCAApsmAIADTLEAgAADcl8=
Date: Mon, 25 Sep 2017 15:15:15 +0000
Message-ID: <AM5P194MB0132B9132558E644E9C7ACC0C87A0@AM5P194MB0132.EURP194.PROD.OUTLOOK.COM>
References: <0d352447-65f2-c54f-271d-25ed339f6011@physik.fu-berlin.de>
	<28fb6bdb-b429-3cc0-de2a-150861e43ccd@web.de>
	<20170921143237.ukfdr57u5ypxixtq@csclub.uwaterloo.ca>
	<75c02437-dba0-8a99-e1dd-d2409fea9caa@physik.fu-berlin.de>
	<20170921170224.2zzguz5o2ktcz4u5@csclub.uwaterloo.ca>
	<462ce670-a0df-279d-5db1-eee75feca2da@physik.fu-berlin.de>
	<d83c7c80-8936-f512-eaed-aed9f74fbb2b@web.de>,
	<20170925144848.5m727j5wbtqymafi@csclub.uwaterloo.ca>
In-Reply-To: <20170925144848.5m727j5wbtqymafi@csclub.uwaterloo.ca>
Accept-Language: it-IT, en-US
Content-Language: it-IT
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: physik.fu-berlin.de; dkim=none (message not signed)
	header.d=none;physik.fu-berlin.de; dmarc=none action=none
	header.from=hotmail.com;
x-incomingtopheadermarker: OriginalChecksum:5F5FFFDF16DD77C31CD8F544A9191B1396DAF3FAFC86C3792D510257AB9AA2EB;
	UpperCasedChecksum:162E9BBD92D47584BA3BF73745E4447C74983BD332FEDACCEA31BE9773AB0727;
	SizeAsReceived:7944; Count:47
x-ms-exchange-messagesentrepresentingtype: 1
x-tmn: [3vVXYWx6wJuIKBi5WP8ncYmKpW5lUaT7]
x-ms-publictraffictype: Email
x-microsoft-exchange-diagnostics: 1; HE1EUR02HT073;
	6:uVbdvy9RFZ6c4zxypwNlV8KxDylhXGxUByMnszXRETZJ6AfzFveIiTQLsuL8wdJnxn9t78Rjmgme+YtFnxbk7VuCoayrUSaPlg8NHxvmQOCBAQpb0zUXhCPr2OELfWrrNU9UFkfNB2izQ9NvU2QsH+z2km1Riv9cmQbEepgoVGv3wzjQwManY7patIMzkMCkg2bTA0mqVUhBXB1M0GjLIFQ0+tLhYnWm5CWk2vLe2VsdTc8tW+LMgbdirDAyvSDMah1y8P5Ryp2uOFNpyCXvZLljRKldwGWj2+duDVIEo4fRyvPwCkKSQ7Ajl1MqfxlzZt07BF3Ubm33yqPEOiqNEw==;
	5:HusaGz9jFUi9kAHk0L25VKgtTHQ4HTOEy5teprIglQa0cUuzqzoDSn+dBxNnC5/csUtnMHrgNwJhKhrE6n4twFqN+UvH6f0mnpwZKgpZFWiAz0dcwGELzw2keTeqQp8h2kMSwlW4zPFjrS5yHPwN7A==;
	24:2cXAYICf4ixLs44jxqavE7VhOP94WWNaaz65TVFjJLpuIUFhyphYPb0EOQ4XLsLZ58/p3qkxA9nI6yf46yjDhLDGYRF54p3S0Ps2B6628bQ=;
	7:wNCBDOADGCWBSVh45MSXXKJVf847ohuy8Pvl/ceZ7AsexfE0gnY4OZI44zz8g/TxqFrNP9ligidqj3qGooswvGuei5Y4YI5QyMcHd6Oc8li2EXWC4cZM8hG49kgY+hcB16w6xbv8rJ5T1O9trjRYih+sB2uNXGVUMfAvxng5eyvB2Y2ban4s9RP+pqqRjlGLayigf9LTDDBK/P0PJ5BUdZ7fTaJRMEne8IYOVBsrhro=
x-incomingheadercount: 47
x-eopattributedmessage: 0
x-ms-office365-filtering-correlation-id: 027bb582-c7ce-4dea-cf03-08d5042839b6
x-microsoft-antispam: UriScan:; BCL:0; PCL:0;
	RULEID:(22001)(201702061074)(5061506573)(5061507331)(1603103135)(2017031320274)(2017031324274)(2017031323274)(2017031322404)(1601125374)(1603101448)(1701031045);
	SRVR:HE1EUR02HT073; 
x-ms-traffictypediagnostic: HE1EUR02HT073:
x-exchange-antispam-report-test: UriScan:;
x-exchange-antispam-report-cfa-test: BCL:0; PCL:0;
	RULEID:(100000700101)(100105000095)(100000701101)(100105300095)(100000702101)(100105100095)(444000031);
	SRVR:HE1EUR02HT073; BCL:0; PCL:0;
	RULEID:(100000800101)(100110000095)(100000801101)(100110300095)(100000802101)(100110100095)(100000803101)(100110400095)(100000804101)(100110200095)(100000805101)(100110500095);
	SRVR:HE1EUR02HT073; 
x-forefront-prvs: 04410E544A
x-forefront-antispam-report: SFV:NSPM; SFS:(7070007)(98901004); DIR:OUT;
	SFP:1901; SCL:1; SRVR:HE1EUR02HT073;
	H:AM5P194MB0132.EURP194.PROD.OUTLOOK.COM; FPR:; SPF:None; LANG:;
spamdiagnosticoutput: 1:99
spamdiagnosticmetadata: NSPM
Content-Type: multipart/alternative;
	boundary="_000_AM5P194MB0132B9132558E644E9C7ACC0C87A0AM5P194MB0132EURP_"
MIME-Version: 1.0
X-OriginatorOrg: hotmail.com
X-MS-Exchange-CrossTenant-originalarrivaltime: 25 Sep 2017 15:15:15.5496 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Internet
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-Transport-CrossTenantHeadersStamped: HE1EUR02HT073
X-detected-operating-system: by eggs.gnu.org: Windows 7 or 8 [fuzzy]
X-Received-From: 40.92.69.86
X-Mailman-Approved-At: Mon, 25 Sep 2017 23:39:01 -0400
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
X-List-Received-Date: Mon, 25 Sep 2017 15:15:31 -0000

--_000_AM5P194MB0132B9132558E644E9C7ACC0C87A0AM5P194MB0132EURP_
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable

I had in past issue with grub on opensuse, i have a G5 970MP.

Adrian make a great present to us, making us have again debian working on B=
E .

please do not made again it not usable on our hardware choosing grub.


Luigi


--_000_AM5P194MB0132B9132558E644E9C7ACC0C87A0AM5P194MB0132EURP_
Content-Type: text/html; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable

<html>
<head>
<meta http-equiv=3D"Content-Type" content=3D"text/html; charset=3Diso-8859-=
1">
<style type=3D"text/css" style=3D"display:none;"><!-- P {margin-top:0;margi=
n-bottom:0;} --></style>
</head>
<body dir=3D"ltr">
<div id=3D"divtagdefaultwrapper" dir=3D"ltr" style=3D"font-size: 12pt; colo=
r: rgb(0, 0, 0); font-family: Calibri, Helvetica, sans-serif, EmojiFont, &q=
uot;Apple Color Emoji&quot;, &quot;Segoe UI Emoji&quot;, NotoColorEmoji, &q=
uot;Segoe UI Symbol&quot;, &quot;Android Emoji&quot;, EmojiSymbols;">
<p>I had in past&nbsp;issue with grub on opensuse, i have a G5 970MP.</p>
<p>Adrian make a great present to us,&nbsp;making us have again debian work=
ing on BE .</p>
<p>please do not made again it not usable on our hardware choosing grub.</p=
>
<p><br>
</p>
<p>Luigi&nbsp;</p>
<p><br>
</p>
<div style=3D"color:rgb(0,0,0)"></div>
</div>
</body>
</html>

--_000_AM5P194MB0132B9132558E644E9C7ACC0C87A0AM5P194MB0132EURP_--

