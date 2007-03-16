Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HS149-0000en-Eb
	for mharc-grub-devel@gnu.org; Thu, 15 Mar 2007 21:17:09 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HS147-0000Vv-5o
	for grub-devel@gnu.org; Thu, 15 Mar 2007 21:17:07 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HS145-0000UG-Lb
	for grub-devel@gnu.org; Thu, 15 Mar 2007 21:17:06 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HS145-0000U7-Ib
	for grub-devel@gnu.org; Thu, 15 Mar 2007 20:17:05 -0500
Received: from an-out-0708.google.com ([209.85.132.249])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <jerone@gmail.com>) id 1HS131-0007gi-DL
	for grub-devel@gnu.org; Thu, 15 Mar 2007 21:15:59 -0400
Received: by an-out-0708.google.com with SMTP id b8so373196ana
	for <grub-devel@gnu.org>; Thu, 15 Mar 2007 18:15:58 -0700 (PDT)
DKIM-Signature: a=rsa-sha1; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:mime-version:content-type;
	b=caOE9FTjcD4RGl0OHDRL1g9SXRxKj4i9dUcNkmL0T5s5sodIgJ4KwyzaEbgF/quYgcqZCaDLDoIayMtssAwkc1JynHAqxxH8MqjhUY4AqnvbosU5FdW+AvvPR03dcCLbSTvKCA1rr26Eb4tUrNQz7dUwsR0+WzqrdrufKhgNbfQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:mime-version:content-type;
	b=Xo18TQfy08eSftVokPdF7HGqOts4dJl5lt7y++TZpvjKMdAwZiTw80BmvMLSa1jTuhwxtrA32DEoPBkEVoCjJWr+8lYNXBvn870i11WY8DNmQHMd/6yxhcyyL45RdP00EEq1ortc/oz2vL/6MCTSQoKnAVL7K5nhEJV0ZWb40t4=
Received: by 10.100.154.13 with SMTP id b13mr1116227ane.1174007758295;
	Thu, 15 Mar 2007 18:15:58 -0700 (PDT)
Received: by 10.100.43.5 with HTTP; Thu, 15 Mar 2007 18:15:58 -0700 (PDT)
Message-ID: <9f50a7a00703151815t5f9956c6ke9f71c51693b72fe@mail.gmail.com>
Date: Thu, 15 Mar 2007 20:15:58 -0500
From: "Jerone Young" <jerone@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
MIME-Version: 1.0
Content-Type: multipart/mixed; 
	boundary="----=_Part_65275_30830912.1174007758250"
X-detected-kernel: Linux 2.6 (newer, 2)
Subject: [PATCH] [RESEND] More enhanced GNU GRUB program name transformations
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 16 Mar 2007 01:17:07 -0000

------=_Part_65275_30830912.1174007758250
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

This patch is derived from the patch sent earlier by Lubomir Kundrak.
What this patch adds is for library directories and directories in
/boot to be changed as well. So the user can easily launch

./configure --program-transform-name="s/grub/grub2/"

And the installed files (in this case for i386-pc) will be:

/usr/lib/grub2/i386-pc/*
/usr/local/sbin/grub2-emu
/usr/local/sbin/grub2-install
...etc

Also grub2-install place boot files in "/boot/grub2"

This allows easy integration into distributions as it allows grub2 to
sit side by side with a grub legacy install without issue. Giving
distributions a migration path.

Attached I have changes for i386-pc & powerpc . More then happy to do
the foot work for others to get this integrated.

Signed-off-by: Jerone Young <jerone@gmail.com>

------=_Part_65275_30830912.1174007758250
Content-Type: text/x-patch; name=ChangeLog.patch; charset=ANSI_X3.4-1968
Content-Transfer-Encoding: base64
X-Attachment-Id: f_ezbxtzsr
Content-Disposition: attachment; filename="ChangeLog.patch"

ZGlmZiAtciBkMTAzZjRkMTVlYWEgQ2hhbmdlTG9nCi0tLSBhL0NoYW5nZUxvZwlUaHUgTWFyIDE1
IDIwOjA1OjAyIDIwMDcgLTA1MDAKKysrIGIvQ2hhbmdlTG9nCVRodSBNYXIgMTUgMjA6MTA6MDgg
MjAwNyAtMDUwMApAQCAtMSwzICsxLDEwIEBAIDIwMDctMDMtMDUgIE1hcmNvIEdlcmFyZHMgIDxt
YXJjb0BnbnUub3IKKzIwMDctMDMtMTUgIEplcm9uZSBZb3VuZyA8amVyb25lQGdtYWlsLmNvbT4K
KworCSogY29uZmlndXJlLmFjOiBBZGQgYXJndW1lbnQgZm9yIGF1dG9jb25mIHRvIHVzZSB0cmFu
Zm9ybWF0aW9uIGFiaWxpdHkuCisJKiBNYWtlZmlsZS5pbjogQWRkIGF1dG9jb25mIHBhY2thZ2Ug
dHJhbnNmb3JtYXRpb24gY29kZS4KKwkqIHV0aWwvaTM4Ni9wYy9ncnViLWluc3RhbGwuaW46IExp
a2V3aXNlLgorCSogdXRpbC9wb3dlcnBjL2llZWUxMjc1L2dydWItaW5zdGFsbC5pbjogTGlrZXdp
c2UuCisKIDIwMDctMDMtMDUgIE1hcmNvIEdlcmFyZHMgIDxtYXJjb0BnbnUub3JnPgogCiAJKiBu
b3JtYWwvbWFpbi5jIChyZWFkX2NvbmZpZ19maWxlKTogV2hlbiAibWVudSIgaXMgbm90IHNldCwg
Y3JlYXRlCg==
------=_Part_65275_30830912.1174007758250
Content-Type: text/x-patch; 
	name=grub2-program-name-tranform-autoconfig.patch; 
	charset=ANSI_X3.4-1968
Content-Transfer-Encoding: base64
X-Attachment-Id: f_ezbxu617
Content-Disposition: attachment;
	filename="grub2-program-name-tranform-autoconfig.patch"


------=_Part_65275_30830912.1174007758250
Content-Type: text/x-patch; name=grub2-program-name-tranform-i386-pc.patch; 
	charset=ANSI_X3.4-1968
Content-Transfer-Encoding: base64
X-Attachment-Id: f_ezbxutvl
Content-Disposition: attachment;
	filename="grub2-program-name-tranform-i386-pc.patch"

ZGlmZiAtciBjY2E1NjVmM2MzOTggdXRpbC9pMzg2L3BjL2dydWItaW5zdGFsbC5pbgotLS0gYS91
dGlsL2kzODYvcGMvZ3J1Yi1pbnN0YWxsLmluCVN1biBGZWIgMTEgMDk6NDg6MzYgMjAwNyAtMDYw
MAorKysgYi91dGlsL2kzODYvcGMvZ3J1Yi1pbnN0YWxsLmluCVN1biBGZWIgMTEgMTM6NTU6MjYg
MjAwNyAtMDYwMApAQCAtMTgsNiArMTgsOCBAQAogIyBGb3VuZGF0aW9uLCBJbmMuLCA1MSBGcmFu
a2xpbiBTdCAtIFN1aXRlIDMzMCwgQm9zdG9uLCBNQSAwMjExMCwgVVNBLgogCiAjIEluaXRpYWxp
emUgc29tZSB2YXJpYWJsZXMuCit0cmFuc2Zvcm09IkBwcm9ncmFtX3RyYW5zZm9ybV9uYW1lQCIK
KwogcHJlZml4PUBwcmVmaXhACiBleGVjX3ByZWZpeD1AZXhlY19wcmVmaXhACiBzYmluZGlyPUBz
YmluZGlyQApAQCAtMjgsMTQgKzMwLDE0IEBAIFBBQ0tBR0VfVkVSU0lPTj1AUEFDS0FHRV9WRVJT
SU9OQAogUEFDS0FHRV9WRVJTSU9OPUBQQUNLQUdFX1ZFUlNJT05ACiB0YXJnZXRfY3B1PUB0YXJn
ZXRfY3B1QAogcGxhdGZvcm09QHBsYXRmb3JtQAotcGtnbGliZGlyPSR7bGliZGlyfS8ke1BBQ0tB
R0VfVEFSTkFNRX0vJHt0YXJnZXRfY3B1fS0ke3BsYXRmb3JtfQotCi1ncnViX3NldHVwPSR7c2Jp
bmRpcn0vZ3J1Yi1zZXR1cAotZ3J1Yl9ta2ltYWdlPSR7YmluZGlyfS9ncnViLW1raW1hZ2UKLWdy
dWJfbWtkZXZpY2VtYXA9JHtzYmluZGlyfS9ncnViLW1rZGV2aWNlbWFwCi1ncnViX3Byb2JlPSR7
c2JpbmRpcn0vZ3J1Yi1wcm9iZQorcGtnbGliZGlyPSR7bGliZGlyfS9gZWNobyAke1BBQ0tBR0Vf
VEFSTkFNRX0vJHt0YXJnZXRfY3B1fS0ke3BsYXRmb3JtfSB8IHNlZCAke3RyYW5zZm9ybX1gCisK
K2dydWJfc2V0dXA9JHtzYmluZGlyfS9gZWNobyBncnViLXNldHVwIHwgc2VkICR7dHJhbnNmb3Jt
fWAKK2dydWJfbWtpbWFnZT0ke2JpbmRpcn0vYGVjaG8gZ3J1Yi1ta2ltYWdlIHwgc2VkICR7dHJh
bnNmb3JtfWAKK2dydWJfbWtkZXZpY2VtYXA9JHtzYmluZGlyfS9gZWNobyBncnViLW1rZGV2aWNl
bWFwIHwgc2VkICR7dHJhbnNmb3JtfWAKK2dydWJfcHJvYmU9JHtzYmluZGlyfS9gZWNobyBncnVi
LXByb2JlIHwgc2VkICR7dHJhbnNmb3JtfWAKIHJvb3RkaXI9Ci1ncnViX3ByZWZpeD0vYm9vdC9n
cnViCitncnViX3ByZWZpeD1gZWNobyAvYm9vdC9ncnViIHwgc2VkICR7dHJhbnNmb3JtfWAKIG1v
ZHVsZXM9CiAKIGluc3RhbGxfZGV2aWNlPQpAQCAtMTMyLDcgKzEzNCw3IEBAIG5ldGJzZCogfCBv
cGVuYnNkKikKIG5ldGJzZCogfCBvcGVuYnNkKikKICAgICAjIEJlY2F1c2UgL2Jvb3QgaXMgdXNl
ZCBmb3IgdGhlIGJvb3QgYmxvY2sgaW4gTmV0QlNEIGFuZCBPcGVuQlNELCB1c2UgL2dydWIKICAg
ICAjIGluc3RlYWQgb2YgL2Jvb3QvZ3J1Yi4KLSAgICBncnViX3ByZWZpeD0vZ3J1YgorICAgIGdy
dWJfcHJlZml4PWBlY2hvIC9ncnViIHwgc2VkICR7dHJhbnNmb3JtfWAKICAgICBib290ZGlyPSR7
cm9vdGRpcn0KICAgICA7OwogKikKQEAgLTE0MSw3ICsxNDMsNyBAQCBuZXRic2QqIHwgb3BlbmJz
ZCopCiAgICAgOzsKIGVzYWMKIAotZ3J1YmRpcj0ke2Jvb3RkaXJ9L2dydWIKK2dydWJkaXI9JHti
b290ZGlyfS9gZWNobyBncnViIHwgc2VkICR7dHJhbnNmb3JtfWAKIGRldmljZV9tYXA9JHtncnVi
ZGlyfS9kZXZpY2UubWFwCiAKICMgQ2hlY2sgaWYgR1JVQiBpcyBpbnN0YWxsZWQuCg==
------=_Part_65275_30830912.1174007758250
Content-Type: text/x-patch; name=grub2-program-name-tranform-powerpc.patch; 
	charset=ANSI_X3.4-1968
Content-Transfer-Encoding: base64
X-Attachment-Id: f_ezbxvz2y
Content-Disposition: attachment;
	filename="grub2-program-name-tranform-powerpc.patch"

ZGlmZiAtciBjY2E1NjVmM2MzOTggdXRpbC9wb3dlcnBjL2llZWUxMjc1L2dydWItaW5zdGFsbC5p
bgotLS0gYS91dGlsL3Bvd2VycGMvaWVlZTEyNzUvZ3J1Yi1pbnN0YWxsLmluCVN1biBGZWIgMTEg
MDk6NDg6MzYgMjAwNyAtMDYwMAorKysgYi91dGlsL3Bvd2VycGMvaWVlZTEyNzUvZ3J1Yi1pbnN0
YWxsLmluCVN1biBGZWIgMTEgMTQ6MzA6NTYgMjAwNyAtMDYwMApAQCAtMjEsNiArMjEsOCBAQAog
IyBodHRwOi8vcHBjNjQtdXRpbHMub3psYWJzLm9yZyAuCiAKICMgSW5pdGlhbGl6ZSBzb21lIHZh
cmlhYmxlcy4KK3RyYW5zZm9ybT0iQHByb2dyYW1fdHJhbnNmb3JtX25hbWVAIgorCiBwcmVmaXg9
QHByZWZpeEAKIGV4ZWNfcHJlZml4PUBleGVjX3ByZWZpeEAKIHNiaW5kaXI9QHNiaW5kaXJACkBA
IC0zMCwxMSArMzIsMTEgQEAgUEFDS0FHRV9WRVJTSU9OPUBQQUNLQUdFX1ZFUlNJT05ACiBQQUNL
QUdFX1ZFUlNJT049QFBBQ0tBR0VfVkVSU0lPTkAKIHRhcmdldF9jcHU9QHRhcmdldF9jcHVACiBw
bGF0Zm9ybT1AcGxhdGZvcm1ACi1wa2dsaWJkaXI9JHtsaWJkaXJ9LyR7UEFDS0FHRV9UQVJOQU1F
fS8ke3RhcmdldF9jcHV9LSR7cGxhdGZvcm19Citwa2dsaWJkaXI9ICR7bGliZGlyfS9gZWNobyAk
e1BBQ0tBR0VfVEFSTkFNRX0vJHt0YXJnZXRfY3B1fS0ke3BsYXRmb3JtfSB8IHNlZCAke3RyYW5z
Zm9ybX1gCiAKLWdydWJfbWtpbWFnZT0ke2JpbmRpcn0vZ3J1Yi1ta2ltYWdlCitncnViX21raW1h
Z2U9JHtiaW5kaXJ9L2BlY2hvIGdydWItbWtpbWFnZSB8IHNlZCAke3RyYW5zZm9ybX1gCiByb290
ZGlyPQotZ3J1Yl9wcmVmaXg9L2Jvb3QvZ3J1YgorZ3J1Yl9wcmVmaXg9YGVjaG8gL2Jvb3QvZ3J1
YiB8IHNlZCAke3RyYW5zZm9ybX1gCiBtb2R1bGVzPQogCiBpbnN0YWxsX2RldmljZT0KQEAgLTEw
OSw3ICsxMTEsNyBAQCBmaQogCiAjIEluaXRpYWxpemUgdGhlc2UgZGlyZWN0b3JpZXMgaGVyZSwg
c2luY2UgUk9PVERJUiB3YXMgaW5pdGlhbGl6ZWQuCiBib290ZGlyPSR7cm9vdGRpcn0vYm9vdAot
Z3J1YmRpcj0ke2Jvb3RkaXJ9L2dydWIKK2dydWJkaXI9JHtib290ZGlyfS9gZWNobyBncnViIHwg
c2VkICR7dHJhbnNmb3JtfWAKIAogc2V0ICRncnViX21raW1hZ2UgZHVtbXkKIGlmIHRlc3QgLWYg
IiQxIjsgdGhlbgo=
------=_Part_65275_30830912.1174007758250--


