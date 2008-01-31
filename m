Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JKjHN-0003ok-IA
	for mharc-grub-devel@gnu.org; Thu, 31 Jan 2008 18:57:13 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JKjHM-0003oN-DT
	for grub-devel@gnu.org; Thu, 31 Jan 2008 18:57:12 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JKjHJ-0003nS-0s
	for grub-devel@gnu.org; Thu, 31 Jan 2008 18:57:12 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JKjHI-0003nP-QR
	for grub-devel@gnu.org; Thu, 31 Jan 2008 18:57:08 -0500
Received: from spamproxy.conntrust.com ([200.162.222.11]
	helo=srv001.conntrust.com)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <gilberto@sistemafenix.com.br>) id 1JKjHI-00087x-7w
	for grub-devel@gnu.org; Thu, 31 Jan 2008 18:57:08 -0500
Received: (qmail 22785 invoked by uid 514); 31 Jan 2008 21:57:06 -0200
Received: from 127.0.0.1 by srv001.conntrust.com (envelope-from
	<gilberto@sistemafenix.com.br>,
	uid 512) with qmail-scanner-1.25-st-qms 
	(clamdscan: 0.91.2/5619. spamassassin: 3.2.3. perlscan: 1.25-st-qms. 
	Clear:RC:1(127.0.0.1):. 
	Processed in 0.610118 secs); 31 Jan 2008 23:57:06 -0000
X-Antivirus-MYDOMAIN-Mail-From: gilberto@sistemafenix.com.br via
	srv001.conntrust.com
X-Antivirus-MYDOMAIN: 1.25-st-qms (Clear:RC:1(127.0.0.1):. Processed in
	0.610118 secs Process 22778)
Received: from unknown (HELO webmail.sistemafenix.com.br)
	(gilberto@sistemafenix.com.br@127.0.0.1)
	by srv001.conntrust.com with SMTP; 31 Jan 2008 21:57:05 -0200
Received: from 201.21.145.69
	(SquirrelMail authenticated user gilberto@sistemafenix.com.br)
	by webmail.sistemafenix.com.br with HTTP;
	Thu, 31 Jan 2008 21:57:05 -0200 (BRST)
Message-ID: <59419.201.21.145.69.1201823825.squirrel@webmail.sistemafenix.com.br>
In-Reply-To: <20080131225429.GA23112@thorin>
References: <61125.201.21.145.69.1201816431.squirrel@webmail.sistemafenix.com.br>
	<20080131221856.GA21803@thorin>
	<60851.201.21.145.69.1201819147.squirrel@webmail.sistemafenix.com.br>
	<20080131225429.GA23112@thorin>
Date: Thu, 31 Jan 2008 21:57:05 -0200 (BRST)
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
Subject: Re: who want money????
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
X-List-Received-Date: Thu, 31 Jan 2008 23:57:12 -0000

Hi, thank you by reply my email. I made the download of the source with
grub2 and I will compile now with your suggests. If I understand this code
it's has the capabity of the load automatic the correct option in Grub2 I
will compile now!! Please wait !!! One few moments!!!

Gilberto


> On Thu, Jan 31, 2008 at 08:39:07PM -0200, gilberto@sistemafenix.com.br
> wrote:
>> Could You this rotine in grub2 to me? It´s a bussiness proposal to you!
>> If you can't make its. What is the better way?
>
> I think I told you before, but here it goes again:
>
> diff -ur grub2.old/kern/i386/pc/init.c grub2/kern/i386/pc/init.c
> --- grub2.old/kern/i386/pc/init.c       2008-01-23 12:25:52.000000000
> +0100
> +++ grub2/kern/i386/pc/init.c   2008-01-31 23:53:03.000000000 +0100
> @@ -229,6 +229,11 @@
>        }
>      else
>        grub_mm_init_region ((void *) mem_regions[i].addr,
> mem_regions[i].size);
> +
> +  if (*((grub_uint8_t *) 0x000ffa17))
> +    grub_env_set ("default", "1");
> +  else
> +    grub_env_set ("default", "0");
>
>    if (! grub_os_area_addr)
>      grub_fatal ("no upper memory");
>
> Then just add two menuentries, and grub will pick the default depending on
> the value in that memory position.
>
> Btw, if you don't mind me asking, what is this for?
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




