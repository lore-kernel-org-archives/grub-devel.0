Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OSrJ0-0001Pe-Hr
	for mharc-grub-devel@gnu.org; Sun, 27 Jun 2010 08:49:50 -0400
Received: from [140.186.70.92] (port=55143 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OSJLP-0002Vu-67
	for grub-devel@gnu.org; Fri, 25 Jun 2010 20:34:04 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <dantecinco@gmail.com>) id 1OSJLN-0000o0-PR
	for grub-devel@gnu.org; Fri, 25 Jun 2010 20:34:03 -0400
Received: from mail-gx0-f169.google.com ([209.85.161.169]:61326)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <dantecinco@gmail.com>) id 1OSJLN-0000nv-MA
	for grub-devel@gnu.org; Fri, 25 Jun 2010 20:34:01 -0400
Received: by gxk24 with SMTP id 24so1089583gxk.0
	for <grub-devel@gnu.org>; Fri, 25 Jun 2010 17:34:00 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:received:date:message-id
	:subject:from:to:content-type;
	bh=SaUg53xczxh8KM99qiymyKzrRRneZvWMyGagAeSlQ8Y=;
	b=dJNerQeUpPAbtXCAwYON6tKR0CJt5BErL67PSPMJzsvXSO8TIeoQBVCU6X/WV1HneG
	Q76NpwQbCIs1z03KIOuIA4bTw+sl6hpe3zjerm0//sIrNmMi9WbcKYu7FQS5u8I51r8g
	Q97uZC2j6B3muDLUt3MFzlUInD6wpCiz/TEfc=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=SG0Isfq+XwHtKdgzGP8J1ATZvY3K+HiMngm0hZ7Om2VRThvEtoRCTfhyKzRHg9RaUo
	SDsV+ThRM9X1QSf9MVzgliyg1CMavyfZAHyJxE1PPtdTudLnDyNIXwfmDSQYOQDIGWKc
	es1iWbp05j5tHhfxovfC4vEBnamS+9Fe9ua3c=
MIME-Version: 1.0
Received: by 10.100.246.4 with SMTP id t4mr1929474anh.138.1277512440378; Fri, 
	25 Jun 2010 17:34:00 -0700 (PDT)
Received: by 10.100.191.17 with HTTP; Fri, 25 Jun 2010 17:34:00 -0700 (PDT)
Date: Fri, 25 Jun 2010 17:34:00 -0700
Message-ID: <AANLkTikGcCfRrJKl52HvUGT4eTpa78ogOosBpD-1g5BT@mail.gmail.com>
From: Dante Cinco <dantecinco@gmail.com>
To: grub-devel@gnu.org
Content-Type: multipart/mixed; boundary=0016e68ea0a534748c0489e40ba1
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Mailman-Approved-At: Sun, 27 Jun 2010 08:49:48 -0400
Subject: [PATCH] Changes to 10_linux (based on grub2 1.98) to generate boot 
	stanza for Xen hypervisor (fix for bug #30257)
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 26 Jun 2010 00:34:04 -0000

--0016e68ea0a534748c0489e40ba1
Content-Type: multipart/alternative; boundary=0016e68ea0a53474800489e40b9f

--0016e68ea0a53474800489e40b9f
Content-Type: text/plain; charset=ISO-8859-1

I have attached a patch that will add the capability in the 10_linux grub2
script to detect and generate boot stanzas in grub.cfg for Xen hypervisors
(if present). It relies on the presence of CONFIG_XEN_DOM0=y to identify
dom0 kernels and pairs them with each version of the hypervisor that is
present. It uses the multiboot command for the Xen hypervisor image and the
module command for the vmlinuz kernel and initrd.img. It also explicitly
sources /etc/default/grub to define a new Xen-only variable called
GRUB_CMDLINE_XEN_DEFAULT. The alternative is to export this in
/usr/sbin/grub-mkconfig like the other GRUB variables. It will also generate
a boot stanza for the dom0 kernel without the hypervisor (in case the
hypervisor is broken).

There is a GNU GRUB bug filed on this which is bug #30257: 10_linux ignores
xen hypervisor entries and dom0 kernels.

Here's an example of an actual Xen boot stanza. The dummy=dummy in the
vmlinuz line is needed due to some bug in GRUB or Xen. Without it, the boot
will hang or stop and hit the initramfs (BusyBox) prompt.

/boot/grub/grub.cfg:

menuentry 'xen-4.0 osa-dom0 , with Linux 2.6.32.15-xen' --class osa-dom0
--class gnu-linux --class gnu --class os {
recordfail
insmod lvm
insmod ext2
set root='(system-dom0_0)'
search --no-floppy --fs-uuid --set cc290394-fa2a-4e13-9024-3bc5a5b9215d
multiboot /boot/xen-4.0.gz  com1=115200,8n1 console=com1 dom0_mem=512M
dom0_max_vcpus=1 dom0_vcpus_pin=true  iommu=1,passthrough,no-intremap
 loglvl=all loglvl_guest=all loglevl=10 debug  apic=on
apic_verbosity=verbose  extra_guest_irqs=80 acpi=force numa=on
module /boot/vmlinuz-2.6.32.15-xen dummy=dummy
root=/dev/mapper/system-dom0_0 ro quiet  earlyprintk=xen loglevel=10 debug
acpi=force console=hvc0,115200n8
module /boot/initrd.img-2.6.32.15-xen
}

/etc/default/grub:

GRUB_CMDLINE_XEN_DEFAULT=" com1=115200,8n1 console=com1 dom0_mem=512M
dom0_max_vcpus=1 dom0_vcpus_pin=true  iommu=1,passthrough,no-intremap
 loglvl=all loglvl_guest=all loglevl=10 debug  apic=on
apic_verbosity=verbose  extra_guest_irqs=80 acpi=force numa=on"

- Dante Cinco

--0016e68ea0a53474800489e40b9f
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<div><br></div>I have attached a patch that will add the capability in the =
10_linux grub2 script to detect and generate boot stanzas in grub.cfg for X=
en hypervisors (if present). It relies on the presence of CONFIG_XEN_DOM0=
=3Dy to identify dom0 kernels and pairs them with each version of the hyper=
visor that is present. It uses the multiboot command for the Xen hypervisor=
 image and the module command for the vmlinuz kernel and initrd.img. It als=
o explicitly sources /etc/default/grub to define a new Xen-only variable ca=
lled GRUB_CMDLINE_XEN_DEFAULT. The alternative is to export this in /usr/sb=
in/grub-mkconfig like the other GRUB variables. It will also generate a boo=
t stanza for the dom0 kernel without the hypervisor (in case the hypervisor=
 is broken).<div>
<br></div><div>There is a GNU GRUB bug filed on this which is bug #30257: 1=
0_linux ignores xen hypervisor entries and dom0 kernels.</div><div><br></di=
v><div>Here&#39;s an example of an actual Xen boot stanza. The dummy=3Ddumm=
y in the vmlinuz line is needed due to some bug in GRUB or Xen. Without it,=
 the boot will hang or stop and hit the initramfs (BusyBox) prompt.</div>
<div><br></div><div>/boot/grub/grub.cfg:</div><div><br></div><div><div>menu=
entry &#39;xen-4.0 osa-dom0 , with Linux 2.6.32.15-xen&#39; --class osa-dom=
0 --class gnu-linux --class gnu --class os {</div><div><span class=3D"Apple=
-tab-span" style=3D"white-space:pre">	</span>recordfail</div>
<div><span class=3D"Apple-tab-span" style=3D"white-space:pre">	</span>insmo=
d lvm</div><div><span class=3D"Apple-tab-span" style=3D"white-space:pre">	<=
/span>insmod ext2</div><div><span class=3D"Apple-tab-span" style=3D"white-s=
pace:pre">	</span>set root=3D&#39;(system-dom0_0)&#39;</div>
<div><span class=3D"Apple-tab-span" style=3D"white-space:pre">	</span>searc=
h --no-floppy --fs-uuid --set cc290394-fa2a-4e13-9024-3bc5a5b9215d</div><di=
v><span class=3D"Apple-tab-span" style=3D"white-space:pre">	</span>multiboo=
t /boot/xen-4.0.gz =A0com1=3D115200,8n1 console=3Dcom1 dom0_mem=3D512M dom0=
_max_vcpus=3D1 dom0_vcpus_pin=3Dtrue =A0iommu=3D1,passthrough,no-intremap =
=A0loglvl=3Dall loglvl_guest=3Dall loglevl=3D10 debug =A0apic=3Don apic_ver=
bosity=3Dverbose =A0extra_guest_irqs=3D80 acpi=3Dforce numa=3Don</div>
<div><span class=3D"Apple-tab-span" style=3D"white-space:pre">	</span>modul=
e<span class=3D"Apple-tab-span" style=3D"white-space:pre">	</span>/boot/vml=
inuz-2.6.32.15-xen dummy=3Ddummy root=3D/dev/mapper/system-dom0_0 ro quiet =
=A0earlyprintk=3Dxen loglevel=3D10 debug acpi=3Dforce console=3Dhvc0,115200=
n8</div>
<div><span class=3D"Apple-tab-span" style=3D"white-space:pre">	</span>modul=
e<span class=3D"Apple-tab-span" style=3D"white-space:pre">	</span>/boot/ini=
trd.img-2.6.32.15-xen</div><div>}</div></div><div><br></div><div>/etc/defau=
lt/grub:</div>
<div><br></div><div><div>GRUB_CMDLINE_XEN_DEFAULT=3D&quot; com1=3D115200,8n=
1 console=3Dcom1 dom0_mem=3D512M dom0_max_vcpus=3D1 dom0_vcpus_pin=3Dtrue =
=A0iommu=3D1,passthrough,no-intremap =A0loglvl=3Dall loglvl_guest=3Dall log=
levl=3D10 debug =A0apic=3Don apic_verbosity=3Dverbose =A0extra_guest_irqs=
=3D80 acpi=3Dforce numa=3Don&quot;</div>
</div><div><br></div><div>- Dante Cinco</div>

--0016e68ea0a53474800489e40b9f--
--0016e68ea0a534748c0489e40ba1
Content-Type: application/octet-stream; name="10_linux.patch"
Content-Disposition: attachment; filename="10_linux.patch"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_gavpvbru0

MTBfbGludXggZ3J1YjIgc2NyaXB0LgpJbmRleDogWGVuLVVidW50dS0xMC4wNC9ldGMvZ3J1Yi5k
LzEwX2xpbnV4Cj09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09
PT09PT09PT09PT09PT09PT09PT0KZGlmZiAtTmF1ciBVYnVudHUtMTAuMDQvZXRjL2dydWIuZC8x
MF9saW51eCBYZW4tVWJ1bnR1LTEwLjA0L2V0Yy9ncnViLmQvMTBfbGludXgKLS0tIFVidW50dS0x
MC4wNC9ldGMvZ3J1Yi5kLzEwX2xpbnV4CTIwMTAtMDYtMjQgMTI6NTM6NTYuMDAwMDAwMDAwIC0w
NzAwCisrKyBYZW4tVWJ1bnR1LTEwLjA0L2V0Yy9ncnViLmQvMTBfbGludXgJMjAxMC0wNi0yNSAx
NTowOTo0Ny4wMDAwMDAwMDAgLTA3MDAKQEAgLTY2LDEwICs2NiwxNyBAQAogICB2ZXJzaW9uPSIk
MiIKICAgcmVjb3Zlcnk9IiQzIgogICBhcmdzPSIkNCIKLSAgaWYgJHtyZWNvdmVyeX0gOyB0aGVu
Ci0gICAgdGl0bGU9IiQoZ2V0dGV4dF9xdW90ZWQgIiVzLCB3aXRoIExpbnV4ICVzIChyZWNvdmVy
eSBtb2RlKSIpIgorICB4ZW5fcGF0aD0iJDYiCisgIHhlbl9jbWRsaW5lPSIkNyIKKyAgaWYgWyAi
eCR4ZW5fY21kbGluZSIgIT0gIngiIF07IHRoZW4KKyAgICB4ZW5fdGl0bGU9JHt4ZW5fcGF0aCUu
Z3p9CisgICAgdGl0bGU9IiR7eGVuX3RpdGxlIy9ib290L30gJChnZXR0ZXh0X3F1b3RlZCAiJXMs
IHdpdGggTGludXggJXMiKSIKICAgZWxzZQotICAgIHRpdGxlPSIkKGdldHRleHRfcXVvdGVkICIl
cywgd2l0aCBMaW51eCAlcyIpIgorICAgIGlmICR7cmVjb3Zlcnl9IDsgdGhlbgorICAgICAgdGl0
bGU9IiQoZ2V0dGV4dF9xdW90ZWQgIiVzLCB3aXRoIExpbnV4ICVzIChyZWNvdmVyeSBtb2RlKSIp
IgorICAgIGVsc2UKKyAgICAgIHRpdGxlPSIkKGdldHRleHRfcXVvdGVkICIlcywgd2l0aCBMaW51
eCAlcyIpIgorICAgIGZpCiAgIGZpCiAgIHByaW50ZiAibWVudWVudHJ5ICcke3RpdGxlfScgJHtD
TEFTU30ge1xuIiAiJHtvc30iICIke3ZlcnNpb259IgogICBjYXQgPDwgRU9GCkBAIC05Miw5ICs5
OSwxOCBAQAogCWVjaG8JJyQocHJpbnRmICIkKGdldHRleHRfcXVvdGVkICJMb2FkaW5nIExpbnV4
ICVzIC4uLiIpIiAke3ZlcnNpb259KScKIEVPRgogICBmaQotICBjYXQgPDwgRU9GCisgIGlmIFsg
IngkeGVuX2NtZGxpbmUiICE9ICJ4IiBdOyB0aGVuCisgICAgbW9kdWxlX29yX2luaXRyZD0ibW9k
dWxlIgorICAgIGNhdCA8PCBFT0YKKwltdWx0aWJvb3QgJHt4ZW5fcGF0aH0gJHt4ZW5fY21kbGlu
ZX0KKwltb2R1bGUJJHtyZWxfZGlybmFtZX0vJHtiYXNlbmFtZX0gZHVtbXk9ZHVtbXkgcm9vdD0k
e2xpbnV4X3Jvb3RfZGV2aWNlX3RoaXN2ZXJzaW9ufSBybyAke2FyZ3N9CitFT0YKKyAgZWxzZQor
ICAgIG1vZHVsZV9vcl9pbml0cmQ9ImluaXRyZCIKKyAgICBjYXQgPDwgRU9GCiAJbGludXgJJHty
ZWxfZGlybmFtZX0vJHtiYXNlbmFtZX0gcm9vdD0ke2xpbnV4X3Jvb3RfZGV2aWNlX3RoaXN2ZXJz
aW9ufSBybyAke2FyZ3N9CiBFT0YKKyAgZmkKICAgaWYgWyAieCQ1IiAhPSAieHF1aWV0IiBdOyB0
aGVuCiAgICAgY2F0IDw8IEVPRgogCWVjaG8JJyQoZ2V0dGV4dF9xdW90ZWQgIkxvYWRpbmcgaW5p
dGlhbCByYW1kaXNrIC4uLiIpJwpAQCAtMTAyLDcgKzExOCw3IEBACiAgIGZpCiAgIGlmIHRlc3Qg
LW4gIiR7aW5pdHJkfSIgOyB0aGVuCiAgICAgY2F0IDw8IEVPRgotCWluaXRyZAkke3JlbF9kaXJu
YW1lfS8ke2luaXRyZH0KKwkke21vZHVsZV9vcl9pbml0cmR9CSR7cmVsX2Rpcm5hbWV9LyR7aW5p
dHJkfQogRU9GCiAgIGZpCiAgIGNhdCA8PCBFT0YKQEAgLTExNSw2ICsxMzEsOSBAQAogICAgICAg
ZG9uZWAKIHByZXBhcmVfYm9vdF9jYWNoZT0KIAorIyBOZWVkIHRvIHNvdXJjZSB0aGlzIGJlY2F1
c2UgR1JVQl9DTURMSU5FX1hFTl9ERUZBVUxUIGlzIG5vdCBleHBvcnRlZCBpbiAvdXNyL3NiaW4v
Z3J1Yi1ta2NvbmZpZworLiAvZXRjL2RlZmF1bHQvZ3J1YgorCiB3aGlsZSBbICJ4JGxpc3QiICE9
ICJ4IiBdIDsgZG8KICAgbGludXg9YHZlcnNpb25fZmluZF9sYXRlc3QgJGxpc3RgCiAgIGVjaG8g
IkZvdW5kIGxpbnV4IGltYWdlOiAkbGludXgiID4mMgpAQCAtMTQxLDYgKzE2MCwxOCBAQAogICAg
IGxpbnV4X3Jvb3RfZGV2aWNlX3RoaXN2ZXJzaW9uPSR7R1JVQl9ERVZJQ0V9CiAgIGZpCiAKKyAg
bGludXhfY29uZmlnPSR7cmVsX2Rpcm5hbWV9L2NvbmZpZy0ke3ZlcnNpb259CisgIGlmIGdyZXAg
LXEgJ0NPTkZJR19YRU5fRE9NMD15JyAkbGludXhfY29uZmlnIDsgdGhlbgorICAgIGZvciB4ZW5f
ZW50cnkgaW4gL2Jvb3QveGVuLSouZ3ogOyBkbworICAgICAgaWYgWyAhIC1MICR4ZW5fZW50cnkg
XTsgdGhlbgorICAgICAgICBlY2hvICIgIGRvbTAga2VybmVsIGFuZCBYZW4gaHlwZXJ2aXNvcjog
JHhlbl9lbnRyeSIgPiYyCisgICAgICAgIGxpbnV4X2VudHJ5ICIke09TfSIgIiR7dmVyc2lvbn0i
IGZhbHNlIFwKKyAgICAgICAgICAgICIke0dSVUJfQ01ETElORV9MSU5VWH0gJHtHUlVCX0NNRExJ
TkVfRVhUUkF9ICR7R1JVQl9DTURMSU5FX0xJTlVYX0RFRkFVTFR9IiBcCisgICAgICAgICAgICBx
dWlldCAiJHt4ZW5fZW50cnl9IiAiJHtHUlVCX0NNRExJTkVfWEVOX0RFRkFVTFR9IgorICAgICAg
ZmkKKyAgICBkb25lCisgIGZpCisKICAgbGludXhfZW50cnkgIiR7T1N9IiAiJHt2ZXJzaW9ufSIg
ZmFsc2UgXAogICAgICAgIiR7R1JVQl9DTURMSU5FX0xJTlVYfSAke0dSVUJfQ01ETElORV9FWFRS
QX0gJHtHUlVCX0NNRExJTkVfTElOVVhfREVGQVVMVH0iIFwKICAgICAgIHF1aWV0Cg==
--0016e68ea0a534748c0489e40ba1--

