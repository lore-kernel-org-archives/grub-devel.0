Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MdTMy-00010b-Gq
	for mharc-grub-devel@gnu.org; Tue, 18 Aug 2009 14:25:16 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MdTMw-0000zS-KT
	for grub-devel@gnu.org; Tue, 18 Aug 2009 14:25:14 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MdTMv-0000z4-5e
	for grub-devel@gnu.org; Tue, 18 Aug 2009 14:25:14 -0400
Received: from [199.232.76.173] (port=48497 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MdTMv-0000z1-0J
	for grub-devel@gnu.org; Tue, 18 Aug 2009 14:25:13 -0400
Received: from fg-out-1718.google.com ([72.14.220.156]:56058)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <hramrach@gmail.com>) id 1MdTMu-0003JV-Jz
	for grub-devel@gnu.org; Tue, 18 Aug 2009 14:25:12 -0400
Received: by fg-out-1718.google.com with SMTP id 22so860327fge.7
	for <grub-devel@gnu.org>; Tue, 18 Aug 2009 11:25:11 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:date:x-google-sender-auth:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=cnuE5/P2k91q3F1KJTFfuko4CFnukJ7vE6D/qu8SdnQ=;
	b=gJQmeM69Z5F0SV86ILITuq+uYJcQhaU8gK5UbxUc4IdiY89fchkwKQC7LnuLU1+fQK
	/xBfmzVqyu0SDB97TMvkCqVcY8vO3Se5rydn2F3bpEkQkTVirOEvPsQPgxubzbSKRbhC
	YrZfMN9hV/LOm+k1Y2vIJZxxeiPXSjXG3PKNA=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=jTLPzI/N9PFX9Z1qTjPQvYQvTQgyR3Z1Ksm2lascAsDRZ/J3OScxLpMubj7gu6Fj15
	BPtZmelaNOiStjnKHvpwqptXBhJtJZ1ZafL49n/5URiw6F98e/AM6KxLcRwLGK56n+3I
	yY7B7NH7xl0aIyQBROsjcgdGER1TVWV+Lsnn4=
MIME-Version: 1.0
Sender: hramrach@gmail.com
Received: by 10.86.251.6 with SMTP id y6mr3447446fgh.24.1250619910982; Tue, 18 
	Aug 2009 11:25:10 -0700 (PDT)
In-Reply-To: <1250618990.3601.1.camel@fz.local>
References: <1244022215.3429.17.camel@fz.local> <1244062540.20653.11.camel@mj>
	<1244067102.3407.51.camel@fz.local>
	<1244579094.3477.18.camel@fz.local>
	<20090611210904.xhw8ky4io0sck8cw-cebfxv@webmail.spamcop.net>
	<1250232280.3572.0.camel@fz.local> <1250618299.3810.17.camel@mj>
	<1250618990.3601.1.camel@fz.local>
Date: Tue, 18 Aug 2009 20:25:10 +0200
X-Google-Sender-Auth: e24ee8ddf1630559
Message-ID: <a5d587fb0908181125i5d19ac02p9d284bcf83bdbc80@mail.gmail.com>
From: Michal Suchanek <hramrach@centrum.cz>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: grub-mkconfig fails on every non i386-pc because of gfxterm/vbe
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
X-List-Received-Date: Tue, 18 Aug 2009 18:25:15 -0000

2009/8/18 Felix Zielcke <fzielcke@z-51.de>:
> Am Dienstag, den 18.08.2009, 13:58 -0400 schrieb Pavel Roskin:
>> On Fri, 2009-08-14 at 08:44 +0200, Felix Zielcke wrote:
>> > Am Donnerstag, den 11.06.2009, 21:09 -0400 schrieb Pavel Roskin:
>> > > Quoting Felix Zielcke <fzielcke@z-51.de>:
>> > >
>> > > >> So you would prefer something like the attached patch?
>> > > >> Though then we'll need to tell people to explicit enable gfxterm.
>> > > >
>> > > > Pavel? Seems like you missed my mail.
>> > >
>> > > No, it's still in my INBOX. =C2=A0The patch looks reasonable, but I =
didn't
>> > > have a chance to test it yet.
>> > >
>> >
>> > So what do we do know with this?
>> > If we're going to make gfxterm not the default then I think it would b=
e
>> > good to have this changed before 1.97 is released.
>>
>> You are right.
>>
>> I have applied your patch, as there were no objections. =C2=A0Sorry that=
 it
>> took so long.
>>
>
> No problem. Thanks for directly commiting it.
> Now I only need to talk with Robert how we deal with this change in
> Debian now, so we don't get many complaints :)

Just add the option into the defaults file on i386 and amd64.

Should be easy to check and fix up when building the package.

The package upgrade should offer the option to update the config. At
worst the users will see console only if they refuse the update.

Thanks

Michal


