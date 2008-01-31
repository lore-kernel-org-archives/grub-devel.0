Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JKhM6-0004DN-8u
	for mharc-grub-devel@gnu.org; Thu, 31 Jan 2008 16:53:58 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JKhM4-0004CT-Tj
	for grub-devel@gnu.org; Thu, 31 Jan 2008 16:53:56 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JKhM3-0004CA-FZ
	for grub-devel@gnu.org; Thu, 31 Jan 2008 16:53:56 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JKhM3-0004C7-9E
	for grub-devel@gnu.org; Thu, 31 Jan 2008 16:53:55 -0500
Received: from spamproxy.conntrust.com ([200.162.222.11]
	helo=srv001.conntrust.com)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <gilberto@sistemafenix.com.br>) id 1JKhM2-0002Jl-Ma
	for grub-devel@gnu.org; Thu, 31 Jan 2008 16:53:55 -0500
Received: (qmail 4855 invoked by uid 514); 31 Jan 2008 19:53:52 -0200
Received: from 127.0.0.1 by srv001.conntrust.com (envelope-from
	<gilberto@sistemafenix.com.br>,
	uid 512) with qmail-scanner-1.25-st-qms 
	(clamdscan: 0.91.2/5619. spamassassin: 3.2.3. perlscan: 1.25-st-qms. 
	Clear:RC:1(127.0.0.1):. 
	Processed in 0.660308 secs); 31 Jan 2008 21:53:52 -0000
X-Antivirus-MYDOMAIN-Mail-From: gilberto@sistemafenix.com.br via
	srv001.conntrust.com
X-Antivirus-MYDOMAIN: 1.25-st-qms (Clear:RC:1(127.0.0.1):. Processed in
	0.660308 secs Process 4848)
Received: from unknown (HELO webmail.sistemafenix.com.br)
	(gilberto@sistemafenix.com.br@127.0.0.1)
	by srv001.conntrust.com with SMTP; 31 Jan 2008 19:53:51 -0200
Received: from 201.21.145.69
	(SquirrelMail authenticated user gilberto@sistemafenix.com.br)
	by webmail.sistemafenix.com.br with HTTP;
	Thu, 31 Jan 2008 19:53:51 -0200 (BRST)
Message-ID: <61125.201.21.145.69.1201816431.squirrel@webmail.sistemafenix.com.br>
Date: Thu, 31 Jan 2008 19:53:51 -0200 (BRST)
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
Subject: who want money????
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
X-List-Received-Date: Thu, 31 Jan 2008 21:53:57 -0000

I will pay U$ 2500,00 to who resolve bellow!!
I will put money in your account!! But now, help me!!

I don't know the code of the GRUB I need instructions to find the things
there.My objective is simply I need take the value of the adreess memory
0x000ffa17 and make a verication with this value is 0x01 or not!! After
that I will load the menu.lst or menu2.lst, I need make only this, but
anybody answer my question. It's urgent. I necessary I will pay or not.
Depend of you!

Please don't me send things with this:
Here's your help:
http://catb.org/~esr/faqs/smart-questions.html#urgent
ohohoho!!!

This is smart question, Where I would make a question about grub??? Are
There better place of here???? With my mother is impossible!!!

Regards
Gilberto


> If, your list email didn't know help me! Who will know?????
> Again I have the problem bellow it' impossible anybody know about this.
> It's very simply to you. To me is very hard make this alone.
> I need only make the value of the adress in memory and verify is correct
> and load menu.lst ou menu2.lst.
>
> EIHMMMMMMMMMMM! Answer anything useful to me.
>
> I NEED HELP!!!
> I said if necessary will pay without injury to GNU.
>
> Gilberto
>
>
>
>> On Wed, Jan 30, 2008 at 12:10:44AM -0200, gilberto@sistemafenix.com.br
>> wrote:
>>> Hi, comunity of GNU Linux, Robert please see my idea about my problem:
>>> This file is builtins.c line 3974 more less. I add more commands.
>>> I set variable localiza to adress 0x000ffa17 , I am not sure but I
>>> think
>>> the function  grub_sprintf, read the menu.lst if it is true I made the
>>> condicional expression to verify the variable localiza, depend of the
>>> value if read menu.lst or menu2.lst this form I can load the linux gnu
>>> system or other system. Depended of the value of the variable localiza.
>>> It
>>> is correct???
>>>
>>>   localiza=0x000ffa17;
>>>   grub_printf ("Endereço de 0x000ffa17\"contem= %d\"... ", *localiza);
>>>   if ( *localiza == 0 )
>>>   grub_sprintf (config_filename, "%s%s", prefix, "/menu.lst");
>>>   else
>>>   grub_sprintf (config_filename, "%s%s", prefix, "/menuw.lst");
>>
>> Sorry I can't tell.  I don't see any obvious mistakes in this code, but
>> I'm
>> only familiar with GRUB 2.  Try switching to that.  It'll also make it
>> easier
>> to debug your problem (since you can poke at variables in rescue mode,
>> etc).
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




