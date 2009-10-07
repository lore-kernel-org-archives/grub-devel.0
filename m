Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MvUCk-0000mS-Az
	for mharc-grub-devel@gnu.org; Wed, 07 Oct 2009 06:57:10 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MvUCi-0000mL-Uu
	for grub-devel@gnu.org; Wed, 07 Oct 2009 06:57:08 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MvUCe-0000lt-Ev
	for grub-devel@gnu.org; Wed, 07 Oct 2009 06:57:08 -0400
Received: from [199.232.76.173] (port=39574 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MvUCe-0000lq-5l
	for grub-devel@gnu.org; Wed, 07 Oct 2009 06:57:04 -0400
Received: from mail-px0-f202.google.com ([209.85.216.202]:64242)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1MvUCd-0004nq-MB
	for grub-devel@gnu.org; Wed, 07 Oct 2009 06:57:03 -0400
Received: by pxi40 with SMTP id 40so5064547pxi.24
	for <grub-devel@gnu.org>; Wed, 07 Oct 2009 03:57:02 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=9+mEGt7/GrqZiutPgQZ73Gn5RgbI8HYx1jpLLaNkPNE=;
	b=FgBXB1Ubp+Th4Lfzmxw+pP1kVcXRa1pIElR4ubIfK+0GDuLsVYTaeFJ+sD3k97tUTz
	lFjx6kUSTrXBpyJ19Syz8dLhbPQtrjGaA4+685RyZSEeNubDqNe8t/2lyqk10BPsruwt
	v2A9eTuXC33w0wxJ+Ku0UiaHz3Ztpvdb53zWM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=RT6NrZRxA9ypnNoO23bg9d375lrblpt/6onad+Cw08U0wmBtvVV552qGnbUqh+fEXI
	/qpkgOBLkJYiEcd5dZ2vdUJYw3Xbl9AkxjbwldM3y4jRQFs+LucQT/lo8XNjTE5X0oLb
	y4iPlJzFhXZH7qNtM97cVzw3IWhg+puKxhd98=
MIME-Version: 1.0
Received: by 10.140.126.17 with SMTP id y17mr396748rvc.2.1254913022490; Wed, 
	07 Oct 2009 03:57:02 -0700 (PDT)
In-Reply-To: <a5d587fb0910070154o4f91a7efl23b036bb53e561e2@mail.gmail.com>
References: <ca0f59980909161355h35df69a8ra32ccc3b4b06a41f@mail.gmail.com>
	<a5d587fb0910060250n3de1b641u92dbafc987fc876e@mail.gmail.com>
	<ca0f59980910060408j5546d7eay4c1472b60b80cb85@mail.gmail.com>
	<a5d587fb0910060446p3f0feac3raf84da6ce1957b33@mail.gmail.com>
	<ca0f59980910060614p51e4b9a8x6b58e22c4284cbb9@mail.gmail.com>
	<a5d587fb0910060818i42757528w73f47d3f8bacce20@mail.gmail.com>
	<ca0f59980910060935y29d585bexbb8658c3dede66f5@mail.gmail.com>
	<a5d587fb0910061516p26f52c36s422622430b23080f@mail.gmail.com>
	<ca0f59980910062305o172369f6y62850882d28d2d85@mail.gmail.com>
	<a5d587fb0910070154o4f91a7efl23b036bb53e561e2@mail.gmail.com>
Date: Wed, 7 Oct 2009 18:57:02 +0800
Message-ID: <ca0f59980910070357w3fe3814ek2713d153e26d996d@mail.gmail.com>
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
X-List-Received-Date: Wed, 07 Oct 2009 10:57:09 -0000

On Wed, Oct 7, 2009 at 4:54 PM, Michal Suchanek <hramrach@centrum.cz> wrote:
> This might make switching the direction of a panel more difficult but
> there may be other issues. Either way the method with margin does not
> work either.

Hi,

The latest version should work now, although there is a small issue,
the margin_*, padding_* property only works for panel widget for now,
so you should replace padding_* of the term with margin_* of parent
panel.

-- 
Bean

gitgrub home: http://github.com/grub/grub/
my fork page: http://github.com/bean123/grub/


