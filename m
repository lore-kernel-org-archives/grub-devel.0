Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mtr8W-00011x-4k
	for mharc-grub-devel@gnu.org; Fri, 02 Oct 2009 19:02:04 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mtr8U-0000zw-Aa
	for grub-devel@gnu.org; Fri, 02 Oct 2009 19:02:02 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mtr8T-0000yF-9P
	for grub-devel@gnu.org; Fri, 02 Oct 2009 19:02:01 -0400
Received: from [199.232.76.173] (port=43561 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mtr8T-0000xq-04
	for grub-devel@gnu.org; Fri, 02 Oct 2009 19:02:01 -0400
Received: from fg-out-1718.google.com ([72.14.220.156]:32550)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <hramrach@gmail.com>) id 1Mtr8S-0006xT-EO
	for grub-devel@gnu.org; Fri, 02 Oct 2009 19:02:00 -0400
Received: by fg-out-1718.google.com with SMTP id 22so568241fge.12
	for <grub-devel@gnu.org>; Fri, 02 Oct 2009 16:01:59 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:date:x-google-sender-auth:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=ooBMsX5ATzJXwXQ2sSIfgWJRuLKg7Z5l1uonfcJncdI=;
	b=CalvZf7Egcz8Q+HjjuS/y59pV0kIxCq59Mk21zT6UvLQCDPvM24XUbZyL0qXH8nK4d
	3l5HjdjzLiI8uMlOwabvY/cCTh37Zl0Rlyzz0K3YEG9n3ID9l+gNHIKK3/i5EG79yWN9
	Waw6E5H7sjKlEemDQd5MXnUlFU/aYZTudIyEY=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=WudC95cdj0g91r4lppIwiIcb/WuoyKMP/eWUrNnOk5aTxKoZw4d9YX4lY/ICRIFZ2i
	cgzcsxbiui0YouYaTSuo9iz5CafpqJ9FYfDYWcHYIFeu0pEvEZXYoTef7he21FR3iOhX
	Rs7guXBCy4wZlG17d9vwFcuXMsGAb8tG+SBng=
MIME-Version: 1.0
Sender: hramrach@gmail.com
Received: by 10.86.184.35 with SMTP id h35mr2907207fgf.18.1254524519108; Fri, 
	02 Oct 2009 16:01:59 -0700 (PDT)
In-Reply-To: <4AC6780E.1040503@gmail.com>
References: <20090927180451.GA23688@titan> <20091002205346.GB19103@thorin>
	<4AC6780E.1040503@gmail.com>
Date: Sat, 3 Oct 2009 01:01:59 +0200
X-Google-Sender-Auth: 427488775d8d2bf5
Message-ID: <a5d587fb0910021601l54c3c637r62d39405c6ebcf01@mail.gmail.com>
From: Michal Suchanek <hramrach@centrum.cz>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Support for howmany option in grub2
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
X-List-Received-Date: Fri, 02 Oct 2009 23:02:02 -0000

2009/10/3 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>:
> Robert Millan wrote:
>> On Sun, Sep 27, 2009 at 08:04:51PM +0200, jezz@hkfree.org wrote:
>>
>>> Hello,
>>> I am using Debian GNU/Linux as my primary system. As a loader I am usin=
g GRUB.
>>> Actually I have upgraded to GRUB2. I don't know, if it was feature of o=
riginal
>>> (legacy) GRUB or it was functionality provided by debian scripts (updat=
e-grub),
>>> for generating menu.lst. There was feature - howmany. This option speci=
fies
>>> number of kernels, that user wants to have in boot menu. Script, that m=
odifies
>>> menu.lst, use this variable. I like this feature, because I have usuall=
y more
>>> kernels, but I want to see only last two versions in GRUB menu. I have =
created
>>> patch, that add support for this to /etc/grub.d/10_linux. I have create=
d this
>>> patch against version shipped with Debian (1.97~beta3-1) - I don't know=
 if
>>> there are some Debian specific modifications. Also there should be vari=
able
>>> GRUB_HOW_MANY propagated from /etc/default/grub (my patch don't do
>>> this).
>>> Kernel and it's rescue variant is counted as one kernel.
>>>
>>> I have already reported this bug to Debian BTS:
>>> http://bugs.debian.org/cgi-bin/bugreport.cgi?bug=3D548600
>>>
>>
>> Does anyone else think we want an option for this? =C2=A0It seems like "=
feature
>> creep".
>>
>>
> Many kernels encumber view and may make menu difficult to navigate (I
> have to scroll through a lot of linux kernels before I get to FreeBSD).
> But choosing kernels would involve heuristics which are likely to fail
> if e.g. user is in the middle of git bisect
> But the core issue is a bad menu organisation. I think we need two-level
> menu. It seems Bean is already working on issue but I haven't followed
> that thread closely
>

I guess it should be possible one way or another once the new menu
system is ready.

It should be possible to sort the non-linux extra boot options into a
separate list and thus make them easier to reach, for example.

Thanks

Michal


