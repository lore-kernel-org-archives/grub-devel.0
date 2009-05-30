Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MAPiu-0003WV-LG
	for mharc-grub-devel@gnu.org; Sat, 30 May 2009 10:39:48 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MAPis-0003VC-WF
	for grub-devel@gnu.org; Sat, 30 May 2009 10:39:47 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MAPio-0003Sy-7i
	for grub-devel@gnu.org; Sat, 30 May 2009 10:39:46 -0400
Received: from [199.232.76.173] (port=54501 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MAPio-0003Sr-2G
	for grub-devel@gnu.org; Sat, 30 May 2009 10:39:42 -0400
Received: from mail-bw0-f161.google.com ([209.85.218.161]:63319)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MAPin-00064b-56
	for grub-devel@gnu.org; Sat, 30 May 2009 10:39:41 -0400
Received: by bwz5 with SMTP id 5so7303315bwz.42
	for <grub-devel@gnu.org>; Sat, 30 May 2009 07:39:34 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type;
	bh=NUzbaoTHCFAbKIalZ42x3enyVIoerMa9O5aHed9Tgjw=;
	b=uDRmFTsH4U7XHA+W7Untn+dn+Bk2/DlWDmQpLiz8bAfGu7XnWaPViyAYdGgs50Bv5T
	yZlYHnQXoJRtoUcapLYnrhvZQAv3AnizXvx9hlDZWmc7Ry4pI7PrZeq7rLdvLfv9Yk2W
	TDq7J9K8AOnurzap8Kc/TeCMd4cmF3kCowJeI=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=qcHYfN5y4q3XHHjtyhIepFQasTkdjZ6Cc4Q/ah5Hy6YCHTrmynelun5VByaD8dGsIB
	euBGgG364ftSBBFW8JegpoWGVFPdYlIzvDbN476P8/tmrnpzAKqMDHnilYxRCwL4IMGQ
	lonluJCTO7Q8Vc3wrfO3YVNsgCv/5SQloa+gI=
MIME-Version: 1.0
Received: by 10.204.121.131 with SMTP id h3mr3561964bkr.172.1243694374374; 
	Sat, 30 May 2009 07:39:34 -0700 (PDT)
Date: Sat, 30 May 2009 16:39:34 +0200
Message-ID: <d7ead6de0905300739q3d6f9c20r7befb60c79712f70@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=001636c5a4af64cd52046b2229d6
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: [PATCH 1/18] Use more standard .asciz instead of .string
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
X-List-Received-Date: Sat, 30 May 2009 14:39:47 -0000

--001636c5a4af64cd52046b2229d6
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

Hello. Here begins series of patches to make grub2 compile with
apple's toolchain. It's actually just a split of previous patch. As
there were no opposition to previous patch I will commit this series
soon if nobody opposes

-- 
Regards
Vladimir 'phcoder' Serbinenko

--001636c5a4af64cd52046b2229d6
Content-Type: text/x-patch; charset=US-ASCII; name="01_asciz.diff"
Content-Disposition: attachment; filename="01_asciz.diff"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_fvcfifuw0

ZGlmZiAtLWdpdCBhL2Jvb3QvaTM4Ni9wYy9ib290LlMgYi9ib290L2kzODYvcGMvYm9vdC5TCmlu
ZGV4IDljY2ZiY2EuLjgwNTY3MzEgMTAwNjQ0Ci0tLSBhL2Jvb3QvaTM4Ni9wYy9ib290LlMKKysr
IGIvYm9vdC9pMzg2L3BjL2Jvb3QuUwpAQCAtMzkwLDExICszOTAsMTEgQEAgZ2VuZXJhbF9lcnJv
cjoKICAgICAgICAgaW50CSQweDE4CiBzdG9wOglqbXAJc3RvcAogCi1ub3RpZmljYXRpb25fc3Ry
aW5nOgkuYXNjaXogIkdSVUIgIgotZ2VvbWV0cnlfZXJyb3Jfc3RyaW5nOgkuYXNjaXogIkdlb20i
Ci1oZF9wcm9iZV9lcnJvcl9zdHJpbmc6CS5hc2NpeiAiSGFyZCBEaXNrIgotcmVhZF9lcnJvcl9z
dHJpbmc6CS5hc2NpeiAiUmVhZCIKLWdlbmVyYWxfZXJyb3Jfc3RyaW5nOgkuYXNjaXogIiBFcnJv
ciIKK25vdGlmaWNhdGlvbl9zdHJpbmc6CS5zdHJpbmcgIkdSVUIgIgorZ2VvbWV0cnlfZXJyb3Jf
c3RyaW5nOgkuc3RyaW5nICJHZW9tIgoraGRfcHJvYmVfZXJyb3Jfc3RyaW5nOgkuc3RyaW5nICJI
YXJkIERpc2siCityZWFkX2Vycm9yX3N0cmluZzoJLnN0cmluZyAiUmVhZCIKK2dlbmVyYWxfZXJy
b3Jfc3RyaW5nOgkuc3RyaW5nICIgRXJyb3IiCiAKIC8qCiAgKiBtZXNzYWdlOiB3cml0ZSB0aGUg
c3RyaW5nIHBvaW50ZWQgdG8gYnkgJXNpCkBAIC00NjQsOCArNDY0LDcgQEAgcHJvYmVfbG9vcDoK
IAlNU0coZmRfcHJvYmVfZXJyb3Jfc3RyaW5nKQogCWptcAlnZW5lcmFsX2Vycm9yCiAKLS8qICJG
bG9wcHkiICovCi1mZF9wcm9iZV9lcnJvcl9zdHJpbmc6CS5hc2NpeiAiRmxvcHB5IgorZmRfcHJv
YmVfZXJyb3Jfc3RyaW5nOgkuc3RyaW5nICJGbG9wcHkiCiAKIDE6CiAJLyogcGVyZm9ybSByZWFk
ICovCmRpZmYgLS1naXQgYS9ib290L2kzODYvcGMvZGlza2Jvb3QuUyBiL2Jvb3QvaTM4Ni9wYy9k
aXNrYm9vdC5TCmluZGV4IDBjOGU3NWQuLjk1Zjg3YTAgMTAwNjQ0Ci0tLSBhL2Jvb3QvaTM4Ni9w
Yy9kaXNrYm9vdC5TCisrKyBiL2Jvb3QvaTM4Ni9wYy9kaXNrYm9vdC5TCkBAIC0zMjYsMTQgKzMy
NiwxNCBAQCBnZW5lcmFsX2Vycm9yOgogLyogZ28gaGVyZSB3aGVuIHlvdSBuZWVkIHRvIHN0b3Ag
dGhlIG1hY2hpbmUgaGFyZCBhZnRlciBhbiBlcnJvciBjb25kaXRpb24gKi8KIHN0b3A6CWptcAlz
dG9wCiAKLW5vdGlmaWNhdGlvbl9zdHJpbmc6CS5hc2NpeiAibG9hZGluZyIKK25vdGlmaWNhdGlv
bl9zdHJpbmc6CS5zdHJpbmcgImxvYWRpbmciCiAKLW5vdGlmaWNhdGlvbl9zdGVwOgkuYXNjaXog
Ii4iCi1ub3RpZmljYXRpb25fZG9uZToJLmFzY2l6ICJcclxuIgorbm90aWZpY2F0aW9uX3N0ZXA6
CS5zdHJpbmcgIi4iCitub3RpZmljYXRpb25fZG9uZToJLnN0cmluZyAiXHJcbiIKIAkKLWdlb21l
dHJ5X2Vycm9yX3N0cmluZzoJLmFzY2l6ICJHZW9tIgotcmVhZF9lcnJvcl9zdHJpbmc6CS5hc2Np
eiAiUmVhZCIKLWdlbmVyYWxfZXJyb3Jfc3RyaW5nOgkuYXNjaXogIiBFcnJvciIKK2dlb21ldHJ5
X2Vycm9yX3N0cmluZzoJLnN0cmluZyAiR2VvbSIKK3JlYWRfZXJyb3Jfc3RyaW5nOgkuc3RyaW5n
ICJSZWFkIgorZ2VuZXJhbF9lcnJvcl9zdHJpbmc6CS5zdHJpbmcgIiBFcnJvciIKIAogLyoKICAq
IG1lc3NhZ2U6IHdyaXRlIHRoZSBzdHJpbmcgcG9pbnRlZCB0byBieSAlc2kKZGlmZiAtLWdpdCBh
L2luY2x1ZGUvZ3J1Yi9kbC5oIGIvaW5jbHVkZS9ncnViL2RsLmgKaW5kZXggNTVmNWQ0ZS4uNGZm
NjI0MCAxMDA2NDQKLS0tIGEvaW5jbHVkZS9ncnViL2RsLmgKKysrIGIvaW5jbHVkZS9ncnViL2Rs
LmgKQEAgLTQxLDEwICs0MSwxMCBAQCBzdGF0aWMgdm9pZCBcCiBncnViX21vZF9maW5pICh2b2lk
KQogCiAjZGVmaW5lIEdSVUJfTU9EX05BTUUobmFtZSkJXAotX19hc21fXyAoIi5zZWN0aW9uIC5t
b2RuYW1lXG4uYXNjaXogXCIiICNuYW1lICJcIlxuIikKK19fYXNtX18gKCIuc2VjdGlvbiAubW9k
bmFtZVxuLnN0cmluZyBcIiIgI25hbWUgIlwiXG4iKQogCiAjZGVmaW5lIEdSVUJfTU9EX0RFUChu
YW1lKQlcCi1fX2FzbV9fICgiLnNlY3Rpb24gLm1vZGRlcHNcbi5hc2NpeiBcIiIgI25hbWUgIlwi
XG4iKQorX19hc21fXyAoIi5zZWN0aW9uIC5tb2RkZXBzXG4uc3RyaW5nIFwiIiAjbmFtZSAiXCJc
biIpCiAKIHN0cnVjdCBncnViX2RsX3NlZ21lbnQKIHsK
--001636c5a4af64cd52046b2229d6--


