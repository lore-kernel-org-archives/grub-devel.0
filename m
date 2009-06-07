Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MDNBO-0001lT-IT
	for mharc-grub-devel@gnu.org; Sun, 07 Jun 2009 14:33:26 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MDNBL-0001kR-Bp
	for grub-devel@gnu.org; Sun, 07 Jun 2009 14:33:23 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MDNBF-0001h2-Ta
	for grub-devel@gnu.org; Sun, 07 Jun 2009 14:33:22 -0400
Received: from [199.232.76.173] (port=51955 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MDNBF-0001gn-Mq
	for grub-devel@gnu.org; Sun, 07 Jun 2009 14:33:17 -0400
Received: from mail-ew0-f210.google.com ([209.85.219.210]:50641)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <oliver.henshaw@gmail.com>) id 1MDNBF-0004tX-AJ
	for grub-devel@gnu.org; Sun, 07 Jun 2009 14:33:17 -0400
Received: by ewy6 with SMTP id 6so5560825ewy.42
	for <grub-devel@gnu.org>; Sun, 07 Jun 2009 11:33:15 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type;
	bh=cqz8Za/ee3mONWVZFWfPoysO1/UcI3I3eX1hrCKxW34=;
	b=SREdE6iz8BqQTf7oSrx65kfiVKCpmMf4jF6ng9cpH6qHFz4iykR2JecFGwpxqg/uXM
	1qaGtB9jo9aZFe8CA1vBUudBZRKCTRTvTDQlGj14DIRSBu7vwE+6ZHIMMqz8vlfPAMgn
	8IB0xTgUWtaHNjqHm4SdPEjgp0/2hXuV6y3mA=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=X+AKAN4gPkpeqBJLU5bH67FsYf9rP5HT7kAMLlq+KwSbGt29eDLDvtYL10hi0SRzqH
	ipaw/Cat/9XYol+EFzxnw0YAx5DjrH36U089vTbvt/rjVi3Vbks43iH0Um3ehHtCzmMz
	wepndXR/rMJ+aHGA0/okuhKmQrlYhnvXW5V88=
MIME-Version: 1.0
Received: by 10.216.72.209 with SMTP id t59mr2077703wed.27.1244399595806; Sun, 
	07 Jun 2009 11:33:15 -0700 (PDT)
Date: Sun, 7 Jun 2009 19:33:15 +0100
Message-ID: <6d6c12960906071133o5ef7c1a8l99dce699bafb8e59@mail.gmail.com>
From: Oliver Henshaw <oliver.henshaw@gmail.com>
To: grub-devel@gnu.org
Content-Type: multipart/mixed; boundary=00504502c676dde23b046bc65bd4
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: [PATCH 2/4] Fix inteface definition for ohci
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
X-List-Received-Date: Sun, 07 Jun 2009 18:33:24 -0000

--00504502c676dde23b046bc65bd4
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit



--00504502c676dde23b046bc65bd4
Content-Type: application/octet-stream; name=usb-fix-interface
Content-Disposition: attachment; filename=usb-fix-interface
Content-Transfer-Encoding: base64
X-Attachment-Id: f_fvo3dfgh0

Q2hhbmdlbG9nOgoJKiBidXMvdXNiL29oY2kuYzogU2V0IGludGVyZiB3aXRoIGNvcnJlY3QgZmll
bGQuCi0tLQogYnVzL3VzYi9vaGNpLmMgfCAgICAyICstCiAxIGZpbGUgY2hhbmdlZCwgMSBpbnNl
cnRpb24oKyksIDEgZGVsZXRpb24oLSkKCkluZGV4OiBncnViMi9idXMvdXNiL29oY2kuYwo9PT09
PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09
PT09PT09Ci0tLSBncnViMi5vcmlnL2J1cy91c2Ivb2hjaS5jCisrKyBncnViMi9idXMvdXNiL29o
Y2kuYwpAQCAtMTI4LDcgKzEyOCw3IEBAIGdydWJfb2hjaV9wY2lfaXRlciAoaW50IGJ1cywgaW50
IGRldmljZSwKICAgYWRkciA9IGdydWJfcGNpX21ha2VfYWRkcmVzcyAoYnVzLCBkZXZpY2UsIGZ1
bmMsIDIpOwogICBjbGFzcyA9IGdydWJfcGNpX3JlYWQgKGFkZHIpOwogCi0gIGludGVyZiA9IGNs
YXNzICYgMHhGRjsKKyAgaW50ZXJmID0gKGNsYXNzID4+IDgpICYgMHhGRjsKICAgc3ViY2xhc3Mg
PSAoY2xhc3MgPj4gMTYpICYgMHhGRjsKICAgY2xhc3MgPj49IDI0OwogCg==
--00504502c676dde23b046bc65bd4--


