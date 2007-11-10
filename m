Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IqomU-0000mT-Ot
	for mharc-grub-devel@gnu.org; Sat, 10 Nov 2007 06:45:42 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IqomS-0000l5-IG
	for grub-devel@gnu.org; Sat, 10 Nov 2007 06:45:40 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IqomR-0000j4-Hc
	for grub-devel@gnu.org; Sat, 10 Nov 2007 06:45:39 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IqomR-0000it-C1
	for grub-devel@gnu.org; Sat, 10 Nov 2007 06:45:39 -0500
Received: from pne-smtpout4-sn2.hy.skanova.net ([81.228.8.154])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <chaac@nic.fi>) id 1IqomR-0003Kb-3h
	for grub-devel@gnu.org; Sat, 10 Nov 2007 06:45:39 -0500
Received: from [127.0.0.1] (88.193.32.97) by pne-smtpout4-sn2.hy.skanova.net
	(7.3.129) id 471A7B0C001208EE for grub-devel@gnu.org;
	Sat, 10 Nov 2007 12:45:17 +0100
Message-ID: <4735996A.2080104@nic.fi>
Date: Sat, 10 Nov 2007 13:43:38 +0200
From: =?UTF-8?B?VmVzYSBKw6TDpHNrZWzDpGluZW4=?= <chaac@nic.fi>
User-Agent: Thunderbird 2.0.0.6 (Windows/20070728)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Enigmail-Version: 0.95.5
Content-Type: multipart/mixed; boundary="------------090605080107000904040509"
X-detected-kernel: by monty-python.gnu.org: Solaris 10 (beta)
Subject: [PATCH] Building on Ubuntu 7.10 x86-64 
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
X-List-Received-Date: Sat, 10 Nov 2007 11:45:41 -0000

This is a multi-part message in MIME format.
--------------090605080107000904040509
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: Quoted-Printable

Hi All,

I needed to do following modification in order to build grub2 on my
64bit laptop. In case there is no complaints I will commit it to CVS.

Additionally I needed to install gcc-multilib package (and normal
packages like ruby, lzo...).

And after that just doing following made runnable binaries (at least in
qemu):

./autogen.sh

mkdir build-x86_64
cd build-x86_64

../configure --with-platform=3Dpc --target=3Dx86_64

make

Thanks,
Vesa J=C3=A4=C3=A4skel=C3=A4inen

--------------090605080107000904040509
Content-Type: text/plain;
 name="x64_64_build_fix.diff"
Content-Disposition: inline;
 filename="x64_64_build_fix.diff"
Content-Transfer-Encoding: Base64

SW5kZXg6IENoYW5nZUxvZwo9PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09
PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09ClJDUyBmaWxlOiAvc291cmNlcy9ncnVi
L2dydWIyL0NoYW5nZUxvZyx2CnJldHJpZXZpbmcgcmV2aXNpb24gMS40MzgKZGlmZiAtdSAt
cjEuNDM4IENoYW5nZUxvZwotLS0gQ2hhbmdlTG9nCTYgTm92IDIwMDcgMjE6MjM6NTkgLTAw
MDAJMS40MzgKKysrIENoYW5nZUxvZwkxMCBOb3YgMjAwNyAxMToyMjoxMyAtMDAwMApAQCAt
MSwzICsxLDExIEBACisyMDA3LTExLTEwICBWZXNhIEphYXNrZWxhaW5lbiAgPGNoYWFjQG5p
Yy5maT4KKworCSogY29uZi9pMzg2LXBjLnJtayAoYm9vdF9pbWdfTERGTEFHUyk6IFVzZSBD
T01NT05fRkxBR1MgZm9yIHRhcmdldAorCWZsYWdzLgorCShweGVib290X2ltZ19MREZMQUdT
KTogTGlrZXdpc2UuCisJKGRpc2tib290X2ltZ19MREZMQUdTKTogTGlrZXdpc2UuCisJKGtl
cm5lbF9pbWdfTERGTEFHUyk6IExpa2V3aXNlLgorCiAyMDA3LTExLTA2ICBSb2JlcnQgTWls
bGFuICA8cm1oQGF5YmFidHUuY29tPgogCiAJKiB0ZXJtL2kzODYvcGMvc2VyaWFsLmMgKHNl
cmlhbF9od19wdXQpOiBTd2l0Y2ggb3JkZXIgb2YgYXJndW1lbnRzCkluZGV4OiBjb25mL2kz
ODYtcGMucm1rCj09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09
PT09PT09PT09PT09PT09PT09PT09PT0KUkNTIGZpbGU6IC9zb3VyY2VzL2dydWIvZ3J1YjIv
Y29uZi9pMzg2LXBjLnJtayx2CnJldHJpZXZpbmcgcmV2aXNpb24gMS45MQpkaWZmIC11IC1y
MS45MSBpMzg2LXBjLnJtawotLS0gY29uZi9pMzg2LXBjLnJtawkzMSBPY3QgMjAwNyAyMjoy
OToyMCAtMDAwMAkxLjkxCisrKyBjb25mL2kzODYtcGMucm1rCTEwIE5vdiAyMDA3IDExOjIy
OjE5IC0wMDAwCkBAIC0xMCwxNyArMTAsMTcgQEAKICMgRm9yIGJvb3QuaW1nLgogYm9vdF9p
bWdfU09VUkNFUyA9IGJvb3QvaTM4Ni9wYy9ib290LlMKIGJvb3RfaW1nX0FTRkxBR1MgPSAk
KENPTU1PTl9BU0ZMQUdTKQotYm9vdF9pbWdfTERGTEFHUyA9IC1ub3N0ZGxpYiAtV2wsLU4s
LVR0ZXh0LDdDMDAKK2Jvb3RfaW1nX0xERkxBR1MgPSAkKENPTU1PTl9MREZMQUdTKSAtV2ws
LU4sLVR0ZXh0LDdDMDAKIAogIyBGb3IgcHhlYm9vdC5pbWcKIHB4ZWJvb3RfaW1nX1NPVVJD
RVMgPSBib290L2kzODYvcGMvcHhlYm9vdC5TCiBweGVib290X2ltZ19BU0ZMQUdTID0gJChD
T01NT05fQVNGTEFHUykKLXB4ZWJvb3RfaW1nX0xERkxBR1MgPSAtbm9zdGRsaWIgLVdsLC1O
LC1UdGV4dCw3QzAwCitweGVib290X2ltZ19MREZMQUdTID0gJChDT01NT05fTERGTEFHUykg
LVdsLC1OLC1UdGV4dCw3QzAwCiAKICMgRm9yIGRpc2tib290LmltZy4KIGRpc2tib290X2lt
Z19TT1VSQ0VTID0gYm9vdC9pMzg2L3BjL2Rpc2tib290LlMKIGRpc2tib290X2ltZ19BU0ZM
QUdTID0gJChDT01NT05fQVNGTEFHUykKLWRpc2tib290X2ltZ19MREZMQUdTID0gLW5vc3Rk
bGliIC1XbCwtTiwtVHRleHQsODAwMAorZGlza2Jvb3RfaW1nX0xERkxBR1MgPSAkKENPTU1P
Tl9MREZMQUdTKSAtV2wsLU4sLVR0ZXh0LDgwMDAKIAogIyBGb3Iga2VybmVsLmltZy4KIGtl
cm5lbF9pbWdfU09VUkNFUyA9IGtlcm4vaTM4Ni9wYy9zdGFydHVwLlMga2Vybi9tYWluLmMg
a2Vybi9kZXZpY2UuYyBcCkBAIC0zNyw3ICszNyw3IEBACiAJbWFjaGluZS9tZW1vcnkuaCBt
YWNoaW5lL2xvYWRlci5oIG1hY2hpbmUvdmdhLmggbWFjaGluZS92YmUuaAoga2VybmVsX2lt
Z19DRkxBR1MgPSAkKENPTU1PTl9DRkxBR1MpCiBrZXJuZWxfaW1nX0FTRkxBR1MgPSAkKENP
TU1PTl9BU0ZMQUdTKQota2VybmVsX2ltZ19MREZMQUdTID0gLW5vc3RkbGliIC1XbCwtTiwt
VHRleHQsODIwMCAkKENPTU1PTl9DRkxBR1MpCitrZXJuZWxfaW1nX0xERkxBR1MgPSAkKENP
TU1PTl9MREZMQUdTKSAtV2wsLU4sLVR0ZXh0LDgyMDAgJChDT01NT05fQ0ZMQUdTKQogCiBN
T1NUTFlDTEVBTkZJTEVTICs9IHN5bWxpc3QuYyBrZXJuZWxfc3ltcy5sc3QKIERFRlNZTUZJ
TEVTICs9IGtlcm5lbF9zeW1zLmxzdAo=
--------------090605080107000904040509--


