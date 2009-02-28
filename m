Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LdDDy-0002ie-Na
	for mharc-grub-devel@gnu.org; Fri, 27 Feb 2009 19:38:38 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LdDDx-0002fJ-0e
	for grub-devel@gnu.org; Fri, 27 Feb 2009 19:38:37 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LdDDv-0002bn-Do
	for grub-devel@gnu.org; Fri, 27 Feb 2009 19:38:36 -0500
Received: from [199.232.76.173] (port=33651 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LdDDv-0002bU-5G
	for grub-devel@gnu.org; Fri, 27 Feb 2009 19:38:35 -0500
Received: from rv-out-0708.google.com ([209.85.198.243]:57292)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bique.alexandre@gmail.com>) id 1LdDDu-0004pG-N8
	for grub-devel@gnu.org; Fri, 27 Feb 2009 19:38:34 -0500
Received: by rv-out-0708.google.com with SMTP id f25so1481383rvb.6
	for <grub-devel@gnu.org>; Fri, 27 Feb 2009 16:38:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=UZZRuWShdevniRntTtn80Yem5mT+t29hDpVQeQ3UBqA=;
	b=ochtSa3EGJcHigrCk0sPJUyj3UpNfK8DFqmwjWqkqHxO0G7zYeDQ0UPtUY/5OqBBpI
	78YH0sjsZm/8elPlbN8UDakWYPTvU9eU/VNQgVtHbSn2orWpkhYhM6uvLM/oexkiJiNh
	jwZyQDyzpbKXOZSREy1IkAnmy4sPVz/+aZAD4=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=R2wZWCX/6u9M4fLlOmT3SrBXetXybvVrzqPlDcoYewiyrL0cb6ItCcKmn76bjhSmfB
	DivAV2T3yDLskcIPh0BzEmLaHSacg/dYV9Mjqs7pyacF0ElpbqSPUMInRPWoA8p9HkFu
	Qfq/GdwxGqe4yHUzLFdNlxoSuYYJnOFnVMMI4=
MIME-Version: 1.0
Received: by 10.142.242.8 with SMTP id p8mr1569277wfh.25.1235781513258; Fri, 
	27 Feb 2009 16:38:33 -0800 (PST)
In-Reply-To: <49A88626.4060904@t-online.de>
References: <5d3bb3090902260840y49d4a519hf8012d992306176@mail.gmail.com>
	<5d3bb3090902260849k6e0e7550n918b07b144aaf7c5@mail.gmail.com>
	<49A88626.4060904@t-online.de>
Date: Sat, 28 Feb 2009 00:38:33 +0000
Message-ID: <5d3bb3090902271638w374aca5bv9cf82dda221151a9@mail.gmail.com>
From: Alexandre Bique <bique.alexandre@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] make install on windows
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
X-List-Received-Date: Sat, 28 Feb 2009 00:38:37 -0000

On Sat, Feb 28, 2009 at 12:32 AM, Christian Franke
<Christian.Franke@t-online.de> wrote:
>
> Alexandre Bique wrote:
>>
>>
>>>
>>> Hi,
>>>
>>> On windows with cygwin or mingw, when i do make install, it installs
>>> linux elf32 files instead of windows *.exe.
>>>
>>> Here is a patch to install the right file depending on $(EXEEXT).
>>>
>>> Thank you.
>>>
>>
>> Ooouuuppss, there is a little mistake : $(EXEXT) instead of $(EXEEXT).
>> Take the new patch.
>>
>>
>
>> --- Makefile.in =C2=A0 =C2=A0(revision 2001)
>> +++ Makefile.in =C2=A0 =C2=A0(working copy)
>> @@ -222,14 +222,14 @@
>> =C2=A0 =C2=A0 =C2=A0 $(INSTALL_DATA) $$dir$$file $(DESTDIR)$(pkgdatadir)=
/$$dest; \
>> =C2=A0 =C2=A0 done
>> =C2=A0 =C2=A0 $(mkinstalldirs) $(DESTDIR)$(bindir) $(DESTDIR)$(mandir)/m=
an1
>> - =C2=A0 =C2=A0@list=3D'$(bin_UTILITIES)'; for file in $$list; do \
>> + =C2=A0 =C2=A0@list=3D'$(bin_UTILITIES:=3D$(EXEEXT))'; for file in $$li=
st; do \
>> =C2=A0 =C2=A0 =C2=A0 if test -f "$$file"; then dir=3D; else dir=3D"$(src=
dir)/"; fi; \
>> =C2=A0 =C2=A0 =C2=A0 dest=3D"`echo $$file | sed 's,.*/,,' | sed '$(trans=
form)'`"; \
>
> This is not necessary on Cygwin. Its /usr/bin/install handles the .exe is=
sue itself, such that most existing Makefiles work OOTB.
>
> Please make sure that /usr/bin/install and no other install is found in t=
he PATH.

Ok i will check it tomorow or monday.

--
Alexandre Bique


