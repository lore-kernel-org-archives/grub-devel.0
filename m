Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KHEUX-0007is-GW
	for mharc-grub-devel@gnu.org; Fri, 11 Jul 2008 05:00:37 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KHEUW-0007if-7Y
	for grub-devel@gnu.org; Fri, 11 Jul 2008 05:00:36 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KHEUU-0007iS-PD
	for grub-devel@gnu.org; Fri, 11 Jul 2008 05:00:35 -0400
Received: from [199.232.76.173] (port=40567 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KHEUU-0007iO-LV
	for grub-devel@gnu.org; Fri, 11 Jul 2008 05:00:34 -0400
Received: from an-out-0708.google.com ([209.85.132.247]:39506)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <neojia@gmail.com>) id 1KHEUU-0000CH-Be
	for grub-devel@gnu.org; Fri, 11 Jul 2008 05:00:34 -0400
Received: by an-out-0708.google.com with SMTP id c38so688652ana.84
	for <grub-devel@gnu.org>; Fri, 11 Jul 2008 02:00:33 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:mime-version:content-type:content-transfer-encoding
	:content-disposition;
	bh=jQkX6B7czPeCH0BcioFaT8WOysQlSHom3Qwa20q+0/E=;
	b=LWJ0A8MvMUGusAzzyZ5iRziWgegQPpKyg4k4v96g/dv9hWdAFRUZD/bbJCiMBVwpRi
	RFI26MYxVLbHLyYwEx+W9tROeiFRyhAUppXZ0g16ALfhvO9Q6RbWe9pcxkr9qDpXbiUU
	qAiXGyB+F1BKD5e2khS6ys5O/8/Ec18dzJwlY=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:mime-version:content-type
	:content-transfer-encoding:content-disposition;
	b=VhpSa4CkGGaYc/HJFYtIo4mB/GIzSVyIFffdn0+TytxjkDz9i1I9BqIDT/AT8MGiit
	mdhUlEaY3FPqS7NjAaev+sEOBnqWHyQ1xn1OWBy5HCmUkZDhZIoXGD/cK6F8GgMViRoO
	XjYf6EzTt0zytLqOSpPWqCa2Yfymdhhy6patk=
Received: by 10.100.249.10 with SMTP id w10mr7917709anh.156.1215766832916;
	Fri, 11 Jul 2008 02:00:32 -0700 (PDT)
Received: by 10.101.71.4 with HTTP; Fri, 11 Jul 2008 02:00:32 -0700 (PDT)
Message-ID: <5d649bdb0807110200w6f9d291ax5be5b791ba1c736c@mail.gmail.com>
Date: Fri, 11 Jul 2008 02:00:32 -0700
From: "Neo Jia" <neojia@gmail.com>
To: grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Does grub2 support any PCI add-on card for serial port?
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
X-List-Received-Date: Fri, 11 Jul 2008 09:00:36 -0000

hi,

My motherboard doesn't have any onboard serial port, so I am wondering
if the Grub2 will support the PCI add-on card for serial port? I know
that Grub will only support ISA device.

Thanks,
Neo

-- 
I would remember that if researchers were not ambitious
probably today we haven't the technology we are using!


