Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MPVbS-0000lm-2h
	for mharc-grub-devel@gnu.org; Sat, 11 Jul 2009 01:58:30 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MPVbP-0000jX-Ll
	for grub-devel@gnu.org; Sat, 11 Jul 2009 01:58:27 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MPVbM-0000iE-0n
	for grub-devel@gnu.org; Sat, 11 Jul 2009 01:58:27 -0400
Received: from [199.232.76.173] (port=53557 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MPVbL-0000i6-O5
	for grub-devel@gnu.org; Sat, 11 Jul 2009 01:58:23 -0400
Received: from mail-px0-f193.google.com ([209.85.216.193]:39899)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1MPVbL-0003h8-62
	for grub-devel@gnu.org; Sat, 11 Jul 2009 01:58:23 -0400
Received: by pxi31 with SMTP id 31so925380pxi.14
	for <grub-devel@gnu.org>; Fri, 10 Jul 2009 22:58:22 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type;
	bh=oOqJzYONXWRSMAW+CU8pQMuGS4RE2aJgJTc779wdg5Y=;
	b=L9CtNftrkoxrPh8fYgklMaa1gos+r5Mcp1Ef8VFgclomdRxGKp05KDowGZ5VbBr+fG
	mvPONTA6Kwd4lJl9d2KXpWiYfJ9Q2+sOT6Tb5xJqyhUA/jhMCJKFfcdgowxHEgQYkcUM
	mCtHAuF52T+8v8+a+hj4NjMARZb4/Yz+28Nnc=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=ppdVijKo9vf9dpcRvmKWtZJ2sSxrEQ+oOBKknbnmENaYrvW4bKpMmAh43/CFVbhi7E
	s3s5vBKwNg31Zi3cVLryQ8hhS0afaymasfiXDKTrtsmVv3ubEktr+DMUloEhVGbCrui5
	asllWLvjo1WBxqv6b+TvJY4HPvoeY6gPU8Dis=
MIME-Version: 1.0
Received: by 10.114.58.8 with SMTP id g8mr3595196waa.19.1247291902079; Fri, 10 
	Jul 2009 22:58:22 -0700 (PDT)
Date: Sat, 11 Jul 2009 13:58:22 +0800
Message-ID: <ca0f59980907102258p3658bf92wc7bb4959f9f23c50@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=001636458ffcc13399046e67c67e
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: [PATCH] osdetect.lua improvement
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
X-List-Received-Date: Sat, 11 Jul 2009 05:58:28 -0000

--001636458ffcc13399046e67c67e
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

Hi,

This patch would check for drive number and use drivemap to map disks,
this is required to boot DOS/Windows from secondary drive. It also
change commands like root (hd0,0) to root=hd0,0 (I remember someone
want to remove the root command ?)

-- 
Bean

--001636458ffcc13399046e67c67e
Content-Type: text/x-patch; charset=US-ASCII; name="osdetect.diff"
Content-Disposition: attachment; filename="osdetect.diff"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_fwzxboce0

ZGlmZiAtLWdpdCBhL3V0aWwvb3NkZXRlY3QubHVhIGIvdXRpbC9vc2RldGVjdC5sdWEKaW5kZXgg
MzhhOTA5OS4uZWJkYTk0MCAxMDA2NDQKLS0tIGEvdXRpbC9vc2RldGVjdC5sdWEKKysrIGIvdXRp
bC9vc2RldGVjdC5sdWEKQEAgLTQyLDcgKzQyLDEzIEBAIGZ1bmN0aW9uIGVudW1fZGV2aWNlIChk
ZXZpY2UsIGZzLCB1dWlkKQogICBlbmQKIAogICByb290ID0gIigiIC4uIGRldmljZSAuLiAiKS8i
Ci0gIHNvdXJjZSA9ICJyb290ICgiIC4uIGRldmljZSAuLiAiKVxuY2hhaW5sb2FkZXIgKzEiCisg
IHNvdXJjZSA9ICJyb290PSIgLi4gZGV2aWNlIC4uICJcbmNoYWlubG9hZGVyICsxIgorCisgIGxv
Y2FsIGRyaXZlX251bSA9IHN0cmluZy5tYXRjaCAoZGV2aWNlLCAiaGQoJWQrKSIpCisgIGlmIChk
cml2ZV9udW0gfj0gbmlsKSBhbmQgKGRyaXZlX251bSB+PSAiMCIpIHRoZW4KKyAgICBzb3VyY2Ug
PSBzb3VyY2UgLi4gIlxuZHJpdmVtYXAgLXMgaGQwIGhkIiAuLiBkcml2ZV9udW0KKyAgZW5kCisK
ICAgdGl0bGUgPSBuaWwKICAgaWYgKGdydWIuZmlsZV9leGlzdCAocm9vdCAuLiAiYm9vdG1nciIp
IGFuZAogICAgICAgZ3J1Yi5maWxlX2V4aXN0IChyb290IC4uICJib290L2JjZCIpKSB0aGVuCkBA
IC02MCw3ICs2Niw3IEBAIGZ1bmN0aW9uIGVudW1fZGV2aWNlIChkZXZpY2UsIGZzLCB1dWlkKQog
ICAgIHRpdGxlID0gIkZyZWVET1MiCiAgIGVsc2VpZiAoZ3J1Yi5maWxlX2V4aXN0IChyb290IC4u
ICJib290L2xvYWRlciIpIGFuZAogCSAgZ3J1Yi5maWxlX2V4aXN0IChyb290IC4uICJib290L2Rl
dmljZS5oaW50cyIpKSB0aGVuCi0gICAgc291cmNlID0gInJvb3QgKCIgLi4gZGV2aWNlIC4uICIp
XG5mcmVlYnNkIC9ib290L2xvYWRlciIgLi4KKyAgICBzb3VyY2UgPSAicm9vdD0iIC4uIGRldmlj
ZSAuLiAiXG5mcmVlYnNkIC9ib290L2xvYWRlciIgLi4KICAgICAgICJcbmZyZWVic2RfbG9hZGVu
diAvYm9vdC9kZXZpY2UuaGludHMiCiAgICAgdGl0bGUgPSAiRnJlZUJTRCIKICAgZWxzZQpAQCAt
NzEsOCArNzcsOCBAQCBmdW5jdGlvbiBlbnVtX2RldmljZSAoZGV2aWNlLCBmcywgdXVpZCkKIAls
b2NhbCBpbml0cmQKIAogCXRpdGxlID0gIkxpbnV4ICIgLi4ga2VybmVsc1tpXQotCXNvdXJjZSA9
ICJyb290ICgiIC4uIGRldmljZSAuLgotCSAgIilcbmxpbnV4IC9ib290L3ZtbGludXotIiAuLiBr
ZXJuZWxzW2ldIC4uCisJc291cmNlID0gInJvb3Q9IiAuLiBkZXZpY2UgLi4KKwkgICJcbmxpbnV4
IC9ib290L3ZtbGludXotIiAuLiBrZXJuZWxzW2ldIC4uCiAJICAiIHJvb3Q9VVVJRD0iIC4uIHV1
aWQgLi4gIiBybyIKIAogCWlmIGdydWIuZmlsZV9leGlzdCAocm9vdCAuLiAiYm9vdC9pbml0cmQt
IiAuLgo=
--001636458ffcc13399046e67c67e--


