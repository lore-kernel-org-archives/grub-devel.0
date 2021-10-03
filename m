Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mX2x0-0000ql-0B
	for mharc-grub-devel@gnu.org; Sun, 03 Oct 2021 10:58:50 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:59110)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bit_coffee@163.com>)
 id 1mX2wx-0000pW-60
 for grub-devel@gnu.org; Sun, 03 Oct 2021 10:58:47 -0400
Received: from m12-11.163.com ([220.181.12.11]:57583)
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <bit_coffee@163.com>) id 1mX2wp-0001b7-Fd
 for grub-devel@gnu.org; Sun, 03 Oct 2021 10:58:42 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
 s=s110527; h=Date:From:Subject:Mime-Version:Message-ID; bh=f8593
 HJ+qQfIUnAGOLF0F5uWazDT+4DJUY4DSGbfk6Y=; b=MoPoySmG95n6HLI+JNVF8
 oiNkJOrEARVbtHkcOz/jQatHjnli54I8cjd15QUCSi7I7rgC4Hqz+d9uX8mgcUck
 Q73SQctQWW3P6g29h3hv2dVvP6GlssRiq/iF1vWWFbssNmkpyYlLmw2nsF7G157F
 uKkdtw7LBWDxtglw5O1o0k=
Received: from DESKTOP-P4A613O (unknown [117.89.22.118])
 by smtp7 (Coremail) with SMTP id C8CowAAHR5cuullhQTq0zw--.21115S2;
 Sun, 03 Oct 2021 22:11:59 +0800 (CST)
Date: Sun, 3 Oct 2021 22:11:59 +0800
From: "bit_coffee@163.com" <bit_coffee@163.com>
To: grub-devel <grub-devel@gnu.org>
Subject: Grub2 Password complexity and verification with the old password
X-Priority: 3
X-Has-Attach: no
X-Mailer: Foxmail 7.2.15.80[cn]
Mime-Version: 1.0
Message-ID: <202110032211576877114@163.com>
Content-Type: multipart/alternative;
 boundary="----=_001_NextPart425657873247_=----"
X-CM-TRANSID: C8CowAAHR5cuullhQTq0zw--.21115S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
 VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjxU2asUDUUUU
X-Originating-IP: [117.89.22.118]
X-CM-SenderInfo: 5elwsu5riivvi6rwjhhfrp/xtbByRghn11vmCo+nwABsP
Received-SPF: pass client-ip=220.181.12.11; envelope-from=bit_coffee@163.com;
 helo=m12-11.163.com
X-Spam_score_int: 30
X-Spam_score: 3.0
X-Spam_bar: +++
X-Spam_report: (3.0 / 5.0 requ) BAYES_50=0.8, DKIM_SIGNED=0.1, DKIM_VALID=-0.1,
 DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, MIME_CHARSET_FARAWAY=2.45, RCVD_IN_DNSWL_NONE=-0.0001,
 RCVD_IN_MSPIKE_H3=-0.01, RCVD_IN_MSPIKE_WL=-0.01, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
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
X-List-Received-Date: Sun, 03 Oct 2021 14:58:47 -0000

This is a multi-part message in MIME format.

------=_001_NextPart425657873247_=----
Content-Type: text/plain;
	charset="GB2312"
Content-Transfer-Encoding: base64

SGmjrA0KQ3VycmVudGx5LCB3aGVuIGNoYW5naW5nIHRoZSBHUlVCMiBwYXNzd29yZCwgdGhlIG9s
ZCBwYXNzd29yZCBpcyBub3QgdmVyaWZpZWQgYW5kIHRoZSBwYXNzd29yZCBjb21wbGV4aXR5IGlz
IG5vdCBjaGVja2VkLiBBcyBhIHJlc3VsdCwgdGhlIEdSVUIyIHBhc3N3b3JkIG1heSBiZSBjcmFj
a2VkIGJ5IGJydXRlIGZvcmNlLiBEb2VzIHRoZSBjb21tdW5pdHkgaGF2ZSBhbnkgZGV2ZWxvcG1l
bnQgcGxhbnMgZm9yIHRoaXM/IFJlY2VudGx5IEkgaGF2ZSBiZWVuIHRyeWluZyB0byBkZXZlbG9w
IGNvZGUgdG8gdmVyaWZ5IHRoZSBjb21wbGV4aXR5IG9mIHRoZSBuZXcgcGFzc3dvcmQgYW5kIHRv
IHZlcmlmeSB0aGUgb2xkIHBhc3N3b3JkIG9mIHVzZXIuY2ZnIHdoZW4gY2hhbmdpbmcgdGhlIHBh
c3N3b3JkLiBJIGhvcGUgdG8gcHJlc2VudCBpdCB0byB0aGUgY29tbXVuaXR5Lg0KDQp0aGFua3MN
Cg0KDQoNCmJpdF9jb2ZmZWVAMTYzLmNvbQ0K

------=_001_NextPart425657873247_=----
Content-Type: text/html;
	charset="GB2312"
Content-Transfer-Encoding: quoted-printable

<html><head><meta http-equiv=3D"content-type" content=3D"text/html; charse=
t=3DGB2312"><style>body { line-height: 1.5; }body { font-size: 10.5pt; fon=
t-family: 'Microsoft YaHei UI'; color: rgb(0, 0, 0); line-height: 1.5; }</=
style></head><body>=0A<div><span style=3D"font-size: 15px;"><span></span>H=
i=A3=AC</span></div><div><span style=3D"font-size: 15px;"><span data-secti=
on=3D"0" data-sentence=3D"0" data-group=3D"0-0" class=3D"tgt" style=3D"box=
-sizing: border-box; min-height: 26px; line-height: 25.9875px; text-align:=
 justify; widows: auto;">Currently, when changing the GRUB2 password, the =
old password is not verified and the password complexity is not checked. A=
s a result, the GRUB2 password may be cracked by brute force.</span><span =
data-section=3D"0" data-sentence=3D"1" data-group=3D"0-1" class=3D"tgt" st=
yle=3D"box-sizing: border-box; min-height: 26px; line-height: 25.9875px; t=
ext-align: justify; widows: auto;">&nbsp;Does the community have any devel=
opment plans for this?</span><span data-section=3D"0" data-sentence=3D"2" =
data-group=3D"0-2" class=3D"tgt" style=3D"box-sizing: border-box; min-heig=
ht: 26px; line-height: 25.9875px; text-align: justify; widows: auto;">&nbs=
p;Recently I have been trying to develop code to verify the complexity of =
the new password and to verify the old password of user.cfg when changing =
the password.</span><span data-section=3D"0" data-sentence=3D"3" data-grou=
p=3D"0-3" class=3D"tgt" style=3D"box-sizing: border-box; min-height: 26px;=
 line-height: 25.9875px; text-align: justify; widows: auto;">&nbsp;I hope =
to present it to the community.</span></span></div><div><span style=3D"fon=
t-size: 15px;"><span data-section=3D"0" data-sentence=3D"3" data-group=3D"=
0-3" class=3D"tgt" style=3D"box-sizing: border-box; min-height: 26px; line=
-height: 25.9875px; text-align: justify; widows: auto;"><br></span></span>=
</div><div><span style=3D"font-size: 15px;"><span data-section=3D"0" data-=
sentence=3D"3" data-group=3D"0-3" class=3D"tgt" style=3D"box-sizing: borde=
r-box; min-height: 26px; line-height: 25.9875px; text-align: justify; wido=
ws: auto;">thanks</span></span></div>=0A<div><br></div><hr style=3D"width:=
 210px; height: 1px;" color=3D"#b5c4df" size=3D"1" align=3D"left">=0A<div>=
<span><div style=3D"MARGIN: 10px; FONT-FAMILY: verdana; FONT-SIZE: 10pt"><=
div>bit_coffee@163.com</div></div></span></div>=0A</body></html>
------=_001_NextPart425657873247_=------


