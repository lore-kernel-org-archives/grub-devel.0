Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MGIR8-00050D-58
	for mharc-grub-devel@gnu.org; Mon, 15 Jun 2009 16:05:46 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MGIR6-0004vw-4I
	for grub-devel@gnu.org; Mon, 15 Jun 2009 16:05:44 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MGIR0-0004hu-U4
	for grub-devel@gnu.org; Mon, 15 Jun 2009 16:05:43 -0400
Received: from [199.232.76.173] (port=32890 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MGIR0-0004hR-Nm
	for grub-devel@gnu.org; Mon, 15 Jun 2009 16:05:38 -0400
Received: from mail-bw0-f216.google.com ([209.85.218.216]:54630)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MGIR0-0005n8-0b
	for grub-devel@gnu.org; Mon, 15 Jun 2009 16:05:38 -0400
Received: by bwz12 with SMTP id 12so972702bwz.42
	for <grub-devel@gnu.org>; Mon, 15 Jun 2009 13:05:37 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=Nb50FbWRJnhgT3UZ3A3Dhw3rkm1LTY3WFMLu2PZEheE=;
	b=BkCBetebsQlCcROa48Ru/8U2g2PshHkXS60WypH9F2QV7sh1CfqLzxyBRMyJyV5jta
	n2xqdJ5np3bccNi4p3gzsYy4NUUrWFeZvk45APF2nXcVECdoVzJXT2VUqSn2UaxryY3y
	Jaqh036o/Bx+VCrYiR9+ylqwOfJeDZydNoG9c=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=T2gSr3fx5qmz+BlUmHZpZrA1ncJuVk0xW2B70NL/7pZRJBWeLjulQAaAClcMozVy3G
	WFJkh+wN8ogx6OM03LyBfoYSzIWkFFjYQJmpQg3XbU9UkirduMKsD2CY8+tG3+fQw75F
	GcYrpqGBMnv0wJj0+8alfvGPLo3xJe/aX45AM=
MIME-Version: 1.0
Received: by 10.204.71.65 with SMTP id g1mr2039843bkj.27.1245096337151; Mon, 
	15 Jun 2009 13:05:37 -0700 (PDT)
In-Reply-To: <fd8d61830906151241n64598813me2aad1eb3b5a6408@mail.gmail.com>
References: <fd8d61830906151241n64598813me2aad1eb3b5a6408@mail.gmail.com>
Date: Mon, 15 Jun 2009 22:05:37 +0200
Message-ID: <d7ead6de0906151305l17f8c0c1rabb62f6680a3f522@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=00504502ddc6e3176c046c689421
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: how to boot Xen Dom0 in Grub2 SVN trunk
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
X-List-Received-Date: Mon, 15 Jun 2009 20:05:44 -0000

--00504502ddc6e3176c046c689421
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

On Mon, Jun 15, 2009 at 9:41 PM, uzer cheg<usercheg@gmail.com> wrote:
> Dear all,
> I'd like to ask you for an advice=A0regarding Xen Dom0 support in
> current Grub2 trunk.
> Has anybody tried to boot Xen Dom0 by Grub2 on latest versions (r=A02322
> for instance)?
>
> I installed Debian Linux 5.0 (lenny) with Dom0.
> It works fine and loads in Xen Dom0 via legacy grub supplied by Debian.
> Than I got latest grub2 via svn and built it as usual. Also I made
> custom=A0/grub2/core.img by grub-mkimage
> On start=A0computer loads old legacy grub. Than it loads grub2 as
> # kernel /grub2/core.img
> Grub2 starts fine and I try to load Xen.
> menuentry "xen" {
>
> =A0 =A0 =A0 =A0 multiboot /boot/xen-3.2-1-amd64.gz dom0_mem=3D640M
> =A0 =A0 =A0 =A0 module /boot/vmlinuz-2.6.26-1-amd64 root=3D/dev/mapper/ma=
inVG-rootLV ro
> =A0 =A0 =A0 =A0 module /boot/initrd.img-2.6.26-1-amd64
>
> }
>
> It tries to boot and crash with message
> ...
> (XEN) Early fatal page fault at e008:ffff828c801da4a2 ... etc
> (XEN) Stack dump
>
> I tried to load xen by using command
> multiboot /boot/xen-3.2-1-amd64.gz dom0_mem=3D640M
>
xen 3.3 has a bug which results in this behaviour. Either use xen 3.4
or try attached dirty workaround for grub2
> Result was the same.
>
>
> Please remeber that the same Xen Dom0 boots Ok via grub legacy.
>
> Do I have to add any special commands to grub2.cfg ?
>
> Is it Xen's fault and do I have to upgrade it?
>
>
> Thank you in advance.
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



--=20
Regards
Vladimir 'phcoder' Serbinenko

--00504502ddc6e3176c046c689421
Content-Type: text/x-diff; charset=US-ASCII; name="modmem.diff"
Content-Disposition: attachment; filename="modmem.diff"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_fvzm7fe80

ZGlmZiAtLWdpdCBhL2xvYWRlci9pMzg2L211bHRpYm9vdC5jIGIvbG9hZGVyL2kzODYvbXVsdGli
b290LmMKaW5kZXggYTU5MDg1Yy4uOTQ3MmY2MSAxMDA2NDQKLS0tIGEvbG9hZGVyL2kzODYvbXVs
dGlib290LmMKKysrIGIvbG9hZGVyL2kzODYvbXVsdGlib290LmMKQEAgLTI2OSw3ICsyNjksOCBA
QCBncnViX211bHRpYm9vdCAoaW50IGFyZ2MsIGNoYXIgKmFyZ3ZbXSkKICAgZ3J1Yl9tdWx0aWJv
b3RfcGF5bG9hZF9zaXplID0gY21kbGluZV9sZW5ndGgKICAgICAvKiBib290X2xvYWRlcl9uYW1l
X2xlbmd0aCBtaWdodCBuZWVkIHRvIGdyb3cgZm9yIG1iaSxldGMgdG8gYmUgYWxpZ25lZCAoc2Vl
IGJlbG93KSAqLwogICAgICsgYm9vdF9sb2FkZXJfbmFtZV9sZW5ndGggKyAzCi0gICAgKyBzaXpl
b2YgKHN0cnVjdCBncnViX211bHRpYm9vdF9pbmZvKSArIG1tYXBfbGVuZ3RoOworICAgICsgc2l6
ZW9mIChzdHJ1Y3QgZ3J1Yl9tdWx0aWJvb3RfaW5mbykgKyBtbWFwX2xlbmd0aAorICAgICsgMTAw
MDAwOwogCiAgIGlmIChoZWFkZXItPmZsYWdzICYgTVVMVElCT09UX0FPVVRfS0xVREdFKQogICAg
IHsKQEAgLTMxNSw2ICszMTYsNyBAQCBncnViX211bHRpYm9vdCAoaW50IGFyZ2MsIGNoYXIgKmFy
Z3ZbXSkKICAgbWJpX2Rlc3QgPSBtYmlfYWRkciAoZ3J1Yl9tdWx0aWJvb3RfcGF5bG9hZF9kZXN0
KTsKICAgZ3J1Yl9tZW1zZXQgKG1iaSwgMCwgc2l6ZW9mIChzdHJ1Y3QgZ3J1Yl9tdWx0aWJvb3Rf
aW5mbykpOwogICBtYmktPm1tYXBfbGVuZ3RoID0gbW1hcF9sZW5ndGg7CisgIG1iaS0+bW9kc19h
ZGRyID0gbW1hcF9hZGRyIChncnViX211bHRpYm9vdF9wYXlsb2FkX2Rlc3QpICsgbW1hcF9sZW5n
dGg7CiAgIAogICBncnViX2ZpbGxfbXVsdGlib290X21tYXAgKG1tYXBfYWRkciAoZ3J1Yl9tdWx0
aWJvb3RfcGF5bG9hZF9vcmlnKSk7CiAKQEAgLTQ0MCw4ICs0NDIsOCBAQCBncnViX21vZHVsZSAg
KGludCBhcmdjLCBjaGFyICphcmd2W10pCiAgICAgewogICAgICAgc3RydWN0IGdydWJfbW9kX2xp
c3QgKm1vZGxpc3QgPSAoc3RydWN0IGdydWJfbW9kX2xpc3QgKikgbWJpLT5tb2RzX2FkZHI7CiAK
LSAgICAgIG1vZGxpc3QgPSBncnViX3JlYWxsb2MgKG1vZGxpc3QsIChtYmktPm1vZHNfY291bnQg
KyAxKQotCQkJICAgICAgICAgICAgICAgKiBzaXplb2YgKHN0cnVjdCBncnViX21vZF9saXN0KSk7
CisgICAgICAvLyBtb2RsaXN0ID0gZ3J1Yl9yZWFsbG9jIChtb2RsaXN0LCAobWJpLT5tb2RzX2Nv
dW50ICsgMSkKKyAgICAgIC8vCQkJICAgICAgICAgICAgICAgKiBzaXplb2YgKHN0cnVjdCBncnVi
X21vZF9saXN0KSk7CiAgICAgICBpZiAoISBtb2RsaXN0KQogCWdvdG8gZmFpbDsKICAgICAgIG1i
aS0+bW9kc19hZGRyID0gKGdydWJfdWludDMyX3QpIG1vZGxpc3Q7CkBAIC00NTQsNyArNDU2LDgg
QEAgZ3J1Yl9tb2R1bGUgIChpbnQgYXJnYywgY2hhciAqYXJndltdKQogICAgIH0KICAgZWxzZQog
ICAgIHsKLSAgICAgIHN0cnVjdCBncnViX21vZF9saXN0ICptb2RsaXN0ID0gZ3J1Yl9tYWxsb2Mg
KHNpemVvZiAoc3RydWN0IGdydWJfbW9kX2xpc3QpKTsKKyAgICAgIHN0cnVjdCBncnViX21vZF9s
aXN0ICptb2RsaXN0ID0gKHN0cnVjdCBncnViX21vZF9saXN0ICopIG1iaS0+bW9kc19hZGRyOwor
ICAgICAgLy8gICAgICBzdHJ1Y3QgZ3J1Yl9tb2RfbGlzdCAqbW9kbGlzdCA9IGdydWJfbWFsbG9j
IChzaXplb2YgKHN0cnVjdCBncnViX21vZF9saXN0KSk7CiAgICAgICBpZiAoISBtb2RsaXN0KQog
CWdvdG8gZmFpbDsKICAgICAgIG1vZGxpc3QtPm1vZF9zdGFydCA9IChncnViX3VpbnQzMl90KSBt
b2R1bGU7Cg==
--00504502ddc6e3176c046c689421--


