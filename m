Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VvmMx-0006gM-Ry
	for mharc-grub-devel@gnu.org; Wed, 25 Dec 2013 06:11:19 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:60207)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1VvmMv-0006fK-BY
	for grub-devel@gnu.org; Wed, 25 Dec 2013 06:11:18 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1VvmMr-00082n-Md
	for grub-devel@gnu.org; Wed, 25 Dec 2013 06:11:17 -0500
Received: from mail-wi0-x236.google.com ([2a00:1450:400c:c05::236]:48080)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1VvmMr-00082d-GC
	for grub-devel@gnu.org; Wed, 25 Dec 2013 06:11:13 -0500
Received: by mail-wi0-f182.google.com with SMTP id en1so7938986wid.3
	for <grub-devel@gnu.org>; Wed, 25 Dec 2013 03:11:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:date:message-id:subject:from:to:content-type;
	bh=90sEgZ8A1RBuOQKxCbO+tS/ZszNZiSl4SYvblwJx/iE=;
	b=yRMgJYogJzeELUfjUSREBchq+x1jDvBTs3wuHTq5U0zyvTaYKhDgIMhnqe4DHuiJ6S
	lBHGLsgOVfjzlTpksF9JGm/tPtWQVjjmupcAkuNnbLUXA/7RMDr3Kkb+WsPgZdpquqGp
	UyVixmEO/AVGrqTKp4j/D8+rQYNOIVC5XKfKxkFzB+WDTpnM94SlwJDqRbffau2jflzF
	NPIKg1g8+xrEHsT8hFZzwvMaT/+NQIeZ3RKy1O9m/A5M35hPZv8GhyepGTnZ2LTqpSrH
	tZ+ySkA1BqnTFNaxdWgCehsW+3AwZEMOCdeRwQkZAzjQKT+KtH/G0Gmqnbuapmf6JJsr
	LJWA==
MIME-Version: 1.0
X-Received: by 10.194.171.34 with SMTP id ar2mr237676wjc.81.1387969872710;
	Wed, 25 Dec 2013 03:11:12 -0800 (PST)
Received: by 10.216.237.133 with HTTP; Wed, 25 Dec 2013 03:11:12 -0800 (PST)
Date: Wed, 25 Dec 2013 15:11:12 +0400
Message-ID: <CAA91j0VpJmP-=NiMoH0gDbSTmpBr=_+S9hMDvBy-2WjwMJyUzA@mail.gmail.com>
Subject: grub tools and Windows UAC
From: Andrey Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c05::236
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
X-List-Received-Date: Wed, 25 Dec 2013 11:11:18 -0000

If UAC is enabled, running grub-install (and probably others too - did
not try) will request privilege elevation; but then process is
re-launched in separate window and disappears after it is finished.
This makes even reading help impossible.

May be grub should check for privilege elevation status and refuse to
run if it is not sufficient.

