Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Naomd-0000iL-35
	for mharc-grub-devel@gnu.org; Fri, 29 Jan 2010 06:13:03 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NaomZ-0000ho-Tt
	for grub-devel@gnu.org; Fri, 29 Jan 2010 06:12:59 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NaomV-0000hR-0l
	for grub-devel@gnu.org; Fri, 29 Jan 2010 06:12:59 -0500
Received: from [199.232.76.173] (port=39222 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NaomU-0000hO-R4
	for grub-devel@gnu.org; Fri, 29 Jan 2010 06:12:54 -0500
Received: from mail-fx0-f216.google.com ([209.85.220.216]:43215)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <hramrach@gmail.com>) id 1NaomU-00014z-D4
	for grub-devel@gnu.org; Fri, 29 Jan 2010 06:12:54 -0500
Received: by fxm8 with SMTP id 8so2246997fxm.26
	for <grub-devel@gnu.org>; Fri, 29 Jan 2010 03:12:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:from:date:x-google-sender-auth:message-id:subject:to
	:content-type:content-transfer-encoding;
	bh=o8jQWl8gn+E0mUN6jg3KRpYHlaWOPIx0xhD2VUllKTs=;
	b=gQ7KuD3y+uFQdwqI3FzROo/Sa90nBqIRmNMDH+XyM4FoLE26+YBq8vQLGR4+krqAJv
	35BkI4EGajCUUXNhxtlsPrKtxTq3Aq0iTfDlNWrn8InEVSNpBZwB0wpue7bWv24DeMNV
	+cwPlxHBihJAvXLUR5ltItyew0TWJVkXFtCnE=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:from:date
	:x-google-sender-auth:message-id:subject:to:content-type
	:content-transfer-encoding;
	b=OBlxIEjsmhQWptIPLxPEZfSmNUp118FqDLHXoyKE/bSf9A6qGAyYxyfF1D9G428gMO
	ZA96lnmalxjCLCvzdwT19bU+kEzuBglYFfQ02zrNBpZmw95EHdwCD5WSbMHRNdHZBzaf
	q/uqshT8Ban9YR3Sdm4dEBW31tCE7mwHBSzUk=
MIME-Version: 1.0
Sender: hramrach@gmail.com
Received: by 10.239.167.66 with SMTP id f2mr56924hbe.143.1264763572132; Fri, 
	29 Jan 2010 03:12:52 -0800 (PST)
In-Reply-To: <41BA663C8B2F72499F48B0EF991C188E0479378002@RU-EXSTRCL1.ru.corp.acronis.com>
References: <41BA663C8B2F72499F48B0EF991C188E0479378002@RU-EXSTRCL1.ru.corp.acronis.com>
From: Michal Suchanek <hramrach@centrum.cz>
Date: Fri, 29 Jan 2010 12:12:32 +0100
X-Google-Sender-Auth: ceb9f39ac0281db6
Message-ID: <a5d587fb1001290312u56cafcafn4533a543454d1a88@mail.gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Grub2 on UEFI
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
X-List-Received-Date: Fri, 29 Jan 2010 11:13:00 -0000

On 29 January 2010 11:26, Georgy Buranov <Georgy.Buranov@acronis.com> wrote=
:
> Hello all.
>
>
>
> I am now researching GRUB2 working on UEFI and I can't figure out even ba=
sic
> things. There is not much documentation in Wiki, so any help is appreciat=
ed.
>
>
>
> Note: My UEFI implementation is on 64bit Intel Motherboard, so it differs
> from Apple's EFI
>
>
>
> The basic questions are:
>
>
>
> =C2=B7=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 What about chainlo=
ading in grub2? Does it support loading another
> EFI loader? Particularly, I want to load Windows Boot Manager (in term of
> EFI that's EFI file) from GRUB?

On Apple EFI I can chainload just fine, this should be no different on UEFI=
.

>
>
>
> =C2=B7=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 What about =C2=A0d=
evice names in grub2 for EFI? The problem=C2=A0 is that
> old device names were based on BIOS device names, and it seems that in EF=
I
> it's not the same. For example, what disk is hd0?

Unfortunately, the disk order is firmware specific and nothing can be
done about that. You should look at disk content or use UUIDs.

>
>
>
> =C2=B7=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 If it possible to =
exit grub with EFI ERROR to process loading the
> next loader?
>

Exiting grub is in itself an error, an OS loader should never end.
So look for some quit command.

Thanks

Michal


