Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JKOnX-0005et-Rx
	for mharc-grub-devel@gnu.org; Wed, 30 Jan 2008 21:05:03 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JKOnW-0005ed-Ox
	for grub-devel@gnu.org; Wed, 30 Jan 2008 21:05:02 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JKOnU-0005eI-67
	for grub-devel@gnu.org; Wed, 30 Jan 2008 21:05:02 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JKOnU-0005eF-0X
	for grub-devel@gnu.org; Wed, 30 Jan 2008 21:05:00 -0500
Received: from spamproxy.conntrust.com ([200.162.222.11]
	helo=srv001.conntrust.com)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <gilberto@sistemafenix.com.br>) id 1JKOnT-00013a-Au
	for grub-devel@gnu.org; Wed, 30 Jan 2008 21:04:59 -0500
Received: (qmail 7928 invoked by uid 514); 31 Jan 2008 00:04:38 -0200
Received: from 127.0.0.1 by srv001.conntrust.com (envelope-from
	<gilberto@sistemafenix.com.br>,
	uid 512) with qmail-scanner-1.25-st-qms 
	(clamdscan: 0.91.2/5619. spamassassin: 3.2.3. perlscan: 1.25-st-qms. 
	Clear:RC:1(127.0.0.1):. 
	Processed in 0.230907 secs); 31 Jan 2008 02:04:38 -0000
X-Antivirus-MYDOMAIN-Mail-From: gilberto@sistemafenix.com.br via
	srv001.conntrust.com
X-Antivirus-MYDOMAIN: 1.25-st-qms (Clear:RC:1(127.0.0.1):. Processed in
	0.230907 secs Process 7921)
Received: from unknown (HELO webmail.sistemafenix.com.br)
	(gilberto@sistemafenix.com.br@127.0.0.1)
	by srv001.conntrust.com with SMTP; 31 Jan 2008 00:04:37 -0200
Received: from 201.21.145.69
	(SquirrelMail authenticated user gilberto@sistemafenix.com.br)
	by webmail.sistemafenix.com.br with HTTP;
	Thu, 31 Jan 2008 00:04:37 -0200 (BRST)
Message-ID: <62243.201.21.145.69.1201745077.squirrel@webmail.sistemafenix.com.br>
Date: Thu, 31 Jan 2008 00:04:37 -0200 (BRST)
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
Subject: Re: Grub Change HELP***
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
X-List-Received-Date: Thu, 31 Jan 2008 02:05:03 -0000

Robert I tried read the value of the memory in grub, but didn't work very
well.
How I can get the value of the adress 0x000ffa17  and put its on pointer.
I am sorry but I need help.
How i make this?

I tried this code, but I have some errors, I define the variable but
didn't resolve, the people of the clevo notebook make the especial BIOS to
me,and I need get this value and make the logical comparation!!! Could you
help me? Don't me alone with this problem. I already said before, If
necessary I will pay, It's very important to my company resolve this
situation. My time is over now.

> > if (*((grub_uint8_t *) 0x000ffa17))
> >   grub_env_set ("default", "1");
> > else
> >   grub_env_set ("default", "0");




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




