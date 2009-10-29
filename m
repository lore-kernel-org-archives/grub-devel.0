Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N3Y6y-0000Az-M8
	for mharc-grub-devel@gnu.org; Thu, 29 Oct 2009 12:44:32 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N3Y6w-0000A6-VN
	for grub-devel@gnu.org; Thu, 29 Oct 2009 12:44:31 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N3Y6s-00006k-DF
	for grub-devel@gnu.org; Thu, 29 Oct 2009 12:44:30 -0400
Received: from [199.232.76.173] (port=47417 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N3Y6r-00006W-Ul
	for grub-devel@gnu.org; Thu, 29 Oct 2009 12:44:25 -0400
Received: from mail-bw0-f215.google.com ([209.85.218.215]:59335)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bakshi12@gmail.com>) id 1N3Y6r-0004eX-Hc
	for grub-devel@gnu.org; Thu, 29 Oct 2009 12:44:25 -0400
Received: by bwz7 with SMTP id 7so2556502bwz.26
	for <grub-devel@gnu.org>; Thu, 29 Oct 2009 09:44:24 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:date:from:to:subject
	:message-id:x-mailer:mime-version:content-type
	:content-transfer-encoding;
	bh=YSCwAFzv+o3aGTxnATOJKDo9cqdOlTAzRjxdtRfY4k0=;
	b=F+pQj7TiqYHg/lCBj9/80nkkDXxwCuA1SjwOIDkUm1H7bNRenh6Yn/JYDKOCs3NPfp
	EGwmiVxdZE8vWl2M0YrupMJggeVb/pR8Rf8ex2f+cav29/7qP+n9pQf53l66LHU3f/8R
	AyMkHxDxmRj5vFk5c0xWogv1S4d+NJHiG3K2I=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=date:from:to:subject:message-id:x-mailer:mime-version:content-type
	:content-transfer-encoding;
	b=AmmO6gF6Dat8/1FBtDUUVleAAkAegoEg3SUAw7ED2QJhB+UnxuNybMEkw0zNOrzRB9
	ywTLTnKyV1Dzwkg3tZb+YYzHlax5gJjLEpIcqE2Nt/lOWxhesnwe5iXi0lMKwtU5J9Op
	HBlxpzghS87RRGPXNKbVeYD9U/6992j8jkWMI=
Received: by 10.204.24.69 with SMTP id u5mr224782bkb.1.1256834664568;
	Thu, 29 Oct 2009 09:44:24 -0700 (PDT)
Received: from shiva.selfip.org ([115.187.54.124])
	by mx.google.com with ESMTPS id 28sm4435180fkx.31.2009.10.29.09.44.21
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Thu, 29 Oct 2009 09:44:23 -0700 (PDT)
Date: Thu, 29 Oct 2009 22:06:44 +0530
From: "J. Bakshi" <bakshi12@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20091029220644.61b50690@shiva.selfip.org>
X-Mailer: Claws Mail 3.7.3 (GTK+ 2.18.2; i486-pc-linux-gnu)
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: one more success, dban is boot-able by grub2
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
X-List-Received-Date: Thu, 29 Oct 2009 16:44:31 -0000

Hello list,

I also get success to boot dban ima image ( hdd eraser )

menuentry dban {

linux16  /memdisk
initrd18 /dban_ima_image
}

Cheers.




