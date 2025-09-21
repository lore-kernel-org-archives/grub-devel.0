Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 211FFCAC5A7
	for <grub-devel@archiver.kernel.org>; Sun, 21 Sep 2025 14:11:32 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v0KmM-0001dw-1q; Sun, 21 Sep 2025 10:11:03 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1v0KmD-0001d4-3s
 for grub-devel@gnu.org; Sun, 21 Sep 2025 10:10:53 -0400
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1v0KmA-0001Bt-As
 for grub-devel@gnu.org; Sun, 21 Sep 2025 10:10:52 -0400
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 58L1ZGu4014106;
 Sun, 21 Sep 2025 14:10:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=NbxRkn
 Y1cbtMTU+xphdL3JbX1W/hDmEUhOZZt3D7C6I=; b=q4eiaClSVjHdRZr1HbaJ1L
 zz8zlHcBfa4Doc2o+0AwtvChphLZf974LXwoncASyPhhDyMUg/snfYM9pfy8loFn
 bLJOqmenFVHGM/pDyB1+YJyqyLrF0nQLFf7KVZuDWnm65mtbjNtoFMAM1SjfWcvg
 S91vsyi28LVP0m0pUgyJTYP+2xnj9v7WALWHIDxu0/Vm8MppvoQdsS+PhzkJXcgW
 WHfXzqGRjMROQlR3WJ5jb80wW6xrEp/Fe3ZGmOAJ+xAn/gY9DKdxtfFoaOzqx8BL
 qUl094C22+HT0+pNfbpVXMbWD+kXDzO/e+prtYV033HpYCK15I+j+hQx4Ec/cKlQ
 ==
Received: from pps.reinject (localhost [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 499ky5nvbc-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Sun, 21 Sep 2025 14:10:44 +0000 (GMT)
Received: from m0353729.ppops.net (m0353729.ppops.net [127.0.0.1])
 by pps.reinject (8.18.1.12/8.18.0.8) with ESMTP id 58LEAimV002348;
 Sun, 21 Sep 2025 14:10:44 GMT
Received: from ppma13.dal12v.mail.ibm.com
 (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 499ky5nvb9-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Sun, 21 Sep 2025 14:10:44 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
 by ppma13.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 58L8N4Vj013596;
 Sun, 21 Sep 2025 14:10:43 GMT
Received: from smtprelay04.fra02v.mail.ibm.com ([9.218.2.228])
 by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 49a8tj1rnr-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Sun, 21 Sep 2025 14:10:43 +0000
Received: from smtpav06.fra02v.mail.ibm.com (smtpav06.fra02v.mail.ibm.com
 [10.20.54.105])
 by smtprelay04.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 58LEAdBS17039760
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Sun, 21 Sep 2025 14:10:39 GMT
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 944F220049;
 Sun, 21 Sep 2025 14:10:39 +0000 (GMT)
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 56E7B20040;
 Sun, 21 Sep 2025 14:10:38 +0000 (GMT)
Received: from smtpclient.apple (unknown [9.39.24.49])
 by smtpav06.fra02v.mail.ibm.com (Postfix) with ESMTPS;
 Sun, 21 Sep 2025 14:10:38 +0000 (GMT)
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3864.100.1.1.5\))
Subject: Re: [PATCH] tests: Extend pbkdf2_test to cover HMAC-SHA{256, 512}
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
In-Reply-To: <20250910130111.257118-1-ssrish@linux.ibm.com>
Date: Sun, 21 Sep 2025 19:40:26 +0530
Cc: grub-devel@gnu.org, daniel.kiper@oracle.com, phcoder@gmail.com,
 stefanb@linux.ibm.com, nayna@linux.ibm.com, sridharm@linux.ibm.com
Message-Id: <2ADC6795-7C10-4D35-87FD-0216F85007E2@linux.ibm.com>
References: <20250910130111.257118-1-ssrish@linux.ibm.com>
To: Srish Srinivasan <ssrish@linux.ibm.com>
X-Mailer: Apple Mail (2.3864.100.1.1.5)
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: s6SKCuM9ohGBl76cE94_2VTAsh4isP4i
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwOTIwMDAyMCBTYWx0ZWRfX03GCEKHMQiEU
 OZCmTQCZoWzS1ymV9XkG83WbCmgmkFdDXFLGjrOO+1fSkhIQ5JgDMy0KkNtCDXxgGLdUxGRU3Ih
 r6rJJUThMNyUGctppyrw/+0YDkelHlSVWgHpRCANHx4ubzYfaqjOIv/Ei4hhDYDoSNOR8y2KOLT
 cVyPjgrxkGxdiPRGmn5qbLH0G0fFUbRC2neA5AvkGFOLtBTtVsaqLydD9Aw+Ruc6SZRzIZXoTgu
 0RZOsszb5V/3ru86cz0HYV2Ga8tZsJ0ITWCBL1vWTuo4ciJxcV3bOgBkjUpArksDgRE/lnU5/BB
 s0u+NNtqdkqkEorCpV6BsgM24V2XY6csu7bXnULpdDTZQUfC7iNK7IOixJND1hOOkfjz2eNy2YK
 vfZp7/bw
X-Authority-Analysis: v=2.4 cv=XYGJzJ55 c=1 sm=1 tr=0 ts=68d00765 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=IkcTkHD0fZMA:10 a=yJojWOMRYYMA:10 a=VnNF1IyMAAAA:8 a=-K2gOf8BnGxBv-M3wzcA:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: LZFsGOpcgpdA-ZhSwK8lcMM_K73IK4cm
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1117,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-09-21_04,2025-09-19_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 clxscore=1015 adultscore=0 malwarescore=0
 suspectscore=0 impostorscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.19.0-2507300000 definitions=main-2509200020
Received-SPF: pass client-ip=148.163.156.1;
 envelope-from=sudhakar@linux.ibm.com; helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H4=-0.01, RCVD_IN_MSPIKE_WL=-0.01,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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

Cgo+IE9uIDEwIFNlcCAyMDI1LCBhdCA2OjMx4oCvUE0sIFNyaXNoIFNyaW5pdmFzYW4gPHNzcmlz
aEBsaW51eC5pYm0uY29tPiB3cm90ZToKPiAKPiBITUFDLVNIQTEgaXMgdGhlIG9ubHkgSE1BQyB2
YXJpYW50IHRlc3RlZCBpbiB0aGUgZXhpc3RpbmcgdmVjdG9ycy4KPiBBZGQgdmVjdG9ycyB0byB0
ZXN0IEhNQUMtU0hBezI1NiwgNTEyfSBhcyB3ZWxsLgo+IAo+IFNpZ25lZC1vZmYtYnk6IFNyaXNo
IFNyaW5pdmFzYW4gPHNzcmlzaEBsaW51eC5pYm0uY29tPgoKUmV2aWV3ZWQtYnk6IFN1ZGhha2Fy
IEt1cHB1c2FteSA8c3VkaGFrYXJAbGludXguaWJtLmNvbT4KCj4gLS0tCj4gZ3J1Yi1jb3JlL3Rl
c3RzL3Bia2RmMl90ZXN0LmMgfCA4OSArKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysr
LQo+IDEgZmlsZSBjaGFuZ2VkLCA4OCBpbnNlcnRpb25zKCspLCAxIGRlbGV0aW9uKC0pCj4gCj4g
ZGlmZiAtLWdpdCBhL2dydWItY29yZS90ZXN0cy9wYmtkZjJfdGVzdC5jIGIvZ3J1Yi1jb3JlL3Rl
c3RzL3Bia2RmMl90ZXN0LmMKPiBpbmRleCA0ZWViOGI4OWYuLmJhNzM1ZDRlYyAxMDA2NDQKPiAt
LS0gYS9ncnViLWNvcmUvdGVzdHMvcGJrZGYyX3Rlc3QuYwo+ICsrKyBiL2dydWItY29yZS90ZXN0
cy9wYmtkZjJfdGVzdC5jCj4gQEAgLTMxLDYgKzMxLDcgQEAgc3RhdGljIHN0cnVjdAo+ICAgZ3J1
Yl9zaXplX3QgU2xlbjsKPiAgIHVuc2lnbmVkIGludCBjOwo+ICAgZ3J1Yl9zaXplX3QgZGtMZW47
Cj4gKyAgY29uc3QgZ2NyeV9tZF9zcGVjX3QgKkhNQUNfdmFyaWFudDsKPiAgIGNvbnN0IGNoYXIg
KkRLOwo+IH0gdmVjdG9yc1tdID0gewo+ICAgLyogUkZDNjA3MC4gKi8KPiBAQCAtMzgsNiArMzks
NyBAQCBzdGF0aWMgc3RydWN0Cj4gICAgICJwYXNzd29yZCIsIDgsCj4gICAgICJzYWx0IiwgNCwK
PiAgICAgMSwgMjAsCj4gKyAgICBHUlVCX01EX1NIQTEsCj4gICAgICJceDBjXHg2MFx4YzhceDBm
XHg5Nlx4MWZceDBlXHg3MVx4ZjNceGE5XHhiNVx4MjRceGFmXHg2MFx4MTIiCj4gICAgICJceDA2
XHgyZlx4ZTBceDM3XHhhNiIKPiAgIH0sCj4gQEAgLTQ1LDYgKzQ3LDcgQEAgc3RhdGljIHN0cnVj
dAo+ICAgICAicGFzc3dvcmQiLCA4LAo+ICAgICAic2FsdCIsIDQsCj4gICAgIDIsIDIwLAo+ICsg
ICAgR1JVQl9NRF9TSEExLAo+ICAgICAiXHhlYVx4NmNceDAxXHg0ZFx4YzdceDJkXHg2Zlx4OGMi
Cj4gICAgICJceGNkXHgxZVx4ZDlceDJhXHhjZVx4MWRceDQxXHhmMCIKPiAgICAgIlx4ZDhceGRl
XHg4OVx4NTciCj4gQEAgLTUzLDYgKzU2LDcgQEAgc3RhdGljIHN0cnVjdAo+ICAgICAicGFzc3dv
cmQiLCA4LAo+ICAgICAic2FsdCIsIDQsCj4gICAgIDQwOTYsIDIwLAo+ICsgICAgR1JVQl9NRF9T
SEExLAo+ICAgICAiXHg0Ylx4MDBceDc5XHgwMVx4YjdceDY1XHg0OFx4OWFceGJlXHhhZFx4NDlc
eGQ5XHgyNlx4ZjciCj4gICAgICJceDIxXHhkMFx4NjVceGE0XHgyOVx4YzEiCj4gICB9LAo+IEBA
IC02MCw2ICs2NCw3IEBAIHN0YXRpYyBzdHJ1Y3QKPiAgICAgInBhc3N3b3JkUEFTU1dPUkRwYXNz
d29yZCIsIDI0LAo+ICAgICAic2FsdFNBTFRzYWx0U0FMVHNhbHRTQUxUc2FsdFNBTFRzYWx0Iiwg
MzYsCj4gICAgIDQwOTYsIDI1LAo+ICsgICAgR1JVQl9NRF9TSEExLAo+ICAgICAiXHgzZFx4MmVc
eGVjXHg0Zlx4ZTRceDFjXHg4NFx4OWJceDgwXHhjOFx4ZDhceDM2XHg2Mlx4YzAiCj4gICAgICJc
eGU0XHg0YVx4OGJceDI5XHgxYVx4OTZceDRjXHhmMlx4ZjBceDcwXHgzOCIKPiAgIH0sCj4gQEAg
LTY3LDcgKzcyLDg5IEBAIHN0YXRpYyBzdHJ1Y3QKPiAgICAgInBhc3NcMHdvcmQiLCA5LAo+ICAg
ICAic2FcMGx0IiwgNSwKPiAgICAgNDA5NiwgMTYsCj4gKyAgICBHUlVCX01EX1NIQTEsCj4gICAg
ICJceDU2XHhmYVx4NmFceGE3XHg1NVx4NDhceDA5XHg5ZFx4Y2NceDM3XHhkN1x4ZjBceDM0XHgy
NVx4ZTBceGMzIgo+ICsgIH0sCj4gKyAgLyogUmUtdXNpbmcgdGhlIGFib3ZlIHZlY3RvcnMgZm9y
IEhNQUMtU0hBezI1Niw1MTJ9ICovCj4gKyAgewo+ICsgICAgInBhc3N3b3JkIiwgOCwKPiArICAg
ICJzYWx0IiwgNCwKPiArICAgIDEsIDIwLAo+ICsgICAgR1JVQl9NRF9TSEEyNTYsCj4gKyAgICAi
XHgxMlx4MGZceGI2XHhjZlx4ZmNceGY4XHhiM1x4MmNceDQzXHhlN1x4MjJceDUyXHg1Nlx4YzRc
eGY4Igo+ICsgICAgIlx4MzdceGE4XHg2NVx4NDhceGM5Igo+ICsgIH0sCj4gKyAgewo+ICsgICAg
InBhc3N3b3JkIiwgOCwKPiArICAgICJzYWx0IiwgNCwKPiArICAgIDIsIDIwLAo+ICsgICAgR1JV
Ql9NRF9TSEEyNTYsCj4gKyAgICAiXHhhZVx4NGRceDBjXHg5NVx4YWZceDZiXHg0Nlx4ZDMiCj4g
KyAgICAiXHgyZFx4MGFceGRmXHhmOVx4MjhceGYwXHg2ZFx4ZDAiCj4gKyAgICAiXHgyYVx4MzBc
eDNmXHg4ZSIKPiArICB9LAo+ICsgIHsKPiArICAgICJwYXNzd29yZCIsIDgsCj4gKyAgICAic2Fs
dCIsIDQsCj4gKyAgICA0MDk2LCAyMCwKPiArICAgIEdSVUJfTURfU0hBMjU2LAo+ICsgICAgIlx4
YzVceGU0XHg3OFx4ZDVceDkyXHg4OFx4YzhceDQxXHhhYVx4NTNceDBkXHhiNlx4ODRceDVjIgo+
ICsgICAgIlx4NGNceDhkXHg5Nlx4MjhceDkzXHhhMCIKPiArICB9LAo+ICsgIHsKPiArICAgICJw
YXNzd29yZFBBU1NXT1JEcGFzc3dvcmQiLCAyNCwKPiArICAgICJzYWx0U0FMVHNhbHRTQUxUc2Fs
dFNBTFRzYWx0U0FMVHNhbHQiLCAzNiwKPiArICAgIDQwOTYsIDI1LAo+ICsgICAgR1JVQl9NRF9T
SEEyNTYsCj4gKyAgICAiXHgzNFx4OGNceDg5XHhkYlx4Y2JceGQzXHgyYlx4MmZceDMyXHhkOFx4
MTRceGI4XHgxMVx4NmUiCj4gKyAgICAiXHg4NFx4Y2ZceDJiXHgxN1x4MzRceDdlXHhiY1x4MThc
eDAwXHgxOFx4MWMiCj4gKyAgfSwKPiArICB7Cj4gKyAgICAicGFzc1wwd29yZCIsIDksCj4gKyAg
ICAic2FcMGx0IiwgNSwKPiArICAgIDQwOTYsIDE2LAo+ICsgICAgR1JVQl9NRF9TSEEyNTYsCj4g
KyAgICAiXHg4OVx4YjZceDlkXHgwNVx4MTZceGY4XHgyOVx4ODlceDNjXHg2OVx4NjJceDI2XHg2
NVx4MGFceDg2XHg4NyIKPiArICB9LAo+ICsgIHsKPiArICAgICJwYXNzd29yZCIsIDgsCj4gKyAg
ICAic2FsdCIsIDQsCj4gKyAgICAxLCAyMCwKPiArICAgIEdSVUJfTURfU0hBNTEyLAo+ICsgICAg
Ilx4ODZceDdmXHg3MFx4Y2ZceDFhXHhkZVx4MDJceGNmXHhmM1x4NzVceDI1XHg5OVx4YTNceGE1
XHgzZCIKPiArICAgICJceGM0XHhhZlx4MzRceGM3XHhhNiIKPiArICB9LAo+ICsgIHsKPiArICAg
ICJwYXNzd29yZCIsIDgsCj4gKyAgICAic2FsdCIsIDQsCj4gKyAgICAyLCAyMCwKPiArICAgIEdS
VUJfTURfU0hBNTEyLAo+ICsgICAgIlx4ZTFceGQ5XHhjMVx4NmFceGE2XHg4MVx4NzBceDhhIgo+
ICsgICAgIlx4NDVceGY1XHhjN1x4YzRceGUyXHgxNVx4Y2VceGI2Igo+ICsgICAgIlx4NmVceDAx
XHgxYVx4MmUiCj4gKyAgfSwKPiArICB7Cj4gKyAgICAicGFzc3dvcmQiLCA4LAo+ICsgICAgInNh
bHQiLCA0LAo+ICsgICAgNDA5NiwgMjAsCj4gKyAgICBHUlVCX01EX1NIQTUxMiwKPiArICAgICJc
eGQxXHg5N1x4YjFceGIzXHgzZFx4YjBceDE0XHgzZVx4MDFceDhiXHgxMlx4ZjNceGQxXHhkMSIK
PiArICAgICJceDQ3XHg5ZVx4NmNceGRlXHhiZFx4Y2MiCj4gKyAgfSwKPiArICB7Cj4gKyAgICAi
cGFzc3dvcmRQQVNTV09SRHBhc3N3b3JkIiwgMjQsCj4gKyAgICAic2FsdFNBTFRzYWx0U0FMVHNh
bHRTQUxUc2FsdFNBTFRzYWx0IiwgMzYsCj4gKyAgICA0MDk2LCAyNSwKPiArICAgIEdSVUJfTURf
U0hBNTEyLAo+ICsgICAgIlx4OGNceDA1XHgxMVx4ZjRceGM2XHhlNVx4OTdceGM2XHhhY1x4NjNc
eDE1XHhkOFx4ZjBceDM2Igo+ICsgICAgIlx4MmVceDIyXHg1Zlx4M2NceDUwXHgxNFx4OTVceGJh
XHgyM1x4YjhceDY4Igo+ICsgIH0sCj4gKyAgewo+ICsgICAgInBhc3NcMHdvcmQiLCA5LAo+ICsg
ICAgInNhXDBsdCIsIDUsCj4gKyAgICA0MDk2LCAxNiwKPiArICAgIEdSVUJfTURfU0hBNTEyLAo+
ICsgICAgIlx4OWRceDllXHg5Y1x4NGNceGQyXHgxZlx4ZTRceGJlXHgyNFx4ZDVceGI4XHgyNFx4
NGNceDc1XHg5Nlx4NjUiCj4gICB9Cj4gfTsKPiAKPiBAQCAtODAsNyArMTY3LDcgQEAgcGJrZGYy
X3Rlc3QgKHZvaWQpCj4gICAgIHsKPiAgICAgICBnY3J5X2Vycl9jb2RlX3QgZXJyOwo+ICAgICAg
IGdydWJfdWludDhfdCBES1szMl07Cj4gLSAgICAgIGVyciA9IGdydWJfY3J5cHRvX3Bia2RmMiAo
R1JVQl9NRF9TSEExLAo+ICsgICAgICBlcnIgPSBncnViX2NyeXB0b19wYmtkZjIgKHZlY3RvcnNb
aV0uSE1BQ192YXJpYW50LAo+IChjb25zdCBncnViX3VpbnQ4X3QgKikgdmVjdG9yc1tpXS5QLAo+
IHZlY3RvcnNbaV0uUGxlbiwKPiAoY29uc3QgZ3J1Yl91aW50OF90ICopIHZlY3RvcnNbaV0uUywK
PiAtLSAKPiAyLjQ4LjEKPiAKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0
cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
