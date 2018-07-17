Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ffVlH-0002Ms-EC
	for mharc-grub-devel@gnu.org; Tue, 17 Jul 2018 15:35:51 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:36280)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <awilliam@redhat.com>) id 1ffVlF-0002LQ-2X
	for grub-devel@gnu.org; Tue, 17 Jul 2018 15:35:50 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <awilliam@redhat.com>) id 1ffVlB-0004Qj-TD
	for grub-devel@gnu.org; Tue, 17 Jul 2018 15:35:49 -0400
Received: from mx1.redhat.com ([209.132.183.28]:53748)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <awilliam@redhat.com>) id 1ffVlB-0004OY-IJ
	for grub-devel@gnu.org; Tue, 17 Jul 2018 15:35:45 -0400
Received: from smtp.corp.redhat.com (int-mx07.intmail.prod.int.phx2.redhat.com
	[10.5.11.22])
	(using TLSv1.2 with cipher AECDH-AES256-SHA (256/256 bits))
	(No client certificate requested)
	by mx1.redhat.com (Postfix) with ESMTPS id E8A933084037;
	Tue, 17 Jul 2018 19:35:43 +0000 (UTC)
Received: from mail.happyassassin.net (ovpn-117-167.phx2.redhat.com
	[10.3.117.167])
	by smtp.corp.redhat.com (Postfix) with ESMTPS id 882641001918;
	Tue, 17 Jul 2018 19:35:43 +0000 (UTC)
Message-ID: <167358216f61c5136d6d6db4fa074f0d171683ae.camel@redhat.com>
Authentication-Results: mail.happyassassin.net;
	dmarc=none (p=none dis=none) header.from=redhat.com
Subject: Re: Patch: allow the 'python' used to run gentpl.py to be configured
From: Adam Williamson <awilliam@redhat.com>
To: The development of GNU GRUB <grub-devel@gnu.org>, Daniel Kiper
	<dkiper@net-space.pl>
Date: Tue, 17 Jul 2018 12:35:42 -0700
In-Reply-To: <dac4a38bfa0b245da2d2bbbc197d4861c2907b05.camel@redhat.com>
References: <e112a05b8254cbe1305e7715378ce1b0cf8f4344.camel@redhat.com>
	<20180706172545.GA14342@router-fw-old.local.net-space.pl>
	<dac4a38bfa0b245da2d2bbbc197d4861c2907b05.camel@redhat.com>
Organization: Red Hat
Content-Type: multipart/mixed; boundary="=-BAlkgK/seXI6ntb0wgRs"
User-Agent: Evolution 3.29.3 (3.29.3-1.fc29) 
Mime-Version: 1.0
X-Scanned-By: MIMEDefang 2.84 on 10.5.11.22
X-Greylist: Sender IP whitelisted, not delayed by milter-greylist-4.5.16
	(mx1.redhat.com [10.5.110.40]);
	Tue, 17 Jul 2018 19:35:44 +0000 (UTC)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 209.132.183.28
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
X-List-Received-Date: Tue, 17 Jul 2018 19:35:50 -0000


--=-BAlkgK/seXI6ntb0wgRs
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit

On Fri, 2018-07-06 at 13:19 -0700, Adam Williamson wrote:
> On Fri, 2018-07-06 at 19:25 +0200, Daniel Kiper wrote:
> > On Wed, Jul 04, 2018 at 10:08:53AM -0700, Adam Williamson wrote:
> > > gentpl.py is python2/3-agnostic, but there's no way to cause it
> > > to be run with any interpreter other than 'python', it's just
> > > hard-coded into Makefile.common that way. Adjust that to allow
> > > a make variable PYTHONBIN to be set to the desired interpreter.
> > > This will make it easier in situations where we specifically
> > > want to build with 'python2' or 'python3' or whatever.
> > > 
> > > Signed-off-by: Adam Williamson <awilliam@redhat.com>
> > 
> > Thanks for the patch. However, I think that the configure should find
> > correct python binary and set PYTHON variable (instead of PYTHONBIN)
> > in the Makefile (good example is BUILD_CC variable in Makefile.in).
> 
> That's possible, but it depends what you mean by "correct", doesn't it?
> There could be many python interpreters installed on a system; which
> are we to assume is "correct"?
> 
> We could make it configurable with some sort of default heuristic, I
> guess, I was just going for a simple patch approximately in line with
> what was done for autogen.sh for now. (And I wouldn't want to reinvent
> python interpreter discovery, which has been invented enough times
> already; if we were to go that route it'd probably make sense to use an
> existing autoconf extension or something).

So I've just been looking into this, and it's actually very easy to do
using AM_PATH_PYTHON, provided by autoconf. However, there's a rather
funny wrinkle for grub's particular build process. AM_PATH_PYTHON has a
documented behaviour where, if the 'PYTHON' env var is set when
autoconf is run, it will *only* consider the value that env var is set
to as a candidate for the Python interpreter - it won't do its usual
attempt to discover one. And grub's autogen.sh already uses the PYTHON
env var - setting it if it was not set already - and then calls
autoreconf!

So the practical effect of just applying this patch would be that only
'python', or whatever the env var PYTHON is set to when running
autogen.sh, would be considered, when using autogen.sh. All the
'discovery' bits of AM_PATH_PYTHON wouldn't be used: if you just call
'autogen.sh' without setting PYTHON, but your Python binary is called
'python3' or 'python2.7' or whatever, it won't work.

This seems a bit funny, but I'm not sure if it's really a
*problem*...because autogen.sh *itself* will only work if whatever
value PYTHON is set to is a working Python interpreter, anyway. We
could in fact argue that the consequence is quite nice as it makes
everything sort of consistent: whatever PYTHON is set to will be the
interpreter used both by autogen.sh and for running gentpl.py. But I
figured I should point it out.

With that in mind, I'm attaching the updated patch in git format.
Thanks!
-- 
Adam Williamson
Fedora QA Community Monkey
IRC: adamw | Twitter: AdamW_Fedora | XMPP: adamw AT happyassassin . net
http://www.happyassassin.net
--=-BAlkgK/seXI6ntb0wgRs
Content-Disposition: attachment;
	filename*0=0001-Use-AM_PATH_PYTHON-to-determine-interpreter-for-gent.pat;
	filename*1=ch
Content-Type: text/x-patch;
	name="0001-Use-AM_PATH_PYTHON-to-determine-interpreter-for-gent.patch";
	charset="UTF-8"
Content-Transfer-Encoding: base64

RnJvbSA1ZmMwYmI1ZjE2YTQxODlhYTk1ODFlYmNhNGVhM2FiYmM1Yzk2NTkzIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBBZGFtIFdpbGxpYW1zb24gPGF3aWxsaWFtQHJlZGhhdC5jb20+
CkRhdGU6IFdlZCwgNCBKdWwgMjAxOCAwOTo1NTo1MiAtMDcwMApTdWJqZWN0OiBbUEFUQ0hdIFVz
ZSBBTV9QQVRIX1BZVEhPTiB0byBkZXRlcm1pbmUgaW50ZXJwcmV0ZXIgZm9yIGdlbnRwbC5weQoK
Z2VudHBsLnB5IGlzIHB5dGhvbjIvMy1hZ25vc3RpYywgYnV0IHRoZXJlJ3Mgbm8gd2F5IHRvIGNh
dXNlIGl0CnRvIGJlIHJ1biB3aXRoIGFueSBpbnRlcnByZXRlciBvdGhlciB0aGFuICdweXRob24n
LCBpdCdzIGp1c3QKaGFyZC1jb2RlZCBpbnRvIE1ha2VmaWxlLmNvbW1vbiB0aGF0IHdheS4gQWRq
dXN0IHRoYXQgdG8gdXNlCkFNX1BBVEhfUFlUSE9OIChwcm92aWRlZCBieSBhdXRvbWFrZSkgdG8g
ZmluZCBhbiBpbnRlcnByZXRlcgphbmQgcnVuIGdlbnRwbC5weSB3aXRoIHRoYXQgaW5zdGVhZC4g
VGhpcyBtYWtlcyBncnViIGJ1aWxkYWJsZQp3aGVuIGBweXRob25gIGRvZXMgbm90IGV4aXN0IChi
dXQgcmF0aGVyIGBweXRob24zYCBvciBgcHl0aG9uMmAKb3IgYHB5dGhvbjIuN2AsIGV0Yy4pIE1p
bmltdW0gdmVyc2lvbiBpcyBzZXQgdG8gMi42IGFzIHRoaXMgaXMKdGhlIGZpcnN0IHZlcnNpb24g
d2l0aCBgX19mdXR1cmVfXy5wcmludF9mdW5jdGlvbmAgYXZhaWxhYmxlLgoKTm90ZSwgQU1fUEFU
SF9QWVRIT04gcmVzcGVjdHMgdGhlIFBZVEhPTiBlbnZpcm9ubWVudCB2YXJpYWJsZQphbmQgd2ls
bCB0cmVhdCBpdHMgdmFsdWUgYXMgdGhlICpvbmx5KiBjYW5kaWRhdGUgZm9yIGEgdmFsaWQKaW50
ZXJwcmV0ZXIgaWYgaXQgaXMgc2V0IC0gd2hlbiBQWVRIT04gaXMgc2V0LCBBTV9QQVRIX1BZVEhP
Tgp3aWxsIG5vdCB0cnkgdG8gZmluZCBhbnkgYWx0ZXJuYXRpdmUgaW50ZXJwcmV0ZXIsIGl0IHdp
bGwgb25seQpjaGVjayB3aGV0aGVyIHRoZSBpbnRlcnByZXRlciBzZXQgYXMgdGhlIHZhbHVlIG9m
IFBZVEhPTiBtZWV0cwp0aGUgcmVxdWlyZW1lbnRzIGFuZCB1c2UgaXQgaWYgc28gb3IgZmFpbCBp
ZiBub3QuIFRoaXMgbWVhbnMKdGhhdCB3aGVuIHVzaW5nIGdydWIncyBgYXV0b2dlbi5zaGAsIGFz
IGl0IHRvbyB1c2VzIHRoZSB2YWx1ZQpvZiB0aGUgUFlUSE9OIGVudmlyb25tZW50IHZhcmlhYmxl
IChhbmQgaWYgaXQgaXMgbm90IHNldCwganVzdApzZXRzIGl0IHRvICdweXRob24nKSB5b3UgY2Fu
bm90IHJlbHkgb24gQU1fUEFUSF9QWVRIT04KaW50ZXJwcmV0ZXIgZGlzY292ZXJ5LiBJZiB5b3Vy
IGRlc2lyZWQgUHl0aG9uIGludGVycHJldGVyIGlzCm5vdCBqdXN0ICdweXRob24nLCB5b3UgbXVz
dCBzZXQgdGhlIFBZVEhPTiBlbnZpcm9ubWVudCB2YXJpYWJsZSwKZS5nLiAnUFlUSE9OPS91c3Iv
bG9jYWwvYmluL3B5dGhvbjMgLi9hdXRvZ2VuLnNoJy4gVGhlIHNwZWNpZmllZAppbnRlcnByZXRl
ciB3aWxsIHRoZW4gYmUgdXNlZCBib3RoIGJ5IGF1dG9nZW4uc2ggaXRzZWxmIGFuZCBieQp0aGUg
YXV0b3Rvb2xzLWRyaXZlbiBidWlsZCBzY3JpcHRzLgoKU2lnbmVkLW9mZi1ieTogQWRhbSBXaWxs
aWFtc29uIDxhd2lsbGlhbUByZWRoYXQuY29tPgotLS0KIGNvbmYvTWFrZWZpbGUuY29tbW9uIHwg
NCArKy0tCiBjb25maWd1cmUuYWMgICAgICAgICB8IDEgKwogMiBmaWxlcyBjaGFuZ2VkLCAzIGlu
c2VydGlvbnMoKyksIDIgZGVsZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEvY29uZi9NYWtlZmlsZS5j
b21tb24gYi9jb25mL01ha2VmaWxlLmNvbW1vbgppbmRleCAzMTFkYTYxYzYuLmY3NjFmNzIyNCAx
MDA2NDQKLS0tIGEvY29uZi9NYWtlZmlsZS5jb21tb24KKysrIGIvY29uZi9NYWtlZmlsZS5jb21t
b24KQEAgLTEyOCwxMSArMTI4LDExIEBAIEJVSUxUX1NPVVJDRVMgPQogCiAuUFJFQ0lPVVM6ICQo
dG9wX3NyY2RpcikvTWFrZWZpbGUudXRpbC5hbQogJCh0b3Bfc3JjZGlyKS9NYWtlZmlsZS51dGls
LmFtOiAkKHRvcF9zcmNkaXIpL2dlbnRwbC5weSAkKHRvcF9zcmNkaXIpL01ha2VmaWxlLnV0aWwu
ZGVmICQodG9wX3NyY2RpcikvTWFrZWZpbGUudXRpbGdjcnkuZGVmCi0JcHl0aG9uICReID4gJEAu
bmV3IHx8IChybSAtZiAkQC5uZXc7IGV4aXQgMSkKKwkkKFBZVEhPTikgJF4gPiAkQC5uZXcgfHwg
KHJtIC1mICRALm5ldzsgZXhpdCAxKQogCW12ICRALm5ldyAkQAogCiAuUFJFQ0lPVVM6ICQodG9w
X3NyY2RpcikvZ3J1Yi1jb3JlL01ha2VmaWxlLmNvcmUuYW0KICQodG9wX3NyY2RpcikvZ3J1Yi1j
b3JlL01ha2VmaWxlLmNvcmUuYW06ICQodG9wX3NyY2RpcikvZ2VudHBsLnB5ICQodG9wX3NyY2Rp
cikvZ3J1Yi1jb3JlL01ha2VmaWxlLmNvcmUuZGVmICQodG9wX3NyY2RpcikvZ3J1Yi1jb3JlL01h
a2VmaWxlLmdjcnkuZGVmCiAJaWYgWyAieCQkR1JVQl9DT05UUklCIiAhPSB4IF07IHRoZW4gZWNo
byAiWW91IG5lZWQgdG8gcnVuIC4vYXV0b2dlbi5zaCBtYW51YWxseS4iID4mMjsgZXhpdCAxOyBm
aQotCXB5dGhvbiAkXiA+ICRALm5ldyB8fCAocm0gLWYgJEAubmV3OyBleGl0IDEpCisJJChQWVRI
T04pICReID4gJEAubmV3IHx8IChybSAtZiAkQC5uZXc7IGV4aXQgMSkKIAltdiAkQC5uZXcgJEAK
ZGlmZiAtLWdpdCBhL2NvbmZpZ3VyZS5hYyBiL2NvbmZpZ3VyZS5hYwppbmRleCBjNzg4OGU0MGYu
LjU5NmY3YzNmMiAxMDA2NDQKLS0tIGEvY29uZmlndXJlLmFjCisrKyBiL2NvbmZpZ3VyZS5hYwpA
QCAtMzM3LDYgKzMzNyw3IEBAIGdsX0VBUkxZCiBBQ19QUk9HX0NYWAogQU1fUFJPR19DQ19DX08K
IEFNX1BST0dfQVMKK0FNX1BBVEhfUFlUSE9OKFsyLjZdKQogCiAjIE11c3QgYmUgR0NDLgogdGVz
dCAieCRHQ0MiID0geHllcyB8fCBBQ19NU0dfRVJST1IoW0dDQyBpcyByZXF1aXJlZF0pCi0tIAoy
LjE4LjAucmMyCgo=


--=-BAlkgK/seXI6ntb0wgRs--


