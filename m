Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LnvYQ-0002kS-SK
	for mharc-grub-devel@gnu.org; Sun, 29 Mar 2009 10:00:02 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LnvYP-0002kJ-9u
	for grub-devel@gnu.org; Sun, 29 Mar 2009 10:00:01 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LnvYK-0002j4-IB
	for grub-devel@gnu.org; Sun, 29 Mar 2009 10:00:01 -0400
Received: from [199.232.76.173] (port=37264 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LnvYK-0002j1-Dc
	for grub-devel@gnu.org; Sun, 29 Mar 2009 09:59:56 -0400
Received: from ti-out-0910.google.com ([209.85.142.187]:5976)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1LnvYJ-0001r9-M8
	for grub-devel@gnu.org; Sun, 29 Mar 2009 09:59:56 -0400
Received: by ti-out-0910.google.com with SMTP id y8so1073254tia.10
	for <grub-devel@gnu.org>; Sun, 29 Mar 2009 06:59:53 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=RWix96naZTxGhvbVDIS7azDExNXFgqQYY1xeoPSPJpI=;
	b=gzOs2OHus9BT30KeK7w1y3pyDb1HJPgeNRtcsMMviNGgfrXxhVAwJn7AfI1S0xSaNI
	vFnvI+/eFN5MasUzSa00nKdOGyAGKYiszalSa0Zcg3BMOvGuH25vfHsu/JdXA5TwXj7b
	Rw5WQBGiQy9VuoQyjI5qIlkh5u+Yo/4ci4qPs=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=DAA9xiu/WH/JTk9FAw/m71CPcXSlxmfihXJo/OXN0obGTCaGBic7U/mAsE3tTWynis
	yIZhb8cIcbzDdGY89lphPuc3i1+Lt7cshBHPg9ll28yarfS3Qocr1rrgrrDte6q6X3NU
	ckE98rEfWMbMGr1X2ci/QiLWuPd9cwZbv6plQ=
MIME-Version: 1.0
Received: by 10.110.103.5 with SMTP id a5mr6656100tic.17.1238335193790; Sun, 
	29 Mar 2009 06:59:53 -0700 (PDT)
In-Reply-To: <200903292210.34870.okuji@enbug.org>
References: <ca0f59980903290225u784b2421u5a50a9822ae27c7d@mail.gmail.com>
	<200903292051.07210.okuji@enbug.org>
	<ca0f59980903290509i9747a8q392c66edcfef3c9f@mail.gmail.com>
	<200903292210.34870.okuji@enbug.org>
Date: Sun, 29 Mar 2009 21:59:53 +0800
Message-ID: <ca0f59980903290659m3d6d6252y6bb68d45b9db9e31@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Split of the normal mode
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
X-List-Received-Date: Sun, 29 Mar 2009 14:00:01 -0000

On Sun, Mar 29, 2009 at 9:10 PM, Yoshinori K. Okuji <okuji@enbug.org> wrote:
> On Sunday 29 March 2009 21:09:05 Bean wrote:
>> Hi,
>>
>> Some of my consideration about splitting of normal mode.
>>
>> 1, In some environment, we have size limit of the boot image.
>> Normal.mod is too big, and rescue mode has too little functionality.
>> Using the split method, we could combine modules in anyway we wanted.
>
> In my opinion, you are postponing the decision to the runtime too much. If you
> have N modules, you have N! combinations, but we don't need to support that
> many in reality. I bet that you know which portions of the normal mode you
> would like to select for your own need. Surely, others might have different
> needs, but the number of modules you added looks overkill to me.

Actually, there is still only one normal configuration. But others
could be useful in some situation. We could hide the details from
normal user, but they can do such configuration if required.

>
>> 2, Speaking of linux, it's actually doing the same thing. The kernel
>> is in vmlinuz, while the initialization script is in initrd.img. We
>> don't want the user to enter those commands manually, a default
>> boot.cfg should be used by grub-mkimage.
>
> Mmh, I hardly agree on this. The purpose of initrd.img is, although it could
> be abused, to bootstrap an OS environment for further work, which is
> analogous to core.img in GRUB. For the rest of the work, ifplugd, udev, etc.
> take care of loading appropriate modules on demand.
>

Sometime we need to setup the environment before it can access boot
media. For example, locating the boot partition using label/uuid,
setting the network address, etc, this is where boot.cfg can be quite
useful.

>> 3. Currently, the structure of normal.mod just mix things together to
>> a point that make modification difficult, if not impossible. For
>> example, the current bash script engine is not quite suitable for gui
>> interaction. With the split mode, we could develop a new parser
>> without interfere with existing function.
>
> I prefer that you replace the existing code with a better implementation in
> this case. From my point of view, fancy menu support is a key feature in
> GRUB, thus if the current engine is not good enough, we need to improve it
> rather than to provide an alternative.

If I were to fix this problem, I'd separate parser and reader code
anyway. In fact, colin already separate the menu viewer code. The
problem is to still keep them in a single normal.mod, or to move them
to logical independent modules. I see no problem with the later.

-- 
Bean


