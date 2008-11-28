Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1L639R-0008Gu-00
	for mharc-grub-devel@gnu.org; Fri, 28 Nov 2008 08:12:53 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1L639K-0008Gd-NU
	for grub-devel@gnu.org; Fri, 28 Nov 2008 08:12:47 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1L639J-0008GQ-C3
	for grub-devel@gnu.org; Fri, 28 Nov 2008 08:12:45 -0500
Received: from [199.232.76.173] (port=40166 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1L639I-0008GN-Su
	for grub-devel@gnu.org; Fri, 28 Nov 2008 08:12:45 -0500
Received: from fg-out-1718.google.com ([72.14.220.156]:54109)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <pxwpxw8@gmail.com>) id 1L639I-0003yD-EA
	for grub-devel@gnu.org; Fri, 28 Nov 2008 08:12:44 -0500
Received: by fg-out-1718.google.com with SMTP id l26so1003545fgb.30
	for <grub-devel@gnu.org>; Fri, 28 Nov 2008 05:12:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:mime-version:content-type:content-transfer-encoding
	:content-disposition;
	bh=KgzQWVHmMSkfV2+o63wA8qpVQQORfh+zLVdFFVELwKI=;
	b=PJrHT34zbtbt55qSwtKdSwupCr/jTyDug+WvScg61vSo0rR4+a6KwAKSYV/zOv361O
	6ABjiRgTONuT6YmGXtmyVCg9yl0oMORsBbP9gsE09hHfuQOKPF2nxqY2uMyrmOi2pJCv
	8NiH8ziWTynNusRQzIusLgyIDj4mIt4s/C/us=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:mime-version:content-type
	:content-transfer-encoding:content-disposition;
	b=mtpnni/vWp90D6CZUQiILVxcy29bM7Xl7pFXmC0yNda1wnMwvdoxdh0xinPeXgWBAu
	4WdlUBBcccf6qyqXoDG5VKAYfor+6PhMupnT9mgy5J2iEOIzp1Mu2WnmmHNZOfCJumGN
	twHLH/UG+rqJGpyrHo8nqBpfrECWqqMjrWCgI=
Received: by 10.181.10.10 with SMTP id n10mr2760283bki.72.1227877961084;
	Fri, 28 Nov 2008 05:12:41 -0800 (PST)
Received: by 10.181.27.8 with HTTP; Fri, 28 Nov 2008 05:12:40 -0800 (PST)
Message-ID: <48f46e890811280512h1dd25b0cicbc08bcacc549bd0@mail.gmail.com>
Date: Sat, 29 Nov 2008 00:12:40 +1100
From: "peter cros" <pxwpxw8@gmail.com>
To: grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: G5 powerpc64 undefined reference to `grub_machine_mmap_iterate'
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
X-List-Received-Date: Fri, 28 Nov 2008 13:12:47 -0000

After Revision 1924
        Harmonize ieee1275's grub_available_iterate() with the generic
        grub_machine_mmap_iterate()

Attempting to make Rev 1928, configuration ieee1275 on G5 powerpc64 I
am stuck with this error:

kernel_elf-kern_ieee1275_init.o: In function `grub_claim_heap':
/home/pxw/src/grub2/build/../kern/ieee1275/init.c:182: undefined
reference to `grub_machine_mmap_iterate'
kernel_elf-symlist.o:(.data+0x38c): undefined reference to
`grub_machine_mmap_iterate'
collect2: ld returned 1 exit status
make: *** [kernel.elf] Error 1

I cant find it, would appreciate help.


