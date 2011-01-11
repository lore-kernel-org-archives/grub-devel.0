Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PcUmS-0006NU-Pp
	for mharc-grub-devel@gnu.org; Mon, 10 Jan 2011 22:20:20 -0500
Received: from [140.186.70.92] (port=46223 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PcUmQ-0006N6-Fx
	for grub-devel@gnu.org; Mon, 10 Jan 2011 22:20:19 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jordan.uggla@gmail.com>) id 1PcUmP-00050U-AY
	for grub-devel@gnu.org; Mon, 10 Jan 2011 22:20:18 -0500
Received: from mail-qw0-f41.google.com ([209.85.216.41]:55417)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jordan.uggla@gmail.com>) id 1PcUmP-00050M-2m
	for grub-devel@gnu.org; Mon, 10 Jan 2011 22:20:17 -0500
Received: by qwa26 with SMTP id 26so19972285qwa.0
	for <grub-devel@gnu.org>; Mon, 10 Jan 2011 19:20:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:mime-version:received:in-reply-to
	:references:from:date:message-id:subject:to:content-type;
	bh=KT0dg3qE05r8PEhuJmKnWWYjxcCm4xEx36CfIlZCOxk=;
	b=qP/4KpNzCWL0eJabVnz0sueytcDhrpuCpcGNTVjh6TBuWSvFl75Vz7ZSKCC5Y/rQh9
	n/fqP/yrOpJDrROMRURAb/a7HIxSnrF28QhNI/gucrWfWzejH/hNnOt7a2FU/S7lK4GW
	zsmVAC3e+zdrfx8/UNP9IC8l/z1LaFIZl1hOA=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:content-type;
	b=IWGvabLVrmC3PdSpW4nkTtSGXYsTJ/E8pR68HtghGpSgpKQ3ft9Nh9+PD9TeGb6F5f
	YgrvouerS/1Gv7NXMhV22vX+33+gs7ZUPIXPHQ5YYLP9EVpzzgSepklDj6JSzfL8Ggmz
	ERz2CjHDO1O813qKtA3tV4I0YU9itsqIV8LbI=
Received: by 10.224.73.130 with SMTP id q2mr28062525qaj.160.1294716015150;
	Mon, 10 Jan 2011 19:20:15 -0800 (PST)
MIME-Version: 1.0
Received: by 10.220.29.5 with HTTP; Mon, 10 Jan 2011 19:19:55 -0800 (PST)
In-Reply-To: <AANLkTinPjNVd4nvJL1zw1X2cUKJm0ZR+oF4z84Y9M24a@mail.gmail.com>
References: <AANLkTinPjNVd4nvJL1zw1X2cUKJm0ZR+oF4z84Y9M24a@mail.gmail.com>
From: Jordan Uggla <jordan.uggla@gmail.com>
Date: Mon, 10 Jan 2011 19:19:55 -0800
Message-ID: <AANLkTikBRvtQbijUAJdatrVsU_WnHpO28ddmATxoB+KF@mail.gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Example theme mentioned in manual
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 11 Jan 2011 03:20:19 -0000

On Mon, Jan 10, 2011 at 5:00 PM, Matt Sturgeon <mttza1@gmail.com> wrote:
> Hi,
> I was looking atthe GRUB Manual (1.99) trying to work out how to install a
> theme, and I noticed in the first section of chapter 6 a
> "docs/example_theme" mentioned which I cannot find anyware. Ive looked in
> Bazaar repos, and downstream (Ubuntu) source/binary packages (I couldnt find
> the upstream source for 1.99).
>
> So, this could be a bug - example_theme not packaged - or it could be
> another - incorrect referance in manual.
>
> Also is there no official GRUB Theme? If I had an example_theme I'd be happy
> to develop an official theme.

An official GRUB theme would be great! For example themes see
http://download-mirror.savannah.gnu.org/releases/grub-extras/themes.tgz
as well as http://apebox.org/wordpress/linux/261/. Make sure to be
careful about the licence of any components of the theme (images,
required fonts, etc).

-- 
Jordan Uggla (Jordan_U on irc.freenode.net)

