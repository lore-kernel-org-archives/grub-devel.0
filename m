Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N8Gve-0003ZY-Mm
	for mharc-grub-devel@gnu.org; Wed, 11 Nov 2009 12:24:22 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N8Gvd-0003ZL-Gz
	for grub-devel@gnu.org; Wed, 11 Nov 2009 12:24:21 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N8GvY-0003Wb-7b
	for grub-devel@gnu.org; Wed, 11 Nov 2009 12:24:20 -0500
Received: from [199.232.76.173] (port=34656 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N8GvX-0003WL-T6
	for grub-devel@gnu.org; Wed, 11 Nov 2009 12:24:15 -0500
Received: from mail-pw0-f47.google.com ([209.85.160.47]:57633)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <andrew.p.clausen@gmail.com>) id 1N8GvX-00010r-7D
	for grub-devel@gnu.org; Wed, 11 Nov 2009 12:24:15 -0500
Received: by pwi9 with SMTP id 9so859156pwi.26
	for <grub-devel@gnu.org>; Wed, 11 Nov 2009 09:24:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:date:x-google-sender-auth:message-id:subject:from:to:cc
	:content-type:content-transfer-encoding;
	bh=IAs9u8i+MMzJMTzurt9x0Z9CduPgwPEY/tjOt6XYHEo=;
	b=Gv79LcCHoa+jQLvkr1v8c3Z7VPmLv8p23q83oqKQxi1EBVPWVOn03JpYBDLb4yyCvP
	buphABr6CFglP2Is/dgaiHCC8Eoma+JLeQJa8mxlhSXReOoeK8MGrkCLEjV4vuoVoTir
	kWcYHFqwxxinYLWRxTowpQGK9gPBAKrZr21sw=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:cc:content-type
	:content-transfer-encoding;
	b=uNjFLO1AhLZl1Z8C8666kkULFQ6BQmmLQRh1AanfTLDWdv9/XuUH6BbRsDnDGqRcZ0
	R0ZgQxp4UQ+FPHJU59Y3OnSszxm19pT3H66pCC+kF6ozRI7qusds2gSqXbt++Pt5W3WS
	3Ua+hfFHTAD/OS+i8N1DWwY8M8iHYGR4zodzE=
MIME-Version: 1.0
Sender: andrew.p.clausen@gmail.com
Received: by 10.140.199.14 with SMTP id w14mr92247rvf.63.1257960253062; Wed, 
	11 Nov 2009 09:24:13 -0800 (PST)
In-Reply-To: <20091109231435.GA21363@thorin>
References: <57a6d2110910290758i23de79c1y2b87513f674023b@mail.gmail.com>
	<57a6d2110910301219w236e2472oa28e726d7876e4ae@mail.gmail.com>
	<20091030224639.GA32482@thorin>
	<57a6d2110910302344x4209dcb4mb745e30487ad7428@mail.gmail.com>
	<1256983491.3186.2.camel@fz.local>
	<57a6d2110910310839p7324bb59vf9184c2c29db3dbb@mail.gmail.com>
	<20091031160641.GA24642@thorin>
	<57a6d2110910311143rde5335ascf3895b9fc3c0745@mail.gmail.com>
	<20091031191556.GB27249@thorin> <20091109231435.GA21363@thorin>
Date: Wed, 11 Nov 2009 12:24:13 -0500
X-Google-Sender-Auth: ee57e1c0e3baef0c
Message-ID: <57a6d2110911110924s7ee5bec1t74cf75c94b28739f@mail.gmail.com>
From: Andrew Clausen <clausen@econ.upenn.edu>
To: Robert Millan <rmh@aybabtu.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Cc: The development of GRUB 2 <grub-devel@gnu.org>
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
X-List-Received-Date: Wed, 11 Nov 2009 17:24:21 -0000

Hi Robert,

Sorry, I didn't follow up on your suggestion before (my mail program
didn't highlight it properly).

I had some bad luck: I can no longer reproduce the problem with any
version of grub.  This is a surprise to me, since my file system is 2
years old.

Anyway, I just want to restate some points that I think got confused
in the earlier discussion:

(1) If we improve the detection code in kern/fs.c, it fixes both the
boot time AND the grub-probe detection.

(2) I think it's important to have good detection not just in
grub-probe, but also at boot time.  When loading in the kernel,
initrd, and so on, grub needs to know which file system to use.  It
got confused when I had both fat and ext2 modules loaded.  (I
eventually got it to boot by typing "rmmod fat" first.)

Cheers,
Andrew

2009/11/9 Robert Millan <rmh@aybabtu.com>:
> On Sat, Oct 31, 2009 at 08:15:56PM +0100, Robert Millan wrote:
>> On Sat, Oct 31, 2009 at 02:43:19PM -0400, Andrew Clausen wrote:
>> > > Or we can attempt to read a given file when we expect it's there. =
=C2=A0For
>> > > example, if we're looking for /boot/grub/, we can tell "/boot/grub" =
to the
>> > > filesystem layer, so that it will require it as a precondition.
>> >
>> > I can see that that would work will for some use cases...
>>
>> Most importantly, it's a net win. =C2=A0If we know a file is there, ther=
e's no
>> harm in requiring that the filesystem driver is capable of reading it.
>>
>> It's a pity, because we already had this check, and we were forced to
>> disable it. =C2=A0Would you like to help us restore it? =C2=A0I can give=
 more details.
>
> Btw, the grub-probe check has just been reenabled in our experimental
> branch (see http://www.gnu.org/software/grub/grub-2-download.en.html).
>
> Perhaps you could test it and report if it fixes your problem?
>
> --
> Robert Millan
>
> =C2=A0The DRM opt-in fallacy: "Your data belongs to us. We will decide wh=
en (and
> =C2=A0how) you may access your data; but nobody's threatening your freedo=
m: we
> =C2=A0still allow you to remove your data and not access it at all."
>


