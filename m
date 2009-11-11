Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N8G3v-0006fh-Ph
	for mharc-grub-devel@gnu.org; Wed, 11 Nov 2009 11:28:51 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N8G3u-0006bp-1y
	for grub-devel@gnu.org; Wed, 11 Nov 2009 11:28:50 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N8G3p-0006N1-05
	for grub-devel@gnu.org; Wed, 11 Nov 2009 11:28:49 -0500
Received: from [199.232.76.173] (port=59417 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N8G3o-0006Mg-RL
	for grub-devel@gnu.org; Wed, 11 Nov 2009 11:28:44 -0500
Received: from mail-pw0-f47.google.com ([209.85.160.47]:42096)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <andrew.p.clausen@gmail.com>) id 1N8G3o-0007hn-HS
	for grub-devel@gnu.org; Wed, 11 Nov 2009 11:28:44 -0500
Received: by pwi9 with SMTP id 9so825715pwi.26
	for <grub-devel@gnu.org>; Wed, 11 Nov 2009 08:28:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:date:x-google-sender-auth:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=hfVIOcB+Hr2Y3Olz+h1qPPoExeZ80FZp89JcNF/ROj8=;
	b=KvH5GIH2S4elTLKAMKYP23DN3coyAOYkN137vpu371EGDiX3W88deJdf2d4vos93FN
	3kxRwK1qc8NpXwqD66h0Q9BI5dRrnZ6AZPQha7QKafd3y9Zt24o++FQtlsij5r/Er0+r
	lRuD5pVKVpoksyVLMoLrvNHFmNMJLZMx+ECMM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=Z1sLx6DoZkY+oGvtSNGiWyy0Bs4NSn/r2hVN+2l5R+cYqD0fUGwhks73587hMnqfKj
	pm9VterywUg9OwYVNrtejle6NwX5APG2RstVncdFScKsWGAxfKwso2QfW1vQxamMtMNC
	B4Lnv//MJYWZyZURt7MWeofO9FEflrPbnK280=
MIME-Version: 1.0
Sender: andrew.p.clausen@gmail.com
Received: by 10.140.199.14 with SMTP id w14mr89074rvf.63.1257956922847; Wed, 
	11 Nov 2009 08:28:42 -0800 (PST)
In-Reply-To: <4AEC8782.1060708@gmail.com>
References: <57a6d2110910290758i23de79c1y2b87513f674023b@mail.gmail.com>
	<20091030185759.GA30150@thorin>
	<57a6d2110910301219w236e2472oa28e726d7876e4ae@mail.gmail.com>
	<20091030224639.GA32482@thorin>
	<57a6d2110910302344x4209dcb4mb745e30487ad7428@mail.gmail.com>
	<1256983491.3186.2.camel@fz.local>
	<57a6d2110910310839p7324bb59vf9184c2c29db3dbb@mail.gmail.com>
	<20091031160641.GA24642@thorin>
	<57a6d2110910311143rde5335ascf3895b9fc3c0745@mail.gmail.com>
	<4AEC8782.1060708@gmail.com>
Date: Wed, 11 Nov 2009 11:28:42 -0500
X-Google-Sender-Auth: 5fbf2f9362a43d3c
Message-ID: <57a6d2110911110828h5d62242l76d0820a84c196dc@mail.gmail.com>
From: Andrew Clausen <clausen@econ.upenn.edu>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [patch] grub incorrectly identifies ext3 as fat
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
X-List-Received-Date: Wed, 11 Nov 2009 16:28:50 -0000

Hi Vladmir,

Thanks for your reply.  Sorry I didn't get back to you -- I had some
mail problems.

2009/10/31 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>:
> hfs+ and ext2 use same sector as superblock so it's not a problem

Ok, what about NTFS and ext2 then?

> Or you can modify the tools to clear first and last MiB on mkfs which
> solves problem at the root

I agree... but unfortunately there are many file systems created a
long time ago that have this signature problem.

>> This heuristic could have a lot of problems. =C2=A0(See my example above=
.)
>>
> Any heuristic means that something is wrong.

Agreed... if there were enough partition type IDs for everyone, or
everyone agreed on where to put superblocks, we wouldn't have this
problem.  We're forced to use heuristics because there is no standard.

>>> Or we can attempt to read a given file when we expect it's there. =C2=
=A0For
>>> example, if we're looking for /boot/grub/, we can tell "/boot/grub" to =
the
>>> filesystem layer, so that it will require it as a precondition.
>>>
>>
>> I can see that that would work will for some use cases...
>>
> It breaks encapsulation and makes code a lot less maintainable. And just
> offset clear bug to a lot of strange and weird bugs

Grub currently uses heuristics... grub_fs_probe() arbitrarily picks
the first match, which is a terrible heuristic which made my computer
unbootable.

How can you avoid heuristics in this situation?  You could require the
user to specify the file system?

> Many filesystems would look having some weird filenames but still having
> a directory if they are false positives.

I agree that my patch does not eliminate all false positives.  But it
does not add any new ones.

> Every heurisitic makes code less clear and more prone to bugs and in
> long run results only in more heurisitc failures.

Does this mean you want to remove grub_fs_probe() ?

Cheers,
Andrew


