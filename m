Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 2040BCA0ED1
	for <grub-devel@archiver.kernel.org>; Mon, 11 Aug 2025 16:41:45 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1ulVa7-0006Yg-1e; Mon, 11 Aug 2025 12:41:07 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1ulVZm-0006ST-1W
 for grub-devel@gnu.org; Mon, 11 Aug 2025 12:40:53 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1ulVZd-0005aS-Cq
 for grub-devel@gnu.org; Mon, 11 Aug 2025 12:40:43 -0400
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 57BBc24m025591;
 Mon, 11 Aug 2025 16:40:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=Fw4t0G
 Z73ZSC1apHALEACQ/aDpwbNa+hiUe9dHju9Cw=; b=iSRRCt8f7OeK7IOYjJIWmT
 ymqBqe+/DDsDcYJuyywBsLOpQQCeBWPFj75zI7loroFt7pRS5ZaFFkZs68FmefGi
 USNVmWAjsf1yYtH++W+V1SXIdVdHQSiNRVrPfuyxT3O3FD4z6A8M4aqQiPwUetid
 KqgYNAJgdaGn8qlQIAvvRnbPWod9gCoO7YlBF9Wy33r8DRGtcUTMiZGannGML+A2
 s+GCOOMuHRP2o/W7SZ26vgeqbQEZk7TybpFmuD/e2FZQW/hHrEghceJ2q2T0EqFe
 2sA9sn9TEOqmGlxOCirsR/SCJLocHZek06Fw6AdEOgItM2VHLdt3sLMn8rNIPSsw
 ==
Received: from ppma22.wdc07v.mail.ibm.com
 (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 48eha9xnqj-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 11 Aug 2025 16:40:30 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma22.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 57BDxuK0026377;
 Mon, 11 Aug 2025 16:40:30 GMT
Received: from smtprelay05.fra02v.mail.ibm.com ([9.218.2.225])
 by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 48eh20xuqj-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 11 Aug 2025 16:40:29 +0000
Received: from smtpav01.fra02v.mail.ibm.com (smtpav01.fra02v.mail.ibm.com
 [10.20.54.100])
 by smtprelay05.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 57BGePAn49873382
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 11 Aug 2025 16:40:26 GMT
Received: from smtpav01.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id D921920043;
 Mon, 11 Aug 2025 16:40:25 +0000 (GMT)
Received: from smtpav01.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id AE06120040;
 Mon, 11 Aug 2025 16:40:23 +0000 (GMT)
Received: from smtpclient.apple (unknown [9.39.30.178])
 by smtpav01.fra02v.mail.ibm.com (Postfix) with ESMTPS;
 Mon, 11 Aug 2025 16:40:23 +0000 (GMT)
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3826.700.81\))
Subject: Re: [PATCH v6 11/20] powerpc_ieee1275: Read the db and dbx secure
 boot variables
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
In-Reply-To: <20250811162450.p4bpusjpzeyf22ex@tomti.i.net-space.pl>
Date: Mon, 11 Aug 2025 22:10:12 +0530
Cc: grub-devel@gnu.org, dja@axtens.net, jan.setjeeilers@oracle.com,
 julian.klode@canonical.com, mate.kukri@canonical.com,
 pjones@redhat.com, msuchanek@suse.com, mlewando@redhat.com,
 stefanb@linux.ibm.com, avnish@linux.ibm.com, nayna@linux.ibm.com,
 ssrish@linux.ibm.com
Message-Id: <0A42EBD9-79CB-4603-96FB-3DF6EB4479CF@linux.ibm.com>
References: <20250729145156.3522-1-sudhakar@linux.ibm.com>
 <20250729145156.3522-12-sudhakar@linux.ibm.com>
 <20250811162450.p4bpusjpzeyf22ex@tomti.i.net-space.pl>
To: Daniel Kiper <dkiper@net-space.pl>
X-Mailer: Apple Mail (2.3826.700.81)
X-TM-AS-GCONF: 00
X-Authority-Analysis: v=2.4 cv=KPRaDEFo c=1 sm=1 tr=0 ts=689a1cfe cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=IkcTkHD0fZMA:10 a=2OwXVqhp2XgA:10 a=VnNF1IyMAAAA:8 a=ZIFZ7P4LThvr5o7PQwYA:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: QIoQmTRgeE5o609ljDTBEVX5DIwzCTAT
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwODExMDEwMiBTYWx0ZWRfX/XFk5aBV7UKK
 A7hYzf7Htu8fTuW4IU7K/pIFZysA10XwgehX2R8eKwG+9b+x/pL9EnmeW3dIBTOX3M00YDfxxuF
 790WKQgoVHb7uqkkHn32h6gDbVbwGcMbgq0Z17XZFa1FEA4oCNlu/wB3dpKysQtpTKYa0GFg4vv
 1g0bSOMFl3AicmR2QfQGaZolAzyM5JGKan21sjc9/CT8+R/UL5GPXrJb7yvzjEU7eVPFfxo4iA5
 DWL9mzGGgjU2Cdfxl3JxqPmJ8Mr5wkJwtUmcsb131qBPWB53FGK8992ZfEipSSxfsk7shgAywW6
 cE3d8Af1ROzHVPFvGFiCscHEeQVRUqnfARQI6V81QdclOi38CspMurTzqF/Y9SWaoyJY/ER4JdX
 MFEz6dM+ApeyJfqf3Hw9HIGQye7evskzFVrUIBjmU/WooNP9YdZUbRxL5q8iQoV2+ctKhbDi
X-Proofpoint-GUID: QIoQmTRgeE5o609ljDTBEVX5DIwzCTAT
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-08-11_03,2025-08-11_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 bulkscore=0 mlxlogscore=999 spamscore=0
 clxscore=1015 adultscore=0 priorityscore=1501 malwarescore=0
 lowpriorityscore=0 mlxscore=0 suspectscore=0 classifier=spam authscore=0
 authtc=n/a authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.19.0-2507300000 definitions=main-2508110102
Received-SPF: pass client-ip=148.163.158.5;
 envelope-from=sudhakar@linux.ibm.com; helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -23
X-Spam_score: -2.4
X-Spam_bar: --
X-Spam_report: (-2.4 / 5.0 requ) BAYES_00=-1.9, DKIM_INVALID=0.1,
 DKIM_SIGNED=0.1, RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H4=0.001,
 RCVD_IN_MSPIKE_WL=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001, SPF_HELO_NONE=0.001,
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

VGhhbmsgeW91IERhbmllbC4KCj4gT24gMTEgQXVnIDIwMjUsIGF0IDk6NTTigK9QTSwgRGFuaWVs
IEtpcGVyIDxka2lwZXJAbmV0LXNwYWNlLnBsPiB3cm90ZToKPiAKPiBPbiBUdWUsIEp1bCAyOSwg
MjAyNSBhdCAwODoyMTo0N1BNICswNTMwLCBTdWRoYWthciBLdXBwdXNhbXkgd3JvdGU6Cj4+IEVu
aGFuY2luZyB0aGUgaW5mcmFzdHJ1Y3R1cmUgdG8gZW5hYmxlIHRoZSBQbGF0Zm9ybSBLZXlzdG9y
ZSAoUEtTKSBmZWF0dXJlLAo+PiB3aGljaCBwcm92aWRlcyBhY2Nlc3MgdG8gdGhlIFNCX1ZFUlNJ
T04sIGRiLCBhbmQgZGJ4IHNlY3VyZSBib290IHZhcmlhYmxlcwo+PiBmcm9tIFBLUy4KPj4gCj4+
IElmIHNlY3VyZSBib290IGlzIGVuYWJsZWQgd2l0aCBkeW5hbWljIGtleSBtYW5hZ2VtZW50IG1v
ZGUsIGl0IHdpbGwgcmVhZAo+PiBzZWN1cmUgYm9vdCB2YXJpYWJsZXMgc3VjaCBhcyBkYiBhbmQg
ZGJ4IGZyb20gUEtTIGFuZCBleHRyYWN0Cj4+IEVGSSBTaWduYXR1cmUgTGlzdCAoRVNMKSBmcm9t
IGl0LiBUaGUgRVNMcyB3b3VsZCBiZSBzYXZlZCBpbiB0aGUKPj4gUGxhdGZvcm0gS2V5c3RvcmUg
YnVmZmVyLCBhbmQgdGhlIGFwcGVuZGVkc2lnIG1vZHVsZSB3b3VsZCByZWFkIGl0IGxhdGVyCj4+
IHRvIGV4dHJhY3QgdGhlIGNlcnRpZmljYXRlJ3MgZGV0YWlscyBmcm9tIEVTTC4KPj4gCj4+IElu
IHRoZSBmb2xsb3dpbmcgc2NlbmFyaW9zLCBzdGF0aWMga2V5IG1hbmFnZW1lbnQgbW9kZSB3aWxs
IGJlIGFjdGl2YXRlZDoKPj4gMS4gV2hlbiBTZWN1cmUgQm9vdCBpcyBlbmFibGVkIHdpdGggc3Rh
dGljIGtleSBtYW5hZ2VtZW50IG1vZGUKPj4gMi4gV2hlbiBTQl9WRVJTSU9OIGlzIHVuYXZhaWxh
YmxlIGJ1dCBTZWN1cmUgQm9vdCBpcyBlbmFibGVkCj4+IDMuIFdoZW4gUEtTIHN1cHBvcnQgaXMg
dW5hdmFpbGFibGUgYnV0IFNlY3VyZSBCb290IGlzIGVuYWJsZWQKPj4gCj4+IE5vdGU6LQo+PiAK
Pj4gU0JfVkVSU0lPTjogS2V5IE1hbmFnZW1lbnQgTW9kZQo+PiAxIC0gRW5hYmxlIGR5bmFtaWMg
a2V5IG1hbmFnZW1lbnQgbW9kZS4gUmVhZCB0aGUgZGIgYW5kIGRieCB2YXJpYWJsZXMgZnJvbSBQ
S1MsCj4+ICAgICBhbmQgdXNlIHRoZW0gZm9yIHNpZ25hdHVyZSB2ZXJpZmljYXRpb24uCj4+IDAg
LSBFbmFibGUgc3RhdGljIGtleSBtYW5hZ2VtZW50IG1vZGUuIFJlYWQga2V5cyBmcm9tIHRoZSBH
UlVCIEVMRiBOb3RlIGFuZAo+PiAgICAgdXNlIGl0IGZvciBzaWduYXR1cmUgdmVyaWZpY2F0aW9u
Lgo+PiAKPj4gU2lnbmVkLW9mZi1ieTogU3VkaGFrYXIgS3VwcHVzYW15IDxzdWRoYWthckBsaW51
eC5pYm0uY29tPgo+IAo+IFsuLi5dCj4gCj4+IGRpZmYgLS1naXQgYS9pbmNsdWRlL2dydWIvaWVl
ZTEyNzUvaWVlZTEyNzUuaCBiL2luY2x1ZGUvZ3J1Yi9pZWVlMTI3NS9pZWVlMTI3NS5oCj4+IGlu
ZGV4IDZmNzkyNTE2OC4uMzY1ZmJiMjJjIDEwMDY0NAo+PiAtLS0gYS9pbmNsdWRlL2dydWIvaWVl
ZTEyNzUvaWVlZTEyNzUuaAo+PiArKysgYi9pbmNsdWRlL2dydWIvaWVlZTEyNzUvaWVlZTEyNzUu
aAo+PiBAQCAtMjQsNiArMjQsOSBAQAo+PiAjaW5jbHVkZSA8Z3J1Yi90eXBlcy5oPgo+PiAjaW5j
bHVkZSA8Z3J1Yi9tYWNoaW5lL2llZWUxMjc1Lmg+Cj4+IAo+PiArI2RlZmluZSBJRUVFMTI3NV9D
RUxMX0lOVkFMSUQgICAgICAgICAgKChncnViX2llZWUxMjc1X2NlbGxfdCkgLTEpCj4+ICsjZGVm
aW5lIElFRUUxMjc1X0NFTExfTk9UX0ZPVU5EICAgICAgICAoKGludCkgLTcpCj4gCj4gVGhpcyBk
ZWZpbml0aW9uIGxvb2tzIHN0cmFuZ2UgYW5kIEkgYW0gYWxtb3N0IGNlcnRhaW4gaXQgc2hvdWxk
IG5vdCBiZQo+IGFuIGludCBidXQgYSAiZ3J1Yl8iIHByZWZpeGVkIHR5cGUuLi4KClN1cmUuIFdp
bGwgdXNlIGl0IGxpa2UgCgojZGVmaW5lIElFRUUxMjc1X0NFTExfTk9UX0ZPVU5EICAgICAgICAo
KGdydWJfaW50MzJfdCkgLTcpCj4gCj4+ICsKPj4gI2RlZmluZSBHUlVCX0lFRUUxMjc1X0NFTExf
RkFMU0UgICAgICAgKChncnViX2llZWUxMjc1X2NlbGxfdCkgMCkKPj4gI2RlZmluZSBHUlVCX0lF
RUUxMjc1X0NFTExfVFJVRSAgICAgICAgKChncnViX2llZWUxMjc1X2NlbGxfdCkgLTEpCj4+IAo+
PiBkaWZmIC0tZ2l0IGEvaW5jbHVkZS9ncnViL3Bvd2VycGMvaWVlZTEyNzUvaWVlZTEyNzUuaCBi
L2luY2x1ZGUvZ3J1Yi9wb3dlcnBjL2llZWUxMjc1L2llZWUxMjc1LmgKPj4gaW5kZXggNGViMjA3
MDE4Li5iNzBiODEzZjIgMTAwNjQ0Cj4+IC0tLSBhL2luY2x1ZGUvZ3J1Yi9wb3dlcnBjL2llZWUx
Mjc1L2llZWUxMjc1LmgKPj4gKysrIGIvaW5jbHVkZS9ncnViL3Bvd2VycGMvaWVlZTEyNzUvaWVl
ZTEyNzUuaAo+PiBAQCAtMjgsNCArMjgsMjQgQEAgdHlwZWRlZiBncnViX3VpbnQzMl90IGdydWJf
aWVlZTEyNzVfY2VsbF90Owo+PiAjZGVmaW5lIFBSSXhHUlVCX0lFRUUxMjc1X0NFTExfVCBQUkl4
R1JVQl9VSU5UMzJfVAo+PiAjZGVmaW5lIFBSSXVHUlVCX0lFRUUxMjc1X0NFTExfVCBQUkl1R1JV
Ql9VSU5UMzJfVAo+PiAKPj4gKyNpZmRlZiBfX3Bvd2VycGNfXwo+PiArCj4+ICtleHRlcm4gaW50
Cj4+ICtncnViX2llZWUxMjc1X3Rlc3QgKGNvbnN0IGNoYXIgKm5hbWUsIGdydWJfaWVlZTEyNzVf
Y2VsbF90ICptaXNzaW5nKTsKPj4gKwo+PiArZXh0ZXJuIGludAo+PiArZ3J1Yl9pZWVlMTI3NV9w
a3NfbWF4X29iamVjdF9zaXplIChncnViX3NpemVfdCAqcmVzdWx0KTsKPj4gKwo+PiArZXh0ZXJu
IGludAo+PiArZ3J1Yl9pZWVlMTI3NV9wa3NfcmVhZF9vYmplY3QgKGdydWJfdWludDhfdCBjb25z
dW1lciwgZ3J1Yl91aW50OF90ICpsYWJlbCwKPj4gKyAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICBncnViX3NpemVfdCBsYWJlbF9sZW4sIGdydWJfdWludDhfdCAqYnVmZmVyLAo+PiArICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgIGdydWJfc2l6ZV90IGJ1ZmZlcl9sZW4sIGdydWJf
c2l6ZV90ICpkYXRhX2xlbiwKPj4gKyAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBncnVi
X3VpbnQzMl90ICpwb2xpY2llcyk7Cj4+ICsKPj4gK2V4dGVybiBpbnQKPj4gK2dydWJfaWVlZTEy
NzVfcGtzX3JlYWRfc2J2YXIgKGdydWJfdWludDhfdCBzYnZhcmZsYWdzLCBncnViX3VpbnQ4X3Qg
c2J2YXJ0eXBlLAo+PiArICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgZ3J1Yl91aW50OF90
ICpidWZmZXIsIGdydWJfc2l6ZV90IGJ1ZmZlcl9sZW4sCj4+ICsgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICBncnViX3NpemVfdCAqZGF0YV9sZW4pOwo+PiArI2VuZGlmCj4gCj4gUmV0dXJu
IHR5cGVzIGRvZXMgbm90IGxvb2sgcmlnaHQgZm9yIG1lLiBJIHRoaW5rIHlvdSBzaG91bGQgY2hl
Y2sKPiBJRUVFIDEyNzUgc3BlYyBhbmQgY2hvb3NlIHByb3BlciAiZ3J1Yl8iIHByZWZpeGVkIHR5
cGUuIFNhbWUgZm9yCj4gc29tZSBhcmdzIG1lbWJlcnMsIGUuZy4gcmMsIHR5cGVzIGluIHRoZXNl
IGZ1bmN0aW9ucy4KClN1cmUuIEkgd2lsbCBkbyBpdC4KCkkgZm9sbG93ZWQgdGhlIGJlbG93IHR3
byBmaWxlcyBhbmQgd3JvdGUgdGhlc2UgUEtTIGludGVyZmFjZXMuCgppbmNsdWRlL2dydWIvaWVl
ZTEyNzUvaWVlZTEyNzUuaCAKZ3J1Yi1jb3JlL2tlcm4vaWVlZTEyNzUvaWVlZTEyNzUuYwoKClRo
YW5rcywKU3VkaGFrYXIKCj4gCj4gRGFuaWVsCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBn
bnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
