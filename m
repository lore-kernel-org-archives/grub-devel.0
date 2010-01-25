Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NZLDO-0005i4-KS
	for mharc-grub-devel@gnu.org; Mon, 25 Jan 2010 04:26:34 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NZLDM-0005gq-U7
	for grub-devel@gnu.org; Mon, 25 Jan 2010 04:26:33 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NZLDH-0005dh-ON
	for grub-devel@gnu.org; Mon, 25 Jan 2010 04:26:32 -0500
Received: from [199.232.76.173] (port=50256 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NZLDH-0005dY-Ij
	for grub-devel@gnu.org; Mon, 25 Jan 2010 04:26:27 -0500
Received: from mail-fx0-f215.google.com ([209.85.220.215]:38661)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <hramrach@gmail.com>) id 1NZLDH-0004Fg-6l
	for grub-devel@gnu.org; Mon, 25 Jan 2010 04:26:27 -0500
Received: by fxm7 with SMTP id 7so1598927fxm.8
	for <grub-devel@gnu.org>; Mon, 25 Jan 2010 01:26:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:from:date:x-google-sender-auth:message-id:subject:to
	:content-type:content-transfer-encoding;
	bh=TAZaw9QSERdrrlahGWqfwo2M4K8sQOINyFC6SK4gS50=;
	b=SR9C8EkurRq1y3kpzT90xdVCe598vY5ke6P0HO2XzGtQIkreozyptsQUZ5PabY0kHW
	dKcOyVMRNnXWwzJu/ywX8EZiUMuUCAhIjPJT1nVnbgiCo2cQP6gFFa9QINb/M/1OzF9O
	7+GShvZS+fAO6F5V83pUMk2b179sMK6pMytwc=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:from:date
	:x-google-sender-auth:message-id:subject:to:content-type
	:content-transfer-encoding;
	b=lONDROYJDmEEfGsztFaRkqWlPRksnGT0/YSu3kN6oO27YRZ8zVrr/JwuogbauDARPa
	C+p9tjPvjNuAaTFW2Ie94ljlUq/w9oar7UBo7fGTHA/XdoLyjySOHB+LLgnX+T0dPARL
	5hkHIwdVWTNmxkr8mR/Trgrw67Nfk7X9aUEaA=
MIME-Version: 1.0
Sender: hramrach@gmail.com
Received: by 10.239.136.18 with SMTP id f18mr694600hbf.64.1264411586084; Mon, 
	25 Jan 2010 01:26:26 -0800 (PST)
In-Reply-To: <20100125073709.GC13584@thorin>
References: <4B4F305D.3080200@gmail.com>
	<a5d587fb1001200343h7acabd82y77aaba4cb801dc87@mail.gmail.com> 
	<20100124190228.GA8204@thorin> <4B5CB61A.4080705@gmail.com> 
	<a5d587fb1001241529j2f467d78u876e34b2cb32617f@mail.gmail.com> 
	<20100125073709.GC13584@thorin>
From: Michal Suchanek <hramrach@centrum.cz>
Date: Mon, 25 Jan 2010 10:26:06 +0100
X-Google-Sender-Auth: ea335301ab68b532
Message-ID: <a5d587fb1001250126y1a0893b0l75aaf4393b05c50@mail.gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Multiboot video support
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 25 Jan 2010 09:26:33 -0000

2010/1/25 Robert Millan <rmh@aybabtu.com>:
> On Mon, Jan 25, 2010 at 12:29:41AM +0100, Michal Suchanek wrote:
>> 2010/1/24 Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com>=
:
>> > There is a big difference between orientation and the rest of fields:
>> > orientation is configuration variable whereas other fields are a
>> > hardware information. [...]
>>
>> Unlike font, background image or logos the orientation of the screen
>> is hardware property.
>
> I think nobody wants font, background image or logos to be part of the
> transferred data, as it's clearly overkill.

Well, it would be actually nice if people with specific needs (such as
large high-contrast fonts) could set this once for good. This would
improve usability greatly for them. However, propagating such setting
throughout the system is somewhat unrealistic given the multitude of
UI toolkits involved. Even if that was solved (or left to integrators
who want to support this feature) the problem is that in a complex
theme (which are planned for grub) you can no longer point at
particular font size, color and background color and say with
confidence this is what the user wants. We would be in the same boat
as Mozilla trying to determine "system colors" from the current GTK
theme and failing for odd themes (like a theme using black text and
background color and relying on background bitmap). Also there are
going to be multiple styles in a layout and it is not obvious which to
choose.

Thanks

Michal


