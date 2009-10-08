Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mvt0m-00046G-0D
	for mharc-grub-devel@gnu.org; Thu, 08 Oct 2009 09:26:28 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mvt0j-000460-Gr
	for grub-devel@gnu.org; Thu, 08 Oct 2009 09:26:25 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mvt0e-00045K-Qe
	for grub-devel@gnu.org; Thu, 08 Oct 2009 09:26:24 -0400
Received: from [199.232.76.173] (port=35746 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mvt0d-00044b-OE
	for grub-devel@gnu.org; Thu, 08 Oct 2009 09:26:20 -0400
Received: from mail-pz0-f181.google.com ([209.85.222.181]:42189)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1Mvt0c-0003ik-Oe
	for grub-devel@gnu.org; Thu, 08 Oct 2009 09:26:19 -0400
Received: by pzk11 with SMTP id 11so4205965pzk.14
	for <grub-devel@gnu.org>; Thu, 08 Oct 2009 06:26:17 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=h7+t1dUdErpKmiaVNwG082ZRebjAKkTTmiGIoKEQ4TE=;
	b=q0bwb9HGbBP4QshQEUdUkh2M2LSv74reqB8rp7+lI3stIQBz74hr9SkRwK0b1nY5Q+
	Vu7GyUTU26kSeX86+R5pvj6VcrHnE2mXqVJiLhs154Phnvv7qqFJ2fOGAaatOmxhDObV
	GUxdtr5FDtGFg9mie1J9A9FRUGfQglxYh7ct8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=nVLwhkHZADgvnqd2xaFrNWjCuxJOK3PBtXI72KH5Z+lBG0t/s+KdNYa6llZReM9zeI
	aV/7B67Z6cJDfc5jTC3FLG9XOiGXjaaihqaJ7gQFbDKHaQWjAW6ywXcKJFw/Sb0rvCWJ
	/bk/EUoURI+zluALB1CwnQ7mYri5tIrjBMfiA=
MIME-Version: 1.0
Received: by 10.141.29.16 with SMTP id g16mr148964rvj.81.1255008377664; Thu, 
	08 Oct 2009 06:26:17 -0700 (PDT)
In-Reply-To: <a5d587fb0910080426x767345cdtdc4d6ec37e0a9ae9@mail.gmail.com>
References: <ca0f59980909161355h35df69a8ra32ccc3b4b06a41f@mail.gmail.com>
	<a5d587fb0910061516p26f52c36s422622430b23080f@mail.gmail.com>
	<ca0f59980910062305o172369f6y62850882d28d2d85@mail.gmail.com>
	<a5d587fb0910070154o4f91a7efl23b036bb53e561e2@mail.gmail.com>
	<ca0f59980910070357w3fe3814ek2713d153e26d996d@mail.gmail.com>
	<a5d587fb0910070605n2257a457xb5babfafde8c6a6c@mail.gmail.com>
	<a5d587fb0910071413j36500d19h2e222f25d7edd92c@mail.gmail.com>
	<ca0f59980910072120x58315276x92e2598ec75dc7a3@mail.gmail.com>
	<ca0f59980910072221r73db3b7dq5a91c08a0e1b7fe0@mail.gmail.com>
	<a5d587fb0910080426x767345cdtdc4d6ec37e0a9ae9@mail.gmail.com>
Date: Thu, 8 Oct 2009 21:26:17 +0800
Message-ID: <ca0f59980910080626o30578ba8v319344963107dbfb@mail.gmail.com>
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
X-List-Received-Date: Thu, 08 Oct 2009 13:26:26 -0000

On Thu, Oct 8, 2009 at 7:26 PM, Michal Suchanek <hramrach@centrum.cz> wrote:
> I am not sure this is the right approach.
>
> Style writers should be free to style any widget without special
> support in the widget.

Hi,

The style property is parsed by the menu system, no special handling
for individual widgets.

>
> If there is special styling property it should not refer to a
> particular visual representation. They should specify the purpose of
> the widget and the style should decide how widgets of that type are
> visually realized.

In order to support this, I can just add recursive handling to the
style section, something like this:

screen { panel { style=dialog }}

style
{
  frame {
  }
  padding {
  }
  dialog {
    style=frame,padding
  }
}

-- 
Bean

gitgrub home: http://github.com/grub/grub/
my fork page: http://github.com/bean123/grub/


