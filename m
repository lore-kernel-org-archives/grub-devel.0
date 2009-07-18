Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MSFoV-0003DN-5P
	for mharc-grub-devel@gnu.org; Sat, 18 Jul 2009 15:43:19 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MSFoS-0003Ao-Mk
	for grub-devel@gnu.org; Sat, 18 Jul 2009 15:43:16 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MSFoO-000398-7p
	for grub-devel@gnu.org; Sat, 18 Jul 2009 15:43:16 -0400
Received: from [199.232.76.173] (port=46821 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MSFoO-000392-4y
	for grub-devel@gnu.org; Sat, 18 Jul 2009 15:43:12 -0400
Received: from mail-pz0-f202.google.com ([209.85.222.202]:39702)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1MSFoN-0003m0-Q0
	for grub-devel@gnu.org; Sat, 18 Jul 2009 15:43:11 -0400
Received: by pzk40 with SMTP id 40so1074103pzk.14
	for <grub-devel@gnu.org>; Sat, 18 Jul 2009 12:43:11 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=8uReDPE0ewMTT0Poqt451UZZutPWRBv/QJbWn/f/PMk=;
	b=qC4JL43a26z5McG8wfkfCz47AOYemUw9Wx94VpRTX213K2N+/rxGvwwCMMq9HsjX30
	VIJ9A1tIOEzMeZHpxGa40N6wfHUtDYbmycAlIxmAcGZx4p30AwkaNtLYdUOk8R7NjrrF
	apLtFR7gz+DxTsPrc9fJKzNozE7m9CpUr2SdU=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=qhBbZbjuLzfC/SlCIAQXadzXe94S840l6vWFT1gH2H6WxAE4yEPPf9z6Dys0ExFApw
	sZ+CPzYK70cSYgAdmGedhkpF13OqvSgTlLRLUxCk+DpdoToAhoZwmpPx9CRWgzZRodGS
	QLUgHDf/El/6jdwVp2DSAQW5oYf+3JN2xCsSA=
MIME-Version: 1.0
Received: by 10.114.185.8 with SMTP id i8mr4008891waf.85.1247946190538; Sat, 
	18 Jul 2009 12:43:10 -0700 (PDT)
In-Reply-To: <20090718191114.GK8867@thorin>
References: <ca0f59980907180711v43dd94d9ya9241873c8bd3f17@mail.gmail.com>
	<20090718191114.GK8867@thorin>
Date: Sun, 19 Jul 2009 03:43:10 +0800
Message-ID: <ca0f59980907181243r6fec6becl8042851e0c88f3b3@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Bug fix for LVM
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
X-List-Received-Date: Sat, 18 Jul 2009 19:43:16 -0000

On Sun, Jul 19, 2009 at 3:11 AM, Robert Millan<rmh@aybabtu.com> wrote:
> On Sat, Jul 18, 2009 at 10:11:19PM +0800, Bean wrote:
>> =A0 =A0 =A0}
>>
>> =A0 =A0grub_raid_rescan ();
>> + =A0grub_lvm_fini ();
>> + =A0grub_lvm_init ();
>
> This is aside from this patch, but I don't see the purpose of this
> grub_raid_rescan() function. =A0It's in raid.mod but only used by
> grub-fstest, so at least it should be #ifdef'ed out, but looking at
> what it does, it seems very ad-hoc. =A0It basically amounts to the
> same you're doing with grub_lvm_fini() and grub_lvm_init(). =A0Could
> you fix this while at it?

This is required. As raid and lvm scan device in init function, but
grub-fstest uses loopback device, which hasn't been setup in
grub_init_all. This code rescan raid and lvm, otherwise there won't be
available.

>> + =A0if (print =3D=3D PRINT_ABSTRACTION)
>> + =A0 =A0{
>> + =A0 =A0 =A0char buf[30];
>
> This is a buffer overflow waiting to happen. =A0Please use asprintf(), th=
is
> will help you avoid the "&buf[1]" hack.
>
>> + =A0 =A0 =A0grub_disk_memberlist_t list =3D NULL, tmp;
>> + =A0 =A0 =A0int is_lvm =3D 0;
>> + =A0 =A0 =A0int is_raid =3D 0;
>
> I think you can add const qualifier in the is_lvm one.
>
>> + =A0 =A0 =A0is_lvm =3D (dev->disk->dev->id =3D=3D GRUB_DISK_DEVICE_LVM_=
ID);
>> + =A0 =A0 =A0is_raid |=3D (dev->disk->dev->id =3D=3D GRUB_DISK_DEVICE_RA=
ID_ID);
>
> No need for logic OR here.

Ok.

--=20
Bean


