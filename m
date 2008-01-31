Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JKgzP-0007DH-TQ
	for mharc-grub-devel@gnu.org; Thu, 31 Jan 2008 16:30:31 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JKgzN-0007Ba-RN
	for grub-devel@gnu.org; Thu, 31 Jan 2008 16:30:29 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JKgzL-00079G-9Y
	for grub-devel@gnu.org; Thu, 31 Jan 2008 16:30:29 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JKgzL-000797-2e
	for grub-devel@gnu.org; Thu, 31 Jan 2008 16:30:27 -0500
Received: from spamproxy.conntrust.com ([200.162.222.11]
	helo=srv001.conntrust.com)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <gilberto@sistemafenix.com.br>) id 1JKgzK-0006cb-Aq
	for grub-devel@gnu.org; Thu, 31 Jan 2008 16:30:26 -0500
Received: (qmail 928 invoked by uid 514); 31 Jan 2008 19:30:23 -0200
Received: from 127.0.0.1 by srv001.conntrust.com (envelope-from
	<gilberto@sistemafenix.com.br>,
	uid 512) with qmail-scanner-1.25-st-qms 
	(clamdscan: 0.91.2/5619. spamassassin: 3.2.3. perlscan: 1.25-st-qms. 
	Clear:RC:1(127.0.0.1):. 
	Processed in 0.249883 secs); 31 Jan 2008 21:30:23 -0000
X-Antivirus-MYDOMAIN-Mail-From: gilberto@sistemafenix.com.br via
	srv001.conntrust.com
X-Antivirus-MYDOMAIN: 1.25-st-qms (Clear:RC:1(127.0.0.1):. Processed in
	0.249883 secs Process 921)
Received: from unknown (HELO webmail.sistemafenix.com.br)
	(gilberto@sistemafenix.com.br@127.0.0.1)
	by srv001.conntrust.com with SMTP; 31 Jan 2008 19:30:21 -0200
Received: from 201.21.145.69
	(SquirrelMail authenticated user gilberto@sistemafenix.com.br)
	by webmail.sistemafenix.com.br with HTTP;
	Thu, 31 Jan 2008 19:30:21 -0200 (BRST)
Message-ID: <63189.201.21.145.69.1201815021.squirrel@webmail.sistemafenix.com.br>
In-Reply-To: <20080130135001.GC15861@thorin>
References: <63863.201.21.145.69.1201632364.squirrel@webmail.sistemafenix.com.br>
	<20080129202910.GA17207@thorin>
	<63853.201.21.145.69.1201659044.squirrel@webmail.sistemafenix.com.br>
	<20080130135001.GC15861@thorin>
Date: Thu, 31 Jan 2008 19:30:21 -0200 (BRST)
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
Subject: What do I make the receive HELP?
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
X-List-Received-Date: Thu, 31 Jan 2008 21:30:30 -0000

If, your list email didn't know help me! Who will know?????
Again I have the problem bellow it' impossible anybody know about this.
It's very simply to you. To me is very hard make this alone.
I need only make the value of the adress in memory and verify is correct
and load menu.lst ou menu2.lst.

EIHMMMMMMMMMMM! Answer anything useful to me.

I NEED HELP!!!
I said if necessary will pay without injury to GNU.

Gilberto



> On Wed, Jan 30, 2008 at 12:10:44AM -0200, gilberto@sistemafenix.com.br
> wrote:
>> Hi, comunity of GNU Linux, Robert please see my idea about my problem:
>> This file is builtins.c line 3974 more less. I add more commands.
>> I set variable localiza to adress 0x000ffa17 , I am not sure but I think
>> the function  grub_sprintf, read the menu.lst if it is true I made the
>> condicional expression to verify the variable localiza, depend of the
>> value if read menu.lst or menu2.lst this form I can load the linux gnu
>> system or other system. Depended of the value of the variable localiza.
>> It
>> is correct???
>>
>>   localiza=0x000ffa17;
>>   grub_printf ("Endereço de 0x000ffa17\"contem= %d\"... ", *localiza);
>>   if ( *localiza == 0 )
>>   grub_sprintf (config_filename, "%s%s", prefix, "/menu.lst");
>>   else
>>   grub_sprintf (config_filename, "%s%s", prefix, "/menuw.lst");
>
> Sorry I can't tell.  I don't see any obvious mistakes in this code, but
> I'm
> only familiar with GRUB 2.  Try switching to that.  It'll also make it
> easier
> to debug your problem (since you can poke at variables in rescue mode,
> etc).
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




