Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LcjHt-0002HP-RG
	for mharc-grub-devel@gnu.org; Thu, 26 Feb 2009 11:40:41 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LcjHs-0002GZ-7i
	for grub-devel@gnu.org; Thu, 26 Feb 2009 11:40:40 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LcjHq-0002FM-JZ
	for grub-devel@gnu.org; Thu, 26 Feb 2009 11:40:39 -0500
Received: from [199.232.76.173] (port=34404 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LcjHq-0002FA-9O
	for grub-devel@gnu.org; Thu, 26 Feb 2009 11:40:38 -0500
Received: from wf-out-1314.google.com ([209.85.200.169]:36808)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bique.alexandre@gmail.com>) id 1LcjHp-0006xz-N6
	for grub-devel@gnu.org; Thu, 26 Feb 2009 11:40:38 -0500
Received: by wf-out-1314.google.com with SMTP id 28so674505wfc.24
	for <grub-devel@gnu.org>; Thu, 26 Feb 2009 08:40:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type;
	bh=b3MjeqKbDaLu+zVx+UF6bnR3kDO4tX8tyAE1jLOQkw0=;
	b=dhWCUOR4KNnhWOC0BxugDXu4kSsAR/odmRdnmR2uYDMcEd1UsplIozRpQQkBk1tTZl
	cXU3ZmCIAa6wRY8Ko3DWTToqVQATuZ0XXpHR3LZLxb/ngX7s4chv76OB9CixxspJo/bt
	Qb73X4bpJbR+kzxwWaqf2bdUnSxUsQiCgPJws=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=DjT9Gkqs76iw4I8ep8+YwRVg8X80TC6MdSnvz37JD7hLFonZqCVXyiHo0rSd1/xeID
	wnX4kUMSs02sZh/FU43L4UgTnmuSxI+BeLuI3LP54CyIj9m0Xy6/4t9mjHms6l3QOdNt
	kHHBzcwaZqnaioLJBs90Qm64LFDuJNKs0oRd0=
MIME-Version: 1.0
Received: by 10.142.214.5 with SMTP id m5mr738750wfg.266.1235666435701; Thu, 
	26 Feb 2009 08:40:35 -0800 (PST)
Date: Thu, 26 Feb 2009 16:40:35 +0000
Message-ID: <5d3bb3090902260840y49d4a519hf8012d992306176@mail.gmail.com>
From: Alexandre Bique <bique.alexandre@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=000e0cd2e12cf5fb120463d502d1
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: [PATCH] make install on windows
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
X-List-Received-Date: Thu, 26 Feb 2009 16:40:40 -0000

--000e0cd2e12cf5fb120463d502d1
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi,

On windows with cygwin or mingw, when i do make install, it installs
linux elf32 files instead of windows *.exe.

Here is a patch to install the right file depending on $(EXEEXT).

Thank you.

-- 
Alexandre Bique

--000e0cd2e12cf5fb120463d502d1
Content-Type: application/octet-stream; 
	name="grub2-r2001-make-install-win32.patch"
Content-Disposition: attachment; 
	filename="grub2-r2001-make-install-win32.patch"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_frnnsapk0

SW5kZXg6IE1ha2VmaWxlLmluDQo9PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09
PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09DQotLS0gTWFrZWZpbGUuaW4JKHJldmlzaW9u
IDIwMDEpDQorKysgTWFrZWZpbGUuaW4JKHdvcmtpbmcgY29weSkNCkBAIC0yMjIsMTQgKzIyMiwx
NCBAQA0KIAkgICQoSU5TVEFMTF9EQVRBKSAkJGRpciQkZmlsZSAkKERFU1RESVIpJChwa2dkYXRh
ZGlyKS8kJGRlc3Q7IFwKIAlkb25lCiAJJChta2luc3RhbGxkaXJzKSAkKERFU1RESVIpJChiaW5k
aXIpICQoREVTVERJUikkKG1hbmRpcikvbWFuMQotCUBsaXN0PSckKGJpbl9VVElMSVRJRVMpJzsg
Zm9yIGZpbGUgaW4gJCRsaXN0OyBkbyBcCisJQGxpc3Q9JyQoYmluX1VUSUxJVElFUzo9JChFWEVF
WFQpKSc7IGZvciBmaWxlIGluICQkbGlzdDsgZG8gXAogCSAgaWYgdGVzdCAtZiAiJCRmaWxlIjsg
dGhlbiBkaXI9OyBlbHNlIGRpcj0iJChzcmNkaXIpLyI7IGZpOyBcCiAJICBkZXN0PSJgZWNobyAk
JGZpbGUgfCBzZWQgJ3MsLiovLCwnIHwgc2VkICckKHRyYW5zZm9ybSknYCI7IFwKIAkgICQoSU5T
VEFMTF9QUk9HUkFNKSAkJGRpciQkZmlsZSAkKERFU1RESVIpJChiaW5kaXIpLyQkZGVzdDsgXAog
CSAgJChIRUxQMk1BTikgLS1zZWN0aW9uPTEgJChidWlsZGRpcikvJCRmaWxlID4gJChERVNURElS
KSQobWFuZGlyKS9tYW4xLyQkZGVzdC4xOyBcCiAJZG9uZQogCSQobWtpbnN0YWxsZGlycykgJChE
RVNURElSKSQoc2JpbmRpcikgJChERVNURElSKSQobWFuZGlyKS9tYW44Ci0JQGxpc3Q9JyQoc2Jp
bl9VVElMSVRJRVMpJzsgZm9yIGZpbGUgaW4gJCRsaXN0OyBkbyBcCisJQGxpc3Q9JyQoc2Jpbl9V
VElMSVRJRVM6PSQoRVhFWFQpKSc7IGZvciBmaWxlIGluICQkbGlzdDsgZG8gXAogCSAgaWYgdGVz
dCAtZiAiJCRmaWxlIjsgdGhlbiBkaXI9OyBlbHNlIGRpcj0iJChzcmNkaXIpLyI7IGZpOyBcCiAJ
ICBkZXN0PSJgZWNobyAkJGZpbGUgfCBzZWQgJ3MsLiovLCwnIHwgc2VkICckKHRyYW5zZm9ybSkn
YCI7IFwKIAkgICQoSU5TVEFMTF9QUk9HUkFNKSAkJGRpciQkZmlsZSAkKERFU1RESVIpJChzYmlu
ZGlyKS8kJGRlc3Q7IFwK
--000e0cd2e12cf5fb120463d502d1--


