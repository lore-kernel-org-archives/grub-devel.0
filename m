Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1L4nZD-0000mx-Qe
	for mharc-grub-devel@gnu.org; Mon, 24 Nov 2008 21:22:19 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1L4nZB-0000kI-Tg
	for grub-devel@gnu.org; Mon, 24 Nov 2008 21:22:17 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1L4nZA-0000jQ-Ic
	for grub-devel@gnu.org; Mon, 24 Nov 2008 21:22:17 -0500
Received: from [199.232.76.173] (port=34959 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1L4nZA-0000jN-Ca
	for grub-devel@gnu.org; Mon, 24 Nov 2008 21:22:16 -0500
Received: from fk-out-0910.google.com ([209.85.128.186]:39862)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <pxwpxw8@gmail.com>) id 1L4nZA-0006a3-Af
	for grub-devel@gnu.org; Mon, 24 Nov 2008 21:22:16 -0500
Received: by fk-out-0910.google.com with SMTP id 18so2744193fkq.10
	for <grub-devel@gnu.org>; Mon, 24 Nov 2008 18:22:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=sKjS60mX8yf5d7Lgf+0Xrx52hcHqnRlhcLmWeqJDGaA=;
	b=MDRYhahJTbzLbk3H9VyNPaHgE0FdNiDtYfp7EBPXxcUQf0kwqw+tA5xr1TJ9pTirtN
	DzhN1uLAa+hIFZ9aIXjaxn9ppnScUA3R9fIRVwq4/f2zc9t4y7xRrRy1CywkDw3wJWM7
	gQawNAzyBB/V3Y9cTFpgPncPhBrE3RxeCGPcc=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=mo4oGmqCWU8UprseaDtMu316pRZCiO6/PPL2WH0y8Rjgyrdpj6HEcCvQsabmgFE1+E
	0ieKRA4+3ZCav7WgUJ82GIJLlW23M4oq2zR9VGUqwLPXKLZnZyM4BzL3RAZv7E+khYAF
	7b1f84VgQQeLTkwbxBrWtQyrRBg0/2VxbPVJ0=
Received: by 10.181.60.13 with SMTP id n13mr1353258bkk.92.1227579734356;
	Mon, 24 Nov 2008 18:22:14 -0800 (PST)
Received: by 10.181.27.8 with HTTP; Mon, 24 Nov 2008 18:22:14 -0800 (PST)
Message-ID: <48f46e890811241822o5b1a352cva5cdc49fb9a0d09b@mail.gmail.com>
Date: Tue, 25 Nov 2008 13:22:14 +1100
From: "peter cros" <pxwpxw8@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <1227562245.28878.12.camel@dv>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <1227556704.7585.2.camel@manoel-laptop>
	<1227562245.28878.12.camel@dv>
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Compilation PowerPC64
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
X-List-Received-Date: Tue, 25 Nov 2008 02:22:18 -0000

 Also here on powerpc64 G5, after the recent change from
grub_available_iterate() to grub_machine_mmap_iterate().
...
kernel_elf-kern_ieee1275_init.o: In function `grub_claim_heap':
/home/pxw/src/grub2/build/../kern/ieee1275/init.c:182: undefined
reference to `grub_machine_mmap_iterate'
kernel_elf-symlist.o:(.data+0x38c): undefined reference to
`grub_machine_mmap_iterate'
collect2: ld returned 1 exit status
make: *** [kernel.elf] Error 1

There is a separate startup memory bug for G5 powerpc64 with
grub_available_iterate()/grub_machine_mmap_iterate() '#address-cells'
incorrect interpretation for Apple G5, causing grub_claim_heap to fail
and the [Welcome to Grub! out of memory], I want to recheck this and
explain if still present.

Peter Cros.


