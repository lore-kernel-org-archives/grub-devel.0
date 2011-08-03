Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1QoZVl-0003g1-Vr
	for mharc-grub-devel@gnu.org; Wed, 03 Aug 2011 07:21:17 -0400
Received: from eggs.gnu.org ([140.186.70.92]:52425)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rmh.aybabtu@gmail.com>) id 1QoZVj-0003fZ-Rv
	for grub-devel@gnu.org; Wed, 03 Aug 2011 07:21:16 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <rmh.aybabtu@gmail.com>) id 1QoZVj-0004rp-0L
	for grub-devel@gnu.org; Wed, 03 Aug 2011 07:21:15 -0400
Received: from mail-iy0-f169.google.com ([209.85.210.169]:35990)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rmh.aybabtu@gmail.com>) id 1QoZVi-0004rf-Te
	for grub-devel@gnu.org; Wed, 03 Aug 2011 07:21:14 -0400
Received: by iyb14 with SMTP id 14so1054804iyb.0
	for <grub-devel@gnu.org>; Wed, 03 Aug 2011 04:21:13 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=KPWFhaq+AOvh0lYYh9RLecHjUf8bvyZ9iiwcmvPhDqs=;
	b=m9HrwZWK/w9HO1rgWevFfjoEaU5Z6ZSk4nBzfvMRJTXVfDzYm8L4t5LmF/azn4KDpE
	kJ6YpBH/CEnnzQsCIXGWf6GM/LvosQGEKA50h+OitM8fWNx0RuPhUrE4yg1eV8aUFdmQ
	PfvmOOZqBs7mZEzGDOzxbqmUeodAgnHIawpcQ=
MIME-Version: 1.0
Received: by 10.42.161.1 with SMTP id r1mr3615810icx.448.1312370473823; Wed,
	03 Aug 2011 04:21:13 -0700 (PDT)
Sender: rmh.aybabtu@gmail.com
Received: by 10.42.178.73 with HTTP; Wed, 3 Aug 2011 04:21:13 -0700 (PDT)
In-Reply-To: <20110726161932.GB3028@riva.dynamic.greenend.org.uk>
References: <20110726131229.GA30427@riva.dynamic.greenend.org.uk>
	<20110726152502.GA3028@riva.dynamic.greenend.org.uk>
	<4E2EE59C.8080305@gmail.com>
	<20110726161932.GB3028@riva.dynamic.greenend.org.uk>
Date: Wed, 3 Aug 2011 13:21:13 +0200
X-Google-Sender-Auth: 4MUMmLXKkDPGqa8Wr50K01m0WJ0
Message-ID: <CAOfDtXMa8qAzvbSnLd+jSuLFBMpCNPESkpwj0=z4kC1XQ6kfSA@mail.gmail.com>
Subject: Re: Loongson 2E boot failure
From: Robert Millan <rmh@gnu.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.210.169
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 03 Aug 2011 11:21:16 -0000

2011/7/26 Colin Watson <cjwatson@ubuntu.com>:
>> Looks like memory allocations are wrong. Try hardcoding heap at e.g.
>> 81000000-82000000
>
> Sorry, I've not had to mess with this before. =C2=A0Can you point me to w=
hat
> I'd need to change to hardcode a specific heap region?

Try replacing grub_machine_mmap_iterate() with something like:

grub_err_t
grub_machine_mmap_iterate (grub_memory_hook_t hook)
{
  hook (0x81000000, 82000000, GRUB_MEMORY_AVAILABLE);
  return GRUB_ERR_NONE;
}

--=20
Robert Millan

