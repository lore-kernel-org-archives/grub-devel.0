Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PXCDu-0006sB-D9
	for mharc-grub-devel@gnu.org; Mon, 27 Dec 2010 07:30:46 -0500
Received: from [140.186.70.92] (port=50805 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PXCDr-0006rc-Nz
	for grub-devel@gnu.org; Mon, 27 Dec 2010 07:30:44 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <futur.andy@googlemail.com>) id 1PXCDp-0006IX-LS
	for grub-devel@gnu.org; Mon, 27 Dec 2010 07:30:43 -0500
Received: from mail-bw0-f41.google.com ([209.85.214.41]:62891)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <futur.andy@googlemail.com>) id 1PXCDp-0006IC-Cv
	for grub-devel@gnu.org; Mon, 27 Dec 2010 07:30:41 -0500
Received: by bwz16 with SMTP id 16so12300187bwz.0
	for <grub-devel@gnu.org>; Mon, 27 Dec 2010 04:30:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=googlemail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:cc:subject:references:in-reply-to
	:content-type:content-transfer-encoding;
	bh=QjzFRcb88cI7UIBPEjXgAtiobkT1qcO9RaGETHYAmuY=;
	b=Oz+bZC1KrkSIXM1c+ZXA8fxttz5VRF61nEYTzqSUDC7mB1vO/FmTBi/WaMjI4xfR1a
	shU9+2UbQBbNoZ75CQkaEZxFIMrUzxR5OAWGLT7nEESB4Ige979yOCH2EQKXn8UFP6jW
	gjly1SB4O58qtUt/VKBJsIAw/jgH9dtaU4uKo=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=googlemail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:cc:subject
	:references:in-reply-to:content-type:content-transfer-encoding;
	b=k6RJlwUflkuHjlZ8yI4W0d11PlnW3gPb/poDXRrQ6BBRILu1Xi+YcmJGOG6mOcr3gn
	qGqeE/5+iCYd/Zlx4cu3u1Jz8CQuCg8qw1IYjF0w9xDURnWgBz1pa6uStiX4MdobBzHn
	jJdXWoTwGtQxzt0LRlV3Hdq5YeDf0C+GSTASU=
Received: by 10.204.46.210 with SMTP id k18mr10022793bkf.159.1293453038667;
	Mon, 27 Dec 2010 04:30:38 -0800 (PST)
Received: from [192.168.178.55] (p5B0CCF2D.dip.t-dialin.net [91.12.207.45])
	by mx.google.com with ESMTPS id d27sm7531053bkw.2.2010.12.27.04.30.36
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Mon, 27 Dec 2010 04:30:37 -0800 (PST)
Message-ID: <4D1886EB.8060707@googlemail.com>
Date: Mon, 27 Dec 2010 13:30:35 +0100
From: Andreas Born <futur.andy@googlemail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.1.16) Gecko/20101209 Lightning/1.0b1 Thunderbird/3.0.11
MIME-Version: 1.0
To: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
References: <20100907234220.54cf8040@gmail.com>	<4C87AB87.2070508@googlemail.com>	<20100908154603.GN21862@riva.ucam.org>
	<4C87BA4D.4070807@googlemail.com> <4D1657E8.40202@gmail.com>
In-Reply-To: <4D1657E8.40202@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Cc: grub-devel@gnu.org
Subject: Re: GRUB2 fails when booting from CD
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 27 Dec 2010 12:30:44 -0000

Ok, here you go. I created the same iso image I referred to earlier in 
this thread with grub 1.98 and cdfailinf/cdfailwa patch applied.

cdfailinf (broken machine): 0 0 0
cdfailinf (working machine): 0 0 9f

cdfailwa brings up the menu on the broken machine and on another working 
machine, where I tested it too.

Hope that helps.

Regards,
Andreas


Am 25.12.2010 21:45, schrieb Vladimir 'φ-coder/phcoder' Serbinenko:
> On 09/08/2010 06:31 PM, Andreas Born wrote:
>    
>> Am 08.09.2010 17:46, schrieb Colin Watson:
>>      
>>> On Wed, Sep 08, 2010 at 05:28:07PM +0200, Andreas Born wrote:
>>>
>>>        
>>>>    - Starting Grub2 fails on my pretty new desktop (the only such report
>>>> as far as I'm concerned)
>>>>
>>>>          
>>> Fails how?
>>>
>>>        
>> After selecting to boot from cdrom in the bios it outputs the following:
>> Welcome to GRUB!
>>
>> error: hd111 cannot get C/H/S values.
>> Enetering rescue mode...
>> grub rescue>
>>
>> Then I'm at the rescue prompt.
>>
>>      
> Looks like your BIOS has problems with cd drive. I attach 2 patches. One
> to try to gather more info for better workaround and another one to
> basically ignore cdinfo altogether. Could you test them?
>    
>> The problem is reproducible with SalixLive or a minimal image I've
>> created for testing purpose, but so far only on that one machine of
>> mine. You can acquire the latter here:
>> http://gaia.homelinux.org/misc/grub-test.iso (4.3M)
>>
>> I've experimented a bit with ls on the rescue prompt here's the output:
>>      
>>> ls
>>>        
>> (hd0)
>>      
>>> ls (hd0)
>>>        
>> error: unknown filesystem
>>
>> If you need anything else, just let me know and I'll try to do my best
>> to help you.
>>
>> Regards,
>> Andreas
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> http://lists.gnu.org/mailman/listinfo/grub-devel
>>
>>      
>
>    


