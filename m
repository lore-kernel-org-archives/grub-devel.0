Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dsnnP-0006NJ-Bx
	for mharc-grub-devel@gnu.org; Fri, 15 Sep 2017 06:24:27 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:41151)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <p.a.lagerweij@gmail.com>) id 1dsnnN-0006N6-4x
	for grub-devel@gnu.org; Fri, 15 Sep 2017 06:24:26 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <p.a.lagerweij@gmail.com>) id 1dsnnL-0006hI-WA
	for grub-devel@gnu.org; Fri, 15 Sep 2017 06:24:25 -0400
Received: from mail-lf0-x244.google.com ([2a00:1450:4010:c07::244]:33595)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <p.a.lagerweij@gmail.com>)
	id 1dsnnL-0006g5-Ir
	for grub-devel@gnu.org; Fri, 15 Sep 2017 06:24:23 -0400
Received: by mail-lf0-x244.google.com with SMTP id y15so976424lfd.0
	for <grub-devel@gnu.org>; Fri, 15 Sep 2017 03:24:23 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:from:date:message-id:subject:to;
	bh=evr5b5uKSZZCnk/+xlZxVbjdn49bayRKJuLVGytPuUQ=;
	b=lKF/Y5Mj3HimePa3AusRN8AIjHlj4W7phy5VQnoRzGoQh07YpORv2JUEnrK7fSYD+X
	Il1HczjEL364osBzQLuwgSuXTPnVoeM2TvttThZ5S24Wh8stc3E30/PVnjLBjaFmy/CW
	Um1EEgkUo825TGf07v/bztwZNGM92L5sqUvMEB+E7Vf2Po8rHLSzKrC9bA7jXZOBG7mm
	PsO9jjQbilOndGnW9Ucl9FTjPu2UjgWkWViOTcavxfR2D3QsiR8LtUoj7xT3jEQe6GA4
	cJyUYKm8W/CPzzk0miscph4hFCdcruGT4KyHdu2FZINUg7apCZ62peyQK8m0/FL+aVdO
	cfdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:from:date:message-id:subject:to;
	bh=evr5b5uKSZZCnk/+xlZxVbjdn49bayRKJuLVGytPuUQ=;
	b=VpU/XzIxSKADrRVMNC4XHYhcRy9fgiO/FaYS9no8VemKSz+Rdk4o2EYTQOWsaX2KM2
	Wg/AlVBR7NEFWXy6SwlVSzLnIuNR5eoz8kMSFHVhaj0mAOfLnMBtUr8v8M3ZdRnsFe4H
	sIcRbrRs0U/h/PkWUsP9Lbyw6eohvOFnto+2DZxF32Um8a3FmbKvRZ2N+OQdUhxZOc9n
	CFYGqsN25rZEt68RINtzfY4wmNwfQOPSEAJQ8IJQoSba7nbhjByfW892JSi8RKs19FtG
	Wb8kP3X8AAIgjdvZ0ELbk8nKmRJfGxn+Uh52cobiNPvFGjGwYQeCW1LE1cysawulTJUB
	hiGw==
X-Gm-Message-State: AHPjjUhjPFxS67EnH0wWpN6lDOAeYqOiMdNek6gFxCtzWsJ3lc5K69JL
	mIF4iA5LrLhO1Ea224YqY+SZaW2U81oIxIgtif0Kwg==
X-Google-Smtp-Source: ADKCNb4gVNYHvMe4NPLjXsSoD4TtEt2XR3KsmP3sR5ZGShWytPp7Ng2DspqN5/n/GUD3HLu9COvQes0LGBd1JWywb48=
X-Received: by 10.46.68.197 with SMTP id b66mr6995162ljf.118.1505471061934;
	Fri, 15 Sep 2017 03:24:21 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.25.152.142 with HTTP; Fri, 15 Sep 2017 03:24:20 -0700 (PDT)
From: Paul Lagerweij <p.a.lagerweij@gmail.com>
Date: Fri, 15 Sep 2017 12:24:20 +0200
Message-ID: <CALysVxu+tgYFT=Ru-m2Faxti5ocifRzAODyc_fLSOEiazzyS4A@mail.gmail.com>
Subject: Re: ZFS boot environment patch
To: grub-devel@gnu.org
Content-Type: multipart/mixed; boundary="94eb2c1cddfcdddd87055937cba4"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:4010:c07::244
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
X-List-Received-Date: Fri, 15 Sep 2017 10:24:26 -0000

--94eb2c1cddfcdddd87055937cba4
Content-Type: multipart/alternative; boundary="94eb2c1cddfcdddd83055937cba2"

--94eb2c1cddfcdddd83055937cba2
Content-Type: text/plain; charset="UTF-8"

On Fri, 15 Sep 2017 at 00:57:39AM +0100, Colin Watson wrote:
> A reasonable solution to this kind of thing is to set
> PATH="$PATH:/sbin:/usr/sbin" to ensure that utilities there are
> available.

I edited the patch and tested it. Now everywhere where I use the zpool or
zfs commands I temporarily extend $PATH with PATH="$PATH:/sbin:/usr/sbin".

Signed-off-by: Paul Lagerweij <p.a.lagerweij@gmail.com>

--94eb2c1cddfcdddd83055937cba2
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">On Fri, 15 Sep 2017 at 00:57:39AM +0100, Colin Watson wrot=
e:<br>&gt; A reasonable solution to this kind of thing is to set<br>&gt; PA=
TH=3D&quot;$PATH:/sbin:/usr/sbin&quot; to ensure that utilities there are<b=
r>&gt; available.<br><br>I edited the patch and tested it. Now everywhere w=
here I use the zpool or zfs commands I temporarily extend $PATH with PATH=
=3D&quot;$PATH:/sbin:/usr/sbin&quot;.<br><br>Signed-off-by: Paul Lagerweij =
&lt;<a href=3D"mailto:p.a.lagerweij@gmail.com">p.a.lagerweij@gmail.com</a>&=
gt;<br></div>

--94eb2c1cddfcdddd83055937cba2--
--94eb2c1cddfcdddd87055937cba4
Content-Type: text/x-patch; charset="US-ASCII"; name="zfs-be-entries-with-path.patch"
Content-Disposition: attachment; filename="zfs-be-entries-with-path.patch"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_j7lql62l0

ZGlmZiAtLWdpdCBhL3V0aWwvZ3J1Yi5kLzEwX2xpbnV4LmluIGIvdXRpbC9ncnViLmQvMTBfbGlu
dXguaW4KaW5kZXggZGU5MDQ0Yy4uOGJlMGFjYiAxMDA2NDQKLS0tIGEvdXRpbC9ncnViLmQvMTBf
bGludXguaW4KKysrIGIvdXRpbC9ncnViLmQvMTBfbGludXguaW4KQEAgLTIwLDYgKzIwLDcgQEAg
c2V0IC1lCiBwcmVmaXg9IkBwcmVmaXhAIgogZXhlY19wcmVmaXg9IkBleGVjX3ByZWZpeEAiCiBk
YXRhcm9vdGRpcj0iQGRhdGFyb290ZGlyQCIKK3pmc19iZT0iMCIKIAogLiAiJHBrZ2RhdGFkaXIv
Z3J1Yi1ta2NvbmZpZ19saWIiCiAKQEAgLTYyLDkgKzYzLDE4IEBAIGNhc2UgeCIkR1JVQl9GUyIg
aW4KIAlmaTs7CiAgICAgeHpmcykKIAlycG9vbD1gJHtncnViX3Byb2JlfSAtLWRldmljZSAke0dS
VUJfREVWSUNFfSAtLXRhcmdldD1mc19sYWJlbCAyPi9kZXYvbnVsbCB8fCB0cnVlYAotCWJvb3Rm
cz0iYG1ha2Vfc3lzdGVtX3BhdGhfcmVsYXRpdmVfdG9faXRzX3Jvb3QgLyB8IHNlZCAtZSAicyxA
JCwsImAiCi0JTElOVVhfUk9PVF9ERVZJQ0U9IlpGUz0ke3Jwb29sfSR7Ym9vdGZzfSIKLQk7Owor
CW9sZF9wYXRoPSIkUEFUSCIKKwlQQVRIPSIkUEFUSDovc2JpbjovdXNyL3NiaW4iCisJemZzX2Fj
dGl2ZV9ib290ZnM9ImB6cG9vbCBsaXN0IC1IIC1vIGJvb3RmcyAke3Jwb29sfSB8fCB0cnVlYCIK
KwlQQVRIPSIkb2xkX3BhdGgiCisJaWYgWyAtbiAiJHt6ZnNfYWN0aXZlX2Jvb3Rmc30iIF0gJiYg
WyAiJHt6ZnNfYWN0aXZlX2Jvb3Rmc30iICE9ICItIiBdICYmIFwKKwkgICBbIGBlY2hvICR7emZz
X2FjdGl2ZV9ib290ZnN9IHwgZ3JlcCAtbyAnLycgfCB3YyAtbGAgLWd0IDEgXTsgdGhlbgorCSAg
ICB6ZnNfYmU9IjEiCisJICAgIExJTlVYX1JPT1RfREVWSUNFPSJaRlM9JHt6ZnNfYWN0aXZlX2Jv
b3Rmc30iCisJZWxzZQorCSAgICBib290ZnM9ImBtYWtlX3N5c3RlbV9wYXRoX3JlbGF0aXZlX3Rv
X2l0c19yb290IC8gfCBzZWQgLWUgInMsQCQsLCJgIgorCSAgICBMSU5VWF9ST09UX0RFVklDRT0i
WkZTPSR7cnBvb2x9JHtib290ZnN9IgorCWZpOzsKIGVzYWMKIAogdGl0bGVfY29ycmVjdGlvbl9j
b2RlPQpAQCAtMTc3LDYgKzE4NywxOSBAQCB0aXRsZV9jb3JyZWN0aW9uX2NvZGU9CiAjIHlldCwg
c28gaXQncyBlbXB0eS4gSW4gYSBzdWJtZW51IGl0IHdpbGwgYmUgZXF1YWwgdG8gJ1x0JyAob25l
IHRhYikuCiBzdWJtZW51X2luZGVudGF0aW9uPSIiCiAKK2lmIFsgIiR7emZzX2JlfSIgPSAxIF07
IHRoZW4KKyAgb2xkX3BhdGg9IiRQQVRIIgorICBQQVRIPSIkUEFUSDovc2JpbjovdXNyL3NiaW4i
CisgIHdoaWxlIHJlYWQgWkZTX0JFX05BTUUgWkZTX09SSUdJTjsgZG8KKyAgICBpZiBbICIke1pG
U19PUklHSU59IiAhPSAiLSIgXTsgdGhlbgorICAgICAgemZzX2JlX2xpc3Q9IiR7emZzX2JlX2xp
c3R9ICR7WkZTX0JFX05BTUV9IgorICAgIGZpCisgIGRvbmUgPDwgRU9GCitgemZzIGxpc3QgLUgg
LXQgZmlsZXN5c3RlbSAtUyBjcmVhdGlvbiAtbyBuYW1lLG9yaWdpbiAtZCAxICR7emZzX2FjdGl2
ZV9ib290ZnMlLyp9IHx8IHRydWVgCitFT0YKKyAgUEFUSD0iJG9sZF9wYXRoIgorZmkKKwogaXNf
dG9wX2xldmVsPXRydWUKIHdoaWxlIFsgIngkbGlzdCIgIT0gIngiIF0gOyBkbwogICBsaW51eD1g
dmVyc2lvbl9maW5kX2xhdGVzdCAkbGlzdGAKQEAgLTE4NCw2ICsyMDcsMTAgQEAgd2hpbGUgWyAi
eCRsaXN0IiAhPSAieCIgXSA7IGRvCiAgIGJhc2VuYW1lPWBiYXNlbmFtZSAkbGludXhgCiAgIGRp
cm5hbWU9YGRpcm5hbWUgJGxpbnV4YAogICByZWxfZGlybmFtZT1gbWFrZV9zeXN0ZW1fcGF0aF9y
ZWxhdGl2ZV90b19pdHNfcm9vdCAkZGlybmFtZWAKKyAgIyBJZiBaRlMgQkUgc3VwcG9ydCBhbmQg
L2Jvb3QgaXMgaW4gWkZTLgorICBpZiBbICIke3pmc19iZX0iID0gMSBdICYmIFsgLW4gIiR7cmVs
X2Rpcm5hbWV9IiBdOyB0aGVuCisgICAgcmVsX2Rpcm5hbWU9Ii8iIiR7emZzX2FjdGl2ZV9ib290
ZnMjKi99IiJAL2Jvb3QiCisgIGZpCiAgIHZlcnNpb249YGVjaG8gJGJhc2VuYW1lIHwgc2VkIC1l
ICJzLF5bXjAtOV0qLSwsZyJgCiAgIGFsdF92ZXJzaW9uPWBlY2hvICR2ZXJzaW9uIHwgc2VkIC1l
ICJzLFwub2xkJCwsZyJgCiAgIGxpbnV4X3Jvb3RfZGV2aWNlX3RoaXN2ZXJzaW9uPSIke0xJTlVY
X1JPT1RfREVWSUNFfSIKQEAgLTIzOCwxMiArMjY1LDU2IEBAIHdoaWxlIFsgIngkbGlzdCIgIT0g
IngiIF0gOyBkbwogICAgIGlzX3RvcF9sZXZlbD1mYWxzZQogICBmaQogCi0gIGxpbnV4X2VudHJ5
ICIke09TfSIgIiR7dmVyc2lvbn0iIGFkdmFuY2VkIFwKLSAgICAgICAgICAgICAgIiR7R1JVQl9D
TURMSU5FX0xJTlVYfSAke0dSVUJfQ01ETElORV9MSU5VWF9ERUZBVUxUfSIKLSAgaWYgWyAieCR7
R1JVQl9ESVNBQkxFX1JFQ09WRVJZfSIgIT0gInh0cnVlIiBdOyB0aGVuCi0gICAgbGludXhfZW50
cnkgIiR7T1N9IiAiJHt2ZXJzaW9ufSIgcmVjb3ZlcnkgXAotICAgICAgICAgICAgICAgICJzaW5n
bGUgJHtHUlVCX0NNRExJTkVfTElOVVh9IgotICBmaQorICBmb3IgbWVudV9lbnRyaWVzX2dyb3Vw
IGluIGRlZmF1bHQgJHt6ZnNfYmVfbGlzdH07IGRvCisgICAgZm91bmRfZW50cnk9IjAiCisgICAg
aWYgWyAiJHttZW51X2VudHJpZXNfZ3JvdXB9IiA9ICJkZWZhdWx0IiBdOyB0aGVuCisgICAgICBm
b3VuZF9lbnRyeT0iMSIKKyAgICAgIG9zX3RpdGxlPSIke09TfSIKKyAgICBlbHNlCisgICAgICBm
b3VuZF96ZnNfYmU9IjAiCisgICAgICB6ZnNfYmVfbmFtZT0ke21lbnVfZW50cmllc19ncm91cH0K
KyAgICAgICMgSWYgL2Jvb3QgaXMgbm90IGluIFpGUy4KKyAgICAgIGlmIFsgLXogIiR7cmVsX2Rp
cm5hbWV9IiBdOyB0aGVuCisgICAgICAgIGZvdW5kX3pmc19iZT0iMSIKKyAgICAgIGVsc2UKKyAg
ICAgICAgb2xkX3BhdGg9IiRQQVRIIgorICAgICAgICBQQVRIPSIkUEFUSDovc2JpbjovdXNyL3Ni
aW4iCisgICAgICAgIHpmc19iZV9tb3VudGVkPSJgemZzIGxpc3QgLUggLW8gbW91bnRlZCAke3pm
c19iZV9uYW1lfWAiCisgICAgICAgIGlmIFsgIiR7emZzX2JlX21vdW50ZWR9IiA9ICJ5ZXMiIF07
IHRoZW4KKyAgICAgICAgICBaRlNNTlQ9YG1vdW50IHwgZ3JlcCAtbSAxICJeJHt6ZnNfYmVfbmFt
ZX0gIiB8IGN1dCAtZCcgJyAtZjMpYAorICAgICAgICBlbHNlCisgICAgICAgICAgWkZTTU5UPWBt
a3RlbXAgLWQgIi90bXAvJChlY2hvICR7emZzX2JlX25hbWV9IHwgc2VkICdzXi9eLV5nJykuWFhY
IiB8fCB0cnVlYAorICAgICAgICAgIHpmcyBzZXQgbW91bnRwb2ludD1sZWdhY3kgJHt6ZnNfYmVf
bmFtZX0gfHwgdHJ1ZQorICAgICAgICAgIG1vdW50IC10IHpmcyAtbyBybyAke3pmc19iZV9uYW1l
fSAke1pGU01OVH0gfHwgdHJ1ZQorICAgICAgICBmaQorICAgICAgICBpZiBbIC1uICIke1pGU01O
VH0iIF0gJiYgWyAtZiAiJHtaRlNNTlR9L2Jvb3Qvdm1saW51ei0ke3ZlcnNpb259IiBdOyB0aGVu
CisgICAgICAgICAgZm91bmRfemZzX2JlPSIxIgorICAgICAgICAgIHJlbF9kaXJuYW1lPSIvIiIk
e3pmc19iZV9uYW1lIyovfSIiQC9ib290IgorICAgICAgICBmaQorICAgICAgICBpZiBbICIke3pm
c19iZV9tb3VudGVkfSIgIT0gInllcyIgXTsgdGhlbgorICAgICAgICAgIHVtb3VudCAke1pGU01O
VH0gJiYgcm0gLXJmICR7WkZTTU5UfSB8fCB0cnVlCisgICAgICAgICAgemZzIHNldCBtb3VudHBv
aW50PS8gJHt6ZnNfYmVfbmFtZX0gfHwgdHJ1ZQorICAgICAgICBmaQorICAgICAgICBQQVRIPSIk
b2xkX3BhdGgiCisgICAgICBmaQorCisgICAgICBpZiBbICIke2ZvdW5kX3pmc19iZX0iID0gMSBd
OyB0aGVuCisgICAgICAgIGZvdW5kX2VudHJ5PSIxIgorICAgICAgICBvc190aXRsZT0iJHtPU30g
KCR7emZzX2JlX25hbWUjIyovfSBCRSkiCisgICAgICAgIGdldHRleHRfcHJpbnRmICJGb3VuZCBa
RlMgYm9vdCBlbnZpcm9ubWVudDogKCVzIEJFKSAlc1xuIiAiJHt6ZnNfYmVfbmFtZSMjKi99IiAi
JGxpbnV4IiA+JjIKKyAgICAgICAgbGludXhfcm9vdF9kZXZpY2VfdGhpc3ZlcnNpb249IlpGUz0k
e3pmc19iZV9uYW1lfSIKKyAgICAgIGZpCisgICAgZmkKKworICAgIGlmIFsgIiR7Zm91bmRfZW50
cnl9IiA9IDEgXTsgdGhlbgorICAgICAgbGludXhfZW50cnkgIiR7b3NfdGl0bGV9IiAiJHt2ZXJz
aW9ufSIgYWR2YW5jZWQgXAorICAgICAgICAgICAgICAgICAgIiR7R1JVQl9DTURMSU5FX0xJTlVY
fSAke0dSVUJfQ01ETElORV9MSU5VWF9ERUZBVUxUfSIKKyAgICAgIGlmIFsgIngke0dSVUJfRElT
QUJMRV9SRUNPVkVSWX0iICE9ICJ4dHJ1ZSIgXTsgdGhlbgorICAgICAgICBsaW51eF9lbnRyeSAi
JHtvc190aXRsZX0iICIke3ZlcnNpb259IiByZWNvdmVyeSBcCisgICAgICAgICAgICAgICAgICAg
ICJzaW5nbGUgJHtHUlVCX0NNRExJTkVfTElOVVh9IgorICAgICAgZmkKKyAgICBmaQorICBkb25l
CiAKICAgbGlzdD1gZWNobyAkbGlzdCB8IHRyICcgJyAnXG4nIHwgZmdyZXAgLXZ4ICIkbGludXgi
IHwgdHIgJ1xuJyAnICdgCiBkb25lCg==
--94eb2c1cddfcdddd87055937cba4--

