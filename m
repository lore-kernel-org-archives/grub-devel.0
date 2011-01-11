Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PcXVR-0006iF-To
	for mharc-grub-devel@gnu.org; Tue, 11 Jan 2011 01:14:58 -0500
Received: from [140.186.70.92] (port=35958 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PcXVO-0006hQ-HV
	for grub-devel@gnu.org; Tue, 11 Jan 2011 01:14:55 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jordan.uggla@gmail.com>) id 1PcXVN-0006rp-Gw
	for grub-devel@gnu.org; Tue, 11 Jan 2011 01:14:54 -0500
Received: from mail-qy0-f169.google.com ([209.85.216.169]:44623)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jordan.uggla@gmail.com>) id 1PcXVN-0006rl-CN
	for grub-devel@gnu.org; Tue, 11 Jan 2011 01:14:53 -0500
Received: by qyk7 with SMTP id 7so2227496qyk.0
	for <grub-devel@gnu.org>; Mon, 10 Jan 2011 22:14:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:in-reply-to:references:from:date
	:message-id:subject:to:content-type;
	bh=xkZ3CIzcu/GwzrxD55Gft1j7UiCi7lwsOviILmZsXmM=;
	b=U0hKmzUBmp6oFBUaDUT3KT7uLr7FpLnwbzN0Xq0BXWeoCEX/2yJ7E2QlAC6+4sTe1K
	AXXc7g1nhd8GypceU/Y61r+99zEHDG4R7HMC5OaWVFZyXunkXM7vOodPRFmpeWWqSKwt
	oHf0D12w6qQFjPFId6Dmft8AkYMRNEbonsKQk=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:content-type;
	b=sr/AKcxExzSCFrf0QZWycZFFPEDFcPJjEmEZfCETl29Yw87PAtjY1gbSDWSJXxJx2n
	cOZloHYQP1AsGBBFxJV6xWgIQ6QtN3h7elATDwcka4LMSWM46byGCS3D+qj3P6Lwl+xw
	ktJ9LlT/u8Hxk19oErMOwFwf3Ke6b+aOlmJpo=
Received: by 10.229.240.66 with SMTP id kz2mr25717119qcb.233.1294726491143;
	Mon, 10 Jan 2011 22:14:51 -0800 (PST)
MIME-Version: 1.0
Received: by 10.220.29.5 with HTTP; Mon, 10 Jan 2011 22:14:30 -0800 (PST)
In-Reply-To: <AANLkTimoS74=OR9m_2xxQPHo1ogQ4Tv5i6+v85ufKXX=@mail.gmail.com>
References: <AANLkTinPjNVd4nvJL1zw1X2cUKJm0ZR+oF4z84Y9M24a@mail.gmail.com>
	<AANLkTikBRvtQbijUAJdatrVsU_WnHpO28ddmATxoB+KF@mail.gmail.com>
	<AANLkTimoS74=OR9m_2xxQPHo1ogQ4Tv5i6+v85ufKXX=@mail.gmail.com>
From: Jordan Uggla <jordan.uggla@gmail.com>
Date: Mon, 10 Jan 2011 22:14:30 -0800
Message-ID: <AANLkTi=co0P24D1QHDfHHK9kw330B0L0r0kxuxcJV40a@mail.gmail.com>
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
X-List-Received-Date: Tue, 11 Jan 2011 06:14:55 -0000

On Mon, Jan 10, 2011 at 7:39 PM, Matt Sturgeon <mttza1@gmail.com> wrote:
> Quick question though: How do I choose a theme?
>
> I tried (In Ubuntu Natty 11.04 - GRUB 1.99) setting GRUB_THEME to the
> theme.txt file (/boot/grub/themes/winter/theme.txt) of Colin Bennett's
> originonal "Winter" theme, which didnt work - am I doing something
> wrong there, is it Ubuntu or is the theme just outdated?

The theme is outdated. An updated version of it is included in the
themes.tar.gz I linked to.

-- 
Jordan Uggla (Jordan_U on irc.freenode.net)

