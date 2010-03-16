Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NrW9L-0007Iy-3U
	for mharc-grub-devel@gnu.org; Tue, 16 Mar 2010 08:45:31 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NrW9J-0007Hx-OP
	for grub-devel@gnu.org; Tue, 16 Mar 2010 08:45:29 -0400
Received: from [140.186.70.92] (port=39133 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NrW9I-0007GX-2Z
	for grub-devel@gnu.org; Tue, 16 Mar 2010 08:45:29 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <deepak.vankadaru@gmail.com>) id 1NrW9G-00032U-VE
	for grub-devel@gnu.org; Tue, 16 Mar 2010 08:45:28 -0400
Received: from mail-iw0-f175.google.com ([209.85.223.175]:54953)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <deepak.vankadaru@gmail.com>) id 1NrW9G-00032B-Qp
	for grub-devel@gnu.org; Tue, 16 Mar 2010 08:45:26 -0400
Received: by iwn5 with SMTP id 5so959305iwn.24
	for <grub-devel@gnu.org>; Tue, 16 Mar 2010 05:45:25 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:from:date:message-id
	:subject:to:content-type;
	bh=DWcdnH+qrmG/QmYWLkos2Wq8dGVlxKUSzpna7EilroM=;
	b=BMswcTRbLPjEWicFNj21BDTLNZr5jXgviXvwC7GUJsAo4l7RDKnLvmbIio94vAYlzO
	CRXNfWiav9H61051RDZMNs0XbDrUtwjyGLLNwdUMM6EVGzoIf3LrmaJTJQYqN8QBYVyZ
	SzG8H0cxECSvXWclWVcBf42Pt/NdbTKebxcv4=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:from:date:message-id:subject:to:content-type;
	b=h2SLVUlTGCYL5KRcqyn76wsYpC9fW/VTlJeyqKqDAK+nPZpH1I37MlV5bpDxGD96OI
	6+eiKJ/n3rrYAcXK4MMDziCdjJfjRTxOCg+SFmb+gEIew6eqHGXrlOjeBqr4v9z3RVXn
	BzhkM2o+erXK0557RcMo9rBSAYoX+EvS//xYg=
MIME-Version: 1.0
Received: by 10.231.147.18 with SMTP id j18mr597314ibv.82.1268743525288; Tue, 
	16 Mar 2010 05:45:25 -0700 (PDT)
From: Deepak Vankadaru <deepak.vankadaru@gmail.com>
Date: Tue, 16 Mar 2010 18:15:05 +0530
Message-ID: <affa79921003160545k33c4403dg1845774c154bf453@mail.gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=001485ec0e5822ccec0481ea5fbf
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: [PATCH] support for "elif" in grub script
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 16 Mar 2010 12:45:30 -0000

--001485ec0e5822ccec0481ea5fbf
Content-Type: multipart/alternative; boundary=001485ec0e5822cce30481ea5fbd

--001485ec0e5822cce30481ea5fbd
Content-Type: text/plain; charset=ISO-8859-1

Hi

This is my patch submission after a while. I have submitted fixes for
grub_printf in the past, which is still pending on merge conflicts.

Attached patch contains changes on top of "for-loops" branch to support
"elif" construct in grub script. Please review and let me know if anything
else needs to be done to get this comitted.

Thanks
Deepak

--001485ec0e5822cce30481ea5fbd
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

Hi<br><br>This is my patch submission after a while. I have submitted fixes=
 for grub_printf in the past, which is still pending on merge conflicts.<br=
><br>Attached patch contains changes on top of &quot;for-loops&quot; branch=
 to support &quot;elif&quot; construct in grub script. Please review and le=
t me know if anything else needs to be done to get this comitted. <br>

<br>Thanks<br>Deepak<br><br>

--001485ec0e5822cce30481ea5fbd--
--001485ec0e5822ccec0481ea5fbf
Content-Type: application/octet-stream; name="elif.diff"
Content-Disposition: attachment; filename="elif.diff"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_g6up2tj00

PT09IG1vZGlmaWVkIGZpbGUgJ2NvbmYvdGVzdHMucm1rJwotLS0gY29uZi90ZXN0cy5ybWsJMjAx
MC0wMS0yMyAwNTozMzo0MSArMDAwMAorKysgY29uZi90ZXN0cy5ybWsJMjAxMC0wMy0xNiAxMTo1
Njo1MyArMDAwMApAQCAtNTMsNiArNTMsOSBAQAogY2hlY2tfU0NSSVBUUyArPSBncnViX3Njcmlw
dF9mb3IxCiBncnViX3NjcmlwdF9mb3IxX1NPVVJDRVMgPSB0ZXN0cy9ncnViX3NjcmlwdF9mb3Ix
LmluCiAKK2NoZWNrX1NDUklQVFMgKz0gZ3J1Yl9zY3JpcHRfaWYKK2dydWJfc2NyaXB0X2lmX1NP
VVJDRVMgPSB0ZXN0cy9ncnViX3NjcmlwdF9pZi5pbgorCiAjIExpc3Qgb2YgdGVzdHMgdG8gZXhl
Y3V0ZSBvbiAibWFrZSBjaGVjayIKICMgU0NSSVBURURfVEVTVFMgICAgPSBleGFtcGxlX3Njcmlw
dGVkX3Rlc3QKICMgU0NSSVBURURfVEVTVFMgICArPSBleGFtcGxlX2dydWJfc2NyaXB0X3Rlc3QK
QEAgLTYzLDYgKzY2LDcgQEAKIFNDUklQVEVEX1RFU1RTICs9IGdydWJfc2NyaXB0X2VjaG9fa2V5
d29yZHMKIFNDUklQVEVEX1RFU1RTICs9IGdydWJfc2NyaXB0X3ZhcnMxCiBTQ1JJUFRFRF9URVNU
UyArPSBncnViX3NjcmlwdF9mb3IxCitTQ1JJUFRFRF9URVNUUyArPSBncnViX3NjcmlwdF9pZgog
CiAjIGRlcGVuZGVuY2llcyBiZXR3ZWVuIHRlc3RzIGFuZCB0ZXN0aW5nLXRvb2xzCiAkKFNDUklQ
VEVEX1RFU1RTKTogZ3J1Yi1zaGVsbCBncnViLXNoZWxsLXRlc3RlcgoKPT09IG1vZGlmaWVkIGZp
bGUgJ3NjcmlwdC9wYXJzZXIueScKLS0tIHNjcmlwdC9wYXJzZXIueQkyMDEwLTAxLTIzIDA1OjMz
OjQxICswMDAwCisrKyBzY3JpcHQvcGFyc2VyLnkJMjAxMC0wMy0xNiAxMjoxNjo1NSArMDAwMApA
QCAtNzYsNyArNzYsNyBAQAogJXRva2VuIDxhcmc+IEdSVUJfUEFSU0VSX1RPS0VOX1dPUkQgICAg
ICAid29yZCIKIAogJXR5cGUgPGFyZ2xpc3Q+IHdvcmQgYXJndW1lbnQgYXJndW1lbnRzMCBhcmd1
bWVudHMxCi0ldHlwZSA8Y21kPiBzY3JpcHRfaW5pdCBzY3JpcHQgZ3J1YmNtZCBpZmNtZCBmb3Jj
bWQgY29tbWFuZAorJXR5cGUgPGNtZD4gc2NyaXB0X2luaXQgc2NyaXB0IGdydWJjbWQgaWZjbGF1
c2UgaWZjbWQgZm9yY21kIGNvbW1hbmQKICV0eXBlIDxjbWQ+IGNvbW1hbmRzMSBtZW51ZW50cnkg
c3RhdGVtZW50CiAKICVwdXJlLXBhcnNlcgpAQCAtMjI2LDE4ICsyMjYsMjggQEAKICAgICAgICAg
ICAgfQogOwogCi1pZjogImlmIiB7IGdydWJfc2NyaXB0X2xleGVyX3JlZiAoc3RhdGUtPmxleGVy
c3RhdGUpOyB9CitpZmNtZDogImlmIgorCXsKKwkgIGdydWJfc2NyaXB0X2xleGVyX3JlZiAoc3Rh
dGUtPmxleGVyc3RhdGUpOworCX0KKwlpZmNsYXVzZSAiZmkiCisJeworCSAgJCQgPSAkMzsKKwkg
IGdydWJfc2NyaXB0X2xleGVyX2RlcmVmIChzdGF0ZS0+bGV4ZXJzdGF0ZSk7CisJfQogOwotaWZj
bWQ6IGlmIGNvbW1hbmRzMSBkZWxpbWl0ZXJzMSAidGhlbiIgY29tbWFuZHMxIGRlbGltaXRlcnMx
ICJmaSIKLSAgICAgICB7Ci0gICAgICAgICAkJCA9IGdydWJfc2NyaXB0X2NyZWF0ZV9jbWRpZiAo
c3RhdGUsICQyLCAkNSwgMCk7Ci0gICAgICAgICBncnViX3NjcmlwdF9sZXhlcl9kZXJlZiAoc3Rh
dGUtPmxleGVyc3RhdGUpOwotICAgICAgIH0KLSAgICAgfCBpZiBjb21tYW5kczEgZGVsaW1pdGVy
czEgInRoZW4iIGNvbW1hbmRzMSBkZWxpbWl0ZXJzMSAiZWxzZSIgY29tbWFuZHMxIGRlbGltaXRl
cnMxICJmaSIKLSAgICAgICB7Ci0gICAgICAgICAkJCA9IGdydWJfc2NyaXB0X2NyZWF0ZV9jbWRp
ZiAoc3RhdGUsICQyLCAkNSwgJDgpOwotICAgICAgICAgZ3J1Yl9zY3JpcHRfbGV4ZXJfZGVyZWYg
KHN0YXRlLT5sZXhlcnN0YXRlKTsKLSAgICAgICB9CitpZmNsYXVzZTogY29tbWFuZHMxIGRlbGlt
aXRlcnMxICJ0aGVuIiBjb21tYW5kczEgZGVsaW1pdGVyczEKKwkgIHsKKwkgICAgJCQgPSBncnVi
X3NjcmlwdF9jcmVhdGVfY21kaWYgKHN0YXRlLCAkMSwgJDQsIDApOworCSAgfQorCXwgY29tbWFu
ZHMxIGRlbGltaXRlcnMxICJ0aGVuIiBjb21tYW5kczEgZGVsaW1pdGVyczEgImVsc2UiIGNvbW1h
bmRzMSBkZWxpbWl0ZXJzMQorCSAgeworCSAgICAkJCA9IGdydWJfc2NyaXB0X2NyZWF0ZV9jbWRp
ZiAoc3RhdGUsICQxLCAkNCwgJDcpOworCSAgfQorCXwgY29tbWFuZHMxIGRlbGltaXRlcnMxICJ0
aGVuIiBjb21tYW5kczEgZGVsaW1pdGVyczEgImVsaWYiIGlmY2xhdXNlCisJICB7CisJICAgICQk
ID0gZ3J1Yl9zY3JpcHRfY3JlYXRlX2NtZGlmIChzdGF0ZSwgJDEsICQ0LCAkNyk7CisJICB9CiA7
CiAKIGZvcmNtZDogImZvciIgIm5hbWUiCgo9PT0gYWRkZWQgZmlsZSAndGVzdHMvZ3J1Yl9zY3Jp
cHRfaWYuaW4nCi0tLSB0ZXN0cy9ncnViX3NjcmlwdF9pZi5pbgkxOTcwLTAxLTAxIDAwOjAwOjAw
ICswMDAwCisrKyB0ZXN0cy9ncnViX3NjcmlwdF9pZi5pbgkyMDEwLTAzLTE2IDEyOjE3OjQ5ICsw
MDAwCkBAIC0wLDAgKzEsMzEgQEAKKyMhIEBidWlsZGRpckAvZ3J1Yi1zaGVsbC10ZXN0ZXIKKwor
I2Jhc2ljIGlmLCBleGVjdXRlCitpZiB0cnVlOyB0aGVuIGVjaG8geWVzOyBmaQorCisjYmFzaWMg
aWYsIG5vIGV4ZWN1dGlvbgoraWYgZmFsc2U7IHRoZW4gZWNobyBubzsgZmkKKworI2lmIGVsc2Us
IGV4ZWN1dGUgaWYgcGF0aAoraWYgdHJ1ZTsgdGhlbiBlY2hvIHllczsgZWxzZSBlY2hvIG5vOyBm
aQorCisjaWYgZWxzZSwgZXhlY3V0ZSBlbHNlIHBhdGgKK2lmIGZhbHNlOyB0aGVuIGVjaG8gbm87
IGVsc2UgZWNobyB5ZXM7IGZpCisKKyNpZiBlbGlmLCBleGVjdXRlIGVsaWYKK2lmIGZhbHNlOyB0
aGVuIGVjaG8gbm87IGVsaWYgdHJ1ZTsgdGhlbiBlY2hvIHllczsgZmkKKworI2lmIGVsaWYgZWxz
ZSwgZXhlY3V0ZSBlbHNlCitpZiBmYWxzZTsgdGhlbiBlY2hvIG5vOyBlbGlmIGZhbHNlOyB0aGVu
IGVjaG8gbm87IGVsc2UgZWNobyB5ZXM7IGZpCisKKyNpZiBlbGlmKDEpIGVsaWYoMiksIGV4ZWN1
dGUgZWxpZigyKQoraWYgZmFsc2U7IHRoZW4gZWNobyBubzsgZWxpZiBmYWxzZTsgdGhlbiBlY2hv
IG5vOyBlbGlmIHRydWU7IHRoZW4gZWNobyB5ZXM7IGZpCisKKyNpZiBlbGlmKDEpIGVsaWYoMikg
ZWxzZSwgZXhlY3V0ZSBlbHNlCitpZiBmYWxzZTsgdGhlbiBlY2hvIG5vOyBlbGlmIGZhbHNlOyB0
aGVuIGVjaG8gbm87IGVsaWYgZmFsc2U7IHRoZW4gZWNobyBubzsgZWxzZSBlY2hvIHllczsgZmkK
KworI2lmIHtpZiBlbGlmIGVsc2V9LCBleGVjdXRlIGVsaWYKK2lmIHRydWU7IHRoZW4gaWYgZmFs
c2U7IHRoZW4gZWNobyBubzsgZWxpZiB0cnVlOyB0aGVuIGVjaG8geWVzOyBlbHNlIGVjaG8gbm87
IGZpOyBmaQorCisjaWYge2lmIGVsaWZ9IGVsc2UsIGV4ZWN1dGUgZWxpZi4gb2Zjb3Vyc2Ugbm8g
ZGFuZ2xpbmctZWxzZSBwcm9ibGVtIGR1ZSB0byAiZmkiCitpZiB0cnVlOyB0aGVuIGlmIGZhbHNl
OyB0aGVuIGVjaG8gbm87IGVsaWYgdHJ1ZTsgdGhlbiBlY2hvIHllczsgZmk7IGVsc2UgZWNobyBu
bzsgZmkKCg==
--001485ec0e5822ccec0481ea5fbf--


