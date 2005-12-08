Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EkV23-0002YW-Ri
	for mharc-grub-devel@gnu.org; Thu, 08 Dec 2005 18:18:35 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EkV22-0002Wg-CN
	for grub-devel@gnu.org; Thu, 08 Dec 2005 18:18:34 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EkV20-0002V6-RH
	for grub-devel@gnu.org; Thu, 08 Dec 2005 18:18:34 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EkV20-0002Uv-Lv
	for grub-devel@gnu.org; Thu, 08 Dec 2005 18:18:32 -0500
Received: from [64.233.184.196] (helo=wproxy.gmail.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1EkV36-000650-LP
	for grub-devel@gnu.org; Thu, 08 Dec 2005 18:19:40 -0500
Received: by wproxy.gmail.com with SMTP id 67so1119489wri
	for <grub-devel@gnu.org>; Thu, 08 Dec 2005 15:18:12 -0800 (PST)
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=beta; d=gmail.com;
	h=received:mime-version:in-reply-to:references:x-gpgmail-state:content-type:message-id:content-transfer-encoding:from:subject:date:to:x-mailer;
	b=H9Ajt3CoJEE99YLlARVPnTQhOxDYsWwhhIPGDONmlohLWgztagirhtzuHf508aTcN0ZvczIJUYSaAi3NcnFLw6b3Qj7f1JEiKIHk6WsohiOAmSTpxtcAW0+6vEjrujSeIj87wDn6BIYtBBp8YHhHGJUeHEHpPm7iLLD7Kn04qPs=
Received: by 10.64.184.10 with SMTP id h10mr3383024qbf;
	Thu, 08 Dec 2005 15:18:11 -0800 (PST)
Received: from ?192.168.198.55? ( [69.219.51.131])
	by mx.gmail.com with ESMTP id o32sm682273qbe.2005.12.08.15.18.07;
	Thu, 08 Dec 2005 15:18:11 -0800 (PST)
Mime-Version: 1.0 (Apple Message framework v746.2)
In-Reply-To: <W7860112133186631134079310@webmail2>
References: <W7860112133186631134079310@webmail2>
X-Gpgmail-State: !signed
Content-Type: text/plain; charset=US-ASCII; delsp=yes; format=flowed
Message-Id: <8F60C715-2066-4823-B3E3-8A1FD6643432@gmail.com>
Content-Transfer-Encoding: 7bit
From: Andrei Warkentin <andrey.warkentin@gmail.com>
Date: Thu, 8 Dec 2005 17:18:00 -0600
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.746.2)
Subject: Re: GRUB2 Build on Mac OS X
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
X-List-Received-Date: Thu, 08 Dec 2005 23:18:34 -0000

Aside from compiling/linking issues, there is another thing to keep  
in mind should there ever be a port of bootable GRUB2 parts to OF/ 
Mach-O. OS X uses a different calling convention, so any assembly  
bits would have to be properly adjusted.

I still think the best solution here would be to compile the bootable  
parts with a crosscompiler as PowerPC ELF, while compiling the system  
utilities with the stock Apple GCC and native LD (and associate  
frameworks) as Mach-O. 


