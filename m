Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N4IvB-00077L-Jq
	for mharc-grub-devel@gnu.org; Sat, 31 Oct 2009 14:43:29 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N4Iv9-00076Z-0g
	for grub-devel@gnu.org; Sat, 31 Oct 2009 14:43:27 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N4Iv3-00075o-GC
	for grub-devel@gnu.org; Sat, 31 Oct 2009 14:43:25 -0400
Received: from [199.232.76.173] (port=34356 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N4Iv3-00075l-BE
	for grub-devel@gnu.org; Sat, 31 Oct 2009 14:43:21 -0400
Received: from mail-pw0-f47.google.com ([209.85.160.47]:48979)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <andrew.p.clausen@gmail.com>) id 1N4Iv2-0002FR-Rq
	for grub-devel@gnu.org; Sat, 31 Oct 2009 14:43:21 -0400
Received: by pwj10 with SMTP id 10so1242576pwj.26
	for <grub-devel@gnu.org>; Sat, 31 Oct 2009 11:43:19 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:date:x-google-sender-auth:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=bUINNBHMSJ4YpqZoGQh17JS0fcG/pBq3dCgBHGLyejQ=;
	b=Ucxj9HuFbChclSqMuXHKdC5ZYkg2aVnWYjsEh87qnnu6jnanfVJIzYaVAB79h2coAv
	zWMmgke0DzI/Bnz7V5yYk2KTmcrBAug66gJeOS2ZMXxmm8nMV4ddAYk2IckZOQwckQuX
	QtBFzWdsgdE4GCngKus/O1BfnpzmgAWD2Y4Ys=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=m1WWQTfc23qWIC1i6fKIXPiGha7q/NiSquc0WS4mGhpVHt1bFERYv0vpFpfvvszTof
	C1ZSzIMXCIO2VgNIWc9oGPedQheXQmfMKFaNqsa0Q7i31+dsgfgICvbh8ZV/+uPkxisE
	qDpwS3bCUP2+42KAVsFmsnOuDbp9hbSIZeG1E=
MIME-Version: 1.0
Sender: andrew.p.clausen@gmail.com
Received: by 10.140.207.18 with SMTP id e18mr177562rvg.77.1257014599809; Sat, 
	31 Oct 2009 11:43:19 -0700 (PDT)
In-Reply-To: <20091031160641.GA24642@thorin>
References: <57a6d2110910290758i23de79c1y2b87513f674023b@mail.gmail.com>
	<20091030185759.GA30150@thorin>
	<57a6d2110910301219w236e2472oa28e726d7876e4ae@mail.gmail.com>
	<20091030224639.GA32482@thorin>
	<57a6d2110910302344x4209dcb4mb745e30487ad7428@mail.gmail.com>
	<1256983491.3186.2.camel@fz.local>
	<57a6d2110910310839p7324bb59vf9184c2c29db3dbb@mail.gmail.com>
	<20091031160641.GA24642@thorin>
Date: Sat, 31 Oct 2009 14:43:19 -0400
X-Google-Sender-Auth: c04758e18865cb04
Message-ID: <57a6d2110910311143rde5335ascf3895b9fc3c0745@mail.gmail.com>
From: Andrew Clausen <clausen@econ.upenn.edu>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [patch] grub incorrectly identifies ext3 as fat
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
X-List-Received-Date: Sat, 31 Oct 2009 18:43:27 -0000

Hi Robert,

2009/10/31 Robert Millan <rmh@aybabtu.com>:
>> What if you have a dual boot setup, with say ntfs and ext3?
>
> The filesystem module that is embedded in core.img is only for bootstrap
> purposes. =C2=A0Once GRUB can access /boot/grub/, it automatically loads =
the
> modules required for menu entries.

OK, here's a realistic use case that could hit lots of users:
* grub is installed on an ext3 partition
* the user has OSX installed on an HFS file system (or whatever they
use now) that has stale ext3 signatures
* when grub tries to load the OSX kernel, it has two filesystem
modules loaded: ext2 and hfs.
* the stale signature causes it to misdetect it as hfs, and it fails.

I suppose you could solve this problem by unloading all filesystem
modules except the ones you need at that moment?  But Grub doesn't do
that now, right?

>> Isn't it easy to just fix the bug?
>
> First of all, it's not a bug. =C2=A0Filesystems weren't designed to be id=
entifiable
> reliably. =C2=A0They could have been, but they weren't, and now we're stu=
ck with
> that. Everything GRUB does to archieve filesystem detection is on a BEST
> EFFORT basis.

I think this is where we disagree... I think that with good
heuristics, you can cover all use cases without any problems.

(For instance, GNU Parted has a fairly short list of heuristics that
seem to be very reliable -- or they were when I maintained it.  The
relevant function is ped_file_system_probe().)

Alternatively, you could allow the user to specify the file system?

Or, you could warn when multiple file systems have matching signatures.

> With that in mind, we can find ways in which GRUB will be more succesful =
at
> identifiing them. =C2=A0For example (and we already do this), the search =
command
> gives priority to filesystem modules that are already loaded.

This heuristic could have a lot of problems.  (See my example above.)

> Or we can attempt to read a given file when we expect it's there. =C2=A0F=
or
> example, if we're looking for /boot/grub/, we can tell "/boot/grub" to th=
e
> filesystem layer, so that it will require it as a precondition.

I can see that that would work will for some use cases...

> There are many ways to improve this, but making arbitrary assumptions abo=
ut
> the content of a filesystem (e.g. non-emptyness) doesn't sound like the b=
est
> solution. =C2=A0In this particular case, you can be hit by both false pos=
itives
> and false negatives.

Huh?  I can't see any way to get "hit" by either for this particular
heuristic.  It reduces the number of false positives, and the false
negatives are irrelevant (because an undetected filesystem is
equivalent to an empty one.)

Big picture: I'm sorry for being irritating... I know that odd
heuristics are an unpleasant technology to determine whether or not a
computer can boot or not.
We both have similar approaches: try to pick something that works well
under difficult circumstances.  I think we differ in the way we think
about use cases.  You don't like my heuristic because it has false
positives and false negatives; but I claim that there is no use case
(realistic or unrealistic) in which my heuristic makes things worse.
Some of your proposed heuristics seem reasonable in addition to my own
one, but I think it's clear that adding my heuristic will always make
Grub work better.

I think this is very important: I spent hours trying to get my
computer to boot.  The error messages ("error: file not found", and ls
coming up empty, etc.) were uninformative, and I really had to think
hard to figure out the problem.  Realistically, I think almost all
users would never have figured out the problem without reporting a
bug.  Being unable to boot Linux is quite a show-stopper.

Cheers,
Andrew


