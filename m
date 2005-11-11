Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EaeUQ-0000Db-Kv
	for mharc-grub-devel@gnu.org; Fri, 11 Nov 2005 14:23:10 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EaeUO-0000CV-UI
	for grub-devel@gnu.org; Fri, 11 Nov 2005 14:23:08 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EaeUN-0000BW-3D
	for grub-devel@gnu.org; Fri, 11 Nov 2005 14:23:08 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EaeUM-0000BS-UG
	for grub-devel@gnu.org; Fri, 11 Nov 2005 14:23:07 -0500
Received: from [70.85.101.37] (helo=lax.l-calh-stingco.net)
	by monty-python.gnu.org with esmtp
	(TLS-1.0:DHE_RSA_3DES_EDE_CBC_SHA:24) (Exim 4.34) id 1EaeUM-0004dJ-VY
	for grub-devel@gnu.org; Fri, 11 Nov 2005 14:23:07 -0500
Received: from h54.c17.b96.tor.eicat.ca ([66.96.17.54] helo=[192.168.0.105])
	by lax.l-calh-stingco.net with esmtpsa (TLSv1:RC4-SHA:128)
	(Exim 4.52) id 1EaeUK-0006DW-7C; Fri, 11 Nov 2005 13:23:04 -0600
In-Reply-To: <877jbf57vc.fsf@student.han.nl>
References: <E3085441-4E5C-46EC-A21C-6030862550E8@brucemaudesign.com>
	<877jbf57vc.fsf@student.han.nl>
Mime-Version: 1.0 (Apple Message framework v746.2)
Content-Type: text/plain; charset=US-ASCII; delsp=yes; format=flowed
Message-Id: <72215433-4FD4-4094-9BA2-5AFD7B322A6B@brucemaudesign.com>
Content-Transfer-Encoding: 7bit
From: Mark Guertin <guertin@brucemaudesign.com>
Date: Fri, 11 Nov 2005 14:23:01 -0500
To: Marco Gerards <metgerards@student.han.nl>
X-Mailer: Apple Mail (2.746.2)
X-AntiAbuse: This header was added to track abuse,
	please include it with any abuse report
X-AntiAbuse: Primary Hostname - lax.l-calh-stingco.net
X-AntiAbuse: Original Domain - gnu.org
X-AntiAbuse: Originator/Caller UID/GID - [0 0] / [47 12]
X-AntiAbuse: Sender Address Domain - brucemaudesign.com
X-Source: 
X-Source-Args: 
X-Source-Dir: 
Cc: The development of GRUB 2 <grub-devel@gnu.org>
Subject: Re: grub2 ppc test compile problem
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
X-List-Received-Date: Fri, 11 Nov 2005 19:23:09 -0000

here's the version information.  it doesn't make any sense to me  
either now that I have dug in it a little bit.  I've compiled quite a  
bit of other stuff without problem on this setup so not sure wtf is  
going on here.

gcc version 3.3.3 (Yellow Dog Linux 3.3.3-16.ydl.10)

Mark

On 11-Nov-05, at 1:58 PM, Marco Gerards wrote:

> Mark Guertin <guertin@brucemaudesign.com> writes:
>
>> Not sure if this is a grub or distro problem (is pre-release of YDL
>> 4.1).  I haven't had time to look at this closely yet, but told
>> Hollis I would post the info so here goes:
>
> I was not able to reproduce this problem.  Which gcc version do you  
> use?
>
>> <snip>
>> gcc -Inormal -I../normal -I. -Iinclude -I../include -Wall -W -
>> DGRUB_DATADIR=\"/usr/local/share/grub/powerpc-ieee1275\" -g -O2 -
>> DGRUB_UTIL=1  -c -o grub_emu-normal_lexer.o ../normal/lexer.c
>> ../normal/lexer.c: In function `grub_script_yylex':
>> ../normal/lexer.c:89: error: called object is not a function
>
> This makes no sense.  On that line no function is called.  It's just a
> check if a variable is 0 or not.  Same for the if statement below.
>
> --
> Marco



