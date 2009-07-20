Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MT0Gd-0007ga-RD
	for mharc-grub-devel@gnu.org; Mon, 20 Jul 2009 17:19:27 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MT0Gc-0007gV-R2
	for grub-devel@gnu.org; Mon, 20 Jul 2009 17:19:26 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MT0GY-0007dU-5T
	for grub-devel@gnu.org; Mon, 20 Jul 2009 17:19:26 -0400
Received: from [199.232.76.173] (port=57826 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MT0GY-0007dD-1s
	for grub-devel@gnu.org; Mon, 20 Jul 2009 17:19:22 -0400
Received: from mail-bw0-f219.google.com ([209.85.218.219]:37410)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MT0GX-0002vv-OH
	for grub-devel@gnu.org; Mon, 20 Jul 2009 17:19:21 -0400
Received: by bwz19 with SMTP id 19so2800096bwz.42
	for <grub-devel@gnu.org>; Mon, 20 Jul 2009 14:19:20 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=xL7dUm6SeISpg6DePyS39ep7V60pGvcLWKFJS+J1xog=;
	b=f9sg+wagV9XJmfQJkXclyYFNwGLMrxxJaju45+1ZkxyPzGRUDr9ILOU+Ok5/PkX5M+
	eY+jbTpL48eIQU5aD9fY0px5eCaTli7zoYzfVKOOsC8LYUhyc3ICQkGc/+yUpAxmBzQq
	DhLZYpPNbjQ1WXNhiqpb7Ap8d7rO/zdSKaOQ8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=N1WYsmdXQnGskTFjujyRYIXKq+XWrwhGezbH53J+kAdjspFNcxGBfAGuBoqHLjOqrY
	KpKKDw8NtG+BY/xCRd3VQN7QMbHmlj19sHDJ3cKKpNoFfFk+hL3JmtXX5aSNm2fxuC16
	uCYZ48+NjUMnyNlR+H8DThcwEkxkoKKMWffnM=
MIME-Version: 1.0
Received: by 10.204.117.141 with SMTP id r13mr4713192bkq.207.1248124760569; 
	Mon, 20 Jul 2009 14:19:20 -0700 (PDT)
In-Reply-To: <d7ead6de0907190901ied2ceedpaf5e0f5c73eb2338@mail.gmail.com>
References: <d7ead6de0907171559q71557f82v7712ae971f3d1c7c@mail.gmail.com>
	<20090718185136.GI8867@thorin>
	<d7ead6de0907190901ied2ceedpaf5e0f5c73eb2338@mail.gmail.com>
Date: Mon, 20 Jul 2009 23:19:20 +0200
Message-ID: <d7ead6de0907201419g4e363959rae32801edb156890@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] BFS support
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
X-List-Received-Date: Mon, 20 Jul 2009 21:19:27 -0000

Committed

On Sun, Jul 19, 2009 at 6:01 PM, Vladimir 'phcoder'
Serbinenko<phcoder@gmail.com> wrote:
> On Sat, Jul 18, 2009 at 8:51 PM, Robert Millan<rmh@aybabtu.com> wrote:
>> On Sat, Jul 18, 2009 at 12:59:45AM +0200, Vladimir 'phcoder' Serbinenko =
wrote:
>>> Hello. Here is a patch to add BFS support to GRUB2. BFS is a
>>> filesystem which was originally developped by Be, Inc for their
>>> proprietary BeOS. When Be Inc was sold to Palm and developpement of
>>> BeOS ceased a community formed to rewrite it from scratch under MIT
>>> license. Currently this project named Haiku is usable and interesting
>>> even if it for the moment lacks important feature to achieve its goal
>>> of use-friendly desktop OS. Currently they have plans to add multiboot
>>> support (see another thread). As AtheFS is a descendent of BeOS based
>>> on BFS driver from Haiku I used already existing afs driver and added
>>> necessary ifdefs. As you can see AFS and BFS are very similar
>>
>> Looks very cleanly integrated.
> Thanks
>>=A0I have a pair of comments:
>> This looks like it would be a good case for using ALIGN_UP().
> Done
>>
>>> +/* befs.c - The native BeOS/Haiku file-system. =A0*/
>>> +#define BFS 1
>>> +#include "afs.c"
>>
>> Can we name this macro consistently with the tar/cpio one?
> Done
>>
>> --
>> Robert Millan
>>
>> =A0The DRM opt-in fallacy: "Your data belongs to us. We will decide when=
 (and
>> =A0how) you may access your data; but nobody's threatening your freedom:=
 we
>> =A0still allow you to remove your data and not access it at all."
>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> http://lists.gnu.org/mailman/listinfo/grub-devel
>>
>
>
>
> --
> Regards
> Vladimir 'phcoder' Serbinenko
>
> Personal git repository: http://repo.or.cz/w/grub2/phcoder.git
>



--=20
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


