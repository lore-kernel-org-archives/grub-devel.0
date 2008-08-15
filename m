Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KU0mw-0000uK-6g
	for mharc-grub-devel@gnu.org; Fri, 15 Aug 2008 11:00:26 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KU0mt-0000ty-VO
	for grub-devel@gnu.org; Fri, 15 Aug 2008 11:00:24 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KU0ms-0000te-8E
	for grub-devel@gnu.org; Fri, 15 Aug 2008 11:00:23 -0400
Received: from [199.232.76.173] (port=52836 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KU0ms-0000tb-5U
	for grub-devel@gnu.org; Fri, 15 Aug 2008 11:00:22 -0400
Received: from ti-out-0910.google.com ([209.85.142.187]:29735)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1KU0mr-0007n2-GF
	for grub-devel@gnu.org; Fri, 15 Aug 2008 11:00:22 -0400
Received: by ti-out-0910.google.com with SMTP id u5so449737tia.10
	for <grub-devel@gnu.org>; Fri, 15 Aug 2008 08:00:18 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=VtOV3jFBdGRNTo2ySgInpM6pPtoTjhj4MpyQKboghWI=;
	b=EUhaLg5P+7OOLQ9Dgh65USfzkmH5N8OWVqdn8C6uMgX5FhpAHfoGZq/Bujukbbpt3O
	xnTe6+brbk0W5wWtjxolCz6QtVorODsQFW7kyJHifVLNPDjUdaV0gNMVIe1PlMhzP0J6
	s9C/JrBecwm3beAOr5Qh9S/Pik2eQBtT2OQ8s=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=any1CK+msGHAm/XXQtSoWzVsjwa7dd0oD3O2cxaQ6wdEp1wmRQxpBCb3N3zR5p7r5b
	bdL5HXa/B/HU0GQNTOUHoWsd3mdmrnLl409UTOzNwZ1dX2jcAfnHOduZ70D7Zfzlasmb
	KorKjWEGS5TT2pr1wgx0unpsqI93hGOkAq5pA=
Received: by 10.110.63.6 with SMTP id l6mr2518896tia.4.1218812418085;
	Fri, 15 Aug 2008 08:00:18 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Fri, 15 Aug 2008 08:00:17 -0700 (PDT)
Message-ID: <ca0f59980808150800x52a852bdh56a5b2216cd6f7c3@mail.gmail.com>
Date: Fri, 15 Aug 2008 23:00:17 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <1218812167.4705.11.camel@fz.local>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <1218732044.8610.2.camel@fz.local>
	<1218810370.4406.20.camel@fz.local> <87myjemj4k.fsf@xs4all.nl>
	<1218812167.4705.11.camel@fz.local>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [Fwd: Re: Bug#495049: grub-pc: does not boot because module
	"normal" is not loaded]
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
X-List-Received-Date: Fri, 15 Aug 2008 15:00:24 -0000

On Fri, Aug 15, 2008 at 10:56 PM, Felix Zielcke <fzielcke@z-51.de> wrote:
> Hello Marco,
>
> Am Freitag, den 15.08.2008, 16:46 +0200 schrieb Marco Gerards:
>
>> Perhaps he simply clicked on "newest version" without bothering to
>> make sure?  I can image such things just happen...
>
> Right your not a Debian guy ;)
>
> -- Package-specific info:
> [...]
>
> Because of this I can be sure that he used the `reportbug' or maybe the
> `reportbug-ng' program/script
> I don't know anything about the -ng version except that's it's graphical
> instead of console.
>
> At least for `reportbug' I can say that it luckly get's the version
> number from `dpkg'.
> You don't need to find the version out yourself, or even have to choose
> from a list.
> But the whole things `reportbug' sends to the Debian BTS is shown in
> your favourite editor where you have to add your actual bug report
> before it get's send to bugs.debian.org
> I hope he's just not that intelligent to choose the right severity or
> make a correct bug report.
> Hopefully he wasn't that smart to change the version number `reportbug'
> put in the report.
>
> Maybe he installed an earlier version and used grub-install only on that
> i.e. real GRUB is outdated, but the report was made after the grub-pc
> package was updated to that version.
>
> I really hope that it's just his fault instead of that GRUB still has a
> bug which can lead to this fd0 problem :((

Hi,
On Fri, Aug 15, 2008 at 10:26 PM, Felix Zielcke <fzielcke@z-51.de> wrote:
> Am Donnerstag, den 14.08.2008, 18:40 +0200 schrieb Felix Zielcke:
>> Hello,
>>
>> anyone has an idea why grub itself fails to switch from rescue to normal
>> mode, but just `insmod normal; normal' does work?
>>
>> For me this doestn't make any sense at all.
>>
>> If you want to see the initial report:
>> http://bugs.debian.org/495049
>
> Now finally he said that GRUB fails to rescue mode with "unknown device
> fd0"
> At least I didn't need to ask for this.
> Maybe Robert has an idea about this and he sees the Debian bugreport
> anyway.
> With cross installing and so this fd0 problem was already topic on here
> and I even had it myself.
> But I haven't an idea about this anymore.
> I thought that this shouldn't happen anymore?
> And he reported against newest lenny version where this changes were
> included by Robert and me.

Hi,

Just like raid, lvm needs to scan all device. I think this is caused
when it try to open (fd0), and fails. The grub_errno is not cleared,
it's carried out and cause the rescue shell. I think we can improve
the test of (fd0) so that it won't appear in machine that don' t have
floppy, or reset grub_errno in lvm scan code when error occurs.

-- 
Bean


