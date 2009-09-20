Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MpQyj-0005qU-6m
	for mharc-grub-devel@gnu.org; Sun, 20 Sep 2009 14:17:41 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MpQyh-0005qH-KZ
	for grub-devel@gnu.org; Sun, 20 Sep 2009 14:17:39 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MpQyc-0005q5-1f
	for grub-devel@gnu.org; Sun, 20 Sep 2009 14:17:38 -0400
Received: from [199.232.76.173] (port=50046 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MpQyb-0005q2-TR
	for grub-devel@gnu.org; Sun, 20 Sep 2009 14:17:33 -0400
Received: from mail-px0-f171.google.com ([209.85.216.171]:43542)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1MpQyb-0005Ia-Jc
	for grub-devel@gnu.org; Sun, 20 Sep 2009 14:17:33 -0400
Received: by pxi1 with SMTP id 1so1943596pxi.1
	for <grub-devel@gnu.org>; Sun, 20 Sep 2009 11:17:32 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=+fzpDZNtnpkdlU8TY6P5ufylCREdN4yYLEGCnwGvplU=;
	b=Lzy9TNuMU2f5laCcItomP2xGjmTcLm4NvLtqrPwNWhxkBNK2BE4HGe20ROct8kuknM
	Hf+aByTyRuC7oAPk8VWrlbrSQ083zY4Au71JHa/gJ/CDD7DNdqH0jEFDZnx08/UmO0uQ
	L3ntvidVjwSlsPnzopsl/yd2tQ6bLbNJmyVHo=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=LPH2/zNyW6LLZ1MKaA9CILjTs4ants9N0uIT1DuoP/8+9/ybtN7z4h22IPBbHdJ3ze
	ryuXLfi+O1DxWoZL4l9b93OLehjnCYw1wWAfsMXOnYMJWwPp+sFQ8B0gXC91PtGv8QAt
	1zt/+VQf+9jt3tOvdC0HoHv5shP384OuSJxbQ=
MIME-Version: 1.0
Received: by 10.140.170.7 with SMTP id s7mr214336rve.170.1253470652682; Sun, 
	20 Sep 2009 11:17:32 -0700 (PDT)
In-Reply-To: <a5d587fb0909200130q5bd77617ida6078a85a50d44f@mail.gmail.com>
References: <ca0f59980909161355h35df69a8ra32ccc3b4b06a41f@mail.gmail.com>
	<a5d587fb0909190738u2846ae42t3e08d8d9ce24056f@mail.gmail.com>
	<ca0f59980909191348g35d4887en849fc79c1bd26285@mail.gmail.com>
	<a5d587fb0909200130q5bd77617ida6078a85a50d44f@mail.gmail.com>
Date: Mon, 21 Sep 2009 02:17:32 +0800
Message-ID: <ca0f59980909201117h220b9d72r5af31d4d3c5ab51b@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [GITGRUB] New menu interface (implementation)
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
X-List-Received-Date: Sun, 20 Sep 2009 18:17:40 -0000

On Sun, Sep 20, 2009 at 4:30 PM, Michal Suchanek <hramrach@centrum.cz> wrote:
>
> So the text region is intended for drawing on text screen and the
> graphics region on graphics screen. I assume the check for pure text
> mode is there to choose which one is used.
>
> However, wouldn't this switch in coordinate system complicate further
> extending of the menu system with additional components?
>
> With these different coordinates every compound component would likely
> have to check which kind of rectangle is currently in use.
>
> Still it might work - borders have to be drawn differently, pictures
> currently don't work, and alignment should work with any units (and
> it's easier to see rounding errors if the units are large).
>
> There is slight issue with element placement, though, If somebody uses
> pixel coordinates for placing elements then the offsets will suddenly
> become huge in text mode. Shouldn't the layouts be more portable?

Hi,

I'm thinking about using the "c" unit as default, as it's usable in
both text and graphic mode, this would help to create portable config
file. If user really want to use pixel unit, he can add "p" suffix,
such as 100p.

-- 
Bean

gitgrub home: http://github.com/grub/grub/
my fork page: http://github.com/bean123/grub/


