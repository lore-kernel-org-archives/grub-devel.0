Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K3pmR-00008g-OQ
	for mharc-grub-devel@gnu.org; Wed, 04 Jun 2008 05:59:43 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K3pmM-00006b-4R
	for grub-devel@gnu.org; Wed, 04 Jun 2008 05:59:38 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K3pmJ-00005E-5Y
	for grub-devel@gnu.org; Wed, 04 Jun 2008 05:59:36 -0400
Received: from [199.232.76.173] (port=58387 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K3pmG-0008Vq-OP
	for grub-devel@gnu.org; Wed, 04 Jun 2008 05:59:33 -0400
Received: from rv-out-0708.google.com ([209.85.198.247]:33872)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1K3pmG-00065r-7d
	for grub-devel@gnu.org; Wed, 04 Jun 2008 05:59:32 -0400
Received: by rv-out-0708.google.com with SMTP id k29so39275rvb.6
	for <grub-devel@gnu.org>; Wed, 04 Jun 2008 02:59:31 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=x3YLOchMR6NYB+tZVbXWtAv5SVZr3tb3x7kkNhZyqlQ=;
	b=VIEr3NEwrkNiuLhmb+ylrQ72sbSgnAba/GidMgaVbxkU6/oKjx/j3cxuX6IQf5TqaD
	sxD95aLOKNK1tibuRiTpil8/Ik8+eLhyr3OrXBy4rKUdaEZ9FIj2+QbXwDz/PASVE2u6
	VeXVKgnHF7LpT0hQsnTT2HcwNYp/jr1JCvoZo=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=Tytgl1P+YdSczd2h8iwgj9hO4kDGrNSXBIn9kVvc72FuyFFfxnU3aswg17OHPopfL2
	YOdf106pl92kmWjxcEDhqIGg08AFEsO5op4XfAQnLwagSqP2y6+K/h92TylF9fMO9isS
	KjinbqxurJPuzdFX6L8nG2R5WeWvuClM5MITk=
Received: by 10.140.140.3 with SMTP id n3mr6491109rvd.299.1212573571239;
	Wed, 04 Jun 2008 02:59:31 -0700 (PDT)
Received: by 10.141.66.21 with HTTP; Wed, 4 Jun 2008 02:59:31 -0700 (PDT)
Message-ID: <ca0f59980806040259m68cdcd72g42c71bc5af4d6bc0@mail.gmail.com>
Date: Wed, 4 Jun 2008 17:59:31 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20080529094345.GA27809@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980805282252p1a2bbfd7w35c0a18f8a707de4@mail.gmail.com>
	<20080529094345.GA27809@thorin>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] x86_64 EFI support for grub2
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
X-List-Received-Date: Wed, 04 Jun 2008 09:59:39 -0000

Hi,

Ok, I can basically make everything else work, even chainloading OS X,
but it just don't boot Linux. Kernel and initrd loads properly, but it
hangs when boot. I start to wonder if this is the kernel's fault. I
apply the patches from mactel-linux.org, not working either. And elilo
also fails to load linux.

Anyone has success booting linux kernel using the new 64-bit Mac Intel EFI ?

-- 
Bean


