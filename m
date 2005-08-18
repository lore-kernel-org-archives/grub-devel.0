Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1E5f7Y-0000dg-68
	for mharc-grub-devel@gnu.org; Thu, 18 Aug 2005 03:47:28 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1E5f7Q-0000cb-QN
	for grub-devel@gnu.org; Thu, 18 Aug 2005 03:47:21 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1E5f7L-0000be-61
	for grub-devel@gnu.org; Thu, 18 Aug 2005 03:47:17 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1E5f7G-0000XK-Kt
	for grub-devel@gnu.org; Thu, 18 Aug 2005 03:47:11 -0400
Received: from [64.233.184.204] (helo=wproxy.gmail.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1E5fJY-0002O8-IL
	for grub-devel@gnu.org; Thu, 18 Aug 2005 03:59:52 -0400
Received: by wproxy.gmail.com with SMTP id i23so383741wra
	for <grub-devel@gnu.org>; Thu, 18 Aug 2005 00:43:26 -0700 (PDT)
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=beta; d=gmail.com;
	h=received:message-id:disposition-notification-to:date:from:user-agent:x-accept-language:mime-version:to:subject:references:in-reply-to:content-type:content-transfer-encoding;
	b=amNmMcO/7TJPtGbWPSJjzfgNieTbbmFu2OwY1Wn+SWzOMYM1gzwaQGKXMRSce9iMhzlZH9qtC8mQNbvVRTLvD+dXPJ/FsCCRXiEIGIyORRYOkWqQtIcRlbZzq1veGSnzGXrCZ9LeTxBAGY7V3nykw8S3pb47Zadz9YWoZcKxEBc=
Received: by 10.54.32.18 with SMTP id f18mr988430wrf;
	Thu, 18 Aug 2005 00:43:26 -0700 (PDT)
Received: from ?192.168.1.100? ([83.77.11.22])
	by mx.gmail.com with ESMTP id 65sm3199220wra.2005.08.18.00.43.24;
	Thu, 18 Aug 2005 00:43:26 -0700 (PDT)
Message-ID: <43043C19.5050308@gmail.com>
Date: Thu, 18 Aug 2005 09:43:21 +0200
From: Vladimir Serbinenko <phcoder@gmail.com>
User-Agent: Mozilla Thunderbird 1.0.2-1.3.2 (X11/20050324)
X-Accept-Language: en-us, en
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <jbm.20050817194333.9e00a699@binefar4-3df24f>
	<87hddo2tp3.fsf@student.han.nl>
In-Reply-To: <87hddo2tp3.fsf@student.han.nl>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Subject: Re: Grub 2 Grub Super Disk WishList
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
X-List-Received-Date: Thu, 18 Aug 2005 07:47:23 -0000

Marco Gerards wrote:

>>PROPOSAL 1) - Device autodetection
>>============
>>Grub 2 should be able to autodetect where the
>>main/first menu.lst is. 
>>Grub 2 should be able to store automagically this device
>>into a constant called
>>GRUB_DEVICE
>>    
>>
>
>Is this the same as the prefix variable GRUB 2 uses?
>  
>
I'm not sure that it's the same idea I had for the some time but
I thought that GRUB goes to grub rescue if partition map changed.
So my idea was to write partition module that will autodetect the
GRUB partition (another question is what parameter to use for
autodection. But it must be secure: GRUB will not detect other partition
containing modules at the other case the attacker could boot his own
modules) and register it like (boot) then GRUB can load the real
partition map module

>
>I think you can implement this yourself like this:
>
>THISFILE=/grub/es/menu.lst
>
>title foo
>set LAST=$THISFILE
>configfile blah
>
>title bar
>set LAST=$THISFILE
>configfile blah
>
>Right?
>
>
>  
>
T he disadvantage is that it doesn't work with "deep"
menus (if new menu loads another one)

>>PROPOSAL 5) 2-line menu options
>>================================
>>Grub should be ready to show title string that exceed screen width in 
>>characters if we set it to this behaviour.
>>
>>This behaviour should be set with a variable like LINE2YES.
>>    
>>
>
>Why would this be useful?  It might be hard to implement and make the
>code obscure.
>
>  
>
And why would someone use such a long title?


                                                                        
                     Vladimir



