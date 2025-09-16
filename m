Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 1228ECAC598
	for <grub-devel@archiver.kernel.org>; Tue, 16 Sep 2025 17:06:37 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uyZ8F-0004wx-5L; Tue, 16 Sep 2025 13:06:19 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1uyZ8B-0004vX-Jd
 for grub-devel@gnu.org; Tue, 16 Sep 2025 13:06:15 -0400
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1uyZ87-00015f-6W
 for grub-devel@gnu.org; Tue, 16 Sep 2025 13:06:15 -0400
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 58GDt6Rd007836;
 Tue, 16 Sep 2025 17:06:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=AJHhEo
 3TceM57lCC5xjmaB7Irm83zE/RcRJDL2tNX18=; b=GPqVKOjjX6xIcDHUiYlxyV
 +GmfsaKZ24DZIEtodLxPdmd/rQRiHplk+/fVnxBCEwXGL7jMn/EL9UpKlfEHvx43
 oGWd6NNEldaJ+OeIZM+I4sKale5w00EGJOuGqcRnfV87/tVoVdyiUGrGgYcmLjyC
 xakuxhhnMTZH4whVsg09SfrNGzPmLiCQoLKz3fQbSmXeWzumqVXvGlhqEARkBM8K
 slWVCuZLfqDjqxXqRp8OOiQsDY4JeT/tzTvV8M1faPrZLhK3OWBEu83XIc5NwZ/s
 Rxal1fb7va57VBrH/IGMr6NPdlXO925FHoWILGDA2rRpO0WKTttcUYKNwe1ONxgg
 ==
Received: from pps.reinject (localhost [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 49509yauq5-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 16 Sep 2025 17:06:08 +0000 (GMT)
Received: from m0353729.ppops.net (m0353729.ppops.net [127.0.0.1])
 by pps.reinject (8.18.1.12/8.18.0.8) with ESMTP id 58GH68UX015371;
 Tue, 16 Sep 2025 17:06:08 GMT
Received: from ppma22.wdc07v.mail.ibm.com
 (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 49509yaupy-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 16 Sep 2025 17:06:08 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma22.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 58GGmeb1029508;
 Tue, 16 Sep 2025 17:06:06 GMT
Received: from smtprelay03.dal12v.mail.ibm.com ([172.16.1.5])
 by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 495kb0w79u-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 16 Sep 2025 17:06:06 +0000
Received: from smtpav06.wdc07v.mail.ibm.com (smtpav06.wdc07v.mail.ibm.com
 [10.39.53.233])
 by smtprelay03.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 58GH65FM9568800
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 16 Sep 2025 17:06:06 GMT
Received: from smtpav06.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id D584758055;
 Tue, 16 Sep 2025 17:06:05 +0000 (GMT)
Received: from smtpav06.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 5463A5804E;
 Tue, 16 Sep 2025 17:06:05 +0000 (GMT)
Received: from ltc.linux.ibm.com (unknown [9.5.196.140])
 by smtpav06.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Tue, 16 Sep 2025 17:06:05 +0000 (GMT)
MIME-Version: 1.0
Date: Tue, 16 Sep 2025 22:36:04 +0530
From: Avnish Chouhan <avnish@linux.ibm.com>
To: mchang@suse.com
Cc: grub-devel@gnu.org, Daniel Kiper <daniel.kiper@oracle.com>,
 mlewando@redhat.com, ngompa13@gmail.com
Subject: Re: [PATCH v2 1/9] util/grub-editenv: add basic structures and probe
 call for external envblk
In-Reply-To: <x7crgh2dthtcxmcqo3rfcxavel37au74aciqi7umdfio2fdfxh@rlv5rtimfvts>
References: <mailman.4306.1757927367.1200.grub-devel@gnu.org>
 <53bc16c9c9200345ea9f75479be80f73@linux.ibm.com>
 <x7crgh2dthtcxmcqo3rfcxavel37au74aciqi7umdfio2fdfxh@rlv5rtimfvts>
Message-ID: <16c9bf1debdca93d73724805e47a397e@linux.ibm.com>
X-Sender: avnish@linux.ibm.com
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwOTEzMDAyMCBTYWx0ZWRfX6vUR8vJpkGO2
 51/QpaWYJ8iViUhWguhMkpLiITH26sWItWhDPzpZeDhaJHEva9yum5ZXMXohebB6lUKOHMVwyLf
 29JauHyrjmYH0c3OO9EsExgFX0St9uI3tTRSbLAsxs1T9yH6H+RMi7kJhiWDeetKwj7Ky2gamfQ
 ASVXzUt3SFASbEmjLhm3mdpCYv6psPpskKq1Y9a5EHU3W15JRa96oeUlfdIzVe7GeHj3eeQcxZk
 Dcy1RWQT7euO6t+4JwYIhVxlAnDlpcw61DrPSylzPWmsfLMlvM/jyb+HQPJyh6Gc0fnQbhxgVKZ
 zCcxlik4JYg28RuX81YwzLRIzNNa6KmdB35XCeeMsKe9G92Ipx92Zw18+G+3f6xzkfL8STI+oH6
 hGnI+FeE
X-Authority-Analysis: v=2.4 cv=OPYn3TaB c=1 sm=1 tr=0 ts=68c99900 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=IkcTkHD0fZMA:10 a=yJojWOMRYYMA:10 a=mDV3o1hIAAAA:8 a=iox4zFpeAAAA:8
 a=pGLkceISAAAA:8 a=20KFwNOVAAAA:8 a=VnNF1IyMAAAA:8 a=UD9DcZKhS4GS8QSMuGwA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=WzC6qhA0u3u7Ye7llzcV:22
X-Proofpoint-GUID: Zrx6DmPccPLh1w8ewWB_qpQGTodAdCHe
X-Proofpoint-ORIG-GUID: uooZaG6fDwXZ6TpDUJRTnt-3b82AyliD
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1117,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-09-16_02,2025-09-12_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 clxscore=1015 phishscore=0 suspectscore=0 spamscore=0
 bulkscore=0 malwarescore=0 impostorscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.19.0-2507300000 definitions=main-2509130020
Received-SPF: pass client-ip=148.163.156.1; envelope-from=avnish@linux.ibm.com;
 helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gMjAyNS0wOS0xNiAxMDoyOCwgTWljaGFlbCBDaGFuZyB3cm90ZToKPiBIaSBBdm5pc2gsCj4g
Cj4gVGhhbmtzIGZvciB0aGUgcmV2aWV3LiBQbGVhc2Ugc2VlIG15IGNvbW1lbnRzIGJlbG93Lgo+
IAo+IE9uIE1vbiwgU2VwIDE1LCAyMDI1IGF0IDA2OjM3OjA1UE0gKzA1MzAsIEF2bmlzaCBDaG91
aGFuIHdyb3RlOgo+PiBPbiAyMDI1LTA5LTE1IDE0OjM5LCBncnViLWRldmVsLXJlcXVlc3RAZ251
Lm9yZyB3cm90ZToKPj4gPgo+PiA+IE1lc3NhZ2U6IDIKPj4gPiBEYXRlOiBNb24sIDE1IFNlcCAy
MDI1IDE3OjA4OjQwICswODAwCj4+ID4gRnJvbTogTWljaGFlbCBDaGFuZyA8bWNoYW5nQHN1c2Uu
Y29tPgo+PiA+IFRvOiBUaGUgZGV2ZWxvcG1lbnQgb2YgR05VIEdSVUIgPGdydWItZGV2ZWxAZ251
Lm9yZz4KPj4gPiBDYzogTmVhbCBHb21wYSA8bmdvbXBhMTNAZ21haWwuY29tPiwJTWFydGEgTGV3
YW5kb3dza2EKPj4gPiAJPG1sZXdhbmRvQHJlZGhhdC5jb20+Cj4+ID4gU3ViamVjdDogW1BBVENI
IHYyIDEvOV0gdXRpbC9ncnViLWVkaXRlbnY6IGFkZCBiYXNpYyBzdHJ1Y3R1cmVzIGFuZAo+PiA+
IAlwcm9iZSBjYWxsIGZvciBleHRlcm5hbCBlbnZibGsKPj4gPiBNZXNzYWdlLUlEOiA8MjAyNTA5
MTUwOTA4NDguMTMxOTM3LTItbWNoYW5nQHN1c2UuY29tPgo+PiA+Cj4+ID4gVGhpcyBwYXRjaCBw
cmVwYXJlcyBmb3IgdXNpbmcgYW4gZW52aXJvbm1lbnQgYmxvY2sgc3RvcmVkIGluIGEgcmVzZXJ2
ZWQKPj4gPiBhcmVhIG9mIHRoZSBmaWxlc3lzdGVtLiBJdCBhZGRzIGEgY29uc3RhbnQgRU5WX0JU
UkZTX09GRlNFVCBhdCAyNTYgS2lCCj4+ID4gaW4gdGhlIEJ0cmZzIGhlYWRlci4gSXQgYWxzbyBp
bnRyb2R1Y2VzIHRoZSBmc19lbnZibGtfc3BlYyBhbmQgZnNfZW52YmxrCj4+ID4gc3RydWN0dXJl
cyB0b2dldGhlciB3aXRoIHRoZSBwcm9iZV9mc19lbnZibGsgZnVuY3Rpb24gdG8gaWRlbnRpZnkg
dGhlCj4+ID4gcm9vdCBmaWxlc3lzdGVtIGFuZCB0byBhdm9pZCBjb25maWd1cmF0aW9ucyB0aGF0
IGludm9sdmUgZGlza2ZpbHRlciBvcgo+PiA+IGNyeXB0b2Rpc2suCj4+ID4KPj4gPiBUaGUgcHJv
YmUgaXMgb25seSBpbnZva2VkIHdoZW4gZ3J1Yi1lZGl0ZW52IGlzIHdvcmtpbmcgb24gdGhlIGRl
ZmF1bHQKPj4gPiBlbnZpcm9ubWVudCBmaWxlIHBhdGguIFRoaXMgcmVzdHJpY3Rpb24gZW5zdXJl
cyB0aGF0IHByb2JpbmcgYW5kCj4+ID4gcG9zc2libGUgcmF3IGRldmljZSBhY2Nlc3MgYXJlIG5v
dCB0cmlnZ2VyZWQgZm9yIGFyYml0cmFyeSB1c2VyIHN1cHBsaWVkCj4+ID4gcGF0aHMsIGJ1dCBv
bmx5IGZvciB0aGUgc3RhbmRhcmQgZ3J1YmVudiBmaWxlLiBJbiB0aGF0IGNhc2UgdGhlIGNvZGUK
Pj4gPiBjaGVja3MgaWYgdGhlIGZpbGVuYW1lIGVxdWFscyBERUZBVUxUX0VOVkJMS19QQVRIIGFu
ZCB0aGVuIGNhbGxzCj4+ID4gcHJvYmVfZnNfZW52YmxrIHdpdGggZnNfZW52YmxrX3NwZWMuIFRo
ZSByZXN1bHQgaXMgc3RvcmVkIGluIHRoZSBnbG9iYWwKPj4gPiBmc19lbnZibGsgaGFuZGxlLiBB
dCB0aGlzIHN0YWdlIHRoZSBleHRlcm5hbCBlbnZpcm9ubWVudCBibG9jayBpcyBvbmx5Cj4+ID4g
ZGV0ZWN0ZWQgYW5kIHJlY29yZGVkLCBhbmQgdGhlIGJlaGF2aW9yIG9mIGdydWIgZWRpdGVudiBp
cyB1bmNoYW5nZWQuCj4+ID4KPj4gPiBTaWduZWQtb2ZmLWJ5OiBNaWNoYWVsIENoYW5nIDxtY2hh
bmdAc3VzZS5jb20+Cj4gCj4gV2VsbCB4c3RyZHVwKCkgYW5kIG90aGVyIHgqIGZ1bmN0aW9ucyBs
aWtlIHhtYWxsb2MoKSBhbmQgeGNhbGxvYygpCj4gYWxyZWFkeSBoYW5kbGUgdGhlIE5VTEwgY2hl
Y2ssIHNvIHdlIGRvIG5vdCBuZWVkIHRvIGFkZCByZXBldGl0aXZlIE5VTEwKPiBjaGVja3MgYW5k
IGVycm9yIGhhbmRsaW5nIGluIHRoZSBjb2RlLiBUaGlzIG1ha2VzIHRoZSBjb2RlIG1vcmUgY29u
Y2lzZQo+IGFuZCBsZXNzIHZlcmJvc2UgSU1ITy4KPiAKPiAKPiBJIGhvcGUgdGhlIGNsYXJpZmlj
YXRpb24gbWFrZXMgc2Vuc2UgdG8geW91Lgo+IAo+IFRoYW5rcywKPiBNaWNoYWVsCj4gCj4+IAo+
PiBSZWdhcmRzLAo+PiBBdm5pc2ggQ2hvdWhhbgoKSGkgTWljaGFlbCwKVGhhbmsgeW91IHNvIG11
Y2ggZm9yIHlvdXIgY2xhcmlmaWNhdGlvbiEKCkluIG15IG9waW5pb24sIHVzaW5nIGdydWJfKigp
IHdvdWxkIGJlIGJldHRlciBpbnN0ZWFkIG9mIHgqKCkuIE15IApzdWdnZXN0aW9uIGhlcmUgd2Fz
IG5vdCBhYm91dCBhZGRpbmcgYSBOVUxMIGNoZWNrLCBpdCB3YXMgYWJvdXQgIndlIGNhbiAKdXNl
IGdydWJfKigpIGFuZCBhZGQgYSBOVUxMIGNoZWNrIGluc3RlYWQgb2YgdXNpbmcgeCooKSIuIFVz
aW5nIGdydWJfKigpIAp3b3VsZCBiZSBzYWZlIQoKUmV2aWV3ZWQtYnk6wqBBdm5pc2jCoENob3Vo
YW7CoDxhdm5pc2hAbGludXguaWJtLmNvbT4KCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251
Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
