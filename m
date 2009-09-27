Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Ms3Hh-0002v1-Ji
	for mharc-grub-devel@gnu.org; Sun, 27 Sep 2009 19:36:05 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Ms3He-0002u3-2G
	for grub-devel@gnu.org; Sun, 27 Sep 2009 19:36:02 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Ms3HW-0002rc-SR
	for grub-devel@gnu.org; Sun, 27 Sep 2009 19:35:59 -0400
Received: from [199.232.76.173] (port=56000 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Ms3HW-0002rV-M1
	for grub-devel@gnu.org; Sun, 27 Sep 2009 19:35:54 -0400
Received: from mail-px0-f202.google.com ([209.85.216.202]:50596)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <ubuntu1user@gmail.com>) id 1Ms3HW-0002om-7t
	for grub-devel@gnu.org; Sun, 27 Sep 2009 19:35:54 -0400
Received: by pxi40 with SMTP id 40so4966992pxi.24
	for <grub-devel@gnu.org>; Sun, 27 Sep 2009 16:35:53 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type:content-transfer-encoding;
	bh=RGc/VcAMVZmUtuLajpcmcAjplt+N6qRQbL76q3h0xfQ=;
	b=cTdwbKiuWskZUa4HIpH+I+t7NRrJ4eHOSgzhtX/gvO+M+ls/yvlX7k8mUoFsfPBMv7
	IWsGYju07Tnhy/cazCv1KkfUTF3qOs5SCNRhN5pqM7JpMeR/jym7uzR/x8zzHDRe2KP/
	Hc9AjDr3E6GcYZZ4VoftYSU3Y+NvQtaTU34QY=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type
	:content-transfer-encoding;
	b=CudcSZ0wGf2sYJ2YDSy6t8dIW5y7Qcayt7BPsjUc0n6/t99jjTDalsLKSiJ/s9e1QC
	FOSgVjIRQ+z+pIE4GOFmTnutdpeUVJ6DJcbtAyWwN/qGBIZzS6EodiiTY/8XRAqSob+y
	A1/e9n5b3vpX/2cCOokq3z2HfyZ4+VM8z0ZO4=
Received: by 10.115.37.37 with SMTP id p37mr4622877waj.11.1254094553376;
	Sun, 27 Sep 2009 16:35:53 -0700 (PDT)
Received: from ?192.168.1.101? (or-71-53-71-107.dhcp.embarqhsd.net
	[71.53.71.107])
	by mx.google.com with ESMTPS id 20sm2013505pzk.5.2009.09.27.16.35.51
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Sun, 27 Sep 2009 16:35:52 -0700 (PDT)
Message-ID: <4ABFF6D9.4030602@gmail.com>
Date: Sun, 27 Sep 2009 16:35:53 -0700
From: Dean Loros <ubuntu1user@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux i686; en-US;
	rv:1.9.1.4pre) Gecko/20090927 Shredder/3.0pre
MIME-Version: 1.0
To: grub-devel@gnu.org
References: <4abfef16.8353f10a.4973.5642SMTPIN_ADDED@mx.google.com>
In-Reply-To: <4abfef16.8353f10a.4973.5642SMTPIN_ADDED@mx.google.com>
X-Enigmail-Version: 0.96a
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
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
X-List-Received-Date: Sun, 27 Sep 2009 23:36:03 -0000

Thank You Felix!!! That was the information I lacked!!! Sorry all about the prior overly-general subject

Information for Vladimir & Colin:

Results of set:

sh:grub> set
?=0
color_highlight=magenta/black       *(custom colour to match grub image)*
color_normal=red/black       *(same comment)*
default=0
gfxmode=640x480
pager=
prefix=(UUID=fc1446a5-94e9-40f8-9ebb-2442107fc13c)/boot/grub
root=hd2,2

I can verify that I am using Colin's PPA versions of grub2, grub-pc &
grub-common.
Time to menu is constant @ 3 1/2 minutes--there is a additional 30sec
after the booting kernel is selected.

Dean Loros
autocrosser at ubuntuforums


> > I have looked as far as I can via Google to try to get into a terminal
> > similar to how things were done in grub. There is little to no
> > information available--I was very fluent in how to do things with
> > grub--I am at a loss as to achieve this in grub2. 
> >
> >
> > On 09/25/2009 12:36 PM, Dean Loros wrote:
> >   
>   
>> >> Hi Vladimir--
>> >>
>> >> I am unclear as to your meaning of "set"----I have defined /dev/sda in
>> >> console as the grub install to MBR & my /boot is in /dev/sdc1. This is
>> >> after I installed the .deb from Colin's PPA that included the patch.
>> >> So I would think that I am using your patched grub2. Please correct me
>> >> if I have not understood you.
>> >>
>> >> Cheers!!!
>> >> Dean
>> >>
>> >> On Fri, Sep 25, 2009 at 7:21 AM, Vladimir 'phcoder' Serbinenko
>> >> <phcoder@gmail.com <mailto:phcoder@gmail.com>> wrote:
>> >>
>> >>     Dean Loros wrote:
>> >>     > I have installed the patched Grub2 that Colin has in his PPA &
>> >>     done the
>> >>     > normal updating that he requested including confirming that it is
>> >>     > installed to my first drive. It is the only grub installed on my
>> >>     system,
>> >>     > so I feel very certain that I was using it during my timed run last
>> >>     > evening. To re-confirm:
>> >>     >
>> >>     > dean@linux:~/Desktop$ sudo grub-install /dev/sda
>> >>     > Installation finished. No error reported.
>> >>     > This is the contents of the device map /boot/grub/device.map.
>> >>     > Check if this is correct or not. If any of the lines is incorrect,
>> >>     > fix it and re-run the script `grub-install'.
>> >>     >
>> >>     > (hd0)    /dev/sda
>> >>     > (hd1)    /dev/sdb
>> >>     > (hd2)    /dev/sdc
>> >>     > (hd3)    /dev/sdd
>> >>     > dean@linux:~/Desktop$ grub-install -v
>> >>     > grub-install (GNU GRUB 1.97~beta3)
>> >>     >
>> >>     > Is there anything else you want me to check?
>> >>     >
>> >>     >
>> >>     I already said: try "set" from grub console
>> >>     > Cheers!!!
>> >>     > Dean
>> >>
>> >>     
>>     
> > Dean Loros
> > autocrosser at ubuntuforums.org
> > Performance by Design Ltd.
> >
> > -------------- next part --------------
> > An HTML attachment was scrubbed...
> > URL: http://lists.gnu.org/pipermail/grub-devel/attachments/20090927/e179025d/attachment.html
> >
> > ------------------------------
> >
> > Message: 2
> > Date: Sun, 27 Sep 2009 16:56:51 +0200
> > From: Felix Zielcke <fzielcke@z-51.de>
> > Subject: Re: Current Grub2 & problem with /boot on different drive
> > To: The development of GRUB 2 <grub-devel@gnu.org>
> > Message-ID: <1254063411.2872.3.camel@fz.local>
> > Content-Type: text/plain; charset="UTF-8"
> >
> > Am Sonntag, den 27.09.2009, 07:53 -0700 schrieb Dean Loros:
> >   
>   
>> >> I have looked as far as I can via Google to try to get into a terminal
>> >> similar to how things were done in grub. There is little to no
>> >> information available--I was very fluent in how to do things with
>> >> grub--I am at a loss as to achieve this in grub2.  
>> >>
>> >>     
>>     
> > Vladimir means to press `c' when the menu gets shown and to type `set'
> > and then tell us the output.
> >
> >   
>   
>> >> On 09/25/2009 12:36 PM, Dean Loros wrote: 
>> >>     
>>     
>>> >>> Hi Vladimir--
>>> >>>
>>> >>> I am unclear as to your meaning of "set"----I have defined /dev/sda
>>> >>> in console as the grub install to MBR & my /boot is in /dev/sdc1.
>>> >>> This is after I installed the .deb from Colin's PPA that included
>>> >>> the patch. So I would think that I am using your patched grub2.
>>> >>> Please correct me if I have not understood you.
>>> >>>
>>> >>> Cheers!!!
>>> >>> Dean
>>> >>>
>>> >>> On Fri, Sep 25, 2009 at 7:21 AM, Vladimir 'phcoder' Serbinenko
>>> >>> <phcoder@gmail.com> wrote:
>>> >>>         Dean Loros wrote:
>>> >>>         > I have installed the patched Grub2 that Colin has in his
>>> >>>         PPA & done the
>>> >>>         > normal updating that he requested including confirming
>>> >>>         that it is
>>> >>>         > installed to my first drive. It is the only grub installed
>>> >>>         on my system,
>>> >>>         > so I feel very certain that I was using it during my timed
>>> >>>         run last
>>> >>>         > evening. To re-confirm:
>>> >>>         >
>>> >>>         > dean@linux:~/Desktop$ sudo grub-install /dev/sda
>>> >>>         > Installation finished. No error reported.
>>> >>>         > This is the contents of the device
>>> >>>         map /boot/grub/device.map.
>>> >>>         > Check if this is correct or not. If any of the lines is
>>> >>>         incorrect,
>>> >>>         > fix it and re-run the script `grub-install'.
>>> >>>         >
>>> >>>         > (hd0)    /dev/sda
>>> >>>         > (hd1)    /dev/sdb
>>> >>>         > (hd2)    /dev/sdc
>>> >>>         > (hd3)    /dev/sdd
>>> >>>         > dean@linux:~/Desktop$ grub-install -v
>>> >>>         > grub-install (GNU GRUB 1.97~beta3)
>>> >>>         >
>>> >>>         > Is there anything else you want me to check?
>>> >>>         >
>>> >>>         >
>>> >>>         
>>> >>>         I already said: try "set" from grub console
>>> >>>         > Cheers!!!
>>> >>>         > Dean
>>>       


-- 
Dean Loros
autocrosser at ubuntuforums.org
Performance by Design Ltd.



