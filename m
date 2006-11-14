Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Gjq4B-0000BA-2S
	for mharc-grub-devel@gnu.org; Mon, 13 Nov 2006 23:38:35 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Gjq49-00007h-8o
	for grub-devel@gnu.org; Mon, 13 Nov 2006 23:38:33 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Gjq46-0008Uz-Jg
	for grub-devel@gnu.org; Mon, 13 Nov 2006 23:38:32 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Gjq46-0008Ug-7h
	for grub-devel@gnu.org; Mon, 13 Nov 2006 23:38:30 -0500
Received: from [207.69.195.71] (helo=pop-siberian.atl.sa.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1Gjq46-0005ga-8y
	for grub-devel@gnu.org; Mon, 13 Nov 2006 23:38:30 -0500
Received: from user-0vvdf2d.cable.mindspring.com ([63.246.188.77]
	helo=diesel.unsanctioned.org)
	by pop-siberian.atl.sa.earthlink.net with esmtp (Exim 3.36 #1)
	id 1Gjq45-0001s2-00
	for grub-devel@gnu.org; Mon, 13 Nov 2006 23:38:29 -0500
From: Hollis Blanchard <hollis@penguinppc.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <7e62748d0611012324k473c2882lb429593ef5b4e3f5@mail.gmail.com>
References: <7e62748d0611012324k473c2882lb429593ef5b4e3f5@mail.gmail.com>
Content-Type: text/plain
Date: Mon, 13 Nov 2006 22:38:28 -0600
Message-Id: <1163479108.30879.27.camel@diesel>
Mime-Version: 1.0
X-Mailer: Evolution 2.6.3 (2.6.3-1.fc5.5) 
Content-Transfer-Encoding: 7bit
Subject: Re: cygwin objcopy failure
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
X-List-Received-Date: Tue, 14 Nov 2006 04:38:33 -0000

On Thu, 2006-11-02 at 16:24 +0900, Brandon Sho wrote:
> 
> Is it possible that the configure script testing for absoluteness is
> wrong?
> Or that cygwin can not handle absolutes (which is nonsense since thats
> machine level). 

As it turns out, the "absolute" message is a red herring; I don't know
why it says that. The test is really, "for executables linked at 0x2000,
0x8000, and 0x7c00, does objcopy -O binary work?"

What is the objcopy error in your configure.log?

-Hollis



