Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1S4iIG-0008SE-0i
	for mharc-grub-devel@gnu.org; Mon, 05 Mar 2012 19:30:20 -0500
Received: from eggs.gnu.org ([208.118.235.92]:45741)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <floppym@gentoo.org>) id 1S4iID-0008Rg-KW
	for grub-devel@gnu.org; Mon, 05 Mar 2012 19:30:18 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <floppym@gentoo.org>) id 1S4iIB-00028e-S3
	for grub-devel@gnu.org; Mon, 05 Mar 2012 19:30:17 -0500
Received: from smtp.gentoo.org ([140.211.166.183]:45431)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <floppym@gentoo.org>) id 1S4iIB-00028W-Iu
	for grub-devel@gnu.org; Mon, 05 Mar 2012 19:30:15 -0500
Received: from mail-pz0-f52.google.com (mail-pz0-f52.google.com
	[209.85.210.52])
	(using TLSv1 with cipher ECDHE-RSA-RC4-SHA (128/128 bits))
	(No client certificate requested) (Authenticated sender: floppym)
	by smtp.gentoo.org (Postfix) with ESMTPSA id 072871B4008
	for <grub-devel@gnu.org>; Tue,  6 Mar 2012 00:30:13 +0000 (UTC)
Received: by dadp12 with SMTP id p12so5062466dad.39
	for <grub-devel@gnu.org>; Mon, 05 Mar 2012 16:30:11 -0800 (PST)
Received-SPF: pass (google.com: domain of floppym@gentoo.org designates
	10.68.239.195 as permitted sender) client-ip=10.68.239.195; 
Authentication-Results: mr.google.com;
	spf=pass (google.com: domain of floppym@gentoo.org
	designates 10.68.239.195 as permitted sender)
	smtp.mail=floppym@gentoo.org
Received: from mr.google.com ([10.68.239.195])
	by 10.68.239.195 with SMTP id vu3mr25207995pbc.49.1330993811639
	(num_hops = 1); Mon, 05 Mar 2012 16:30:11 -0800 (PST)
MIME-Version: 1.0
Received: by 10.68.239.195 with SMTP id vu3mr21833431pbc.49.1330993811625;
	Mon, 05 Mar 2012 16:30:11 -0800 (PST)
Received: by 10.68.73.162 with HTTP; Mon, 5 Mar 2012 16:30:11 -0800 (PST)
Date: Mon, 5 Mar 2012 19:30:11 -0500
Message-ID: <CAJ0EP40OhEd41p4aihAKsYe+XNDogyiVJsa1am-yx-ica1ZxuA@mail.gmail.com>
Subject: [PATCH] Don't install empty starfield directory
From: Mike Gilbert <floppym@gentoo.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=047d7b33d5cc57189304ba88251e
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 140.211.166.183
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 06 Mar 2012 00:30:19 -0000

--047d7b33d5cc57189304ba88251e
Content-Type: text/plain; charset=UTF-8

If the starfield theme is disabled, the build system currently creates
an empty directory when you run make install. This confuses
grub-install, which simply checks for -d $pkgdatadir/themes/starfield.

The attached patch avoid creating the empty directory by moving the
definition of starfielddir to within the COND_STARFIELD conditional
block.

--047d7b33d5cc57189304ba88251e
Content-Type: text/x-patch; charset=US-ASCII; name="starfielddir.patch"
Content-Disposition: attachment; filename="starfielddir.patch"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_gzg7b1ky0

PT09IG1vZGlmaWVkIGZpbGUgJ01ha2VmaWxlLmFtJwotLS0gTWFrZWZpbGUuYW0JMjAxMi0wMi0y
OCAxMTo1ODo1NyArMDAwMAorKysgTWFrZWZpbGUuYW0JMjAxMi0wMy0wNiAwMDoxNzo1MyArMDAw
MApAQCAtNjksMTEgKzY5LDEwIEBACiBzdGFyZmllbGRfdGhlbWVfZmlsZXMgPSAkKHNyY2Rpcikv
dGhlbWVzL3N0YXJmaWVsZC9ibG9iX3cucG5nICQoc3JjZGlyKS90aGVtZXMvc3RhcmZpZWxkL2Jv
b3RfbWVudV9jLnBuZyAkKHNyY2RpcikvdGhlbWVzL3N0YXJmaWVsZC9ib290X21lbnVfZS5wbmcg
JChzcmNkaXIpL3RoZW1lcy9zdGFyZmllbGQvYm9vdF9tZW51X25lLnBuZyAkKHNyY2RpcikvdGhl
bWVzL3N0YXJmaWVsZC9ib290X21lbnVfbi5wbmcgJChzcmNkaXIpL3RoZW1lcy9zdGFyZmllbGQv
Ym9vdF9tZW51X253LnBuZyAkKHNyY2RpcikvdGhlbWVzL3N0YXJmaWVsZC9ib290X21lbnVfc2Uu
cG5nICQoc3JjZGlyKS90aGVtZXMvc3RhcmZpZWxkL2Jvb3RfbWVudV9zLnBuZyAkKHNyY2Rpcikv
dGhlbWVzL3N0YXJmaWVsZC9ib290X21lbnVfc3cucG5nICQoc3JjZGlyKS90aGVtZXMvc3RhcmZp
ZWxkL2Jvb3RfbWVudV93LnBuZyAkKHNyY2RpcikvdGhlbWVzL3N0YXJmaWVsZC9zbGlkZXJfYy5w
bmcgJChzcmNkaXIpL3RoZW1lcy9zdGFyZmllbGQvc2xpZGVyX24ucG5nICQoc3JjZGlyKS90aGVt
ZXMvc3RhcmZpZWxkL3NsaWRlcl9zLnBuZyAkKHNyY2RpcikvdGhlbWVzL3N0YXJmaWVsZC9zdGFy
ZmllbGQucG5nICQoc3JjZGlyKS90aGVtZXMvc3RhcmZpZWxkL3Rlcm1pbmFsX2JveF9jLnBuZyAk
KHNyY2RpcikvdGhlbWVzL3N0YXJmaWVsZC90ZXJtaW5hbF9ib3hfZS5wbmcgJChzcmNkaXIpL3Ro
ZW1lcy9zdGFyZmllbGQvdGVybWluYWxfYm94X25lLnBuZyAkKHNyY2RpcikvdGhlbWVzL3N0YXJm
aWVsZC90ZXJtaW5hbF9ib3hfbi5wbmcgJChzcmNkaXIpL3RoZW1lcy9zdGFyZmllbGQvdGVybWlu
YWxfYm94X253LnBuZyAkKHNyY2RpcikvdGhlbWVzL3N0YXJmaWVsZC90ZXJtaW5hbF9ib3hfc2Uu
cG5nICQoc3JjZGlyKS90aGVtZXMvc3RhcmZpZWxkL3Rlcm1pbmFsX2JveF9zLnBuZyAkKHNyY2Rp
cikvdGhlbWVzL3N0YXJmaWVsZC90ZXJtaW5hbF9ib3hfc3cucG5nICQoc3JjZGlyKS90aGVtZXMv
c3RhcmZpZWxkL3Rlcm1pbmFsX2JveF93LnBuZyAkKHNyY2RpcikvdGhlbWVzL3N0YXJmaWVsZC90
aGVtZS50eHQgJChzcmNkaXIpL3RoZW1lcy9zdGFyZmllbGQvUkVBRE1FICQoc3JjZGlyKS90aGVt
ZXMvc3RhcmZpZWxkL0NPUFlJTkcuQ0MtQlktU0EtMy4wCiAKIGlmIENPTkRfU1RBUkZJRUxECitz
dGFyZmllbGRkaXIgPSAkKHBrZ2RhdGFkaXIpL3RoZW1lcy9zdGFyZmllbGQKIHN0YXJmaWVsZF9E
QVRBID0gZGVqYXZ1LnBmMiAkKHN0YXJmaWVsZF90aGVtZV9maWxlcykKIGRlamF2dS5wZjI6ICQo
REpWVV9GT05UX1NPVVJDRSkgZ3J1Yi1ta2ZvbnQKIAkkKGJ1aWxkZGlyKS9ncnViLW1rZm9udCAt
byAkQCAkKERKVlVfRk9OVF9TT1VSQ0UpCi1lbHNlCi1zdGFyZmllbGRfREFUQSA9IAogZW5kaWYK
IAogRVhUUkFfRElTVCArPSAkKHN0YXJmaWVsZF90aGVtZV9maWxlcykKCj09PSBtb2RpZmllZCBm
aWxlICdjb25mL01ha2VmaWxlLmNvbW1vbicKLS0tIGNvbmYvTWFrZWZpbGUuY29tbW9uCTIwMTIt
MDItMjkgMTU6MzA6MjAgKzAwMDAKKysrIGNvbmYvTWFrZWZpbGUuY29tbW9uCTIwMTItMDMtMDYg
MDA6MTc6NDAgKzAwMDAKQEAgLTEwMCw3ICsxMDAsNiBAQAogCiBncnViY29uZmRpciA9ICQoc3lz
Y29uZmRpcikvZ3J1Yi5kCiBwbGF0Zm9ybWRpciA9ICQocGtnbGliZGlyKS8kKHRhcmdldF9jcHUp
LSQocGxhdGZvcm0pCi1zdGFyZmllbGRkaXIgPSAkKHBrZ2RhdGFkaXIpL3RoZW1lcy9zdGFyZmll
bGQKIAogQ0ZMQUdTX0dDUlkgPSAtV25vLWVycm9yIC1Xbm8tbWlzc2luZy1maWVsZC1pbml0aWFs
aXplcnMKIENQUEZMQUdTX0dDUlkgPSAtSSQodG9wX3NyY2RpcikvZ3J1Yi1jb3JlL2xpYi9saWJn
Y3J5cHRfd3JhcAoK
--047d7b33d5cc57189304ba88251e--

