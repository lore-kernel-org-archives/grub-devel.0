Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LSeqP-0004WJ-26
	for mharc-grub-devel@gnu.org; Thu, 29 Jan 2009 16:54:41 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LSeqN-0004TR-CF
	for grub-devel@gnu.org; Thu, 29 Jan 2009 16:54:39 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LSeqM-0004QT-6q
	for grub-devel@gnu.org; Thu, 29 Jan 2009 16:54:38 -0500
Received: from [199.232.76.173] (port=60027 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LSeqM-0004QC-3a
	for grub-devel@gnu.org; Thu, 29 Jan 2009 16:54:38 -0500
Received: from ug-out-1314.google.com ([66.249.92.172]:23025)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <florian.idelberger@gmail.com>) id 1LSeqL-0002Px-Jc
	for grub-devel@gnu.org; Thu, 29 Jan 2009 16:54:37 -0500
Received: by ug-out-1314.google.com with SMTP id 36so671334uga.17
	for <grub-devel@gnu.org>; Thu, 29 Jan 2009 13:54:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:date:x-google-sender-auth:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=SzNZGZYdQG1V6UP4BUTrFMNM0XPkNovzyeA2TFuUoac=;
	b=cIzna+uid1dGjRLvL8E4sOyhcz1wQT/NtPGS7M3FTSpWQiuIqNps/kOiO8/FPxNgir
	6lkHfSFdLYb4ur77GRECuJ+RPcRBAAPLH7knGQp6X7AgNN7jRfwlOdNg2zHa+rO1CTyw
	k2rJemeTKYO0QWR4c0bopagtnRSAsq6OhsQ7w=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=DJ+OmJ56XhZgiWXMHrJgYlxYNwstdJlSeJbdMvAw0L5a9pKhT5mCmAMLsjB3p+/vIh
	pJh9d2TkI0zNgbzNwYH7rtB74Lt+6cF/KK8EkTw0Wx9No9Alo/Apqyybv8TZEqjH9XvA
	qbYI21Pv8ljBio1x6JE+XLTNsnD5Y5i+hRthI=
MIME-Version: 1.0
Sender: florian.idelberger@gmail.com
Received: by 10.86.95.20 with SMTP id s20mr324393fgb.43.1233266074545; Thu, 29 
	Jan 2009 13:54:34 -0800 (PST)
In-Reply-To: <4982231D.3090007@nic.fi>
References: <2f271b430901291323r75371ec9u59a2dbf4884e6e8d@mail.gmail.com>
	<4982231D.3090007@nic.fi>
Date: Thu, 29 Jan 2009 22:54:34 +0100
X-Google-Sender-Auth: 2314961804aa80ea
Message-ID: <acc911d90901291354y7de69b43lc3dd96bfdb60bfcc@mail.gmail.com>
From: step21 <flo@terrorpop.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: The ponderings of a newbie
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
X-List-Received-Date: Thu, 29 Jan 2009 21:54:39 -0000

google mail and a filter to label each mailing list seperately,
normally related messages are kept together in a "conversation"



On Thu, Jan 29, 2009 at 10:43 PM, Vesa J=E4=E4skel=E4inen <chaac@nic.fi> wr=
ote:
> Jay Sullivan wrote:
>> 1) Mailing lists:
>>
>> I'm wanting to avoid asking questions that have already been answered, a=
nd
>> I'd like to keep up on current issues with grub2, so I'd like to try to =
keep
>> the grub-devel mailing list sorted...but I'm clueless.
>> First of all, is it strange of me to ask, What email managers are everyo=
ne
>> using?  I'm more of a forum guy, so I find mailing lists hard to work wi=
th,
>> and I'm hoping someone can clue me in on an email application that handl=
es
>> mailing lists properly.  For example, on a forum, you can clearly see wh=
ich
>> messages were responses to which questions.  But I can see the benefit o=
f a
>> mailing list, as everyone can use their own mail handlers... but I've tr=
ied
>> to research things like sendmail, and my my brain nearly exploded.  Is t=
here
>> a simple solution?
>
> Thunderbird + Threaded view for folder
>
> Automatically filter mailing lists to own folders
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>


