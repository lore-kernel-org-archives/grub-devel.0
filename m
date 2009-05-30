Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MAPnB-0001Dk-Np
	for mharc-grub-devel@gnu.org; Sat, 30 May 2009 10:44:13 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MAPn9-0001DX-Rl
	for grub-devel@gnu.org; Sat, 30 May 2009 10:44:11 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MAPn4-0001Cx-8H
	for grub-devel@gnu.org; Sat, 30 May 2009 10:44:10 -0400
Received: from [199.232.76.173] (port=32896 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MAPn4-0001Cu-52
	for grub-devel@gnu.org; Sat, 30 May 2009 10:44:06 -0400
Received: from mail-bw0-f161.google.com ([209.85.218.161]:45726)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MAPn3-0006pb-LI
	for grub-devel@gnu.org; Sat, 30 May 2009 10:44:05 -0400
Received: by bwz5 with SMTP id 5so7304921bwz.42
	for <grub-devel@gnu.org>; Sat, 30 May 2009 07:44:04 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type;
	bh=O7jJs6ynaM8chM0Chyvfs3iukhyBnZnxdIHUps8BeiY=;
	b=TRKC2GMKHiTNAl+sPALUWtw7yEXE0DNTz0eLEukgmi3t7ia34G62UxyW6I9DRFQekM
	ZZDOcA2iuu8DlDJdIGlBLUM2FlL5QMjRjqfd26dQn+QGjNQfm5S7p53/BIP/J1VCApOv
	En7ncGAwQ/rxDMJQNB2Ln9uBjCVnW+cmiHKcM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=sqoria9fDBwx3K7RXXGDz9fXvRzIcWJpiH6qagnpfK20q9CCQw9cy/3j13SVvb8w2p
	fX9feGgg3P7Qd2DI9NqWziQu9Sc8akIoZHT2A/JED/wcKrEU+m/RNTA3N4AZeo0vp90W
	mNazaLzMBYXSMxY4GnCGLIOVOCs01w/YKOtYI=
MIME-Version: 1.0
Received: by 10.204.120.193 with SMTP id e1mr3601709bkr.147.1243694644863; 
	Sat, 30 May 2009 07:44:04 -0700 (PDT)
Date: Sat, 30 May 2009 16:44:04 +0200
Message-ID: <d7ead6de0905300744v64b3e62dg5baeca1a42ac578b@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=001636c5a2d9842289046b223986
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: [PATCH 4/18] Simplify sed script and make awk script more robust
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
X-List-Received-Date: Sat, 30 May 2009 14:44:12 -0000

--001636c5a2d9842289046b223986
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

sed on apple's platform is more limited here is workaround. awk needs
a check not to make module depend on itself in some cases

-- 
Regards
Vladimir 'phcoder' Serbinenko

--001636c5a2d9842289046b223986
Content-Type: text/x-patch; charset=US-ASCII; name="04_sed.diff"
Content-Disposition: attachment; filename="04_sed.diff"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_fvcfmub60

ZGlmZiAtLWdpdCBhL01ha2VmaWxlLmluIGIvTWFrZWZpbGUuaW4KaW5kZXggY2Q3OWIwYi4uZTAw
ZjljMyAxMDA2NDQKLS0tIGEvTWFrZWZpbGUuaW4KKysrIGIvTWFrZWZpbGUuaW4KQEAgLTIxMyw3
ICsyMTMsNyBAQCBpbnN0YWxsLWxvY2FsOiBhbGwKIAlmb3IgZmlsZSBpbiAkJGxpc3Q7IGRvIFwK
IAkgIGlmIHRlc3QgLWYgIiQkZmlsZSI7IHRoZW4gZGlyPTsgZWxzZSBkaXI9IiQoc3JjZGlyKS8i
OyBmaTsgXAogCSAgZGVzdD0iYGVjaG8gJCRmaWxlIHwgc2VkICdzLGluY2x1ZGUvLCwnYCI7IFwK
LQkgIGRlc3RkaXI9ImBlY2hvICQkZGVzdCB8IHNlZCAncyxcKF5cfC9cKVteL10qJCQsLGcnYCI7
IFwKKwkgIGRlc3RkaXI9ImBlY2hvICQkZGVzdCB8IHNlZCAncyxbXi9dKiQkLCxnJ2AiOyBcCiAJ
ICAkKG1raW5zdGFsbGRpcnMpICQoREVTVERJUikkKGluY2x1ZGVkaXIpLyQkZGVzdGRpcjsgXAog
CSAgaWYgdGVzdCAtZiAiJCRkaXIkJGZpbGUiOyB0aGVuIFwKIAkgICAgJChJTlNUQUxMX0RBVEEp
ICQkZGlyJCRmaWxlICQoREVTVERJUikkKGluY2x1ZGVkaXIpLyQkZGVzdDsgXApkaWZmIC0tZ2l0
IGEvZ2VuY21kbGlzdC5zaCBiL2dlbmNtZGxpc3Quc2gKaW5kZXggNWQzODk3Yy4uN2YyNTQ5MCAx
MDA2NDQKLS0tIGEvZ2VuY21kbGlzdC5zaAorKysgYi9nZW5jbWRsaXN0LnNoCkBAIC0xNyw0ICsx
Nyw2IEBAIG1vZHVsZT0kMQogCiBncmVwIC12ICJeIyIgfCBzZWQgLW4gXAogIC1lICIvZ3J1Yl9y
ZWdpc3Rlcl9jb21tYW5kICooICpcIi97cy8uKiggKlwiXChbXlwiXSpcKVwiLiovXDE6ICRtb2R1
bGUvO3A7fSIgXAotIC1lICIvXChncnViX3JlZ2lzdGVyX2V4dGNtZFx8Z3J1Yl9yZWdpc3Rlcl9j
b21tYW5kX3AxXCkgKiggKlwiL3tzLy4qKCAqXCJcKFteXCJdKlwpXCIuKi8qXDE6ICRtb2R1bGUv
O3A7fSIKKyAtZSAiL2dydWJfcmVnaXN0ZXJfZXh0Y21kICooICpcIi97cy8uKiggKlwiXChbXlwi
XSpcKVwiLiovKlwxOiAkbW9kdWxlLztwO30iIFwKKyAtZSAiL2dydWJfcmVnaXN0ZXJfY29tbWFu
ZF9wMSAqKCAqXCIve3MvLiooICpcIlwoW15cIl0qXClcIi4qLypcMTogJG1vZHVsZS87cDt9Igor
CmRpZmYgLS1naXQgYS9nZW5tb2RkZXAuYXdrIGIvZ2VubW9kZGVwLmF3awppbmRleCBjMDc5YjM2
Li41YjliYzYyIDEwMDY0NAotLS0gYS9nZW5tb2RkZXAuYXdrCisrKyBiL2dlbm1vZGRlcC5hd2sK
QEAgLTUwLDcgKzUwLDcgQEAgRU5EIHsKICAgICBmb3IgKGkgaW4gZGVwbW9kcykgewogICAgICAg
ZGVwbW9kID0gZGVwbW9kc1tpXTsKICAgICAgICMgSWdub3JlIGtlcm5lbCwgYXMgYWx3YXlzIGxv
YWRlZC4KLSAgICAgIGlmIChkZXBtb2QgIT0gImtlcm5lbCIpCisgICAgICBpZiAoZGVwbW9kICE9
ICJrZXJuZWwiICYmIGRlcG1vZCAhPSBtb2QpCiAJdW5pcW1vZHNbZGVwbW9kXSA9IDE7CiAgICAg
fQogICAgIG1vZGxpc3QgPSAiIgo=
--001636c5a2d9842289046b223986--


