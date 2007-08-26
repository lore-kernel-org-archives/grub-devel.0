Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IPNu2-0001Tq-K0
	for mharc-grub-devel@gnu.org; Sun, 26 Aug 2007 15:36:06 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IPNu1-0001Sz-4p
	for grub-devel@gnu.org; Sun, 26 Aug 2007 15:36:05 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IPNu0-0001Sc-G1
	for grub-devel@gnu.org; Sun, 26 Aug 2007 15:36:04 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IPNu0-0001SW-Bp
	for grub-devel@gnu.org; Sun, 26 Aug 2007 15:36:04 -0400
Received: from mail.gmx.net ([213.165.64.20])
	by monty-python.gnu.org with smtp (Exim 4.60)
	(envelope-from <dn.tlp@gmx.net>) id 1IPNtz-0008Fn-Sq
	for grub-devel@gnu.org; Sun, 26 Aug 2007 15:36:04 -0400
Received: (qmail invoked by alias); 26 Aug 2007 19:36:02 -0000
Received: from 77-56-77-186.dclient.hispeed.ch (EHLO radix.peter.home)
	[77.56.77.186]
	by mail.gmx.net (mp010) with SMTP; 26 Aug 2007 21:36:02 +0200
X-Authenticated: #228032
X-Provags-ID: V01U2FsdGVkX187BSFu6YU7YYOh3/qSGIPeGPrXVhPhTba9FT95Hc
	STVh+30lnFZvEL
Date: Sun, 26 Aug 2007 21:36:01 +0200
From: Simon Peter <dn.tlp@gmx.net>
To: kevin@lacqui.com
Message-Id: <20070826213601.af4c80b6.dn.tlp@gmx.net>
In-Reply-To: <20070721142514.5925ce05.kevin@lacqui.com>
X-Mailer: Sylpheed 2.4.4 (GTK+ 2.10.13; i486-pc-linux-gnu)
Mime-Version: 1.0
Content-Type: multipart/mixed;
	boundary="Multipart=_Sun__26_Aug_2007_21_36_01_+0200_6f0GNblUHU.W4t.U"
X-Y-GMX-Trusted: 0
X-Detected-Kernel: Linux 2.6, seldom 2.4 (older, 4)
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] Build issues with parallel make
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
X-List-Received-Date: Sun, 26 Aug 2007 19:36:05 -0000

This is a multi-part message in MIME format.

--Multipart=_Sun__26_Aug_2007_21_36_01_+0200_6f0GNblUHU.W4t.U
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

Hi!

> > Making this work properly might be a bit trickier.  I myself don't
> > understand it (plus, I'm ruby illiterate), so I'm afraid I can't be
> > of help on this.
> Thank you for your response.  As I said, it's pretty much a band-aid
> response. I'll take deeper look at the build process.

I encountered the same problem and fixed it by allowing finer-grained
dependency control in the rmk-file (source files are allowed to have
dependencies now) and correcting the two header file dependencies (not
the binaries depend on the headers, but one of the source files,
respectively). I changed the Ruby script for that. My patch is attached.

On a whole, I would like to encourage the grub folks to move to
Automake. Automake has automatic dependency tracking, so problems like
this cannot arise. Plus it's one of your own tools (it's GNU)! And I'm
sure you could drop that awkward Ruby build-dependency by using some
Autoconf magic for the rest. I hope I did not offend anyone. ;)

Best regards,
Simon

--Multipart=_Sun__26_Aug_2007_21_36_01_+0200_6f0GNblUHU.W4t.U
Content-Type: video/dv;
 name="correct_dependencies.dif"
Content-Disposition: attachment;
 filename="correct_dependencies.dif"
Content-Transfer-Encoding: base64

SW5kZXg6IGdlbm1rLnJiCj09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09
PT09PT09PT09PT09PT09PT09PT09PT09PT0KUkNTIGZpbGU6IC9zb3VyY2VzL2dydWIvZ3J1YjIv
Z2VubWsucmIsdgpyZXRyaWV2aW5nIHJldmlzaW9uIDEuMjcKZGlmZiAtdSAtcjEuMjcgZ2VubWsu
cmIKLS0tIGdlbm1rLnJiCTIyIFNlcCAyMDA2IDAwOjI3OjM4IC0wMDAwCTEuMjcKKysrIGdlbm1r
LnJiCTI2IEF1ZyAyMDA3IDE2OjQ1OjU1IC0wMDAwCkBAIC0xOTgsNyArMTk4LDcgQEAKICAgICAg
IGRlcCA9IGRlcHNbaV0KICAgICAgIGRpciA9IEZpbGUuZGlybmFtZShzcmMpCiAKLSAgICAgICIj
e29ian06ICN7c3JjfQorICAgICAgIiN7b2JqfTogI3tzcmN9ICQoI3tzcmN9X0RFUEVOREVOQ0lF
UykKIAkkKENDKSAtSSN7ZGlyfSAtSSQoc3JjZGlyKS8je2Rpcn0gJChDUFBGTEFHUykgJChDRkxB
R1MpIC1ER1JVQl9VVElMPTEgJCgje3ByZWZpeH1fQ0ZMQUdTKSAtTUQgLWMgLW8gJEAgJDwKIC1p
bmNsdWRlICN7ZGVwfQogCkluZGV4OiBjb25mL2kzODYtcGMucm1rCj09PT09PT09PT09PT09PT09
PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT0KUkNTIGZp
bGU6IC9zb3VyY2VzL2dydWIvZ3J1YjIvY29uZi9pMzg2LXBjLnJtayx2CnJldHJpZXZpbmcgcmV2
aXNpb24gMS44NgpkaWZmIC11IC1yMS44NiBpMzg2LXBjLnJtawotLS0gY29uZi9pMzg2LXBjLnJt
awkyIEF1ZyAyMDA3IDE5OjEyOjUyIC0wMDAwCTEuODYKKysrIGNvbmYvaTM4Ni1wYy5ybWsJMjYg
QXVnIDIwMDcgMTY6NDU6NTUgLTAwMDAKQEAgLTYyLDcgKzYyLDcgQEAKIGdydWJfbWtpbWFnZV9M
REZMQUdTID0gJChMSUJMWk8pCiAKICMgRm9yIGdydWItc2V0dXAuCi1ncnViX3NldHVwX0RFUEVO
REVOQ0lFUyA9IGdydWJfc2V0dXBfaW5pdC5oCit1dGlsL2kzODYvcGMvZ3J1Yi1zZXR1cC5jX0RF
UEVOREVOQ0lFUyA9IGdydWJfc2V0dXBfaW5pdC5oCiBncnViX3NldHVwX1NPVVJDRVMgPSB1dGls
L2kzODYvcGMvZ3J1Yi1zZXR1cC5jIHV0aWwvYmlvc2Rpc2suYwlcCiAJdXRpbC9taXNjLmMgdXRp
bC9nZXRyb290LmMga2Vybi9kZXZpY2UuYyBrZXJuL2Rpc2suYwlcCiAJa2Vybi9lcnIuYyBrZXJu
L21pc2MuYyBmcy9mYXQuYyBmcy9leHQyLmMgZnMveGZzLmMgZnMvYWZmcy5jCVwKQEAgLTc1LDcg
Kzc1LDcgQEAKIGdydWJfbWtkZXZpY2VtYXBfU09VUkNFUyA9IHV0aWwvZ3J1Yi1ta2RldmljZW1h
cC5jIHV0aWwvbWlzYy5jCiAKICMgRm9yIGdydWItcHJvYmUuCi1ncnViX3Byb2JlX0RFUEVOREVO
Q0lFUyA9IGdydWJfcHJvYmVfaW5pdC5oCit1dGlsL2dydWItcHJvYmUuY19ERVBFTkRFTkNJRVMg
PSBncnViX3Byb2JlX2luaXQuaAogZ3J1Yl9wcm9iZV9TT1VSQ0VTID0gdXRpbC9ncnViLXByb2Jl
LmMJXAogCXV0aWwvYmlvc2Rpc2suYwl1dGlsL21pc2MuYyB1dGlsL2dldHJvb3QuYwlcCiAJa2Vy
bi9kZXZpY2UuYyBrZXJuL2Rpc2suYyBrZXJuL2Vyci5jIGtlcm4vbWlzYy5jIGZzL2ZhdC5jCVwK

--Multipart=_Sun__26_Aug_2007_21_36_01_+0200_6f0GNblUHU.W4t.U--


