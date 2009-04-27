Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LyWyX-0008Tc-06
	for mharc-grub-devel@gnu.org; Mon, 27 Apr 2009 15:58:49 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LyWyU-0008QW-4z
	for grub-devel@gnu.org; Mon, 27 Apr 2009 15:58:46 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LyWyP-0008IW-DM
	for grub-devel@gnu.org; Mon, 27 Apr 2009 15:58:45 -0400
Received: from [199.232.76.173] (port=35384 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LyWyP-0008IF-4x
	for grub-devel@gnu.org; Mon, 27 Apr 2009 15:58:41 -0400
Received: from ti-out-0910.google.com ([209.85.142.184]:18676)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1LyWyO-0007MR-Ci
	for grub-devel@gnu.org; Mon, 27 Apr 2009 15:58:40 -0400
Received: by ti-out-0910.google.com with SMTP id b6so6635tic.10
	for <grub-devel@gnu.org>; Mon, 27 Apr 2009 12:58:38 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=MvS1dauH40N2DughJseJe9GKY8ByGq0cwhnkuod2IKo=;
	b=dyqeWMzzDxlH0NoxQrqM5tnFiKj3ZjfVBFWnDR3Bgs0tSh6UwK1hOfX3OFiLPR7v6p
	38N2zf7n0+T+G0dbldp7HaKMfDjUUzwCSXcwmSiEp586PsuZO6q/ng8n5D5OCp94VgdM
	1KZklfuuwMJZjseP7nkVMrPsS0xPtNwJTxbLE=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=cQt6D4I0ZQp4k87EjtTw53TPfe4SJva8vgCq/NOYR+c7Px4EvMjnbnHoXLadh2tAmS
	a+7v59uE4Cl45CTgrNN+sFbkcRVGHMDtDRTGroTed8OOHKMedSaTLoO8T6XybYEvP/sB
	yrDWCTFkfctHJMDYe/p01do0t2QX4F9QNlYyc=
MIME-Version: 1.0
Received: by 10.110.53.19 with SMTP id b19mr454586tia.34.1240862318572; Mon, 
	27 Apr 2009 12:58:38 -0700 (PDT)
In-Reply-To: <d7ead6de0904271113i68b4cfabl33479107fa0068f7@mail.gmail.com>
References: <ca0f59980904201411s199f15d9x2de2d9f4436e9ff2@mail.gmail.com>
	<ca0f59980904262333i615b332du8bdb915fdb541897@mail.gmail.com>
	<d7ead6de0904271113i68b4cfabl33479107fa0068f7@mail.gmail.com>
Date: Tue, 28 Apr 2009 03:58:38 +0800
Message-ID: <ca0f59980904271258t3b9c9c15wce91911f8201018c@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Use symbol database to maintain module dependence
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
X-List-Received-Date: Mon, 27 Apr 2009 19:58:46 -0000

On Tue, Apr 28, 2009 at 2:13 AM, Vladimir 'phcoder' Serbinenko
<phcoder@gmail.com> wrote:
> symdb code seems to duplicate your list code. Perhaps you could reuse the
> file from kernel thus making maintaining easier

Hi,

I'm planning to use kern/list.c at first, but there is some issue.
list.c uses grub_strcmp, which means we need to add kern/misc.c as
well. But kern/misc.c uses environment and terminal output, etc. I end
up adding a lot of unrelated stuff just to satisfy the dependence. So
perhaps it'd be better to keep it simple for now.

A better solution is to move the string function to a separate source
file, such as kern/string.c. But this is the subject of another patch.

> I liked the file modsym.lst: it gives clear view of symbols.
> This patch brek grub-install because moddep.lst isn't copied correctly
> Also check that
> Also in some places I saw
> +=A0 while (n)
> +=A0=A0=A0 {
> +=A0=A0=A0=A0=A0 modified +=3D remove_string (&u->cur_mods, (char *) n->n=
ame);
> Here perhaps modified =3D remove_string (..) || modified; is more appropr=
iate
> +=A0=A0=A0=A0=A0 n =3D n->next;
> +=A0=A0=A0 }
>

Right, the +=3D is a quick trick, || would be more meaningful.

> +=A0 remove MODULES=A0=A0=A0=A0=A0=A0=A0=A0=A0 remove modules from the sy=
mbol databsae\n\
> Typo
>

Oh, thanks for noticing this.

> On Mon, Apr 27, 2009 at 8:33 AM, Bean <bean123ch@gmail.com> wrote:
>>
>> Hi,
>>
>> ping ?
>>
>> On Tue, Apr 21, 2009 at 5:11 AM, Bean <bean123ch@gmail.com> wrote:
>> > Hi,
>> >
>> > This patch add a new tool grub-symdb to manage symbol database and
>> > update module dependence as required. The build process is greatly
>> > simplified, moddep.lst, def-*.lst, und-*.lst are not generated
>> > anymore. grub-symdb will read the module files and update modsym.lst
>> > and moddep.lst automatically.
>> >
>> > --
>> > Bean
>> >
>>
>>
>>
>> --
>> Bean
>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>
>
> --
> Regards
> Vladimir 'phcoder' Serbinenko
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>



--=20
Bean


