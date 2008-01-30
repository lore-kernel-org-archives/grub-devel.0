Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JKDX6-0006jZ-3s
	for mharc-grub-devel@gnu.org; Wed, 30 Jan 2008 09:03:20 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JKDX5-0006j5-4p
	for grub-devel@gnu.org; Wed, 30 Jan 2008 09:03:19 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JKDX3-0006hi-Ei
	for grub-devel@gnu.org; Wed, 30 Jan 2008 09:03:18 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JKDX3-0006hf-80
	for grub-devel@gnu.org; Wed, 30 Jan 2008 09:03:17 -0500
Received: from mail.conntrust.com ([200.162.222.37] helo=srv001.conntrust.com)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <gilberto@sistemafenix.com.br>) id 1JKDX2-0005hq-FN
	for grub-devel@gnu.org; Wed, 30 Jan 2008 09:03:16 -0500
Received: (qmail 25196 invoked by uid 514); 30 Jan 2008 12:03:14 -0200
Received: from 127.0.0.1 by srv001.conntrust.com (envelope-from
	<gilberto@sistemafenix.com.br>,
	uid 512) with qmail-scanner-1.25-st-qms 
	(clamdscan: 0.91.2/5600. spamassassin: 3.2.3. perlscan: 1.25-st-qms. 
	Clear:RC:1(127.0.0.1):. 
	Processed in 0.076902 secs); 30 Jan 2008 14:03:14 -0000
X-Antivirus-MYDOMAIN-Mail-From: gilberto@sistemafenix.com.br via
	srv001.conntrust.com
X-Antivirus-MYDOMAIN: 1.25-st-qms (Clear:RC:1(127.0.0.1):. Processed in
	0.076902 secs Process 25189)
Received: from unknown (HELO webmail.sistemafenix.com.br)
	(gilberto@sistemafenix.com.br@127.0.0.1)
	by srv001.conntrust.com with SMTP; 30 Jan 2008 12:03:14 -0200
Received: from 201.21.145.69
	(SquirrelMail authenticated user gilberto@sistemafenix.com.br)
	by webmail.sistemafenix.com.br with HTTP;
	Wed, 30 Jan 2008 12:03:14 -0200 (BRST)
Message-ID: <61233.201.21.145.69.1201701794.squirrel@webmail.sistemafenix.com.br>
In-Reply-To: <20080130134631.GB15861@thorin>
References: <63863.201.21.145.69.1201632364.squirrel@webmail.sistemafenix.com.br>
	<20080129202910.GA17207@thorin>
	<61569.201.21.145.69.1201653198.squirrel@webmail.sistemafenix.com.br>
	<20080130134631.GB15861@thorin>
Date: Wed, 30 Jan 2008 12:03:14 -0200 (BRST)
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
X-List-Received-Date: Wed, 30 Jan 2008 14:03:19 -0000

Robert If I change to Grub2 Can you help me??
Where is the source recommended by you???

Gilberto
FeniX Linux


> On Tue, Jan 29, 2008 at 10:33:18PM -0200, gilberto@sistemafenix.com.br
> wrote:
>> Robert thank you, You are great person, because worry with problems of
>> the
>> others people. The best demonstration of the spirit GNU is this.
>>
>> I will try put this code, in source grub,
>>
>> > if (*((grub_uint8_t *) 0x000ffa17))
>> >   grub_env_set ("default", "1");
>> > else
>> >   grub_env_set ("default", "0");
>>
>> but the problem is where??? I thought put in stage2.c. What do you
>> think?
>
> That was for GRUB 2, which is the only version in development right now.
> For
> GRUB Legacy it'd be a bit more complicated I think.
>
> In init.c / grub_machine_init; you want to do that after heap has been
> initialized, so that grub_env_set() will have an effect.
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




