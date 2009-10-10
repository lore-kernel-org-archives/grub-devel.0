Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mwkpv-00015W-9m
	for mharc-grub-devel@gnu.org; Sat, 10 Oct 2009 18:54:51 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mwkps-00012P-GA
	for grub-devel@gnu.org; Sat, 10 Oct 2009 18:54:48 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mwkpq-0000zL-R0
	for grub-devel@gnu.org; Sat, 10 Oct 2009 18:54:47 -0400
Received: from [199.232.76.173] (port=38202 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mwkpq-0000zC-Jx
	for grub-devel@gnu.org; Sat, 10 Oct 2009 18:54:46 -0400
Received: from fg-out-1718.google.com ([72.14.220.153]:18534)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <hramrach@gmail.com>) id 1Mwkpq-0000IU-5e
	for grub-devel@gnu.org; Sat, 10 Oct 2009 18:54:46 -0400
Received: by fg-out-1718.google.com with SMTP id 16so102854fgg.12
	for <grub-devel@gnu.org>; Sat, 10 Oct 2009 15:54:43 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:date:x-google-sender-auth:message-id:subject:from:to
	:content-type; bh=28P7BP3NjlrO1mtD4ktmDSQwt1WArTuZ8GbIq9F+Zac=;
	b=liuVmkx3cYRorhx/igsBfS8X3tjlZgIlaJA5jR/E72lTQxvVrqBssk1+BCofIQPDgt
	HksIT10nd7YJUC2kxnDBk6Rp7GZCCvC9DzGxXAaO94zjWUsAgcBiORHPX28qhM8eUtmh
	qotX08oVuCuSb/e3WGCK/07q4pvLj1/Y/ubpQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type;
	b=Pf11abEvqvK56Wtgde30RX+D+E2iQIohrpqx1GUhai3clcxJX94ei8NrZJ3Q6/upkI
	EFm55aKZxnZrmr/552Tu2f1oxiuO1nm3iSeYg6trKGH2tEoUzibh1i61gjXUUPP+N5w7
	fwpmKNg7LujP7o1T48Zv3VaERjFYIBzUVUHdk=
MIME-Version: 1.0
Sender: hramrach@gmail.com
Received: by 10.86.158.5 with SMTP id g5mr3829665fge.32.1255215283761; Sat, 10 
	Oct 2009 15:54:43 -0700 (PDT)
In-Reply-To: <ca0f59980910101221o79b203f8o792c2b4c31e63c5f@mail.gmail.com>
References: <ca0f59980909161355h35df69a8ra32ccc3b4b06a41f@mail.gmail.com>
	<ca0f59980910090917l5ad9ddeey23184d4f1f2ecb12@mail.gmail.com>
	<a5d587fb0910090929h31e816fj35766f5b1917b5c6@mail.gmail.com>
	<ca0f59980910090948y7a3a179cjfc165ec49d19b767@mail.gmail.com>
	<a5d587fb0910091027k3744e2e7wd6944b9c10197614@mail.gmail.com>
	<ca0f59980910091132q5df64f9clcbd3f8aa3d709d34@mail.gmail.com>
	<a5d587fb0910091341v1b1f96ddwa4b6262972a16e8e@mail.gmail.com>
	<ca0f59980910092043u6cf7568dl37129a7bd58b0c33@mail.gmail.com>
	<a5d587fb0910100422p1b6e9d4bh7a8f2de181726b32@mail.gmail.com>
	<ca0f59980910101221o79b203f8o792c2b4c31e63c5f@mail.gmail.com>
Date: Sun, 11 Oct 2009 00:54:43 +0200
X-Google-Sender-Auth: 7409e5bbed55899c
Message-ID: <a5d587fb0910101554v4475265le2a45465b5b9fa5d@mail.gmail.com>
From: Michal Suchanek <hramrach@centrum.cz>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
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
X-List-Received-Date: Sat, 10 Oct 2009 22:54:49 -0000

Hello

2009/10/10 Bean <bean123ch@gmail.com>:
> Hi,
>
> Update:
>
> Add command menu_start, menu_popup, menu_toggle_mode and menu_refresh.

This is very good, it's possible to run something with the menu now.


I wonder why the popup menu shows on the same screen as the main menu.
AFAIK it is impossible to return to the main menu without closing the
popup first. There does not seem to be any protection from the popup
overlapping the main menu (which would be ugly) and if there were the
main menu would needlessly occupy space in case the popup contained
more content (think the long help texts that distributions include in
syslinux).

I suggest that the popup should replace the "screen" element and when
it is closed the previous screen should be restored. It might be nice
to include the command line as the first screen under the main menu.


Is it possible to include the menu in the main config file?

I am not sure this would be that much useful because a font is
required for menu in graphics mode anyway so there are very few cases
when a single file would be enough. It might be nice for people who do
have text mode, though.


The terminal is somewhat odd.

The tab character does not seem to work in the terminal. When I write
"ls (" and press tab nothing happens.

Pressing space (or any other key) in text mode seems to draw the
terminal cursor all over the terminal area momentarily.

Pressing backspace at the prompt (when there is nothing typed or
everything is already deleted) seems to break the terminal.

When I type help it waits some seconds and then shows like 2/3-screen
of text. This is because scrolling always brings last line somewhere
into 2/3 of the screen and leaves the last 1/3 blank. I know gfxterm
is already slow but the new terminal seems even slower. The new
terminal does not even show the scrolled part of the text at all. This
would be useful if we had less/more. It is true the scrolling in
gfxterm is abysmally slow but at least it shows the text.


Thanks

Michal


