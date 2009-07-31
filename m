Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MWogD-0004Fi-8b
	for mharc-grub-devel@gnu.org; Fri, 31 Jul 2009 05:45:37 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MWogA-0004Fb-Ml
	for grub-devel@gnu.org; Fri, 31 Jul 2009 05:45:34 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MWog5-0004FP-L1
	for grub-devel@gnu.org; Fri, 31 Jul 2009 05:45:34 -0400
Received: from [199.232.76.173] (port=50496 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MWog5-0004FL-EW
	for grub-devel@gnu.org; Fri, 31 Jul 2009 05:45:29 -0400
Received: from mail-fx0-f226.google.com ([209.85.220.226]:40078)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MWog4-0005ub-Um
	for grub-devel@gnu.org; Fri, 31 Jul 2009 05:45:29 -0400
Received: by fxm26 with SMTP id 26so165296fxm.42
	for <grub-devel@gnu.org>; Fri, 31 Jul 2009 02:45:28 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=xlliWgXveHepcyNgIkN8WgcEvsAXRC4mkH2xCvew0wk=;
	b=Bj2Ew5AVJKkOSwmnxU420nsvLANBdqIJNXsX33AeBqrkNCiSKNUL69lNoVtJ0jdOqy
	7n7/nLJxGGZb+1ZKHoPV5YGoDJOhkxeYXG+dv3Oo4p4o4v5EEj4ujkmNidSrKeuGr2Fn
	zKxgUMxOJ0bffbKbZdm02kq0nChuNkzVzS2ko=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=ayBq5wBw/ue2bLPkz7vE7gSVbwaIR9/iMVWXA/eTpuW8WL4jyceZU1gNDOe690Sh+7
	BNcXvRwjO21vmS68HeVaNQqSvm2B/B46W8IZS8dR0ItBbJ6kzEdCSPjj+P6Zp5LqI/XH
	L69YrWjovDTLLtC5HtswtXsqYl3Ye87HXPQeg=
MIME-Version: 1.0
Received: by 10.204.57.67 with SMTP id b3mr2579823bkh.99.1249033527938; Fri, 
	31 Jul 2009 02:45:27 -0700 (PDT)
In-Reply-To: <275d99b10907310137t3ca4bed2j6a149005fff75e34@mail.gmail.com>
References: <4a72a4e8.a353f10a.36ee.ffffd7c8SMTPIN_ADDED@mx.google.com>
	<275d99b10907310137t3ca4bed2j6a149005fff75e34@mail.gmail.com>
Date: Fri, 31 Jul 2009 11:45:27 +0200
Message-ID: <d7ead6de0907310245i78d9d811q7b83098adc6a24fd@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Grub-devel Digest, Vol 65, Issue 108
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
X-List-Received-Date: Fri, 31 Jul 2009 09:45:34 -0000

On Fri, Jul 31, 2009 at 10:37 AM, Battail
Yannick<yannick.battail@gmail.com> wrote:
>> Am Donnerstag, den 30.07.2009, 11:45 -0400 schrieb Pavel Roskin:
>>> On Thu, 2009-07-30 at 15:05 +0200, adrian15 wrote:
>>> > Felix Zielcke escribi=C4=82=C5=82:
>>> > > I think the currently under development part can be now removed.
>>> > > Or would it be better to wait for the 1.97 release? (which hopefull=
y
>>> > > comes before December)
>>> > That would be nice because Debian freezes at December.
>>>
>>> I don't see anything wrong with being "under development". =C2=A0I hope=
 that
>>> GRUB 2 will be under development even after the 1.97. =C2=A0I don't see=
 how
>>> Debian can have any problem with that.
>>>
>>
>> Well to me it just sounds that isn't at all usable for an average user
>> and not that it's actively developed.
>> IIRC Colin Watson from the debian-installer team even told me this when
>> I asked first about changing the grub2 instead of grub-legacy template
>> in grub-installer. That says still that grub2 is experimental software.
>> But okay if we want to keep it and d-i team refuses to change that just
>> because of that part in the grub2 website, then I just accept that.
>>
>
> We should say that version 1.97 is stable and version 1.98 is in developm=
ent.
This is to be decided by maintainer
>
> Why GRUB two is in version one dot ninety seven not version two dot ... ?
>
Because 2.0 is our first goal and now we're at (2.0 - 0.035)
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



--=20
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


