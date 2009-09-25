Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MrBS8-0003SA-GS
	for mharc-grub-devel@gnu.org; Fri, 25 Sep 2009 10:07:16 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MrBS6-0003Qt-IH
	for grub-devel@gnu.org; Fri, 25 Sep 2009 10:07:14 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MrBS1-0003O6-Nq
	for grub-devel@gnu.org; Fri, 25 Sep 2009 10:07:14 -0400
Received: from [199.232.76.173] (port=60390 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MrBS1-0003Nx-Hm
	for grub-devel@gnu.org; Fri, 25 Sep 2009 10:07:09 -0400
Received: from mail-px0-f178.google.com ([209.85.216.178]:65208)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <ubuntu1user@gmail.com>) id 1MrBS0-0004Cq-UP
	for grub-devel@gnu.org; Fri, 25 Sep 2009 10:07:09 -0400
Received: by pxi8 with SMTP id 8so3331955pxi.27
	for <grub-devel@gnu.org>; Fri, 25 Sep 2009 07:07:08 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type:content-transfer-encoding;
	bh=uM/X5nDlcFnmqL9WLYGs0z/VeAq86pRnyIQR7TFytgo=;
	b=NCABjjT/3CxBexCKXPcjV4t+Mxm2IP5J0kJn6Ev3VL9IC+bGsldbkTOSeH+ZAFVe0q
	mPrwFF5vVXTKb4Ppu4a6J3mN9sZ48xfAtOpeqjE+1z2hoeaC0oZo/Cs4t5a9sOp59Sep
	fHqdsyeaZfv9n5YIjhs8tHLWUXDrRvdGWxqCw=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type
	:content-transfer-encoding;
	b=qDR0UcnJFzMcBJIrXDkLKpU9hJcuuYkNABJ2AwjrPdlErQIwlb452/dL+gTTU1wcxs
	LWRU0BLKA0Yq2u44lYrmMUxOj9vDzDiLTrsPZ3DDIn3GKFrtOt/Lsr1segn4aEqt+IOI
	88Z4FC1WkfkzB/TSoYihDNK9clROTRgO6BHEk=
Received: by 10.114.237.31 with SMTP id k31mr89821wah.217.1253887627911;
	Fri, 25 Sep 2009 07:07:07 -0700 (PDT)
Received: from ?192.168.1.101? (or-71-53-71-107.dhcp.embarqhsd.net
	[71.53.71.107])
	by mx.google.com with ESMTPS id 22sm1782077pxi.14.2009.09.25.07.07.06
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Fri, 25 Sep 2009 07:07:06 -0700 (PDT)
Message-ID: <4ABCCE88.5040507@gmail.com>
Date: Fri, 25 Sep 2009 07:07:04 -0700
From: Dean Loros <ubuntu1user@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux i686; en-US;
	rv:1.9.1.4pre) Gecko/20090924 Shredder/3.0pre
MIME-Version: 1.0
To: grub-devel@gnu.org, Colin Watson <cjwatson@ubuntu.com>, 
	Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
References: <4abc89a6.8153f10a.3583.7e59SMTPIN_ADDED@mx.google.com>
In-Reply-To: <4abc89a6.8153f10a.3583.7e59SMTPIN_ADDED@mx.google.com>
X-Enigmail-Version: 0.96a
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Cc: 
Subject: Re: Current Grub2 & problem with /boot on different drive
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
X-List-Received-Date: Fri, 25 Sep 2009 14:07:14 -0000

I have installed the patched Grub2 that Colin has in his PPA & done the
normal updating that he requested including confirming that it is
installed to my first drive. It is the only grub installed on my system,
so I feel very certain that I was using it during my timed run last
evening. To re-confirm:

dean@linux:~/Desktop$ sudo grub-install /dev/sda
Installation finished. No error reported.
This is the contents of the device map /boot/grub/device.map.
Check if this is correct or not. If any of the lines is incorrect,
fix it and re-run the script `grub-install'.

(hd0)    /dev/sda
(hd1)    /dev/sdb
(hd2)    /dev/sdc
(hd3)    /dev/sdd
dean@linux:~/Desktop$ grub-install -v
grub-install (GNU GRUB 1.97~beta3)

Is there anything else you want me to check?

Cheers!!!
Dean

> Message: 1
> Date: Fri, 25 Sep 2009 08:31:34 +0200
> From: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
> Subject: Re: Current Grub2 & problem with /boot on different drive
> To: Dean Loros <ubuntu1user@gmail.com>
> Cc: grub-devel@gnu.org, Colin Watson <cjwatson@ubuntu.com>
> Message-ID: <4ABC63C6.4060903@gmail.com>
> Content-Type: text/plain; charset=UTF-8
>
> Dean Loros wrote:
>   
>> Greetings Colin & Vladimir--
>> Tried the patched grub2--I've gone back to the 3 1/2 minutes to menu
>> with it--before it was 3 min 50 sec--so it is a slight
>> improvement--any other ideas?
>>
>>     
> Can you issue "set" from grub console. Are you sure you really use my
> version?
>   
>> Cheers!!!
>> Dean
>>     
>>> I am "pub-crawling" tonight--I will do that tonight after (if I am
>>> able ;)  )--if not, I will do it tomorrow evening (after 6pm
>>> Pacific)----Here's to it working much better--have a pint tonight for
>>> it working well.
>>>
>>> Cheers!!!
>>>
>>> Dean
>>>
>>> On Wed, Sep 23, 2009 at 10:51 AM, Colin Watson <cjwatson@ubuntu.com
>>> <mailto:cjwatson@ubuntu.com>> wrote:
>>> On Tue, Sep 22, 2009 at 07:11:44AM -0700, Dean Loros wrote:
>>>       
>>>> What do you think of Vladimir's WIP patch?  I'm "game" to give it a
>>>> whirl...I have not had time to really look thru all the changes, but
>>>> almost anything would be better than the current time to menu.
>>>>         
>>> Could you try upgrading grub-common and grub-pc from my PPA? They aren't
>>> there yet, but should be fairly soon.
>>>
>>>  https://launchpad.net/~cjwatson/+archive/ppa
>>> <https://launchpad.net/%7Ecjwatson/+archive/ppa>
>>>
>>> Make sure that you run 'sudo grub-install <your boot device>' after
>>> installation and before rebooting. (The package may manage to do this
>>> automatically, but it's best to make sure.)
>>>
>>> Thanks,
>>>
>>> --
>>> Colin Watson                                      
>>> [cjwatson@ubuntu.com <mailto:cjwatson@ubuntu.com>]
>>>       
>> -- 
>> Dean Loros
>> autocrosser at ubuntuforums.org
>> Performance by Design Ltd.
>>     
>
>
>
>   



