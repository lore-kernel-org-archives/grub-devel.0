Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JK0tM-00053h-BE
	for mharc-grub-devel@gnu.org; Tue, 29 Jan 2008 19:33:28 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JK0tK-00053L-Np
	for grub-devel@gnu.org; Tue, 29 Jan 2008 19:33:26 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JK0tJ-00052v-8x
	for grub-devel@gnu.org; Tue, 29 Jan 2008 19:33:26 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JK0tJ-00052s-31
	for grub-devel@gnu.org; Tue, 29 Jan 2008 19:33:25 -0500
Received: from mail.conntrust.com ([200.162.222.37] helo=srv001.conntrust.com)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <gilberto@sistemafenix.com.br>) id 1JK0tI-0004LT-E1
	for grub-devel@gnu.org; Tue, 29 Jan 2008 19:33:24 -0500
Received: (qmail 23447 invoked by uid 514); 29 Jan 2008 22:33:20 -0200
Received: from 127.0.0.1 by srv001.conntrust.com (envelope-from
	<gilberto@sistemafenix.com.br>,
	uid 512) with qmail-scanner-1.25-st-qms 
	(clamdscan: 0.91.2/5590. spamassassin: 3.2.3. perlscan: 1.25-st-qms. 
	Clear:RC:1(127.0.0.1):. 
	Processed in 0.619431 secs); 30 Jan 2008 00:33:20 -0000
X-Antivirus-MYDOMAIN-Mail-From: gilberto@sistemafenix.com.br via
	srv001.conntrust.com
X-Antivirus-MYDOMAIN: 1.25-st-qms (Clear:RC:1(127.0.0.1):. Processed in
	0.619431 secs Process 23440)
Received: from unknown (HELO webmail.sistemafenix.com.br)
	(gilberto@sistemafenix.com.br@127.0.0.1)
	by srv001.conntrust.com with SMTP; 29 Jan 2008 22:33:18 -0200
Received: from 201.21.145.69
	(SquirrelMail authenticated user gilberto@sistemafenix.com.br)
	by webmail.sistemafenix.com.br with HTTP;
	Tue, 29 Jan 2008 22:33:18 -0200 (BRST)
Message-ID: <61569.201.21.145.69.1201653198.squirrel@webmail.sistemafenix.com.br>
In-Reply-To: <20080129202910.GA17207@thorin>
References: <63863.201.21.145.69.1201632364.squirrel@webmail.sistemafenix.com.br>
	<20080129202910.GA17207@thorin>
Date: Tue, 29 Jan 2008 22:33:18 -0200 (BRST)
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
Subject: Re: Grub Change HELP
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
X-List-Received-Date: Wed, 30 Jan 2008 00:33:27 -0000

Robert thank you, You are great person, because worry with problems of the
others people. The best demonstration of the spirit GNU is this.

I will try put this code, in source grub,

> if (*((grub_uint8_t *) 0x000ffa17))
>   grub_env_set ("default", "1");
> else
>   grub_env_set ("default", "0");

but the problem is where??? I thought put in stage2.c. What do you think?
other problem is I need change de file /boot/grub/menu.lst
Because my project is a especial notebook with GNU linux(hibernate), when
the user push the bottom1 the notebook will load the linux GNU e when the
user push the other bottom will load some other system.
How i can change the menu.lst insite the grub it's is possible?
I am desesperate, because I need finish this project in next 3 days.
Because this I said pay to this. If you prefere. I could make payment in
account of the  FSF. U$ 1.000,00


I am waiting to answer people of the GNU comunity.

Gilberto
FeniX Linux






> On Tue, Jan 29, 2008 at 04:46:04PM -0200, gilberto@sistemafenix.com.br
> wrote:
>>
>> Hi, People, my name is Gilberto I from Brazil, I am development of Linux
>> FeniX - www.sistemafenix.com.br
>> I need your help about grub.
>> I have a problem with grub source and I need your help urgently, I need
>> change the code of the grub I need modify the boot loader code(grub) to
>> check the  byte at memory location 0x000ffa17. If
>> this byte is 0x00, then go to the normal Windows booting, if this byte
>> is
>> 0x01, then
>> go to the Instant On booting.
>>
>> But I need help to make this. Please help me. If necessary I will pay.
>

> Try inserting something like this in the right place (e.g.
> grub_machine_init):
>
> if (*((grub_uint8_t *) 0x000ffa17))
>   grub_env_set ("default", "1");
> else
>   grub_env_set ("default", "0");
>
> --
> Robert Millan
>
> <GPLv2> I know my rights; I want my phone call!
> <DRM> What use is a phone call… if you are unable to speak?
> (as seen on /.)
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>




