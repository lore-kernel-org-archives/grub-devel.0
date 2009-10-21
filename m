Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N0haV-0005KK-IH
	for mharc-grub-devel@gnu.org; Wed, 21 Oct 2009 16:15:15 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N0haT-0005I7-Jq
	for grub-devel@gnu.org; Wed, 21 Oct 2009 16:15:13 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N0haP-0005F2-Ig
	for grub-devel@gnu.org; Wed, 21 Oct 2009 16:15:13 -0400
Received: from [199.232.76.173] (port=49682 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N0haP-0005Ez-Dx
	for grub-devel@gnu.org; Wed, 21 Oct 2009 16:15:09 -0400
Received: from mail-px0-f203.google.com ([209.85.216.203]:47990)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1N0haO-00085Q-Su
	for grub-devel@gnu.org; Wed, 21 Oct 2009 16:15:09 -0400
Received: by pxi41 with SMTP id 41so127402pxi.24
	for <grub-devel@gnu.org>; Wed, 21 Oct 2009 13:15:07 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=gR5tcGu8r1zNE6kDz1EDmCBNSZvLnDO/pqpigceF+CQ=;
	b=b7lxPLBeCB8kZ/WCXb3CnwyGKS2jhdPnMAKLJvkGHuf67aC4ruepwmj3ZF3DigpQGl
	q8GFo4UZB3JlLnMs+EzOiB7d9VRjCNulBfFINvtCOvBQOTsq4HHg+4t/i/wHh0PfUthQ
	gbFKSfuQTefxmKdun2BeRUuA+a2tGe/QC/9rI=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=P4yVBoihv6S9y1qQKFRxOtkZsOCSEoLM8jNmWa5xvpZlF/BiiAyATYmF23kE7iol/T
	JdekQKy6+43A9DSd5S+3a2dbwpbwGRaleOKZgcRg9d5JlN71dMpm5opFJrbM9UWsUoRP
	kBo7O0EMsSeMKid+fYklzlV3yxzkKkuXTlkJA=
MIME-Version: 1.0
Received: by 10.140.186.10 with SMTP id j10mr1749808rvf.195.1256156107270; 
	Wed, 21 Oct 2009 13:15:07 -0700 (PDT)
In-Reply-To: <4ADF30DD.809@scarlet.be>
References: <1255337746.3204.23.camel@fz.local>
	<ca0f59980910120258x50007a88g8ae9623a94111c37@mail.gmail.com>
	<4ADF30DD.809@scarlet.be>
Date: Thu, 22 Oct 2009 04:15:07 +0800
Message-ID: <ca0f59980910211315n36e9d0b6p548ccf69d3b046ee@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: powerpc/sparc problems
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
X-List-Received-Date: Wed, 21 Oct 2009 20:15:13 -0000

On Thu, Oct 22, 2009 at 12:03 AM, rubisher <rubisher@scarlet.be> wrote:
> Bean wrote:
>>
>> On Mon, Oct 12, 2009 at 4:55 PM, Felix Zielcke <fzielcke@z-51.de> wrote:
>>>
>>> David are you still there?
>>> And also anyone who has access to a powerpc machine (and experience)?
>>>
>>> In Debian we the problem that the `__ashldi3' and `__bswapsi2' symbols
>>> can't be found in the grub-ieee1275 build on powerpc and also sparc.
>>>
>>> Jordi already noticed this with the 1.96+20090721-4 IIRC and now other
>>> people noticed this with 1.97~beta3
>>> AFAICS there wasn't anything relevant changed on our side, so seems to
>>> be a gcc issue.
>>>
>>> `__ashldi3' is listed in include/grub/powerpc/libgcc.h and `__bswapsi2'
>>> in the sparc64 header.
>>> But something has now changed that this isn't enough anymore, at least
>>> in Debian.
>>>
>>> We used gcc 4.3.3 at the time Jordi noticed this and now switched to
>>> gcc-4.4.1.
>>>
>>> And David we still have this sparc bug open, which I forwared to
>>> grub-devel:
>>> http://bugs.debian.org/cgi-bin/bugreport.cgi?bug=538030
>>
>> Hi,
>>
>> Try my branch, it includes the libgcc functions in grub instead of
>> rely on external library. It builds and run properly for
>> powerpc-ieee1275 last time I check.
>>
> Hello Mr bean ;<)
>
> I reach to grab your git tree but even a fresh pull still failed to build
> from src as follow:
> grub_emu-normal_main.o: In function `uitree_append':
> /Sources/jso/Grub2.deb/grub2-git091021/normal/main.c:169: undefined
> reference to `grub_uitree_root'
> /Sources/jso/Grub2.deb/grub2-git091021/normal/main.c:169: undefined
> reference to `grub_uitree_root'
> /Sources/jso/Grub2.deb/grub2-git091021/normal/main.c:169: undefined
> reference to `grub_uitree_find'
> /Sources/jso/Grub2.deb/grub2-git091021/normal/main.c:179: undefined
> reference to `grub_uitree_create_node'
> /Sources/jso/Grub2.deb/grub2-git091021/normal/main.c:184: undefined
> reference to `grub_uitree_set_prop'
> /Sources/jso/Grub2.deb/grub2-git091021/normal/main.c:185: undefined
> reference to `grub_uitree_set_prop'
> /Sources/jso/Grub2.deb/grub2-git091021/normal/main.c:186: undefined
> reference to `grub_tree_add_child'
> /Sources/jso/Grub2.deb/grub2-git091021/normal/main.c:172: undefined
> reference to `grub_uitree_create_node'
> /Sources/jso/Grub2.deb/grub2-git091021/normal/main.c:175: undefined
> reference to `grub_tree_add_child'
> collect2: ld returned 1 exit status
> make[1]: *** [grub-emu] Error 1
> make[1]: Leaving directory
> `/Sources/jso/Grub2.deb/grub2-git091021/build/grub-common'
> make: *** [build/grub-common] Error 2
> dpkg-buildpackage: error: debian/rules build gave error exit status 2
>
> Any idea/advise?

Hi,

I forget to add some file for grub-emu previously, but it's fixed
already, pull the latest code.

-- 
Bean

gitgrub home: http://github.com/grub/grub/
my fork page: http://github.com/bean123/grub/


