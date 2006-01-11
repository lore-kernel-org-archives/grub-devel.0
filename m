Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EwZjk-0006p2-2x
	for mharc-grub-devel@gnu.org; Wed, 11 Jan 2006 01:45:36 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EwZjY-0006mU-Uv
	for grub-devel@gnu.org; Wed, 11 Jan 2006 01:45:25 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EwZjU-0006l4-GR
	for grub-devel@gnu.org; Wed, 11 Jan 2006 01:45:22 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EwZjS-0006kY-0b
	for grub-devel@gnu.org; Wed, 11 Jan 2006 01:45:18 -0500
Received: from [206.190.37.42] (helo=web53609.mail.yahoo.com)
	by monty-python.gnu.org with smtp (Exim 4.34) id 1EwZm2-0007Jj-7R
	for grub-devel@gnu.org; Wed, 11 Jan 2006 01:47:58 -0500
Received: (qmail 79463 invoked by uid 60001); 11 Jan 2006 06:43:11 -0000
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=s1024; d=yahoo.com;
	h=Message-ID:Received:Date:From:Subject:To:MIME-Version:Content-Type:Content-Transfer-Encoding;
	b=Pud2mFjYzVQIKKNJMecKNbee0GbSdPaWOy85Yey1smd00HsciZVotmLx1jEXFAYyyTi0oPui1zf6gjmN6pJIPoWZxC7k4JNQ3CW+2wJN9BGMf4LJRC6D/LQk1qQmvfX+RW5S1KE9Sym1RLrnTRvp74bH2yD7ol8E/uocShkNeuY=
	; 
Message-ID: <20060111064311.79461.qmail@web53609.mail.yahoo.com>
Received: from [61.237.234.233] by web53609.mail.yahoo.com via HTTP;
	Tue, 10 Jan 2006 22:43:11 PST
Date: Tue, 10 Jan 2006 22:43:11 -0800 (PST)
From: paradox <algorist2000@yahoo.com>
To: grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Transfer-Encoding: 8bit
Subject: Some Ideas about booting security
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
X-List-Received-Date: Wed, 11 Jan 2006 06:45:28 -0000

Hello,everyone!

   I am a EE Dr. in trust computing.Our researching
group has modified the grub 0.95 stage 1.5 code to add
functions of Authentication and kernel and initrd's
integrity check (use md5 digest algorithm and an usb
security key),buy it is only a toy.

   I has some ideas on booting security, and want to
try them in grub2. here is a simple introduce:
  
    first, about trust chains in trust machine. a
trust computing machine should has a trust chains from
power on to the system envirment.in the trust chains,
MBR Data should be checked by trust machine, in the
MBR, grub should make a bios call, let trust bios
check the stage 2's data in the partition header. then
grub stage2 should check the integrity of the modules,
kernels, initrds, and config file. it is only for
business systems, but sb need it badly.

    second, about priviledge control of grub 2. we can
assume there has serveal people using a machine with
serveal system, i.e., developing system, testing
system, working system, and a windows system.perhaps
one will only be permitted to booting one or two
systems,for example, only system administrator can use
a cdrom to booting the system. we can add a login and
passwd check interface in the beginning of the stage
2, give the different user the different booting
selection.can we build a mod to do this?

    third , about Copyrights. I don't think GPL is the
best choice for opensources, but we still need it. in
my opinion,the best public license should give a
public standard, allowing everyone use it for everying
except new non_public standard. So I want split  my 
work to two part, one part is on GPL, make interfaces
with the protection of GPL, the other part is
independent and totally free. Is it a good idea?

   Last is a question: Is there anyone try to booting
grub2 on mips ?

   thanks.

__________________________________________________
Do You Yahoo!?
Tired of spam?  Yahoo! Mail has the best spam protection around 
http://mail.yahoo.com 


