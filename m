Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MUnTK-0002Ud-LQ
	for mharc-grub-devel@gnu.org; Sat, 25 Jul 2009 16:03:58 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MUnTI-0002Tu-9c
	for grub-devel@gnu.org; Sat, 25 Jul 2009 16:03:56 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MUnTF-0002T4-CU
	for grub-devel@gnu.org; Sat, 25 Jul 2009 16:03:55 -0400
Received: from [199.232.76.173] (port=51563 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MUnTF-0002Sw-2z
	for grub-devel@gnu.org; Sat, 25 Jul 2009 16:03:53 -0400
Received: from fg-out-1718.google.com ([72.14.220.152]:48778)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <hramrach@gmail.com>) id 1MUnTE-0003b1-GE
	for grub-devel@gnu.org; Sat, 25 Jul 2009 16:03:52 -0400
Received: by fg-out-1718.google.com with SMTP id l27so260833fgb.7
	for <grub-devel@gnu.org>; Sat, 25 Jul 2009 13:03:50 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:date:x-google-sender-auth:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=Tz8/QBK/VNxlSyuFvzDop4IvARGM6cXAZbCZYcyuwe4=;
	b=EBHOeF4wDE6UwLxDHH5FuXoEgwpZ61cO8QNaP1b+7kbfzOjmzPXw7R+d/WhT6baSWa
	JUJjyylSDL3orLi4mUjeCbRK5EnfQ2m6OUJ2mf9VqwfwD1mq/nzt1JYFWtINore7xZPa
	AGfbrek6J78gnt1UvXOJaHN+rIuOXto4CfEFk=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=OeMbtTIn65VF/uGR6AaPJ8Nf/qoaqD3dWs1dcfjDZL8IlSUxG2t2WiQ6I0FwwADRdY
	mevJ362fI7DgwZF/4ABSVPBpMYCu9AQWnLmnhM/bXhi7R40KxqozPMzHZq3Udv/jwfFo
	LS9XDHxiRAXEuj6YhEk3CTB5iAVmzLEzzK490=
MIME-Version: 1.0
Sender: hramrach@gmail.com
Received: by 10.86.83.17 with SMTP id g17mr916727fgb.25.1248552230833; Sat, 25 
	Jul 2009 13:03:50 -0700 (PDT)
In-Reply-To: <20090725164216.GO12326@thorin>
References: <a5d587fb0907241233o770643e5wf1244907aa5ae703@mail.gmail.com>
	<20090725164216.GO12326@thorin>
Date: Sat, 25 Jul 2009 22:03:50 +0200
X-Google-Sender-Auth: d7d3c537834bf822
Message-ID: <a5d587fb0907251303n2cd8b23cye5cd1408b6868cf9@mail.gmail.com>
From: Michal Suchanek <hramrach@centrum.cz>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Rotated menu on EFI?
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
X-List-Received-Date: Sat, 25 Jul 2009 20:03:56 -0000

2009/7/25 Robert Millan <rmh@aybabtu.com>:
> On Fri, Jul 24, 2009 at 09:33:45PM +0200, Michal Suchanek wrote:
>> Hello
>>
>> Is there some chance that the grub menu could be drawn rotated on
>> graphical devices like the efi graphics interface?
>
> I'm not sure what you mean by rotation. =C2=A0You mean that arrow keys
> navigate back to the top when pressing "down" in the bottom?
>


No, I mean that the arrow keys work normally but the menu is drawn
rotated to match the screen orientation.

Thanks

Michal


