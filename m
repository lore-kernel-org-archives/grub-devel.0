Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N3CWc-0002Js-LI
	for mharc-grub-devel@gnu.org; Wed, 28 Oct 2009 13:41:34 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N3CWa-0002Hw-Uc
	for grub-devel@gnu.org; Wed, 28 Oct 2009 13:41:32 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N3CWW-0002Dl-TI
	for grub-devel@gnu.org; Wed, 28 Oct 2009 13:41:32 -0400
Received: from [199.232.76.173] (port=45815 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N3CWW-0002Da-Mg
	for grub-devel@gnu.org; Wed, 28 Oct 2009 13:41:28 -0400
Received: from mail-yx0-f191.google.com ([209.85.210.191]:54020)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bruce.dubbs@gmail.com>) id 1N3CWW-0003sI-Bl
	for grub-devel@gnu.org; Wed, 28 Oct 2009 13:41:28 -0400
Received: by yxe29 with SMTP id 29so880423yxe.14
	for <grub-devel@gnu.org>; Wed, 28 Oct 2009 10:41:25 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:content-type:content-transfer-encoding;
	bh=r1LfJHPY0jK5Coba139jVR1hvLUBaVMncK9S87amL7U=;
	b=lapVxHYitlYvALoSVJrV3seas1et0KTwREJ0Oj7qDvKXEf2/LtAqsfsfB4PVbDGwEG
	hS6R4HREl3MeXSYUX/ShkJbRsD5WTINI5RuDmFtmFIfDzaikdYag1ir7RiUfy8graDwG
	epZbsS3JQGJz9GQQN/zfbUUOLHH3D639JT3FQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type:content-transfer-encoding;
	b=la1NL3wqefRVebmqKX3AXMlUB3Q6nV8C15BvWgb0nU/R/WcXyh594OIZF+AaQGhlwJ
	yXSajezn3weXOaOSUn0zRTyweagU8GHO5KgwwTnn9hwz6LsdDJFsHd2Ar/YcD9XEsMUm
	yAjRWtr9zQDCtWGotZkeuq+3TXGekfL2ya2mo=
Received: by 10.150.47.12 with SMTP id u12mr2069612ybu.332.1256751685120;
	Wed, 28 Oct 2009 10:41:25 -0700 (PDT)
Received: from ?192.168.0.75? (cpe-66-69-97-231.satx.res.rr.com [66.69.97.231])
	by mx.google.com with ESMTPS id 14sm548589gxk.14.2009.10.28.10.41.23
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Wed, 28 Oct 2009 10:41:23 -0700 (PDT)
Message-ID: <4AE88242.3050709@gmail.com>
Date: Wed, 28 Oct 2009 12:41:22 -0500
From: Bruce Dubbs <bruce.dubbs@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux i686; en-US;
	rv:1.8.1.16) Gecko/20080722 SeaMonkey/1.1.11
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <4AE7A573.4030002@gmail.com>	<a5d587fb0910280434l2f436fbfo9c6e01f86f0ba57@mail.gmail.com>	<4AE86AF8.1060000@gmail.com>
	<1256747953.12048.5.camel@fz.local>
In-Reply-To: <1256747953.12048.5.camel@fz.local>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: grub-1.97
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
X-List-Received-Date: Wed, 28 Oct 2009 17:41:33 -0000

Felix Zielcke wrote:
> Am Mittwoch, den 28.10.2009, 11:02 -0500 schrieb Bruce Dubbs:
>> Since there is only one Makefile, I could take a shot at creating a
>> patch to 
>> address this problem.  Would you be interested in such a patch? 
> 
> That's wrong that there is just one Makefile. Well it's true that there
> is just one file named like that, but the main Makefiles are the
> conf/*.mk files generated from conf/*.rmk by genmk.rb.

Yes I see that now.  Obviously I spoke before reviewing the internals of the 
build system.  I'll review it in a bit more detail and see if I can contribute 
something useful.

> There wasn't yet much talk about improving our build system.

Yes, that and documentation are generally the last things to be considered in a 
project.

> But except of this nobody had much interest/time to improve or even
> directly replace our build system by something better.

I have some interest, but I'm not sure of the time.  I can at least look at it 
and possibly make some suggestions/patches.

> Okuji already objected against automake because according to him it
> doestn't satisfy the needs for our build system.

I'm not a great fan of automake either.

   -- Bruce


