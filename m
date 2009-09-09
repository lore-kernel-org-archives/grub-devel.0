Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MlOiy-0008RY-F8
	for mharc-grub-devel@gnu.org; Wed, 09 Sep 2009 11:04:44 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MlOiw-0008Pe-Lb
	for grub-devel@gnu.org; Wed, 09 Sep 2009 11:04:42 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MlOiw-0008PF-3g
	for grub-devel@gnu.org; Wed, 09 Sep 2009 11:04:42 -0400
Received: from [199.232.76.173] (port=47672 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MlOiv-0008P7-UN
	for grub-devel@gnu.org; Wed, 09 Sep 2009 11:04:42 -0400
Received: from fg-out-1718.google.com ([72.14.220.154]:56784)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <hramrach@gmail.com>) id 1MlOiv-0008MT-Dq
	for grub-devel@gnu.org; Wed, 09 Sep 2009 11:04:41 -0400
Received: by fg-out-1718.google.com with SMTP id 22so2012700fge.12
	for <grub-devel@gnu.org>; Wed, 09 Sep 2009 08:04:35 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:date:x-google-sender-auth:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=C01eVE65+u9rks+nX/ilPmAt+wgdXjebUsg0xu+3ygY=;
	b=FE3qpEBZrqWEoZxM9++UVLBzZvgHpfT4B2jxKYBvWGEY66s34gMrvA/be0+uHaeM4W
	vw5jSDWcDCXijXG+XgXk8Pl/vIc1UyeqMIAeZ2t8bbOFHGKVSjfj0iWjMVH0dC0oADN4
	6Looklg3f78cOnQuyEO1CEadUr6TgoyVzDGaU=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=yHlpFO+RJKzUz7Hh1psrZvKDJ87r0VKc3QMrXqiYp2ozuniwA+mGSV3PFOFxeUExf+
	rTBaExaUXhl2Dbr0CskgU9Mo6dMZSwZ7hCnoQFIJ3YFIGHdbFEIouYcJIYX/5cUMHh43
	bwAxd2L4RaC//JSJchCE12XtbmJMwGGN7SltQ=
MIME-Version: 1.0
Sender: hramrach@gmail.com
Received: by 10.86.17.4 with SMTP id 4mr183252fgq.13.1252508675804; Wed, 09 
	Sep 2009 08:04:35 -0700 (PDT)
In-Reply-To: <1252505468.2998.16.camel@fz.local>
References: <4AA7B690.20909@gmail.com> <1252505468.2998.16.camel@fz.local>
Date: Wed, 9 Sep 2009 17:04:35 +0200
X-Google-Sender-Auth: f2d8ab486fea5dda
Message-ID: <a5d587fb0909090804o5ea8dcebke002718e1ad1d7d3@mail.gmail.com>
From: Michal Suchanek <hramrach@centrum.cz>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: PXEgrub development on grub2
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
X-List-Received-Date: Wed, 09 Sep 2009 15:04:43 -0000

HEllo

2009/9/9 Felix Zielcke <fzielcke@z-51.de>:
> Am Mittwoch, den 09.09.2009, 17:07 +0300 schrieb Lars Nooden:
>> I see that all new work is on Grub2. =C2=A0What timeline is there for
>> bringing the pxegrub functionality forward to grub2 from legacy grub?
>>
>> Regards
>> -Lars
>>
>
> I don't know what pxegrub can do, but GRUB 2 has PXE support:
> http://grub.enbug.org/PXEBOOT
>

This would suffice for reading config and/or default from tftp so the
boot selection can be changed remotely on systems that have PXE.

Is it possible to do something similar on systems that do not have PXE
(ie systems without PXE BIOS or Apple EFI)?

Thanks

Michal


