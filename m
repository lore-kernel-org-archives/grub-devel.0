Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Naxp3-0000Ge-Ra
	for mharc-grub-devel@gnu.org; Fri, 29 Jan 2010 15:52:09 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Naxp1-0000F1-4Z
	for grub-devel@gnu.org; Fri, 29 Jan 2010 15:52:07 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Naxou-0000Bv-KL
	for grub-devel@gnu.org; Fri, 29 Jan 2010 15:52:04 -0500
Received: from [199.232.76.173] (port=56393 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Naxou-0000Bs-6Y
	for grub-devel@gnu.org; Fri, 29 Jan 2010 15:52:00 -0500
Received: from mail-fx0-f216.google.com ([209.85.220.216]:49874)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <hramrach@gmail.com>) id 1Naxot-000247-Mv
	for grub-devel@gnu.org; Fri, 29 Jan 2010 15:51:59 -0500
Received: by fxm8 with SMTP id 8so2844109fxm.26
	for <grub-devel@gnu.org>; Fri, 29 Jan 2010 12:51:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:from:date:x-google-sender-auth:message-id:subject:to
	:content-type:content-transfer-encoding;
	bh=3TaKYInx/x9JY5E31gcgLVnhvaH2EmX2E9BfcjB+J8w=;
	b=i66wEZZAMW/dszl6e0A3+HP/nKmQ3DkmzhMbPIUdTK7cgfHZxNe50bEgUnj0OQagE+
	9hHJ0iFhXggdymhUZCJ5vw8SE33B3ryK24f7y4vDWudmu5WAgzO2UJONNOUJcUG10G63
	CcNQvlZ15zmR0zQ1yd0+j93dqx6fwKimc50Ls=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:from:date
	:x-google-sender-auth:message-id:subject:to:content-type
	:content-transfer-encoding;
	b=T8G1IwBg3Xzr/Rr3a3GJfxjFR+kPB1cN7MACB9eQ/QL4bkNj9IW+TqCH2xI1YqqMb2
	k95kb3MvOv2BtMRkrER93ob4MQnTvE8Ro0QgKK5laF56ILwlg1waR0GynGOhhYJ5wCJH
	vZkkyix/892v5Mc5aqjwqFLV0hK4bBg8mTzko=
MIME-Version: 1.0
Sender: hramrach@gmail.com
Received: by 10.239.159.19 with SMTP id w19mr118969hbc.138.1264798318138; Fri, 
	29 Jan 2010 12:51:58 -0800 (PST)
In-Reply-To: <7709455.11264790717499.JavaMail.root@wombat>
References: <a5d587fb1001290902g3c031211v7e20c37219ffbfda@mail.gmail.com> 
	<7709455.11264790717499.JavaMail.root@wombat>
From: Michal Suchanek <hramrach@centrum.cz>
Date: Fri, 29 Jan 2010 21:51:38 +0100
X-Google-Sender-Auth: e9b52b23bff28bc3
Message-ID: <a5d587fb1001291251h29021076se7da982e86d1dc37@mail.gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Re: Grub2 on UEFI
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
X-List-Received-Date: Fri, 29 Jan 2010 20:52:07 -0000

On 29 January 2010 19:45,  <gburanov@gmail.com> wrote:

>
>>
>> =C2=A0>
>> =C2=A0>
>> =C2=A0>
>> =C2=A0> ?????????????????? If it possible to exit grub with EFI ERROR to=
 process loading the
>> =C2=A0> next loader?
>> =C2=A0>
>>
>>
>> =C2=A0> Exiting grub is in itself an error, an OS loader should never en=
d.
>> =C2=A0> So look for some quit command.
>>
>>
>> Why? I think it was in old BIOS times. EFI was a boot order concept, in =
one loader is failed, another
>> one is trying to boot.
>>
>> If the boot loader exited it has obviously not loaded any OS hence it
>> has failed.
>
> Here I disagree. In old BIOS times we got only one try to load OS - the M=
BR got the jump to the loader (lilo, grub, ntldr, whatever), and if the loa=
der fail - the whole booting it failed (however loader can "pass" execution=
 to another loader)
>
> Now, EFI has the concept or order =C2=A0of loaders. The EFI firmware load=
er has a list of loaders, if the first one (say grub) is failed, it will tr=
y next one (say Windows Boot Manager). So, Windows Boot Manager is executed=
 by EFI Firmware loader, not by the grub>

Yes, you said it yourself - if it has failed. So any time the loader
exits it is a failure.

>>
>>
>> =C2=B7 =C2=A0 =C2=A0 =C2=A0 =C2=A0 What about =C2=A0device names in grub=
2 for EFI? The problem =C2=A0is that
>> old device names were based on BIOS device names, and it seems that in E=
FI
>> it's not the same. For example, what disk is hd0?
>>
>> Unfortunately, the disk order is firmware specific and nothing can be
>> done about that. You should look at disk content or use UUIDs.
>
> Please, I need more info on it =3D)
> How can I identify the disk using disk content or UUID.
>
> For example, I got my kernel on NTFS partition and now smth like
>
> (hd2,1)/Loader/Kernel/vmlinux
>
> is written in grub config. Imagine that new disk is inserted oor new part=
ition is created, the booting will fail. For example I need to examine all =
partitions and if one has a dir structure /Loader/Kernel/vmlinux and/or UUI=
D ... - load the kernel. How can I do that? I can't find mych information o=
n the topic

You probably want the search command.

The Debian scripts produce something like this:

search --no-floppy --fs-uuid --set <some long string of
numbers,letters and dashes here>

In GNU/Linux (with modern udev) you get can see the UUID mapping in
/dev/disk/by-uuid.

Disk check tools also typically report it.

If you use MS tools it might be named and formatted slightly
differently, though.

Thanks

Michal


