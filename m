Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1iWspV-0002BG-Fc
	for mharc-grub-devel@gnu.org; Mon, 18 Nov 2019 21:01:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:37699)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <mtottenh@akamai.com>) id 1iWspS-0002B9-LQ
 for grub-devel@gnu.org; Mon, 18 Nov 2019 21:01:19 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <mtottenh@akamai.com>) id 1iWspQ-0003Qq-Ls
 for grub-devel@gnu.org; Mon, 18 Nov 2019 21:01:17 -0500
Received: from mx0b-00190b01.pphosted.com ([2620:100:9005:57f::1]:46178)
 by eggs.gnu.org with esmtp (Exim 4.71)
 (envelope-from <mtottenh@akamai.com>) id 1iWspQ-0003Q7-DC
 for grub-devel@gnu.org; Mon, 18 Nov 2019 21:01:16 -0500
Received: from pps.filterd (m0122331.ppops.net [127.0.0.1])
 by mx0b-00190b01.pphosted.com (8.16.0.42/8.16.0.42) with SMTP id
 xAJ1shpV006382; Tue, 19 Nov 2019 02:01:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=akamai.com;
 h=from : to : cc :
 subject : date : message-id : content-type : content-id :
 content-transfer-encoding : mime-version; s=jan2016.eng;
 bh=kaZG8MqNGjL0UGx1Y9waMMUw74qY43+NciufHKyW1Ts=;
 b=bE7Ck8ih/Zit2qtJ46L2b4PHksoFN9el+eB7rh5q0I9bfnc6GzuZcBQVZUPUfJBih5F0
 1/uxS0y6Hdr1OvWK9uyBsPwASaCDtHPSuC/o++GKPUq8aESySwdRPyKUOZv2qkHf+NVJ
 wbWRS88+zrXL5rt9/33c2gYH23QkLJdbL5T8vs8ph3GCerVI2Tw1MfxWLwyY2Rtc4yCk
 /4w8TsNzEAG2Vw9J0e1sr6AgL29XIrUQSzoQal3jhyMza/i3lL27iYNkgRS+Y/YY34h9
 sZSXn+L/t2VYhI/oIrfT643LpSSohUZQ6fYPLfnvYCHhPJUqsfqV1nhuPdEQMbzNmLuq eQ== 
Received: from prod-mail-ppoint8 (prod-mail-ppoint8.akamai.com [96.6.114.122]
 (may be forged))
 by mx0b-00190b01.pphosted.com with ESMTP id 2wajxja8ce-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 19 Nov 2019 02:01:13 +0000
Received: from pps.filterd (prod-mail-ppoint8.akamai.com [127.0.0.1])
 by prod-mail-ppoint8.akamai.com (8.16.0.27/8.16.0.27) with SMTP id
 xAJ1lBfM031379; Mon, 18 Nov 2019 21:01:12 -0500
Received: from email.msg.corp.akamai.com ([172.27.165.113])
 by prod-mail-ppoint8.akamai.com with ESMTP id 2wadb0h3wx-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-SHA384 bits=256 verify=NOT);
 Mon, 18 Nov 2019 21:01:12 -0500
Received: from USTX2EX-DAG3MB3.msg.corp.akamai.com (172.27.165.127) by
 USTX2EX-DAG3MB6.msg.corp.akamai.com (172.27.165.130) with Microsoft SMTP
 Server (TLS) id 15.0.1473.3; Mon, 18 Nov 2019 20:01:11 -0600
Received: from USTX2EX-DAG3MB3.msg.corp.akamai.com ([172.27.165.127]) by
 USTX2EX-DAG3MB3.msg.corp.akamai.com ([172.27.165.127]) with mapi id
 15.00.1473.005; Mon, 18 Nov 2019 20:01:11 -0600
From: "Tottenham, Max" <mtottenh@akamai.com>
To: Max Tottenham via Grub-devel <grub-devel@gnu.org>
CC: Daniel Kiper <dkiper@net-space.pl>
Subject: Re: Transfering Data from GRUB to userspace?
Thread-Topic: Transfering Data from GRUB to userspace?
Thread-Index: AQHVnn027eD7+OK6bEaolvBwYDfTCw==
Date: Tue, 19 Nov 2019 02:01:11 +0000
Message-ID: <FA207278-A7AF-45F1-89FF-AC2A55DB79D0@akamai.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
user-agent: Microsoft-MacOutlook/10.1f.0.191110
x-ms-exchange-messagesentrepresentingtype: 1
x-ms-exchange-transport-fromentityheader: Hosted
x-originating-ip: [172.19.176.91]
Content-Type: text/plain; charset="utf-8"
Content-ID: <70903EAEB28DC14D949C3298DB515242@akamai.com>
Content-Transfer-Encoding: base64
MIME-Version: 1.0
X-Proofpoint-Virus-Version: vendor=fsecure engine=2.50.10434:, ,
 definitions=2019-11-18_08:, , signatures=0
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
 malwarescore=0
 phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=999
 adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.0.1-1911140001 definitions=main-1911190014
X-Proofpoint-Virus-Version: vendor=fsecure engine=2.50.10434:6.0.95,18.0.572
 definitions=2019-11-18_08:2019-11-15,2019-11-18 signatures=0
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0
 lowpriorityscore=0 bulkscore=0
 spamscore=0 mlxlogscore=999 mlxscore=0 suspectscore=0 impostorscore=0
 clxscore=1015 malwarescore=0 adultscore=0 phishscore=0 priorityscore=1501
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-1910280000
 definitions=main-1911190015
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic]
X-Received-From: 2620:100:9005:57f::1
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 19 Nov 2019 02:01:20 -0000

T3JpZ2luYWwgbWFpbCBzZWVtcyB0byBoYXZlIGJlZW4gZWF0ZW4gYWdhaW4sIGFwb2xvZ2llcyBp
ZiB5b3UgYWxyZWFkeSByZWNlaXZlZCB0aGlzLiANCg0KT24gMTEvMTUsIERhbmllbCBLaXBlciB3
cm90ZToNCj4gT24gVGh1LCBOb3YgMTQsIDIwMTkgYXQgMTA6Mjc6MTBBTSArMDAwMCwgTWF4IFRv
dHRlbmhhbSB2aWEgR3J1Yi1kZXZlbCB3cm90ZToNCj4gPiBPbiAxMC8yOCwgRGFuaWVsIEtpcGVy
IHdyb3RlOg0KPiA+ID4gSGkgTWF4LA0KPiA+DQo+ID4gLi4uDQo+ID4gSSBzdXBwb3NlIGZvciBh
ZGRpbmcgc3VwcG9ydCB0byBbM10gdGhlIGlkZWEgd291bGQgYmUgdG8gZGVmaW5lIGEgbmV3DQo+
ID4gZ2VuZXJpYyBib290IGluZm9ybWF0aW9uIHN0cnVjdHVyZS4NCj4gPg0KPiA+IE1heWJlIHNv
bWV0aGluZyBsaWtlOg0KPiA+DQo+ID4gR2VuZXJpYyA2NGJpdCBkYXRhIGJsb2I6DQo+ID4gICAg
ICstLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tKw0K
PiA+IHUzMiB8IHR5cGUgPSAyMiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgIHwNCj4gPiB1MzIgfCBzaXplID0gMjggICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICB8DQo+ID4gdTY0IHwgZGF0YV9sb2FkX2FkZHIgPSA8cGFkZHIgb2YgbG9hZGVk
IGRhdGE+ICAgICAgICAgICAgfA0KPiA+IHU2NCB8IGRhdGFfbGVuID0gPGxlbmd0aCBvZiBsb2Fk
ZWQgZGF0YT4gICAgICAgICAgICAgICAgIHwNCj4gPiB1MzIgfCBkYXRhX3R5cGUgPSA8U29tZSBF
TlVNPiAgICAgICAgICAgICAgICAgICAgICAgICAgICB8DQo+IA0KPiBXaHkgZG8geW91IG5lZWQg
ZGF0YV90eXBlPw0KPiANCj4gPiAgICAgKy0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0t
LS0tLS0tLS0tLS0tLS0tLS0tLS0rDQoNCk15IGluaXRpYWwgdGhvdWdodCB3YXMgdGhhdCBpdCB3
b3VsZCBiZSBhbiBlYXN5IHdheSB0byBjcmVhdGUgYQ0KJ2dlbmVyaWMnIGJvb3QgaW5mbyBzdHJ1
Y3Qgd2hlcmUgJ3R5cGUnIGRlZmluZXMgdGhhdCBpdCdzIGEgZ2VuZXJpYw0KdHlwZSwgYW5kICdk
YXRhX3R5cGUnIGlzIGEgc2VwYXJhdGUgdHlwZSBmaWVsZCB0aGF0IGlzIGludGVycHJldGVkIGJ5
DQpkZWZpbmVkIGJ5IHRoZSBsb2FkZWQgT1MsIEkgc3VwcG9zZSB0aGUgYWx0ZXJuYXRpdmUgd291
bGQgYmUgdG8gZGVjbGFyZQ0Kc2VwYXJhdGUgYm9vdCBpbmZvIHN0cnVjdCdzIGZvciBlYWNoIHB1
cnBvc2UgKHNvIGZvciBteSBwdXJwb3NlIGEgc2ltcGxlDQonbG9nJyB0eXBlIHN0cnVjdCB3b3Vs
ZCBzdWZmaWNlKS4NCg0KPiANCj4gU28sIEFJVUkgeW91IHdhbnQgdG8gaGF2ZSBhIHNlbGYtY29u
dGFpbmVkICJsb2ciIHN0cnVjdHVyZSB3aGljaCBjYW4gYmUNCj4gcG9pbnRlZCBmcm9tIHNldHVw
X2luZGlyZWN0IG9yIE11bHRpYm9vdDIuIEFtIEkgcmlnaHQ/IElmIHRoaXMgaXMgdHJ1ZQ0KPiB0
aGVuIEkgYW0gT0sgd2l0aCB0aGUgaWRlYS4gDQoNCkNvcnJlY3QuDQoNCj4gSG93ZXZlciwgSSB3
b3VsZCBsaWtlIHRvIGFzayB5b3UgdG8gaW52b2x2ZSBvdGhlciBpbnRlcmVzdGVkIGdyb3Vwcw0K
PiBhbmQgcGVvcGxlIGluIGZ1cnRoZXIgZGlzY3Vzc2lvbnMsIGUuZy4gcmVsZXZhbnQgTGludXgg
bWFpbnRhaW5lcnMsDQo+IEJTRCBtYWludGFpbmVycyBhbmQgWGVuIG1haW50YWluZXJzICh5ZXMs
IFhlbiBpcyB1c2luZyBNdWx0aWJvb3QyKS4gSWYNCj4geW91IG5lZWQgc29tZSBlbWFpbCBhZGRy
ZXNzZXMgSSBjYW4gc2VuZCB5b3UgdGhlbS4NCj4gDQoNCkknZCBncmVhdGx5IGFwcHJlY2lhdGUg
aXQgaWYgeW91J2QgYmUgYWJsZSB0byBzZW5kIG1lIG92ZXIgdGhlIHJlbGV2YW50DQptYWludGFp
bmVycy9tYWlsaW5nIGxpc3QgYWRkcmVzc2VzLg0KDQoNClRoYW5rcyENCg0KLS0gDQpNYXggVG90
dGVuaGFtICAgICAgIHwgbXRvdHRlbmhAYWthbWFpLmNvbQ0KU2VuaW9yIFNvZnR3YXJlIEVuZ2lu
ZWVyLCBTZXJ2ZXIgUGxhdGZvcm0gRW5naW5lZXJpbmcNCi8oKiBBa2FtYWkgVGVjaG5vbG9naWVz
DQoNCg==

