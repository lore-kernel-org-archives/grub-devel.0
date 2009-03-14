Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LiZVs-0005ba-7y
	for mharc-grub-devel@gnu.org; Sat, 14 Mar 2009 15:27:16 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LiZVo-0005Z3-Tk
	for grub-devel@gnu.org; Sat, 14 Mar 2009 15:27:13 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LiZVk-0005U9-Kv
	for grub-devel@gnu.org; Sat, 14 Mar 2009 15:27:12 -0400
Received: from [199.232.76.173] (port=56216 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LiZVk-0005U0-Hk
	for grub-devel@gnu.org; Sat, 14 Mar 2009 15:27:08 -0400
Received: from ti-out-0910.google.com ([209.85.142.184]:28073)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1LiZVj-0000Ts-LT
	for grub-devel@gnu.org; Sat, 14 Mar 2009 15:27:08 -0400
Received: by ti-out-0910.google.com with SMTP id j3so540679tid.10
	for <grub-devel@gnu.org>; Sat, 14 Mar 2009 12:27:06 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type;
	bh=/Sj81gc1c0S36w0DMDZoocgYwW/5V34yO3FDHLmawtY=;
	b=DF6hd1x4/IjCGKr9W/1uHYx3zMbTh7yoPt7D8tcvnzxJ8KuhnXiyEgk2ZgtT//4wcD
	6f7/g9RCPM4CSb3M8ZQ7EgPm+a1nXLyevw5dYlhfqWMzC8hleFp+ySRiaMMUdjyML43j
	cle6J0P/ZXTvXIyI7ALKqfUet0p470sx3mr5o=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=XiTzCayprj4KZHzkhQEniLr0fcJ0in4ulLchxVYYPV7okyASKxvIi5UBwUfKmSnl+G
	3IXBmvwyb1xjR728yktW3n6hCf1GsY7VbsBfDTvVC8I2BdGareBtFfUaGVFnpGnGl8GU
	arJ5emUENOTXOZJNTnerZl7F85r5f9gOiyqoo=
MIME-Version: 1.0
Received: by 10.110.43.20 with SMTP id q20mr4383513tiq.33.1237058825969; Sat, 
	14 Mar 2009 12:27:05 -0700 (PDT)
Date: Sun, 15 Mar 2009 03:27:05 +0800
Message-ID: <ca0f59980903141227x2c6172g47a2f712af563cbc@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=001485ec1020e361ac04651933b5
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: [PATCH] patch to compile grub2 in msys/mingw environment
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
X-List-Received-Date: Sat, 14 Mar 2009 19:27:13 -0000

--001485ec1020e361ac04651933b5
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

Hi,

There are three issue related to msys/mingw environment.

1, no nanosleep in mingw, although, the windows API Sleep support millisecond.

2, Use stat on device like //./PHYSICALDRIVE0 would fail. It should
use utility function grub_util_get_disk_size in read_device_map.

3, The ln command in msys can't handle symbol link properly, which
causes AC_CONFIG_LINKS to fail. This patch add new test
grub_CHECK_LINK_DIR, which is used to decide whether to call
AC_CONFIG_LINKS or copy directory itself.

2009-03-14  Bean  <bean123ch@gmail.com>

	* util/hostdisk.c (read_device_map): Use grub_util_get_disk_size to
	instead of stat in mingw environment.

	* util/misc.c (grub_millisleep): New function in environment.

	* aclocal.m4 (grub_CHECK_LINK_DIR): New function.

	* configure.ac: Use grub_CHECK_LINK_DIR to determine whether to use
	AC_CONFIG_LINKS.

-- 
Bean

--001485ec1020e361ac04651933b5
Content-Type: application/octet-stream; name="mingw.diff"
Content-Disposition: attachment; filename="mingw.diff"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_fsaouvnh0

ZGlmZiAtLWdpdCBhL2FjbG9jYWwubTQgYi9hY2xvY2FsLm00CmluZGV4IDFkZDVmZmIuLjNjNzJj
YTkgMTAwNjQ0Ci0tLSBhL2FjbG9jYWwubTQKKysrIGIvYWNsb2NhbC5tNApAQCAtNDQ4LDMgKzQ0
OCwyMSBAQCBlbHNlCiAgIEFDX01TR19SRVNVTFQoW25vXSkKIFtmaV0KIF0pCisKK2RubCBDaGVj
ayBpZiBsbiBjYW4gaGFuZGxlIGRpcmVjdG9yaWVzIHByb3Blcmx5IChtaW5ndykuCitBQ19ERUZV
TihncnViX0NIRUNLX0xJTktfRElSLFsKK0FDX01TR19DSEVDS0lORyhbd2hldGhlciBsbiBjYW4g
aGFuZGxlIGRpcmVjdG9yaWVzIHByb3Blcmx5XSkKK1tta2RpciB0ZXN0ZGlyIDI+L2Rldi9udWxs
CitjYXNlICRzcmNkaXIgaW4KK1tcXC8kXSogfCA/OltcXC9dKiApIHJlbGRpcj0kc3JjZGlyL2lu
Y2x1ZGUvZ3J1Yi91dGlsIDs7CisgICAgKikgcmVsZGlyPS4uLyRzcmNkaXIvaW5jbHVkZS9ncnVi
L3V0aWwgOzsKK2VzYWMKK2lmIGxuIC1zICRyZWxkaXIgdGVzdGRpci91dGlsIDI+L2Rldi9udWxs
IDsgdGhlbl0KKyAgQUNfTVNHX1JFU1VMVChbeWVzXSkKKyAgW2xpbmtfZGlyPXllcworZWxzZQor
ICBsaW5rX2Rpcj1ub10KKyAgQUNfTVNHX1JFU1VMVChbbm9dKQorW2ZpCitybSAtcmYgdGVzdGRp
cl0KK10pCmRpZmYgLS1naXQgYS9jb25maWd1cmUuYWMgYi9jb25maWd1cmUuYWMKaW5kZXggMTM0
ZTBhMy4uZDlmMTgyZCAxMDA2NDQKLS0tIGEvY29uZmlndXJlLmFjCisrKyBiL2NvbmZpZ3VyZS5h
YwpAQCAtNDc0LDggKzQ3NCwxNyBAQCBBQ19TVUJTVChbZnJlZXR5cGVfY2ZsYWdzXSkKIEFDX1NV
QlNUKFtmcmVldHlwZV9saWJzXSkKIAogIyBPdXRwdXQgZmlsZXMuCi1BQ19DT05GSUdfTElOS1Mo
W2luY2x1ZGUvZ3J1Yi9jcHU6aW5jbHVkZS9ncnViLyR0YXJnZXRfY3B1CitncnViX0NIRUNLX0xJ
TktfRElSCitpZiB0ZXN0IHgiJGxpbmtfZGlyIiA9IHh5ZXMgOyB0aGVuCisgIEFDX0NPTkZJR19M
SU5LUyhbaW5jbHVkZS9ncnViL2NwdTppbmNsdWRlL2dydWIvJHRhcmdldF9jcHUKIAlpbmNsdWRl
L2dydWIvbWFjaGluZTppbmNsdWRlL2dydWIvJHRhcmdldF9jcHUvJHBsYXRmb3JtXSkKK2Vsc2UK
KyAgbWtkaXIgLXAgaW5jbHVkZS9ncnViIDI+L2Rldi9udWxsCisgIHJtIC1yZiBpbmNsdWRlL2dy
dWIvY3B1CisgIGNwIC1ycCAkc3JjZGlyL2luY2x1ZGUvZ3J1Yi8kdGFyZ2V0X2NwdSBpbmNsdWRl
L2dydWIvY3B1IDI+L2Rldi9udWxsCisgIHJtIC1yZiBpbmNsdWRlL2dydWIvbWFjaGluZQorICBj
cCAtcnAgJHNyY2Rpci9pbmNsdWRlL2dydWIvJHRhcmdldF9jcHUvJHBsYXRmb3JtIGluY2x1ZGUv
Z3J1Yi9tYWNoaW5lIDI+L2Rldi9udWxsCitmaQogQUNfQ09ORklHX0ZJTEVTKFtNYWtlZmlsZSBn
ZW5zeW1saXN0LnNoIGdlbmtlcm5zeW1zLnNoXSkKIEFDX0NPTkZJR19GSUxFUyhbc3RhbXAtaF0s
IFtlY2hvIHRpbWVzdGFtcCA+IHN0YW1wLWhdKQogQUNfT1VUUFVUCmRpZmYgLS1naXQgYS91dGls
L2hvc3RkaXNrLmMgYi91dGlsL2hvc3RkaXNrLmMKaW5kZXggNjdhMTIzMy4uM2U3MzM1OSAxMDA2
NDQKLS0tIGEvdXRpbC9ob3N0ZGlzay5jCisrKyBiL3V0aWwvaG9zdGRpc2suYwpAQCAtNTU1LDcg
KzU1NSwxMiBAQCByZWFkX2RldmljZV9tYXAgKGNvbnN0IGNoYXIgKmRldl9tYXApCiAJZSsrOwog
ICAgICAgKmUgPSAnXDAnOwogCisjaWZkZWYgX19NSU5HVzMyX18KKyAgICAgICh2b2lkKSBzdDsK
KyAgICAgIGlmIChncnViX3V0aWxfZ2V0X2Rpc2tfc2l6ZSAocCkgPT0gLTFMTCkKKyNlbHNlCiAg
ICAgICBpZiAoc3RhdCAocCwgJnN0KSA9PSAtMSkKKyNlbmRpZgkKIAl7CiAJICBmcmVlIChtYXBb
ZHJpdmVdLmRyaXZlKTsKIAkgIG1hcFtkcml2ZV0uZHJpdmUgPSBOVUxMOwpkaWZmIC0tZ2l0IGEv
dXRpbC9taXNjLmMgYi91dGlsL21pc2MuYwppbmRleCA4ZDdkMDgwLi40MzA1MGNlIDEwMDY0NAot
LS0gYS91dGlsL21pc2MuYworKysgYi91dGlsL21pc2MuYwpAQCAtMzExLDYgKzMxMSw3IEBAIGdy
dWJfZ2V0X3RpbWVfbXMgKHZvaWQpCiAgIHJldHVybiAodHYudHZfc2VjICogMTAwMCArIHR2LnR2
X3VzZWMgLyAxMDAwKTsKIH0KIAorI2lmbmRlZiBfX01JTkdXMzJfXwogdm9pZAogZ3J1Yl9taWxs
aXNsZWVwIChncnViX3VpbnQzMl90IG1zKQogewpAQCAtMzIwLDYgKzMyMSw3IEBAIGdydWJfbWls
bGlzbGVlcCAoZ3J1Yl91aW50MzJfdCBtcykKICAgdHMudHZfbnNlYyA9IChtcyAlIDEwMDApICog
MTAwMDAwMDsKICAgbmFub3NsZWVwICgmdHMsIE5VTEwpOwogfQorI2VuZGlmCiAKIHZvaWQgCiBn
cnViX2FyY2hfc3luY19jYWNoZXMgKHZvaWQgKmFkZHJlc3MgX19hdHRyaWJ1dGVfXyAoKHVudXNl
ZCkpLApAQCAtMzYxLDYgKzM2MywxMiBAQCB2b2lkIHNsZWVwIChpbnQgcykKICAgU2xlZXAgKHMg
KiAxMDAwKTsKIH0KIAordm9pZAorZ3J1Yl9taWxsaXNsZWVwIChncnViX3VpbnQzMl90IG1zKQor
eworICBTbGVlcCAobXMpOworfQorCiBncnViX2ludDY0X3QKIGdydWJfdXRpbF9nZXRfZGlza19z
aXplIChjaGFyICpuYW1lKQogewo=
--001485ec1020e361ac04651933b5--


