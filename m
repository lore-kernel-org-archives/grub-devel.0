Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MEmve-00049j-Cs
	for mharc-grub-devel@gnu.org; Thu, 11 Jun 2009 12:15:02 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MEmvc-00048F-Cc
	for grub-devel@gnu.org; Thu, 11 Jun 2009 12:15:00 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MEmvX-00044Y-8H
	for grub-devel@gnu.org; Thu, 11 Jun 2009 12:14:59 -0400
Received: from [199.232.76.173] (port=42427 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MEmvW-00044L-Re
	for grub-devel@gnu.org; Thu, 11 Jun 2009 12:14:54 -0400
Received: from mail-fx0-f217.google.com ([209.85.220.217]:35945)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MEmvV-0007wJ-1h
	for grub-devel@gnu.org; Thu, 11 Jun 2009 12:14:53 -0400
Received: by fxm17 with SMTP id 17so2241355fxm.42
	for <grub-devel@gnu.org>; Thu, 11 Jun 2009 09:14:51 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=A8ZJhJCBzED7USExVWaCdp6o1EZ2JZNd2pN75hzjUcY=;
	b=MjfVQ28h8P+WcSxaSJHYKalgSqspJt6GqCcQgK7onbbyfOSzN+Ace11tZdyk2YHiqR
	QextLwGBGbR6n7eyY+yqPXCxlVdKCiZQEp+mwPSIoiJWumIagUjEr5TzaKA+uZp0BH6H
	T9zO0GcA7nYpXMRhEh63CHLx2JNnBjo/1gKBw=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=sQYyaLwBSNdAIhz1zx9jsE26M7gsmbhhSehnv30m6QAKP4kTQHM5msD57+q/GIegTf
	v/uiIyYv1MzE3SJ3k5LdRUUvgeNFGwhWMnpUjyOcWIR4y3zAiGj4UziplZlu3E+CfNeA
	IhbQi8oQ5cAdsYRO5whP4qGC3mnbPw51eScqo=
MIME-Version: 1.0
Received: by 10.204.31.71 with SMTP id x7mr2668695bkc.2.1244736891025; Thu, 11 
	Jun 2009 09:14:51 -0700 (PDT)
In-Reply-To: <d7ead6de0906080440r467dce71y34131143294a7c92@mail.gmail.com>
References: <d7ead6de0906050727t9095bd7y801a8e317559648f@mail.gmail.com>
	<1244427041.2690.10.camel@mj>
	<d7ead6de0906080440r467dce71y34131143294a7c92@mail.gmail.com>
Date: Thu, 11 Jun 2009 18:14:50 +0200
Message-ID: <d7ead6de0906110914s440dd340xc5c50b74bc2f1c10@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] drivemap fixes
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
X-List-Received-Date: Thu, 11 Jun 2009 16:15:01 -0000

Committed

On Mon, Jun 8, 2009 at 1:40 PM, Vladimir 'phcoder'
Serbinenko<phcoder@gmail.com> wrote:
> On Mon, Jun 8, 2009 at 4:10 AM, Pavel Roskin<proski@gnu.org> wrote:
>> =A0Also, it would be great
>> if you specify, which exactly problems the patch fixes.
> You missed that part because it was in the previous drivemap thread.
> It fixes 2 problems: grub2 passes incorrect boot number and %dl not
> being restored after int 0x13
>>
>> As for the fixes to the handler, I think they should be submitted
>> separately.
> They were together because there have already been discussion about
> previous version of %dl fix
>>
>> --
>> Regards,
>> Pavel Roskin
>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> http://lists.gnu.org/mailman/listinfo/grub-devel
>>
>
>
>
> --
> Regards
> Vladimir 'phcoder' Serbinenko
>



--=20
Regards
Vladimir 'phcoder' Serbinenko


