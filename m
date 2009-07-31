Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MWoa5-0001Pe-D9
	for mharc-grub-devel@gnu.org; Fri, 31 Jul 2009 05:39:17 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MWoa0-0001M9-IN
	for grub-devel@gnu.org; Fri, 31 Jul 2009 05:39:12 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MWoZv-0001H2-I7
	for grub-devel@gnu.org; Fri, 31 Jul 2009 05:39:11 -0400
Received: from [199.232.76.173] (port=59608 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MWoZv-0001Gt-CU
	for grub-devel@gnu.org; Fri, 31 Jul 2009 05:39:07 -0400
Received: from mail-bw0-f222.google.com ([209.85.218.222]:41526)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MWoZu-0004Tb-Ok
	for grub-devel@gnu.org; Fri, 31 Jul 2009 05:39:07 -0400
Received: by bwz22 with SMTP id 22so1384629bwz.42
	for <grub-devel@gnu.org>; Fri, 31 Jul 2009 02:39:03 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=NdNLJeY2HRhjuBrVkmV2fpCT2j46wWsWWFYcZ4HSduM=;
	b=g0rSEnx17rm2khLUUU2Kw1PNJDvVfiQAM/PehV43XTTR8kVYGqTnzLvWHuAvAEI8FX
	M4/8gInObHb5sFvPdjthaxWoH6g4Z+8OshDkH61DLzPQlR30KOzIheOlT/He3ilZeyDJ
	CTYCh7b5vBD0iqXlcyY7h/fpPcl4WQZIifQtI=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=INR/KAepHQf/tXYsjgrjpGiP8DuldaoizDWwpOHZYZMWh69JFn2rY/wloH4MmlPNDx
	nds4QH1puN2i/cRVei9d87RtQNogoLerq8dCfbMx7O4kcqy5BC/3FZHzBP01lEVG5N9o
	mNTsXdgQ6SwSqxSzkADZfLnxAs5BNWKDi466g=
MIME-Version: 1.0
Received: by 10.204.62.136 with SMTP id x8mr2606062bkh.36.1249033143017; Fri, 
	31 Jul 2009 02:39:03 -0700 (PDT)
In-Reply-To: <87ab2lwafk.fsf@xs4all.nl>
References: <d7ead6de0906110851w2c309341p9f7dc20e9f82228f@mail.gmail.com>
	<d7ead6de0907161352n34fa7ce6se64416fead1a7b02@mail.gmail.com>
	<87ab2lwafk.fsf@xs4all.nl>
Date: Fri, 31 Jul 2009 11:39:02 +0200
Message-ID: <d7ead6de0907310239n800f88x92a83e06f46fb91c@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] nested partitions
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
X-List-Received-Date: Fri, 31 Jul 2009 09:39:12 -0000

On Fri, Jul 31, 2009 at 9:58 AM, Marco Gerards<mgerards@xs4all.nl> wrote:
> "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com> writes:
>
>> Rediff
>>
>> On Thu, Jun 11, 2009 at 5:51 PM, Vladimir 'phcoder'
>> Serbinenko<phcoder@gmail.com> wrote:
>>> Hello. Here is a first version of nested partition support. Beware
>>> it's EXPERIMENTAL and may be dagerous. Try at your own risk. With this
>>> patch you lose however the ability to specify bsd partition without
>>> specifying slice. Use search.
>
> Can you please explain what you mean by that you have to specify the
> slice and you have to use search?
Currently to access the BSD partition (hd0,1,a) user can type (hd0,a)
omitting '1' if he has no other BSD partitions. This may be convinient
but is somewhat ad-hoc and needs code in core to support this. With
using search I mean that if the number '1' isn't known user has to use
"search"
>
> What makes this experimental and dangerous? =A0Can you send in a patch
> that isn't?
Only that I touch core size and when I submitted it, it was only few
days old. Now I use it for over a month and haven't hit any problem
>
> Here a only a few comments on this patch. =A0In order to properly review
> it, can you explain what the design of the patch is and how it
> essentially works? =A0It is important to discuss that as well. =A0Can you
> also describe which problems the patch solves and introduces?
The typical case of the problem it solves is Solaris. When installed
on x86 its partition is subpartitioned. Because of that current grub
can't access its filesystem even if it's UFS or even when ZFS module
is loaded. sun_pc subpartitioning style will be a subject of separate
patch.
Something similar is used for BSD but it's done in an ad-hoc manner in
pc.mod which takes core size uselessly when user has e.g. /boot on lvm
on pc-style. With this patch bsdlabel.mod is a separate module
This patch mainly modifies the translation from sector relative to
partition start to the sector relative to start of disk. Inside every
partition it tries to find a possible subpartition.
Name parsing which was previously a part of every module has been
unified and consolidated in the core.

Could you perhaps quote only parts of patch which you comment
otherwise I have to scroll a lot. Thanks
> Please start with a capital letter and end with a `.'. =A0I noticed that
> you have committed other patches with this problem in the changelog
> entry. =A0If you commit something else and if you have the time, I would
> be happy if you could fix that too :-)
Already changed. This patch was sitting for too long
>> + =A0 =A0 * partmap/acorn.c (acorn_partition_map_iterate): don't force r=
aw access
>> + =A0 =A0 Use number instead of index
>
> What do you mean by "don't force raw access use number instead of
> index"?
It was 2 sentences. Sorry for missing comma and quotes around field
names ('number' and 'index'). Actually I saw that eliminating 'index'
field isn't such a good idea after all. I'll make a patch which
doesn't eliminate it. If we keep 'index' we can remove 'data' field
which causes unstraightforward handling of allocated memory. Keeping
'index' and eliminating 'data' decreases core size for 50 bytes. The
only cost is that not size critical modules may need to re-read
parition info using 'offset' and 'index'
>> - =A0if (file->device->disk->partition)
>> - =A0 =A0part_start =3D grub_partition_get_start (file->device->disk->pa=
rtition);
>> + =A0part_start =3D 0;
>> + =A0for (part =3D file->device->disk->partition; part; part =3D part->p=
arent)
>> + =A0 =A0part_start +=3D grub_partition_get_start (part);
>
> Why do you need this change? =A0Can you explain what this does?

It's because grub_partition_get_start resolves only one level of
partitioning and there may be more than one.

>> diff --git a/include/grub/bsdlabel.h b/include/grub/bsdlabel.h
>> new file mode 100644
>> index 0000000..ba75897
>> --- /dev/null
>> +++ b/include/grub/bsdlabel.h
>> @@ -0,0 +1,91 @@
>> +/*
>> + * =A0GRUB =A0-- =A0GRand Unified Bootloader
>> + * =A0Copyright (C) 1999,2000,2001,2002,2004,2007 =A0Free Software Foun=
dation, Inc.
>
> 2009?

bsdlabel.h is mainly a copy paste from pc_partition.h and I didn't
feel that copyright claim on this move would be justified

>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



--=20
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


