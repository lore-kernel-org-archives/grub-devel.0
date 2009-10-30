Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N3x0e-0002mU-H3
	for mharc-grub-devel@gnu.org; Fri, 30 Oct 2009 15:19:40 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N3x0b-0002jt-Qm
	for grub-devel@gnu.org; Fri, 30 Oct 2009 15:19:37 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N3x0X-0002fJ-3G
	for grub-devel@gnu.org; Fri, 30 Oct 2009 15:19:37 -0400
Received: from [199.232.76.173] (port=54072 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N3x0W-0002f0-W0
	for grub-devel@gnu.org; Fri, 30 Oct 2009 15:19:33 -0400
Received: from mail-pw0-f47.google.com ([209.85.160.47]:52108)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <andrew.p.clausen@gmail.com>) id 1N3x0W-0007tr-Is
	for grub-devel@gnu.org; Fri, 30 Oct 2009 15:19:32 -0400
Received: by pwj10 with SMTP id 10so853757pwj.26
	for <grub-devel@gnu.org>; Fri, 30 Oct 2009 12:19:31 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:date:x-google-sender-auth:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=+P1ChsbArrlWykIe+5NaLlAm9KENhWR3+TjwTo2OTjA=;
	b=enCzzhIWgqESfoZdGc7PPAIUR2QWJeRi5wRTkP3O5sNTm2NPNt8kzBj1McVvOwDCgW
	9buu7OqjTtYo+62oIrkTZIwyf7bJNoeUyZxHjwhZ38WXaj8xQEtQFFFKKjQt2FGZiEoi
	zOAGhPU4rewORo6K8orMaqQ6rKUeL08AEWm4E=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=JVAiN4IL8qU0GmuDYBQVtk+U/6ZuKhCPnPG7d6mBpDgES7Nk0oWcqgCdguTjLJ5MbJ
	x8W7KZLNxTVXqor8N0FAVob5MpcVQ9eB/UMpTRIBtBo8m7sv4LFkQeWU0NUzjI1INjrw
	TZ+QKu/ujge3+v4nv0TELX+iRw+mwqBqaoeKM=
MIME-Version: 1.0
Sender: andrew.p.clausen@gmail.com
Received: by 10.141.12.11 with SMTP id p11mr103515rvi.14.1256930371178; Fri, 
	30 Oct 2009 12:19:31 -0700 (PDT)
In-Reply-To: <20091030185759.GA30150@thorin>
References: <57a6d2110910290758i23de79c1y2b87513f674023b@mail.gmail.com>
	<20091030185759.GA30150@thorin>
Date: Fri, 30 Oct 2009 15:19:31 -0400
X-Google-Sender-Auth: e1216b8d72f83c60
Message-ID: <57a6d2110910301219w236e2472oa28e726d7876e4ae@mail.gmail.com>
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
X-List-Received-Date: Fri, 30 Oct 2009 19:19:38 -0000

Hi Robert,

2009/10/30 Robert Millan <rmh@aybabtu.com>:
>> I wrote a patch. =C2=A0In order for a file system to be considered
>> detected, dir() must not only succeed, it also must find at least one
>> file or directory. This is pretty effective at ruling out misdetecting
>> a filesystem based on a stale signature that wasn't wiped by mkfs.
>
> We already had code for this, see:
>
> 2009-09-05 =C2=A0Robert Millan =C2=A0<rmh.grub@aybabtu.com>
>
> =C2=A0 =C2=A0 =C2=A0 =C2=A0* util/grub-probe.c (probe): Comment out buggy=
 codepath, which
> =C2=A0 =C2=A0 =C2=A0 =C2=A0was unexpectedly enabled by Colin Watson's 200=
9-09-02 fix. =C2=A0This
> =C2=A0 =C2=A0 =C2=A0 =C2=A0should be re-enabled after 1.97.

Yes, that's a similar idea.

>> This shouldn't have any collateral damage, because empty file systems
>> are useless to Grub.
>
> Unlike the filesystem driver, grub-probe already knows we want to probe f=
or
> a file. =C2=A0Then this assumption won't be necessary.

What about probing in the boot-loader?  My system was still unbootable
when I manually told grub to include the ext2 driver core.img, since
the fat driver was erroneously included as well, and it couldn't read
the root file system.  (You can manually do "rmmod fat", but this is
nasty!  Recall that I grub couldn't load the extra modules for the
menus, etc. at this point)

Cheers,
Andrew


