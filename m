Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RO2YX-0006SA-Ev
	for mharc-grub-devel@gnu.org; Wed, 09 Nov 2011 02:26:45 -0500
Received: from eggs.gnu.org ([140.186.70.92]:38728)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <l.anzinger@gmail.com>) id 1RO2YU-0006NJ-CS
	for grub-devel@gnu.org; Wed, 09 Nov 2011 02:26:43 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <l.anzinger@gmail.com>) id 1RO2YS-0000me-VP
	for grub-devel@gnu.org; Wed, 09 Nov 2011 02:26:42 -0500
Received: from mail-qy0-f176.google.com ([209.85.216.176]:33898)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <l.anzinger@gmail.com>) id 1RO2YS-0000mS-TA
	for grub-devel@gnu.org; Wed, 09 Nov 2011 02:26:40 -0500
Received: by qyk29 with SMTP id 29so1652120qyk.0
	for <grub-devel@gnu.org>; Tue, 08 Nov 2011 23:26:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:content-type:content-transfer-encoding;
	bh=nPythxuCfDwrMtVWfuGQZyWmYt68DKre9LdNWD1U82o=;
	b=aw8N1lj7ced6mzpNtJEXTVNRvXHg/PrAJdzDqJhvrPgRC098R7Dt/ULFyzDKulZeVF
	MuIsFSJi16atPeZXjT2CWMvlFzOe42yQ61jFpkQryJ2E91BKWVOXh1XiN5Vk7Zo8riio
	jPB/FehdQDY1E24EPw2xZloWPXWnwoJmFVBOM=
Received: by 10.229.66.159 with SMTP id n31mr51224qci.55.1320823598457; Tue,
	08 Nov 2011 23:26:38 -0800 (PST)
MIME-Version: 1.0
Received: by 10.229.51.135 with HTTP; Tue, 8 Nov 2011 23:26:17 -0800 (PST)
In-Reply-To: <alpine.GSO.2.00.1111082210170.9801@oretfbsg>
References: <alpine.GSO.2.00.1111082154140.9801@oretfbsg>
	<alpine.GSO.2.00.1111082210170.9801@oretfbsg>
From: Lukas Anzinger <l.anzinger@gmail.com>
Date: Wed, 9 Nov 2011 08:26:17 +0100
Message-ID: <CACB1Aevdps9OR85g=dKa81--TKw2kDUOMt=GZ5VpDdeZFoKstA@mail.gmail.com>
Subject: Re: 64-bit UEFI build is broken
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.216.176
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
X-List-Received-Date: Wed, 09 Nov 2011 07:26:43 -0000

I also encountered the same problem when I tried to build Debian
packages out of trunk.

http://lists.gnu.org/archive/html/grub-devel/2011-10/msg00048.html

Answer from Vladimir:
http://lists.gnu.org/archive/html/grub-devel/2011-11/msg00016.html

I have not tried the suggested workaround from Vladimir yet, though.

Regards,

Lukas

On Wed, Nov 9, 2011 at 07:17, Seth Goldberg <seth.goldberg@oracle.com> wrot=
e:
> Hi,
>
> =C2=A0Just a followup -- it appears that the root cause is a missing "-m6=
4" --
> since the compilation for this platform should be done with -m64, the
> preprocessing done for .lst generation should also be done with that cfla=
g,
> otherwise (at least in this case), the library gets confused.
>
> =C2=A0Adding 'TARGET_CPPFLAGS=3D-m64" to the configure line allowed the b=
uild to
> finish without errors (though I'm not sure if that's the proper fix).
>
> =C2=A0--S
>
> Quoting Seth Goldberg, who wrote the following on Tue, 8 Nov 2011:
>
>>
>> Latest trunk (Linux host, configured with "--target=3Dx86_64
>> --with-platform=3Defi") stops while building btrfs:
>>
>> gcc -E -DGRUB_LST_GENERATOR -Dgrub_fs_register=3DFS_LIST_MARKER
>> -Dgrub_video_register=3DVIDEO_LIST_MARKER
>> -Dgrub_parttool_register=3DPARTTOOL_LIST_MARKER
>> -Dgrub_partition_map_register=3DPARTMAP_LIST_MARKER
>> '-Dgrub_term_register_input(...)=3DINPUT_TERMINAL_LIST_MARKER(__VA_ARGS_=
_)'
>> '-Dgrub_term_register_output(...)=3DOUTPUT_TERMINAL_LIST_MARKER(__VA_ARG=
S__)'
>> '-Dgrub_register_command(...)=3DCOMMAND_LIST_MARKER(__VA_ARGS__)'
>> '-Dgrub_register_extcmd(...)=3DEXTCOMMAND_LIST_MARKER(__VA_ARGS__)'
>> '-Dgrub_register_command_p1(...)=3DP1COMMAND_LIST_MARKER(__VA_ARGS__)'
>> -DHAVE_CONFIG_H -I. -I../../grub-core -I.. =C2=A0-Wall -W -I../../includ=
e
>> -I../include =C2=A0-DGRUB_MACHINE_EFI=3D1 -DGRUB_MACHINE=3DX86_64_EFI -n=
ostdinc
>> -isystem /usr/lib/gcc/i686-linux-gnu/4.6.1/include
>> -DGRUB_FILE=3D\"fs/btrfs.c\" -I. -I../../grub-core -I.. -I../..
>> -I../../include -I../include -I../../grub-core/lib/posix_wrap
>> -I../../grub-core/lib/minilzo -DMINILZO_HAVE_CONFIG_H
>> ../../grub-core/fs/btrfs.c ../../grub-core/lib/crc.c
>>>
>>> btrfs.marker.new || (rm -f btrfs.marker; exit 1)
>>
>> In file included from ../../grub-core/lib/minilzo/lzoconf.h:75:0,
>> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0from ../../grub-c=
ore/lib/minilzo/minilzo.h:60,
>> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0from ../../grub-c=
ore/fs/btrfs.c:29:
>> ../../grub-core/lib/minilzo/lzodefs.h:849:6: error: #error "this should
>> not happen"
>> make[3]: *** [btrfs.marker] Error 1
>>
>>
>> =C2=A0It's not expecting sizeof(ulong_t) to exceed 32-bits.
>>
>> --S
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

