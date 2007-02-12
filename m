Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HGVpn-0005yB-LJ
	for mharc-grub-devel@gnu.org; Mon, 12 Feb 2007 02:42:47 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HGVpm-0005xw-2u
	for grub-devel@gnu.org; Mon, 12 Feb 2007 02:42:46 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HGVpj-0005xk-Lv
	for grub-devel@gnu.org; Mon, 12 Feb 2007 02:42:44 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HGVpj-0005xh-Gs
	for grub-devel@gnu.org; Mon, 12 Feb 2007 02:42:43 -0500
Received: from nz-out-0506.google.com ([64.233.162.233])
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1HGVpj-0004Fr-6S
	for grub-devel@gnu.org; Mon, 12 Feb 2007 02:42:43 -0500
Received: by nz-out-0506.google.com with SMTP id s1so1427567nze
	for <grub-devel@gnu.org>; Sun, 11 Feb 2007 23:42:42 -0800 (PST)
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:mime-version:content-type;
	b=Gyk+Y/V5hIY8GsNYoiROcfOLDgh06RIgqA9i7N/DmbOI+PFPg7HV50KWMBn22nG1YkAR5h8ccF+e84pt9ttow5DpUM6k3h5n63dEcwZm0Kdd93u6UOyt/yVDQRfH0bsU6beKbqztbRRvC+y4XaAwTaA4W2gTlNU4VWzYOi64GO4=
Received: by 10.65.251.2 with SMTP id d2mr20183374qbs.1171266162454;
	Sun, 11 Feb 2007 23:42:42 -0800 (PST)
Received: by 10.64.125.13 with HTTP; Sun, 11 Feb 2007 23:42:42 -0800 (PST)
Message-ID: <9f50a7a00702112342n1fcac32dxe159527f6f0fcc43@mail.gmail.com>
Date: Mon, 12 Feb 2007 01:42:42 -0600
From: "Jerone Young" <jerone@gmail.com>
To: grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: multipart/mixed; 
	boundary="----=_Part_47281_27191656.1171266162423"
X-detected-kernel: Linux 2.4-2.6 (Google crawlbot)
Subject: [PATCH] Fix probing for root on i386-pc where grub files are on
	same file system as root filesystem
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
X-List-Received-Date: Mon, 12 Feb 2007 07:42:46 -0000

------=_Part_47281_27191656.1171266162423
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

This patch fixes the situation with i386-pc where grub-probe &
grube-setup are searching for the root fs for grub files  and they
happen to be on the same file system as the root ("/") filesystem. If
this is the case if when probing /dev , if the partition is a sd* it
will not find it because it will find /dev/root first (this is a
mistake).

Signed-off-by: Jerone Young <jerone@gmail.com>

------=_Part_47281_27191656.1171266162423
Content-Type: text/x-patch; name=grub2-root-probe-fix.patch; 
	charset=ANSI_X3.4-1968
Content-Transfer-Encoding: base64
X-Attachment-Id: f_ey2kxe02
Content-Disposition: attachment; filename="grub2-root-probe-fix.patch"

ZGlmZiAtciBjY2E1NjVmM2MzOTggdXRpbC9pMzg2L3BjL2dldHJvb3QuYwotLS0gYS91dGlsL2kz
ODYvcGMvZ2V0cm9vdC5jCVN1biBGZWIgMTEgMDk6NDg6MzYgMjAwNyAtMDYwMAorKysgYi91dGls
L2kzODYvcGMvZ2V0cm9vdC5jCVN1biBGZWIgMTEgMTk6MDI6MDAgMjAwNyAtMDYwMApAQCAtMTky
LDYgKzE5MiwxMyBAQCBmaW5kX3Jvb3RfZGV2aWNlIChjb25zdCBjaGFyICpkaXIsIGRldl90CiAJ
ICBzdHJpcF9leHRyYV9zbGFzaGVzIChyZXMpOwogCSAgZnJlZSAoY3dkKTsKIAorCSAgLyogL2Rl
di9yb290IGlzIG5vdCBhIHJlYWwgYmxvY2sgZGV2aWNlIGtlZXAgbG9va2luZywgdGFrZXMgY2Fy
ZQorCSAgICAgb2Ygc2l0dWF0aW9uIHdoZXJlIHJvb3QgZmlsZXN5c3RlbSBpcyBvbiB0aGUgc2Ft
ZSBwYXJ0aXRpb24gYXMKKwkgICAgIGdydWIgZmlsZXMgKi8KKworCSAgaWYgKHN0cmNtcChyZXMs
ICIvZGV2L3Jvb3QiKSA9PSAwKQorCQljb250aW51ZTsKKwogCSAgaWYgKGNoZGlyIChzYXZlZF9j
d2QpIDwgMCkKIAkgICAgZ3J1Yl91dGlsX2Vycm9yICgiQ2Fubm90IHJlc3RvcmUgdGhlIG9yaWdp
bmFsIGRpcmVjdG9yeSIpOwogCg==
------=_Part_47281_27191656.1171266162423--


