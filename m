Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K0ESt-0002jM-Fb
	for mharc-grub-devel@gnu.org; Sun, 25 May 2008 07:32:39 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K0ESr-0002ij-Mg
	for grub-devel@gnu.org; Sun, 25 May 2008 07:32:37 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K0ESq-0002hx-62
	for grub-devel@gnu.org; Sun, 25 May 2008 07:32:37 -0400
Received: from [199.232.76.173] (port=45988 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K0ESp-0002hr-Pf
	for grub-devel@gnu.org; Sun, 25 May 2008 07:32:35 -0400
Received: from ti-out-0910.google.com ([209.85.142.190]:31011)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1K0ESp-0008Fy-Ea
	for grub-devel@gnu.org; Sun, 25 May 2008 07:32:35 -0400
Received: by ti-out-0910.google.com with SMTP id u5so1946094tia.10
	for <grub-devel@gnu.org>; Sun, 25 May 2008 04:32:28 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:mime-version:content-type:content-transfer-encoding:content-disposition;
	bh=aLNcBmXGhPpC0an57N+0MJ+boIypUGHfWipXuNfBHMI=;
	b=QJnRienHBVv3CP9eQ6miMaNFoBv5Dl6/Pc2zf1lOwYqv6MSsKIqPpCmiUopFq1raVyKfB3b2GBahvnq9Eg5PALtZOWfoySPeSAbg4+kF1MgG9Fy/1afuHVjL4nWY3b1dbdrrSKGBm25XhlU/qoLPRFmlIRMWtKR6djHtvCf4JEU=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:mime-version:content-type:content-transfer-encoding:content-disposition;
	b=COVpRSoRPoAyt2avItZbEYVyvohT7F4+R2PmAkUSd7TizLm7SadLmXd+T35tLrGjzRaWUbHWHd16E8zUpIhmwjo9CUBI0Wk67gReaAYhbP3BzCfIUSGjbOdhHGTJM1tzl3QrRZWEE1U5lx28vMOEHtqdR6te/OZTSUhcsKMRsvk=
Received: by 10.110.43.18 with SMTP id q18mr215091tiq.57.1211715147964;
	Sun, 25 May 2008 04:32:27 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Sun, 25 May 2008 04:32:27 -0700 (PDT)
Message-ID: <ca0f59980805250432u2a98b224of9aa709fc0db6510@mail.gmail.com>
Date: Sun, 25 May 2008 19:32:27 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: x86_64 EFI support for grub2 ?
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
X-List-Received-Date: Sun, 25 May 2008 11:32:38 -0000

Hi,

I just wonder if anybody is working on x86_64 EFI support ? If none,
I'd like to add it soon, as it's essential for grub2 to work with
Apple's 64-bit Intel Mac.

BTW, I notice that grub-mkimage for efi convert elf to efi internally,
how about use the gnu-efi tool chain, this could make it more portable
between ia32 and x86_64.

-- 
Bean


