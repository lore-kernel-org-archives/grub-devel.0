Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HS1BL-0006R6-Ld
	for mharc-grub-devel@gnu.org; Thu, 15 Mar 2007 21:24:35 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HS1BJ-0006OT-Nq
	for grub-devel@gnu.org; Thu, 15 Mar 2007 21:24:33 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HS1BI-0006Mv-71
	for grub-devel@gnu.org; Thu, 15 Mar 2007 21:24:33 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HS1BH-0006Mp-RO
	for grub-devel@gnu.org; Thu, 15 Mar 2007 20:24:32 -0500
Received: from an-out-0708.google.com ([209.85.132.248])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <jerone@gmail.com>) id 1HS1AD-0008TE-N1
	for grub-devel@gnu.org; Thu, 15 Mar 2007 21:23:25 -0400
Received: by an-out-0708.google.com with SMTP id b8so374537ana
	for <grub-devel@gnu.org>; Thu, 15 Mar 2007 18:23:25 -0700 (PDT)
DKIM-Signature: a=rsa-sha1; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:mime-version:content-type;
	b=nKZ5WH2KmmUU8Z/mRSE1rRz+pVOPItteNr2mIcsTK+8XM7Ekl5mp397UjZZePyJC9z+1KHOYtdKfXoLwvZDfKku1jUH5Av78h+xa7TABMueUWtxD93MbWj6SLAu2bt19acqpXhhpn6RU5GZs08Re4D4ynBj2cnYNUBc7rEZc604=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:mime-version:content-type;
	b=JFx7C0Ou59knkMgFll5XRr7E/hurrs0ev9z6i4Cz7SX29XGHeikGgm4G5Q6PDlZNuhLXUYuOCOA8yMCzLzdLL3c92Df+WG3t02QERHaL86i2/TXUjaVRQabu4CwClPX7CbRRk6y67u1h1uYfcOXX8R8Bqe6b+HuLR4enHXbRLWA=
Received: by 10.100.132.16 with SMTP id f16mr1126231and.1174008204986;
	Thu, 15 Mar 2007 18:23:24 -0700 (PDT)
Received: by 10.100.43.5 with HTTP; Thu, 15 Mar 2007 18:23:24 -0700 (PDT)
Message-ID: <9f50a7a00703151823j3cb09a05ga9216b0be0dee6c7@mail.gmail.com>
Date: Thu, 15 Mar 2007 20:23:24 -0500
From: "Jerone Young" <jerone@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
MIME-Version: 1.0
Content-Type: multipart/mixed; 
	boundary="----=_Part_65343_26171916.1174008204951"
X-detected-kernel: Linux 2.6 (newer, 2)
Subject: [PATCH] [RESEND] Fix probing for root on i386-pc where grub files
	are on same file system as root filesystem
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
X-List-Received-Date: Fri, 16 Mar 2007 01:24:34 -0000

------=_Part_65343_26171916.1174008204951
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

This patch fixes the situation with i386-pc where grub-probe &
grube-setup are searching for the root fs for grub files  and they
happen to be on the same file system as the root ("/") filesystem. If
this is the case if when probing /dev , if the partition is a sd* it
will not find it because it will find /dev/root first (this is a
mistake).

On Fedora and other Redhat systems /dev/root is an actual device
node (in this case my root partition is sda1):

[root@localhost grub2]# ls -l /dev/root
brw------- 1 root root 8, 1 Feb 17 13:11 /dev/root
[root@localhost grub2]# ls -l /dev/sda1
brw-r----- 1 root disk 8, 1 Feb 17 13:12 /dev/sda1

The problem here is once grub sees this it has no idea what /dev/root
is so it cannot properly resolve it to /dev/sda1. So the best thing to
do is if you see /dev/root to just move on until you find the device
node with the real name.

Signed-off-by: Jerone Young <jerone@gmail.com>

------=_Part_65343_26171916.1174008204951
Content-Type: text/x-patch; name=grub2-root-probe-fix.patch; 
	charset=ANSI_X3.4-1968
Content-Transfer-Encoding: base64
X-Attachment-Id: f_ezby4s4z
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
------=_Part_65343_26171916.1174008204951
Content-Type: text/x-patch; name=ChangeLog.patch; charset=ANSI_X3.4-1968
Content-Transfer-Encoding: base64
X-Attachment-Id: f_ezby525z
Content-Disposition: attachment; filename="ChangeLog.patch"

ZGlmZiAtciBkMTAzZjRkMTVlYWEgQ2hhbmdlTG9nCi0tLSBhL0NoYW5nZUxvZwlUaHUgTWFyIDE1
IDIwOjA1OjAyIDIwMDcgLTA1MDAKKysrIGIvQ2hhbmdlTG9nCVRodSBNYXIgMTUgMjA6MjA6NDcg
MjAwNyAtMDUwMApAQCAtMSwzICsxLDggQEAgMjAwNy0wMy0wNSAgTWFyY28gR2VyYXJkcyAgPG1h
cmNvQGdudS5vcgorMjAwNy0wMy0xNSAgSmVyb25lIFlvdW5nIDxqZXJvbmVAZ21haWwuY29tPgor
CisJKiB1dGlsL2kzODYvcGMvZ2V0cm9vdC5jOiBVcGRhdGUgc28gdGhhdCBpZiByb290IGRldmlj
ZSBpcyAvZGV2L3Jvb3QKKwkgIGNvbnRpbnVlIG9uIGFuZCBsb29rIGZvciBkZXZpY2Ugbm9kZSB3
aXRoIHJlYWwgZGV2aWNlIG5hbWUuCisKIDIwMDctMDMtMDUgIE1hcmNvIEdlcmFyZHMgIDxtYXJj
b0BnbnUub3JnPgogCiAJKiBub3JtYWwvbWFpbi5jIChyZWFkX2NvbmZpZ19maWxlKTogV2hlbiAi
bWVudSIgaXMgbm90IHNldCwgY3JlYXRlCg==
------=_Part_65343_26171916.1174008204951--


