Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1FXynP-0004VU-Q1
	for mharc-grub-devel@gnu.org; Mon, 24 Apr 2006 06:59:59 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1FXynN-0004Ti-K4
	for grub-devel@gnu.org; Mon, 24 Apr 2006 06:59:57 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1FXynK-0004S4-Pj
	for grub-devel@gnu.org; Mon, 24 Apr 2006 06:59:56 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1FXynK-0004Rv-HT
	for grub-devel@gnu.org; Mon, 24 Apr 2006 06:59:54 -0400
Received: from [193.144.10.29] (helo=relay2.udl.es)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA:32) (Exim 4.52) id 1FXypX-0006mS-Ky
	for grub-devel@gnu.org; Mon, 24 Apr 2006 07:02:12 -0400
Received: from jupiter.udl.net (jupiter.udl.net [172.16.2.2])
	by relay2.udl.es (8.13.6/8.13.4) with ESMTP id k3OAxX4a020072
	for <grub-devel@gnu.org>; Mon, 24 Apr 2006 12:59:43 +0200
Received: from [172.16.2.188] (eup35_08 [172.16.2.188])
	by jupiter.udl.net (8.11.7p1+Sun/8.11.6) with ESMTP id k3OAmOf11185
	for <grub-devel@gnu.org>; Mon, 24 Apr 2006 12:48:28 +0200 (MET DST)
Message-ID: <444CACFA.5020901@raulete.net>
Date: Mon, 24 Apr 2006 12:48:26 +0200
From: adrian15 <adrian15@raulete.net>
User-Agent: Mozilla Thunderbird 1.0.7 (Windows/20050923)
X-Accept-Language: en-us, en
MIME-Version: 1.0
To: grub-devel@gnu.org
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-Virus-Scanned: ClamAV 0.88/1423/Mon Apr 24 10:24:11 2006 on relay2.udl.es
X-Virus-Status: Clean
Subject: SOC - SGD based on grub2 - Menu and scripting status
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
X-List-Received-Date: Mon, 24 Apr 2006 10:59:57 -0000

I've reading the G'SOC document:

http://www.gnu.org/software/grub/grub-soc.html

and I've been tented to add a new proposal for grub2.

As you all should have guessed it would a Super Grub Disk ( 
http://adrian15.raulete.net/grub/ ) but not based on grub legacy but grub2.

	If I want the project to be feasible I need that the grub2 api relative 
to menues and scriptings is fixed. That means that the name of the 
commands and its behavior don't change since I begin the project to the 
end of it.

	So here are some questions that have arised...

1) Marco Gerards: Do you think that commands/functions/variables related 
to menues files are going to change a lot?
But I don't mean RIGHT NOW. I mean in the beginnings of SOC... which I 
don't know... let's see... 23th May. (in one month time).

	If these commands are available where should I get a list of them and 
their behaviour?

2) Do you like the Super Grub2 CD name... or should it be Grub2 CD or 
Grub CD and that's all? Grub Rescue CD perhaps?

3) What features would you like to see apart from the ones that are 
already implemented in Super Grub Disk ( 
http://adrian15.raulete.net/grub/tiki-index.php?page=En )?

4) What is the best way for dealing with languages and translations when 
developing?

5) I need to define "something" (In my grub legacy fork is a menu.lst) 
that lets me choose the harddisk-partition which I want to work on. Can 
I make it easily?

Can Grub2 api write me in an array or a similar the partitions that can 
read in a given hard disk? So that if there are 3 partitions they are 
saved into an array of size 3?

adrian15


