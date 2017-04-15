Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1czLMZ-00048h-AD
	for mharc-grub-devel@gnu.org; Sat, 15 Apr 2017 06:55:31 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:59926)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mat628@protonmail.com>) id 1czLMX-00047T-01
	for grub-devel@gnu.org; Sat, 15 Apr 2017 06:55:30 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <mat628@protonmail.com>) id 1czLMT-0002UQ-L1
	for grub-devel@gnu.org; Sat, 15 Apr 2017 06:55:28 -0400
Received: from mail3.protonmail.ch ([185.70.40.25]:64802)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <mat628@protonmail.com>)
	id 1czLMT-0002T6-6F
	for grub-devel@gnu.org; Sat, 15 Apr 2017 06:55:25 -0400
Date: Sat, 15 Apr 2017 06:55:19 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=default; t=1492253722;
	bh=TqhZHlT01+e44RmQXXbPpDTbHKx9ZGsLMOQkAH1jMwg=;
	h=To:From:Reply-To:Subject:Feedback-ID:From;
	b=cFify3jjhLrEbtJTzRQet8dMazSRiYDATASfkfOKj3CFwJnliivlOdtObeRR7GXlQ
	KrCECCywi+CMEv6kWt4QWjaQagToPfVbWHhoo6FcOTPMSCTQvmiNWHDcm3LDicGuqw
	xeiNOP48CoY0z1IaTpZAzcgoqw7mgj7vImjrUouo=
To: The development of GNU GRUB <grub-devel@gnu.org>
From: Mat628 <mat628@protonmail.com>
Reply-To: Mat628 <mat628@protonmail.com>
Subject: Support for search by disk id module
Message-ID: <7x2E7Enw9wkilxMD6FwVNb3TiLsX1pyyVtpr1RneBvfyNYokTJDktwHaa-8emGHsIkpLA2XsTxayMG5w05TDui1cY3TjQhc9os-_4kNbqc0=@protonmail.com>
Feedback-ID: OBFzOOUY5MIDQtIqff-brRH7ohkfVDXpy0t6nL8CBxs2gTwkbLj-JLABrcOD1XfWaN7OJ86ofzU-fgM2NoIGKw==:Ext:ProtonMail
MIME-Version: 1.0
Content-Type: multipart/alternative;
	boundary="b1_b9380b41e8f5bcbefbeacc81bb93957c"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic] [fuzzy]
X-Received-From: 185.70.40.25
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
X-List-Received-Date: Sat, 15 Apr 2017 10:55:30 -0000

This is a multi-part message in MIME format.

--b1_b9380b41e8f5bcbefbeacc81bb93957c
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: base64

SGksCgpJIHdhbnRlZCB0byB2ZXJpZnkvY2xhcmlmeSB3aGF0IHdvdWxkIGJlIGFuIGFjY2VwdGFi
bGUgZm9ybWF0IGZvciBhIGRpc2sgaWQgdG8gYmUgdXNlZCBhcyBhIHNlYXJjaCBwYXJhbWV0ZXIg
Zm9yIGEgbW9kdWxlIHRvIHJldHVybiB0aGUgYXNzb2NpYXRlZCBkZXZpY2UuCgpXaGVyZSBvbiBM
aW51eCwgZGV2aWNlcyBhcmUgbWFwcGVkIHRvIGEgaGFyZHdhcmUgc3BlY2lmaWMgcGF0aC4KRm9y
IGhhcmQgZGlza3MgaXQgaXMKCnR5cGUtcHJvZHVjdF9zZXJpYWwoLXBhcnRpdGlvbiMpCgphdGEt
U1Q0MjQ0MzM0M0RSXzZHRTIzWTA5CmF0YS1TVDQyNDQzMzQzRFJfNkdFMjNZMDktcGFydDEKCkJ1
dCBmb3IgYSBVU0IgZmxhc2ggZHJpdmUgaXQgaXMKCnR5cGUtdmVuZG9yX3Byb2R1Y3Rfc2VyaWFs
LSg/cGh5c2ljYWwgaWQ/KS0ocGFydCMpCgp1c2ItU2FuRGlza19VbHRyYV80RTUzMzI0MzQ1NjU3
ODc4ODc2NTQzLTA6MC1wYXJ0MQoKd2hlcmUgcHJvZHVjdCA9IG1vZGVsIG5hbWUKCldvdWxkIGl0
IGJlIG9rYXkgdG8gc2hvcnRlbiB0aGlzIGZvciBVU0IgZmxhc2ggZHJpdmUgdG8KCnR5cGUtcHJv
ZHVjdF9zZXJpYWwtKHBhcnQjKSA/Cgp1c2ItVWx0cmFfNEU1MzMyNDM0NTY1Nzg3ODg3NjU0My1w
YXJ0MQoKVG8gaGVscCBrZWVwIGl0IHRvIGEgbWluaW1hbCBhbW91bnQgb2YgY2hhcmFjdGVycyB0
aGUgdXNlciB3b3VsZCBoYXZlIHRvIHR5cGUuIFdoaWxlIGVuc3VyaW5nIHRoZSBzaG9ydGVuZWQg
dmVyc2lvbiB3b3VsZCBub3QgaW1wYWN0IGl0cyByZWxpYWJpbGl0eSB0byByZXR1cm4gdGhlIGNv
cnJlY3QgZGV2aWNlLiBFdmVuIHRoZSAndHlwZScgY291bGQgYmUgcmVtb3ZlZCBpZiB0aGF0IGlz
IG9rYXkgd2l0aCB5b3U/CgpCZXN0IHJlZ2FyZHMsCgpNYXR0


--b1_b9380b41e8f5bcbefbeacc81bb93957c
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: base64

PGRpdj5IaSw8YnI+PC9kaXY+PGRpdj4mbmJzcDs8YnI+PC9kaXY+PGRpdj5JIHdhbnRlZCB0byB2
ZXJpZnkvY2xhcmlmeSB3aGF0IHdvdWxkIGJlIGFuIGFjY2VwdGFibGUgZm9ybWF0IGZvciBhIGRp
c2sgaWQgdG8gYmUgdXNlZCBhcyBhIHNlYXJjaCBwYXJhbWV0ZXIgZm9yIGEgbW9kdWxlIHRvIHJl
dHVybiB0aGUgYXNzb2NpYXRlZCBkZXZpY2UuPGJyPjwvZGl2PjxkaXY+PGJyPjwvZGl2PjxkaXY+
V2hlcmUgb24gTGludXgsIGRldmljZXMgYXJlIG1hcHBlZCB0byBhIGhhcmR3YXJlIHNwZWNpZmlj
IHBhdGguPGJyPjwvZGl2PjxkaXY+Rm9yIGhhcmQgZGlza3MgaXQgaXMgPGJyPjwvZGl2PjxkaXY+
PGJyPjwvZGl2PjxkaXY+Jm5ic3A7Jm5ic3A7Jm5ic3A7IHR5cGUtcHJvZHVjdF9zZXJpYWwoLXBh
cnRpdGlvbiMpICZuYnNwOzxicj48L2Rpdj48ZGl2PiZuYnNwOzxicj48L2Rpdj48ZGl2PiZuYnNw
OyZuYnNwOyZuYnNwOyBhdGEtU1Q0MjQ0MzM0M0RSXzZHRTIzWTA5IDxicj48L2Rpdj48ZGl2PiZu
YnNwOyZuYnNwOyZuYnNwOyBhdGEtU1Q0MjQ0MzM0M0RSXzZHRTIzWTA5LXBhcnQxPGJyPjwvZGl2
PjxkaXY+PGJyPjwvZGl2PjxkaXY+QnV0IGZvciBhIFVTQiBmbGFzaCBkcml2ZSBpdCBpcyA8YnI+
PC9kaXY+PGRpdj4mbmJzcDs8YnI+PC9kaXY+PGRpdj4mbmJzcDsmbmJzcDsmbmJzcDsgdHlwZS12
ZW5kb3JfcHJvZHVjdF9zZXJpYWwtKD9waHlzaWNhbCBpZD8pLShwYXJ0Iyk8YnI+PC9kaXY+PGRp
dj4mbmJzcDs8YnI+PC9kaXY+PGRpdj4mbmJzcDsmbmJzcDsmbmJzcDsgdXNiLVNhbkRpc2tfVWx0
cmFfNEU1MzMyNDM0NTY1Nzg3ODg3NjU0My0wOjAtcGFydDEgPGJyPjwvZGl2PjxkaXY+PGJyPjwv
ZGl2PjxkaXY+d2hlcmUgcHJvZHVjdCA9IG1vZGVsIG5hbWU8YnI+PC9kaXY+PGRpdj48YnI+PC9k
aXY+PGRpdj5Xb3VsZCBpdCBiZSBva2F5IHRvIHNob3J0ZW4gdGhpcyBmb3IgVVNCIGZsYXNoIGRy
aXZlIHRvPGJyPjwvZGl2PjxkaXY+PGJyPjwvZGl2PjxkaXY+Jm5ic3A7Jm5ic3A7Jm5ic3A7Jm5i
c3A7Jm5ic3A7Jm5ic3A7Jm5ic3A7IHR5cGUtcHJvZHVjdF9zZXJpYWwtKHBhcnQjKSZuYnNwOyA/
PGJyPjwvZGl2PjxkaXY+PGJyPjwvZGl2PjxkaXY+Jm5ic3A7Jm5ic3A7Jm5ic3A7IHVzYi1VbHRy
YV80RTUzMzI0MzQ1NjU3ODc4ODc2NTQzLXBhcnQxPGJyPjwvZGl2PjxkaXY+PGJyPjwvZGl2Pjxk
aXY+VG8gaGVscCBrZWVwIGl0IHRvIGEgbWluaW1hbCBhbW91bnQgb2YgY2hhcmFjdGVycyB0aGUg
dXNlciB3b3VsZCBoYXZlIHRvIHR5cGUuIFdoaWxlIGVuc3VyaW5nIHRoZSBzaG9ydGVuZWQgdmVy
c2lvbiB3b3VsZCBub3QgaW1wYWN0IGl0cyByZWxpYWJpbGl0eSB0byByZXR1cm4gdGhlIGNvcnJl
Y3QgZGV2aWNlLiBFdmVuIHRoZSAndHlwZScgY291bGQgYmUgcmVtb3ZlZCBpZiB0aGF0IGlzIG9r
YXkgd2l0aCB5b3U/PGJyPjwvZGl2PjxkaXY+PGJyPjwvZGl2PjxkaXY+QmVzdCByZWdhcmRzLDxi
cj48L2Rpdj48ZGl2Pjxicj48L2Rpdj48ZGl2Pk1hdHQ8YnI+PC9kaXY+



--b1_b9380b41e8f5bcbefbeacc81bb93957c--


