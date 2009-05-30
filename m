Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MAPlX-00082N-C5
	for mharc-grub-devel@gnu.org; Sat, 30 May 2009 10:42:31 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MAPlV-00080F-Pf
	for grub-devel@gnu.org; Sat, 30 May 2009 10:42:29 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MAPlR-0007v8-Aq
	for grub-devel@gnu.org; Sat, 30 May 2009 10:42:29 -0400
Received: from [199.232.76.173] (port=54555 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MAPlR-0007v3-8H
	for grub-devel@gnu.org; Sat, 30 May 2009 10:42:25 -0400
Received: from mail-bw0-f161.google.com ([209.85.218.161]:45811)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MAPlQ-0006Y3-Rk
	for grub-devel@gnu.org; Sat, 30 May 2009 10:42:25 -0400
Received: by bwz5 with SMTP id 5so7304347bwz.42
	for <grub-devel@gnu.org>; Sat, 30 May 2009 07:42:24 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type:content-transfer-encoding;
	bh=r2xXIsm+hqFS/pGA9HKJmzDx0yGtkgXuHEbbONOfeSo=;
	b=I1LLzCZ1V6ejdE6DEIpGMNZ3rSgjtyrLMNh+Qz3sfOZW+hvPcBt+lYIjHXcgiSiVPD
	3bawZ8rwq9zkW0BV0sEGw4rm0rgZOCNia8QEU53NfvtSx6lf1pj+ByTToIOita0rP/9X
	NT+xf2b5rtO0JGA4vW9r4l7j6t79rH8rnz+ew=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=dao+h0OqJKsDF1d7GnlAEg1E77tH+gea5L0gfUKUiLc1V6eyN9xZDltoyuJo2AjlGH
	LNuzocgH6vCDLKs0j7Yr+hiQ/idZH0bAkCBei5HypAyj50vOW4e6mF9qUGbNFLi3ryY2
	FrFzTJltk8z0IQxCC3HrkWYkVHZxLyqPE92ig=
MIME-Version: 1.0
Received: by 10.204.121.131 with SMTP id h3mr3564242bkr.172.1243694544014; 
	Sat, 30 May 2009 07:42:24 -0700 (PDT)
Date: Sat, 30 May 2009 16:42:23 +0200
Message-ID: <d7ead6de0905300742u610e0ef7jc0a0e28032e81bc5@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: [PATCH 3/18] start symbol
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
X-List-Received-Date: Sat, 30 May 2009 14:42:30 -0000

Start symbol are required in for .S which are compiled to .img to
satisfy the linker in Apple's toolchain (perhaps in other toolchains
too). It shouldn't increase the size of .img

-- 
Regards
Vladimir 'phcoder' Serbinenko


