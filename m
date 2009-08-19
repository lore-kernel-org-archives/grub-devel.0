Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mduka-0007Zx-Vt
	for mharc-grub-devel@gnu.org; Wed, 19 Aug 2009 19:39:29 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MdukZ-0007ZP-WC
	for grub-devel@gnu.org; Wed, 19 Aug 2009 19:39:28 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MdukZ-0007Z7-B5
	for grub-devel@gnu.org; Wed, 19 Aug 2009 19:39:27 -0400
Received: from [199.232.76.173] (port=45106 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MdukZ-0007Yr-3v
	for grub-devel@gnu.org; Wed, 19 Aug 2009 19:39:27 -0400
Received: from fg-out-1718.google.com ([72.14.220.157]:3655)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <hramrach@gmail.com>) id 1MdukY-0001Cw-Md
	for grub-devel@gnu.org; Wed, 19 Aug 2009 19:39:26 -0400
Received: by fg-out-1718.google.com with SMTP id 22so1085429fge.7
	for <grub-devel@gnu.org>; Wed, 19 Aug 2009 16:39:25 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:date:x-google-sender-auth:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=dIXefrRcTAQ8oCOPlJkRYjfvog/syykbLO1py05XlgE=;
	b=jDUcCDSGm6KBajhDVYhoVnKv25ihGM9OucJ+CiuE/+UuTV1m9ZnTrgseCUQZ6XofIr
	XyeA7shrWMBuMsF5ZV74s84xvlpXyd+vGRK4Mfo0uJsZtHTQPTTXenB7qdfuhEm+yXDG
	JV/xY/hmePbO/oNB5gJ7ME2CxCpxIuKMcd8mw=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=tMW3/NL31H5Bw6Ztg+wVXDvOmXmgaxsKZ23n+b/B7N0bBO2XRWp6Fu+Xshq5f/YRfM
	vE+CtkrJw7MIthMnfxEQNxOcNYWL88m7+ltnqN5dwln1jE/O2kFbFHWwuKpIJj7s2jXM
	HWYtWR9oKe1GiO4z1KFGvv/105qxxkCpxq2GI=
MIME-Version: 1.0
Sender: hramrach@gmail.com
Received: by 10.86.254.11 with SMTP id b11mr4597567fgi.62.1250725165349; Wed, 
	19 Aug 2009 16:39:25 -0700 (PDT)
In-Reply-To: <d7ead6de0908191400m17bc23dfn344fb657608e93eb@mail.gmail.com>
References: <4A8BDB5B.5000407@labri.fr>
	<d7ead6de0908191137p515fb213s6ae3504e26e5b86c@mail.gmail.com>
	<4A8C4F85.80102@duboucher.eu>
	<d7ead6de0908191228g7f1d30f7m474301616fe8539b@mail.gmail.com>
	<4A8C5CF7.9090408@duboucher.eu>
	<d7ead6de0908191322g2d00583el6d5087d24fe980c2@mail.gmail.com>
	<4A8C6293.7030102@duboucher.eu>
	<a5d587fb0908191342g6149980y29690c33edd6da2d@mail.gmail.com>
	<4A8C674E.4020401@duboucher.eu>
	<d7ead6de0908191400m17bc23dfn344fb657608e93eb@mail.gmail.com>
Date: Thu, 20 Aug 2009 01:39:25 +0200
X-Google-Sender-Auth: d85eea8ca01e6094
Message-ID: <a5d587fb0908191639i7a41fab4qd7fb9350fbda81d4@mail.gmail.com>
From: Michal Suchanek <hramrach@centrum.cz>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: TPM support status ?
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
X-List-Received-Date: Wed, 19 Aug 2009 23:39:28 -0000

2009/8/19 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>:
> On Wed, Aug 19, 2009 at 10:57 PM, Duboucher Thomas<thomas@duboucher.eu> w=
rote:
>> -----BEGIN PGP SIGNED MESSAGE-----
>> Hash: SHA1
>>
>> Michal Suchanek a =C3=A9crit :
>>>>> Without threat model we're speaking placebo.
>>>>>
>>>> Stoned Bootkit?
>>>
>>> Coreboot can prevent that as well as TPM can.
>>>
>>
>> Coreboot can be "stoned" as easily as your MBR since you can easily
>> rewrite the MBR from the software. On MB that does not support online
>> overwriting, you may require physical access (but since you already have
>> to do some dirt work to replace your RO BIOS, that is not really difficu=
lt).
> You can remove TPM too

That would remove the keys, too. And the chips are designed to erase
them in this case because then you could copy your media files from
one device to other and not buy media for each device separately.

But the bios on most boards is removable and/or upgradeable in place
so you can do the same with TPM+BIOS as you could with coreboot+any
crypto you choose but you get much fewer options in the case of
TPM+BIOS.

Thanks

Michal


