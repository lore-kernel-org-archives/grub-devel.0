Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K7Mdo-0005R3-Lo
	for mharc-grub-devel@gnu.org; Fri, 13 Jun 2008 23:41:24 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K7Mdm-0005PN-BH
	for grub-devel@gnu.org; Fri, 13 Jun 2008 23:41:22 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K7Mdl-0005P6-PT
	for grub-devel@gnu.org; Fri, 13 Jun 2008 23:41:21 -0400
Received: from [199.232.76.173] (port=33047 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K7Mdl-0005P3-MU
	for grub-devel@gnu.org; Fri, 13 Jun 2008 23:41:21 -0400
Received: from po-out-1718.google.com ([72.14.252.153]:45332)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1K7Mdl-00080d-8r
	for grub-devel@gnu.org; Fri, 13 Jun 2008 23:41:21 -0400
Received: by po-out-1718.google.com with SMTP id c31so8086586poi.1
	for <grub-devel@gnu.org>; Fri, 13 Jun 2008 20:41:19 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=H8nZYdkzYGHY+bPVSCK2UmR2gHuqK0C8ajnaiRfuiQI=;
	b=J1WeNHLvN5oY43IywmYTvbqhqFkb0glP8XQc0+JipRhpGwW+aweBAcbYJj6l/ATHnm
	d3NtUGjvBQtebQDKoR9pm3Grp5+TzvQq1W3As/vXQ+7czFcYC3skWb5RO1tlLpOuLI7X
	y5UnY5mSZT23C28bH/IonZsiO6XuWbeN03IaA=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=OA9AMHlvvN+RmpCz9axLWHnmXQ5OGVqXSM602jxNTgMCayDeIiJ4eD2NxwhF4N60l3
	VkcoZtbEaz2Abhoofc8yg9LIXVAgxUbzTz1x36FyTIW0vDDrYTV4jc90+cc6hsqQLMew
	dkuuydeLBFAgNFkZ4q5LNNBdd5Q0HnNmO/tAA=
Received: by 10.110.28.15 with SMTP id b15mr2231393tib.26.1213414878829;
	Fri, 13 Jun 2008 20:41:18 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Fri, 13 Jun 2008 20:41:18 -0700 (PDT)
Message-ID: <ca0f59980806132041v4bd62e6ch9feb69672bcbbe50@mail.gmail.com>
Date: Sat, 14 Jun 2008 11:41:18 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <200806140048.45062.okuji@enbug.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980805301327w7a5aa4c3n2b15777a15ef9032@mail.gmail.com>
	<ca0f59980805310509r1c066583ra5c6e71c795e8f58@mail.gmail.com>
	<20080531152125.GA14263@thorin> <200806140048.45062.okuji@enbug.org>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Environment block support for grub2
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
X-List-Received-Date: Sat, 14 Jun 2008 03:41:22 -0000

On Sat, Jun 14, 2008 at 6:48 AM, Yoshinori K. Okuji <okuji@enbug.org> wrote:
> On Saturday 31 May 2008 17:21:25 Robert Millan wrote:
>> On Sat, May 31, 2008 at 08:09:50PM +0800, Bean wrote:
>> > On Sat, May 31, 2008 at 7:39 PM, Robert Millan <rmh@aybabtu.com> wrote:
>> > > I think the method is sound;  what I'm complaining about (and it's not
>> > > something specific to your patch) is that we're referring to two
>> > > different things by the same name ("root"), and even put them in the
>> > > same variable.
>> > >
>> > > In the initialization phase, "root" is the device that contains our
>> > > GRUB directory.
>> > >
>> > > Afterwards, "root" is the device we're currently accessing (be it for
>> > > loading fonts, backgrounds, Linux images, whatever).
>> > >
>> > > If "root" means "just a placeholder for whatever device we're acessing
>> > > at the moment", then it would make sense, but in our code (i.e. in the
>> > > names we're giving to commands and functions) it's assumed to mean "the
>> > > device containing /boot/grub".
>> > >
>> > > So what do we want to do with this?  Should we have different variables
>> > > for each thing (and in that case, is "root" for initial stage or for
>> > > grub.cfg) or should we use "root" as a placeholder for any path
>> > > reference, and adjust our function names etc to reflect that?
>> >
>> > root is used in loaders as well, we shouldn't change its name. We
>> > could use another variable to store the root device at initial stage,
>> > it could actually be useful as it always points to the boot media.
>> > Perhaps we can name it "boot". What's your idea ?
>>
>> I'm fine with "boot".  I'm CCing Okuji;  would like to make sure he doesn't
>> have any objections (I think it was he who gave it this layout).
>
> "boot" is used for a command, so it is very confusing to use the same name for
> a variable. If you want to have this kind of variable, please find another
> name. I myself have no idea.

Hi,

No problem, I can find another name.

BTW, there are now two schemes for locating device at boot, the
environment block and robert's uuid device, which one do you favor, or
is there other scheme you prefer ?

-- 
Bean


