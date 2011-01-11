Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PcV5C-0007Zb-Og
	for mharc-grub-devel@gnu.org; Mon, 10 Jan 2011 22:39:42 -0500
Received: from [140.186.70.92] (port=38378 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PcV5A-0007ZW-Sm
	for grub-devel@gnu.org; Mon, 10 Jan 2011 22:39:41 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <mttza1@gmail.com>) id 1PcV59-0008JP-NO
	for grub-devel@gnu.org; Mon, 10 Jan 2011 22:39:40 -0500
Received: from mail-qw0-f41.google.com ([209.85.216.41]:43087)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mttza1@gmail.com>) id 1PcV59-0008JL-Hx
	for grub-devel@gnu.org; Mon, 10 Jan 2011 22:39:39 -0500
Received: by qwa26 with SMTP id 26so19983416qwa.0
	for <grub-devel@gnu.org>; Mon, 10 Jan 2011 19:39:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:received:in-reply-to
	:references:date:message-id:subject:from:to:content-type;
	bh=J/T/pqImLdgXNREMAA2Kl64kT8G64tdwbBOVmFbQBck=;
	b=GSzZIeMu9pk28WUc85XL308VdE1mYglvnihWLxQ5oZgb0ymBbZccSUXZH2rmwCdYAz
	HQPPGwEysIgdbLlfpYZYyb6jciT5i+wTTLonr63Fow20HO/ilZMSNuDj2kU/dFpU/jTo
	zyaqXxMB0szFIAHgoo7NdxpiCVqEhwJqN/UvE=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=aQBRgkBEEu3f2xsDB8IwacE6dCDt8l4gGX03m2kHoR2iFT0Nao3BJ33C3czVGtUQyc
	rOHp6iVnolzgHfNCjOOFjxaRZkfs1C6eMdXQ5LJny3UntnkcmpGlhHnNQ0z9GCJ+eUtx
	NgNuZKH2BOFAPYrVL6c1evW7SJfeqC/PTlGg8=
MIME-Version: 1.0
Received: by 10.224.3.4 with SMTP id 4mr6491941qal.127.1294717179016; Mon, 10
	Jan 2011 19:39:39 -0800 (PST)
Received: by 10.220.168.200 with HTTP; Mon, 10 Jan 2011 19:39:38 -0800 (PST)
In-Reply-To: <AANLkTikBRvtQbijUAJdatrVsU_WnHpO28ddmATxoB+KF@mail.gmail.com>
References: <AANLkTinPjNVd4nvJL1zw1X2cUKJm0ZR+oF4z84Y9M24a@mail.gmail.com>
	<AANLkTikBRvtQbijUAJdatrVsU_WnHpO28ddmATxoB+KF@mail.gmail.com>
Date: Tue, 11 Jan 2011 03:39:38 +0000
Message-ID: <AANLkTimoS74=OR9m_2xxQPHo1ogQ4Tv5i6+v85ufKXX=@mail.gmail.com>
From: Matt Sturgeon <mttza1@gmail.com>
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
X-List-Received-Date: Tue, 11 Jan 2011 03:39:41 -0000

Quick question though: How do I choose a theme?

I tried (In Ubuntu Natty 11.04 - GRUB 1.99) setting GRUB_THEME to the
theme.txt file (/boot/grub/themes/winter/theme.txt) of Colin Bennett's
originonal "Winter" theme, which didnt work - am I doing something
wrong there, is it Ubuntu or is the theme just outdated?

Thanks - oh and as far as licencing, just GPL it, or are other
licences more applicable for artwork?

On 11 January 2011 03:19, Jordan Uggla <jordan.uggla@gmail.com> wrote:
> On Mon, Jan 10, 2011 at 5:00 PM, Matt Sturgeon <mttza1@gmail.com> wrote:
>> Hi,
>> I was looking atthe GRUB Manual (1.99) trying to work out how to install a
>> theme, and I noticed in the first section of chapter 6 a
>> "docs/example_theme" mentioned which I cannot find anyware. Ive looked in
>> Bazaar repos, and downstream (Ubuntu) source/binary packages (I couldnt find
>> the upstream source for 1.99).
>>
>> So, this could be a bug - example_theme not packaged - or it could be
>> another - incorrect referance in manual.
>>
>> Also is there no official GRUB Theme? If I had an example_theme I'd be happy
>> to develop an official theme.
>
> An official GRUB theme would be great! For example themes see
> http://download-mirror.savannah.gnu.org/releases/grub-extras/themes.tgz
> as well as http://apebox.org/wordpress/linux/261/. Make sure to be
> careful about the licence of any components of the theme (images,
> required fonts, etc).
>
> --
> Jordan Uggla (Jordan_U on irc.freenode.net)
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>

