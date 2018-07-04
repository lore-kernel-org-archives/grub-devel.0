Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1falH9-0000wh-Sy
	for mharc-grub-devel@gnu.org; Wed, 04 Jul 2018 13:09:07 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:53265)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <awilliam@redhat.com>) id 1falH3-0000w8-Ls
	for grub-devel@gnu.org; Wed, 04 Jul 2018 13:09:06 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <awilliam@redhat.com>) id 1falGz-0005ZT-Cd
	for grub-devel@gnu.org; Wed, 04 Jul 2018 13:09:01 -0400
Received: from mx1.redhat.com ([209.132.183.28]:57526)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <awilliam@redhat.com>) id 1falGz-0005YT-3G
	for grub-devel@gnu.org; Wed, 04 Jul 2018 13:08:57 -0400
Received: from smtp.corp.redhat.com (int-mx06.intmail.prod.int.phx2.redhat.com
	[10.5.11.16])
	(using TLSv1.2 with cipher AECDH-AES256-SHA (256/256 bits))
	(No client certificate requested)
	by mx1.redhat.com (Postfix) with ESMTPS id 6B24E5F73A
	for <grub-devel@gnu.org>; Wed,  4 Jul 2018 17:08:55 +0000 (UTC)
Received: from mail.happyassassin.net (ovpn-116-110.phx2.redhat.com
	[10.3.116.110])
	by smtp.corp.redhat.com (Postfix) with ESMTPS id AD12617245;
	Wed,  4 Jul 2018 17:08:54 +0000 (UTC)
Message-ID: <e112a05b8254cbe1305e7715378ce1b0cf8f4344.camel@redhat.com>
Authentication-Results: mail.happyassassin.net;
	dmarc=none (p=none dis=none) header.from=redhat.com
Subject: Patch: allow the 'python' used to run gentpl.py to be configured
From: Adam Williamson <awilliam@redhat.com>
To: grub-devel@gnu.org, pjones@redhat.com
Date: Wed, 04 Jul 2018 10:08:53 -0700
Organization: Red Hat
Content-Type: multipart/mixed; boundary="=-E7KtJ+BqMRwExrhO96nP"
User-Agent: Evolution 3.29.3 (3.29.3-1.fc29) 
Mime-Version: 1.0
X-Scanned-By: MIMEDefang 2.79 on 10.5.11.16
X-Greylist: Sender IP whitelisted, not delayed by milter-greylist-4.5.16
	(mx1.redhat.com [10.5.110.39]);
	Wed, 04 Jul 2018 17:08:55 +0000 (UTC)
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
X-List-Received-Date: Wed, 04 Jul 2018 17:09:06 -0000


--=-E7KtJ+BqMRwExrhO96nP
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit

A patch from Jonathan McCune back in 2015 allowed build-time
configuration of the python interpreter used in autogen.sh. However,
this doesn't cover the whole build process, as we still have use of
'python' hardcoded into Makefile.common when running gentpl.py (the
script's own shebang is ignored). This patch allows you to set the make
variable 'PYTHONBIN' to change the interpreter used to run gentpl.py.
With this, it's possible to build grub on Fedora with 'PYTHON=python3
autogen.sh' and 'make PYTHONBIN=python3', without python2 installed at
all, and the build succeeds.
-- 
Adam Williamson
Fedora QA Community Monkey
IRC: adamw | Twitter: AdamW_Fedora | XMPP: adamw AT happyassassin . net
http://www.happyassassin.net
--=-E7KtJ+BqMRwExrhO96nP
Content-Disposition: attachment;
	filename*0=0001-Make-python-interpreter-used-to-run-gentpl.py-config.pat;
	filename*1=ch
Content-Type: text/x-patch;
	name="0001-Make-python-interpreter-used-to-run-gentpl.py-config.patch";
	charset="UTF-8"
Content-Transfer-Encoding: base64

RnJvbSAxMTFlOWQ1NGMxYzViZDU3ZDY1ZDA5NTQ5ODMxY2I2YzRhMzdmNTMwIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBBZGFtIFdpbGxpYW1zb24gPGF3aWxsaWFtQHJlZGhhdC5jb20+
CkRhdGU6IFdlZCwgNCBKdWwgMjAxOCAwOTo1NTo1MiAtMDcwMApTdWJqZWN0OiBbUEFUQ0hdIE1h
a2UgcHl0aG9uIGludGVycHJldGVyIHVzZWQgdG8gcnVuIGdlbnRwbC5weSBjb25maWd1cmFibGUK
CmdlbnRwbC5weSBpcyBweXRob24yLzMtYWdub3N0aWMsIGJ1dCB0aGVyZSdzIG5vIHdheSB0byBj
YXVzZSBpdAp0byBiZSBydW4gd2l0aCBhbnkgaW50ZXJwcmV0ZXIgb3RoZXIgdGhhbiAncHl0aG9u
JywgaXQncyBqdXN0CmhhcmQtY29kZWQgaW50byBNYWtlZmlsZS5jb21tb24gdGhhdCB3YXkuIEFk
anVzdCB0aGF0IHRvIGFsbG93CmEgbWFrZSB2YXJpYWJsZSBQWVRIT05CSU4gdG8gYmUgc2V0IHRv
IHRoZSBkZXNpcmVkIGludGVycHJldGVyLgpUaGlzIHdpbGwgbWFrZSBpdCBlYXNpZXIgaW4gc2l0
dWF0aW9ucyB3aGVyZSB3ZSBzcGVjaWZpY2FsbHkKd2FudCB0byBidWlsZCB3aXRoICdweXRob24y
JyBvciAncHl0aG9uMycgb3Igd2hhdGV2ZXIuCgpTaWduZWQtb2ZmLWJ5OiBBZGFtIFdpbGxpYW1z
b24gPGF3aWxsaWFtQHJlZGhhdC5jb20+Ci0tLQogY29uZi9NYWtlZmlsZS5jb21tb24gfCA3ICsr
KysrLS0KIDEgZmlsZSBjaGFuZ2VkLCA1IGluc2VydGlvbnMoKyksIDIgZGVsZXRpb25zKC0pCgpk
aWZmIC0tZ2l0IGEvY29uZi9NYWtlZmlsZS5jb21tb24gYi9jb25mL01ha2VmaWxlLmNvbW1vbgpp
bmRleCAzMTFkYTYxYzYuLmE2ZTA1Y2Q5MSAxMDA2NDQKLS0tIGEvY29uZi9NYWtlZmlsZS5jb21t
b24KKysrIGIvY29uZi9NYWtlZmlsZS5jb21tb24KQEAgLTUsNiArNSw5IEBAIENGTEFHU19QTEFU
Rk9STT0KIGV4cG9ydCBMQ19DT0xMQVRFIDo9IEMKIHVuZXhwb3J0IExDX0FMTAogCisjIGRlZmF1
bHQgcHl0aG9uIGlzICdweXRob24nLCBjYW4gYmUgb3ZlcnJpZGRlbgorUFlUSE9OQklOID0gcHl0
aG9uCisKICMgUGxhdGZvcm0gc3BlY2lmaWMgb3B0aW9ucwogaWYgQ09ORF9zcGFyYzY0X2llZWUx
Mjc1CiAgIExERkxBR1NfUExBVEZPUk0gPSAtV2wsLW1lbGY2NF9zcGFyYwpAQCAtMTI4LDExICsx
MzEsMTEgQEAgQlVJTFRfU09VUkNFUyA9CiAKIC5QUkVDSU9VUzogJCh0b3Bfc3JjZGlyKS9NYWtl
ZmlsZS51dGlsLmFtCiAkKHRvcF9zcmNkaXIpL01ha2VmaWxlLnV0aWwuYW06ICQodG9wX3NyY2Rp
cikvZ2VudHBsLnB5ICQodG9wX3NyY2RpcikvTWFrZWZpbGUudXRpbC5kZWYgJCh0b3Bfc3JjZGly
KS9NYWtlZmlsZS51dGlsZ2NyeS5kZWYKLQlweXRob24gJF4gPiAkQC5uZXcgfHwgKHJtIC1mICRA
Lm5ldzsgZXhpdCAxKQorCSQoUFlUSE9OQklOKSAkXiA+ICRALm5ldyB8fCAocm0gLWYgJEAubmV3
OyBleGl0IDEpCiAJbXYgJEAubmV3ICRACiAKIC5QUkVDSU9VUzogJCh0b3Bfc3JjZGlyKS9ncnVi
LWNvcmUvTWFrZWZpbGUuY29yZS5hbQogJCh0b3Bfc3JjZGlyKS9ncnViLWNvcmUvTWFrZWZpbGUu
Y29yZS5hbTogJCh0b3Bfc3JjZGlyKS9nZW50cGwucHkgJCh0b3Bfc3JjZGlyKS9ncnViLWNvcmUv
TWFrZWZpbGUuY29yZS5kZWYgJCh0b3Bfc3JjZGlyKS9ncnViLWNvcmUvTWFrZWZpbGUuZ2NyeS5k
ZWYKIAlpZiBbICJ4JCRHUlVCX0NPTlRSSUIiICE9IHggXTsgdGhlbiBlY2hvICJZb3UgbmVlZCB0
byBydW4gLi9hdXRvZ2VuLnNoIG1hbnVhbGx5LiIgPiYyOyBleGl0IDE7IGZpCi0JcHl0aG9uICRe
ID4gJEAubmV3IHx8IChybSAtZiAkQC5uZXc7IGV4aXQgMSkKKwkkKFBZVEhPTkJJTikgJF4gPiAk
QC5uZXcgfHwgKHJtIC1mICRALm5ldzsgZXhpdCAxKQogCW12ICRALm5ldyAkQAotLSAKMi4xOC4w
LnJjMgoK


--=-E7KtJ+BqMRwExrhO96nP--


