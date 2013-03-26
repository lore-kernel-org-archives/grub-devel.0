Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UKV3x-0002q3-4I
	for mharc-grub-devel@gnu.org; Tue, 26 Mar 2013 10:41:21 -0400
Received: from eggs.gnu.org ([208.118.235.92]:48681)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lavrin@gmail.com>) id 1UKV3t-0002lV-1e
	for grub-devel@gnu.org; Tue, 26 Mar 2013 10:41:19 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lavrin@gmail.com>) id 1UKUzE-0004FE-Ra
	for grub-devel@gnu.org; Tue, 26 Mar 2013 10:36:39 -0400
Received: from mail-pd0-f170.google.com ([209.85.192.170]:57885)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lavrin@gmail.com>) id 1UKUzE-0004Ew-L0
	for grub-devel@gnu.org; Tue, 26 Mar 2013 10:36:28 -0400
Received: by mail-pd0-f170.google.com with SMTP id 4so3067802pdd.1
	for <grub-devel@gnu.org>; Tue, 26 Mar 2013 07:36:28 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:x-received:date:message-id:subject:from:to
	:content-type; bh=pZrKG7VZmNfmy11BI4ji+/I+kR6oPpFW8ADTbE5Uzhk=;
	b=yZ6UkB+GXVdK4Nda5j37qeVhStkStUGFw4GWQz9TCupgLE/53+hGskwWdW+oXzfIRR
	i8yXaaDYX6rzjoRgTftNwye0lZlGcO3oSs9seHlrB2PoZ26GUHtm3f1raL7evHgB/NlY
	7lU9VKgruRk7eeFHZBPXT7QglrdWCjyMHdzojBy3tUN8tD00mYckECWBlrpjruwH5v10
	ibmDnP8+hj5tJuMVsoWSr6RqinmL/ilB8EosOjysqOtHYn7oLKltDMSdDrUWj05RkxtN
	9D8NQQr8cu42NLzoxrtPxicFRfljpZe9hfMr8/PJMEfNRQkXWNv1b/o3Z/2MeEpIflyI
	+qgg==
MIME-Version: 1.0
X-Received: by 10.66.234.101 with SMTP id ud5mr24230791pac.40.1364308587941;
	Tue, 26 Mar 2013 07:36:27 -0700 (PDT)
Received: by 10.70.15.226 with HTTP; Tue, 26 Mar 2013 07:36:27 -0700 (PDT)
Date: Tue, 26 Mar 2013 15:36:27 +0100
Message-ID: <CAG=dCO1KCnEtWk3xN2M98jhsiEW_G7t85GWoxunJ=O1TR_wwOA@mail.gmail.com>
Subject: [PATCH] Add missing brackets in debug messages (apple.c)
From: =?UTF-8?Q?Rados=C5=82aw_Szymczyszyn?= <lavrin@gmail.com>
To: grub-devel@gnu.org
Content-Type: multipart/mixed; boundary=047d7b15a251bf962f04d8d4d864
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [fuzzy]
X-Received-From: 209.85.192.170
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
X-List-Received-Date: Tue, 26 Mar 2013 14:41:19 -0000

--047d7b15a251bf962f04d8d4d864
Content-Type: text/plain; charset=UTF-8



--047d7b15a251bf962f04d8d4d864
Content-Type: application/octet-stream; name="apple-missing-brackets.patch"
Content-Disposition: attachment; filename="apple-missing-brackets.patch"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_her633130

ZGlmZiAtLWdpdCBhL2dydWItY29yZS9wYXJ0bWFwL2FwcGxlLmMgYi9ncnViLWNvcmUvcGFydG1h
cC9hcHBsZS5jCmluZGV4IGY0ZTYwOGYuLmMzZWFkMGYgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9w
YXJ0bWFwL2FwcGxlLmMKKysrIGIvZ3J1Yi1jb3JlL3BhcnRtYXAvYXBwbGUuYwpAQCAtMTE4LDcg
KzExOCw3IEBAIGFwcGxlX3BhcnRpdGlvbl9tYXBfaXRlcmF0ZSAoZ3J1Yl9kaXNrX3QgZGlzaywK
ICAgaWYgKGdydWJfYmVfdG9fY3B1MTYgKGFoZWFkZXIubWFnaWMpICE9IEdSVUJfQVBQTEVfSEVB
REVSX01BR0lDKQogICAgIHsKICAgICAgIGdydWJfZHByaW50ZiAoInBhcnRpdGlvbiIsCi0JCSAg
ICAiYmFkIG1hZ2ljIChmb3VuZCAweCV4OyB3YW50ZWQgMHgleFxuIiwKKwkJICAgICJiYWQgbWFn
aWMgKGZvdW5kIDB4JXg7IHdhbnRlZCAweCV4KVxuIiwKIAkJICAgIGdydWJfYmVfdG9fY3B1MTYg
KGFoZWFkZXIubWFnaWMpLAogCQkgICAgR1JVQl9BUFBMRV9IRUFERVJfTUFHSUMpOwogICAgICAg
Z290byBmYWlsOwpAQCAtMTM4LDcgKzEzOCw3IEBAIGFwcGxlX3BhcnRpdGlvbl9tYXBfaXRlcmF0
ZSAoZ3J1Yl9kaXNrX3QgZGlzaywKICAgICAgIGlmIChncnViX2JlX3RvX2NwdTE2IChhcGFydC5t
YWdpYykgIT0gR1JVQl9BUFBMRV9QQVJUX01BR0lDKQogCXsKIAkgIGdydWJfZHByaW50ZiAoInBh
cnRpdGlvbiIsCi0JCQkicGFydGl0aW9uICVkOiBiYWQgbWFnaWMgKGZvdW5kIDB4JXg7IHdhbnRl
ZCAweCV4XG4iLAorCQkJInBhcnRpdGlvbiAlZDogYmFkIG1hZ2ljIChmb3VuZCAweCV4OyB3YW50
ZWQgMHgleClcbiIsCiAJCQlwYXJ0bm8sIGdydWJfYmVfdG9fY3B1MTYgKGFwYXJ0Lm1hZ2ljKSwK
IAkJCUdSVUJfQVBQTEVfUEFSVF9NQUdJQyk7CiAJICBicmVhazsK
--047d7b15a251bf962f04d8d4d864--

