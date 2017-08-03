Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ddIid-0002O0-EL
	for mharc-grub-devel@gnu.org; Thu, 03 Aug 2017 12:11:27 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:45531)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <pete@akeo.ie>) id 1ddIib-0002MR-KC
	for grub-devel@gnu.org; Thu, 03 Aug 2017 12:11:26 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <pete@akeo.ie>) id 1ddIia-0006P5-En
	for grub-devel@gnu.org; Thu, 03 Aug 2017 12:11:25 -0400
Received: from mail-wm0-x234.google.com ([2a00:1450:400c:c09::234]:38054)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <pete@akeo.ie>) id 1ddIia-0006NB-4f
	for grub-devel@gnu.org; Thu, 03 Aug 2017 12:11:24 -0400
Received: by mail-wm0-x234.google.com with SMTP id m85so19572481wma.1
	for <grub-devel@gnu.org>; Thu, 03 Aug 2017 09:11:24 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=akeo-ie.20150623.gappssmtp.com; s=20150623;
	h=to:from:subject:message-id:date:user-agent:mime-version
	:content-language;
	bh=rBbCd7TKIkYXH966W1KiD/vsS0YSCqqGZgkfK3ggX5A=;
	b=Z94mclQk42zFCU9mdZ1jEsq5zz3/f3KHrmd5g2mBCVoZKNMbHdfsnJlOdkRkQMPm0F
	RpZNydiJcfO7Fg3MREsK8mqQl7+yOt4yPQZmMQLyX20AsjaRu3R+8mT6Sz01Sb4U0Aut
	koGuQIK7mpD9oyUsUn56F6aejoCKKBbIexMD6BGsUw29fUPstx6Y2UzooHAkqsYY9O4b
	SHLQBmKvlkkX02h0BXeoVB6q+yBwC4mR1KAbcEF2GmjRQ6/XmWNJbLCBxI0p97m4iY9B
	BQg8Pw9SE3QAfdcQbrpXY5rfv3a9bYKkR9vEeQBvE34aJvVK147iiEWmvPNlYI3K9klz
	8mNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:to:from:subject:message-id:date:user-agent
	:mime-version:content-language;
	bh=rBbCd7TKIkYXH966W1KiD/vsS0YSCqqGZgkfK3ggX5A=;
	b=rO5Ktz9zZOUA3egxlH9ChOYxYgD15fHSDqVGJycPl+9uC+7WapTFJPCgO6X8MW7tlf
	Mx+MXjcafxEcLjVWjQMeLd7BUNMKdrORc0zpOm3jwyBuheKxEgVKC2+1AXImP+6VBuh6
	ar06MFnsU5TbgYUDNLVtIR/rNRvD2baM1/Uqzs970tB14X6AALj7DdvR1Z7S0TLu8wWm
	DvCoXotGrN4bNqSrA203E5GNEtDk1sZPKxBHCzco8141ZdmJOSAshRWT/AhEBTM1bPUN
	NogWjWBUhtYYkbwEYY9/emXXKn3fsTnwNCMWfXr4C1S5adzIrhxFZwZcNwFG4vmI2V8F
	ofmg==
X-Gm-Message-State: AIVw111OPENCC0VJ/qRcg7pTuia6sOv2PqKzNeWXYsMIs8ZaRPd4qatN
	87mgE5XmFkkRwdmu24Mslw==
X-Received: by 10.80.167.65 with SMTP id h59mr2356714edc.142.1501776682994;
	Thu, 03 Aug 2017 09:11:22 -0700 (PDT)
Received: from [10.0.0.101] ([84.203.49.69])
	by smtp.googlemail.com with ESMTPSA id
	h28sm1224698ede.56.2017.08.03.09.11.22 for <grub-devel@gnu.org>
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Thu, 03 Aug 2017 09:11:22 -0700 (PDT)
To: grub-devel@gnu.org
From: Pete Batard <pete@akeo.ie>
Subject: [PATCH 3/3] io: add a GZ prefix to gzio specific defines
Message-ID: <c17e6c33-ca28-de38-8832-c5c46a728bb8@akeo.ie>
Date: Thu, 3 Aug 2017 17:11:21 +0100
User-Agent: Mozilla/5.0 (Windows NT 10.0; WOW64; rv:52.0) Gecko/20100101
	Thunderbird/52.2.1
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="------------C995A85C3E8ED944101D2D4E"
Content-Language: en-GB
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:400c:c09::234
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
X-List-Received-Date: Thu, 03 Aug 2017 16:11:26 -0000

This is a multi-part message in MIME format.
--------------C995A85C3E8ED944101D2D4E
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Transfer-Encoding: 7bit

Regards,

/Pete

--------------C995A85C3E8ED944101D2D4E
Content-Type: text/plain; charset=UTF-8;
 name="0003-io-add-a-GZ-prefix-to-gzio-specific-defines.patch"
Content-Transfer-Encoding: base64
Content-Disposition: inline;
 filename="0003-io-add-a-GZ-prefix-to-gzio-specific-defines.patch"

RnJvbSAzMzFlYzNmNzU2N2YzZjg2ZTRkNGQ3OGZkMTczMDc5ZDM5ZDRlYjhkIE1vbiBTZXAg
MTcgMDA6MDA6MDAgMjAwMQpGcm9tOiBQZXRlIEJhdGFyZCA8cGV0ZUBha2VvLmllPgpEYXRl
OiBUaHUsIDMgQXVnIDIwMTcgMTY6MjA6MzEgKzAxMDAKU3ViamVjdDogW1BBVENIIDMvM10g
aW86IGFkZCBhIEdaIHByZWZpeCB0byBnemlvIHNwZWNpZmljIGRlZmluZXMKCiogVGhpcyBp
cyBkb25lIHRvIGF2b2lkIGEgY29uZmxpY3Qgd2l0aCBhIFBBQ0tFRCBkZWZpbmUgaW4gdGhl
IEVESzIKLS0tCiBncnViLWNvcmUvaW8vZ3ppby5jIHwgNDAgKysrKysrKysrKysrKysrKysr
KystLS0tLS0tLS0tLS0tLS0tLS0tLQogMSBmaWxlIGNoYW5nZWQsIDIwIGluc2VydGlvbnMo
KyksIDIwIGRlbGV0aW9ucygtKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9pby9nemlvLmMg
Yi9ncnViLWNvcmUvaW8vZ3ppby5jCmluZGV4IDBmMmVhNmIuLjE1MGUyNTAgMTAwNjQ0Ci0t
LSBhL2dydWItY29yZS9pby9nemlvLmMKKysrIGIvZ3J1Yi1jb3JlL2lvL2d6aW8uYwpAQCAt
MTQwLDI0ICsxNDAsMjQgQEAgZWF0X2ZpZWxkIChncnViX2ZpbGVfdCBmaWxlLCBpbnQgbGVu
KQogI2RlZmluZSBPTERfR1pJUF9NQUdJQwlncnViX2xlX3RvX2NwdTE2ICgweDlFMUYpCiAK
IC8qIENvbXByZXNzaW9uIG1ldGhvZHMgKHNlZSBhbGdvcml0aG0uZG9jKSAqLwotI2RlZmlu
ZSBTVE9SRUQgICAgICAwCi0jZGVmaW5lIENPTVBSRVNTRUQgIDEKLSNkZWZpbmUgUEFDS0VE
ICAgICAgMgotI2RlZmluZSBMWkhFRCAgICAgICAzCisjZGVmaW5lIEdaX1NUT1JFRCAgICAg
IDAKKyNkZWZpbmUgR1pfQ09NUFJFU1NFRCAgMQorI2RlZmluZSBHWl9QQUNLRUQgICAgICAy
CisjZGVmaW5lIEdaX0xaSEVEICAgICAgIDMKIC8qIG1ldGhvZHMgNCB0byA3IHJlc2VydmVk
ICovCi0jZGVmaW5lIERFRkxBVEVEICAgIDgKLSNkZWZpbmUgTUFYX01FVEhPRFMgOQorI2Rl
ZmluZSBHWl9ERUZMQVRFRCAgICA4CisjZGVmaW5lIEdaX01BWF9NRVRIT0RTIDkKIAogLyog
Z3ppcCBmbGFnIGJ5dGUgKi8KLSNkZWZpbmUgQVNDSUlfRkxBRyAgIDB4MDEJLyogYml0IDAg
c2V0OiBmaWxlIHByb2JhYmx5IGFzY2lpIHRleHQgKi8KLSNkZWZpbmUgQ09OVElOVUFUSU9O
IDB4MDIJLyogYml0IDEgc2V0OiBjb250aW51YXRpb24gb2YgbXVsdGktcGFydCBnemlwIGZp
bGUgKi8KLSNkZWZpbmUgRVhUUkFfRklFTEQgIDB4MDQJLyogYml0IDIgc2V0OiBleHRyYSBm
aWVsZCBwcmVzZW50ICovCi0jZGVmaW5lIE9SSUdfTkFNRSAgICAweDA4CS8qIGJpdCAzIHNl
dDogb3JpZ2luYWwgZmlsZSBuYW1lIHByZXNlbnQgKi8KLSNkZWZpbmUgQ09NTUVOVCAgICAg
IDB4MTAJLyogYml0IDQgc2V0OiBmaWxlIGNvbW1lbnQgcHJlc2VudCAqLwotI2RlZmluZSBF
TkNSWVBURUQgICAgMHgyMAkvKiBiaXQgNSBzZXQ6IGZpbGUgaXMgZW5jcnlwdGVkICovCi0j
ZGVmaW5lIFJFU0VSVkVEICAgICAweEMwCS8qIGJpdCA2LDc6ICAgcmVzZXJ2ZWQgKi8KKyNk
ZWZpbmUgR1pfQVNDSUlfRkxBRyAgIDB4MDEJLyogYml0IDAgc2V0OiBmaWxlIHByb2JhYmx5
IGFzY2lpIHRleHQgKi8KKyNkZWZpbmUgR1pfQ09OVElOVUFUSU9OIDB4MDIJLyogYml0IDEg
c2V0OiBjb250aW51YXRpb24gb2YgbXVsdGktcGFydCBnemlwIGZpbGUgKi8KKyNkZWZpbmUg
R1pfRVhUUkFfRklFTEQgIDB4MDQJLyogYml0IDIgc2V0OiBleHRyYSBmaWVsZCBwcmVzZW50
ICovCisjZGVmaW5lIEdaX09SSUdfTkFNRSAgICAweDA4CS8qIGJpdCAzIHNldDogb3JpZ2lu
YWwgZmlsZSBuYW1lIHByZXNlbnQgKi8KKyNkZWZpbmUgR1pfQ09NTUVOVCAgICAgIDB4MTAJ
LyogYml0IDQgc2V0OiBmaWxlIGNvbW1lbnQgcHJlc2VudCAqLworI2RlZmluZSBHWl9FTkNS
WVBURUQgICAgMHgyMAkvKiBiaXQgNSBzZXQ6IGZpbGUgaXMgZW5jcnlwdGVkICovCisjZGVm
aW5lIEdaX1JFU0VSVkVEICAgICAweEMwCS8qIGJpdCA2LDc6ICAgcmVzZXJ2ZWQgKi8KIAot
I2RlZmluZSBVTlNVUFBPUlRFRF9GTEFHUwkoQ09OVElOVUFUSU9OIHwgRU5DUllQVEVEIHwg
UkVTRVJWRUQpCisjZGVmaW5lIEdaX1VOU1VQUE9SVEVEX0ZMQUdTCShHWl9DT05USU5VQVRJ
T04gfCBHWl9FTkNSWVBURUQgfCBHWl9SRVNFUlZFRCkKIAogLyogaW5mbGF0ZSBibG9jayBj
b2RlcyAqLwogI2RlZmluZSBJTkZMQVRFX1NUT1JFRAkwCkBAIC0yMDEsMTQgKzIwMSwxNCBA
QCB0ZXN0X2d6aXBfaGVhZGVyIChncnViX2ZpbGVfdCBmaWxlKQogICAgKiAgcHJvYmxlbSBv
Y2N1cnMgZnJvbSBoZXJlIG9uLCB0aGVuIHdlIGhhdmUgY29ycnVwdCBvciBvdGhlcndpc2UK
ICAgICogIGJhZCBkYXRhLCBhbmQgdGhlIGVycm9yIHNob3VsZCBiZSByZXBvcnRlZCB0byB0
aGUgdXNlci4KICAgICovCi0gIGlmIChoZHIubWV0aG9kICE9IERFRkxBVEVECi0gICAgICB8
fCAoaGRyLmZsYWdzICYgVU5TVVBQT1JURURfRkxBR1MpCi0gICAgICB8fCAoKGhkci5mbGFn
cyAmIEVYVFJBX0ZJRUxEKQorICBpZiAoaGRyLm1ldGhvZCAhPSBHWl9ERUZMQVRFRAorICAg
ICAgfHwgKGhkci5mbGFncyAmIEdaX1VOU1VQUE9SVEVEX0ZMQUdTKQorICAgICAgfHwgKCho
ZHIuZmxhZ3MgJiBHWl9FWFRSQV9GSUVMRCkKIAkgICYmIChncnViX2ZpbGVfcmVhZCAoZ3pp
by0+ZmlsZSwgJmV4dHJhX2xlbiwgMikgIT0gMgogCSAgICAgIHx8IGVhdF9maWVsZCAoZ3pp
by0+ZmlsZSwKIAkJCSAgICBncnViX2xlX3RvX2NwdTE2IChleHRyYV9sZW4pKSkpCi0gICAg
ICB8fCAoKGhkci5mbGFncyAmIE9SSUdfTkFNRSkgJiYgZWF0X2ZpZWxkIChnemlvLT5maWxl
LCAtMSkpCi0gICAgICB8fCAoKGhkci5mbGFncyAmIENPTU1FTlQpICYmIGVhdF9maWVsZCAo
Z3ppby0+ZmlsZSwgLTEpKSkKKyAgICAgIHx8ICgoaGRyLmZsYWdzICYgR1pfT1JJR19OQU1F
KSAmJiBlYXRfZmllbGQgKGd6aW8tPmZpbGUsIC0xKSkKKyAgICAgIHx8ICgoaGRyLmZsYWdz
ICYgR1pfQ09NTUVOVCkgJiYgZWF0X2ZpZWxkIChnemlvLT5maWxlLCAtMSkpKQogICAgIHJl
dHVybiAwOwogCiAgIGd6aW8tPmRhdGFfb2Zmc2V0ID0gZ3J1Yl9maWxlX3RlbGwgKGd6aW8t
PmZpbGUpOwpAQCAtMTE4Myw3ICsxMTgzLDcgQEAgdGVzdF96bGliX2hlYWRlciAoZ3J1Yl9n
emlvX3QgZ3ppbykKICAgZmxnID0gZ2V0X2J5dGUgKGd6aW8pOwogCiAgIC8qIENoZWNrIHRo
YXQgY29tcHJlc3Npb24gbWV0aG9kIGlzIERFRkxBVEUuICAqLwotICBpZiAoKGNtZiAmIDB4
ZikgIT0gREVGTEFURUQpCisgIGlmICgoY21mICYgMHhmKSAhPSBHWl9ERUZMQVRFRCkKICAg
ICB7CiAgICAgICAvKiBUUkFOU0xBVE9SUzogSXQncyBhYm91dCBnaXZlbiBmaWxlIGhhdmlu
ZyBzb21lIHN0cmFuZ2UgZm9ybWF0LCBub3QKIAkgY29tcGxldGUgbGFjayBvZiBnemlwIHN1
cHBvcnQuICAqLwotLSAKMi45LjMud2luZG93cy4yCgo=
--------------C995A85C3E8ED944101D2D4E--

