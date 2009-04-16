Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LuWGo-0001B1-84
	for mharc-grub-devel@gnu.org; Thu, 16 Apr 2009 14:25:06 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LuWGm-0001Ac-NJ
	for grub-devel@gnu.org; Thu, 16 Apr 2009 14:25:04 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LuWGi-0001A1-0l
	for grub-devel@gnu.org; Thu, 16 Apr 2009 14:25:04 -0400
Received: from [199.232.76.173] (port=49473 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LuWGh-00019y-R3
	for grub-devel@gnu.org; Thu, 16 Apr 2009 14:24:59 -0400
Received: from mail-bw0-f215.google.com ([209.85.218.215]:37972)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1LuWGh-0005ye-BF
	for grub-devel@gnu.org; Thu, 16 Apr 2009 14:24:59 -0400
Received: by bwz11 with SMTP id 11so584613bwz.42
	for <grub-devel@gnu.org>; Thu, 16 Apr 2009 11:24:58 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:content-type:content-transfer-encoding;
	bh=Fzy3mOl/q1BXYlnoeB0nRDNekuVJVZ9EP3DKgVr5W64=;
	b=Jj/2JSopQpRkHeeVADqeHL6vaG3VghR8itQl4YadzbaE+Iq0SKsPXpSOcaeO5X2voF
	qai74ZNNn4r/dwoBC4y/sx16ffesytl8SQNlKDMy5NZrfhK3U5d8UUx7snVYRIJgT1fi
	en4XOazSAUvHtVUvkSvnBlFzAOi1e5Z/7oOto=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type:content-transfer-encoding;
	b=hkObzf5dGucxnu1JGlJFwZN7X+edsjA/4GtM48alEsi+ODjPu0tEnZvPJhOwKwd6de
	rTRO2wDZQP65k2EK700clsvsW0h/dc1rX9Sx7297AnObi1DymkT5PTsTB6K4lVt6C0Us
	K5nJ+lBYMYqBJ5WCYtzfFNVCJkN6AtpLakJkM=
Received: by 10.103.214.13 with SMTP id r13mr897271muq.37.1239906298330;
	Thu, 16 Apr 2009 11:24:58 -0700 (PDT)
Received: from ?192.168.1.100? (213-190.203-62.cust.bluewin.ch
	[62.203.190.213])
	by mx.google.com with ESMTPS id e8sm3233468muf.18.2009.04.16.11.24.57
	(version=SSLv3 cipher=RC4-MD5); Thu, 16 Apr 2009 11:24:58 -0700 (PDT)
Message-ID: <49E777F7.5080805@gmail.com>
Date: Thu, 16 Apr 2009 20:24:55 +0200
From: phcoder <phcoder@gmail.com>
User-Agent: Thunderbird 2.0.0.21 (X11/20090409)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20090415185854.25415b00@debian>
	<20090416211205.7b715cf8@debian>	<49E75C75.40706@gmail.com>
	<200904161919.55035.michael@gorven.za.net>
In-Reply-To: <200904161919.55035.michael@gorven.za.net>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: truecrypt support in grub ?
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
X-List-Received-Date: Thu, 16 Apr 2009 18:25:04 -0000

Is there any info about the truecrypt booting process too? This is more 
important than being able to read truecrypted files because I don't 
think that anyone wants to boot linux from truecrypt when luks is 
faster, better integrated and provides similar set of features
I don't see it on the link you provided. Whirlpool is based on tweaked 
rijndael which is already a part of your patch. And LRW and xts are used 
(and recommended) for luks too.
Michael Gorven wrote:
> On Thursday 16 April 2009 18:27:33 phcoder wrote:
>> Why don't you help us with that? Install truecrypt, dump mbr and mbr
>> gap. Disassemble mbr and send an explanation of what it does in plain
>> english here
> 
> There seems to be a decent specification[1] of the TrueCrypt format on their 
> website. It would probably need an additional hash (Whirlpool) and cipher 
> modes (XTS and LRW).
> 
> Michael
> 
> [1] http://www.truecrypt.org/docs/technical-details
> 
> 
> 
> ------------------------------------------------------------------------
> 
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel


-- 

Regards
Vladimir 'phcoder' Serbinenko


