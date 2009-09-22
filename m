Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mq7JV-0006jQ-Eu
	for mharc-grub-devel@gnu.org; Tue, 22 Sep 2009 11:29:57 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mq7JT-0006jL-Ru
	for grub-devel@gnu.org; Tue, 22 Sep 2009 11:29:55 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mq7JT-0006j9-E8
	for grub-devel@gnu.org; Tue, 22 Sep 2009 11:29:55 -0400
Received: from [199.232.76.173] (port=37992 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mq7JT-0006j6-Bl
	for grub-devel@gnu.org; Tue, 22 Sep 2009 11:29:55 -0400
Received: from fg-out-1718.google.com ([72.14.220.155]:48177)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <hramrach@gmail.com>) id 1Mq7JT-0001vN-1L
	for grub-devel@gnu.org; Tue, 22 Sep 2009 11:29:55 -0400
Received: by fg-out-1718.google.com with SMTP id 22so1289785fge.12
	for <grub-devel@gnu.org>; Tue, 22 Sep 2009 08:29:54 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:date:x-google-sender-auth:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=Yq5ey/Ex96fYUp/+1lSSt0rkL5tvYj0gex74iiaSShw=;
	b=BwoOD7CAn3s4I/tEDRYki3tn//UD760ugpJgxhP08KkQUvwC/5sxzgbMW7eFT9R6z7
	rV6M9Go1tGR4RtEn8GnkKVRpTc0HKFbNnFRwNJNuS71590Ru6oYwXMf8wuYW9q1ZH0l0
	CidTe4Ngr/0Xsbbn7qxdCPQ9SU24kTL5CkLL8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=ZG7Mpe33VRJVP6IRp0bK942UqXKnBWYDQL46pFfWeD6slvxSHrSeu6jnnKsjKUjYsL
	CZHu5oqWBzBRSIWp6Z2FfOc4fCvjIkxveXVvWjWkXzrG5eMuzxw7WX1DkWrz54KcIcTu
	SzLavKdPXvk0hD7JwZpQwh1Z6BNqQ9bUV/MKs=
MIME-Version: 1.0
Sender: hramrach@gmail.com
Received: by 10.86.234.9 with SMTP id g9mr970078fgh.39.1253633394193; Tue, 22 
	Sep 2009 08:29:54 -0700 (PDT)
In-Reply-To: <4AB8EA28.5010209@zbh.uni-hamburg.de>
References: <4AB65A8C.9020809@zbh.uni-hamburg.de> <4AB689CA.3030404@gmail.com>
	<4AB7C750.3050200@zbh.uni-hamburg.de>
	<4AB7ECDD.8030007@zbh.uni-hamburg.de>
	<a5d587fb0909220701x20395bd9k2917cbc9b9a43a5c@mail.gmail.com>
	<4AB8E0DE.4040908@zbh.uni-hamburg.de>
	<a5d587fb0909220741x17843680p11ddcab190ca4e64@mail.gmail.com>
	<4AB8EA28.5010209@zbh.uni-hamburg.de>
Date: Tue, 22 Sep 2009 17:29:54 +0200
X-Google-Sender-Auth: 1f3f6e3afc282713
Message-ID: <a5d587fb0909220829g6ba446d7p20f8dd67291d4467@mail.gmail.com>
From: Michal Suchanek <hramrach@centrum.cz>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Grub2 and Efi (MacBook 5,1)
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
X-List-Received-Date: Tue, 22 Sep 2009 15:29:56 -0000

2009/9/22 Stefan Bienert <bienert@zbh.uni-hamburg.de>:
>>>> =C2=A0timeout=3D10
>>>>
>>>> menuentry "Gentoo Linux 3 NOAGB NOEFI" {
>>>> =C2=A0 =C2=A0 root=3D(hd1,3)
>>>> =C2=A0 =C2=A0 loadbios /boot/vbios.bin /boot/int10.bin
>>>> =C2=A0 =C2=A0 linux /boot/kernel-2.6.27-gentoo-r8-n root=3D/dev/sda4 v=
ideo=3Defifb
>>>> agp=3Doff noefi
>>>> }
>>>>
>>>> menuentry "MacOSX" {
>>>> =C2=A0root=3D(hd1,2)
>>>> =C2=A0chainloader /usr/standalone/i386/boot.efi
>>>> }
>>
>> I would just boot with video=3Defifb, no bioses, and no X.
>>
>> For me X sort of works with agp and no bios but I guess this is quite
>> dependent on the graphics type.
>>
>> Thanks
>>
>> Michal
>
> I tried changing my menu entries vie 'e' in the menu. Nothing works,
> only with video=3Defifb, without noefi and all other sorts of
> combinations. Could it be that I need some different video=3D...?
> The last line of my boot-attempts is always something like "Video line
> length".

Not likely, the only video that reasonably works without a bios is efifb.

On the other hand, if you boot with a video bios and with noefi you
might get away with something like vga=3Dnormal, vga=3Dask  or
video=3Dvesafb or something like video=3Dvga16fb.

Unfortunately. grub refuses to pass on vga=3Dask for me.

I am not sure what vbios is supposed to do for you. There is also the
question when the graphics card is switched to vga. Normally the
kernel expects the card to be in vga state so it should be probably
done by grub.

Thanks

Michal


