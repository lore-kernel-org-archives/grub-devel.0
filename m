Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IGemz-0003Lp-A7
	for mharc-grub-devel@gnu.org; Thu, 02 Aug 2007 13:48:45 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IGemx-0003LB-Ev
	for grub-devel@gnu.org; Thu, 02 Aug 2007 13:48:43 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IGemw-0003Kg-Nc
	for grub-devel@gnu.org; Thu, 02 Aug 2007 13:48:43 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IGemw-0003Kb-IJ
	for grub-devel@gnu.org; Thu, 02 Aug 2007 13:48:42 -0400
Received: from ug-out-1314.google.com ([66.249.92.168])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <adrian15sgd@gmail.com>) id 1IGemw-0007Ep-6F
	for grub-devel@gnu.org; Thu, 02 Aug 2007 13:48:42 -0400
Received: by ug-out-1314.google.com with SMTP id 34so453037ugf
	for <grub-devel@gnu.org>; Thu, 02 Aug 2007 10:48:41 -0700 (PDT)
DKIM-Signature: a=rsa-sha1; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:user-agent:x-accept-language:mime-version:to:subject:references:in-reply-to:content-type:content-transfer-encoding;
	b=OEZS/ZVfpGYZPb8HPk2HEWE3QAgUR8wrVO8cT3CP2vKuajXIMl0VaXHtf7HHe3+zPF3NajcWqsRbBXaajrlCxMEIOA4UIT6XRuKy9VNufII6vB++F5RscRcEN0aEMnY+kTnWAw5JXcZb2+O3UyzWSM5tiv1BhQN3sf6H20D0a4M=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:user-agent:x-accept-language:mime-version:to:subject:references:in-reply-to:content-type:content-transfer-encoding;
	b=lHx78HZSsIN9NYcdiDEZvJ1E93C8ty/2pUXXGd2Z6uvety5vWZo0y3nwZ4F05MyOXoXl/kRiNNJyWysLwnb5ogoM/+vJppUVbJDmG09kshJpmc7HnWqeJit0BG+tTkkzP2knRZgXF0cKe9jfCP3PJQGNNDDr1/PQmDc2nkSX1tg=
Received: by 10.67.89.5 with SMTP id r5mr2296460ugl.1186076921625;
	Thu, 02 Aug 2007 10:48:41 -0700 (PDT)
Received: from ?192.168.1.7? ( [81.39.55.75])
	by mx.google.com with ESMTPS id e34sm2567744ugd.2007.08.02.10.48.40
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Thu, 02 Aug 2007 10:48:41 -0700 (PDT)
Message-ID: <46B218F7.8070102@gmail.com>
Date: Thu, 02 Aug 2007 19:48:39 +0200
From: adrian15 <adrian15sgd@gmail.com>
User-Agent: Mozilla Thunderbird 1.0.7 (Windows/20050923)
X-Accept-Language: en-us, en
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <JLMXNM$DFEB6C036BD038EF9A61DB2967428865@libero.it>
In-Reply-To: <JLMXNM$DFEB6C036BD038EF9A61DB2967428865@libero.it>
Content-Type: text/plain; charset=iso-8859-1; format=flowed
Content-Transfer-Encoding: 8bit
X-Detected-Kernel: Linux 2.4-2.6 (Google crawlbot)
Subject: Re: Acer arcade instantOn and grub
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
X-List-Received-Date: Thu, 02 Aug 2007 17:48:43 -0000

whites11@inwind.it escribió:
>> when laptop is new (read "when you haven't overridden window's bootloader"), pressing the normal power on button causes a normal boot sequence, but pressing the arcade button causes a different boot sequence.
A different boot sequence.
>>
>> i don't really want to restore windows boot loader,
When you said before a different boot sequence did you mean that it
restores the windows boot loader or that it loads it from nowhere
instead of reading the disk... or what?

>> so: is there a way to replicate this job with grub or grub2?
I do not know.

>>
>> for any further info please ask.
> 
> Is this information stored somehow?  So how can the bootloader
> determine what is done?  In that case you can use scripting in GRUB 2
> to make use of this information.  It can't be done yet, but surely
> GRUB 2 can be modified to use this.
> 
> --
> Marco
> 
> thanks for you answer, marco
> 
> follows a more deep description of the system
> 
> the original system uses a modified grub 0.93 chainloaded by ntldr.
> the modifications of grub are released, but i can't replicate them on grub 0.97.
When you talk about this original system... this has nothing to do with
the arcade button, isn't it ?

Or is this code supposed to activate a fallback option (not the default
option but default+1 option) ?

Can you send a patch (differences from grub 0.93 and grub 0.93-modified)
so that I can try to apply to my own fork of grub 0.97?

Thank you.

adrian15



