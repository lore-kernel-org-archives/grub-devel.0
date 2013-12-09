Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Vq6FC-0003jx-Hn
	for mharc-grub-devel@gnu.org; Mon, 09 Dec 2013 14:11:50 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:58760)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <the.ridikulus.rat@gmail.com>) id 1Vq6F8-0003ef-NX
	for grub-devel@gnu.org; Mon, 09 Dec 2013 14:11:48 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <the.ridikulus.rat@gmail.com>) id 1Vq6F6-0007cD-S0
	for grub-devel@gnu.org; Mon, 09 Dec 2013 14:11:46 -0500
Received: from mail-ob0-x22f.google.com ([2607:f8b0:4003:c01::22f]:42663)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <the.ridikulus.rat@gmail.com>) id 1Vq6F6-0007c6-Kd
	for grub-devel@gnu.org; Mon, 09 Dec 2013 14:11:44 -0500
Received: by mail-ob0-f175.google.com with SMTP id uz6so4206893obc.34
	for <grub-devel@gnu.org>; Mon, 09 Dec 2013 11:11:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:from:date:message-id:subject:to:content-type;
	bh=vjKMrqf7nmIYWoDC9GQDBNaonwXHoXqUmG1KnpIA5Ps=;
	b=z8pM/emS2zDWlke14HatDAfNb5qrDOYaMdXMO7syXg/9gelIoUbd/boNjk6l5cZ6sG
	3/nEXY88vUMvGn6qYRBr+HfvcFBwyRBUaQJ6xvICiP3rkBZncCvTAOBwx1d+QGmJ04uP
	dJefO0Bqhk+JRl5WpWqaTw3P06hLxNkBT6kXyPXHOivoEz1+urLBHA3362NEyRjPHHwY
	porjbLIScjzUmS5WTy2wUKiQMNmKzsRiUVoJqp0OuwYNgBZcvv1U0metkqqsOZgtkL+X
	NWcXBq9v3uMQLJNiWBesTcS29l2LWeU1Y06cBimNAk8v779qy6U6RK+pCU2U2ye8nJ7u
	QDGA==
X-Received: by 10.182.19.132 with SMTP id f4mr13664151obe.14.1386616303586;
	Mon, 09 Dec 2013 11:11:43 -0800 (PST)
MIME-Version: 1.0
Received: by 10.182.128.74 with HTTP; Mon, 9 Dec 2013 11:11:23 -0800 (PST)
From: Keshav Padram Amburay <the.ridikulus.rat@gmail.com>
Date: Tue, 10 Dec 2013 00:41:23 +0530
Message-ID: <CAMPnHXzmETcfrRoot4KqpiqKWzSpYicZuVeC51pZ86WQ2cxwZg@mail.gmail.com>
Subject: [PATCH] Arch Linux specific grub-mkconfig fixes
To: grub-devel <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=001a11c2aa6a372b9604ed1ec4fe
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4003:c01::22f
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
X-List-Received-Date: Mon, 09 Dec 2013 19:11:48 -0000

--001a11c2aa6a372b9604ed1ec4fe
Content-Type: multipart/alternative; boundary=001a11c2aa6a372b9204ed1ec4fb

--001a11c2aa6a372b9204ed1ec4fb
Content-Type: text/plain; charset=UTF-8

Hi,

This patch has been used in Arch Linux's GRUB(2) package for quite some
time (ever since the release of grub 2.00).

The main feature that distinguishes Arch Linux from other distros is that
its kernel and initramfs (core/linux pkg) are always installed at
/boot/vmlinuz-linux and /boot/initramfs-linux.img and this path does not
contain the actual kernel version info and therefore does not change with
kernel updates, unlike other distros.

Also Arch Linux includes a secondary (fallback) initramfs image
at /boot/initramfs-linux-fallback.img which contains modules, that are
excluded by autodetect hook in the normal initramfs image
at /boot/initramfs-linux.img . Thus if the user is unable to boot
using /boot/initramfs-linux.img, he/she may be able to boot
using /boot/initramfs-linux-fallback.img . Arch Linux and its derivatives
use this kind of fallback initramfs setup. This patch also adds detection
of this fallback initramfs image.

I have attached the patch instead of sending this via git-send-mail,
because 1) I haven't setup git-send-mail, and 2) Mail program seems to
screw up the line indentation.

With Best Regards,

Keshav

--001a11c2aa6a372b9204ed1ec4fb
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Hi,<div><br></div><div>This patch has been used in Arch Li=
nux&#39;s GRUB(2) package for quite some time (ever since the release of gr=
ub 2.00).=C2=A0</div><div><br></div><div>The main feature that distinguishe=
s Arch Linux from other distros is that its kernel and initramfs (core/linu=
x pkg) are always installed at /boot/vmlinuz-linux and /boot/initramfs-linu=
x.img and this path does not contain the actual kernel version info and the=
refore does not change with kernel updates, unlike other distros.</div>


<div><br></div><div>Also Arch Linux includes a secondary (fallback) initram=
fs image at=C2=A0/boot/initramfs-linux-fallback.img which contains modules,=
 that are excluded by autodetect hook in the normal initramfs image at=C2=
=A0/boot/initramfs-linux.img . Thus if the user is unable to boot using=C2=
=A0/boot/initramfs-linux.img, he/she may be able to boot using=C2=A0/boot/i=
nitramfs-linux-fallback.img . Arch Linux and its derivatives use this kind =
of fallback initramfs setup. This patch also adds detection of this fallbac=
k initramfs image.</div>


<div><br></div><div>I have attached the patch instead of sending this via g=
it-send-mail, because 1) I haven&#39;t setup git-send-mail, and 2) Mail pro=
gram seems to screw up the line indentation.</div><div><br clear=3D"all">


<div><div dir=3D"ltr">With Best Regards,<div><br></div><div>Keshav</div></d=
iv></div>
</div></div>

--001a11c2aa6a372b9204ed1ec4fb--
--001a11c2aa6a372b9604ed1ec4fe
Content-Type: text/x-patch; charset=US-ASCII; 
	name="Add-Arch-Linux-specific-grub-mkconfig-fixes.patch"
Content-Disposition: attachment; 
	filename="Add-Arch-Linux-specific-grub-mkconfig-fixes.patch"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_hp03ivkh0

RnJvbSAwMDllY2M3MWEwYjM5N2ZhZWQ4ZmFmYjNjNGQ2MmU5NmQwZDg2YThhIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBLZXNoYXYgUGFkcmFtIEFtYnVyYXkgPHRoZS5yaWRpa3VsdXMu
cmF0QGdtYWlsLmNvbT4KRGF0ZTogV2VkLCA2IE5vdiAyMDEzIDIxOjQ5OjQwICswNTMwClN1Ympl
Y3Q6IFtQQVRDSF0gQWRkIEFyY2ggTGludXggc3BlY2lmaWMgZ3J1Yi1ta2NvbmZpZyBmaXhlcwoK
UGF0Y2ggbW9kaWZpZWQgYmFzZWQgb24gaWRlYXMgZnJvbSBGZWxpeCBha2EgZnN0aXJsaXR6LApn
aXZlbiBhdCBodHRwczovL2J1Z3MuYXJjaGxpbnV4Lm9yZy90YXNrLzM3OTA0P2dldGZpbGU9MTEy
NTcKLS0tCiB1dGlsL2dydWItbWtjb25maWcuaW4gICAgIHwgIDIgKysKIHV0aWwvZ3J1Yi1ta2Nv
bmZpZ19saWIuaW4gfCAgMyArKysKIHV0aWwvZ3J1Yi5kLzAwX2hlYWRlci5pbiAgfCAgOCArKysr
KysrKwogdXRpbC9ncnViLmQvMTBfbGludXguaW4gICB8IDI3ICsrKysrKysrKysrKysrKysrKysr
KysrKy0tLQogNCBmaWxlcyBjaGFuZ2VkLCAzNyBpbnNlcnRpb25zKCspLCAzIGRlbGV0aW9ucygt
KQoKZGlmZiAtLWdpdCBhL3V0aWwvZ3J1Yi1ta2NvbmZpZy5pbiBiL3V0aWwvZ3J1Yi1ta2NvbmZp
Zy5pbgppbmRleCAzMzkwYmE5Li5jNDE2NDg5IDEwMDY0NAotLS0gYS91dGlsL2dydWItbWtjb25m
aWcuaW4KKysrIGIvdXRpbC9ncnViLW1rY29uZmlnLmluCkBAIC0yMTgsNiArMjE4LDggQEAgZXhw
b3J0IEdSVUJfREVGQVVMVCBcCiAgIEdSVUJfVEhFTUUgXAogICBHUlVCX0dGWFBBWUxPQURfTElO
VVggXAogICBHUlVCX0RJU0FCTEVfT1NfUFJPQkVSIFwKKyAgR1JVQl9DT0xPUl9OT1JNQUwgXAor
ICBHUlVCX0NPTE9SX0hJR0hMSUdIVCBcCiAgIEdSVUJfSU5JVF9UVU5FIFwKICAgR1JVQl9TQVZF
REVGQVVMVCBcCiAgIEdSVUJfRU5BQkxFX0NSWVBUT0RJU0sgXApkaWZmIC0tZ2l0IGEvdXRpbC9n
cnViLW1rY29uZmlnX2xpYi5pbiBiL3V0aWwvZ3J1Yi1ta2NvbmZpZ19saWIuaW4KaW5kZXggYTlj
ZjdmYy4uN2ViODk1MCAxMDA2NDQKLS0tIGEvdXRpbC9ncnViLW1rY29uZmlnX2xpYi5pbgorKysg
Yi91dGlsL2dydWItbWtjb25maWdfbGliLmluCkBAIC0yNDUsNiArMjQ1LDkgQEAgdmVyc2lvbl90
ZXN0X2d0ICgpCiAgICAgKi5vbGQ6Ki5vbGQpIDs7CiAgICAgKi5vbGQ6KikgdmVyc2lvbl90ZXN0
X2d0X2E9ImBlY2hvIC1uICIkdmVyc2lvbl90ZXN0X2d0X2EiIHwgc2VkIC1lICdzL1wub2xkJC8v
J2AiIDsgdmVyc2lvbl90ZXN0X2d0X2NtcD1ndCA7OwogICAgICo6Ki5vbGQpIHZlcnNpb25fdGVz
dF9ndF9iPSJgZWNobyAtbiAiJHZlcnNpb25fdGVzdF9ndF9iIiB8IHNlZCAtZSAncy9cLm9sZCQv
LydgIiA7IHZlcnNpb25fdGVzdF9ndF9jbXA9Z2UgOzsKKyAgICAqLWx0czoqLWx0cykgOzsKKyAg
ICAqLWx0czoqKSB2ZXJzaW9uX3Rlc3RfZ3RfYT0iYGVjaG8gLW4gIiR2ZXJzaW9uX3Rlc3RfZ3Rf
YSIgfCBzZWQgLWUgJ3MvLWx0cyQvLydgIiA7IHZlcnNpb25fdGVzdF9ndF9jbXA9Z3QgOzsKKyAg
ICAqOiotbHRzKSB2ZXJzaW9uX3Rlc3RfZ3RfYj0iYGVjaG8gLW4gIiR2ZXJzaW9uX3Rlc3RfZ3Rf
YiIgfCBzZWQgLWUgJ3MvLWx0cyQvLydgIiA7IHZlcnNpb25fdGVzdF9ndF9jbXA9Z2UgOzsKICAg
ZXNhYwogICB2ZXJzaW9uX3Rlc3RfbnVtZXJpYyAiJHZlcnNpb25fdGVzdF9ndF9hIiAiJHZlcnNp
b25fdGVzdF9ndF9jbXAiICIkdmVyc2lvbl90ZXN0X2d0X2IiCiAgIHJldHVybiAiJD8iCmRpZmYg
LS1naXQgYS91dGlsL2dydWIuZC8wMF9oZWFkZXIuaW4gYi91dGlsL2dydWIuZC8wMF9oZWFkZXIu
aW4KaW5kZXggZDJlNzI1Mi4uODI1OWY0NSAxMDA2NDQKLS0tIGEvdXRpbC9ncnViLmQvMDBfaGVh
ZGVyLmluCisrKyBiL3V0aWwvZ3J1Yi5kLzAwX2hlYWRlci5pbgpAQCAtMTI1LDYgKzEyNSwxNCBA
QCBjYXQgPDxFT0YKIAogRU9GCiAKK2lmIFsgeCRHUlVCX0NPTE9SX05PUk1BTCAhPSB4IF0gJiYg
WyB4JEdSVUJfQ09MT1JfSElHSExJR0hUICE9IHggXSA7IHRoZW4KKyAgICBjYXQgPDwgRU9GCitz
ZXQgbWVudV9jb2xvcl9ub3JtYWw9JEdSVUJfQ09MT1JfTk9STUFMCitzZXQgbWVudV9jb2xvcl9o
aWdobGlnaHQ9JEdSVUJfQ09MT1JfSElHSExJR0hUCisKK0VPRgorZmkKKwogc2VyaWFsPTA7CiBn
Znh0ZXJtPTA7CiBmb3IgeCBpbiAke0dSVUJfVEVSTUlOQUxfSU5QVVR9ICR7R1JVQl9URVJNSU5B
TF9PVVRQVVR9OyBkbwpkaWZmIC0tZ2l0IGEvdXRpbC9ncnViLmQvMTBfbGludXguaW4gYi91dGls
L2dydWIuZC8xMF9saW51eC5pbgppbmRleCAwMGQxOTMxLi5mNDAzNTg1IDEwMDY0NAotLS0gYS91
dGlsL2dydWIuZC8xMF9saW51eC5pbgorKysgYi91dGlsL2dydWIuZC8xMF9saW51eC5pbgpAQCAt
ODEsNiArODEsOCBAQCBsaW51eF9lbnRyeSAoKQogICAgICAgY2FzZSAkdHlwZSBpbgogCSAgcmVj
b3ZlcnkpCiAJICAgICAgdGl0bGU9IiQoZ2V0dGV4dF9wcmludGYgIiVzLCB3aXRoIExpbnV4ICVz
IChyZWNvdmVyeSBtb2RlKSIgIiR7b3N9IiAiJHt2ZXJzaW9ufSIpIiA7OworCSAgZmFsbGJhY2sp
CisJICAgICAgdGl0bGU9IiQoZ2V0dGV4dF9wcmludGYgIiVzLCB3aXRoIExpbnV4ICVzIChmYWxs
YmFjayBpbml0cmFtZnMpIiAiJHtvc30iICIke3ZlcnNpb259IikiIDs7CiAJICAqKQogCSAgICAg
IHRpdGxlPSIkKGdldHRleHRfcHJpbnRmICIlcywgd2l0aCBMaW51eCAlcyIgIiR7b3N9IiAiJHt2
ZXJzaW9ufSIpIiA7OwogICAgICAgZXNhYwpAQCAtOTQsNyArOTYsNyBAQCBsaW51eF9lbnRyeSAo
KQogICBlbHNlCiAgICAgICBlY2hvICJtZW51ZW50cnkgJyQoZWNobyAiJG9zIiB8IGdydWJfcXVv
dGUpJyAke0NMQVNTfSBcJG1lbnVlbnRyeV9pZF9vcHRpb24gJ2dudWxpbnV4LXNpbXBsZS0kYm9v
dF9kZXZpY2VfaWQnIHsiIHwgc2VkICJzL14vJHN1Ym1lbnVfaW5kZW50YXRpb24vIgogICBmaSAg
ICAgIAotICBpZiBbIHgkdHlwZSAhPSB4cmVjb3ZlcnkgXSA7IHRoZW4KKyAgaWYgWyB4JHR5cGUg
IT0geHJlY292ZXJ5IF0gJiYgWyB4JHR5cGUgIT0geGZhbGxiYWNrIF0gOyB0aGVuCiAgICAgICBz
YXZlX2RlZmF1bHRfZW50cnkgfCBncnViX2FkZF90YWIKICAgZmkKIApAQCAtMTI2LDcgKzEyOCw4
IEBAIGxpbnV4X2VudHJ5ICgpCiAgICAgZmkKICAgICBwcmludGYgJyVzXG4nICIke3ByZXBhcmVf
Ym9vdF9jYWNoZX0iIHwgc2VkICJzL14vJHN1Ym1lbnVfaW5kZW50YXRpb24vIgogICBmaQotICBt
ZXNzYWdlPSIkKGdldHRleHRfcHJpbnRmICJMb2FkaW5nIExpbnV4ICVzIC4uLiIgJHt2ZXJzaW9u
fSkiCisKKyAgbWVzc2FnZT0iJChnZXR0ZXh0X3ByaW50ZiAiTG9hZGluZyBMaW51eCAlcyAuLi4i
ICIke3ZlcnNpb259IikiCiAgIHNlZCAicy9eLyRzdWJtZW51X2luZGVudGF0aW9uLyIgPDwgRU9G
CiAJZWNobwknJChlY2hvICIkbWVzc2FnZSIgfCBncnViX3F1b3RlKScKIAlsaW51eAkke3JlbF9k
aXJuYW1lfS8ke2Jhc2VuYW1lfSByb290PSR7bGludXhfcm9vdF9kZXZpY2VfdGhpc3ZlcnNpb259
IHJvICR7YXJnc30KQEAgLTE4NSw2ICsxODgsMTIgQEAgd2hpbGUgWyAieCRsaXN0IiAhPSAieCIg
XSA7IGRvCiAgIGxpbnV4X3Jvb3RfZGV2aWNlX3RoaXN2ZXJzaW9uPSIke0xJTlVYX1JPT1RfREVW
SUNFfSIKIAogICBpbml0cmQ9CisKKyAgaWYgZWNobyAiJHtiYXNlbmFtZX0iIHwgZ3JlcCAtcSAn
dm1saW51ei1saW51eCcgOyB0aGVuCisgICAgdmVyc2lvbj0iYGVjaG8gIiR7YmFzZW5hbWV9IiB8
IHNlZCAtZSAncyx2bWxpbnV6LWxpbnV4LSwsZydgIGtlcm5lbCIKKyAgICBpbml0cmFtZnNfYXJj
aD0iYGVjaG8gIiR7YmFzZW5hbWV9IiB8IHNlZCAtZSAncyx2bWxpbnV6LGluaXRyYW1mcyxnJ2Ai
CisgIGZpCisKICAgZm9yIGkgaW4gImluaXRyZC5pbWctJHt2ZXJzaW9ufSIgImluaXRyZC0ke3Zl
cnNpb259LmltZyIgImluaXRyZC0ke3ZlcnNpb259Lmd6IiBcCiAJICAgImluaXRyZC0ke3ZlcnNp
b259IiAiaW5pdHJhbWZzLSR7dmVyc2lvbn0uaW1nIiBcCiAJICAgImluaXRyZC5pbWctJHthbHRf
dmVyc2lvbn0iICJpbml0cmQtJHthbHRfdmVyc2lvbn0uaW1nIiBcCkBAIC0xOTIsNyArMjAxLDgg
QEAgd2hpbGUgWyAieCRsaXN0IiAhPSAieCIgXSA7IGRvCiAJICAgImluaXRyYW1mcy1nZW5rZXJu
ZWwtJHt2ZXJzaW9ufSIgXAogCSAgICJpbml0cmFtZnMtZ2Vua2VybmVsLSR7YWx0X3ZlcnNpb259
IiBcCiAJICAgImluaXRyYW1mcy1nZW5rZXJuZWwtJHtHRU5LRVJORUxfQVJDSH0tJHt2ZXJzaW9u
fSIgXAotCSAgICJpbml0cmFtZnMtZ2Vua2VybmVsLSR7R0VOS0VSTkVMX0FSQ0h9LSR7YWx0X3Zl
cnNpb259IjsgZG8KKwkgICAiaW5pdHJhbWZzLWdlbmtlcm5lbC0ke0dFTktFUk5FTF9BUkNIfS0k
e2FsdF92ZXJzaW9ufSIgXAorCSAgICIke2luaXRyYW1mc19hcmNofS5pbWciIDsgZG8KICAgICBp
ZiB0ZXN0IC1lICIke2Rpcm5hbWV9LyR7aX0iIDsgdGhlbgogICAgICAgaW5pdHJkPSIkaSIKICAg
ICAgIGJyZWFrCkBAIC0yMzYsNiArMjQ2LDE3IEBAIHdoaWxlIFsgIngkbGlzdCIgIT0gIngiIF0g
OyBkbwogCiAgIGxpbnV4X2VudHJ5ICIke09TfSIgIiR7dmVyc2lvbn0iIGFkdmFuY2VkIFwKICAg
ICAgICAgICAgICAgIiR7R1JVQl9DTURMSU5FX0xJTlVYfSAke0dSVUJfQ01ETElORV9MSU5VWF9E
RUZBVUxUfSIKKworICBmb3IgaSBpbiAiJHtpbml0cmFtZnNfYXJjaH0tZmFsbGJhY2suaW1nIiAi
aW5pdHJhbWZzLSR7dmVyc2lvbn0tZmFsbGJhY2suaW1nIiA7IGRvCisgICAgaWYgdGVzdCAtZSAi
JHtkaXJuYW1lfS8ke2l9IiA7IHRoZW4KKyAgICAgIGluaXRyZD0iJHtpfSIKKyAgICAgIGdldHRl
eHRfcHJpbnRmICJGb3VuZCBpbml0cmQgZmFsbGJhY2sgaW1hZ2U6ICVzXG4iICIke2Rpcm5hbWV9
LyR7aW5pdHJkfSIgPiYyCisgICAgICBsaW51eF9lbnRyeSAiJHtPU30iICIke3ZlcnNpb259IiBm
YWxsYmFjayBcCisgICAgICAgICAgICAgICAgICAiJHtHUlVCX0NNRExJTkVfTElOVVh9ICR7R1JV
Ql9DTURMSU5FX0xJTlVYX0RFRkFVTFR9IgorICAgICAgYnJlYWsKKyAgICBmaQorICBkb25lCisK
ICAgaWYgWyAieCR7R1JVQl9ESVNBQkxFX1JFQ09WRVJZfSIgIT0gInh0cnVlIiBdOyB0aGVuCiAg
ICAgbGludXhfZW50cnkgIiR7T1N9IiAiJHt2ZXJzaW9ufSIgcmVjb3ZlcnkgXAogICAgICAgICAg
ICAgICAgICJzaW5nbGUgJHtHUlVCX0NNRExJTkVfTElOVVh9IgotLSAKMS44LjUuMQoK
--001a11c2aa6a372b9604ed1ec4fe--

