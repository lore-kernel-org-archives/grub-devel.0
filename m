Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JK2Pd-0000Ik-Vi
	for mharc-grub-devel@gnu.org; Tue, 29 Jan 2008 21:10:54 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JK2Pc-0000IV-Rm
	for grub-devel@gnu.org; Tue, 29 Jan 2008 21:10:52 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JK2Pb-0000IB-Bw
	for grub-devel@gnu.org; Tue, 29 Jan 2008 21:10:52 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JK2Pb-0000I8-5w
	for grub-devel@gnu.org; Tue, 29 Jan 2008 21:10:51 -0500
Received: from mail.conntrust.com ([200.162.222.37] helo=srv001.conntrust.com)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <gilberto@sistemafenix.com.br>) id 1JK2Pa-0004Nv-B0
	for grub-devel@gnu.org; Tue, 29 Jan 2008 21:10:51 -0500
Received: (qmail 9524 invoked by uid 514); 30 Jan 2008 00:10:47 -0200
Received: from 127.0.0.1 by srv001.conntrust.com (envelope-from
	<gilberto@sistemafenix.com.br>,
	uid 512) with qmail-scanner-1.25-st-qms 
	(clamdscan: 0.91.2/5600. spamassassin: 3.2.3. perlscan: 1.25-st-qms. 
	Clear:RC:1(127.0.0.1):. 
	Processed in 1.060485 secs); 30 Jan 2008 02:10:47 -0000
X-Antivirus-MYDOMAIN-Mail-From: gilberto@sistemafenix.com.br via
	srv001.conntrust.com
X-Antivirus-MYDOMAIN: 1.25-st-qms (Clear:RC:1(127.0.0.1):. Processed in
	1.060485 secs Process 9517)
Received: from unknown (HELO webmail.sistemafenix.com.br)
	(gilberto@sistemafenix.com.br@127.0.0.1)
	by srv001.conntrust.com with SMTP; 30 Jan 2008 00:10:44 -0200
Received: from 201.21.145.69
	(SquirrelMail authenticated user gilberto@sistemafenix.com.br)
	by webmail.sistemafenix.com.br with HTTP;
	Wed, 30 Jan 2008 00:10:44 -0200 (BRST)
Message-ID: <63853.201.21.145.69.1201659044.squirrel@webmail.sistemafenix.com.br>
In-Reply-To: <20080129202910.GA17207@thorin>
References: <63863.201.21.145.69.1201632364.squirrel@webmail.sistemafenix.com.br>
	<20080129202910.GA17207@thorin>
Date: Wed, 30 Jan 2008 00:10:44 -0200 (BRST)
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
X-List-Received-Date: Wed, 30 Jan 2008 02:10:53 -0000

Hi, comunity of GNU Linux, Robert please see my idea about my problem:
This file is builtins.c line 3974 more less. I add more commands.
I set variable localiza to adress 0x000ffa17 , I am not sure but I think
the function  grub_sprintf, read the menu.lst if it is true I made the
condicional expression to verify the variable localiza, depend of the
value if read menu.lst or menu2.lst this form I can load the linux gnu
system or other system. Depended of the value of the variable localiza. It
is correct???

  localiza=0x000ffa17;
  grub_printf ("Endereço de 0x000ffa17\"contem= %d\"... ", *localiza);
  if ( *localiza == 0 )
  grub_sprintf (config_filename, "%s%s", prefix, "/menu.lst");
  else
  grub_sprintf (config_filename, "%s%s", prefix, "/menuw.lst");

Regards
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
> <DRM> What use is a phone callâ€¦ if you are unable to speak?
> (as seen on /.)
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>




