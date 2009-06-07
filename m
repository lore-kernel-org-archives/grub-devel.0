Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MDNEL-00031D-Qw
	for mharc-grub-devel@gnu.org; Sun, 07 Jun 2009 14:36:29 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MDNEH-0002xQ-Sr
	for grub-devel@gnu.org; Sun, 07 Jun 2009 14:36:25 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MDNED-0002vC-Ak
	for grub-devel@gnu.org; Sun, 07 Jun 2009 14:36:25 -0400
Received: from [199.232.76.173] (port=52010 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MDNED-0002v8-6h
	for grub-devel@gnu.org; Sun, 07 Jun 2009 14:36:21 -0400
Received: from mail-ew0-f210.google.com ([209.85.219.210]:52112)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <oliver.henshaw@gmail.com>) id 1MDNEC-0005R6-Op
	for grub-devel@gnu.org; Sun, 07 Jun 2009 14:36:21 -0400
Received: by ewy6 with SMTP id 6so5562723ewy.42
	for <grub-devel@gnu.org>; Sun, 07 Jun 2009 11:36:19 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type;
	bh=eBhWC0ZrF27VJs1/XxiOW98BsWGmxrj63dd1xAuIJtw=;
	b=th1Cow52FAQiqx0T11F2eJXb3O43hNECQu0mQvUsFGSwHBGZM4MJi02Mwjrl3yCyzS
	L3QfNnCKzagHvNU6oR4dw3SRzsEIOTN3PSmKO1rt0VsAl6DvvfqhkP2h3vy8PSeRUq9x
	m/knQrgsUtD2vQ+CkUSlQnYrZuDMqfAV0RojQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=flRs3+agcXaJ7ZO8vv8QEjseZfLKc7C/vcID7QEd4OXX0wjbuelXrn8F74lNXqRmD7
	hld9iGyACaBjqLQqQ0gyLvAGoVLekKYCiHrtsDRw5ZXS7tRvyDQ7E0b15aZlZevxQTiM
	pgFtZkHeutht+Ff6OxmEZ8mEjb12T39Yy4s+E=
MIME-Version: 1.0
Received: by 10.216.2.207 with SMTP id 57mr2023124wef.174.1244399778797; Sun, 
	07 Jun 2009 11:36:18 -0700 (PDT)
Date: Sun, 7 Jun 2009 19:36:18 +0100
Message-ID: <6d6c12960906071136s276e09aey865ab0dca6b083af@mail.gmail.com>
From: Oliver Henshaw <oliver.henshaw@gmail.com>
To: grub-devel@gnu.org
Content-Type: multipart/mixed; boundary=0016364c7d9dc61710046bc66685
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: [PATCH 4/4] Define fields in terms of the Class Code register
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
X-List-Received-Date: Sun, 07 Jun 2009 18:36:26 -0000

--0016364c7d9dc61710046bc66685
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit



--0016364c7d9dc61710046bc66685
Content-Type: application/octet-stream; name=usb-change-to-class_code
Content-Disposition: attachment; filename=usb-change-to-class_code
Content-Transfer-Encoding: base64
X-Attachment-Id: f_fvo3hkfh0

Q2hhbmdlbG9nOgoJKiBidXMvdXNiL29oY2kuYzogRGVmaW5lIHRoZSBDbGFzcywgU3ViY2xhc3Mg
YW5kIFByb2dyYW1taW5nIEludGVyZmFjZSBmaWVsZHMgaW4gCgkJCSAgdGVybXMgb2YgdGhlIDMg
Ynl0ZSBDbGFzcyBDb2RlIHJlZ2lzdGVyLgoJKiBidXMvdXNiL3VoY2kuYzogTGlrZXdpc2UuCi0t
LQogYnVzL3VzYi9vaGNpLmMgfCAgICA5ICsrKysrLS0tLQogYnVzL3VzYi91aGNpLmMgfCAgICA5
ICsrKysrLS0tLQogMiBmaWxlcyBjaGFuZ2VkLCAxMCBpbnNlcnRpb25zKCspLCA4IGRlbGV0aW9u
cygtKQoKSW5kZXg6IGdydWIyL2J1cy91c2Ivb2hjaS5jCj09PT09PT09PT09PT09PT09PT09PT09
PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT0KLS0tIGdydWIyLm9y
aWcvYnVzL3VzYi9vaGNpLmMKKysrIGdydWIyL2J1cy91c2Ivb2hjaS5jCkBAIC0xMTYsNiArMTE2
LDcgQEAgc3RhdGljIGludCBORVNURURfRlVOQ19BVFRSCiBncnViX29oY2lfcGNpX2l0ZXIgKGlu
dCBidXMsIGludCBkZXZpY2UsIGludCBmdW5jLAogCQkgICAgZ3J1Yl9wY2lfaWRfdCBwY2lpZCBf
X2F0dHJpYnV0ZV9fKCh1bnVzZWQpKSkKIHsKKyAgZ3J1Yl91aW50MzJfdCBjbGFzc19jb2RlOwog
ICBncnViX3VpbnQzMl90IGNsYXNzOwogICBncnViX3VpbnQzMl90IHN1YmNsYXNzOwogICBncnVi
X3VpbnQzMl90IGludGVyZjsKQEAgLTEyNiwxMSArMTI3LDExIEBAIGdydWJfb2hjaV9wY2lfaXRl
ciAoaW50IGJ1cywgaW50IGRldmljZSwKICAgZ3J1Yl91aW50MzJfdCBmcmFtZV9pbnRlcnZhbDsK
IAogICBhZGRyID0gZ3J1Yl9wY2lfbWFrZV9hZGRyZXNzIChidXMsIGRldmljZSwgZnVuYywgMik7
Ci0gIGNsYXNzID0gZ3J1Yl9wY2lfcmVhZCAoYWRkcik7CisgIGNsYXNzX2NvZGUgPSBncnViX3Bj
aV9yZWFkIChhZGRyKSA+PiA4OwogCi0gIGludGVyZiA9IChjbGFzcyA+PiA4KSAmIDB4RkY7Ci0g
IHN1YmNsYXNzID0gKGNsYXNzID4+IDE2KSAmIDB4RkY7Ci0gIGNsYXNzID4+PSAyNDsKKyAgaW50
ZXJmID0gY2xhc3NfY29kZSAmIDB4RkY7CisgIHN1YmNsYXNzID0gKGNsYXNzX2NvZGUgPj4gOCkg
JiAweEZGOworICBjbGFzcyA9IGNsYXNzX2NvZGUgPj4gMTY7CiAKICAgLyogSWYgdGhpcyBpcyBu
b3QgYW4gT0hDSSBjb250cm9sbGVyLCBqdXN0IHJldHVybi4gICovCiAgIGlmIChjbGFzcyAhPSAw
eDBjIHx8IHN1YmNsYXNzICE9IDB4MDMgfHwgaW50ZXJmICE9IDB4MTApCkluZGV4OiBncnViMi9i
dXMvdXNiL3VoY2kuYwo9PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09
PT09PT09PT09PT09PT09PT09PT09PT09Ci0tLSBncnViMi5vcmlnL2J1cy91c2IvdWhjaS5jCisr
KyBncnViMi9idXMvdXNiL3VoY2kuYwpAQCAtMTQxLDYgKzE0MSw3IEBAIHN0YXRpYyBpbnQgTkVT
VEVEX0ZVTkNfQVRUUgogZ3J1Yl91aGNpX3BjaV9pdGVyIChpbnQgYnVzLCBpbnQgZGV2aWNlLCBp
bnQgZnVuYywKIAkJICAgIGdydWJfcGNpX2lkX3QgcGNpaWQgX19hdHRyaWJ1dGVfXygodW51c2Vk
KSkpCiB7CisgIGdydWJfdWludDMyX3QgY2xhc3NfY29kZTsKICAgZ3J1Yl91aW50MzJfdCBjbGFz
czsKICAgZ3J1Yl91aW50MzJfdCBzdWJjbGFzczsKICAgZ3J1Yl91aW50MzJfdCBpbnRlcmY7CkBA
IC0xNTEsMTEgKzE1MiwxMSBAQCBncnViX3VoY2lfcGNpX2l0ZXIgKGludCBidXMsIGludCBkZXZp
Y2UsCiAgIGludCBpOwogCiAgIGFkZHIgPSBncnViX3BjaV9tYWtlX2FkZHJlc3MgKGJ1cywgZGV2
aWNlLCBmdW5jLCAyKTsKLSAgY2xhc3MgPSBncnViX3BjaV9yZWFkIChhZGRyKTsKKyAgY2xhc3Nf
Y29kZSA9IGdydWJfcGNpX3JlYWQgKGFkZHIpID4+IDg7CiAKLSAgaW50ZXJmID0gKGNsYXNzID4+
IDgpICYgMHhGRjsKLSAgc3ViY2xhc3MgPSAoY2xhc3MgPj4gMTYpICYgMHhGRjsKLSAgY2xhc3Mg
Pj49IDI0OworICBpbnRlcmYgPSBjbGFzc19jb2RlICYgMHhGRjsKKyAgc3ViY2xhc3MgPSAoY2xh
c3NfY29kZSA+PiA4KSAmIDB4RkY7CisgIGNsYXNzID0gY2xhc3NfY29kZSA+PiAxNjsKIAogICAv
KiBJZiB0aGlzIGlzIG5vdCBhbiBVSENJIGNvbnRyb2xsZXIsIGp1c3QgcmV0dXJuLiAgKi8KICAg
aWYgKGNsYXNzICE9IDB4MGMgfHwgc3ViY2xhc3MgIT0gMHgwMyB8fCBpbnRlcmYgIT0gMHgwMCkK
--0016364c7d9dc61710046bc66685--


