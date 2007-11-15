Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IslZF-00019f-DT
	for mharc-grub-devel@gnu.org; Thu, 15 Nov 2007 15:44:05 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IslZD-00017N-Pr
	for grub-devel@gnu.org; Thu, 15 Nov 2007 15:44:03 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IslZC-00014r-5M
	for grub-devel@gnu.org; Thu, 15 Nov 2007 15:44:03 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IslZC-00014a-02
	for grub-devel@gnu.org; Thu, 15 Nov 2007 15:44:02 -0500
Received: from bigbox.boeglin.org ([88.191.20.48])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <alex@boeglin.org>) id 1IslZ9-0004xJ-VY
	for grub-devel@gnu.org; Thu, 15 Nov 2007 15:44:00 -0500
Received: by bigbox.boeglin.org (Postfix, from userid 65534)
	id 0C79C9408A; Thu, 15 Nov 2007 21:43:53 +0100 (CET)
Received: from boeglin.org (localhost [127.0.0.1])
	by bigbox.boeglin.org (Postfix) with ESMTP id 9A4AE94078
	for <grub-devel@gnu.org>; Thu, 15 Nov 2007 21:43:52 +0100 (CET)
MIME-Version: 1.0
Date: Thu, 15 Nov 2007 21:43:52 +0100
From: Alexandre Boeglin <alex@boeglin.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <473C9753.8070307@gmail.com>
References: <473b2b28.1219360a.64b9.ffffcf33SMTPIN_ADDED@mx.google.com>
Message-Id: <20071115204352.9A4AE94078@bigbox.boeglin.org>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: HOWTO needed: how to add my own module to making list?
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
X-List-Received-Date: Thu, 15 Nov 2007 20:44:04 -0000

<94a0ccbc0711150955r1a38cfe8jd1f26ad904da729c@mail.gmail.com> <473C9753.8070307@gmail.com>
Message-ID: <131c13742423d7bdac4f2ce5b16d6e9d@boeglin.org>
X-Sender: alex@boeglin.org
User-Agent: RoundCube Webmail/0.1b
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit

On Thu, 15 Nov 2007 20:00:35 +0100, adrian15 <adrian15sgd@gmail.com> wrote:
> Oleg Strikov wrote:
> 
>> Thank you for your attention, but ive got ruby already :(
>> ruby --version
>> ruby 1.8.6 (2007-03-13 patchlevel 0) [i486-linux]
> 
> That's what I thought myself when I first programmed in grub2 and it was
> true but grub2 development tools did not use ruby.
> 
> If you type ruby does it says command not found or not ?
> 
> You might need to create a link name ruby to the ruby1.8 executable
> found probably at /bin folder.

Hi,

Actually I think that calling make should be enough tu rebuild the .mk
file. Else, you can just remove the .mk file and invoke make to have it
rebuilt from the .rmk file.

Alex



