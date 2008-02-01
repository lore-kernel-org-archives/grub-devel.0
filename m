Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JKjYO-0007Zv-RV
	for mharc-grub-devel@gnu.org; Thu, 31 Jan 2008 19:14:48 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JKjYN-0007YG-6w
	for grub-devel@gnu.org; Thu, 31 Jan 2008 19:14:47 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JKjYM-0007XZ-Qb
	for grub-devel@gnu.org; Thu, 31 Jan 2008 19:14:46 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JKjYM-0007XE-B4
	for grub-devel@gnu.org; Thu, 31 Jan 2008 19:14:46 -0500
Received: from spamproxy.conntrust.com ([200.162.222.11]
	helo=srv001.conntrust.com)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <gilberto@sistemafenix.com.br>) id 1JKjYL-0002AT-VY
	for grub-devel@gnu.org; Thu, 31 Jan 2008 19:14:46 -0500
Received: (qmail 25257 invoked by uid 514); 31 Jan 2008 22:14:41 -0200
Received: from 127.0.0.1 by srv001.conntrust.com (envelope-from
	<gilberto@sistemafenix.com.br>,
	uid 512) with qmail-scanner-1.25-st-qms 
	(clamdscan: 0.91.2/5619. spamassassin: 3.2.3. perlscan: 1.25-st-qms. 
	Clear:RC:1(127.0.0.1):. 
	Processed in 0.074771 secs); 01 Feb 2008 00:14:41 -0000
X-Antivirus-MYDOMAIN-Mail-From: gilberto@sistemafenix.com.br via
	srv001.conntrust.com
X-Antivirus-MYDOMAIN: 1.25-st-qms (Clear:RC:1(127.0.0.1):. Processed in
	0.074771 secs Process 25250)
Received: from unknown (HELO webmail.sistemafenix.com.br)
	(gilberto@sistemafenix.com.br@127.0.0.1)
	by srv001.conntrust.com with SMTP; 31 Jan 2008 22:14:41 -0200
Received: from 201.21.145.69
	(SquirrelMail authenticated user gilberto@sistemafenix.com.br)
	by webmail.sistemafenix.com.br with HTTP;
	Thu, 31 Jan 2008 22:14:41 -0200 (BRST)
Message-ID: <59975.201.21.145.69.1201824881.squirrel@webmail.sistemafenix.com.br>
In-Reply-To: <63683.201.21.145.69.1201824323.squirrel@webmail.sistemafenix.com.br>
References: <61125.201.21.145.69.1201816431.squirrel@webmail.sistemafenix.com.br>
	<20080131221856.GA21803@thorin>
	<60851.201.21.145.69.1201819147.squirrel@webmail.sistemafenix.com.br>
	<20080131225429.GA23112@thorin>
	<63683.201.21.145.69.1201824323.squirrel@webmail.sistemafenix.com.br>
Date: Thu, 31 Jan 2008 22:14:41 -0200 (BRST)
From: gilberto@sistemafenix.com.br
To: "The development of GRUB 2" <grub-devel@gnu.org>
User-Agent: SquirrelMail/1.4.5
MIME-Version: 1.0
Content-Type: text/plain;charset=iso-8859-1
Content-Transfer-Encoding: 8bit
X-Priority: 3 (Normal)
Importance: Normal
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: Gilberto -Problem Grub2 compilation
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
X-List-Received-Date: Fri, 01 Feb 2008 00:14:47 -0000

People already can resolve the problem with compilatin. I only need
libncurses5-dev
Robert will send report to you. And I will make pay in your accont if this
will be correct!! It's serius!


Thanks again!!

Gilberto




> Hi, Robert I try make the compilation I installed some libs
> and the .config is ok!
> but there are some wrongs bellow:
>
> util/console.c: In function 'grub_ncurses_setcursor':
> util/console.c:256: warning: implicit declaration of function 'curs_set'
> util/console.c: In function 'grub_ncurses_init':
> util/console.c:268: warning: implicit declaration of function 'initscr'
> util/console.c:269: warning: implicit declaration of function 'raw'
> util/console.c:270: warning: implicit declaration of function 'noecho'
> util/console.c:271: warning: implicit declaration of function 'scrollok'
> util/console.c:271: error: 'stdscr' undeclared (first use in this
> function)
> util/console.c:271: error: 'TRUE' undeclared (first use in this function)
> util/console.c:273: warning: implicit declaration of function 'nonl'
> util/console.c:274: warning: implicit declaration of function 'intrflush'
> util/console.c:274: error: 'FALSE' undeclared (first use in this function)
> util/console.c:275: warning: implicit declaration of function 'keypad'
> util/console.c:276: warning: implicit declaration of function
> 'start_color'
> util/console.c: In function 'grub_ncurses_fini':
> util/console.c:284: warning: implicit declaration of function 'endwin'
> make: ** [grub_emu-util_console.o] Erro 1
>
> my system is FeniX based debian testing
>
> uhmm!! What is the problem??
>
> Thanks
> Gilberto
>
>
>
>
>
>
>
>
>
>
>
>
>
>
>
>
>> On Thu, Jan 31, 2008 at 08:39:07PM -0200, gilberto@sistemafenix.com.br
>> wrote:
>>> Could You this rotine in grub2 to me? It´s a bussiness proposal to
>>> you!
>>> If you can't make its. What is the better way?
>>
>> I think I told you before, but here it goes again:
>>
>> diff -ur grub2.old/kern/i386/pc/init.c grub2/kern/i386/pc/init.c
>> --- grub2.old/kern/i386/pc/init.c       2008-01-23 12:25:52.000000000
>> +0100
>> +++ grub2/kern/i386/pc/init.c   2008-01-31 23:53:03.000000000 +0100
>> @@ -229,6 +229,11 @@
>>        }
>>      else
>>        grub_mm_init_region ((void *) mem_regions[i].addr,
>> mem_regions[i].size);
>> +
>> +  if (*((grub_uint8_t *) 0x000ffa17))
>> +    grub_env_set ("default", "1");
>> +  else
>> +    grub_env_set ("default", "0");
>>
>>    if (! grub_os_area_addr)
>>      grub_fatal ("no upper memory");
>>
>> Then just add two menuentries, and grub will pick the default depending
>> on
>> the value in that memory position.
>>
>> Btw, if you don't mind me asking, what is this for?
>>
>> --
>> Robert Millan
>>
>> <GPLv2> I know my rights; I want my phone call!
>> <DRM> What use is a phone call… if you are unable to speak?
>> (as seen on /.)
>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> http://lists.gnu.org/mailman/listinfo/grub-devel
>>
>
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>




