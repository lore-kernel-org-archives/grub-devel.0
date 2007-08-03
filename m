Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IGseJ-0004MM-9W
	for mharc-grub-devel@gnu.org; Fri, 03 Aug 2007 04:36:43 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IGseI-0004MH-4i
	for grub-devel@gnu.org; Fri, 03 Aug 2007 04:36:42 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IGseG-0004M1-H8
	for grub-devel@gnu.org; Fri, 03 Aug 2007 04:36:41 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IGseG-0004Ly-AD
	for grub-devel@gnu.org; Fri, 03 Aug 2007 04:36:40 -0400
Received: from py-out-1112.google.com ([64.233.166.180])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1IGseF-0000Xg-W3
	for grub-devel@gnu.org; Fri, 03 Aug 2007 04:36:40 -0400
Received: by py-out-1112.google.com with SMTP id f31so1473701pyh
	for <grub-devel@gnu.org>; Fri, 03 Aug 2007 01:36:39 -0700 (PDT)
DKIM-Signature: a=rsa-sha1; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=TknSMMpmnJrj1E+yCk/wNVEqEfi3SnLRxQw9f6PPImAYSW+lourUZuoOcyqVNBrKjterrlC/BSWZ88gIVKBOj8SFc3FN/wlwKiRpjTg1ezXNyypphjTqF00wYoEmybXtcsHqNADdijSJ25D8JReysQ1QaaqQTw8VSMpZM6RIHK4=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=K7b7iw5E2zSMF+HL5Crx0HIJ2LOjvI5HMPd24slM1j4M3o86lb6tOpCn4B4qoegUsPcUGK/GZMELOkeEkadA7Izwdi90upx7gEWnp+z8MoLW7JY14seWNoFgTkQ8csUOzpFKGRIzB01xEyelNhHeziyH8KQNCTohd3OmZRrRxiA=
Received: by 10.65.126.16 with SMTP id d16mr4645312qbn.1186130199149;
	Fri, 03 Aug 2007 01:36:39 -0700 (PDT)
Received: by 10.64.48.11 with HTTP; Fri, 3 Aug 2007 01:36:39 -0700 (PDT)
Message-ID: <ca0f59980708030136hafbb0b8r27922dc932b8ad23@mail.gmail.com>
Date: Fri, 3 Aug 2007 16:36:39 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <87tzrh6o7z.fsf@xs4all.nl>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980707311310k402a851ew9e5aac020a473ee3@mail.gmail.com>
	<871welan0k.fsf@xs4all.nl>
	<ca0f59980708021110u23c89db6n82078ddd9aa9a972@mail.gmail.com>
	<87bqdp942j.fsf@xs4all.nl>
	<ca0f59980708021152m2a4d212dpb84ecdc8c9f94731@mail.gmail.com>
	<873az18z2n.fsf@xs4all.nl>
	<ca0f59980708021906m6260e390m9c060c136b052e8f@mail.gmail.com>
	<87tzrh6o7z.fsf@xs4all.nl>
X-Detected-Kernel: Linux 2.6 (newer, 2)
Subject: Re: NTFS file system driver (update 4)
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
X-List-Received-Date: Fri, 03 Aug 2007 08:36:42 -0000

On 8/3/07, Marco Gerards <mgerards@xs4all.nl> wrote:
> Bean <bean123ch@gmail.com> writes:
>
> > On 8/3/07, Marco Gerards <mgerards@xs4all.nl> wrote:
> >> Bean <bean123ch@gmail.com> writes:
> >>
> >> >> If you make these two changes and send in the patch, I'll commit the
> >> >> patch.
> >> >>
> >> >
> >> > Ok, this is the new patch.
> >>
> >> Committed.
> >>
> >
> > Thanks, but i don't see fs/ntfs.c in the cvs, do you forget to add it ?
>
> Yes, I forgot it, but now it is really committed.
>
> > As ntfs driver is done, i start to work on the scripting support. Does
> > the parser in the previous test program ok ?
>
> To be honest, I just didn't find the time yet :(.
>
> Actually, I hoped you could first update the other patch regarding
> scripting.  There was one part of the patch I didn't like.  If you can
> take that out, at least the other parts can be committed without much
> of a problem.

Which part ? Do you mean the new lexer code in grub_script_yylex2 ?

>
> About that other parser file?  Personally I don't like it if you would
> start from working from scratch on the parser.  The way ASTs and stuff
> are build now is just fine, although not perfect.  However, if you
> improve the current parsing rules that would be great.  I do not have
> much time today, so if I will not have the time today, I'll try to
> look after this weekend.
>

Yes, we can just use the parsing rules, AST and related stuff will
remain the same.

But I think the lexer code need to be changed, the current lexer will
break the following token:

"aa$BB"

into aa and $BB, but in fact, it should act as one.

-- 
Bean


