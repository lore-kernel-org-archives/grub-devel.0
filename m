Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dnmmK-0004Nu-Ek
	for mharc-grub-devel@gnu.org; Fri, 01 Sep 2017 10:18:36 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:59624)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <p.a.lagerweij@gmail.com>) id 1dnkAn-000159-Tk
	for grub-devel@gnu.org; Fri, 01 Sep 2017 07:31:46 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <p.a.lagerweij@gmail.com>) id 1dnkAf-0006o0-OB
	for grub-devel@gnu.org; Fri, 01 Sep 2017 07:31:41 -0400
Received: from mail-lf0-x236.google.com ([2a00:1450:4010:c07::236]:33412)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <p.a.lagerweij@gmail.com>)
	id 1dnkAf-0006mI-Bm
	for grub-devel@gnu.org; Fri, 01 Sep 2017 07:31:33 -0400
Received: by mail-lf0-x236.google.com with SMTP id a126so8212351lfa.0
	for <grub-devel@gnu.org>; Fri, 01 Sep 2017 04:31:31 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:from:date:message-id:subject:to;
	bh=f34QC8yjqvxaVYp8x36rfVdnoIsIGFkmMdND5FZxu38=;
	b=VcgdlplH+egDxAA7Os9DN4tlkYbhuuwDDt9BBSdHBVF+MK+uP9uUVHF6Z0aX/E/eWF
	L/9zgSRM5azpHtOz8Qo4ZEePQg4/VI63cjHgxapfF3MUH4968X5rjG4JDuUFHWJo9MMu
	lvfhPYiYGI/YqSvf3vO5xG7j7CoSzXJZSM7Xel9cY8oZ2pgcOWYpsTnht6fFMovNOB4w
	/mVreTMV7CdST7UJ3Y6i9k4fFobPfRQr4iUQ8+/sdm9wKv+uTNJrmlz8b+Mih4K04lWQ
	Figt5FKzQXjtew2gpuP68QWyB1hSC9JCUHxlMb4s0nzO/wI30gKCsgUNykf383QicfIe
	B3wA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:from:date:message-id:subject:to;
	bh=f34QC8yjqvxaVYp8x36rfVdnoIsIGFkmMdND5FZxu38=;
	b=LP/Y5fOvRYxz2lqT3eKZ6FvjgPd0/Hy7gjLi35hm849gdwUGyHiI6wzHBEHU6/pysn
	gFfDU2tV/DxX/kp7aw+joOr4GXidoGu5jXF/ZFimG37nHVWEZ1trCwPqpOMj54TLF5Ch
	oAOlcT51McdsWnFIHO0OWvvQr2G58Dg8b5y3WBWWFZrKYEShR2W73AT2DkAuUfVzVEGY
	TcPdsxFeLrrEdqGcelavcvmVQZ9in4MbR+VIZcxHP07JU18Gy2UYmix8TEAhVQBkzKH7
	WOwo/WJ9s/46lDkveDmcwZ77jszKjuHdsspUJNLegYR3F0WSnYqts+RU2kJxhjf4kZrR
	Vq7A==
X-Gm-Message-State: AHPjjUhC1aa0YeauWywIAwItX6gHqdUSXAiUP2bw5fCO2RGM2b/qc7O2
	CQiYs+V8+PPXjiF8kYMBxrAXTQ+IZ65X
X-Google-Smtp-Source: ADKCNb6BLKCPA8HsmS2Ln9nfypj3uvqgCoYNx08TpJiJFneZZVtmcBUHU9yEAaxYWMYfMKMp/iVP20hz/L8LwxVoPxA=
X-Received: by 10.25.204.210 with SMTP id c201mr783254lfg.198.1504265489796;
	Fri, 01 Sep 2017 04:31:29 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.25.152.142 with HTTP; Fri, 1 Sep 2017 04:31:28 -0700 (PDT)
From: Paul Lagerweij <p.a.lagerweij@gmail.com>
Date: Fri, 1 Sep 2017 13:31:28 +0200
Message-ID: <CALysVxs9WP0O17DVWKdPDdmDDyc3UhoyU9YFQgevE96XT2Lkbw@mail.gmail.com>
Subject: ZFS boot environment patch
To: grub-devel@gnu.org
Content-Type: multipart/mixed; boundary="94eb2c1a09842aea6b05581f1acf"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:4010:c07::236
X-Mailman-Approved-At: Fri, 01 Sep 2017 10:18:35 -0400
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
X-List-Received-Date: Fri, 01 Sep 2017 11:31:46 -0000

--94eb2c1a09842aea6b05581f1acf
Content-Type: multipart/alternative; boundary="94eb2c1a09842aea6605581f1acd"

--94eb2c1a09842aea6605581f1acd
Content-Type: text/plain; charset="UTF-8"

Hello,

I've created a patch for util/grub.d/10_linux.in for dynamic ZFS boot
environment entries. I've only tested the patch in Ubuntu 16.04.2 with GRUB
2.02~beta2, ZFS on Linux 0.6.5.6, Linux 4.4.0-83 and 4.4.0-81, but the
patch should work with any root ZFS configuration, because it only changes
the 10_linux shell script. It is designed to work with FreeBSD's beadm
tool, for which I'm currently making a Debian package, but isn't dependent
on beadm. I added the patch as an attachment and would like to request a
review.

Thanks.

--94eb2c1a09842aea6605581f1acd
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Hello,<br><br>I&#39;ve created a patch for util/grub.d/<a =
href=3D"http://10_linux.in" rel=3D"noreferrer" target=3D"_blank">10_linux.i=
n</a> for dynamic ZFS boot environment entries. I&#39;ve only tested the pa=
tch in Ubuntu 16.04.2 with GRUB 2.02~beta2, ZFS on Linux 0.6.5.6, Linux 4.4=
.0-83 and 4.4.0-81, but the patch should work with any root ZFS configurati=
on, because it only changes the 10_linux shell script. It is designed to wo=
rk with FreeBSD&#39;s beadm tool, for which I&#39;m currently making a Debi=
an package, but isn&#39;t dependent on beadm. I added the patch as an attac=
hment and would like to request a review.<br><br>Thanks.<br>
</div>

--94eb2c1a09842aea6605581f1acd--
--94eb2c1a09842aea6b05581f1acf
Content-Type: text/x-patch; charset="US-ASCII"; name="zfs-be-entries.patch"
Content-Disposition: attachment; filename="zfs-be-entries.patch"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_j71stgmb0

ZGlmZiAtLWdpdCBhL3V0aWwvZ3J1Yi5kLzEwX2xpbnV4LmluIGIvdXRpbC9ncnViLmQvMTBfbGlu
dXguaW4KaW5kZXggZGU5MDQ0Yy4uYzlhMzE4ZSAxMDA2NDQKLS0tIGEvdXRpbC9ncnViLmQvMTBf
bGludXguaW4KKysrIGIvdXRpbC9ncnViLmQvMTBfbGludXguaW4KQEAgLTIwLDYgKzIwLDcgQEAg
c2V0IC1lCiBwcmVmaXg9IkBwcmVmaXhAIgogZXhlY19wcmVmaXg9IkBleGVjX3ByZWZpeEAiCiBk
YXRhcm9vdGRpcj0iQGRhdGFyb290ZGlyQCIKK3pmc19iZT0iMCIKIAogLiAiJHBrZ2RhdGFkaXIv
Z3J1Yi1ta2NvbmZpZ19saWIiCiAKQEAgLTYyLDkgKzYzLDE1IEBAIGNhc2UgeCIkR1JVQl9GUyIg
aW4KIAlmaTs7CiAgICAgeHpmcykKIAlycG9vbD1gJHtncnViX3Byb2JlfSAtLWRldmljZSAke0dS
VUJfREVWSUNFfSAtLXRhcmdldD1mc19sYWJlbCAyPi9kZXYvbnVsbCB8fCB0cnVlYAotCWJvb3Rm
cz0iYG1ha2Vfc3lzdGVtX3BhdGhfcmVsYXRpdmVfdG9faXRzX3Jvb3QgLyB8IHNlZCAtZSAicyxA
JCwsImAiCi0JTElOVVhfUk9PVF9ERVZJQ0U9IlpGUz0ke3Jwb29sfSR7Ym9vdGZzfSIKLQk7Owor
CXpmc19hY3RpdmVfYm9vdGZzPSJgenBvb2wgbGlzdCAtSCAtbyBib290ZnMgJHtycG9vbH0gfHwg
dHJ1ZWAiCisJaWYgWyAtbiAiJHt6ZnNfYWN0aXZlX2Jvb3Rmc30iIF0gJiYgWyAiJHt6ZnNfYWN0
aXZlX2Jvb3Rmc30iICE9ICItIiBdICYmIFwKKwkgICBbIGBlY2hvICR7emZzX2FjdGl2ZV9ib290
ZnN9IHwgZ3JlcCAtbyAnLycgfCB3YyAtbGAgLWd0IDEgXTsgdGhlbgorCSAgICB6ZnNfYmU9IjEi
CisJICAgIExJTlVYX1JPT1RfREVWSUNFPSJaRlM9JHt6ZnNfYWN0aXZlX2Jvb3Rmc30iCisJZWxz
ZQorCSAgICBib290ZnM9ImBtYWtlX3N5c3RlbV9wYXRoX3JlbGF0aXZlX3RvX2l0c19yb290IC8g
fCBzZWQgLWUgInMsQCQsLCJgIgorCSAgICBMSU5VWF9ST09UX0RFVklDRT0iWkZTPSR7cnBvb2x9
JHtib290ZnN9IgorCWZpOzsKIGVzYWMKIAogdGl0bGVfY29ycmVjdGlvbl9jb2RlPQpAQCAtMTc3
LDYgKzE4NCwxNiBAQCB0aXRsZV9jb3JyZWN0aW9uX2NvZGU9CiAjIHlldCwgc28gaXQncyBlbXB0
eS4gSW4gYSBzdWJtZW51IGl0IHdpbGwgYmUgZXF1YWwgdG8gJ1x0JyAob25lIHRhYikuCiBzdWJt
ZW51X2luZGVudGF0aW9uPSIiCiAKK2lmIFsgIiR7emZzX2JlfSIgPSAxIF07IHRoZW4KKyAgd2hp
bGUgcmVhZCBaRlNfQkVfTkFNRSBaRlNfT1JJR0lOOyBkbworICAgIGlmIFsgIiR7WkZTX09SSUdJ
Tn0iICE9ICItIiBdOyB0aGVuCisgICAgICB6ZnNfYmVfbGlzdD0iJHt6ZnNfYmVfbGlzdH0gJHta
RlNfQkVfTkFNRX0iCisgICAgZmkKKyAgZG9uZSA8PCBFT0YKK2B6ZnMgbGlzdCAtSCAtdCBmaWxl
c3lzdGVtIC1TIGNyZWF0aW9uIC1vIG5hbWUsb3JpZ2luIC1kIDEgJHt6ZnNfYWN0aXZlX2Jvb3Rm
cyUvKn0gfHwgdHJ1ZWAKK0VPRgorZmkKKwogaXNfdG9wX2xldmVsPXRydWUKIHdoaWxlIFsgIngk
bGlzdCIgIT0gIngiIF0gOyBkbwogICBsaW51eD1gdmVyc2lvbl9maW5kX2xhdGVzdCAkbGlzdGAK
QEAgLTE4NCw2ICsyMDEsMTAgQEAgd2hpbGUgWyAieCRsaXN0IiAhPSAieCIgXSA7IGRvCiAgIGJh
c2VuYW1lPWBiYXNlbmFtZSAkbGludXhgCiAgIGRpcm5hbWU9YGRpcm5hbWUgJGxpbnV4YAogICBy
ZWxfZGlybmFtZT1gbWFrZV9zeXN0ZW1fcGF0aF9yZWxhdGl2ZV90b19pdHNfcm9vdCAkZGlybmFt
ZWAKKyAgIyBJZiBaRlMgQkUgc3VwcG9ydCBhbmQgL2Jvb3QgaXMgaW4gWkZTLgorICBpZiBbICIk
e3pmc19iZX0iID0gMSBdICYmIFsgLW4gIiR7cmVsX2Rpcm5hbWV9IiBdOyB0aGVuCisgICAgcmVs
X2Rpcm5hbWU9Ii8iIiR7emZzX2FjdGl2ZV9ib290ZnMjKi99IiJAL2Jvb3QiCisgIGZpCiAgIHZl
cnNpb249YGVjaG8gJGJhc2VuYW1lIHwgc2VkIC1lICJzLF5bXjAtOV0qLSwsZyJgCiAgIGFsdF92
ZXJzaW9uPWBlY2hvICR2ZXJzaW9uIHwgc2VkIC1lICJzLFwub2xkJCwsZyJgCiAgIGxpbnV4X3Jv
b3RfZGV2aWNlX3RoaXN2ZXJzaW9uPSIke0xJTlVYX1JPT1RfREVWSUNFfSIKQEAgLTIzOCwxMiAr
MjU5LDUzIEBAIHdoaWxlIFsgIngkbGlzdCIgIT0gIngiIF0gOyBkbwogICAgIGlzX3RvcF9sZXZl
bD1mYWxzZQogICBmaQogCi0gIGxpbnV4X2VudHJ5ICIke09TfSIgIiR7dmVyc2lvbn0iIGFkdmFu
Y2VkIFwKLSAgICAgICAgICAgICAgIiR7R1JVQl9DTURMSU5FX0xJTlVYfSAke0dSVUJfQ01ETElO
RV9MSU5VWF9ERUZBVUxUfSIKLSAgaWYgWyAieCR7R1JVQl9ESVNBQkxFX1JFQ09WRVJZfSIgIT0g
Inh0cnVlIiBdOyB0aGVuCi0gICAgbGludXhfZW50cnkgIiR7T1N9IiAiJHt2ZXJzaW9ufSIgcmVj
b3ZlcnkgXAotICAgICAgICAgICAgICAgICJzaW5nbGUgJHtHUlVCX0NNRExJTkVfTElOVVh9Igot
ICBmaQorICBmb3IgbWVudV9lbnRyaWVzX2dyb3VwIGluIGRlZmF1bHQgJHt6ZnNfYmVfbGlzdH07
IGRvCisgICAgZm91bmRfZW50cnk9IjAiCisgICAgaWYgWyAiJHttZW51X2VudHJpZXNfZ3JvdXB9
IiA9ICJkZWZhdWx0IiBdOyB0aGVuCisgICAgICBmb3VuZF9lbnRyeT0iMSIKKyAgICAgIG9zX3Rp
dGxlPSIke09TfSIKKyAgICBlbHNlCisgICAgICBmb3VuZF96ZnNfYmU9IjAiCisgICAgICB6ZnNf
YmVfbmFtZT0ke21lbnVfZW50cmllc19ncm91cH0KKyAgICAgICMgSWYgL2Jvb3QgaXMgbm90IGlu
IFpGUy4KKyAgICAgIGlmIFsgLXogIiR7cmVsX2Rpcm5hbWV9IiBdOyB0aGVuCisgICAgICAgIGZv
dW5kX3pmc19iZT0iMSIKKyAgICAgIGVsc2UKKyAgICAgICAgemZzX2JlX21vdW50ZWQ9ImB6ZnMg
bGlzdCAtSCAtbyBtb3VudGVkICR7emZzX2JlX25hbWV9YCIKKyAgICAgICAgaWYgWyAiJHt6ZnNf
YmVfbW91bnRlZH0iID0gInllcyIgXTsgdGhlbgorICAgICAgICAgIFpGU01OVD1gbW91bnQgfCBn
cmVwIC1tIDEgIl4ke3pmc19iZV9uYW1lfSAiIHwgY3V0IC1kJyAnIC1mMylgCisgICAgICAgIGVs
c2UKKyAgICAgICAgICBaRlNNTlQ9YG1rdGVtcCAtZCAiL3RtcC8kKGVjaG8gJHt6ZnNfYmVfbmFt
ZX0gfCBzZWQgJ3NeL14tXmcnKS5YWFgiIHx8IHRydWVgCisgICAgICAgICAgemZzIHNldCBtb3Vu
dHBvaW50PWxlZ2FjeSAke3pmc19iZV9uYW1lfSB8fCB0cnVlCisgICAgICAgICAgbW91bnQgLXQg
emZzIC1vIHJvICR7emZzX2JlX25hbWV9ICR7WkZTTU5UfSB8fCB0cnVlCisgICAgICAgIGZpCisg
ICAgICAgIGlmIFsgLW4gIiR7WkZTTU5UfSIgXSAmJiBbIC1mICIke1pGU01OVH0vYm9vdC92bWxp
bnV6LSR7dmVyc2lvbn0iIF07IHRoZW4KKyAgICAgICAgICBmb3VuZF96ZnNfYmU9IjEiCisgICAg
ICAgICAgcmVsX2Rpcm5hbWU9Ii8iIiR7emZzX2JlX25hbWUjKi99IiJAL2Jvb3QiCisgICAgICAg
IGZpCisgICAgICAgIGlmIFsgIiR7emZzX2JlX21vdW50ZWR9IiAhPSAieWVzIiBdOyB0aGVuCisg
ICAgICAgICAgdW1vdW50ICR7WkZTTU5UfSAmJiBybSAtcmYgJHtaRlNNTlR9IHx8IHRydWUKKyAg
ICAgICAgICB6ZnMgc2V0IG1vdW50cG9pbnQ9LyAke3pmc19iZV9uYW1lfSB8fCB0cnVlCisgICAg
ICAgIGZpCisgICAgICBmaQorCisgICAgICBpZiBbICIke2ZvdW5kX3pmc19iZX0iID0gMSBdOyB0
aGVuCisgICAgICAgIGZvdW5kX2VudHJ5PSIxIgorICAgICAgICBvc190aXRsZT0iJHtPU30gKCR7
emZzX2JlX25hbWUjIyovfSBCRSkiCisgICAgICAgIGdldHRleHRfcHJpbnRmICJGb3VuZCBaRlMg
Ym9vdCBlbnZpcm9ubWVudDogKCVzIEJFKSAlc1xuIiAiJHt6ZnNfYmVfbmFtZSMjKi99IiAiJGxp
bnV4IiA+JjIKKyAgICAgICAgbGludXhfcm9vdF9kZXZpY2VfdGhpc3ZlcnNpb249IlpGUz0ke3pm
c19iZV9uYW1lfSIKKyAgICAgIGZpCisgICAgZmkKKworICAgIGlmIFsgIiR7Zm91bmRfZW50cnl9
IiA9IDEgXTsgdGhlbgorICAgICAgbGludXhfZW50cnkgIiR7b3NfdGl0bGV9IiAiJHt2ZXJzaW9u
fSIgYWR2YW5jZWQgXAorICAgICAgICAgICAgICAgICAgIiR7R1JVQl9DTURMSU5FX0xJTlVYfSAk
e0dSVUJfQ01ETElORV9MSU5VWF9ERUZBVUxUfSIKKyAgICAgIGlmIFsgIngke0dSVUJfRElTQUJM
RV9SRUNPVkVSWX0iICE9ICJ4dHJ1ZSIgXTsgdGhlbgorICAgICAgICBsaW51eF9lbnRyeSAiJHtv
c190aXRsZX0iICIke3ZlcnNpb259IiByZWNvdmVyeSBcCisgICAgICAgICAgICAgICAgICAgICJz
aW5nbGUgJHtHUlVCX0NNRExJTkVfTElOVVh9IgorICAgICAgZmkKKyAgICBmaQorICBkb25lCiAK
ICAgbGlzdD1gZWNobyAkbGlzdCB8IHRyICcgJyAnXG4nIHwgZmdyZXAgLXZ4ICIkbGludXgiIHwg
dHIgJ1xuJyAnICdgCiBkb25lCg==
--94eb2c1a09842aea6b05581f1acf--

