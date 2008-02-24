Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JTFXZ-0004g5-QO
	for mharc-grub-devel@gnu.org; Sun, 24 Feb 2008 07:01:09 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JTFXY-0004fK-0e
	for grub-devel@gnu.org; Sun, 24 Feb 2008 07:01:08 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JTFXT-0004dL-B4
	for grub-devel@gnu.org; Sun, 24 Feb 2008 07:01:07 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JTFXT-0004dI-4r
	for grub-devel@gnu.org; Sun, 24 Feb 2008 07:01:03 -0500
Received: from rv-out-0910.google.com ([209.85.198.184])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <vegard.nossum@gmail.com>) id 1JTFXS-0000Yl-GC
	for grub-devel@gnu.org; Sun, 24 Feb 2008 07:01:02 -0500
Received: by rv-out-0910.google.com with SMTP id c27so1496062rvf.6
	for <grub-devel@gnu.org>; Sun, 24 Feb 2008 04:01:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:cc:mime-version:content-type:content-transfer-encoding:content-disposition;
	bh=wGjMB2jPd/R39MPB7v3ZSN9GgB6EgB1EivYndjehXck=;
	b=SW6vs/t7OItSixYUh7WvdblW4qll/mkSYJ1oaiVE9wOyWiw2xX23OPBdz1mmPy/gOxpFAzNb/80GIxWpcrhJNqw0CTT7+2+g3JlKUAHbV7zW8MNafM4DTWc7sK+DH0oufU6pHcdYhu20oe9EAkuuaXoixE8MiuJYYMILiPrI1ts=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:cc:mime-version:content-type:content-transfer-encoding:content-disposition;
	b=SIqGO/3ldXLOySHh2U0SNL5NHSK9c4WKpWDAbCEbg1FVmg4y5920+I2+RRQ5+P907fEnWY/qCDbriA+NJOH/V9zJhRIHBlSHIQn/Dt7A0uQfH0dKUZq+z+d1jk/UKydkCEuQKqOpLAY/xvvAIWOeV8buA5aEc861P85di9azFXo=
Received: by 10.140.177.15 with SMTP id z15mr1028483rve.70.1203854460597;
	Sun, 24 Feb 2008 04:01:00 -0800 (PST)
Received: by 10.140.178.6 with HTTP; Sun, 24 Feb 2008 04:01:00 -0800 (PST)
Message-ID: <19f34abd0802240401m29b95768tb0d69b8f1af6a1f9@mail.gmail.com>
Date: Sun, 24 Feb 2008 13:01:00 +0100
From: "Vegard Nossum" <vegard.nossum@gmail.com>
To: grub-devel@gnu.org, bug-grub@gnu.org
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Cc: Bryan Ford <baford@cs.utah.edu>
Subject: Multiboot Specification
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
X-List-Received-Date: Sun, 24 Feb 2008 12:01:08 -0000

Hello,

I have a question/comment regarding the Multiboot Specification. Since
loaders need to read/load an object file anyway, wouldn't it be more
appropriate to look for the multiboot header by looking up either a
symbol name or a section name, rather than searching for a magic
number within the first 8K bytes of the image?

This shouldn't be very difficult to implement for loaders, it would
make loading safer (more reliable), and it would remove an otherwise
artificial limitation. (It wouldn't have to be a requirement, but it
could be a supplement to the magic number solution.)

How would I proceed to suggest this change? :-)

Kind regards,
Vegard Nossum


PS: It wasn't entirely clear who is responsible for the specification.
If I hit the wrong address, please disregard this message :-)


