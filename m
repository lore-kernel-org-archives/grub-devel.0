Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YvYK4-000780-L0
	for mharc-grub-devel@gnu.org; Thu, 21 May 2015 17:48:12 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:59559)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sebastian@pipping.org>) id 1YvYK2-00077W-4x
	for grub-devel@gnu.org; Thu, 21 May 2015 17:48:11 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <sebastian@pipping.org>) id 1YvYJy-0003rW-Gk
	for grub-devel@gnu.org; Thu, 21 May 2015 17:48:09 -0400
Received: from smtprelay03.ispgateway.de ([80.67.31.37]:50120)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sebastian@pipping.org>) id 1YvYJy-0003rS-Ag
	for grub-devel@gnu.org; Thu, 21 May 2015 17:48:06 -0400
Received: from [85.179.7.100] (helo=[192.168.1.2])
	by smtprelay03.ispgateway.de with esmtpsa
	(TLSv1.2:DHE-RSA-AES128-SHA:128) (Exim 4.84)
	(envelope-from <sebastian@pipping.org>) id 1YvYJQ-0000SS-Tp
	for grub-devel@gnu.org; Thu, 21 May 2015 23:47:32 +0200
Message-ID: <555E5295.7010504@pipping.org>
Date: Thu, 21 May 2015 23:48:05 +0200
From: Sebastian Pipping <sebastian@pipping.org>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:31.0) Gecko/20100101 Thunderbird/31.5.0
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: Future of installing GRUB to LVM volumes (and loop devices)
References: <5548F5AB.4080305@pipping.org>	<20150505203836.30e66cbc@opensuse.site>	<554A0948.9050301@pipping.org>	<20150506201645.492f1743@opensuse.site>	<5551D8CF.8080905@pipping.org>	<20150512144143.6f4713d0@opensuse.site>	<5555BC53.9030308@pipping.org>	<CAA91j0VWd5Jm2jbvHFWUS5TLoj4gXxb9NS-aK=F9rKVRimiTwg@mail.gmail.com>	<5555CD85.4050804@pipping.org>	<20150517111440.3d550ffd@opensuse.site>	<555E511C.6020202@pipping.org>
	<CAEaD8JNNB5=v8V3-UpVqOCy0a6CjmX8JLiZ6zurUkUuYjwrDQQ@mail.gmail.com>
In-Reply-To: <CAEaD8JNNB5=v8V3-UpVqOCy0a6CjmX8JLiZ6zurUkUuYjwrDQQ@mail.gmail.com>
Content-Type: text/plain; charset=windows-1252
Content-Transfer-Encoding: 8bit
X-Df-Sender: aGFydHdvcmtAYmluZXJhLmRl
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6.x
X-Received-From: 80.67.31.37
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 21 May 2015 21:48:11 -0000

There is not device map and there was no need for one previously.
I'm happy to add that to the ticket, give me a second.


On 21.05.2015 23:44, Vladimir 'phcoder' Serbinenko wrote:
> The bug as filed is invalid. This is WAI as you didn't supply device.map
> 
> Le 21 mai 2015 23:42, "Sebastian Pipping" <sebastian@pipping.org
> <mailto:sebastian@pipping.org>> a écrit :
> 
>     On 17.05.2015 10:14, Andrei Borzenkov wrote:
>     > Anyway, Sebastian, thanks for report; could you open bug report so
>     it is
>     > not lost?
> 
>     I opened a ticket at https://savannah.gnu.org/bugs/?45163 now.
> 
>     Best,
> 
> 
> 
>     Sebastian
> 
> 
>     _______________________________________________
>     Grub-devel mailing list
>     Grub-devel@gnu.org <mailto:Grub-devel@gnu.org>
>     https://lists.gnu.org/mailman/listinfo/grub-devel
> 
> 
> 
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
> 


