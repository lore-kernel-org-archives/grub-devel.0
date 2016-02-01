Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aQFxO-000609-H1
	for mharc-grub-devel@gnu.org; Mon, 01 Feb 2016 09:59:58 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:41506)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <shea@shealevy.com>) id 1aQFxJ-0005z3-3L
	for grub-devel@gnu.org; Mon, 01 Feb 2016 09:59:56 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <shea@shealevy.com>) id 1aQFxF-0002Hf-Lh
	for grub-devel@gnu.org; Mon, 01 Feb 2016 09:59:53 -0500
Received: from sub5.mail.dreamhost.com ([208.113.200.129]:45552
	helo=homiemail-a42.g.dreamhost.com)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <shea@shealevy.com>) id 1aQFxF-0002HT-6z
	for grub-devel@gnu.org; Mon, 01 Feb 2016 09:59:49 -0500
Received: from homiemail-a42.g.dreamhost.com (localhost [127.0.0.1])
	by homiemail-a42.g.dreamhost.com (Postfix) with ESMTP id 6F1D268C06B;
	Mon,  1 Feb 2016 06:59:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha1; c=relaxed; d=shealevy.com; h=message-id
	:from:to:in-reply-to:subject:date:content-type:mime-version; s=
	shealevy.com; bh=GjQ05GAQGV0iRsxsfZQrQCrMCek=; b=Mf+BzoiKCUT5fIR
	ns06YCFZsRSf8t8GArW47J1LHRGL+Lus8f3BF0cM75pq6jTwJvgw0kGkFod4i3TC
	47C+kNKfrXoZtcE8U6oE7ZPT14KnUVwwCngTgF5+YmDijLYIinDZKVQV0L4XYLpy
	WhLDS+CYRT4rk898S+a2sdl+WSgM=
Received: from localhost (alc-nat.dreamhost.com [66.33.206.8])
	(using TLSv1 with cipher DHE-RSA-AES256-SHA (256/256 bits))
	(No client certificate requested)
	(Authenticated sender: shea@shealevy.com)
	by homiemail-a42.g.dreamhost.com (Postfix) with ESMTPSA id 642BB68C05B; 
	Mon,  1 Feb 2016 06:59:47 -0800 (PST)
Message-Id: <d5d0a6c7812c00ecef8dd5ce012efbb444065d16@atmail.dreamhost.com>
From: shea@shealevy.com
To: "Shea Levy" <shea@shealevy.com>,
 grub-devel@gnu.org
X-Mailer: Atmail 7.5.3
X-Originating-IP: 73.186.74.217
in-reply-to: <024e397cbfee76eed796ac75b29c5fa5@shealevy.com>
Subject: Re: [PATCH] Add module for interacting with the android bootloader
	control block
Date: Mon, 01 Feb 2016 06:59:47 -0800
Content-Type: multipart/alternative;
	boundary="=_584d964c7dc52922b32cd3894a9d081e"
MIME-Version: 1.0
X-detected-operating-system: by eggs.gnu.org: Windows NT kernel [generic]
	[fuzzy]
X-Received-From: 208.113.200.129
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
X-List-Received-Date: Mon, 01 Feb 2016 14:59:56 -0000

--=_584d964c7dc52922b32cd3894a9d081e
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Actually, upon review my current needs technically only require read=0Af=
unctionality (even though as I understand it the communication is=0Amean=
t to be bidrectional), so if it would be easier to accept I can=0Aresubm=
it a readonly version.=0A=0A----- Original Message -----=0AFrom: "Shea L=
evy" <shea@shealevy.com>=0ATo:<grub-devel@gnu.org>=0ACc:=0ASent:Mon, 01=
 Feb 2016 09:27:38 -0500=0ASubject:Re: [PATCH] Add module for interactin=
g with the android=0Abootloader control block=0A=0A Hi Andrei,=0A=0A The=
re's no formal specification for any of this, all I have to go off=0A=0A=
 of is the bits of the android codebase I've read, but I'll try to=0Aans=
wer =0A as best I can.=0A=0A On 2016-01-31 23:18, Andrei Borzenkov wrote=
:=0A > 01.02.2016 02:55, Shea Levy =D0=BF=D0=B8=D1=88=D0=B5=D1=82:=0A >>=
=0A >>=0A >> Android systems use a so-called "bootloader control block"=
 to=0A >> coordinate between the bootloader and the recovery system (whi=
ch =0A >> handles=0A >> factory resets, system updates, firmware updates=
, etc.). The BCB=0Ais=0A >> traditionally either an MTD device or an eMM=
C partition, and it =0A >> contains=0A >> a struct bootloader_message di=
rectly on the device/partition. The=0A >> recovery system will write a m=
essage into the control block, which=0A=0A >> the=0A >> bootloader is th=
en meant to check to see if it should boot into =0A >> recovery=0A >> mo=
de or normal mode (the idea being that the control block is only=0A >> c=
leared once recovery is finished, ensuring fault-tolerance; if=0Athe=0A=
 >> device is powered off mid-update, it will boot back into the same=0A=
 >> recovery mode).=0A >>=0A >> This module exports the bcb fields as en=
v variables.=0A >> First the user sets android_bcb_disk to the partition=
 containing=0Athe =0A >> BCB=0A >> (I don't know how to support MTDs yet=
 but I only deal with x86). =0A >> Then=0A >> variables such as android_=
bcb_command and android_bcb_recovery can=0A=0A >> be=0A >> checked and u=
sed to determine which mode to boot into. They can =0A >> also, if=0A >>=
 necessary, be modified by setting the variables in question. The =0A >>=
 typical=0A >> use case will probably be to check if there is a recovery=
 command=0A >> present and if so boot into recovery mode.=0A >>=0A >> Do=
es that explain enough?=0A >>=0A >=0A > How these variables are intended=
 to be used? Could you provide =0A > example=0A > of actual values in th=
is block and example of grub code using them?=0A >=0A=0A The recovery se=
rvice that's started when booted into recovery mode =0A reads values out=
 of the BCB to determine its operation. For example,=0Ait =0A checks tha=
t the first (newline-separated) string in the 'recovery' is=0A=0A field=
 is "recovery", and then uses the rest to set its argv (e.g. a =0A recov=
ery field consisting of "recoveryn--wipe_data" would specify a =0A facto=
ry reset). The app itself writes in "boot-recovery" into the =0A "comman=
d" field and copies over its arguments, so that upon reboot=0Athe =0A co=
mmand will be started over again (until the command actually=0Afinishes,=
 =0A when it zeroes out the BCB).=0A=0A >=0A > How BCB area is identifie=
d? Your code allows writing to arbitrary =0A > device=0A > without any s=
anity check.=0A >=0A=0A On the android userspace side there's only a rec=
overy.fstab file,=0Awhich =0A just names a block device. The code simply=
 reads a struct out of the =0A block with no magic number or other kind=
 of verification. Sometimes =0A there's not even a real partition table,=
 just a config file with an =0A offset into a block.=0A=0A >=0A > Is boo=
tloader even *allowed* to make any choice here to remain=0A > compliant?=
 I.e. can bootloader ignore request stored in BCB?=0A >=0A=0A I have bee=
n unable to find any formal spec on the matter, but at=0Aleast =0A respe=
cting the "boot-recovery" command would probably be a good idea=0Afor=
 =0A stock android. But this seems more like policy than mechanism, and=
=0AIMO =0A makes more sense to be determined at the grub.cfg level rathe=
r than=0Athe =0A module level.=0A=0A ~Shea=0A=0A >=0A >>=0A >> Thanks,=
=0A >> Shea=0A >>=0A >> On 2016-01-31 18:41, Vladimir 'phcoder' Serbinen=
ko=0A >> wrote:=0A >>=0A >>> Sorry but I don't quite understand what thi=
s module is for.=0A >> Can you please give an example of how it's used b=
oth in original =0A >> context=0A >> and in GRUB. I have couple of style=
 comments as well but=0Aclarifying =0A >> the=0A >> usecase first is imp=
ortant.=0A >>>=0A >>> Le lun. 1 f=C3=A9vr. 2016 00:01, Shea Levy=0A >> <=
shea@shealevy.com> a =C3=A9crit :=0A >>>=0A >>>> ---=0A >>>> grub-core/M=
akefile.core.def=0A >> | 5 ++=0A >>>> grub-core/android/android_bcb.c |=
 163=0A >> ++++++++++++++++++++++++++++++++++++++++=0A >>>> 2 files chan=
ged, 168=0A >> insertions(+)=0A >>>> create mode 100644 grub-core/androi=
d/android_bcb.c=0A >>>>=0A >>=0A >>>> diff --git a/grub-core/Makefile.co=
re.def=0A >> b/grub-core/Makefile.core.def=0A >>>> index 0cc40bb..b045ea=
4 100644=0A >>>> ---=0A >> a/grub-core/Makefile.core.def=0A >>>> +++ b/g=
rub-core/Makefile.core.def=0A >>>> @@=0A >> -2327,3 +2327,8 @@ module=
 =3D {=0A >>>> common =3D loader/i386/xen_file64.c;=0A >>>>=0A >> extra_=
dist =3D loader/i386/xen_fileXX.c;=0A >>>> };=0A >>>> +=0A >>>> +module=
 =3D {=0A >>>> +=0A >> name =3D android_bcb;=0A >>>> + common =3D androi=
d/android_bcb.c;=0A >>>> +};=0A >>>> diff=0A >> --git a/grub-core/androi=
d/android_bcb.c=0A >> b/grub-core/android/android_bcb.c=0A >>>> new file=
 mode 100644=0A >>>> index=0A >> 0000000..db49446=0A >>>> --- /dev/null=
=0A >>>> +++=0A >> b/grub-core/android/android_bcb.c=0A >>>> @@ -0,0 +1,=
163 @@=0A >>>> +/*=0A >> android_bcb.c - module for interacting with the=
 android bootloader=0A >> control block */=0A >>>> +/*=0A >>>> + * GRUB=
 -- GRand Unified Bootloader=0A >>>> + *=0A >> Copyright (C) 2016 Free S=
oftware Foundation, Inc.=0A >>>> + *=0A >>>> + * GRUB is=0A >> free soft=
ware: you can redistribute it and/or modify=0A >>>> + * it under the=0A=
 >> terms of the GNU General Public License as published by=0A >>>> + *=
 the Free=0A >> Software Foundation, either version 3 of the License, or=
=0A >>>> + * (at your=0A >> option) any later version.=0A >>>> + *=0A >>=
>> + * GRUB is distributed in the hope=0A >> that it will be useful,=0A=
 >>>> + * but WITHOUT ANY WARRANTY; without even=0A >> the implied warra=
nty of=0A >>>> + * MERCHANTABILITY or FITNESS FOR A=0A >> PARTICULAR PUR=
POSE. See the=0A >>>> + * GNU General Public License for more=0A >> deta=
ils.=0A >>>> + *=0A >>>> + * You should have received a copy of the GNU=
=0A >> General Public License=0A >>>> + * along with GRUB. If not, see=
=0A >> <http://www.gnu.org/licenses/ [1]>.=0A >>>> + */=0A >>>> +=0A >>>=
> +#include=0A >> <stddef.h>=0A >>>> +=0A >>>> +#include <grub/dl.h>=0A=
 >>>> +#include <grub/env.h>=0A >>>>=0A >> +#include <grub/disk.h>=0A >>=
>> +=0A >>>> +GRUB_MOD_LICENSE ("GPLv3+");=0A >>>> +=0A >>>>=0A >> +/* D=
efinition of struct bootloader message from=0A >> =0A >>=0Ahttps://andro=
id.googlesource.com/platform/bootable/recovery/+/9d72d4175b06a70c64c8867=
ff65b3c4c2181c9a9/bootloader.h#20=0A >> [2]=0A >>>> + * Available under=
 the following copyright and terms:=0A >>>> + *=0A >>>>=0A >> + * Copyri=
ght (C) 2008 The Android Open Source Project=0A >>>> + *=0A >>>> + *=0A=
 >> Licensed under the Apache License, Version 2.0 (the "License");=0A >=
>>> + *=0A >> you may not use this file except in compliance with the Li=
cense.=0A >>>> + *=0A >> You may obtain a copy of the License at=0A >>>>=
 + *=0A >>>> + *=0A >> http://www.apache.org/licenses/LICENSE-2.0 [3]=0A=
 >>>> + *=0A >>>> + * Unless=0A >> required by applicable law or agreed=
 to in writing, software=0A >>>> + *=0A >> distributed under the License=
 is distributed on an "AS IS" BASIS,=0A >>>> + *=0A >> WITHOUT WARRANTIE=
S OR CONDITIONS OF ANY KIND, either express or=0A >> implied.=0A >>>> +=
 * See the License for the specific language governing=0A >> permissions=
 and=0A >>>> + * limitations under the License.=0A >>>> + */=0A >>>> +st=
ruct=0A >> bootloader_message=0A >>>> +{=0A >>>> + char command[32];=0A=
 >>>> + char status[32];=0A >>>>=0A >> + char recovery[768];=0A >>>> + /=
/ The 'recovery' field used to be 1024=0A >> bytes. It has only ever=0A=
 >>>> + // been used to store the recovery command=0A >> line, so 768 by=
tes=0A >>>> + // should be plenty. We carve off the last 256=0A >> bytes=
 to store the=0A >>>> + // stage string (for multistage packages) and=0A=
 >> possible future=0A >>>> + // expansion.=0A >>>> + char stage[32];=0A=
 >>>> + char=0A >> slot_suffix[32];=0A >>>> + char reserved[192];=0A >>>=
> +} GRUB_PACKED;=0A >>>> +=0A >>>>=0A >> +struct bcb_state=0A >>>> +{=
=0A >>>> + grub_disk_t disk;=0A >>>> + char=0A >> internal_write;=0A >>>=
> + struct bootloader_message msg;=0A >>>> +};=0A >>>> +=0A >>>>=0A >> +=
static struct bcb_state state =3D { 0 };=0A >>>> +=0A >>>> +#define=0A >=
> SET_FIELD(field)=0A >>>> + state.msg. field[sizeof state.msg. field -=
 1] =3D=0A >> '';=0A >>>> + grub_env_set ("android_bcb_" #field, state.m=
sg. field)=0A >>>> +=0A >>>>=0A >> +static void open_disk (const char *n=
ame) {=0A >>>> + if (state.disk) {=0A >>>> +=0A >> grub_disk_close (stat=
e.disk);=0A >>>> + }=0A >>>> +=0A >>>> + state.disk =3D=0A >> grub_disk_=
open (name);=0A >>>> + if (state.disk) {=0A >>>> + grub_err_t err =3D=0A=
 >> grub_disk_read (state.disk, 0, 0, sizeof state.msg,=0A >>>> + &state=
.msg);=0A >>>>=0A >> + if (err) {=0A >>>> + grub_disk_close (state.disk)=
;=0A >>>> + state.disk =3D 0;=0A >>>>=0A >> + } else {=0A >>>> + state.i=
nternal_write =3D 1;=0A >>>> + SET_FIELD (command);=0A >>>> +=0A >> SET_=
FIELD (status);=0A >>>> + SET_FIELD (recovery);=0A >>>> + SET_FIELD=0A >=
> (stage);=0A >>>> + SET_FIELD (slot_suffix);=0A >>>> + state.internal_w=
rite =3D 0;=0A >>>>=0A >> + }=0A >>>> + }=0A >>>> +}=0A >>>> +=0A >>>> +=
#define MAYBE_UPDATE_FIELD(field)=0A >>>> + do {=0A >> if (!grub_strcmp=
 (var->name, "android_bcb_" #field))=0A >>>> + {=0A >>>> +=0A >> grub_me=
mcpy (state.msg. field, val, sizeof state.msg. field - 1);=0A >>>> +=0A=
 >> state.msg. field[sizeof state.msg. field - 1] =3D '';=0A >>>> +=0A >=
> grub_disk_write (state.disk, 0,=0A >>>> + offsetof (struct=0A >> bootl=
oader_message, field),=0A >>>> + sizeof state.msg. field, state.msg.=0A=
 >> field);=0A >>>> + } } while (0)=0A >>>> +=0A >>>> +static char *hand=
le_write (struct=0A >> grub_env_var *var,=0A >>>> + const char *val)=0A=
 >>>> +{=0A >>>> + if (!grub_strcmp=0A >> (var->name, "android_bcb_disk"=
))=0A >>>> + {=0A >>>> + open_disk (val);=0A >>>> + if=0A >> (!state.dis=
k)=0A >>>> + grub_print_error ();=0A >>>> + }=0A >>>> + else if (state.d=
isk=0A >> && !state.internal_write)=0A >>>> + {=0A >>>> + MAYBE_UPDATE_F=
IELD (command);=0A >>>> +=0A >> MAYBE_UPDATE_FIELD (status);=0A >>>> + M=
AYBE_UPDATE_FIELD (recovery);=0A >>>> +=0A >> MAYBE_UPDATE_FIELD (stage)=
;=0A >>>> + MAYBE_UPDATE_FIELD (slot_suffix);=0A >>>> +=0A >> }=0A >>>>=
 +=0A >>>> + return grub_strdup (val);=0A >>>> +}=0A >>>> +=0A >>>>=0A >=
> +GRUB_MOD_INIT(android_bcb)=0A >>>> +{=0A >>>> + const char *disk =3D=
 grub_env_get=0A >> ("android_bcb_disk");=0A >>>> + if (disk)=0A >>>> +=
 {=0A >>>> + open_disk (disk);=0A >>>> +=0A >> if (!state.disk)=0A >>>>=
 + grub_print_error ();=0A >>>> + }=0A >>>> +=0A >>>> + if=0A >> (!grub_=
register_variable_hook ("android_bcb_disk", 0,=0Ahandle_write))=0A >>>>=
=0A >> + grub_print_error ();=0A >>>> + if (grub_register_variable_hook=
=0A >> ("android_bcb_command", 0, handle_write))=0A >>>> + grub_print_er=
ror ();=0A >>>> +=0A >> if (grub_register_variable_hook ("android_bcb_st=
atus", 0,=0A >> handle_write))=0A >>>> + grub_print_error ();=0A >>>> +=
 if=0A >> (grub_register_variable_hook ("android_bcb_recovery", 0,=0A >>=
 handle_write))=0A >>>> + grub_print_error ();=0A >>>> + if=0A >> (grub_=
register_variable_hook ("android_bcb_stage", 0,=0Ahandle_write))=0A >>>>=
=0A >> + grub_print_error ();=0A >>>> + if (grub_register_variable_hook=
=0A >> ("android_bcb_slot_suffix", 0, handle_write))=0A >>>> + grub_prin=
t_error=0A >> ();=0A >>>> +}=0A >>>> +=0A >>>> +GRUB_MOD_FINI(android_bc=
b)=0A >>>> +{=0A >>>> +=0A >> grub_register_variable_hook ("android_bcb_=
disk", 0, 0);=0A >>>> +=0A >> grub_register_variable_hook ("android_bcb_=
command", 0, 0);=0A >>>> +=0A >> grub_register_variable_hook ("android_b=
cb_status", 0, 0);=0A >>>> +=0A >> grub_register_variable_hook ("android=
_bcb_recovery", 0, 0);=0A >>>> +=0A >> grub_register_variable_hook ("and=
roid_bcb_stage", 0, 0);=0A >>>> +=0A >> grub_register_variable_hook ("an=
droid_bcb_slot_suffix", 0, 0);=0A >>>> +=0A >>>> +=0A >> if (state.disk)=
=0A >>>> + grub_disk_close (state.disk);=0A >>>> +}=0A >>>> --=0A >>>>=
=0A >> 2.7.0=0A >>>>=0A >>>> ___________________________________________=
____=0A >>>>=0A >> Grub-devel mailing list=0A >>>> Grub-devel@gnu.org=0A=
 >>>>=0A >> https://lists.gnu.org/mailman/listinfo/grub-devel [4]=0A >>=
=0A >>=0A >>=0A >>=0A >> Links:=0A >> ------=0A >> [1] http://www.gnu.or=
g/licenses/=0A >> [2]=0A >> =0A >>=0Ahttps://android.googlesource.com/pl=
atform/bootable/recovery/+/9d72d4175b06a70c64c8867ff65b3c4c2181c9a9/boot=
loader.h#20=0A >> [3]=0A >> http://www.apache.org/licenses/LICENSE-2.0=
=0A >> [4]=0A >> https://lists.gnu.org/mailman/listinfo/grub-devel=0A >>=
=0A >>=0A >>=0A >> _______________________________________________=0A >>=
 Grub-devel mailing list=0A >> Grub-devel@gnu.org=0A >> https://lists.gn=
u.org/mailman/listinfo/grub-devel=0A >>=0A >=0A >=0A > _________________=
______________________________=0A > Grub-devel mailing list=0A > Grub-de=
vel@gnu.org=0A > https://lists.gnu.org/mailman/listinfo/grub-devel=0A=0A=
 _______________________________________________=0A Grub-devel mailing l=
ist=0A Grub-devel@gnu.org=0A https://lists.gnu.org/mailman/listinfo/grub=
-devel=0A

--=_584d964c7dc52922b32cd3894a9d081e
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<html><body style=3D"font-family: Helvetica,Arial,sans-serif; font-size:=
 12px;">Actually, upon review my current needs technically only require=
 read functionality (even though as I understand it the communication is=
 meant to be bidrectional), so if it would be easier to accept I can res=
ubmit a readonly version.<br><br><br><blockquote><br>----- Original Mess=
age -----<br><div id=3D"origionalMessageFromField" style=3D"width:100%;b=
ackground:rgb(228,228,228);"><div style=3D"font-weight:bold;">From:</div=
> "Shea Levy" &lt;shea@shealevy.com&gt;</div><br><div id=3D"origionalMes=
sageToField" style=3D"font-weight:bold;">To:</div>&lt;grub-devel@gnu.org=
&gt;<br><div id=3D"origionalMessageSentField" style=3D"font-weight:bold;=
">Cc:</div><br><div style=3D"font-weight:bold;">Sent:</div>Mon, 01 Feb 2=
016 09:27:38 -0500<br><div id=3D"origionalMessageSubjectField" style=3D"=
font-weight:bold;">Subject:</div>Re: [PATCH] Add module for interacting=
 with the android bootloader control block<br><br><br>=0AHi Andrei,<br><=
br>=0AThere's no formal specification for any of this, all I have to go=
 off <br>=0Aof is the bits of the android codebase I've read, but I'll t=
ry to answer <br>=0Aas best I can.<br><br>=0AOn 2016-01-31 23:18, Andrei=
 Borzenkov wrote:<br>=0A&gt; 01.02.2016 02:55, Shea Levy =D0=BF=D0=B8=D1=
=88=D0=B5=D1=82:<br>=0A&gt;&gt;<br>=0A&gt;&gt;<br>=0A&gt;&gt; Android sy=
stems use a so-called "bootloader control block" to<br>=0A&gt;&gt; coord=
inate between the bootloader and the recovery system (which <br>=0A&gt;&=
gt; handles<br>=0A&gt;&gt; factory resets, system updates, firmware upda=
tes, etc.). The BCB is<br>=0A&gt;&gt; traditionally either an MTD device=
 or an eMMC partition, and it <br>=0A&gt;&gt; contains<br>=0A&gt;&gt; a=
 struct bootloader_message directly on the device/partition. The<br>=0A&=
gt;&gt; recovery system will write a message into the control block, whi=
ch <br>=0A&gt;&gt; the<br>=0A&gt;&gt; bootloader is then meant to check=
 to see if it should boot into <br>=0A&gt;&gt; recovery<br>=0A&gt;&gt; m=
ode or normal mode (the idea being that the control block is only<br>=0A=
&gt;&gt; cleared once recovery is finished, ensuring fault-tolerance; if=
 the<br>=0A&gt;&gt; device is powered off mid-update, it will boot back=
 into the same<br>=0A&gt;&gt; recovery mode).<br>=0A&gt;&gt;<br>=0A&gt;&=
gt; This module exports the bcb fields as env variables.<br>=0A&gt;&gt;=
 First the user sets android_bcb_disk to the partition containing the <b=
r>=0A&gt;&gt; BCB<br>=0A&gt;&gt; (I don't know how to support MTDs yet b=
ut I only deal with x86). <br>=0A&gt;&gt; Then<br>=0A&gt;&gt; variables=
 such as android_bcb_command and android_bcb_recovery can <br>=0A&gt;&gt=
; be<br>=0A&gt;&gt; checked and used to determine which mode to boot int=
o. They can <br>=0A&gt;&gt; also, if<br>=0A&gt;&gt; necessary, be modifi=
ed by setting the variables in question. The <br>=0A&gt;&gt; typical<br>=
=0A&gt;&gt; use case will probably be to check if there is a recovery co=
mmand<br>=0A&gt;&gt; present and if so boot into recovery mode.<br>=0A&g=
t;&gt;<br>=0A&gt;&gt; Does that explain enough?<br>=0A&gt;&gt;<br>=0A&gt=
;<br>=0A&gt; How these variables are intended to be used? Could you prov=
ide <br>=0A&gt; example<br>=0A&gt; of actual values in this block and ex=
ample of grub code using them?<br>=0A&gt;<br><br>=0AThe recovery service=
 that's started when booted into recovery mode <br>=0Areads values out o=
f the BCB to determine its operation. For example, it <br>=0Achecks that=
 the first (newline-separated) string in the 'recovery' is <br>=0Afield=
 is "recovery", and then uses the rest to set its argv (e.g. a <br>=0Are=
covery field consisting of "recovery\n--wipe_data\0" would specify a <br=
>=0Afactory reset). The app itself writes in "boot-recovery" into the <b=
r>=0A"command" field and copies over its arguments, so that upon reboot=
 the <br>=0Acommand will be started over again (until the command actual=
ly finishes, <br>=0Awhen it zeroes out the BCB).<br><br>=0A&gt;<br>=0A&g=
t; How BCB area is identified? Your code allows writing to arbitrary <br=
>=0A&gt; device<br>=0A&gt; without any sanity check.<br>=0A&gt;<br><br>=
=0AOn the android userspace side there's only a recovery.fstab file, whi=
ch <br>=0Ajust names a block device. The code simply reads a struct out=
 of the <br>=0Ablock with no magic number or other kind of verification.=
 Sometimes <br>=0Athere's not even a real partition table, just a config=
 file with an <br>=0Aoffset into a block.<br><br>=0A&gt;<br>=0A&gt; Is b=
ootloader even *allowed* to make any choice here to remain<br>=0A&gt; co=
mpliant? I.e. can bootloader ignore request stored in BCB?<br>=0A&gt;<br=
><br>=0AI have been unable to find any formal spec on the matter, but at=
 least <br>=0Arespecting the "boot-recovery" command would probably be a=
 good idea for <br>=0Astock android. But this seems more like policy tha=
n mechanism, and IMO <br>=0Amakes more sense to be determined at the gru=
b.cfg level rather than the <br>=0Amodule level.<br><br>=0A~Shea<br><br>=
=0A&gt;<br>=0A&gt;&gt;<br>=0A&gt;&gt; Thanks,<br>=0A&gt;&gt; Shea<br>=0A=
&gt;&gt;<br>=0A&gt;&gt; On 2016-01-31 18:41, Vladimir 'phcoder' Serbinen=
ko<br>=0A&gt;&gt; wrote:<br>=0A&gt;&gt;<br>=0A&gt;&gt;&gt; Sorry but I d=
on't quite understand what this module is for.<br>=0A&gt;&gt; Can you pl=
ease give an example of how it's used both in original <br>=0A&gt;&gt; c=
ontext<br>=0A&gt;&gt; and in GRUB. I have couple of style comments as we=
ll but clarifying <br>=0A&gt;&gt; the<br>=0A&gt;&gt; usecase first is im=
portant.<br>=0A&gt;&gt;&gt;<br>=0A&gt;&gt;&gt; Le lun. 1 f=C3=A9vr. 2016=
 00:01, Shea Levy<br>=0A&gt;&gt; &lt;shea@shealevy.com&gt; a =C3=A9crit=
 :<br>=0A&gt;&gt;&gt;<br>=0A&gt;&gt;&gt;&gt; ---<br>=0A&gt;&gt;&gt;&gt;=
 grub-core/Makefile.core.def<br>=0A&gt;&gt; | 5 ++<br>=0A&gt;&gt;&gt;&gt=
; grub-core/android/android_bcb.c | 163<br>=0A&gt;&gt; +++++++++++++++++=
+++++++++++++++++++++++<br>=0A&gt;&gt;&gt;&gt; 2 files changed, 168<br>=
=0A&gt;&gt; insertions(+)<br>=0A&gt;&gt;&gt;&gt; create mode 100644 grub=
-core/android/android_bcb.c<br>=0A&gt;&gt;&gt;&gt;<br>=0A&gt;&gt;<br>=0A=
&gt;&gt;&gt;&gt; diff --git a/grub-core/Makefile.core.def<br>=0A&gt;&gt;=
 b/grub-core/Makefile.core.def<br>=0A&gt;&gt;&gt;&gt; index 0cc40bb..b04=
5ea4 100644<br>=0A&gt;&gt;&gt;&gt; ---<br>=0A&gt;&gt; a/grub-core/Makefi=
le.core.def<br>=0A&gt;&gt;&gt;&gt; +++ b/grub-core/Makefile.core.def<br>=
=0A&gt;&gt;&gt;&gt; @@<br>=0A&gt;&gt; -2327,3 +2327,8 @@ module =3D {<br=
>=0A&gt;&gt;&gt;&gt; common =3D loader/i386/xen_file64.c;<br>=0A&gt;&gt;=
&gt;&gt;<br>=0A&gt;&gt; extra_dist =3D loader/i386/xen_fileXX.c;<br>=0A&=
gt;&gt;&gt;&gt; };<br>=0A&gt;&gt;&gt;&gt; +<br>=0A&gt;&gt;&gt;&gt; +modu=
le =3D {<br>=0A&gt;&gt;&gt;&gt; +<br>=0A&gt;&gt; name =3D android_bcb;<b=
r>=0A&gt;&gt;&gt;&gt; + common =3D android/android_bcb.c;<br>=0A&gt;&gt;=
&gt;&gt; +};<br>=0A&gt;&gt;&gt;&gt; diff<br>=0A&gt;&gt; --git a/grub-cor=
e/android/android_bcb.c<br>=0A&gt;&gt; b/grub-core/android/android_bcb.c=
<br>=0A&gt;&gt;&gt;&gt; new file mode 100644<br>=0A&gt;&gt;&gt;&gt; inde=
x<br>=0A&gt;&gt; 0000000..db49446<br>=0A&gt;&gt;&gt;&gt; --- /dev/null<b=
r>=0A&gt;&gt;&gt;&gt; +++<br>=0A&gt;&gt; b/grub-core/android/android_bcb=
.c<br>=0A&gt;&gt;&gt;&gt; @@ -0,0 +1,163 @@<br>=0A&gt;&gt;&gt;&gt; +/*<b=
r>=0A&gt;&gt; android_bcb.c - module for interacting with the android bo=
otloader<br>=0A&gt;&gt; control block */<br>=0A&gt;&gt;&gt;&gt; +/*<br>=
=0A&gt;&gt;&gt;&gt; + * GRUB -- GRand Unified Bootloader<br>=0A&gt;&gt;&=
gt;&gt; + *<br>=0A&gt;&gt; Copyright (C) 2016 Free Software Foundation,=
 Inc.<br>=0A&gt;&gt;&gt;&gt; + *<br>=0A&gt;&gt;&gt;&gt; + * GRUB is<br>=
=0A&gt;&gt; free software: you can redistribute it and/or modify<br>=0A&=
gt;&gt;&gt;&gt; + * it under the<br>=0A&gt;&gt; terms of the GNU General=
 Public License as published by<br>=0A&gt;&gt;&gt;&gt; + * the Free<br>=
=0A&gt;&gt; Software Foundation, either version 3 of the License, or<br>=
=0A&gt;&gt;&gt;&gt; + * (at your<br>=0A&gt;&gt; option) any later versio=
n.<br>=0A&gt;&gt;&gt;&gt; + *<br>=0A&gt;&gt;&gt;&gt; + * GRUB is distrib=
uted in the hope<br>=0A&gt;&gt; that it will be useful,<br>=0A&gt;&gt;&g=
t;&gt; + * but WITHOUT ANY WARRANTY; without even<br>=0A&gt;&gt; the imp=
lied warranty of<br>=0A&gt;&gt;&gt;&gt; + * MERCHANTABILITY or FITNESS F=
OR A<br>=0A&gt;&gt; PARTICULAR PURPOSE. See the<br>=0A&gt;&gt;&gt;&gt; +=
 * GNU General Public License for more<br>=0A&gt;&gt; details.<br>=0A&gt=
;&gt;&gt;&gt; + *<br>=0A&gt;&gt;&gt;&gt; + * You should have received a=
 copy of the GNU<br>=0A&gt;&gt; General Public License<br>=0A&gt;&gt;&gt=
;&gt; + * along with GRUB. If not, see<br>=0A&gt;&gt; &lt;http://www.gnu=
.org/licenses/ [1]&gt;.<br>=0A&gt;&gt;&gt;&gt; + */<br>=0A&gt;&gt;&gt;&g=
t; +<br>=0A&gt;&gt;&gt;&gt; +#include<br>=0A&gt;&gt; &lt;stddef.h&gt;<br=
>=0A&gt;&gt;&gt;&gt; +<br>=0A&gt;&gt;&gt;&gt; +#include &lt;grub/dl.h&gt=
;<br>=0A&gt;&gt;&gt;&gt; +#include &lt;grub/env.h&gt;<br>=0A&gt;&gt;&gt;=
&gt;<br>=0A&gt;&gt; +#include &lt;grub/disk.h&gt;<br>=0A&gt;&gt;&gt;&gt;=
 +<br>=0A&gt;&gt;&gt;&gt; +GRUB_MOD_LICENSE ("GPLv3+");<br>=0A&gt;&gt;&g=
t;&gt; +<br>=0A&gt;&gt;&gt;&gt;<br>=0A&gt;&gt; +/* Definition of struct=
 bootloader message from<br>=0A&gt;&gt; <br>=0A&gt;&gt; https://android.=
googlesource.com/platform/bootable/recovery/+/9d72d4175b06a70c64c8867ff6=
5b3c4c2181c9a9/bootloader.h#20<br>=0A&gt;&gt; [2]<br>=0A&gt;&gt;&gt;&gt;=
 + * Available under the following copyright and terms:<br>=0A&gt;&gt;&g=
t;&gt; + *<br>=0A&gt;&gt;&gt;&gt;<br>=0A&gt;&gt; + * Copyright (C) 2008=
 The Android Open Source Project<br>=0A&gt;&gt;&gt;&gt; + *<br>=0A&gt;&g=
t;&gt;&gt; + *<br>=0A&gt;&gt; Licensed under the Apache License, Version=
 2.0 (the "License");<br>=0A&gt;&gt;&gt;&gt; + *<br>=0A&gt;&gt; you may=
 not use this file except in compliance with the License.<br>=0A&gt;&gt;=
&gt;&gt; + *<br>=0A&gt;&gt; You may obtain a copy of the License at<br>=
=0A&gt;&gt;&gt;&gt; + *<br>=0A&gt;&gt;&gt;&gt; + *<br>=0A&gt;&gt; http:/=
/www.apache.org/licenses/LICENSE-2.0 [3]<br>=0A&gt;&gt;&gt;&gt; + *<br>=
=0A&gt;&gt;&gt;&gt; + * Unless<br>=0A&gt;&gt; required by applicable law=
 or agreed to in writing, software<br>=0A&gt;&gt;&gt;&gt; + *<br>=0A&gt;=
&gt; distributed under the License is distributed on an "AS IS" BASIS,<b=
r>=0A&gt;&gt;&gt;&gt; + *<br>=0A&gt;&gt; WITHOUT WARRANTIES OR CONDITION=
S OF ANY KIND, either express or<br>=0A&gt;&gt; implied.<br>=0A&gt;&gt;&=
gt;&gt; + * See the License for the specific language governing<br>=0A&g=
t;&gt; permissions and<br>=0A&gt;&gt;&gt;&gt; + * limitations under the=
 License.<br>=0A&gt;&gt;&gt;&gt; + */<br>=0A&gt;&gt;&gt;&gt; +struct<br>=
=0A&gt;&gt; bootloader_message<br>=0A&gt;&gt;&gt;&gt; +{<br>=0A&gt;&gt;&=
gt;&gt; + char command[32];<br>=0A&gt;&gt;&gt;&gt; + char status[32];<br=
>=0A&gt;&gt;&gt;&gt;<br>=0A&gt;&gt; + char recovery[768];<br>=0A&gt;&gt;=
&gt;&gt; + // The 'recovery' field used to be 1024<br>=0A&gt;&gt; bytes.=
 It has only ever<br>=0A&gt;&gt;&gt;&gt; + // been used to store the rec=
overy command<br>=0A&gt;&gt; line, so 768 bytes<br>=0A&gt;&gt;&gt;&gt; +=
 // should be plenty. We carve off the last 256<br>=0A&gt;&gt; bytes to=
 store the<br>=0A&gt;&gt;&gt;&gt; + // stage string (for multistage pack=
ages) and<br>=0A&gt;&gt; possible future<br>=0A&gt;&gt;&gt;&gt; + // exp=
ansion.<br>=0A&gt;&gt;&gt;&gt; + char stage[32];<br>=0A&gt;&gt;&gt;&gt;=
 + char<br>=0A&gt;&gt; slot_suffix[32];<br>=0A&gt;&gt;&gt;&gt; + char re=
served[192];<br>=0A&gt;&gt;&gt;&gt; +} GRUB_PACKED;<br>=0A&gt;&gt;&gt;&g=
t; +<br>=0A&gt;&gt;&gt;&gt;<br>=0A&gt;&gt; +struct bcb_state<br>=0A&gt;&=
gt;&gt;&gt; +{<br>=0A&gt;&gt;&gt;&gt; + grub_disk_t disk;<br>=0A&gt;&gt;=
&gt;&gt; + char<br>=0A&gt;&gt; internal_write;<br>=0A&gt;&gt;&gt;&gt; +=
 struct bootloader_message msg;<br>=0A&gt;&gt;&gt;&gt; +};<br>=0A&gt;&gt=
;&gt;&gt; +<br>=0A&gt;&gt;&gt;&gt;<br>=0A&gt;&gt; +static struct bcb_sta=
te state =3D { 0 };<br>=0A&gt;&gt;&gt;&gt; +<br>=0A&gt;&gt;&gt;&gt; +#de=
fine<br>=0A&gt;&gt; SET_FIELD(field)<br>=0A&gt;&gt;&gt;&gt; + state.msg.=
 field[sizeof state.msg. field - 1] =3D<br>=0A&gt;&gt; '';<br>=0A&gt;&gt=
;&gt;&gt; + grub_env_set ("android_bcb_" #field, state.msg. field)<br>=
=0A&gt;&gt;&gt;&gt; +<br>=0A&gt;&gt;&gt;&gt;<br>=0A&gt;&gt; +static void=
 open_disk (const char *name) {<br>=0A&gt;&gt;&gt;&gt; + if (state.disk)=
 {<br>=0A&gt;&gt;&gt;&gt; +<br>=0A&gt;&gt; grub_disk_close (state.disk);=
<br>=0A&gt;&gt;&gt;&gt; + }<br>=0A&gt;&gt;&gt;&gt; +<br>=0A&gt;&gt;&gt;&=
gt; + state.disk =3D<br>=0A&gt;&gt; grub_disk_open (name);<br>=0A&gt;&gt=
;&gt;&gt; + if (state.disk) {<br>=0A&gt;&gt;&gt;&gt; + grub_err_t err=
 =3D<br>=0A&gt;&gt; grub_disk_read (state.disk, 0, 0, sizeof state.msg,<=
br>=0A&gt;&gt;&gt;&gt; + &amp;state.msg);<br>=0A&gt;&gt;&gt;&gt;<br>=0A&=
gt;&gt; + if (err) {<br>=0A&gt;&gt;&gt;&gt; + grub_disk_close (state.dis=
k);<br>=0A&gt;&gt;&gt;&gt; + state.disk =3D 0;<br>=0A&gt;&gt;&gt;&gt;<br=
>=0A&gt;&gt; + } else {<br>=0A&gt;&gt;&gt;&gt; + state.internal_write=
 =3D 1;<br>=0A&gt;&gt;&gt;&gt; + SET_FIELD (command);<br>=0A&gt;&gt;&gt;=
&gt; +<br>=0A&gt;&gt; SET_FIELD (status);<br>=0A&gt;&gt;&gt;&gt; + SET_F=
IELD (recovery);<br>=0A&gt;&gt;&gt;&gt; + SET_FIELD<br>=0A&gt;&gt; (stag=
e);<br>=0A&gt;&gt;&gt;&gt; + SET_FIELD (slot_suffix);<br>=0A&gt;&gt;&gt;=
&gt; + state.internal_write =3D 0;<br>=0A&gt;&gt;&gt;&gt;<br>=0A&gt;&gt;=
 + }<br>=0A&gt;&gt;&gt;&gt; + }<br>=0A&gt;&gt;&gt;&gt; +}<br>=0A&gt;&gt;=
&gt;&gt; +<br>=0A&gt;&gt;&gt;&gt; +#define MAYBE_UPDATE_FIELD(field)<br>=
=0A&gt;&gt;&gt;&gt; + do {<br>=0A&gt;&gt; if (!grub_strcmp (var-&gt;name=
, "android_bcb_" #field))<br>=0A&gt;&gt;&gt;&gt; + {<br>=0A&gt;&gt;&gt;&=
gt; +<br>=0A&gt;&gt; grub_memcpy (state.msg. field, val, sizeof state.ms=
g. field - 1);<br>=0A&gt;&gt;&gt;&gt; +<br>=0A&gt;&gt; state.msg. field[=
sizeof state.msg. field - 1] =3D '';<br>=0A&gt;&gt;&gt;&gt; +<br>=0A&gt;=
&gt; grub_disk_write (state.disk, 0,<br>=0A&gt;&gt;&gt;&gt; + offsetof (=
struct<br>=0A&gt;&gt; bootloader_message, field),<br>=0A&gt;&gt;&gt;&gt;=
 + sizeof state.msg. field, state.msg.<br>=0A&gt;&gt; field);<br>=0A&gt;=
&gt;&gt;&gt; + } } while (0)<br>=0A&gt;&gt;&gt;&gt; +<br>=0A&gt;&gt;&gt;=
&gt; +static char *handle_write (struct<br>=0A&gt;&gt; grub_env_var *var=
,<br>=0A&gt;&gt;&gt;&gt; + const char *val)<br>=0A&gt;&gt;&gt;&gt; +{<br=
>=0A&gt;&gt;&gt;&gt; + if (!grub_strcmp<br>=0A&gt;&gt; (var-&gt;name, "a=
ndroid_bcb_disk"))<br>=0A&gt;&gt;&gt;&gt; + {<br>=0A&gt;&gt;&gt;&gt; + o=
pen_disk (val);<br>=0A&gt;&gt;&gt;&gt; + if<br>=0A&gt;&gt; (!state.disk)=
<br>=0A&gt;&gt;&gt;&gt; + grub_print_error ();<br>=0A&gt;&gt;&gt;&gt; +=
 }<br>=0A&gt;&gt;&gt;&gt; + else if (state.disk<br>=0A&gt;&gt; &amp;&amp=
; !state.internal_write)<br>=0A&gt;&gt;&gt;&gt; + {<br>=0A&gt;&gt;&gt;&g=
t; + MAYBE_UPDATE_FIELD (command);<br>=0A&gt;&gt;&gt;&gt; +<br>=0A&gt;&g=
t; MAYBE_UPDATE_FIELD (status);<br>=0A&gt;&gt;&gt;&gt; + MAYBE_UPDATE_FI=
ELD (recovery);<br>=0A&gt;&gt;&gt;&gt; +<br>=0A&gt;&gt; MAYBE_UPDATE_FIE=
LD (stage);<br>=0A&gt;&gt;&gt;&gt; + MAYBE_UPDATE_FIELD (slot_suffix);<b=
r>=0A&gt;&gt;&gt;&gt; +<br>=0A&gt;&gt; }<br>=0A&gt;&gt;&gt;&gt; +<br>=0A=
&gt;&gt;&gt;&gt; + return grub_strdup (val);<br>=0A&gt;&gt;&gt;&gt; +}<b=
r>=0A&gt;&gt;&gt;&gt; +<br>=0A&gt;&gt;&gt;&gt;<br>=0A&gt;&gt; +GRUB_MOD_=
INIT(android_bcb)<br>=0A&gt;&gt;&gt;&gt; +{<br>=0A&gt;&gt;&gt;&gt; + con=
st char *disk =3D grub_env_get<br>=0A&gt;&gt; ("android_bcb_disk");<br>=
=0A&gt;&gt;&gt;&gt; + if (disk)<br>=0A&gt;&gt;&gt;&gt; + {<br>=0A&gt;&gt=
;&gt;&gt; + open_disk (disk);<br>=0A&gt;&gt;&gt;&gt; +<br>=0A&gt;&gt; if=
 (!state.disk)<br>=0A&gt;&gt;&gt;&gt; + grub_print_error ();<br>=0A&gt;&=
gt;&gt;&gt; + }<br>=0A&gt;&gt;&gt;&gt; +<br>=0A&gt;&gt;&gt;&gt; + if<br>=
=0A&gt;&gt; (!grub_register_variable_hook ("android_bcb_disk", 0, handle=
_write))<br>=0A&gt;&gt;&gt;&gt;<br>=0A&gt;&gt; + grub_print_error ();<br=
>=0A&gt;&gt;&gt;&gt; + if (grub_register_variable_hook<br>=0A&gt;&gt; ("=
android_bcb_command", 0, handle_write))<br>=0A&gt;&gt;&gt;&gt; + grub_pr=
int_error ();<br>=0A&gt;&gt;&gt;&gt; +<br>=0A&gt;&gt; if (grub_register_=
variable_hook ("android_bcb_status", 0,<br>=0A&gt;&gt; handle_write))<br=
>=0A&gt;&gt;&gt;&gt; + grub_print_error ();<br>=0A&gt;&gt;&gt;&gt; + if<=
br>=0A&gt;&gt; (grub_register_variable_hook ("android_bcb_recovery", 0,<=
br>=0A&gt;&gt; handle_write))<br>=0A&gt;&gt;&gt;&gt; + grub_print_error=
 ();<br>=0A&gt;&gt;&gt;&gt; + if<br>=0A&gt;&gt; (grub_register_variable_=
hook ("android_bcb_stage", 0, handle_write))<br>=0A&gt;&gt;&gt;&gt;<br>=
=0A&gt;&gt; + grub_print_error ();<br>=0A&gt;&gt;&gt;&gt; + if (grub_reg=
ister_variable_hook<br>=0A&gt;&gt; ("android_bcb_slot_suffix", 0, handle=
_write))<br>=0A&gt;&gt;&gt;&gt; + grub_print_error<br>=0A&gt;&gt; ();<br=
>=0A&gt;&gt;&gt;&gt; +}<br>=0A&gt;&gt;&gt;&gt; +<br>=0A&gt;&gt;&gt;&gt;=
 +GRUB_MOD_FINI(android_bcb)<br>=0A&gt;&gt;&gt;&gt; +{<br>=0A&gt;&gt;&gt=
;&gt; +<br>=0A&gt;&gt; grub_register_variable_hook ("android_bcb_disk",=
 0, 0);<br>=0A&gt;&gt;&gt;&gt; +<br>=0A&gt;&gt; grub_register_variable_h=
ook ("android_bcb_command", 0, 0);<br>=0A&gt;&gt;&gt;&gt; +<br>=0A&gt;&g=
t; grub_register_variable_hook ("android_bcb_status", 0, 0);<br>=0A&gt;&=
gt;&gt;&gt; +<br>=0A&gt;&gt; grub_register_variable_hook ("android_bcb_r=
ecovery", 0, 0);<br>=0A&gt;&gt;&gt;&gt; +<br>=0A&gt;&gt; grub_register_v=
ariable_hook ("android_bcb_stage", 0, 0);<br>=0A&gt;&gt;&gt;&gt; +<br>=
=0A&gt;&gt; grub_register_variable_hook ("android_bcb_slot_suffix", 0, 0=
);<br>=0A&gt;&gt;&gt;&gt; +<br>=0A&gt;&gt;&gt;&gt; +<br>=0A&gt;&gt; if (=
state.disk)<br>=0A&gt;&gt;&gt;&gt; + grub_disk_close (state.disk);<br>=
=0A&gt;&gt;&gt;&gt; +}<br>=0A&gt;&gt;&gt;&gt; --<br>=0A&gt;&gt;&gt;&gt;<=
br>=0A&gt;&gt; 2.7.0<br>=0A&gt;&gt;&gt;&gt;<br>=0A&gt;&gt;&gt;&gt; _____=
__________________________________________<br>=0A&gt;&gt;&gt;&gt;<br>=0A=
&gt;&gt; Grub-devel mailing list<br>=0A&gt;&gt;&gt;&gt; Grub-devel@gnu.o=
rg<br>=0A&gt;&gt;&gt;&gt;<br>=0A&gt;&gt; https://lists.gnu.org/mailman/l=
istinfo/grub-devel [4]<br>=0A&gt;&gt;<br>=0A&gt;&gt;<br>=0A&gt;&gt;<br>=
=0A&gt;&gt;<br>=0A&gt;&gt; Links:<br>=0A&gt;&gt; ------<br>=0A&gt;&gt; [=
1] http://www.gnu.org/licenses/<br>=0A&gt;&gt; [2]<br>=0A&gt;&gt; <br>=
=0A&gt;&gt; https://android.googlesource.com/platform/bootable/recovery/=
+/9d72d4175b06a70c64c8867ff65b3c4c2181c9a9/bootloader.h#20<br>=0A&gt;&gt=
; [3]<br>=0A&gt;&gt; http://www.apache.org/licenses/LICENSE-2.0<br>=0A&g=
t;&gt; [4]<br>=0A&gt;&gt; https://lists.gnu.org/mailman/listinfo/grub-de=
vel<br>=0A&gt;&gt;<br>=0A&gt;&gt;<br>=0A&gt;&gt;<br>=0A&gt;&gt; ________=
_______________________________________<br>=0A&gt;&gt; Grub-devel mailin=
g list<br>=0A&gt;&gt; Grub-devel@gnu.org<br>=0A&gt;&gt; https://lists.gn=
u.org/mailman/listinfo/grub-devel<br>=0A&gt;&gt;<br>=0A&gt;<br>=0A&gt;<b=
r>=0A&gt; _______________________________________________<br>=0A&gt; Gru=
b-devel mailing list<br>=0A&gt; Grub-devel@gnu.org<br>=0A&gt; https://li=
sts.gnu.org/mailman/listinfo/grub-devel<br><br><br>=0A__________________=
_____________________________<br>=0AGrub-devel mailing list<br>=0AGrub-d=
evel@gnu.org<br>=0Ahttps://lists.gnu.org/mailman/listinfo/grub-devel<br>=
</blockquote></body></html>

--=_584d964c7dc52922b32cd3894a9d081e--


