Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MsAkj-0002dY-Es
	for mharc-grub-devel@gnu.org; Mon, 28 Sep 2009 03:34:33 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MsAkg-0002d9-TD
	for grub-devel@gnu.org; Mon, 28 Sep 2009 03:34:30 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MsAkc-0002cG-RM
	for grub-devel@gnu.org; Mon, 28 Sep 2009 03:34:30 -0400
Received: from [199.232.76.173] (port=48608 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MsAkc-0002c8-OA
	for grub-devel@gnu.org; Mon, 28 Sep 2009 03:34:26 -0400
Received: from mx20.gnu.org ([199.232.41.8]:3383)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <phcoder@gmail.com>) id 1MsAkc-0003mA-2s
	for grub-devel@gnu.org; Mon, 28 Sep 2009 03:34:26 -0400
Received: from mail-fx0-f205.google.com ([209.85.220.205])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MsAka-0006br-J3
	for grub-devel@gnu.org; Mon, 28 Sep 2009 03:34:24 -0400
Received: by fxm1 with SMTP id 1so3339429fxm.31
	for <grub-devel@gnu.org>; Mon, 28 Sep 2009 00:34:22 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:content-type:content-transfer-encoding;
	bh=XfXOdruXgVFXoVfEI5DTpKhqhGwe0JiLfCfVodM+m1s=;
	b=hJAfQ6yoJJkHFmTlRM9WxRESb0YpL3DIPBq5LMnUXmjSIqi17cx7qs94PqYBGFxAcx
	44ni+X2cEFbmMG67kpcIp/AhEkDRTxSAbglU7ccv05oGjZJGXxkjiHw0DaTtMXGPVEs/
	ZA87tWTWX4UYJvJLgxNqdGQtkPJPMRpPn7rCY=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type:content-transfer-encoding;
	b=QGFY2JTreWg4yyoeXw4zL7iR4Ufy6pR5wmA6y9aj59laJke5X5bdUF25BLDRuYBhx2
	xslsStlVMWfZRQntOs0Ph6vqqnesgC2R9/9eT2ikPNNo0HAI6xn3ULWBAZHOLeY4STs8
	ypB3/X4rwFAOuCXwaZR6xUwy2Tk7cmdAY2EBU=
Received: by 10.86.158.5 with SMTP id g5mr3103598fge.32.1254123262822;
	Mon, 28 Sep 2009 00:34:22 -0700 (PDT)
Received: from ?82.130.80.209? (hg-public-dock-209-dhcp.ethz.ch
	[82.130.80.209])
	by mx.google.com with ESMTPS id 3sm1623785fge.13.2009.09.28.00.34.20
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Mon, 28 Sep 2009 00:34:21 -0700 (PDT)
Message-ID: <4AC06572.3010509@gmail.com>
Date: Mon, 28 Sep 2009 09:27:46 +0200
From: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
User-Agent: Mozilla-Thunderbird 2.0.0.22 (X11/20090701)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <4abfef16.8353f10a.4973.5642SMTPIN_ADDED@mx.google.com>
	<4ABFF6D9.4030602@gmail.com>
In-Reply-To: <4ABFF6D9.4030602@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by mx20.gnu.org: GNU/Linux 2.6 (newer, 2)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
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
X-List-Received-Date: Mon, 28 Sep 2009 07:34:31 -0000

Dean Loros wrote:
> Thank You Felix!!! That was the information I lacked!!! Sorry all about the prior overly-general subject
>
> Information for Vladimir & Colin:
>
> Results of set:
>
> sh:grub> set
> ?=0
> color_highlight=magenta/black       *(custom colour to match grub image)*
> color_normal=red/black       *(same comment)*
> default=0
> gfxmode=640x480
> pager=
> prefix=(UUID=fc1446a5-94e9-40f8-9ebb-2442107fc13c)/boot/grub
> root=hd2,2
>
>   
With my patch (UUID=...) is eliminated. So someone of us three failed to
propagate the change
> I can verify that I am using Colin's PPA versions of grub2, grub-pc &
> grub-common.
> Time to menu is constant @ 3 1/2 minutes--there is a additional 30sec
> after the booting kernel is selected.
>
> Dean Loros
> autocrosser at ubuntuforums
>
>
>   
>>> I have looked as far as I can via Google to try to get into a terminal
>>> similar to how things were done in grub. There is little to no
>>> information available--I was very fluent in how to do things with
>>> grub--I am at a loss as to achieve this in grub2. 
>>>
>>>
>>> On 09/25/2009 12:36 PM, Dean Loros wrote:
>>>   
>>>       
>>   
>>     
>>>>> Hi Vladimir--
>>>>>
>>>>> I am unclear as to your meaning of "set"----I have defined /dev/sda in
>>>>> console as the grub install to MBR & my /boot is in /dev/sdc1. This is
>>>>> after I installed the .deb from Colin's PPA that included the patch.
>>>>> So I would think that I am using your patched grub2. Please correct me
>>>>> if I have not understood you.
>>>>>
>>>>> Cheers!!!
>>>>> Dean
>>>>>
>>>>> On Fri, Sep 25, 2009 at 7:21 AM, Vladimir 'phcoder' Serbinenko
>>>>> <phcoder@gmail.com <mailto:phcoder@gmail.com>> wrote:
>>>>>
>>>>>     Dean Loros wrote:
>>>>>     > I have installed the patched Grub2 that Colin has in his PPA &
>>>>>     done the
>>>>>     > normal updating that he requested including confirming that it is
>>>>>     > installed to my first drive. It is the only grub installed on my
>>>>>     system,
>>>>>     > so I feel very certain that I was using it during my timed run last
>>>>>     > evening. To re-confirm:
>>>>>     >
>>>>>     > dean@linux:~/Desktop$ sudo grub-install /dev/sda
>>>>>     > Installation finished. No error reported.
>>>>>     > This is the contents of the device map /boot/grub/device.map.
>>>>>     > Check if this is correct or not. If any of the lines is incorrect,
>>>>>     > fix it and re-run the script `grub-install'.
>>>>>     >
>>>>>     > (hd0)    /dev/sda
>>>>>     > (hd1)    /dev/sdb
>>>>>     > (hd2)    /dev/sdc
>>>>>     > (hd3)    /dev/sdd
>>>>>     > dean@linux:~/Desktop$ grub-install -v
>>>>>     > grub-install (GNU GRUB 1.97~beta3)
>>>>>     >
>>>>>     > Is there anything else you want me to check?
>>>>>     >
>>>>>     >
>>>>>     I already said: try "set" from grub console
>>>>>     > Cheers!!!
>>>>>     > Dean
>>>>>
>>>>>     
>>>>>           
>>>     
>>> Dean Loros
>>> autocrosser at ubuntuforums.org
>>> Performance by Design Ltd.
>>>
>>> -------------- next part --------------
>>> An HTML attachment was scrubbed...
>>> URL: http://lists.gnu.org/pipermail/grub-devel/attachments/20090927/e179025d/attachment.html
>>>
>>> ------------------------------
>>>
>>> Message: 2
>>> Date: Sun, 27 Sep 2009 16:56:51 +0200
>>> From: Felix Zielcke <fzielcke@z-51.de>
>>> Subject: Re: Current Grub2 & problem with /boot on different drive
>>> To: The development of GRUB 2 <grub-devel@gnu.org>
>>> Message-ID: <1254063411.2872.3.camel@fz.local>
>>> Content-Type: text/plain; charset="UTF-8"
>>>
>>> Am Sonntag, den 27.09.2009, 07:53 -0700 schrieb Dean Loros:
>>>   
>>>       
>>   
>>     
>>>>> I have looked as far as I can via Google to try to get into a terminal
>>>>> similar to how things were done in grub. There is little to no
>>>>> information available--I was very fluent in how to do things with
>>>>> grub--I am at a loss as to achieve this in grub2.  
>>>>>
>>>>>     
>>>>>           
>>>     
>>> Vladimir means to press `c' when the menu gets shown and to type `set'
>>> and then tell us the output.
>>>
>>>   
>>>       
>>   
>>     
>>>>> On 09/25/2009 12:36 PM, Dean Loros wrote: 
>>>>>     
>>>>>           
>>>     
>>>       
>>>>>>> Hi Vladimir--
>>>>>>>
>>>>>>> I am unclear as to your meaning of "set"----I have defined /dev/sda
>>>>>>> in console as the grub install to MBR & my /boot is in /dev/sdc1.
>>>>>>> This is after I installed the .deb from Colin's PPA that included
>>>>>>> the patch. So I would think that I am using your patched grub2.
>>>>>>> Please correct me if I have not understood you.
>>>>>>>
>>>>>>> Cheers!!!
>>>>>>> Dean
>>>>>>>
>>>>>>> On Fri, Sep 25, 2009 at 7:21 AM, Vladimir 'phcoder' Serbinenko
>>>>>>> <phcoder@gmail.com> wrote:
>>>>>>>         Dean Loros wrote:
>>>>>>>         > I have installed the patched Grub2 that Colin has in his
>>>>>>>         PPA & done the
>>>>>>>         > normal updating that he requested including confirming
>>>>>>>         that it is
>>>>>>>         > installed to my first drive. It is the only grub installed
>>>>>>>         on my system,
>>>>>>>         > so I feel very certain that I was using it during my timed
>>>>>>>         run last
>>>>>>>         > evening. To re-confirm:
>>>>>>>         >
>>>>>>>         > dean@linux:~/Desktop$ sudo grub-install /dev/sda
>>>>>>>         > Installation finished. No error reported.
>>>>>>>         > This is the contents of the device
>>>>>>>         map /boot/grub/device.map.
>>>>>>>         > Check if this is correct or not. If any of the lines is
>>>>>>>         incorrect,
>>>>>>>         > fix it and re-run the script `grub-install'.
>>>>>>>         >
>>>>>>>         > (hd0)    /dev/sda
>>>>>>>         > (hd1)    /dev/sdb
>>>>>>>         > (hd2)    /dev/sdc
>>>>>>>         > (hd3)    /dev/sdd
>>>>>>>         > dean@linux:~/Desktop$ grub-install -v
>>>>>>>         > grub-install (GNU GRUB 1.97~beta3)
>>>>>>>         >
>>>>>>>         > Is there anything else you want me to check?
>>>>>>>         >
>>>>>>>         >
>>>>>>>         
>>>>>>>         I already said: try "set" from grub console
>>>>>>>         > Cheers!!!
>>>>>>>         > Dean
>>>>>>>               
>>>>       
>>>>         
>
>
>   




