Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MAQ55-0008BU-Kp
	for mharc-grub-devel@gnu.org; Sat, 30 May 2009 11:02:43 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MAQ53-00087H-CP
	for grub-devel@gnu.org; Sat, 30 May 2009 11:02:41 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MAQ4y-00082I-Qh
	for grub-devel@gnu.org; Sat, 30 May 2009 11:02:41 -0400
Received: from [199.232.76.173] (port=54095 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MAQ4y-00082F-HR
	for grub-devel@gnu.org; Sat, 30 May 2009 11:02:36 -0400
Received: from mail-bw0-f161.google.com ([209.85.218.161]:44153)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MAQ4x-0001Xt-TK
	for grub-devel@gnu.org; Sat, 30 May 2009 11:02:36 -0400
Received: by bwz5 with SMTP id 5so7311924bwz.42
	for <grub-devel@gnu.org>; Sat, 30 May 2009 08:02:35 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type;
	bh=Gah3ODzAJbPYMAhWxSZY1ksVMdVzZyDKvaaOfZ0TcvE=;
	b=TuGxwpcbPZSk+GbafTu47aOHlHONeHlH9/cjkqtQJzrkKRDKgdxywGP8oeBfRIdHxk
	GlmGvpQVwmVVCtqhn45aSXH9zN8Wapz6KI/ABzgx5fJn1n2Z78h4RY2ufbbN0Yvzaxw6
	ACaTVzjhd4cTCPdjMrlAwybDYFNkGAJVahxOM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=n+qkDUxvxqNaKiY0V5wUoRk8U2Zdz30Y+OA59Bbtzm+eBmPeg6/2ZKNEQCKhQafAY1
	vT1CGi/ZX94f7uoMYc2rzltNH1EbnU8D8va2Jg0yHIrtqGPKScLcg15svM4ZXgJ5hteR
	Px8lQJSnwaXXNpic5+Ao/FgEJPXbZKqPpP94w=
MIME-Version: 1.0
Received: by 10.204.116.69 with SMTP id l5mr3606513bkq.102.1243695755078; Sat, 
	30 May 2009 08:02:35 -0700 (PDT)
Date: Sat, 30 May 2009 17:02:35 +0200
Message-ID: <d7ead6de0905300802k5ef5fdcduefb2070f6e50af10@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=0016e6d460b8b0ac82046b227b89
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: [PATCH 14/18] Address with 32-bit register in trampolines when 
	compiled with Apple's CC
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
X-List-Received-Date: Sat, 30 May 2009 15:02:41 -0000

--0016e6d460b8b0ac82046b227b89
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

Workarounds unsupported feature in Apple's CC. Since trampolines
switch to 32-bit mode anyway it should introduce no additional
limitation

-- 
Regards
Vladimir 'phcoder' Serbinenko

--0016e6d460b8b0ac82046b227b89
Content-Type: text/x-patch; charset=US-ASCII; name="14_32.diff"
Content-Disposition: attachment; filename="14_32.diff"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_fvcgbzkj0

ZGlmZiAtLWdpdCBhL2xvYWRlci9pMzg2L2xpbnV4X3RyYW1wb2xpbmUuUyBiL2xvYWRlci9pMzg2
L2xpbnV4X3RyYW1wb2xpbmUuUwppbmRleCBlZGRhYWYyLi5lMmNkNmVjIDEwMDY0NAotLS0gYS9s
b2FkZXIvaTM4Ni9saW51eF90cmFtcG9saW5lLlMKKysrIGIvbG9hZGVyL2kzODYvbGludXhfdHJh
bXBvbGluZS5TCkBAIC0zMCw3ICszMCwyMiBAQCBWQVJJQUJMRShncnViX2xpbnV4X3RyYW1wb2xp
bmVfc3RhcnQpCiAJY2FsbCBiYXNlCiBiYXNlOgkKIAlwb3AgJXJzaQorCisjaWZkZWYgQVBQTEVf
Q0MJCisJbGVhIChjb250MSAtIGJhc2UpICglZXNpLCAxKSwgJXJheAorCW1vdiAlZWF4LCAoanVt
cF92ZWN0b3IgLSBiYXNlKSAoJWVzaSwgMSkKKworCWxlYSAoZ2R0IC0gYmFzZSkgKCVlc2ksIDEp
LCAlcmF4CisJbW92ICVyYXgsIChnZHRhZGRyIC0gYmFzZSkgKCVlc2ksIDEpCisJCisJLyogU3dp
dGNoIHRvIGNvbXBhdGliaWxpdHkgbW9kZS4gKi8KKworCWxpZHQgKGlkdGRlc2MgLSBiYXNlKSAo
JWVzaSwgMSkKKwlsZ2R0IChnZHRkZXNjIC0gYmFzZSkgKCVlc2ksIDEpCiAJCisJLyogVXBkYXRl
ICVjcy4gVGhhbmtzIHRvIERhdmlkIE1pbGxlciBmb3IgcG9pbnRpbmcgdGhpcyBtaXN0YWtlIG91
dC4gKi8KKwlsam1wICooanVtcF92ZWN0b3IgLSBiYXNlKSAoJWVzaSwgMSkKKyNlbHNlCiAJbGVh
IChjb250MSAtIGJhc2UpICglcnNpLCAxKSwgJXJheAogCW1vdiAlZWF4LCAoanVtcF92ZWN0b3Ig
LSBiYXNlKSAoJXJzaSwgMSkKIApAQCAtNDQsNiArNTksOCBAQCBiYXNlOgogCQogCS8qIFVwZGF0
ZSAlY3MuIFRoYW5rcyB0byBEYXZpZCBNaWxsZXIgZm9yIHBvaW50aW5nIHRoaXMgbWlzdGFrZSBv
dXQuICovCiAJbGptcCAqKGp1bXBfdmVjdG9yIC0gYmFzZSkgKCVyc2ksIDEpCisjZW5kaWYKKyAJ
CiBjb250MToKIAkuY29kZTMyCiAKZGlmZiAtLWdpdCBhL2xvYWRlci9pMzg2L3hudV9oZWxwZXIu
UyBiL2xvYWRlci9pMzg2L3hudV9oZWxwZXIuUwppbmRleCBhZDljOGY2Li4yMjljOGZlIDEwMDY0
NAotLS0gYS9sb2FkZXIvaTM4Ni94bnVfaGVscGVyLlMKKysrIGIvbG9hZGVyL2kzODYveG51X2hl
bHBlci5TCkBAIC05NCwxMSArOTQsMjggQEAgVkFSSUFCTEUoZ3J1Yl94bnVfaGVhcF9zaXplKQog
CW1vdnNsCiAKIAltb3YgJXJheCwgJXJzaQorI2lmZGVmIEFQUExFX0NDCisJYWRkICQoY29udDAt
YmFzZSksICVlYXgKKyNlbHNlCiAJYWRkICQoY29udDAtYmFzZSksICVyYXgKKyNlbmRpZgogCWpt
cCAqJXJheAogCiBjb250MDoJCisjaWZkZWYgQVBQTEVfQ0MKKwlsZWEgKGNvbnQxIC0gYmFzZSkg
KCVlc2ksIDEpLCAlZWF4CisJbW92ICVlYXgsIChqdW1wX3ZlY3RvciAtIGJhc2UpICglZXNpLCAx
KQorCisJbGVhIChnZHQgLSBiYXNlKSAoJWVzaSwgMSksICVlYXgKKwltb3YgJWVheCwgKGdkdF9h
ZGRyIC0gYmFzZSkgKCVlc2ksIDEpCisJCisJLyogU3dpdGNoIHRvIGNvbXBhdGliaWxpdHkgbW9k
ZS4gKi8KIAorCWxnZHQgKGdkdGRlc2MgLSBiYXNlKSAoJWVzaSwgMSkKKwkKKwkvKiBVcGRhdGUg
JWNzLiBUaGFua3MgdG8gRGF2aWQgTWlsbGVyIGZvciBwb2ludGluZyB0aGlzIG1pc3Rha2Ugb3V0
LiAqLworCWxqbXAgKihqdW1wX3ZlY3RvciAtIGJhc2UpICglZXNpLDEpCisjZWxzZQogCWxlYSAo
Y29udDEgLSBiYXNlKSAoJXJzaSwgMSksICVyYXgKIAltb3YgJWVheCwgKGp1bXBfdmVjdG9yIC0g
YmFzZSkgKCVyc2ksIDEpCiAKQEAgLTExMSw2ICsxMjgsOCBAQCBjb250MDoKIAkKIAkvKiBVcGRh
dGUgJWNzLiBUaGFua3MgdG8gRGF2aWQgTWlsbGVyIGZvciBwb2ludGluZyB0aGlzIG1pc3Rha2Ug
b3V0LiAqLwogCWxqbXAgKihqdW1wX3ZlY3RvciAtIGJhc2UpICglcnNpLCAxKQorI2VuZGlmCisJ
CiBjb250MToKIAkuY29kZTMyCiAK
--0016e6d460b8b0ac82046b227b89--


