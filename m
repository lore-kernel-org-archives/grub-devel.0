Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NsAgw-0004lC-Ug
	for mharc-grub-devel@gnu.org; Thu, 18 Mar 2010 04:02:55 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NsAgt-0004hs-B2
	for grub-devel@gnu.org; Thu, 18 Mar 2010 04:02:51 -0400
Received: from [140.186.70.92] (port=42644 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NsAgp-0004ft-Sw
	for grub-devel@gnu.org; Thu, 18 Mar 2010 04:02:49 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <mariovazq@gmail.com>) id 1NsAgo-00014T-Dv
	for grub-devel@gnu.org; Thu, 18 Mar 2010 04:02:47 -0400
Received: from mail-gx0-f217.google.com ([209.85.217.217]:37688)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <mariovazq@gmail.com>) id 1NsAgo-00014O-B0
	for grub-devel@gnu.org; Thu, 18 Mar 2010 04:02:46 -0400
Received: by gxk9 with SMTP id 9so1083008gxk.8
	for <grub-devel@gnu.org>; Thu, 18 Mar 2010 01:02:45 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type;
	bh=MmHnskjCr/ppKkFwQo1wRgJ7spBDAIgEbq2bgSFw8jg=;
	b=rZnIK6BTx/+XNzMiHVD+JM0XI/9G/RFwTp4kuPgNIykn0/lkmhafecLc+fGwwqFW07
	wjlCFYgTemdmMj5S5kY/LEsxr7U5V5GaCUeoZ7EIuE5kzGiRrWyGuBZzJEJR3hhgwHTL
	a9m80pXYmiEeuvLjnPjIABhf8idWtwhDWaFj4=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=UfCjQK7YP+Q52EuXw2yHib5UedYCOyr+6b+LyFkkSAKGbUBFQjo/u70bQ0fYWFlwEw
	lM+27E+UBVUThzPh39OGJq8gh9Lr7C9OT1xZ/CLDHWg6wc147WyAVnkmqQjE2QEPSxnk
	QnfTna3ohMcUMpMh6Dv1znJ3O6zajR7Qz6+4Q=
MIME-Version: 1.0
Received: by 10.150.187.17 with SMTP id k17mr2405453ybf.134.1268899365079; 
	Thu, 18 Mar 2010 01:02:45 -0700 (PDT)
Date: Thu, 18 Mar 2010 04:02:45 -0400
Message-ID: <c2106971003180102p4889aa51l1c29e017a187d571@mail.gmail.com>
From: Mario Vazquez <mariovazq@gmail.com>
To: grub-devel@gnu.org
Content-Type: multipart/mixed; boundary=000e0cd6adeee94f3904820ea7cf
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: GRUB_HIDDEN_TIMEOUT may cause double timeout count
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 18 Mar 2010 08:02:51 -0000

--000e0cd6adeee94f3904820ea7cf
Content-Type: text/plain; charset=ISO-8859-1

Currently in grub 1.98 if a user enables the GRUB_HIDDEN_TIMEOUT entry
in  /etc/default/grub. The following code will be executed from
/etc/grub.d/00_header.

if sleep$verbose --interruptible ${GRUB_HIDDEN_TIMEOUT} ; then
 set timeout=${GRUB_TIMEOUT}
 fi

That code performs the hidden timeout.  Either when it expires, or is
aborted with a key, it will start the regular timeout also.  This
behavior can be reproduced.

Here is a patch that changes that ${GRUB_TIMEOUT} to 0.

More info here: https://savannah.gnu.org/bugs/?29250

--000e0cd6adeee94f3904820ea7cf
Content-Type: text/x-patch; charset=US-ASCII; name="hidden-timeout-fix.patch"
Content-Disposition: attachment; filename="hidden-timeout-fix.patch"
Content-Transfer-Encoding: base64
X-Attachment-Id: file1

ZGlmZiAtdXIgZ3J1Yi0xLjk4Lm9yaWcvdXRpbC9ncnViLmQvMDBfaGVhZGVyLmluIGdydWItMS45
OC91dGlsL2dydWIuZC8wMF9oZWFkZXIuaW4KLS0tIGdydWItMS45OC5vcmlnL3V0aWwvZ3J1Yi5k
LzAwX2hlYWRlci5pbgkyMDEwLTAzLTExIDAwOjM2OjA1Ljc2NjczMDM3NCAtMDQwMAorKysgZ3J1
Yi0xLjk4L3V0aWwvZ3J1Yi5kLzAwX2hlYWRlci5pbgkyMDEwLTAzLTExIDAwOjQwOjQ5LjA0NjIw
Mzg4OCAtMDQwMApAQCAtMTUwLDcgKzE1MCw3IEBACiAgIGZpCiAgIGNhdCA8PCBFT0YKIGlmIHNs
ZWVwJHZlcmJvc2UgLS1pbnRlcnJ1cHRpYmxlICR7R1JVQl9ISURERU5fVElNRU9VVH0gOyB0aGVu
Ci0gIHNldCB0aW1lb3V0PSR7R1JVQl9USU1FT1VUfQorICBzZXQgdGltZW91dD0wCiBmaQogRU9G
CiBlbHNlCg==
--000e0cd6adeee94f3904820ea7cf--


