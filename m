Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 329E0E7F154
	for <grub-devel@archiver.kernel.org>; Wed, 27 Sep 2023 02:58:06 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qlKkG-0007do-V5; Tue, 26 Sep 2023 22:57:48 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <caoxingk@qq.com>) id 1qlKkF-0007dY-4n
 for grub-devel@gnu.org; Tue, 26 Sep 2023 22:57:47 -0400
Received: from out162-62-57-137.mail.qq.com ([162.62.57.137])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <caoxingk@qq.com>) id 1qlKk7-00040H-FV
 for grub-devel@gnu.org; Tue, 26 Sep 2023 22:57:46 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
 t=1695783451; bh=8JnEYZtIWstGOTkjZGRu7q31i8Z2AFwomq105Xrj5WU=;
 h=In-Reply-To:References:From:Subject:Date:To;
 b=qgKhHvyhKAgJiJWruZvUwfgUANfQ505MSS7vm4OKssP1yDRBadFIyU1iTGmC/iQLi
 gudNugatuO2BlB1JVn3Z+qbX6OmLvd0L7DC8vBkcWTeRXySAbuBhvGn5lGzOQv8aTD
 dEYix5nBTr+f3EtV5yfMJuxq1UPrDve5VVhWpKBE=
X-QQ-FEAT: zaIfg0hwV2qIr1cRyb/3r8rZadhZqn1X
X-QQ-SSF: 00010000000000F0000000000000
X-QQ-XMRINFO: MSVp+SPm3vtS1Vd6Y4Mggwc=
X-QQ-XMAILINFO: MvBKtgduchMIZtioO6U/7z5/OCY0R12R3ZTYMAcz0ndEh/DAkVl1JSmvvgcgPH
 878IYJZwnZsn3LyswJnnT3V/GzML41vhxfmrdaJjQEYBJ8YBdNEYersPAnMmP8iEnhEgYToM/CtQj
 s3WN3R6L7vfg6wTJBB6L+RZyS7RufCkaTRl9XmFiTqxKh1QLKon0WPtaCsMWfNgDQG35JvvpFBK73
 S4p9lQ1zFUadh+/wOxlTnb7leunOaWGA9dxi6S20e3MNcUlbo6yyOIeZev5GZEZ7mRFekD3SEQ47t
 m6x+OAFg1C6ToPg5xLsxdEwV0V4+sdwM7eCLVE3JHZFrE8aYLQFzm3zMtE1rjVfSWdjbqGHbz9iTH
 iabe88SwLeO2GbGeek+KIjsXYsxILcQ8t625GI/BxXBLyskMq5FDI1WYtW49my07ujQJWvkF2qvUV
 lSDd37pfDL/0WtH7+QpGtKNnFSExTE2K74yXK+AclrVA2MjN8N7wECXHIPe05Luzcjv5717CX6r0H
 GC5e5X2XFd3yNw0bX6JgpZeKafg6euRLLRbKTHmLWvcd3WLf8tBWIov20fYfZtfOZ/JVXM+ud/7ag
 ju4qbG533LzqSuSu8szAbOpXFXqBpAoIjM9is/zsKjeTyxx49aJkWMe/SeJ3zYOvf4KB+YiI1iXwh
 4Du0kDW83O33xtZBZHS0VYy+iupVqSmERPRNBoV78GoeXT1ZFTkPAiPIGqxN1Wf4WvQv0c4aOybwt
 A8yQIR0xowWItH74xBdVGTKgcqv0kaidkAmxIrqPL2O14kcqZlb24/7aar6Rq6N0o3AJVjTJszUyl
 bmz+g0Qz8/c75QbYw6FVcRp/oEf8K6xyqqt1O6BvH9fwES7q4fUBit+LOT1zn0CZGq2AMApq/IF+8
 ENuNv7krVIDk8HqxT55zzw5MesZzmV3XrHV/xBqBYqcYJCbPdpMpdS7IFMkwN3kJG818ZJkXN4XwF
 TkAd+KA2FOX90a06Dm04rFa8m7GaRO/rckkK2qEw==
X-HAS-ATTACH: no
X-QQ-BUSINESS-ORIGIN: 2
X-Originating-IP: 255.65.251.203
In-Reply-To: <CAJ0EP41XbE2Qtvb100gxg_gjAYVqgiz0HgBz-zn3aAZMbaB+NQ@mail.gmail.com>
References: <tencent_81DD38595C658EB592052C6ED0DCC476A307@qq.com>
 <CAJ0EP41XbE2Qtvb100gxg_gjAYVqgiz0HgBz-zn3aAZMbaB+NQ@mail.gmail.com>
X-QQ-STYLE: 
X-QQ-mid: webmail540t1695783011t6062777
Subject: Re: How Linus distro like Fedora named all utilities binary file
 prefixed with grub2-*
Mime-Version: 1.0
Date: Wed, 27 Sep 2023 10:50:11 +0800
X-Priority: 3
Message-ID: <tencent_FDEFDAB1769F649B9447D6B2165AB8BB7209@qq.com>
X-QQ-MIME: TCMime 1.0 by Tencent
X-Mailer: QQMail 2.x
X-QQ-Mailer: QQMail 2.x
To: grub-devel@gnu.org
Received-SPF: pass client-ip=162.62.57.137; envelope-from=caoxingk@qq.com;
 helo=out162-62-57-137.mail.qq.com
X-Spam_score_int: 21
X-Spam_score: 2.1
X-Spam_bar: ++
X-Spam_report: (2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1, DKIM_VALID=-0.1,
 DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 FROM_EXCESS_BASE64=0.001, HELO_DYNAMIC_IPADDR=1.951, HTML_MESSAGE=0.001,
 NO_FM_NAME_IP_HOSTN=0.001, RCVD_ILLEGAL_IP=1.3, RCVD_IN_DNSWL_NONE=-0.0001,
 RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001, RDNS_DYNAMIC=0.982,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
From: document via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: =?ISO-8859-1?B?ZG9jdW1lbnQ=?= <caoxingk@qq.com>
Content-Type: multipart/mixed; boundary="===============1597510516419027155=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

This is a multi-part message in MIME format.

--===============1597510516419027155==
Content-Type: multipart/alternative;
	boundary="----=_NextPart_65139863_16DEA410_230DEFFF"
Content-Transfer-Encoding: 8Bit

This is a multi-part message in MIME format.

------=_NextPart_65139863_16DEA410_230DEFFF
Content-Type: text/plain;
	charset="ISO-8859-1"
Content-Transfer-Encoding: base64

Jmd0OyZndDsgSGksDQomZ3Q7Jmd0Ow0KJmd0OyZndDsgQW55b25lIHRlYWNoIG1lIGhvdyBn
cnViIDIgYnVpbGQgZnJvbSBzb3VyY2UgYnV0IGFsbCB1dGlsaXRpZXMgYmluYXJ5IGZpbGUg
d2lsbCBwcmVmaXhlZCB3aXRoIGdydWIyLSosDQomZ3Q7Jmd0OyBlLmcgL3Vzci9iaW4vZ3J1
Yi1ta2ltYWdlIHdpbGwgaW5zdGFsbGVkIGFzIC91c3IvYmluL2dydWIyLW1raW1hZ2UsIHll
cywgRmVkb3JhIGRpZCBpdC4NCiZndDsmZ3Q7DQomZ3Q7Jmd0OyBJJ3ZlIGNoZWNrZWQgc29t
ZSB3ZWIgcGFnZXMgZXNwZWNpYWxseSAiaHR0cHM6Ly9zcmMuZmVkb3JhcHJvamVjdC5vcmcv
cnBtcy9ncnViMi90cmVlL3Jhd2hpZGUiDQomZ3Q7Jmd0OyBidXQgSSBjYW4gbm90IGZpbmQg
b3V0IGhvdyBSZWRoYXQgbGV0IEdSVUIgMiB1dGlsaXRpZXMgYWxsIHByZWZpeGVkIHdpdGgg
J2dydWIyJyhzdWNoIGFzIGdydWItbWtpbWFnZQ0KJmd0OyZndDsgY2hhbmdlZCB0byBncnVi
Mi1ta2ltYWdlIGFzIEkgc2FpZCBhYm92ZSksIGl0IGlzIHRvbyBtdWNoIG5vaXNlIGFuZCBo
YXJkIGZvciBtZSB0byBmaW5kIHRoZSBleHBlY3RlZCBsaW5lcy4NCiZndDsmZ3Q7DQomZ3Q7
Jmd0OyBPbmUgbW9yZSB0aGluZywgSSBhbSBub3QgdGFsa2luZyBhYm91dCBncnViIGxlYWN5
IGFuZCBzb3JyeSBhYm91dCBteSBwb29yIEVuZ2xpc2ggOlANCg0KJmd0OyBJdCdzIGxpa2Vs
eSBkb25lIGJ5IHBhc3NpbmcgLS1wcm9ncmFtLXRyYW5zZm9ybS1uYW1lIHRvIGNvbmZpZ3Vy
ZS4gRm9yIGV4YW1wbGU6DQomZ3Q7IC4vY29uZmlndXJlIC0tcHJvZ3JhbS10cmFuc2Zvcm0t
bmFtZT0icyxncnViLGdydWIyLCINCg0KV293LCB0aGF0cyBpdCEgVGhhbmtzIGEgbG90Lg0K
DQomZ3Q7IFdlIHVzZWQgdG8gZG8gdGhhdCBvbiBHZW50b28sIGJ1dCBzd2l0Y2hlZCBiYWNr
IHRvIHRoZSAiZ3J1Yi0iIG5hbWVzIGENCiZndDsgZmV3IHllYXJzIGFnby4NCg0KDQpDaGFu
Z2VzIGxpa2UgdGhpcyBzaXR1YXRpb24gYWx3YXlzIHByZWZlciBsb29rcyBsaWtlIGEgam9r
ZSBmb3IgbmV3YmllLA0KYW5kIHRoZSB3b3JsZCBhbHdheXMgY2hhbmdlLA0KYnV0IGtpbmQg
aGVhcnQgY29tbXVuaXRlIHBlb3BsZSBsaWtlIHlvdSBoZWxwIG5ld2JpZSBncm93aW5nIHVw
Lg0KDQoNClRoYW5rcyBhZ2Fpbi4=

------=_NextPart_65139863_16DEA410_230DEFFF
Content-Type: text/html;
	charset="ISO-8859-1"
Content-Transfer-Encoding: base64

PG1ldGEgaHR0cC1lcXVpdj0iQ29udGVudC1UeXBlIiBjb250ZW50PSJ0ZXh0L2h0bWw7IGNo
YXJzZXQ9R0IxODAzMCI+PGRpdj4mZ3Q7Jmd0OyBIaSw8L2Rpdj48ZGl2IHN0eWxlPSJwb3Np
dGlvbjogcmVsYXRpdmU7Ij4mZ3Q7Jmd0Ozxicj4mZ3Q7Jmd0OyBBbnlvbmUgdGVhY2ggbWUg
aG93IGdydWIgMiBidWlsZCBmcm9tIHNvdXJjZSBidXQgYWxsIHV0aWxpdGllcyBiaW5hcnkg
ZmlsZSB3aWxsIHByZWZpeGVkIHdpdGggZ3J1YjItKiw8YnI+Jmd0OyZndDsgZS5nIC91c3Iv
YmluL2dydWItbWtpbWFnZSB3aWxsIGluc3RhbGxlZCBhcyAvdXNyL2Jpbi9ncnViMi1ta2lt
YWdlLCB5ZXMsIEZlZG9yYSBkaWQgaXQuPGJyPiZndDsmZ3Q7PGJyPiZndDsmZ3Q7IEkndmUg
Y2hlY2tlZCBzb21lIHdlYiBwYWdlcyBlc3BlY2lhbGx5ICJodHRwczovL3NyYy5mZWRvcmFw
cm9qZWN0Lm9yZy9ycG1zL2dydWIyL3RyZWUvcmF3aGlkZSI8YnI+Jmd0OyZndDsgYnV0IEkg
Y2FuIG5vdCBmaW5kIG91dCBob3cgUmVkaGF0IGxldCBHUlVCIDIgdXRpbGl0aWVzIGFsbCBw
cmVmaXhlZCB3aXRoICdncnViMicoc3VjaCBhcyBncnViLW1raW1hZ2U8YnI+Jmd0OyZndDsg
Y2hhbmdlZCB0byBncnViMi1ta2ltYWdlIGFzIEkgc2FpZCBhYm92ZSksIGl0IGlzIHRvbyBt
dWNoIG5vaXNlIGFuZCBoYXJkIGZvciBtZSB0byBmaW5kIHRoZSBleHBlY3RlZCBsaW5lcy48
YnI+Jmd0OyZndDs8YnI+Jmd0OyZndDsgT25lIG1vcmUgdGhpbmcsIEkgYW0gbm90IHRhbGtp
bmcgYWJvdXQgZ3J1YiBsZWFjeSBhbmQgc29ycnkgYWJvdXQgbXkgcG9vciBFbmdsaXNoIDpQ
PGJyPjxicj4mZ3Q7IEl0J3MgbGlrZWx5IGRvbmUgYnkgcGFzc2luZyAtLXByb2dyYW0tdHJh
bnNmb3JtLW5hbWUgdG8gY29uZmlndXJlLiBGb3IgZXhhbXBsZTo8YnI+Jmd0OyAuL2NvbmZp
Z3VyZSAtLXByb2dyYW0tdHJhbnNmb3JtLW5hbWU9InMsZ3J1YixncnViMiwiPGJyPjxicj5X
b3csIHRoYXRzIGl0ISBUaGFua3MgYSBsb3QuPGJyPjxicj4mZ3Q7IFdlIHVzZWQgdG8gZG8g
dGhhdCBvbiBHZW50b28sIGJ1dCBzd2l0Y2hlZCBiYWNrIHRvIHRoZSAiZ3J1Yi0iIG5hbWVz
IGE8YnI+Jmd0OyBmZXcgeWVhcnMgYWdvLjxicj48YnI+PC9kaXY+PGRpdiBzdHlsZT0icG9z
aXRpb246IHJlbGF0aXZlOyI+Q2hhbmdlcyBsaWtlIHRoaXMgc2l0dWF0aW9uIGFsd2F5cyBw
cmVmZXIgbG9va3MgbGlrZSBhIGpva2UgZm9yIG5ld2JpZSw8L2Rpdj48ZGl2IHN0eWxlPSJw
b3NpdGlvbjogcmVsYXRpdmU7Ij5hbmQgdGhlIHdvcmxkIGFsd2F5cyBjaGFuZ2UsPC9kaXY+
PGRpdiBzdHlsZT0icG9zaXRpb246IHJlbGF0aXZlOyI+YnV0IGtpbmQgaGVhcnQgY29tbXVu
aXRlIHBlb3BsZSBsaWtlIHlvdSBoZWxwIG5ld2JpZSBncm93aW5nIHVwLjwvZGl2PjxkaXYg
c3R5bGU9InBvc2l0aW9uOiByZWxhdGl2ZTsiPjxicj48L2Rpdj48ZGl2IHN0eWxlPSJwb3Np
dGlvbjogcmVsYXRpdmU7Ij5UaGFua3MgYWdhaW4uPC9kaXY+

------=_NextPart_65139863_16DEA410_230DEFFF--



--===============1597510516419027155==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============1597510516419027155==--


