Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PhQiE-0003zb-Vc
	for mharc-grub-devel@gnu.org; Mon, 24 Jan 2011 13:00:23 -0500
Received: from [140.186.70.92] (port=39189 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PhQiC-0003zM-Kz
	for grub-devel@gnu.org; Mon, 24 Jan 2011 13:00:21 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <alberich2k5@gmail.com>) id 1PhQiB-00024g-2A
	for grub-devel@gnu.org; Mon, 24 Jan 2011 13:00:20 -0500
Received: from mail-iy0-f169.google.com ([209.85.210.169]:59484)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <alberich2k5@gmail.com>) id 1PhQiA-00024M-VO
	for grub-devel@gnu.org; Mon, 24 Jan 2011 13:00:19 -0500
Received: by iyj17 with SMTP id 17so5161004iyj.0
	for <grub-devel@gnu.org>; Mon, 24 Jan 2011 10:00:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:content-type:content-transfer-encoding;
	bh=ArPohsdSfJ3kWjTB26Ffg95YNkEAGuBOqrcbH0Q32RM=;
	b=RXlSkVTZ/av4Eg/jwf5zchnEMbsJsp7BKAL2sH8CbPv83bUM0jrrw6FLoX7oufwvKM
	BptW2YdY0oVmLx+Ir6EZXUhKCvVYw7HCP7WzrNlt4xT8pe9NTB6FTRYcXYniSMn7oE8N
	2APOJjqOUCmeM6ei3WwI3HNuYIsLHhj2C6+WA=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=NJekRI2hdp6NYBO6f+9EdJzqB2ccA76h7xA85WNcKURMwKIODZHVSO4rV+v1HKU8a2
	xBJp6kFfrtTx35cAZeoilElpRqaKOtwBR76JiOTvsvZ8DUcQIzVsTohENrsujCDcmxto
	tzRdAi0nYFYnM87kEUb5xSvFJQO7lbu0vzkjA=
MIME-Version: 1.0
Received: by 10.231.31.131 with SMTP id y3mr5151772ibc.179.1295892018140; Mon,
	24 Jan 2011 10:00:18 -0800 (PST)
Received: by 10.231.35.129 with HTTP; Mon, 24 Jan 2011 10:00:18 -0800 (PST)
In-Reply-To: <4D3DB112.2000008@gmail.com>
References: <AANLkTimVNo5GNY8m6b6cAFtSAt0HVithfy2tPOWQB+2P@mail.gmail.com>
	<4D3DB112.2000008@gmail.com>
Date: Mon, 24 Jan 2011 19:00:18 +0100
Message-ID: <AANLkTim=PT0CxvxjLXqa6BJa+SQcUp3_kFGnweBvrtiW@mail.gmail.com>
From: Alberich de megres <alberich2k5@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-7
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: GRUB_THEME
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
X-List-Received-Date: Mon, 24 Jan 2011 18:00:21 -0000

I try put it on 00_header and after that grub-mkconfig but nothing happend.



2011/1/24 Vladimir '=F6-coder/phcoder' Serbinenko <phcoder@gmail.com>:
> On 01/24/2011 04:43 PM, Alberich de megres wrote:
>> Hi again!
>>
>> I'm trying to set up a theme on grub 1.99
>> But i cannot get nothing more than the usual text baset menu.
>>
>> I tired setting GRUB_THEME, =A0set theme=3D"path_to_theme.txt", end some
>> other but nothing happened.
>>
> You need to activate gfxterm as well:
> GRUB_TERMINAL_OUTPUT=3Dgfxterm
>> Can anyone pointme how to load themes on grub?
>>
>> thanks!
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> http://lists.gnu.org/mailman/listinfo/grub-devel
>>
>>
>
>
> --
> Regards
> Vladimir '=F6-coder/phcoder' Serbinenko
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>

