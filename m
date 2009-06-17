Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MGx0r-0000gz-7J
	for mharc-grub-devel@gnu.org; Wed, 17 Jun 2009 11:25:21 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MGx0o-0000gP-Q7
	for grub-devel@gnu.org; Wed, 17 Jun 2009 11:25:18 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MGx0k-0000eN-4f
	for grub-devel@gnu.org; Wed, 17 Jun 2009 11:25:18 -0400
Received: from [199.232.76.173] (port=37158 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MGx0k-0000eF-1a
	for grub-devel@gnu.org; Wed, 17 Jun 2009 11:25:14 -0400
Received: from treacle.ucs.ed.ac.uk ([129.215.16.102]:62603)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <James.Jarvis@ed.ac.uk>) id 1MGx0j-0002yx-Ik
	for grub-devel@gnu.org; Wed, 17 Jun 2009 11:25:13 -0400
Received: from lmtp1.ucs.ed.ac.uk (lmtp1.ucs.ed.ac.uk [129.215.149.64])
	by treacle.ucs.ed.ac.uk (8.13.8/8.13.4) with ESMTP id n5HFOd01004269
	for <grub-devel@gnu.org>; Wed, 17 Jun 2009 16:24:44 +0100 (BST)
Received: from emperor.ucs.ed.ac.uk (emperor.ucs.ed.ac.uk [194.81.249.143])
	by lmtp1.ucs.ed.ac.uk (8.13.8/8.13.7) with ESMTP id n5HFOdm0012215
	for <grub-devel@gnu.org>; Wed, 17 Jun 2009 16:24:39 +0100 (BST)
Message-ID: <4A390AB7.5070609@ed.ac.uk>
Date: Wed, 17 Jun 2009 16:24:39 +0100
From: James Jarvis <James.Jarvis@ed.ac.uk>
User-Agent: Thunderbird 2.0.0.19 (X11/20090107)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <4A2CF763.50105@ed.ac.uk>	<d7ead6de0906080442l4ab463ebr1f38275892bda4d7@mail.gmail.com>	<4A2D14A7.4040405@ed.ac.uk>	<48f46e890906082047j51afd316gf2bd1566c45875f8@mail.gmail.com>	<4A2E751F.5090905@ed.ac.uk>	<d7ead6de0906090801l60bdce24sc113eb0d9af08c42@mail.gmail.com>	<4A37A79C.4020106@ed.ac.uk>
	<d7ead6de0906160934r6172026t532b9f1cbcb4643a@mail.gmail.com>
In-Reply-To: <d7ead6de0906160934r6172026t532b9f1cbcb4643a@mail.gmail.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-Edinburgh-Scanned: at treacle.ucs.ed.ac.uk
	with MIMEDefang 2.60, Sophie, Sophos Anti-Virus, Clam AntiVirus
X-Scanned-By: MIMEDefang 2.60 on 129.215.16.102
X-Scanned-By: MIMEDefang 2.52 on 129.215.149.64
Content-Disposition: inline
X-detected-operating-system: by monty-python.gnu.org: Solaris 10 (beta)
Subject: Re: echo and hello bug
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
X-List-Received-Date: Wed, 17 Jun 2009 15:25:18 -0000

Vladimir 'phcoder' Serbinenko wrote:
>
>
> On Tue, Jun 16, 2009 at 4:09 PM, James Jarvis <James.Jarvis@ed.ac.uk 
> <mailto:James.Jarvis@ed.ac.uk>> wrote:
>
>     Vladimir 'phcoder' Serbinenko wrote:
>
>             tried this module list in grub-mkimage on 2282 but it hung!
>                
>
>         I think you have a problem with you building system. If you
>         want ping
>         me (phcoder) on IRC and I'll compile for you
>          
>
>     Shamed me into looking deeper! I discover that by listing hello
>     and echo first in the grub-mkimage command they both work as
>     expected. Not sure why this occurs - is there a file detailing
>     module dependencies one can look at?
>
> You have probably hit a memory access bug in a secondary module. Post 
> the list of modules you integrate and try removing some of these modules
It appears that if the "echo" and "hello" modules are in the efi image 
before the "kernel" module they work but if after they don't.

Moving "kernel" to the end means that "echo" "hello" and "ls" work 
correctly. I need kernel so I just need to remember to put it as the 
last module. Presumably I am not the first to come across this problem 
but it was not one that came up easily in searches. I'll add to the bug 
report.

James


-- 
The University of Edinburgh is a charitable body, registered in
Scotland, with registration number SC005336.



