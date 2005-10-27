Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EVAEE-0006z5-Dy
	for mharc-grub-devel@gnu.org; Thu, 27 Oct 2005 12:03:46 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EVAEB-0006yA-Al
	for grub-devel@gnu.org; Thu, 27 Oct 2005 12:03:43 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EVAE8-0006wp-Q9
	for grub-devel@gnu.org; Thu, 27 Oct 2005 12:03:42 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EVAE8-0006wh-Jv
	for grub-devel@gnu.org; Thu, 27 Oct 2005 12:03:40 -0400
Received: from [206.190.49.39] (helo=web53009.mail.yahoo.com)
	by monty-python.gnu.org with smtp (Exim 4.34) id 1EVAE8-00061q-8k
	for grub-devel@gnu.org; Thu, 27 Oct 2005 12:03:40 -0400
Received: (qmail 80820 invoked by uid 60001); 27 Oct 2005 16:03:39 -0000
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=s1024; d=yahoo.com;
	h=Message-ID:Received:Date:From:Reply-To:Subject:To:In-Reply-To:MIME-Version:Content-Type:Content-Transfer-Encoding;
	b=AWoVkgqsRY9usTIMO0rVTvrwujFACnqHPZ5b/rtb3UVgMGPVZdq21W4eNP9yLs42UyKWMKlna3p3zlMFS1/38eM7CsoUTVq4M68fFRKbI4lU6o8LW2Nc1jGxm4APvK3OS9aWjuPVmlAQNdK9Y+rxtSyjSAmBbST3F/RkOcJCHvk=
	; 
Message-ID: <20051027160339.80818.qmail@web53009.mail.yahoo.com>
Received: from [85.250.171.115] by web53009.mail.yahoo.com via HTTP;
	Thu, 27 Oct 2005 09:03:39 PDT
Date: Thu, 27 Oct 2005 09:03:39 -0700 (PDT)
From: E Leibovich <leiboviche@yahoo.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <20051027125756.GA21214@drak.ucw.cz>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Transfer-Encoding: 8bit
Subject: Re: Automatic backup with grub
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
X-List-Received-Date: Thu, 27 Oct 2005 16:03:44 -0000

As I'm planning to use it as a recovery console I
prefer loading linux won't be dependable of loading
windows, but that it'll be loaded on its on each week
or each 10 boots. It seems to me that grub requires a
very small patch in order to make partitionX loaded 10
times and then to go back to default - am I correct?

--- Tomas 'Ebik' Ebenlendr <ebik@drak.ucw.cz> wrote:

> 
> You can use grub-set-default command (shipped with
> grub legacy), which
> should be easily ported for windows (if your boot
> partition is readable by win).
> (It is shell script.).
> 
>
http://www.gnu.org/software/grub/manual/grub.html#Invoking-grub_002dset_002ddefault
> 
> Then you can do all the logic in windows (You will
> then have more
> control over this...).
> 
> I don't know if different EOL characters matter
> here, but you can probably
> use some clever script that does not "\r\n" instead
> of "\n".
> 
> 
> 
> -- 
>                                  Tomas 'ebi'
> Ebenlendr
>                                  http://get.to/ebik
>                                  
> 
> 
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
> 



		
__________________________________ 
Yahoo! FareChase: Search multiple travel sites in one click.
http://farechase.yahoo.com


